#INCLUDE 'protheus.ch'
#INCLUDE 'parmtype.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#include "restful.ch"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ConsultaApi.PRW                                                           ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada  	                     ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						      ##
// Data......: 21/05/2021                                                           ##
// Objetivo..: Faz a consulta do extrato bancário do Votorantim                     ##
// 																					                  ##
// ###################################################################################

User Function BX_VOTORANTIM() // BaixasVotorantim

   Local nContar       := 0
   Local cStringFat    := ""

   Private pToken      := ""
   Private aProtocolos := {}
   Private aFaturas    := {}

   SET DATE BRITISH 
   SET CENTURY ON 

   // Prepara o ambiente para execução
   PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101  " MODULO "FIN" TABLES "SE1","SE5","SA1","SA2","SZ0","SA6"

   // Pesquisa o Token a ser utilizado nas pesquisa
   pToken := U_TOKEN_VOTORANTIM()

   If Substr(pToken,01,05) == "ERRO:"
      RESET ENVIRONMENT   
      Return(.T.)
   Endif

   // Envia para a função que consulta o extrato Votorantim
   U_GetExtratoVotorantim()

   If Len(aProtocolos) <> 0
      u_GetProtocolos()

      // Prepara o nome do novo arquivo para gravação
      cArqFaturas := "\Votorantim\fatVotorantim.txt"
      
      nHdl := fCreate(Alltrim(cArqFaturas))

      cStringFat := ""

      For nContar = 1 to Len(aFaturas)

          cStringFat := aFaturas[nContar][1]               + "|" + ;
                        Alltrim(Str(aFaturas[nContar][2])) + "|" + ;
                        aFaturas[nContar][3]               + "|" + ;
                        aFaturas[nContar][4]               + "|" + ;
                        aFaturas[nContar][5]               + "|"
          fWrite (nHdl, cStringFat + CHR(13) + CHR(10)) 

      Next nContar

      Fclose(nHdl)

      // ----------------------------------------------------------------------------- //
      //                                                                               //
      // ESSA FUNÇÃO PRECISA SER CHAMADA SEPARADAMENTE.                                //  
      // SE CHAMAR ELA AQUI, PROGRAMA APRESENTA ERRO AO EXECUTAR O EXECAUTO DA FINA070 //
      // u_BaixasVotorantim()                                                          //
      // ----------------------------------------------------------------------------- //
   Else // Limpa o arquivo para não baixar novamente a mesma transferência em uma segunda fatura
      cArqFaturas := "\Votorantim\fatVotorantim.txt"
      nHdl := fCreate(Alltrim(cArqFaturas))
      cStringFat := ""
      fWrite(nHdl, cStringFat)
      Fclose(nHdl)
   Endif

   RESET ENVIRONMENT   

Return(.T.)   

// Função que pesquisa o Token para pesquisas
User Function TOKEN_VOTORANTIM()
  
   Local aHeadOut    := {'Content-Type: application/x-www-form-urlencoded'}            // Recebe o tipo de conteúdo
   Local aLogin      := {}                                                             // Recebe o client_id e client_secret
   Local cBody       := ''                                                             // Seta o body da requisição 
   Local cUrl        := 'https://api.bancovotorantim.com.br/auth/oauth/v2/token-jwt'   // Seta a url da requisição
   Local cPostRet    := ''                                                             // Retorno do post
   Local cMsgDet     := ''                                                             // Recebe detalhamento para log
   Local nTimeOut    := 120                                                            // Tempo de espera 
   Local cRetorno    := ""
   Local oJson                                                                         // Recebe o retorno da API com o Token

   aLogin :=  StrToKarr(SuperGetMV("MV_AUTHVOT", .F., ''),';')  
   cBody := 'client_id=' + aLogin[1] + '&client_secret=' + aLogin[2] + '&grant_type=client_credentials'

   cPostRet := HTTPPost(cUrl, '', cBody, nTimeOut, aHeadOut, "")

   If AT('access_token',cPostRet) <> 0
      If FWJsonDeserialize(cPostRet,@oJson)
         cRetorno := AllTrim(oJson:access_token)
      Else 
         cRetorno := "ERRO: Token não gerado"

         // Grava o processamento em uma tabela de LOG
         cMsgDet := "Nao foi possivel deserializar o retorno com o Token"

  	     U_ZENA010(''                             ,; // Campos Chave
  	     	       "APIVOTORAN"                   ,; // Rotina executada
	    		   Date()                         ,; // Data da execucao
	    		   Time()                         ,; // Hora da execucao
	    		   "Deserialize do Token com erro",; // Mensagem resumida
	    		   cMsgDet                        ,; // Mensagem detalhada
	    		   "POST"                         ,; // Tipo de operacao
	    		   "2"                            ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
	    		   cPostRet)	 					 // Estrutura Json retornada na requisicao
      EndIf 
   Else 
      cRetorno := "ERRO: Token não gerado"

      // Grava o processamento em uma tabela de LOG
      cMsgDet := "Erro na solicitacao do Token"

	  U_ZENA010(''                             ,; // Campos Chave
	   	        "APIVOTORAN"                   ,; // Rotina executada
	   	        Date()                         ,; // Data da execucao
	   	        Time()                         ,; // Hora da execucao
	   	        "Deserialize do Token com erro",; // Mensagem resumida
	   	        cMsgDet                        ,; // Mensagem detalhada
	   	        "POST"                         ,; // Tipo de operacao
	   	        "2"                            ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
	   	        cPostRet)	 					  // Estrutura Json retornada na requisicao
   EndIf 

Return(cRetorno)

// Função que realiza a consulta do Extrato Votorantim
User Function GetExtratoVotorantim()
	
   Local aHeadOut    := {}  // Recebe o tipo de conteúdo
   Local cUrl        := ''  // Seta a url da requisição
   Local cGetRet     := ''  // Retorno do post
   Local cMsgDet     := ''  // Recebe detalhamento para log
   Local cHeaderList := ''  // Recebe o status da solicitação
   Local cDataBusca  := ''  // Recebe a data de busca do sistema D-1
   Local nTimeOut    := 120 // Tempo de espera 
   Local nI          := 0   // Contadores
   Local oJson              // Recebe a Deserialização do Json retornado pela API
   Local lJaTem      := .F. // Verifica se o registro já está contido no array aProtocolos
   Local nContar     := 0   // Contador para For/Next
   Local nPaginacao  := 0   // Paginação para receber dados
   Local lSairDoLaco := .F. // Variável que controla a quantidade de pesquisas por paginação
   Local nQtdVezes   := 0   // Contador até 50. Isso serve para sair do laça caso a variável
                            // lSairDoLaco não ficar .T. por algum motivo

   // Inicializa o array aProtocolos
   aProtocolos := {}

   WHILE !lSairDoLaco .AND. nQtdVezes <= 50

      cUrl := 'https://api.bancovotorantim.com.br/v1/atacado/extrato/conta-corrente'
   
      cUrl := cUrl + "?pagina=" + Alltrim(Str(nPaginacao))

      cDataBusca := DtoS(Date())
      cDataBusca := SubStr(cDataBusca,0,4) + '-' + SubStr(cDataBusca,5,2) + '-' + SubStr(cDataBusca,7,2)

      // Adiciona o Token na autorização
      aHeadOut := {}
      aadd(aHeadOut, "Content-Type: application/x-www-form-urlencoded")
      Aadd(aHeadOut, "Authorization: Bearer " + pToken)

      // Adiciona Headers de busca
      
      // Esses parâmetros estão sendo passados na URL
      // Aadd(aHeadOut, 'pagina: ' + Alltrim(Str(nPaginacao)))
      // Aadd(aHeadOut, 'tamanhoPaginacao: 50')
      Aadd(aHeadOut, 'numeroCpfCnpj: 14096190000105')
      Aadd(aHeadOut, 'numeroConta: 10205161')
      Aadd(aHeadOut, 'codigoBanco: 161')
      Aadd(aHeadOut, 'numeroAgencia: 0001')
      Aadd(aHeadOut, 'dataInicio: ' + cDataBusca + 'T00:00:00.000Z') // Testar dia 01/05, resultado vai ser vazio
      Aadd(aHeadOut, 'dataFim: '    + cDataBusca + 'T23:59:00.000Z')

      nPaginacao += 1

      // Envia a solicitação
      cGetRet := HTTPGet(cURL, '', nTimeOut, aHeadOut, cHeaderList) 
    
      If HTTPGetStatus(cHeaderList) == 200
         
         If FWJsonDeserialize(cGetRet,@oJson)
      
            // Verifica se é a última página de pesquisa
            If U_P_OCCURS(Alltrim(Substr(cGetRet, INT(VAL(U_P_OCCURS(cgetret, "ultimaPagina", 2))) + 14, 5)), "true", 1) <> 0           
               lSairDoLaco := .T.
            Endif

            // Carrega o array aProtocolos
            For nI := 1 to Len(oJson:MOVIMENTACOES)
                If oJson:MOVIMENTACOES[nI]:CATEGORIA == 'TED_RECEBIDA' .OR. ;
                   oJson:MOVIMENTACOES[nI]:CATEGORIA == 'PIX_TRANSFERENCIA_RECEBIDA'

                   // Verifica se ID/Cliente/Valor já estão contidos no array aProtocolos
                   lJaTem := .F.
                   For nContar = 1 to Len(aProtocolos)
                       If Alltrim(aProtocolos[nContar,4]) == Alltrim(oJson:MOVIMENTACOES[nI]:ID)
                          lJaTem := .T.
                          Exit 
                       Endif
                   Next nContar    

                   // Se já existe, despreza e lê próximo registro do Json
                   If lJaTem == .T.
                      Loop
                   Endif   

                   // Verifica se o ID recebido já foi  baixado na SE1
                   IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )       

                   cSql := ""
                   cSql := "SELECT E1_FILIAL ,"
                   cSql += "       E1_PREFIXO,"
                   cSql += "       E1_NUM    ,"
                   cSql += "       ISNULL(CAST(CAST(E1_IDVOTOR AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS E1_IDVOTOR"
                   cSql += "  FROM " + RetSqlName("SE1")
                   cSql += " WHERE E1_IDVOTOR LIKE '%" + Alltrim(oJson:MOVIMENTACOES[nI]:ID) + "%'"
                   cSql += "   AND D_E_L_E_T_ = ''"                   
                   dbUseArea(.T.,"TOPCONN",TCGenQry(,,cSql),"T_SE1", .F., .T.) // Busca o cnpj pela raiz

                   // Se achar registro com o ID, despreza o registro
                   If !T_SE1->( EOF() )
                      Loop
                   Endif

                   // Alimenta o array aProtocolos 
                   aadd(aProtocolos,{oJson:MOVIMENTACOES[nI]:NUMERODOCUMENTO  ,; // 01 - Nº do Documento
                                     oJson:MOVIMENTACOES[nI]:NSU              ,; // 02 - Nº do NSU
                                     SubStr(oJson:MOVIMENTACOES[nI]:DATA,0,10),; // 03 - Data da Movimentação
                                     oJson:MOVIMENTACOES[nI]:ID               ,; // 04 - Nº do ID
                                     oJson:MOVIMENTACOES[nI]:VALOR            ,; // 05 - Valor do Registro
                                     oJson:MOVIMENTACOES[nI]:DESCRICAO        }) // 06 - Nome do Cliente
                EndIf 
            Next nI 
         Else 
   
            // Contador de vezes para saída do laço caso o lSairDoLaco não fique .T.            
            nQtdVezes += 1

            // Grava o processamento em uma tabela de LOG
            cMsgDet := "Nao foi possivel deserializar o retorno do extrato"
       	 
            U_ZENA010(''                               ,; // Campos Chave
      	        	    "APIVOTORAN"                     ,; // Rotina executada
    		             Date()                           ,; // Data da execucao
    		             Time()                           ,; // Hora da execucao
    		             "Deserialize do Extrato com erro",; // Mensagem resumida
    		             cMsgDet                          ,; // Mensagem detalhada
    		             "POST"                           ,; // Tipo de operacao
    		             "2"                              ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
    		             cPostRet)	 					   // Estrutura Json retornada na requisicao
         EndIf 

      Else

         // Contador de vezes para saída do laço caso o lSairDoLaco não fique .T.
         nQtdVezes += 1

         // Grava o processamento em uma tabela de LOG
         cMsgDet := "Erro retorno da API no comando e consulta extrato - Erro: " + Alltrim(Str(HTTPGetStatus(cHeaderList)))

   	   U_ZENA010(''                        ,; // Campos Chave
   	       	    "APIVOTORAN"              ,; // Rotina executada
   		          Date()                    ,; // Data da execucao
   		          Time()                    ,; // Hora da execucao
   		          "Erro na Consulta Extrato",; // Mensagem resumida
   		          cMsgDet                   ,; // Mensagem detalhada
   		          "POST"                    ,; // Tipo de operacao
   		          "2"                       ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
   		          cGetRet)	 	 		     // Estrutura Json retornada na requisicao
      EndIf 

   ENDDO   

Return (.T.)

// Função que trata o array aProtocolos gerando o array aFaturas
User Function GetProtocolos()

   Local aHeadOut    := {}  // Recebe o tipo de conteúdo
   Local cUrl        := ''  // Seta a url da requisição
   Local cPostRet    := ''  // Retorno do post
   Local cMsgDet     := ''  // Recebe detalhamento para log
   Local cHeaderList := ''  // Recebe o status da solicitação
   Local nTimeOut    := 120 // Tempo de espera 
   Local nI          := 0   // Contadores
   Local oJson              // Recebe a Deserialização do Json retornado pela API

   // Inicializa o array aFaturas
   aFaturas := {}

   // Adiciona o conteúdo que será enviado
   Aadd(aHeadOut,'Accept: */*') 
   Aadd(aHeadOut,'Content-Type: application/json')
   Aadd(aHeadOut, "Authorization: Bearer " + pToken)

   cUrl := 'https://api.bancovotorantim.com.br/v2/parceiros/fintech/protocolo/obter'

   For nI := 1 to Len(aProtocolos)
       cBody := '{"cnpjSolicitante": "14096190000105",'
       cBody += '"dataMovimento": "' + aProtocolos[nI][3] + '",'
        
       If Empty(aProtocolos[nI][1])
           cBody += '"numeroProtocoloSolicitacaoCliente": "' + aProtocolos[nI][2] + '"'
       Else 
           cBody += '"numeroProtocoloSolicitacao": "' + aProtocolos[nI][1] + '"}'
       EndIf 
        
       cPostRet := HTTPPost(cUrl, '', cBody, nTimeOut, aHeadOut, cHeaderList) // Envia a solicitação

       If At('erro',cPostRet) == 0 .And. Substr(cPostRet,01,01) == "{"
          If FWJsonDeserialize(cPostRet,@oJson)
             Do Case // Valida CNPJ/CPF para adicionar '0' na busca
                Case len(oJson:REMETENTE:NUMERODOCUMENTO) == 13 
                     oJson:REMETENTE:NUMERODOCUMENTO := "0" + oJson:REMETENTE:NUMERODOCUMENTO
                Case len(oJson:REMETENTE:NUMERODOCUMENTO) == 12
                     oJson:REMETENTE:NUMERODOCUMENTO := "00" + oJson:REMETENTE:NUMERODOCUMENTO
                Case len(oJson:REMETENTE:NUMERODOCUMENTO) == 10
                     oJson:REMETENTE:NUMERODOCUMENTO := "0" + oJson:REMETENTE:NUMERODOCUMENTO
                Case len(oJson:REMETENTE:NUMERODOCUMENTO) == 09
                     oJson:REMETENTE:NUMERODOCUMENTO := "00" + oJson:REMETENTE:NUMERODOCUMENTO
             EndCase
                
             aadd(aFaturas,{oJson:REMETENTE:NUMERODOCUMENTO   ,;
                            oJson:DADOSMOVIMENTACAO:VALOR     ,;
                            StrTran(aProtocolos[nI][3],'-',''),;
                            oJson:REMETENTE:NOME              ,;
                            aProtocolos[nI,04]})

          Else 

             // Considera os ID que não foram encontrados para serem listados no Excel na aba Não Encontrados
             aadd(aFaturas,{"PIX"                             ,;
                            aProtocolos[nI][05]               ,;
                            StrTran(aProtocolos[nI][3],'-',''),;
                            aProtocolos[nI][06]               ,;
                            aProtocolos[nI][04]               })

             // Grava o processamento em uma tabela de LOG
             cMsgDet := "Nao foi possivel deserializar o retorno dos protocolos"
      	     
             U_ZENA010(''                               ,; // Campos Chave
   	          	     "APIVOTORAN"                     ,; // Rotina executada
	        	           Date()                           ,; // Data da execucao
	        	           Time()                           ,; // Hora da execucao
	        	           "Deserialize do Extrato com erro",; // Mensagem resumida
	        	           cMsgDet                          ,; // Mensagem detalhada
	        	           "POST"                           ,; // Tipo de operacao
	        	           "2"                              ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
	        	           "")	       						        // Estrutura Json retornada na requisicao
          EndIf  
       Else

          // Considera os ID que não foram encontrados para serem listados no Excel na aba Não Encontrados
          aadd(aFaturas,{"PIX"                             ,;
                         aProtocolos[nI][05]               ,;
                         StrTran(aProtocolos[nI][3],'-',''),;
                         aProtocolos[nI][06]               ,;
                         aProtocolos[nI][04]               })

          // Grava o processamento em uma tabela de LOG
          cMsgDet := "O retorno de nº " + Alltrim(Str(nI)) + " não retorno um Json"
          U_ZENA010(''                              ,; // Campos Chave
	         		"APIVOTORAN"                      ,; // Rotina executada
	        		   Date()                            ,; // Data da execucao
	        		   Time()                            ,; // Hora da execucao
	        		   "Retorno Api - Formato não Json"  ,; // Mensagem resumida
	        		   cMsgDet                           ,; // Mensagem detalhada
	        		   "POST"                            ,; // Tipo de operacao
	        		   "2"                               ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
	        		   "")	    						          // Estrutura Json retornada na requisicao
       EndIf 
    
   Next nI 

Return (.T.)

// Função que realiza as baixas dos titulos Votorantim
User Function BaixasVotorantim()

   Local cBusca     := ''
   Local cHist      := ''
 //Local cNome      := ''
   Local aTitulos   := {}
   Local aPagamento := {}
   Local nI,nH      := 0
   Local nValTot    := 0
   Local lBaixa     := .F.
   Local aFaturas   := {}
   Local _nHa		:= Nil
   Local cLinha	    := "" 
   
   Private lMsErroAuto := .F. // Valida ExecAuto

   Private aBaixadas  := {}
   Private aNaoEncon  := {}
 
   SET DATE BRITISH 
   SET CENTURY ON 

   PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101  " MODULO "FIN" TABLES "SE1","SE5","SA1","SA2","SZ0","SA6"

   // Carrega o array aFaturas
   cCaminho := "\Votorantim\fatvotorantim.txt"
   
   If (_nHa := FT_FUse(AllTrim(Alltrim(cCaminho))))== -1
	  //help(" ",1,"NOFILEIMPOR")
      MsgAlert("Erro ao abrir o arquivo")
   	  Return(.T.)
   EndIf
	
   FT_FGOTOP()

   While !FT_FEOF()

      cLinha := FT_FREADLN()

      aadd(aFaturas,{U_P_CORTA(cLinha, "|", 1)     ,;
                     VAL(U_P_CORTA(cLinha, "|", 2)),;
                     U_P_CORTA(cLinha, "|", 3)     ,;
                     U_P_CORTA(cLinha, "|", 4)     ,;
                     U_P_CORTA(cLinha, "|", 5)     })
      FT_FSKIP()

   Enddo

   FT_FUSE()

   For nI := 1 to Len(aFaturas)

       // Valida novamente o Id do depósito para evitar erros de duplicidade
       IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )       
       cSql := ""
       cSql := "SELECT E1_FILIAL ,"
       cSql += "       E1_PREFIXO,"
       cSql += "       E1_NUM    ,"
       cSql += "       ISNULL(CAST(CAST(E1_IDVOTOR AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS E1_IDVOTOR"
       cSql += "  FROM " + RetSqlName("SE1")
       cSql += " WHERE E1_IDVOTOR LIKE '%" + aFaturas[nI][05] + "%'"
       cSql += "   AND D_E_L_E_T_ = ''"                   
       dbUseArea(.T.,"TOPCONN",TCGenQry(,,cSql),"T_SE1", .F., .T.) // Busca o cnpj pela raiz

       // Se achar registro com o ID, despreza o registro
       If !T_SE1->( EOF() )
          Loop
       Endif

       // Se recebimento PIX, carrega para o arrau aNaoEncon para ser listado no Excel
       If Upper(Alltrim(aFaturas[nI][01])) == "PIX"
          nao_Nome  := "PIX RECEBIDO NÃO IDENTIFICADO"
          nao_cnpj  := aFaturas[nI][04]
          nao_valor := AllTrim(Str(aFaturas[nI][02]))             
          nao_Data  := Substr(aFaturas[nI][03],07,02) + "/" + ;
                       Substr(aFaturas[nI][03],05,02) + "/" + ;
                       Substr(aFaturas[nI][03],01,04)
          ConOut("3 - Fatura Recebimento PIX")
          aadd(aNaoEncon,{nao_Data ,; // 01 - Data
                          nao_Nome ,; // 02 - Nome
                          nao_Valor,; // 03 - Valor
                          nao_CNPJ }) // 04 - CNPJ/CPF
          Loop
       Endif   

       IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )
       cBusca := ""
       cBusca := "SELECT *"
       cBusca += "  FROM " + RetSqlName("SE1") + " SE1 "
       cBusca += " WHERE D_E_L_E_T_ <> '*'"
       cBusca += "   AND E1_VALOR    = '"   + Alltrim(Str(aFaturas[nI][02])) + "'"
       cBusca += "   AND E1_ZENCNPJ LIKE '" + SubStr(aFaturas[nI][01],1,8) + "%'"
       cBusca += "   AND E1_BAIXA    = ''"
       cBusca += "   AND E1_EMISSAO <= '"   + aFaturas[nI][03] + "'"
       cBusca += "   AND E1_VENCREA  < '20300101'"
       cBusca += "   AND E1_PREFIXO <> 'MAN'"
       cBusca += " ORDER BY E1_VENCREA"
        
       dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.) // Busca o cnpj pela raiz
       ConOut(cBusca)

       aTitulos := {}
       WHILE T_SE1->(!EOF())                        
          __Data := Ctod(Substr(aFaturas[nI][3],07,02) + "/" + ;
                         Substr(aFaturas[nI][3],05,02) + "/" + ;
                         Substr(aFaturas[nI][3],01,04))

          Aadd(aTitulos,{T_SE1->E1_PREFIXO                  ,; // 01
                         T_SE1->E1_NUM                      ,; // 02
                         T_SE1->E1_TIPO                     ,; // 03
                         T_SE1->E1_PARCELA                  ,; // 04
                         T_SE1->E1_LOJA                     ,; // 05
                         T_SE1->E1_CLIENTE                  ,; // 06
                         __Data                             ,; // 07
                         Val(Alltrim(Str(aFaturas[nI][02]))),; // 08
                         T_SE1->E1_NUMBOR                   ,; // 09
                         T_SE1->E1_NOMCLI                   ,; // 10
                         T_SE1->E1_ZENCTRO                  ,; // 11
                         T_SE1->E1_EMISSAO                  ,; // 12
                         T_SE1->E1_VENCREA                  ,; // 13
                         T_SE1->E1_NFELETR                  ,; // 14
                         T_SE1->E1_FMRCALT                  ,; // 15
                         aFaturas[nI][05]                   }) // 16
          T_SE1->(dbSkip())
       EndDo

       If len(aTitulos) > 0                                            // Caso tenha mais de uma fatura se dara baixa na mais antiga
          lMsErroAuto := .F.                                           // Reseta o MsErroAuto para a próxima Baixa
          ConOut("2 - Tentativa de baixa. Fatura: " + aTitulos[1][2])  // aTitulos sempre com [1][x] para baixar a mais antiga
          cHist := "VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA"
          aPagamento := {{"E1_PREFIXO"  , PadR(aTitulos[1][1],TAMSX3("E1_PREFIXO")[1]), Nil },;
                         {"E1_NUM"      , PadR(aTitulos[1][2],TAMSX3("E1_NUM"    )[1]), Nil },;
                         {"E1_TIPO"     , PadR(aTitulos[1][3],TAMSX3("E1_TIPO"   )[1]), Nil },;
                         {"E1_PARCELA"  , PadR(aTitulos[1][4],TAMSX3("E1_PARCELA")[1]), Nil },;
                         {"E1_LOJA"     , PadR(aTitulos[1][5],TAMSX3("E1_LOJA"   )[1]), Nil },;
                         {"E1_CLIENTE"  , PadR(aTitulos[1][6],TAMSX3("E1_CLIENTE")[1]), Nil },;
                         {"AUTMOTBX"    , "NOR"                                       , Nil },;
                         {"AUTBANCO"    , "655"                                       , Nil },;
                         {"AUTAGENCIA"  , "0001 "                                     , Nil },;
                         {"AUTCONTA"    , "1020516   "                                , Nil },;
                         {"AUTDTBAIXA"  , aTitulos[1][7]                              , Nil },;
                         {"AUTDTCREDITO", aTitulos[1][7]                              , Nil },;
                         {"AUTHIST"     , cHist                                       , Nil },;
                         {"AUTJUROS"    , 0                                           , Nil,.T.},;
                         {"AUTVALREC"   , aTitulos[1][8]                              , Nil }}

          MSExecAuto({|x,y| Fina070(x,y)},aPagamento,3)

          // ExecAuto altera a variável em caso de erro
          If lMsErroAuto                                                
             ConOut("3 - Erro no Exec Auto")
          Else 
             ConOut("3 - Fatura Paga")
                    
             // Altera registro de Status para buscar no relatório
             DbSelectArea("SE1")  
	  		    DbSetOrder(5)        // E1_FILIAL+E1_NUMBOR+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
             If dbseek(xFilial("SE1") + aTitulos[1][9] + aTitulos[1][10] + aTitulos[1][1] +;
                                        aTitulos[1][2] + aTitulos[1][4]  + aTitulos[1][3])
	    		    If SE1->E1_ZENFMRC <> "5"
                   RecLock("SE1",.F.)
                   SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                   SE1->E1_ZENFMRC := "5"                        // Altera a Forma de Recebimento para Depósito
                   SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                   SE1->E1_FMRCALT := "X"                        // Se foi alterado o E1_ZENFMRC
                   SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                   SE1->E1_IDVOTOR := SE1->E1_IDVOTOR + ;        // ID do Título
                                      aTitulos[1][16] + ","      
                   MsUnLock()

                   aadd(aBaixadas,{aTitulos[1][01],; // 01 - Prefixo
                                   aTitulos[1][03],; // 02 - Tipo
                                   aTitulos[1][02],; // 03 - Fatura
                                   aTitulos[1][11],; // 04 - Contrato
                                   aTitulos[1][10],; // 05 - Nome Cliente
                                   aTitulos[1][08],; // 06 - Valor
                                   aTitulos[1][05],; // 07 - Loja
                                   aTitulos[1][06],; // 08 - Código Cliente
                                   aTitulos[1][12],; // 09 - Emissão
                                   aTitulos[1][13],; // 10 - Vencimento
                                   aTitulos[1][07],; // 11 - Baixa
                                   aTitulos[1][14],; // 12 - NF Eletrônica
                                   aTitulos[1][15]}) // 13 - FR Alterado
                Else 
                   RecLock("SE1",.F.)
                   SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                   SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                   SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                   SE1->E1_IDVOTOR := SE1->E1_IDVOTOR + ;        // ID do Título
                                      aTitulos[1][16] + ","
                   MsUnLock()

                   aadd(aBaixadas,{aTitulos[1][01],; // 01 - Prefixo
                                   aTitulos[1][03],; // 02 - Tipo
                                   aTitulos[1][02],; // 03 - Fatura
                                   aTitulos[1][11],; // 04 - Contrato
                                   aTitulos[1][10],; // 05 - Nome Cliente
                                   aTitulos[1][08],; // 06 - Valor
                                   aTitulos[1][05],; // 07 - Loja
                                   aTitulos[1][06],; // 08 - Código Cliente
                                   aTitulos[1][12],; // 09 - Emissão
                                   aTitulos[1][13],; // 10 - Vencimento
                                   aTitulos[1][07],; // 11 - Baixa
                                   aTitulos[1][14],; // 12 - NF Eletrônica
                                   aTitulos[1][15]}) // 13 - FR Alterado
                Endif
   		        SE1->(dbCloseArea())
             EndIf
          EndIf
       ElseIf len(aTitulos) == 0
          
          lBaixa := .F.    
          
          IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )
          
          cBusca := ""
          cBusca := "SELECT *"
          cBusca += "  FROM " + RetSqlName("SE1") + " SE1 "
          cBusca += " WHERE D_E_L_E_T_ <> '*'"
          cBusca += "   AND E1_ZENCNPJ LIKE '" + SubStr(aFaturas[nI][01],1,8) + "%'"
          cBusca += "   AND E1_BAIXA    = ''"
          cBusca += "   AND E1_EMISSAO <= '" + aFaturas[nI][03] + "'"
          cBusca += "   AND E1_VENCREA  < '20300101'"
          cBusca += "   AND E1_PREFIXO <> 'MAN'"
          cBusca += " ORDER BY E1_VENCREA"

          dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.)
          ConOut(cBusca)

          While T_SE1->(!EOF()) .AND. lBaixa == .F. 

             DbSelectArea("SE1") // Busca
	          DbSetOrder(32)

             If dbseek(PadR(Substr(cFilAnt,01,02),TAMSX3("E1_FILIAL")[1]) + AllTrim(Str(T_SE1->E1_ZENCHVU)) ) .AND. ;
                                   T_SE1->E1_SALDO <> 0 .AND. AllTrim(Str(T_SE1->E1_ZENCHVU)) <> '0'

                aTitulos := {}
                nValTot := 0
                    
                While T_SE1->E1_ZENCHVU == SE1->E1_ZENCHVU
                   nValTot := SE1->E1_VALOR + nValTot
                   Aadd(aTitulos,{SE1->E1_PREFIXO  ,; // 01
                                  SE1->E1_NUM      ,; // 02
                                  SE1->E1_TIPO     ,; // 03
                                  SE1->E1_PARCELA  ,; // 04
                                  SE1->E1_LOJA     ,; // 05
                                  SE1->E1_CLIENTE  ,; // 06
                                  aFaturas[nI][03] ,; // 07
                                  SE1->E1_SALDO    ,; // 08
                                  SE1->E1_NUMBOR   ,; // 09
                                  SE1->E1_NOMCLI   ,; // 10
                                  SE1->E1_ZENCTRO  ,; // 11
                                  SE1->E1_EMISSAO  ,; // 12
                                  SE1->E1_VENCREA  ,; // 13
                                  SE1->E1_NFELETR  ,; // 14
                                  SE1->E1_FMRCALT  ,; // 15
                                  aFaturas[nI][05] })
                   SE1->(dbSkip())
                EndDo 

                If Val(Alltrim(Str(aFaturas[nI][02]))) == nValTot
                        
                   For nH := 1 to len(aTitulos) 
                        
                       lMsErroAuto := .F. // Reseta o MsErroAuto para a próxima Baixa
                       ConOut("2 - Tentativa de baixa conjunta. Fatura: "+aTitulos[nH][2])
                       cHist := "VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA"
                            
                       aPagamento := {}
                       aPagamento := {{"E1_PREFIXO"  , PadR(aTitulos[nH][1],TAMSX3("E1_PREFIXO")[1]), Nil },;
                                      {"E1_NUM"      , PadR(aTitulos[nH][2],TAMSX3("E1_NUM"    )[1]), Nil },;
                                      {"E1_TIPO"     , PadR(aTitulos[nH][3],TAMSX3("E1_TIPO"   )[1]), Nil },;
                                      {"E1_PARCELA"  , PadR(aTitulos[nH][4],TAMSX3("E1_PARCELA")[1]), Nil },;
                                      {"E1_LOJA"     , PadR(aTitulos[nH][5],TAMSX3("E1_LOJA"   )[1]), Nil },;
                                      {"E1_CLIENTE"  , PadR(aTitulos[nH][6],TAMSX3("E1_CLIENTE")[1]), Nil },;
                                      {"AUTMOTBX"    , "NOR"                                        , Nil },;
                                      {"AUTBANCO"    , "655"                                        , Nil },;
                                      {"AUTAGENCIA"  , "0001 "                                      , Nil },;
                                      {"AUTCONTA"    , "1020516   "                                 , Nil },;
                                      {"AUTDTBAIXA"  , CtoD(aTitulos[nH][7])                        , Nil },;
                                      {"AUTDTCREDITO", CtoD(aTitulos[nH][7])                        , Nil },;
                                      {"AUTHIST"     , cHist                                        , Nil },;
			                             {"AUTJUROS"    , 0                                            , Nil,.T.},;
                                      {"AUTVALREC"   , aTitulos[nH][8]                              , Nil }}

                       MSExecAuto({|x,y| Fina070(x,y)},aPagamento,3)

                       // ExecAuto altera a variável em caso de erro
                       If lMsErroAuto                                                
                          Alert("Fatura "+aTitulos[nH][2]+" apresentou erro.")
                          // Exibe janela com erro do ExecAuto
                          Mostraerro()                                              
                          ConOut("3 - Erro no Exec Auto")
                       Else 
                          lBaixa := .T.
                          ConOut("3 - Fatura Paga")

                          DbSelectArea("SE1")   // Altera registro de Status para buscar no relatório
   	    	           	  DbSetOrder(5)         // E1_FILIAL+E1_NUMBOR+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
                          If dbseek(xFilial("SE1") + aTitulos[nH][9] + aTitulos[nH][10] + aTitulos[nH][1] +;
                                                     aTitulos[nH][2]+aTitulos[nH][4]+aTitulos[nH][3])
	      	              	  If SE1->E1_ZENFMRC <> "5"
                                RecLock("SE1",.F.)
                                SE1->E1_HIST    := cHist                // Adiciona o Histórico que não estava passando no ExecAuto
                                SE1->E1_ZENFMRC := "5"                  // Altera a Forma de Recebimento para Depósito
                                SE1->E1_BXVOTOR := Date()               // Data de baixa do arquivo para relatório
                                SE1->E1_IDVOTOR := SE1->E1_IDVOTOR  + ; // ID do Registros
                                                   aTitulos[nH][16] + ","  
                                SE1->E1_FMRCALT := "X"                  // Se foi alterado o E1_ZENFMRC
                                SE1->E1_STATUS  := "X"                  // Altera Status para buscar no relatório
                                MsUnLock()

                                aadd(aBaixadas,{aTitulos[nH][01],; // 01 - Prefixo
                                                aTitulos[nH][03],; // 02 - Tipo
                                                aTitulos[nH][02],; // 03 - Fatura
                                                aTitulos[nH][11],; // 04 - Contrato
                                                aTitulos[nH][10],; // 05 - Nome Cliente
                                                aTitulos[nH][08],; // 06 - Valor
                                                aTitulos[nH][05],; // 07 - Loja
                                                aTitulos[nH][06],; // 08 - Código Cliente
                                                aTitulos[nH][12],; // 09 - Emissão
                                                aTitulos[nH][13],; // 10 - Vencimento
                                                aTitulos[nH][07],; // 11 - Baixa
                                                aTitulos[nH][14],; // 12 - NF Eletrônica
                                                aTitulos[nH][15]}) // 13 - FR Alterado
                             Else 
                                RecLock("SE1",.F.)
                                SE1->E1_HIST    := cHist                  // Adiciona o Histórico que não estava passando no ExecAuto
                                SE1->E1_BXVOTOR := Date()                 // Data de baixa do arquivo para relatório
                                SE1->E1_IDVOTOR := SE1->E1_IDVOTOR + ;    // ID do Registros
                                                   aTitulos[nH][16] + "," 
                                SE1->E1_STATUS  := "X"                    // Altera Status para buscar no relatório
                                MsUnLock()

                                aadd(aBaixadas,{aTitulos[nH][01],; // 01 - Prefixo
                                                aTitulos[nH][03],; // 02 - Tipo
                                                aTitulos[nH][02],; // 03 - Fatura
                                                aTitulos[nH][11],; // 04 - Contrato
                                                aTitulos[nH][10],; // 05 - Nome Cliente
                                                aTitulos[nH][08],; // 06 - Valor
                                                aTitulos[nH][05],; // 07 - Loja
                                                aTitulos[nH][06],; // 08 - Código Cliente
                                                aTitulos[nH][12],; // 09 - Emissão
                                                aTitulos[nH][13],; // 10 - Vencimento
                                                aTitulos[nH][07],; // 11 - Baixa
                                                aTitulos[nH][14],; // 12 - NF Eletrônica
                                                aTitulos[nH][15]}) // 13 - FR Alterado
                             Endif
   	                	     SE1->(dbCloseArea())
                          EndIf
                       EndIf
                   Next nH
                EndIf
             EndIf
             T_SE1->(DbSkip())
          EndDo

          If lBaixa == .F. 
             nao_Nome  := aFaturas[nI][04]
             nao_cnpj  := aFaturas[nI][01]
             nao_valor := AllTrim(Str(aFaturas[nI][02]))             
             nao_Data  := Substr(aFaturas[nI][03],07,02) + "/" + ;
                          Substr(aFaturas[nI][03],05,02) + "/" + ;
                          Substr(aFaturas[nI][03],01,04)
             ConOut("3 - Fatura nao encontrada para o CNPJ/CPF: " + AllTrim(aFaturas[nI][01]))
             aadd(aNaoEncon,{nao_Data ,; // 01 - Data
                             nao_Nome ,; // 02 - Nome
                             nao_Valor,; // 03 - Valor
                             nao_CNPJ }) // 04 - CNPJ/CPF
          EndIf
       Else
          nao_Nome  := aFaturas[nI][04]
          nao_cnpj  := aFaturas[nI][01]
          nao_valor := AllTrim(Str(aFaturas[nI][02]))             
          nao_Data  := Substr(aFaturas[nI][03],07,02) + "/" + ;
                       Substr(aFaturas[nI][03],05,02) + "/" + ;
                       Substr(aFaturas[nI][03],01,04)
          ConOut("3 - Fatura nao encontrada para o CNPJ/CPF: " + AllTrim(aFaturas[nI][01]))
          aadd(aNaoEncon,{nao_Data ,; // 01 - Data
                          nao_Nome ,; // 02 - Nome
                          nao_Valor,; // 03 - Valor
                          nao_CNPJ }) // 04 - CNPJ/CPF
      EndIf
      T_SE1->(dbCloseArea())
   Next nI        

   // Verifica se deve gerar relatório em excel dos resultados
   //If Len(aBaixadas) <> 0 .or. Len(aNaoEncon) <> 0
      GerExcelRes()
   //Endif    

   RESET ENVIRONMENT

Return 

// Função que gera arquivo Excel para envio de Email
Static Function GerExcelRes()
	
   Local cArqBaixa  := "\Votorantim\" + "RBaixaVot.xml"     // Diretório de destino
   Local cSql       := ""                                   // Elaboração Sql 
   Local oFWMsExcel := Nil                                  // Objeto do Excel
   Local oExcel	  := Nil                                  // Objeto do Excel
   Local nContar    := 0

   // Verifica se é a última rodagem do dia. Se for, ai gera o excel e envia por email
   // Esse processo será executado 3 x ao dia sendo gerado o Excel dos resultados somente 
   // na 3 execução.
   If Substr(time(),01,05) < "23:00"
      Return(.T.)
   Endif   

   cDataIni := Date()
   cDataFin := Date()

   // Elabora o arquivo Excel para os títulos Baixados
   oFWMsExcel := FWMSExcel():New()                               // Criando o objeto que irá gerar o conteúdo do Excel
     
   oFWMsExcel:AddworkSheet("Baixadas")                           // Abre uma Workspace do Excel
   oFWMsExcel:AddTable("Baixadas","Faturas")                     // Cria uma tabela
    
   oFWMsExcel:AddColumn("Baixadas","Faturas","Prefixo"     ,1,1) // Adicionando as colunas
   oFWMsExcel:AddColumn("Baixadas","Faturas","Tipo"        ,1,1) // 1,1 = Modo Texto 2,2 = Valor sem R$ 3,3 = Valor com R$
   oFWMsExcel:AddColumn("Baixadas","Faturas","Fatura"      ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Contrato"    ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Nome Cliente",1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Valor"       ,3,3)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Loja"        ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Cliente"     ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Emissão"     ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Vencimento"  ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","Baixa"       ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","NFe"         ,1,1)
   oFWMsExcel:AddColumn("Baixadas","Faturas","FR Alterado" ,1,1)

   // Pesquisa as baixas para a data 
   IIF( Select('T_CONSULTA')  !=0, QRYPRO->(DbCLoseArea()  ), ) 
   
   cSql := ""
   cSql := "SELECT E1_PREFIXO,"
   cSql += "       E1_TIPO   ,"
   cSql += "       E1_NUM    ,"
   cSql += "       E1_ZENCTRO,"
   cSql += "       E1_NOMCLI ,"
   cSql += "       E1_VALOR  ,"
   cSql += "       E1_LOJA   ,"
   cSql += "       E1_CLIENTE,"
   cSql += "       E1_EMISSAO,"
   cSql += "       E1_VENCREA,"
   cSql += "       E1_BAIXA  ,"
   cSql += "       E1_NFELETR,"
   cSql += "       E1_FMRCALT "
   cSql += "  FROM " + RetSqlName("SE1") + " SE1 "
   cSql += " WHERE D_E_L_E_T_ <> '*'"
   cSql += "   AND E1_HIST     = 'VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA'"
   cSql += "   AND E1_BXVOTOR BETWEEN '" + DTOS(cDataIni) + "' AND '" + DTOS(cDataFin) + "'"
   cSql += " ORDER BY E1_FMRCALT"                                                        
    
   dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), "T_CONSULTA", .F., .T.)

   T_CONSULTA->( DbGoTop() )

   WHILE !T_CONSULTA->( EOF() )
      oFWMsExcel:AddRow("Baixadas","Faturas",{T_CONSULTA->E1_PREFIXO,;
                                              T_CONSULTA->E1_TIPO   ,; 
                                              T_CONSULTA->E1_NUM    ,; 
                                              T_CONSULTA->E1_ZENCTRO,; 
                                              T_CONSULTA->E1_NOMCLI ,; 
                                              T_CONSULTA->E1_VALOR  ,; 
                                              T_CONSULTA->E1_LOJA   ,; 
                                              T_CONSULTA->E1_CLIENTE,; 
                                              T_CONSULTA->E1_EMISSAO,; 
                                              T_CONSULTA->E1_VENCREA,; 
                                              T_CONSULTA->E1_BAIXA  ,; 
                                              T_CONSULTA->E1_NFELETR,; 
                                              T_CONSULTA->E1_FMRCALT})
      T_CONSULTA->( DbSkip() )
   ENDDO

   // Elabora a aba de Título não encontrados
   oFWMsExcel:AddworkSheet("Não Encontrados") 											  	          // Cria uma nova aba
   oFWMsExcel:AddTable("Não Encontrados","Faturas não Encontradas") 						       // Criando a Tabela
	
   oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Nome Cliente"  ,1,1)  // Criando Colunas 
   oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","CNPJ/CPF"      ,1,1)
   oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Valor"         ,3,3)
   oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Data Movimento",1,1)
	
   For nContar = 1 to len(aNaoEncon) // Criando as Linhas
    	 oFWMsExcel:AddRow("Não Encontrados","Faturas não Encontradas",{aNaoEncon[nContar][2],;
                                                                      aNaoEncon[nContar][4],;
                                                                      aNaoEncon[nContar][3],;
                                                                      aNaoEncon[nContar][1]})
   Next nContar

   oFWMsExcel:Activate()                                                    // Ativando o arquivo e gerando o xml
   oFWMsExcel:GetXMLFile(cArqBaixa)
   oExcel := MsExcel():New()                                                // Abre uma nova conexão com Excel
   oExcel:WorkBooks:Open(cArqBaixa)                                         // Abre uma planilha
   oExcel:SetVisible(.T.)                                                   // Visualiza a planilha
   oExcel:Destroy()                                                         // Encerra o processo do gerenciador de tarefas

   // Envia Email com o arquivo em anexo
   cPara    := SuperGetMV("ZEN_BVOT", .F., '')
   cAssunto := "Baixas Automáticas Votorantim ref. a " + Dtoc(cDataIni)  // + " Até: " + Dtoc(cDataFin)
   cCorpo   := "Segue em anexo, arquivo com relação de Baixas de Faturas Votorantim realizadas em " + Dtoc(cDataIni) // + " a " + Dtoc(cDataFin)
   cAnexos  := "\Votorantim\RBaixaVot.xml|"
   lErro    := .F.
   lUsaTLS  := .T.

   // Envia para o programa que envia o email
   If !Empty(Alltrim(cPara))
      U_zzEnvMail(cPara, cAssunto, cCorpo, cAnexos, lErro, lUsaTLS)
   Endif   

Return(.T.)

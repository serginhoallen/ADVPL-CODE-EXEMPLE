
#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
#Include "TOTVS.ch"
#include "jpeg.ch"    
#INCLUDE "topconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "rwmake.ch"
#include "fileio.ch"
#INCLUDE "TbiConn.ch"  
#include "topconn.ch"
#include "RESTFUL.ch"

// ---------------------------------------------------------------------------------- //
// SOSYS                                                                              //
// ---------------------------------------------------------------------------------- //
// Referencia: BCO_BRASIL_APIS.PRW                                                    //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                        //
// ---------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                //
// Data......: 23/03/2021                                                             //
// Objetivo..: Registro, Baixas Boletos Banco do Brasil por Apis                      //
// Parâmetros: _Comando: 1 - Token                                                    //
//                       2 - Lista Boletos                                            // 
//                       3 - Registra Boleto de Cobrança                              //
//                       4 - Detalhe de Boleto Bancário                               //
//                       5 - Altera dados de um Boleto Bancário                       //
//                       6 - Baixa de Título                                          //
//          _Parametros: Array contendo os parâmetros Conforme Comando selecionado    //
// ---------------------------------------------------------------------------------- //

User Function BCO_BRASIL_APIS(_Comando, aParametros)

   Local oFont09        := TFont():New("Courier New",8,16,.T.,.F.,5,.T.,5,.T.,.F.)
   Local aParamPIX      := {}

   Private cNumTitulo   := Space(06)
   Private cNossoNume   := Space(20)
   Private oGet1
   Private oGet2

   Private cRetornoPost := ""
   Private oMemo1

   Private cTituloPIX   := Space(25)
   Private cPrefixoPIX  := Space(03)
   Private cDetalhePIX  := ""
   Private oGet1
   Private oGet2   
   Private oMemo1

   Private __Convenio  := ""
   Private __ChaveApli := ""
   Private __URLBoleto := ""
   Private __UrlToken  := ""
   Private __BaseToken := ""

   Private oDlg

   // Envia para o programa que pesquisa os parâmetros PIX para o banco
   aParamPIX := U_PAR_API_PIX("001", "4121", "5269")

   If aParamPIX[1,1] == 9
      cRetornoPost := "9 - " + aParamPIX[1,2]
      MsgAlert(cRetornoPost)              
      Return(cRetornoPost)
   Endif

   __Convenio  := aParamPIX[1,2]
   __ChaveApli := aParamPIX[1,3]
   __URLBoleto := aParamPIX[1,4]
   __UrlToken  := aParamPIX[1,5]
   __BaseToken := aParamPIX[1,6]

   // Define tela para a opção de Consulta Detalhe de Boleto Bancário
   Do Case

      // Realiza a consulta Detalhe Título PIX. 
      // Busca as informações do registro do Título junto ao Banco do Brasil
      Case _Comando == 4

           cTituloPIX   := SE1->E1_NUM
           cPrefixoPIX  := SE1->E1_PREFIXO

           DEFINE MSDIALOG oDlgPIX TITLE "Detalhe Título PIX" FROM C(178),C(181) TO C(623),C(911) PIXEL

           @ C(005),C(005) Say "Título a ser detalhado" Size C(054),C(008) COLOR CLR_BLACK PIXEL OF oDlgPIX
           @ C(005),C(069) Say "Prefixo"                Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgPIX

           @ C(015),C(005) MsGet oGet1 Var cTituloPIX   Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgPIX
           @ C(015),C(069) MsGet oGet2 Var cPrefixoPIX  Size C(022),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgPIX

           @ C(028),C(005) GET oMemo1  Var cDetalhePIX MEMO Size C(355),C(188)                Font oFont09  PIXEL OF oDlgPIX

           @ C(012),C(095) Button "Pesquisar" Size C(037),C(012) PIXEL OF oDlgPIX ACTION( RodaApiBB(4, cTituloPIX + "|" + cPrefixoPIX + "|" ))
           @ C(012),C(136) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlgPIX ACTION( cRetornoPost := "", oDlgPIX:End() )

           ACTIVATE MSDIALOG oDlgPIX CENTERED 

      OtherWise

           RodaApiBB(_Comando, aParametros)

   EndCase

Return(cRetornoPost)

Static Function RodaApiBB(_Comando, aParametros)

   Local cMensagem := ""

   Do Case
      Case _Comando == 1
           cMensagem := "Aguarde! Pesquisando Token ..."
      Case _Comando == 2
           cMensagem := "Aguarde! Pesquisando Lista de Boletos ..."
      Case _Comando == 3
           cMensagem := "Aguarde! Resgistrando Boleto ..."
      Case _Comando == 4
           cMensagem := "Aguarde! Detalhe Boleto bancário ..."
      Case _Comando == 5
           cMensagem := "Aguarde! Alterando Título ..."
      Case _Comando == 6
           cMensagem := "Aguarde! Baixando Título ..."
   EndCase
  
   MsgRun(cMensagem, "APIs Banco Brasil",{|| xRodaApiBB(_Comando, aParametros) })

Return(cRetornoPost)

// Função que consome API conforme opção selecionada
Static Function xRodaApiBB(_Comando, aParametros)

   Local _cURL     := ""  //GETMV("LFM_UXPM")   
   Local cBody     := ""
   Local aHeadOut  := {}
   Local cHeadRet  := ""
   Local nTimeOut  := 120
   Local cPostRet  := ""
   Local cTokenBB  := ""
   Local nContar   := 0
   Local cChavePIX := ""
   Local cDetalhe  := ""
   Local oMemo1

   Local  oFont14 := TFont():New("Courier New",,14,,.f.,,,,.f.,.f. )

   Private oDlgDetalhe

   cRetornoPost := ""

   Do Case 
      
      // Pesquisa o Token
      Case _Comando == 1       

           cRetornoPost := CaptaTokenBB()

           If cRetornoPost == "ERRO"
              cRetornoPost  := "9|Erro ao gerar o Token. Tente novamente."
           Endif

      // Pesquisa Lista de Boletos
      Case _Comando == 2       

           // -------------------------- //           
           // Parâmetros                 //
           // 01 - Indicador da Situação //
           // 02 - Agência Beneficiário  //
           // 03 - Conta Beneficiário    //
           // -------------------------- //

           // Consist dados para executar o comando
           If Empty(Alltrim(_Parametros))
              cRetornoPost := "9 - Parâmetros para executar a lista de Boletos não foram informados. Verifique!"
              MsgAlert(cRetornoPost)              
              Return(cRetornoPost)
           Endif   

           // Consiste Indicador de Situação
           If Empty(Alltrim(U_P_CORTA(_Parametros, "|", 1)))
              cRetornoPost := "9 - Parâmetro Indicador de Situação não foi informado. Verifique!"
              MsgAlert(cRetornoPost)              
              Return(cRetornoPost)
           Endif   
              
           // Consiste Agência do Beneficiário   
           If Empty(Alltrim(U_P_CORTA(_Parametros, "|", 2)))
              cRetornoPost := "9 - Parâmetro Agência do Beneficiário não foi informado. Verifique!"
              MsgAlert(cRetornoPost)              
              Return(cRetornoPost)
           Endif   

           // Consiste Conta do Beneficiário   
           If Empty(Alltrim(U_P_CORTA(_Parametros, "|", 3)))
              cRetornoPost := "9 - Parâmetro Conta do Beneficiário não foi informado. Verifique!"
              MsgAlert(cRetornoPost)              
              Return(cRetornoPost)
           Endif   

           // Captura o Token a ser utilizado
           cTokenBB := CaptaTokenBB()

           If cTokenBB == "ERRO"
              cRetornoPost  := "9|Erro ao gerar o Token. Tente novamente."
              Return(cRetornoPost)
           Endif

           // -------------------------------------------------------------------------- //
           // URL Lista Boletos                                                          //
           // _cURL := ""                                                                //
           // _cURL := "https://api.hm.bb.com.br/cobrancas/v2/boletos"                   //
           // _cURL += "?gw-dev-app-key=d27bc77901ffab701361e17d50050556b931a5bc"        //
           // _cURL += "&indicadorSituacao="   + Alltrim(U_P_CORTA(_Parametros, "|", 1)) //
           // _cURL += "&agenciaBeneficiario=" + Alltrim(U_P_CORTA(_Parametros, "|", 2)) //
           // _cURL += "&contaBeneficiario="   + Alltrim(U_P_CORTA(_Parametros, "|", 3)) //
           // -------------------------------------------------------------------------- //
           _cURL := ""
           _cURL := __URLBOLETO
           _cURL += "?gw-dev-app-key=" + __CHAVEAPI
           _cURL += "&indicadorSituacao="   + Alltrim(U_P_CORTA(_Parametros, "|", 1))
           _cURL += "&agenciaBeneficiario=" + Alltrim(U_P_CORTA(_Parametros, "|", 2))
           _cURL += "&contaBeneficiario="   + Alltrim(U_P_CORTA(_Parametros, "|", 3))

           aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
           aadd(aHeadOut, "content-type: application/json")

           // Envia a solicitação
           cPostRet := HTTPGet(_cURL, '', nTimeOut, aHeadOut, @cHeadRet)

           // Trata o retorno
           cPostRet := Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', "")

           cRetornoPost := cPostRet

           MsgAlert(cRetornoPost)

      // Realiza o Registro de Boleto junto ao Banco do Brasil
      Case _Comando == 3

           // Captura o Token a ser utilizado
           cTokenBB := CaptaTokenBB()

           If cTokenBB == "ERRO"
              cRetornoPost  := "9|Erro ao gerar o Token. Tente novamente."
              Return(cRetornoPost)
           Endif

           // Calcula a data de Expiração para Juros e multas
           _DataExpiracao := Strtran(Dtoc(Ctod(Strtran(aParametros[1,2], ".", "/")) + 90), "/", ".")

           // -------------------------------------------------------------------- //
           // URL Para Registrar Boleto                                            //
           // _cURL := ""                                                          //
           // _cURL := "https://api.hm.bb.com.br/cobrancas/v2/boletos"             //
           // _cURL += "?gw-dev-app-key=d27bc77901ffab701361e17d50050556b931a5bc"  //
           // -------------------------------------------------------------------- //

           // Elabora URL para o comando de registro do boleto bancário
           _cURL := ""
           _cURL := Substr(__URLBOLETO,01,(LEN(__URLBOLETO) - 1))
           _cURL += "?gw-dev-app-key=" + __CHAVEAPLI

           // Cria o Json para registrar o Boleto
           cBody := ""
           cBody := '{'
           cBody += '"numeroConvenio": ' + __CONVENIO + ','
           cBody += '"numeroCarteira": 17,'
	        cBody += '"numeroVariacaoCarteira": 19,'
	        cBody += '"codigoModalidade": 1,'
	        cBody += '"dataEmissao": "'    + aParametros[1,1] + '",'
	        cBody += '"dataVencimento": "' + aParametros[1,2] + '",'
	        cBody += '"valorOriginal": '   + aParametros[1,3] + ' ,'
	        cBody += '"valorAbatimento": ' + aParametros[1,4] + ' ,'
	        cBody += '"quantidadeDiasProtesto": 0,'
	        cBody += '"quantidadeDiasNegativacao": 0,'
	        cBody += '"orgaoNegativador": 10,'
	        cBody += '"indicadorAceiteTituloVencido": "S",'
	        cBody += '"numeroDiasLimiteRecebimento": 90,'
	        cBody += '"codigoAceite": "A",'
	        cBody += '"codigoTipoTitulo": 2,'
	        cBody += '"descricaoTipoTitulo": "DM",'
	        cBody += '"indicadorPermissaoRecebimentoParcial": "N",'
	        cBody += '"numeroTituloBeneficiario": "'    + aParametros[1,5] + '",'
	        cBody += '"campoUtilizacaoBeneficiario": "' + aParametros[1,6] + '",'
	        cBody += '"numeroTituloCliente": "'         + aParametros[1,7] + '",'
	        cBody += '"mensagemBloquetoOcorrencia": "'  + aParametros[1,8] + '",'
	        cBody += '"desconto": {'
	        cBody += '             "tipo": '            + aParametros[01,09] + ','
		     cBody += '             "dataExpiracao": "'  + aParametros[01,10] + '",'
		     cBody += '             "porcentagem": '     + aParametros[01,11] + ','
		     cBody += '             "valor": '           + aParametros[01,12] 
	        cBody += '},'
       	  cBody += '"jurosMora": {'
		     cBody += '              "tipo": '           + aParametros[01,13] + ','
		     cBody += '              "porcentagem": '    + aParametros[01,14] + ','
		     cBody += '              "valor": '          + aParametros[01,15] 
	        cBody += '},'
           cBody += '"multa": {'
		     cBody += '          "tipo": '               + aParametros[01,16] + ','
		     cBody += '          "data": "'              + aParametros[01,17] + '",'
		     cBody += '          "porcentagem": '        + aParametros[01,18] + ','
		     cBody += '          "valor": '              + aParametros[01,19] 
	        cBody += '},'
	        cBody += '"pagador": {'
		     cBody += '            "tipoInscricao": '   + aParametros[01,20] + ','
		     cBody += '            "numeroInscricao": ' + aParametros[01,21] + ','
		     cBody += '            "nome": "'           + aParametros[01,22] + '",'
		     cBody += '            "endereco": "'       + aParametros[01,23] + '",'
		     cBody += '            "cep": '             + aParametros[01,24] + ','
		     cBody += '            "cidade": "'         + aParametros[01,25] + '",'
		     cBody += '            "bairro": "'         + aParametros[01,26] + '",'
		     cBody += '            "uf": "'             + aParametros[01,27] + '",'
		     cBody += '            "telefone": "'       + aParametros[01,28] + '"'
	        cBody += '},'
	        cBody += '"indicadorPix": "S"'
           cBody += '}'

           // Carrega o Header
           aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
           aadd(aHeadOut, "content-type: application/json")

           // Envia a solicitação
           cPostRet := HTTPPost(_cURL, '', cBody, nTimeOut, aHeadOut, @cHeadRet)

           // Trata o retorno
           cPostRet  := Strtran(Strtran(Strtran(Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', ""), CHR(13), ""), CHR(10), ""), CHR(9), "")
           cPostRet  := cPostRet + ','
           cChavePIX := ""

           For nContar = 1 to U_P_OCCURS(cPostRet, ",", 1)
               _StringSeparada := U_P_CORTA(cPostRet, ",", nContar) + ":"
               If Alltrim(U_P_CORTA(_StringSeparada, ":", 1)) == "erros"
                  _StringSeparada := U_P_CORTA(cPostRet, ",", 3) + ":"
                  cChavePIX := "9|" + Alltrim(U_P_CORTA(_StringSeparada, ":", 2))
                  Exit
               Else   
                  If Alltrim(U_P_CORTA(_StringSeparada, ":", 1)) == "url"
                     cURLPIX := Alltrim(U_P_CORTA(_StringSeparada, ":", 2))
                  Endif   
                  If Alltrim(U_P_CORTA(_StringSeparada, ":", 1)) == "emv"
                     cChavePIX := "0|" + Alltrim(U_P_CORTA(_StringSeparada, ":", 2))
                     Exit
                  Endif
               Endif   
           Next nContar       

           If Empty(Alltrim(cChavePIX))
              cRetornoPost := "9|Houve erro desconhecido ao registrar o boleto no Banco."
           Else
              cRetornoPost := cChavePIX 
           Endif   

      // Detalhe Boleto bancário
      Case _Comando == 4       

           // Checar aqui se o título é do banco do Brasil e Tem PIX gravado no campo E1_ZPIX
           // aParametros := 000 + Convenio + Nosso Número
           
           // Verifica se o título a ser detalhado foi informado
           If Empty(Alltrim(U_P_CORTA(aParametros, "|", 1)))
              MsgAlert("Nº do Título PIX a ser detalhado não foi informado. Verifique!")
              Return(.T.)
           Endif    

           If Empty(Alltrim(U_P_CORTA(aParametros, "|", 2)))
              MsgAlert("Prefixo do Título PIX a ser detalhado não foi informado. Verifique!")
              Return(.T.)
           Endif    

           // Pesquisa dados do título e elabora o nosso número a ser pesquisado
           If Select("T_PIX") > 0
              T_PIX->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT E1_FILIAL ,"
           cSql += "       E1_FILORIG,"
           cSql += "       E1_NUM    ,"
           cSql += "       E1_CLIENTE,"
           cSql += "       E1_LOJA   ,"
           cSql += "       E1_PORTADO,"
           cSql += "       E1_NUMBCO ,"
           cSql += "       ISNULL(CAST(CAST(E1_ZPIX AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS E1_ZPIX"
           cSql += "  FROM " + RetSqlName("SE1")
           cSql += " WHERE E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
           cSql += "   AND E1_NUM     = '" + Alltrim(U_P_CORTA(aParametros, "|", 1)) + "'"
           cSql += "   AND E1_PREFIXO = '" + Alltrim(U_P_CORTA(aParametros, "|", 2)) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PIX", .T., .T. )

           If T_PIX->( EOF() )
              MsgAlert("Título/Prefixo informado não localizado. Verifique!")
              Return(.T.)
           Endif

           If Empty(Alltrim(T_PIX->E1_PORTADO)) .OR. Alltrim(T_PIX->E1_PORTADO) <> "001"
              MsgAlert("Título/Prefixo não pertence ao Banco do Brasil. Verifique!")
              Return(.T.)
           Endif
           
           // Composto por 000 + Convênio + Nosso Número
           __NossoNumero := Strzero(INT(VAL(__Convenio)),10) + Alltrim(T_PIX->E1_NUMBCO)

           // Captura o Token a ser utilizado
           cTokenBB := CaptaTokenBB()

           If cTokenBB == "ERRO"
              cRetornoPost := "9|Erro ao gerar o Token. Tente novamente."
              cDetalhePIX  := cRetornoPost
              Return(cDetalhePIX)
           Endif

           // -------------------------------------------------------------------- //
           // URL Detalhe Boleto Bancário                                          //
           // _cURL := ""                                                          //
           // _cURL := "https://api.hm.bb.com.br/cobrancas/v2/boletos/"            //
           // _cUrl += __NossoNumero                                               //
           // _cUrl += "?gw-dev-app-key=d27bc77901ffab701361e17d50050556b931a5bc"  //
           // _cURL += "&numeroConvenio=3128557"                                   //
           // -------------------------------------------------------------------- //

           _cURL := ""
           _cURL := __URLBOLETO
           _cUrl += __NossoNumero
           _cUrl += "?gw-dev-app-key=" + __CHAVEAPLI
           _cURL += "&numeroConvenio=" + __CONVENIO

           aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
           aadd(aHeadOut, "content-type: application/json")

           // Envia a solicitação
           cPostRet := HTTPGet(_cURL, '', nTimeOut, aHeadOut, @cHeadRet)

           // Trata o retorno
           cPostRet := Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', "")

           cRetornoPost := cPostRet

           cDetalhePIX := cPostRet

      // Alteração de Título
      Case _Comando == 5

           cRetornoPost := "Comando ainda não implementado. Aguarde!"

      // Baixa do Título
      Case _Comando == 6

           // Checar aqui se o título é do banco do Brasil e Tem PIX gravado no campo E1_ZPIX
           // aParametros := "00031285570000000148"
           // Ver se o título já está baixado

           // Captura o Token a ser utilizado
           cTokenBB := CaptaTokenBB()

           If cRetornoPost == "ERRO"
              cRetornoPost  := "9|Erro ao gerar o Token. Tente novamente."
              Return(cRetornoPost)
           Endif

           // URL Para Registrar Boleto
           _cURL := ""
           _cUrl := "https://api.sandbox.bb.com.br/cobrancas/v2/boletos/"
           _cUrl += aParametros    // Alltrim(cNossoNume) 
           _cUrl += "/baixar"
           _cUrl += "?gw-dev-app-key=d27bc77901ffab701361e17d50050556b931a5bc"

           // Cria o Json para registrar o Boleto
           cBody := ""
           cBody := '{'
           cBody += '"numeroConvenio": 3128557'
           cBody += '}'

           // Carrega o Header
           aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
           aadd(aHeadOut, "content-type: application/json")

           // Envia a solicitação
           cPostRet := HTTPPost(_cURL, '', cBody, nTimeOut, aHeadOut, @cHeadRet)

           // Trata o retorno
           cPostRet     := Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', "")
           cRetornoPost := cPostRet

      EndCase

Return(cRetornoPost)

// Função que captura o Token
Static Function CaptaTokenBB()

   Local _cURL     := ""  //GETMV("LFM_UXPM")   
   Local cBody     := ""
   Local aHeadOut  := {}
   Local cHeadRet  := ""
   Local nTimeOut  := 120
   Local cPostRet  := ""
   Local cRetToken := ""

   cRetToken := ""

   //_cURL    := "https://oauth.hm.bb.com.br/oauth/token"  
   _cURL    := __URLTOKEN

   // Elabora o Body para requisição
   cBody := ""
   cBody := 'grant_type=client_credentials&scope=cobrancas.boletos-requisicao cobrancas.boletos-info'

   aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
   //aadd(aHeadOut,'Authorization: Basic ZXlKcFpDSTZJalZtTVRsaVkyUXROemt3T1MwMFpqTTNMVGxrTVRJdElpd2lZMjlrYVdkdlVIVmliR2xqWVdSdmNpSTZNQ3dpWTI5a2FXZHZVMjltZEhkaGNtVWlPakUwTWpFd0xDSnpaWEYxWlc1amFXRnNTVzV6ZEdGc1lXTmhieUk2TVgwOmV5SnBaQ0k2SWpSaU9EY3pZVGN0T0RBeFl5MDBNMk0zTFdJMU56Z3RNVEJsTVRrMk1qSXpZakpoTmpCalpXUmlNelF0T0NJc0ltTnZaR2xuYjFCMVlteHBZMkZrYjNJaU9qQXNJbU52WkdsbmIxTnZablIzWVhKbElqb3hOREl4TUN3aWMyVnhkV1Z1WTJsaGJFbHVjM1JoYkdGallXOGlPakVzSW5ObGNYVmxibU5wWVd4RGNtVmtaVzVqYVdGc0lqb3hMQ0poYldKcFpXNTBaU0k2SW1odmJXOXNiMmRoWTJGdklpd2lhV0YwSWpveE5qRTJORGszTlRZMk9UZ3pmUQ==')
   aadd(aHeadOut,'Authorization: Basic ' + __BASETOKEN)

   // Envia a solicitação
   cPostRet := HTTPPost(_cURL, '', cBody, nTimeOut, aHeadOut, @cHeadRet)

   If cPostRet == Nil
      cRetToken := "ERRO"
   Else
      // Trata o retorno
      cPostRet := Strtran(Strtran( Strtran(cPostRet, "{", ""), "}", ""), '"', "")
      cPostRet := Strtran(cPostRet, ",", ":")
      cPostRet := U_P_CORTA(cPostRet, ":", 2)
      cRetToken := cPostRet
   Endif   

Return(cRetToken)

#INCLUDE "protheus.ch"

// ------------------------------------------------------------------------------------ //
// SOSYS                                                                                //
// ------------------------------------------------------------------------------------ //
// Referencia: P_OCCURS.PRW                                                             //
// Parâmetros: Nenhum                                                                   //
// Tipo......: (X) Programa  ( ) Gatilho                                                //
// ------------------------------------------------------------------------------------ //
// Autor.....: Harald Hans Löschenkohl                                                  //
// Data......: 20/07/2012                                                               //
// Objetivo..: Pesquisar em uma string um determinado conteúdo.                         //
// Parâmetros: String   - String a ser pesquisada									 	          //
//             Caracter - Caracteres a serem pesquisados								          //
//             Tipo     - Indica o tipo de retorno sendo:								       //
//						        1 - Retorna a quantidade de ocorrências encontradas na String //
// 						     2 - Retorna as posições do caracter parssado na String	       //
// ------------------------------------------------------------------------------------ //

User Function P_OCCURS(cString, cCaracter, cTipo)

   LOCAL cPesquisa := ""
   LOCAL nContar   := 0
   LOCAL nQuant    := 0
   LOCAL cPosicao  := ""
   
   IF EMPTY(cString)
      IF cTipo == 1
         RETURN nQuant
      ELSE
         RETURN cPosicao
      ENDIF
   ENDIF
   
   IF EMPTY(cCaracter)
      IF cTipo == 1
         RETURN nQuant
      ELSE
         RETURN cPosicao
      ENDIF
   ENDIF
   
   cPesquisa = ALLTRIM(cString)
   
   FOR nContar = 1 TO LEN(ALLTRIM(cString))
       IF SUBSTR(cPesquisa, nContar, LEN(cCaracter)) = ALLTRIM(cCaracter)
          nQuant   := nQuant + 1
          cPosicao := cPosicao + ALLTRIM(STR(nContar)) + "|"
       ENDIF
   NEXT nContar
   
   IF cTipo == 1
      RETURN nQuant
   ELSE
      IF nQuant == 1
         RETURN SUBSTR(cPosicao, 1, LEN(cPosicao) - 1)
      ELSE
         RETURN cPosicao
      ENDIF
   ENDIF
   
RETURN .t.
            
// ---------------------------------------------------------------------------------------- //
// Processo  : P_CORTA(String, Caracter, Tipo)											              // 
// Parâmetros: String   - String a ser pesquisada										              //
//             Caracter - Caracter que indica o separador de corte						        //
//             Nº do separador a ser cortado											                 //
//			 	   Se nº a ser cortado for = a 0, o retorno será no formato de um array			  //
//				  Se nº a ser cortado for = 1, retorna somente o resultado do corte solicitado  //
// ---------------------------------------------------------------------------------------- //
// Criado em 20/07/2012 - Harald Hans Löschenkohl										              //
// ---------------------------------------------------------------------------------------- //

User Function P_CORTA(cString, cCorte, nPosicao)
   
   Local nContar   := 0
   Local cSeparado := ""
   Local cRetorno  := ""
   Local aResumo   := {}
   
   // Se cString = branco, não processa
   IF EMPTY(cString)
      RETURN ""
   ENDIF
   
   // Se caracter de corte = branco, não processa
   IF EMPTY(cCorte)
      RETURN ""
   ENDIF

   // Verifica se o último caracter é o separador passado no parâmetro.
   // Caso não for, adiciona o separador no final para que o laço abaixo
   // não dê problemas.
   IF SUBSTR(cString, LEN(cString), 1) <> cCorte
      cString := cString + cCorte
   ENDIF

   cSeparado := ""
   nElemento := 1   

   FOR nContar = 1 TO LEN(cString)        
       IF SUBSTR(cString, nContar, 1) == cCorte
		  aAdd( aResumo, { cSeparado } )
		  nElemento := nElemento + 1
		  cSeparado := ""
		  LOOP
       ELSE
          cSeparado := cSeparado + SUBSTR(cString, nContar, 1)
       ENDIF
   NEXT nContar
   
   // Inclui no array a última pesquisa
   IF !EMPTY(cSeparado)
      aAdd( aResumo, { cSeparado } )
   ENDIF
   
   IF Len(aResumo) > 0
      IF nPosicao == 0
         cRetorno := aResumo
      ELSE
         IF Len(aResumo) >= nPosicao
            cRetorno := aResumo[nPosicao,01]
         ELSE
            cRetorno := ""
         ENDIF
      ENDIF
   ELSE
      cRetorno := ""
   ENDIF

RETURN cRetorno        

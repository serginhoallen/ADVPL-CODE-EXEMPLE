#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

// --------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                  //
// --------------------------------------------------------------------------------------- //
// Fonte.....: Baixa_PIXBB.PRW                                                             //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                         //
// --------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                     //
// Data......: 24/04/2021                                                                  //
// Objetivo..: Programa que permite realizar baixas de títulos do banco do Brasil PIX pela //
//             utilização do comando de Detalhe Indivisual de Consuzlta Boleto/PIX         //
// --------------------------------------------------------------------------------------- //

USER FUNCTION Schedule_PIX()

   Local _cURL     := "" 
   Local cSql      := ""
   Local cHeadRet  := ""
   Local cPostRet  := ""
   Local aParamPIX := {}
   Local aHeadOut  := {}
   Local nTimeOut  := 120
   Local nI        := 0 
   Local dDataRece := Ctod("  /  /    ")
   Local dDataCred := Ctod("  /  /    ")
   Local oJson

   Private aBaixasPIX := {}
   Private dDataIni  := Date()
   Private aBrowse  := {}

   // Variáveis utilizadas para o PIX
   Private cTokenBB    := ""
   Private __RetornoP  := ""
   Private __Convenio  := ""
   Private __ChaveApli := ""
   Private __URLBoleto := ""
   Private __UrlToken  := ""
   Private __BaseToken := ""
   Private __Banco     := "001"
   Private __Agencia   := "4121 "
   Private __Conta     := "5269      "

   // Envia para o programa que pesquisa os parâmetros PIX para o banco
   aParamPIX := U_PAR_API_PIX(AllTrim(__Banco), AllTrim(__Agencia), AllTrim(__Conta))

   If aParamPIX[1,1] == 9
      cRetornoPost := "9 - " + aParamPIX[1,2]
      ConOut(cRetornoPost)              
      Return(cRetornoPost)
   Endif
   ConOut('=== BAIXA PIX - INICIO ===')

   __Convenio  := aParamPIX[1,2]
   
   __ChaveApli := aParamPIX[1,3] // Início 70 indica chave de prd
   __URLBoleto := aParamPIX[1,4]
   __UrlToken  := aParamPIX[1,5]
   __BaseToken := aParamPIX[1,6]

   // Captura o Token a ser utilizado nas pesquisas da API
   cTokenBB := xxCaptaTokenBB()
   ConOut('cTokenBB := ' + cTokenBB )

   If cTokenBB == "ERRO"
      ConOut("Erro cTokenBB")
      Return(.T.)
   Endif   

   If Select("T_SE1") > 0 
      T_SE1->( dbCloseArea() )
   EndIf

   cSql := "" // Pesquisa os Títulos para verificação e baixa de recebimentos
   cSql := "SELECT E1_PREFIXO,"
   cSql += "       E1_NUM    ,"
   cSql += "       E1_PARCELA,"
   cSql += "       E1_TIPO,   "
   cSql += "       E1_NUMBCO ,"
   cSql += "       E1_EMISSAO,"
   cSql += "       E1_VENCTO "
   cSql += "   FROM " + RetSqlName("SE1")
   cSql += "   WHERE E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND E1_PORTADO = '" + __Banco + "'"
   cSql += "   AND E1_BAIXA   = ''"
   cSql += "   AND E1_ZPIX   <> ''"
   cSql += "   AND E1_VENCTO >= '" + Alltrim(DTOS(dDataIni-20)) + "'"   
   cSql += "   AND D_E_L_E_T_ = ''"
   //cSql += "   AND E1_NUM = '617051'"
   ConOut("Busca PIX: " + cSql)
   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

   T_SE1->( DbGoTop() )

   WHILE !T_SE1->( EOF() ) // Pesquisa o detalhe do Título selecionado verificando se esse já foi pago pelo Cliente
      ConOut(T_SE1->E1_NUM )
      If nI == 100 // Busca um novo token para não perder o processo
         nI := 0
         cTokenBB := xxCaptaTokenBB()

         ConOut('cTokenBB := ' + cTokenBB )

         If cTokenBB == "ERRO"
            ConOut("Erro cTokenBB")
            Return(.T.)
         Endif   
      EndIf 

       //Chave para localização do registro do título junto ao banco
      __NossoNumero := "000" + __Convenio + Alltrim(T_SE1->E1_NUMBCO) 

      _cURL := __URLBOLETO
      _cUrl += __NossoNumero
      _cUrl += "?gw-dev-app-key=" + __CHAVEAPLI
      _cURL += "&numeroConvenio=" + __CONVENIO

      aHeadOut:= {}
      aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
      aadd(aHeadOut, "content-type: application/json")

      // Envia a solicitação
      cPostRet := HTTPGet(_cURL, '', nTimeOut, aHeadOut, @cHeadRet)
      //ConOut(cPostRet)
      
      If FWJsonDeserialize( cPostRet, @oJson ) // Separa o Json
         ConOut(AllTrim(Str(nI)) )
         If At('Internal Server Error',cPostRet) == 0
            // Elabora a legenda para o título
            If oJson:codigoEstadoTituloCobranca == 6 .OR. oJson:codigoEstadoTituloCobranca == 14
               // Prepara Data de Emissão e vencimento
               _Emissao := Substr(T_SE1->E1_EMISSAO,07,02) + "/" + Substr(T_SE1->E1_EMISSAO,05,02) + "/" + Substr(T_SE1->E1_EMISSAO,01,04)
               _Vencto  := Substr(T_SE1->E1_VENCTO ,07,02) + "/" + Substr(T_SE1->E1_VENCTO ,05,02) + "/" + Substr(T_SE1->E1_VENCTO ,01,04)

               // Trata data de Baixa e crédito quando Estado do Título == 14 (Baixa PIX no dia)
               If oJson:codigoEstadoTituloCobranca == 14
		            dDataRece := CTOD(oJson:dataRecebimentoTitulo)
                  dDataCred := DataValida(DaySum(CTOD(oJson:dataRecebimentoTitulo),1),.T.)
               Else 
                  dDataRece := CTOD(oJson:dataRecebimentoTitulo)
                  dDataCred := CTOD(oJson:dataCreditoLiquidacao)
               Endif

               aBrowse := {}
               // Carrega o array aBrowse
               aAdd( aBrowse, { T_SE1->E1_PREFIXO     ,; // 01
                                T_SE1->E1_NUM         ,; // 02
                                T_SE1->E1_PARCELA     ,; // 03
                                T_SE1->E1_TIPO        ,; // 04
                                dDataRece             ,; // 05
                                dDataCred             ,; // 06
                                oJson:valorPagoSacado }) // 07
               xBaixasTitPIX()                
               T_SE1->( dbSkip() )
            EndIf
         Else 
            ConOut('Internal Server Error no NN: ' + __NossoNumero)
            U_ZENA010(__NossoNumero,;     // Campos Chave
			   "BAIXAPIX",;               // Rotina executada
			   Date(),;					      // Data da execucao
			   Time(),;					      // Hora da execucao
			   "Internal Server Error",;	// Mensagem resumida
			   cPostRet,;                 // Mensagem detalhada ou Estrutura Json enviada
			   "BAIXAPIX",;               // Tipo de operacao
			   "1",;                      // Tipo de ocorrencia (1 = OK, 2 = Erro)
            "")                        // Estrutura Json enviada na requisicao
         EndIf 
      Else 
         ConOut('Erro ao converter Json')
         U_ZENA010(__NossoNumero,;     // Campos Chave
			   "BAIXAPIX",;               // Rotina executada
			   Date(),;					      // Data da execucao
			   Time(),;					      // Hora da execucao
			   "Erro ao converter Json",;	// Mensagem resumida
			   cPostRet,;                 // Mensagem detalhada ou Estrutura Json enviada
			   "BAIXAPIX",;               // Tipo de operacao
			   "1",;                      // Tipo de ocorrencia (1 = OK, 2 = Erro)
            "")                        // Estrutura Json enviada na requisicao
      EndIf 
      freeobj(oJson)
      T_SE1->( dbSkip() )
      nI++
   ENDDO   
Return(.T.)

// Função que realiza as baixas dos título com legenda Azul
Static Function xBaixasTitPIX()

   Local nContar  := 0
   Local aBaixa   := {}
   Local cErro    :=  ''

   For nContar = 1 to Len(aBrowse)
		// Carrega array aBaixa para executar o Execauto
		aBaixa :=  {{"E1_PREFIXO"  , aBrowse[nContar,01], Nil},;
		            {"E1_NUM"		, aBrowse[nContar,02], Nil},;
		            {"E1_PARCELA"	, aBrowse[nContar,03], Nil},;
		            {"E1_TIPO"	   , aBrowse[nContar,04], Nil},;
		            {"AUTMOTBX"	   , "NOR"	            , Nil},;
		            {"AUTBANCO"	   , __Banco	         , Nil},;
		            {"AUTAGENCIA"	, __Agencia	         , Nil},;
		            {"AUTCONTA"	   , __Conta	         , Nil},;
		            {"AUTDTBAIXA"	, aBrowse[nContar,05], Nil},;
		            {"AUTDTCREDITO", aBrowse[nContar,06], Nil},;
		            {"AUTHIST"	   , "PAGAMENTO PIX"	   , Nil},;
		            {"AUTJUROS"	   , 0	               , Nil},;
		            {"AUTVALREC"	, aBrowse[nContar,07], Nil}}
  	   lMsErroAuto := .F.
		MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)  
					
		If lMsErroAuto
		   cErro := Mostraerro("Gui","Erro_BAIXAPIX.txt")
         U_ZENA010( aBrowse[nContar,04],; // Campos Chave
		   "BAIXAPIX",;			            // Rotina executada
		   Date(),;					            // Data da execucao
		   Time(),;					            // Hora da execucao
		   "Erro no ExecAuto",;	            // Mensagem resumida
		   cErro,;                          // Mensagem detalhada ou Estrutura Json enviada
		   "BAIXAPIX",;					      // Tipo de operacao
		   "2",;						            // Tipo de ocorrencia (1 = OK, 2 = Erro))
         "")                              // Estrutura Json enviada na requisicao
      Else 
         U_ZENA010( aBrowse[nContar,04],; // Campos Chave
		   "BAIXAPIX",;                     // Rotina executada
		   Date(),;					            // Data da execucao
		   Time(),;					            // Hora da execucao
		   "Título Pix Baixado",;	         // Mensagem resumida
		   "",;                             // Mensagem detalhada ou Estrutura Json enviada
		   "BAIXAPIX",;                     // Tipo de operacao
		   "1",;                            // Tipo de ocorrencia (1 = OK, 2 = Erro)
         "")                              // Estrutura Json enviada na requisicao
      Endif 
   Next nContar
Return(.T.)   

// Função que captura o Token
Static Function xxCaptaTokenBB()

   Local _cURL     := ""
   Local cBody     := ""
   Local aHeadOut  := {}
   Local cHeadRet  := ""
   Local nTimeOut  := 120
   Local cPostRet  := ""
   Local cRetToken := ""

   cRetToken := ""
   _cURL    := __URLTOKEN

   // Elabora o Body para requisição
   cBody := ""
   cBody := 'grant_type=client_credentials&scope=cobrancas.boletos-requisicao cobrancas.boletos-info'

   aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
   aadd(aHeadOut,'Authorization: Basic ' + __BASETOKEN)

   // Envia a solicitação
   cPostRet := HTTPPost(_cURL, '', cBody, nTimeOut, aHeadOut, @cHeadRet)

   If cPostRet == Nil
      MsgAlert("Erro ao gerar Token. Tente novamente.")
      cRetToke := "ERRO"
   Else   
      // Trata o retorno
      cPostRet := Strtran(Strtran( Strtran(cPostRet, "{", ""), "}", ""), '"', "")
      cPostRet := Strtran(cPostRet, ",", ":")
      cPostRet := U_P_CORTA(cPostRet, ":", 2)
      cRetToken := cPostRet
   Endif   
Return(cRetToken)

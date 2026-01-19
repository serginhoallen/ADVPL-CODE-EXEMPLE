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

// #########################################################################################
// Sosys Business Insight                                                                 ##
// -------------------------------------------------------------------------------------- ##
// Fonte.....: Baixa_PIXBB.PRW                                                            ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                                    ##
// Data......: 05/04/2021                                                                 ##
// Objetivo..: Programa que permite realizar baixas de títulos do banco do Brasil PIX     ##
// #########################################################################################

USER FUNCTION Baixa_PIXBB()

   Private dDataIni  := Ctod("  /  /    ")
   Private dDataFim  := Ctod("  /  /    ")

   Private aSituacao := {"A - A serem baixados","B - Baixados/Protestados/Liquidados"}
   Private cComboBx1

   Private oGet1
   Private oGet2

   Private oVerde    := LoadBitmap(GetResources(),'br_verde')
   Private oVermelho := LoadBitmap(GetResources(),'br_vermelho')
   Private oAzul     := LoadBitmap(GetResources(),'br_azul')
   Private oAmarelo  := LoadBitmap(GetResources(),'br_amarelo')
   Private oPreto    := LoadBitmap(GetResources(),'br_preto')
   Private oLaranja  := LoadBitmap(GetResources(),'br_laranja')
   Private oCinza    := LoadBitmap(GetResources(),'br_cinza')
   Private oBranco   := LoadBitmap(GetResources(),'br_branco')
   Private oPink     := LoadBitmap(GetResources(),'br_pink')
   Private oCancel   := LoadBitmap(GetResources(),'br_cancel')
   Private oEncerra  := LoadBitmap(GetResources(),'br_marrom')

   Private aBrowse  := {}
   Private oBrowse

   Private __RetornoP  := ""
   Private __Convenio  := ""
   Private __ChaveApli := ""
   Private __URLBoleto := ""
   Private __UrlToken  := ""
   Private __BaseToken := ""

   Private oDlg

   aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })

   // Envia para função de verificação de parâmetros APIs
   xParamAPIS()
   
   If Substr(__RetornoP,01,01) == "0"
   Else
      Return(.T.)
   Endif   

   DEFINE MSDIALOG oDlg TITLE "Baixa Títulos PIX Banco do Brasil" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(005),C(005) Say "Vencimento Inicial" Size C(044),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(054) Say "Vencimento Final"   Size C(041),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(106) Say "Indicador Situação" Size C(049),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   
   @ C(206),C(005) Jpeg FILE "br_amarelo.png"  Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(095) Jpeg FILE "br_azul.png"     Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(209) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlg

   @ C(206),C(017) Say "Aguardando Baixas no Banco"                  Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(108) Say "Liquidados no Banco (Baixar Protheus)"       Size C(092),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(222) Say "Baixas/Liquidações não Localizadas no Banco" Size C(112),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(014),C(005) MsGet oGet1 Var dDataIni Size C(043),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(054) MsGet oGet2 Var dDataFim Size C(043),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(015),C(106) ComboBox cComboBx1 Items aSituacao Size C(093),C(010) PIXEL OF oDlg

   @ C(014),C(204) Button "Pesquisar"      Size C(037),C(009) PIXEL OF oDlg ACTION( CarregaBrowsePIX() )
   @ C(203),C(421) Button "Baixar"         Size C(037),C(012) PIXEL OF oDlg ACTION( BaixasTitPIX() )
   @ C(203),C(461) Button "Voltar"         Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 220,,{'Leg'              ,; // 01
                                                    'Filial'           ,; // 02
                                                    'Prefixo'          ,; // 03
                                                    'Nº Título'        ,; // 04
                                                    'Parcela'          ,; // 05
                                                    'Cliente'          ,; // 06
                                                    'Loja'             ,; // 07
                                                    'Nome dos Clientes',; // 08
                                                    'Valor Título'     ,; // 09
                                                    'Valor Pago'       ,; // 10
                                                    'Emissão'          ,; // 11
                                                    'Vencimento'       ,; // 12
                                                    'Baixa'            ,; // 13
                                                    'Crédito'          ,; // 14
                                                    'Nosso Número'     ,; // 15
                                                    'Reg SE1'         },; // 16
													{20,50,50,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 

   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11],;
                         aBrowse[oBrowse:nAt,12],;
                         aBrowse[oBrowse:nAt,13],;
                         aBrowse[oBrowse:nAt,14],;
                         aBrowse[oBrowse:nAt,15],;                         
                         aBrowse[oBrowse:nAt,16]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que carrega o array aLista
Static Function CarregaBrowsePIX()

   MsgRun("Aguarde! Pesquisando títulos do período informado ...", "Pesquisa Títulos",{|| xCarregaBrowsePIX() })

Return(.T.)

// Função que realiza a pesquisa de títulos em aberto conforme parâmetro de data de vencimento
Static Function xCarregaBrowsePIX()

   Local cSql         := ""
// Local cTokenBB     := ""
// Local nContar      := 0

   Private aBaixasPIX := {}

   aBrowse    := {}
   aBaixasPIX := {}

   If dDataIni == Ctod("  /  /    ")
      MsgAlert("Data de vencimento inicial para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   If dDataFim == Ctod("  /  /    ")
      MsgAlert("Data de vencimento final para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   // Envia para a função que pesquisa os pagamentos realizados para o período de vencimento informado
   xListaBaixas()

   // Pesquisa os Títulos para o período de vencimento informado
   If Select("T_SE1") > 0
      T_SE1->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT E1_FILIAL ,"
   cSql += "       E1_FILORIG,"
   cSql += "       E1_PREFIXO,"
   cSql += "       E1_NUM    ,"
   cSql += "       E1_PARCELA,"
   cSql += "       E1_CLIENTE,"
   cSql += "       E1_LOJA   ,"
   cSql += "       E1_NOMCLI ,"
   cSql += "       E1_VALOR  ,"
   cSql += "       E1_EMISSAO,"
   cSql += "       E1_VENCTO ,"
   cSql += "       E1_BAIXA  ,"
   cSql += "       E1_NUMBCO ,"
   cSql += "       R_E_C_N_O_ AS REGSE1"
   cSql += "  FROM " + RetSqlName("SE1")
   cSql += " WHERE E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND E1_PORTADO = '001'"
   cSql += "   AND E1_BAIXA   = ''"
   //cSql += "   AND E1_ZPIX   <> ''"
   cSql += "   AND E1_VENCTO >= '" + Alltrim(DTOS(dDataIni)) + "'"   
   cSql += "   AND E1_VENCTO <= '" + Alltrim(DTOS(dDataFim)) + "'"      
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

   T_SE1->( DbGoTop() )

   WHILE !T_SE1->( EOF() )

      // Chave para localização da baixa do título
      _ChavePesquisa := "000" + __Convenio + Alltrim(T_SE1->E1_NUMBCO) 

      _Legenda      := "8"
      _NossoNumero  := ""
      _DataBaixa    := "  /  /    "
      _DataCredito  := "  /  /    "
      _CodigoEstado := ""
      _NomeEstado   := ""
      _ValorPago    := 0

      // Localiza a baixa do Título para atualização do registro
      For nContar = 1 to Len(aBaixasPIX)
          If Alltrim(aBaixasPIX[nContar,01]) == Alltrim(_ChavePesquisa)
             _NossoNumero   := aBaixasPIX[nContar,01]
             _DataDaBaixa   := aBaixasPIX[nContar,02]
             _DataDoCredito := aBaixasPIX[nContar,03]
             _CodigoEstado  := aBaixasPIX[nContar,04]
             _NomeEstado    := aBaixasPIX[nContar,05]
             _ValorPago     := Val(aBaixasPIX[nContar,06])

             If _CodigoEstado == "6" .OR. _CodigoEstado == "14"
                _Legenda := "5"
             Else   
                _Legenda := "4"
             Endif   
             Exit
          Endif
      Next nContar    

      // Trata campos data para display
      _Emissao := Substr(T_SE1->E1_EMISSAO,07,02) + "/" + Substr(T_SE1->E1_EMISSAO,05,02) + "/" + Substr(T_SE1->E1_EMISSAO,01,04)
      _Vencto  := Substr(T_SE1->E1_VENCTO ,07,02) + "/" + Substr(T_SE1->E1_VENCTO ,05,02) + "/" + Substr(T_SE1->E1_VENCTO ,01,04)
      _Baixa   := _DataBaixa
      _Credito := _DataCredito

      aAdd( aBrowse, { _Legenda          ,; // 01
                       T_SE1->E1_FILIAL  ,; // 02
                       T_SE1->E1_PREFIXO ,; // 03
                       T_SE1->E1_NUM     ,; // 04
                       T_SE1->E1_PARCELA ,; // 05
                       T_SE1->E1_CLIENTE ,; // 06
                       T_SE1->E1_LOJA    ,; // 07
                       T_SE1->E1_NOMCLI  ,; // 08
                       T_SE1->E1_VALOR   ,; // 09
                       _ValorPago        ,; // 10
                       _Emissao          ,; // 11
                       _Vencto           ,; // 12
                       _Baixa            ,; // 13
                       _Credito          ,; // 14
                       T_SE1->E1_NUMBCO  ,; // 15
                       T_SE1->REGSE1     }) // 16

      T_SE1->( DbSkip() )

   ENDDO

   If Len(aBrowse) == 0
      aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
   Endif 

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 

   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11],;
                         aBrowse[oBrowse:nAt,12],;
                         aBrowse[oBrowse:nAt,13],;
                         aBrowse[oBrowse:nAt,14],;
                         aBrowse[oBrowse:nAt,15],;
                         aBrowse[oBrowse:nAt,16]}}
   
Return(.T.)

// Função que captura o Token
Static Function xListaBaixas()

   Local cTokenBB   := ""
   Local _cURL      := ""
   Local aHeadOut   := {}
   Local cHeadRet   := ""
   Local nTimeOut   := 120
   Local cPostRet   := ""
   Local aConsulta  := {}
   Local nContar    := 0
   
   // Envia para função de verificação de parâmetros APIs
   xParamAPIS()

   // Captura o Token a ser utilizado
   cTokenBB := xCaptaTokenBB()

   // URL Lista Boletos
   __URLBOLETO := Substr(__URLBOLETO,01, LEN(ALLTRIM(__URLBOLETO)) - 1)
   
   _cURL := ""
   _cURL := __URLBOLETO                         // "https://api.hm.bb.com.br/cobrancas/v2/boletos"
   _cURL += "?gw-dev-app-key=" + __CHAVEAPLI    // d27bc77901ffab701361e17d50050556b931a5bc"
   _cURL += "&indicadorSituacao=" + Substr(cComboBx1,01,01)
   _cURL += "&agenciaBeneficiario=4121"
   _cURL += "&contaBeneficiario=5269"
   _cURL += "&dataInicioVencimento=" + Strzero(Day(dDataIni),2) + "." + Strzero(Month(dDataIni),2) + "." + Strzero(Year(dDataIni),4)
   _cURL += "&dataFimVencimento=" + Strzero(Day(dDataFim),2) + "." + Strzero(Month(dDataFim),2) + "." + Strzero(Year(dDataFim),4)

   aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
   aadd(aHeadOut, "content-type: application/json")

   // Envia a solicitação
   cPostRet := HTTPGet(_cURL, '', nTimeOut, aHeadOut, @cHeadRet)

   // Trata o retorno
   cPostRet := Strtran(cPostRet, "{", "" )
   cPostRet := Strtran(cPostRet, "}", "" )   
   cPostRet := Strtran(cPostRet, '"', "" )
   cPostRet := Strtran(cPostRet, "[", ",")   
   cPostRet := Strtran(cPostRet, "]", "" )
   cPostRet := Strtran(cPostRet, " ", "" )
   cPostRet := Strtran(cPostRet, CHR(13), "")   
   cPostRet := Strtran(cPostRet, CHR(10), "")
   cPostRet := Strtran(cPostRet, CHR(9) , "")   
   cPostRet := Strtran(cPostRet, ",", ":,")
   cPostRet := cPostRet + ":"

   aConsulta := Separa(cPostRet, ",", .F.)

   For nContar = 1 to Len(aConsulta)

       If Upper(Substr(aConsulta[nContar], 01,14)) == "NUMEROBOLETOBB"

          _NossoNumero   := U_P_CORTA(aConsulta[nContar]              + ":", ":", 2)
          _DataDaBaixa   := Strtran(U_P_CORTA(aConsulta[nContar +  9] + ":", ":", 2), ".", "/")
          _DataDoCredito := Strtran(U_P_CORTA(aConsulta[nContar + 10] + ":", ":", 2), ".", "/")
          _CodigoEstado  := U_P_CORTA(aConsulta[nContar +  6]         + ":", ":", 2)
          _NomeEstado    := U_P_CORTA(aConsulta[nContar +  7]         + ":", ":", 2)
          _ValorPago     := U_P_CORTA(aConsulta[nContar + 12]         + ":", ":", 2)

          aAdd( aBaixasPIX, {_NossoNumero   ,;
                             _DataDaBaixa   ,;
                             _DataDoCredito ,;
                             _CodigoEstado  ,;
                             _NomeEstado    ,;
                             _ValorPago     })

          nContar := nContar + 12
       
       Endif

   Next nContar                                 

Return(.T.)

// Função que captura o Token
Static Function xCaptaTokenBB()

   Local _cURL     := ""  //GETMV("LFM_UXPM")   
   Local cBody     := ""
   Local aHeadOut  := {}
   Local cHeadRet  := ""
   Local nTimeOut  := 120
   Local cPostRet  := ""
   Local cRetToken := ""

   cRetToken := ""

   //_cURL    := "https://oauth.bb.com.br/oauth/token"  
   _cURL    := __URLTOKEN

   // Elabora o Body para requisição
   cBody := ""
   cBody := 'grant_type=client_credentials&scope=cobrancas.boletos-requisicao cobrancas.boletos-info'

   aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
   //aadd(aHeadOut,'Authorization: Basic ZXlKcFpDSTZJalZtTVRsaVkyUXROemt3T1MwMFpqTTNMVGxrTVRJdElpd2lZMjlrYVdkdlVIVmliR2xqWVdSdmNpSTZNQ3dpWTI5a2FXZHZVMjltZEhkaGNtVWlPakUwTWpFd0xDSnpaWEYxWlc1amFXRnNTVzV6ZEdGc1lXTmhieUk2TVgwOmV5SnBaQ0k2SWpSaU9EY3pZVGN0T0RBeFl5MDBNMk0zTFdJMU56Z3RNVEJsTVRrMk1qSXpZakpoTmpCalpXUmlNelF0T0NJc0ltTnZaR2xuYjFCMVlteHBZMkZrYjNJaU9qQXNJbU52WkdsbmIxTnZablIzWVhKbElqb3hOREl4TUN3aWMyVnhkV1Z1WTJsaGJFbHVjM1JoYkdGallXOGlPakVzSW5ObGNYVmxibU5wWVd4RGNtVmtaVzVqYVdGc0lqb3hMQ0poYldKcFpXNTBaU0k2SW1odmJXOXNiMmRoWTJGdklpd2lhV0YwSWpveE5qRTJORGszTlRZMk9UZ3pmUQ==')
   aadd(aHeadOut,'Authorization: Basic ' + __BASETOKEN)

   // Envia a solicitação
   cPostRet := HTTPPost(_cURL, '', cBody, nTimeOut, aHeadOut, @cHeadRet)

   // Trata o retorno
   cPostRet := Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', "")

   cPostRet := Strtran(cPostRet, ",", ":")
   cPostRet := U_P_CORTA(cPostRet, ":", 2)

   cRetToken := cPostRet

Return(cRetToken)

// Função que realiza as baixas dos título com legenda Azul
Static Function BaixasTitPIX()

   MsgRun("Aguarde! Baixando Títulos ...", "Baixa de Título",{|| xBaixasTitPIX() })

Return(.T.)

// Função que realiza as baixas dos título com legenda Azul
Static Function xBaixasTitPIX()

   Local nContar := 0
   Local aBaixa  := {}
   Local aErro   := {}
   Local nW      := 0
   Local cRet    := ""

   For nContar = 1 to Len(aBrowse)

       If aBrowse[nContar,01] == "5"

			 cBanco   := "001"
			 cAgencia := "4121 "
			 cConta   := "52698     "
			 dBaixa   := CTOD(aBrowse[nContar,13])
			 dCredito := CTOD(aBrowse[nContar,14])

			 // Carrega array aBaixa para executar o Execauto
			 aBaixa :=  {{"E1_PREFIXO"	 , aBrowse[nContar,03] , Nil},;
				          {"E1_NUM"		 , aBrowse[nContar,04] , Nil},;
				          {"E1_PARCELA"	 , aBrowse[nContar,05] , Nil},;
				          {"E1_TIPO"		 , aBrowse[nContar,16] , Nil},;
				          {"AUTMOTBX"	 , "NOR"	              , Nil},;
					       {"AUTBANCO"	 , cBanco	           , Nil},;
					       {"AUTAGENCIA"	 , cAgencia	           , Nil},;
					       {"AUTCONTA"	 , cConta	           , Nil},;
				          {"AUTDTBAIXA"	 , dBaixa	           , Nil},;
				          {"AUTDTCREDITO", dCredito	           , Nil},;
				          {"AUTHIST"		 , ""	                 , Nil},;
				          {"AUTJUROS"	 , 0	                 , Nil},;
				          {"AUTVALREC"	 , aBrowse[nContar,10] , Nil}}

		    lMsErroAuto := .F.

		    MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)  
					
		    If lMsErroAuto

				 aErro := GetAutoGRLog()

 			    For nW := 1 To Len(aErro)
			        cRet += aErro[nW] + CHR(13) + Chr(10)
			    Next nW

          Endif

       Endif

   Next nContar

   If !Empty(Alltrim(cRet))
      MsgAlert(cRet, "ATENÇÃO!")
   Endif

Return(.T.)   

// Função que consiste e carrega parâmetros das APIs
Static Function xParamAPIS()

   Local cSql := ""

   // Consiste tabela de Parâmetros APIs banco do Brasil
   If Select("T_ZZC") > 0
      T_ZZC->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZZC_FILIAL,"
   cSql += "       ZZC_CONV  ,"
   cSql += "       ZZC_KEYA  ,"
   cSql += "       ZZC_URLB  ,"
   cSql += "       ZZC_URLT  ,"
   cSql += "       ISNULL(CAST(CAST(ZZC_AUTT AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS ZZC_AUTT"
   cSql += "  FROM " + RetSqlName("ZZC")
   cSql += " WHERE ZZC_FILIAL = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_ZZC", .T., .T. )

   If T_ZZC->( EOF() )
      __RetornoP := "9 - Tabela de parâmetros para conexão com APIs do Banco do Brasil não parametrizada. Verifique tabela ZZC."
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_CONV))
      __RetornoP := "9 - Código do convênio não parametrizado na tabela ZZC. Verifique!"
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_KEYA))
      __RetornoP := "9 - Chave da Aplicação junto ao Banco do Brasil não parametrizada na tabela ZZC. Verifique!"
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_URLB))
      __RetornoP := "9 - URL para APIs de Boleto de Cobrança não parametrizada na tabela ZZC. Verifique!"
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_URLT))
      __RetornoP := "9 - URL para geração de TOKEN não parametrizada na tabela ZZC. Verifique!"
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   If Empty(Alltrim(T_ZZC->ZZC_AUTT))
      __RetornoP := "9 - Chave Base para geração de TOKEN não parametrizada na tabela ZZC. Verifique!"
      MsgAlert(__RetornoP)              
      Return(cRetornoPost)
   Endif

   __RetornoP  := "0 - Sucesso"
   __Convenio  := Alltrim(T_ZZC->ZZC_CONV)
   __ChaveApli := Alltrim(T_ZZC->ZZC_KEYA)
   __URLBoleto := Alltrim(T_ZZC->ZZC_URLB)
   __UrlToken  := Alltrim(T_ZZC->ZZC_URLT)
   __BaseToken := Alltrim(T_ZZC->ZZC_AUTT)

Return(.T.)

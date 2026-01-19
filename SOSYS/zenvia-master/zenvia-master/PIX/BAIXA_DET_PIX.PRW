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

USER FUNCTION Baixa_DET_PIX()

   Local lChumba     := .F.
   Local aParamPIX   := {}

   Private dDataIni  := Date()
   Private oGet1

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

   // Variáveis utilizadas para o PIX
   Private cTokenBB    := ""
   Private __RetornoP  := ""
   Private __Convenio  := ""
   Private __Agencia   := ""
   Private __Conta     := ""
   Private __ChaveApli := ""
   Private __URLBoleto := ""
   Private __UrlToken  := ""
   Private __BaseToken := ""

   Private oDlg

   aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})

   // Envia para o programa que pesquisa os parâmetros PIX para o banco
   aParamPIX := U_PAR_API_PIX("001", "4121", "5269")

   If aParamPIX[1,1] == 9
      cRetornoPost := "9 - " + aParamPIX[1,2]
      MsgAlert(cRetornoPost)              
      Return(cRetornoPost)
   Endif

   __Convenio  := aParamPIX[1,2]
   __Agencia   := "4121"
   __Conta     := "5269"
   __ChaveApli := aParamPIX[1,3]
   __URLBoleto := aParamPIX[1,4]
   __UrlToken  := aParamPIX[1,5]
   __BaseToken := aParamPIX[1,6]

   // Captura o Token a ser utilizado nas pesquisas da API
   cTokenBB := xxCaptaTokenBB()

   If cTokenBB == "ERRO"
      Return(.T.)
   Endif   

   // Envia para a função que pesquisa os títulos que contenham PIX informado (E1_ZPIX),
   // que estejam em aberto E1_BAIXA = '' e Vencimento maior igual a data atual (E1_VENCTO >= DATE())
   // Portador 001 - Banco do Brasil (E1_PORTADO = 001)
   xCarregaBrowsePIX(0)

   DEFINE MSDIALOG oDlg TITLE "Baixa Títulos PIX Banco do Brasil" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(005),C(005) Say "Vencimento a partir de" Size C(055),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(206),C(005) Jpeg FILE "br_amarelo.png"  Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(095) Jpeg FILE "br_azul.png"     Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(209) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlg

   @ C(206),C(017) Say "Aguardando Baixas no Banco"                  Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(108) Say "Liquidados no Banco (Baixar Protheus)"       Size C(092),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(222) Say "Baixas/Liquidações não Localizadas no Banco" Size C(112),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(014),C(005) MsGet oGet1 Var dDataIni Size C(043),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba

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
                                                    'Emissão'          ,; // 09
                                                    'Vencimento'       ,; // 10
                                                    'Baixa'            ,; // 11
                                                    'Crédito'          ,; // 12
                                                    'Valor Título'     ,; // 13
                                                    'Valor Juros'      ,; // 14
                                                    'Valor Multa'      ,; // 15
                                                    'Valor Abatimento' ,; // 16
                                                    'Valor Pago'       ,; // 17
                                                    'Nosso Número'     ,; // 18
                                                    'Tipo'             ,; // 19
                                                    'Reg SE1'         },; // 20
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
                         aBrowse[oBrowse:nAt,16],;
                         aBrowse[oBrowse:nAt,17],;
                         aBrowse[oBrowse:nAt,18],;                         
                         aBrowse[oBrowse:nAt,19],;                         
                         aBrowse[oBrowse:nAt,20]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que carrega o array aLista
Static Function xCarregaBrowsePIX(pTipo)

   MsgRun("Aguarde! Pesquisando títulos do período informado ...", "Pesquisa Títulos",{|| xxCarregaBrowsePIX(pTipo) })

Return(.T.)

// Função que realiza a pesquisa de títulos em aberto conforme parâmetro de data de vencimento
Static Function xxCarregaBrowsePIX(pTipo)

   Local cSql      := ""
   Local aConsulta := {}
   //Local cTokenBB  := "" 
   Local _cURL     := "" 
   Local aHeadOut  := {}
   Local cHeadRet  := ""
   Local nTimeOut  := 120
   Local cPostRet  := ""
   Local nContar   := 0

   Private aBaixasPIX := {}

   aBrowse    := {}
   aBaixasPIX := {}

   // Captura o Token a ser utilizado nas pesquisas da API
   //cTokenBB := xxCaptaTokenBB()

   // Pesquisa os Títulos para verificação e baixa de recebimentos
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
   cSql += "       E1_TIPO   ,"
   cSql += "       R_E_C_N_O_ AS REGSE1"
   cSql += "  FROM " + RetSqlName("SE1")
   cSql += " WHERE E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND E1_PORTADO = '001'"
   cSql += "   AND E1_BAIXA   = ''"
   cSql += "   AND E1_ZPIX   <> ''"
   cSql += "   AND E1_VENCTO >= '" + Alltrim(DTOS(dDataIni)) + "'"   
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

   T_SE1->( DbGoTop() )

   WHILE !T_SE1->( EOF() )

      // Pesquisa o detalhe do Título selecionado verificando se esse já foi pago pelo Cliente

      // Chave para localização do registro do título junto ao banco
      __NossoNumero := "000" + __Convenio + Alltrim(T_SE1->E1_NUMBCO) 

      _cURL := ""
      _cURL := __URLBOLETO
      _cUrl += __NossoNumero
      _cUrl += "?gw-dev-app-key=" + __CHAVEAPLI
      _cURL += "&numeroConvenio=" + __CONVENIO

      aAdd(aHeadOut, "Authorization: Bearer " + cTokenBB)              
      aadd(aHeadOut, "content-type: application/json")

      // Envia a solicitação
      cPostRet := HTTPGet(_cURL, '', nTimeOut, aHeadOut, @cHeadRet)

      // Se não retornou nada do banco, abre registro com legenda Vermelha
      If cPostRet == Nil

         // Elabora a legenda para o título
         __Legenda := "8"

         // Prepara Data de Emissão e vencimento
         _Emissao := Substr(T_SE1->E1_EMISSAO,07,02) + "/" + Substr(T_SE1->E1_EMISSAO,05,02) + "/" + Substr(T_SE1->E1_EMISSAO,01,04)
         _Vencto  := Substr(T_SE1->E1_VENCTO ,07,02) + "/" + Substr(T_SE1->E1_VENCTO ,05,02) + "/" + Substr(T_SE1->E1_VENCTO ,01,04)

         // Carrega o array aBrowse
         aAdd( aBrowse, { __Legenda         ,; // 01
                          T_SE1->E1_FILIAL  ,; // 02
                          T_SE1->E1_PREFIXO ,; // 03
                          T_SE1->E1_NUM     ,; // 04
                          T_SE1->E1_PARCELA ,; // 05
                          T_SE1->E1_CLIENTE ,; // 06
                          T_SE1->E1_LOJA    ,; // 07
                          T_SE1->E1_NOMCLI  ,; // 08
                          _Emissao          ,; // 09
                          _Vencto           ,; // 10
                          "  /  /    "      ,; // 11
                          "  /  /    "      ,; // 12
                          T_SE1->E1_VALOR   ,; // 13
                          0                 ,; // 14
                          0                 ,; // 15
                          0                 ,; // 16
                          0                 ,; // 17
                          T_SE1->E1_NUMBCO  ,; // 18
                          T_SE1->E1_TIPO    ,; // 19
                          T_SE1->REGSE1     }) // 20

         T_SE1->( dbSkip() )
         LOOP
      Endif   

      // Trata o retorno
      cPostRet := Strtran(Strtran(Strtran(cPostRet, "{", ""), "}", ""), '"', "")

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

      aConsulta := {}
      aConsulta := Separa(cPostRet, ",", .F.)

      // Verifica se o título já está no Status 14 - Pago pelo Cliente
      kEstadoTitulo := ""
      kValorPago    := 0
      kValorCredito := 0
      kDataRecebido := Ctod("  /  /    ")
      kDataCredito  := Ctod("  /  /    ")
      kValorAbati   := 0
      kValorJuros   := 0
      kValorMulta   := 0

      For nContar = 1 to Len(aConsulta)

          Do Case 

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "CODIGOESTADOTITULOCOBRANCA"
                  kEstadoTitulo := U_P_CORTA(aConsulta[nContar], ":", 2)

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "VALORPAGOSACADO"
                  kValorPago    := VAL(U_P_CORTA(aConsulta[nContar], ":", 2))

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "VALORCREDITOCEDENTE"
                  kValorCredito := VAL(U_P_CORTA(aConsulta[nContar], ":", 2))

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "DATARECEBIMENTOTITULO"
                  kDataRecebido := Strtran(U_P_CORTA(aConsulta[nContar], ":", 2), ".", "/")
             
             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "DATACREDITOLIQUIDACAO"
                  kDataCredito  := Strtran(U_P_CORTA(aConsulta[nContar], ":", 2), ".", "/")

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "VALORABATIMENTOTOTAL"
                  kValorAbati   := VAL(U_P_CORTA(aConsulta[nContar], ":", 2))

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "VALORJUROMORARECEBIDO"
                  kValorJuros   := VAL(U_P_CORTA(aConsulta[nContar], ":", 2))

             Case Upper(Alltrim(U_P_CORTA(aConsulta[nContar], ":", 1))) == "VALORJMULTARECEBIDO"
                  kValorMulta   := VAL(U_P_CORTA(aConsulta[nContar], ":", 2))
          
          EndCase

      Next nContar    
          
      // Elabora a legenda para o título
      If kEstadoTitulo == "6" .OR. kEstadoTitulo == "14"
         __Legenda := "5"
      elseif kEstadoTitulo == "1"
         __Legenda := "4"             
      else
         __Legenda := "8"                          
      Endif

      // Prepara Data de Emissão e vencimento
      _Emissao := Substr(T_SE1->E1_EMISSAO,07,02) + "/" + Substr(T_SE1->E1_EMISSAO,05,02) + "/" + Substr(T_SE1->E1_EMISSAO,01,04)
      _Vencto  := Substr(T_SE1->E1_VENCTO ,07,02) + "/" + Substr(T_SE1->E1_VENCTO ,05,02) + "/" + Substr(T_SE1->E1_VENCTO ,01,04)

      // Trata data de Baixa e crédito quando Estado do Título == 14 (Baixa PIX no dia)
      If kEstadoTitulo == "14"
		    dDataCred    := DaySum(CTOD(kDataRecebido),1)
		    dDataCred    := DataValida(dDataCred,.T.)
          kDataCredito := DTOC(dDataCred) 
      Endif

      // Carrega o array aBrowse
      aAdd( aBrowse, { __Legenda         ,; // 01
                       T_SE1->E1_FILIAL  ,; // 02
                       T_SE1->E1_PREFIXO ,; // 03
                       T_SE1->E1_NUM     ,; // 04
                       T_SE1->E1_PARCELA ,; // 05
                       T_SE1->E1_CLIENTE ,; // 06
                       T_SE1->E1_LOJA    ,; // 07
                       T_SE1->E1_NOMCLI  ,; // 08
                       _Emissao          ,; // 09
                       _Vencto           ,; // 10
                       kDataRecebido     ,; // 11
                       kDataCredito      ,; // 12
                       T_SE1->E1_VALOR   ,; // 13
                       kValorJuros       ,; // 14
                       kValorMulta       ,; // 15
                       kValorAbati       ,; // 16
                       KValorPago        ,; // 17
                       T_SE1->E1_NUMBCO  ,; // 18
                       T_SE1->E1_TIPO    ,; // 19
                       T_SE1->REGSE1     }) // 20

       T_SE1->( dbSkip() )

    ENDDO   

    If Len(aBrowse) == 0
       aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
    Endif

Return(.T.)

/*
// Função que captura o Token
Static Function xxListaBaixas()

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
   cTokenBB := xxCaptaTokenBB()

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

*/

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
      MsgAlert("Erro ao gerar Token. Tente novamente.")
      cRetToke := "ERRO"
   Else   
      // Trata o retorno
      cPostRet := Strtran(Strtran( Strtran(cPostRet, "{", ""), "}", ""), '"', "")
      cPostRet := Strtran(cPostRet, ",", ":")
      cPostRet := U_P_CORTA(cPostRet, ":", 2)
      cRetToken := cPostRet
   Endif   


/*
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

*/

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
		    cConta   := "5269      "
		    dBaixa   := CTOD(aBrowse[nContar,11])
		    dCredito := CTOD(aBrowse[nContar,12])

 
          


		    // Carrega array aBaixa para executar o Execauto
		    aBaixa :=  {{"E1_PREFIXO"  , aBrowse[nContar,03] , Nil},;
			            {"E1_NUM"		 , aBrowse[nContar,04] , Nil},;
			            {"E1_PARCELA"	 , aBrowse[nContar,05] , Nil},;
			            {"E1_TIPO"	    , aBrowse[nContar,19] , Nil},;
			            {"AUTMOTBX"	    , "NOR"	              , Nil},;
			            {"AUTBANCO"	    , cBanco	           , Nil},;
			            {"AUTAGENCIA"	 , cAgencia	           , Nil},;
			            {"AUTCONTA"	    , cConta	           , Nil},;
			            {"AUTDTBAIXA"	 , dBaixa	           , Nil},;
			            {"AUTDTCREDITO" , dCredito	           , Nil},;
			            {"AUTHIST"	    , "PAGAMENTO PIX"	  , Nil},;
			            {"AUTJUROS"	    , 0	                 , Nil},;
			            {"AUTVALREC"	 , aBrowse[nContar,17] , Nil}}

  	       lMsErroAuto := .F.

		    MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)  
					
		    If lMsErroAuto

			    MostraErro()
          
             //aErro := GetAutoGRLog()
 		       // For nW := 1 To Len(aErro)
		       //     cRet += aErro[nW] + CHR(13) + Chr(10)
		       // Next nW
             //Endif
          Endif

       Endif   

   Next nContar

//      If !Empty(Alltrim(cRet))
//          MsgAlert(cRet, "ATENÇÃO!")
//       Endif

Return(.T.)   

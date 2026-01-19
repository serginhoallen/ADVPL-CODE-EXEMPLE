//{IX} ================================================================================
//{IX} 000031 = User function SPEED05()
//{IX} 000044 = Static Function Consulta(lAtualiza)
//{IX} 000084 = Static Function ConsultAux(cNextTrb, lPosic)
//{IX} 000100 = Static Function cSQLDados()
//{IX} 000134 = Static Function UpLista()
//{IX} 000142 = Static Function montaTela()
//{IX} 000168 = Static Function ValidPerg()
//{IX} 000191 = Static Function oSitTitulo(cValor)
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED05.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 19/12/2019                                                          ##
// Objetivo..: Programa responsável por criar tela para a visualização da situação ##
//           : e atualização dos títulos enviados para a SpeedLeef.                ##
//           : > Chamada via "Outras ações" do Funções contas a Receber            ##
//           : (SPEED > Consulta Título)                                           ##
// ##################################################################################
User function SPEED05()
   Private cPerg      := "SPEED05"
   Private cCadastro  := "Consulta de Título - SPEED LEEF"
   Private aBrows     := {}
   Private oDlgSt
   Private oBrows
   ValidPerg()
   If Pergunte(cPerg, .T.)
      If Consulta(.F.)
         montaTela()
      EndIf
   EndIf
Return
Static Function Consulta(lAtualiza)
   Local cQuery     := ''
   Local cNextTrb   := GetNextAlias()
   Local aRet       := Nil
   Local aAtualiza  := {}
   Local cAtualiza  := "S6|S10" // Liquidado / Cancelado TecnoSpeed
   aBrows := {}
   cQuery := cSQLDados()
   dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cNextTrb, .F., .T.)
   While !(cNextTrb)->(EOF())
      ConsultAux(cNextTrb) // ## Atualiza SE1 (Se necessário) e Popula array de registros (aBrows)
      If lAtualiza .And. !(AllTrim((cNextTrb)->YA1_ITSSIT) $ cAtualiza)
         Aadd(aAtualiza, AllTrim((cNextTrb)->YA1_SPEED))
      EndIf
      (cNextTrb)->(DbSkip())
   EndDo
   If Len(aAtualiza) > 0
      If Empty((aRet := U_SPEEDENV(aAtualiza, 53))[1][3])
         MsgBox(aRet[1][2], "Comunicação SPEED Leef", "ALERT")
      Else
         aBrows   := {}
         (cNextTrb)->(DbGotop())
         While !(cNextTrb)->(EOF())
            ConsultAux(cNextTrb, .T.) // ## Atualiza SE1 (Se necessário) e Popula array de registros (aBrows)
            (cNextTrb)->(DbSkip())
         EndDo
         (cNextTrb)->(DBCloseArea())
         UpLista()
         Return .T.
      EndIf
   EndIf
   (cNextTrb)->(DBCloseArea())
   If Len(aBrows) <= 0
      MsgBox("Não foram encontrados títulos para visualização.", cCadastro, "ALERT")
      Return .F.
   EndIf
   If lAtualiza
      UpLista()
   EndIf
Return .T.
Static Function ConsultAux(cNextTrb, lPosic)
   Local cSitTit    := ""
   Local cSitTitSL  := ""
   Default lPosic := .T.
   cSitTitSL := IIf(lPosic, Posicione("YA1",3,xFilial("YA1")+(cNextTrb)->YA1_NRDOC, "YA1_ITSSIT"), (cNextTrb)->YA1_ITSSIT)
   If (cNextTrb)->E1_IDSPEED == (cNextTrb)->YA1_SPEED
      cSitTit := AllTrim((cNextTrb)->E1_ITSSIT)
      If !Empty(cSitRet := U_SPEEDUPD(cSitTit, cSitTitSL)) // ## Verifica a necessidade de atualizar a situação na SE1
         cSitTitSL := cSitRet
         U_SPEEDUPF((cNextTrb)->YA1_NRDOC) // ## Grava Situação na tabela SE1
      EndIf
   EndIf
   Aadd(aBrows, { oSitTitulo(cSitTitSL), (cNextTrb)->FILIAL, (cNextTrb)->PREFIXO, (cNextTrb)->NUM, (cNextTrb)->PARC,;
   (cNextTrb)->TIPO, Transform((cNextTrb)->E1_VALOR, PesqPict("SE1","E1_VALOR")), STOD((cNextTrb)->EMISSAO), STOD((cNextTrb)->VENCTO),;
   (cNextTrb)->E1_NUMBOR, (cNextTrb)->E1_CLIENTE, (cNextTrb)->A1_LOJA, (cNextTrb)->A1_NOME, (cNextTrb)->YA1_NRDOC, (cNextTrb)->YA1_MOTIVO} )
Return
Static Function cSQLDados()
   Local cQuery := ''
   Pergunte(cPerg, .F.)
   cQuery := "Select SE1.E1_FILIAL AS FILIAL, SE1.E1_PREFIXO AS PREFIXO, SE1.E1_NUM AS NUM, SE1.E1_PARCELA AS PARC, SE1.E1_TIPO AS TIPO, SE1.E1_VALOR, " + CRLF
   cQuery += "   SE1.E1_EMISSAO AS EMISSAO, SE1.E1_VENCTO AS VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, YA1.YA1_SPEED, SA1.A1_NOME, SE1.E1_ITSSIT, " + CRLF
   cQuery += "   SA1.A1_LOJA, YA1.YA1_NRDOC, YA1.YA1_ITSSIT, YA1.YA1_PORTAD, YA1.YA1_AGEDEP, YA1.YA1_CONTA, YA1.YA1_MOTIVO, SE1.E1_IDSPEED " + CRLF
   cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
   cQuery += "   Inner Join " + RetSqlName("YA1") + " YA1 On YA1.YA1_FILIAL = SE1.E1_FILIAL " + CRLF
   cQuery += "      And YA1.YA1_PREFIX = SE1.E1_PREFIXO " + CRLF
   cQuery += "      And YA1.YA1_NUM = SE1.E1_NUM " + CRLF
   cQuery += "      And YA1.YA1_PARCEL = SE1.E1_PARCELA " + CRLF
   cQuery += "      And YA1.YA1_TIPO = SE1.E1_TIPO " + CRLF
   cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA "
   cQuery += "Where SE1.E1_NUMBOR Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
   cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
   cQuery += "   And SE1.E1_PREFIXO Between '" + MV_PAR05 + "' And '" + MV_PAR06 + "' " + CRLF
   cQuery += "   And SE1.E1_NUM Between '" + MV_PAR07 + "' And '" + MV_PAR08 + "' " + CRLF
   cQuery += "   And SE1.E1_TIPO Between '" + MV_PAR09 + "' And '" + MV_PAR10 + "' " + CRLF
   cQuery += "   And SE1.E1_EMISSAO Between '" + DTOS(MV_PAR11) + "' And '" + DTOS(MV_PAR12) + "' " + CRLF
   cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR13) + "' And '" + DTOS(MV_PAR14) + "' " + CRLF
   cQuery += "   And SE1.E1_CLIENTE Between '" + MV_PAR15 + "' And '" + MV_PAR16 + "' " + CRLF
   cQuery += "   And YA1.YA1_ITSSIT Between '" + MV_PAR17 + "' And '" + MV_PAR18 + "' " + CRLF
   cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
   cQuery += "   And YA1.D_E_L_E_T_ <> '*' " + CRLF
   cQuery += "Order by FILIAL, "
   If MV_PAR19 == 1
      cQuery += "NUM DESC, "
   ElseIf MV_PAR19 == 2
      cQuery += "VENCTO DESC, "
   ElseIf MV_PAR19 == 3
      cQuery += "EMISSAO DESC, "
   EndIf
   cQuery += "PREFIXO, PARC, TIPO "
Return cQuery
Static Function UpLista()
   oBrows:SetArray(aBrows)
   oBrows:bLine := {||{ aBrows[oBrows:nAt,01],aBrows[oBrows:nAt,02],aBrows[oBrows:nAT,03],aBrows[oBrows:nAT,04],;
   aBrows[oBrows:nAT,05],aBrows[oBrows:nAT,06],aBrows[oBrows:nAT,07],aBrows[oBrows:nAT,08],;
   aBrows[oBrows:nAT,09],aBrows[oBrows:nAT,10],aBrows[oBrows:nAT,11],aBrows[oBrows:nAT,12],;
   aBrows[oBrows:nAT,13], aBrows[oBrows:nAT,14],aBrows[oBrows:nAT,15] } }
   oBrows:Refresh()
Return
Static Function montaTela()
   Local aCamp    := {' ', 'Filial', 'Pref', 'Título', 'Parc', 'Tipo', 'Valor', 'Emissao', 'Vencimento', 'Bordero', 'Cliente', 'Loja', 'Nome Cliente', 'Nº Doc', 'Motivo Situação'}
   Local oSize    := NIL
   Local a2ndRow  := {}
   Local aBotoes  := {}
   // ## ------------------------------------------ ##
   oSize := FwDefSize():New(.T.)
   oSize:lLateral := .F.
   oSize:lProp := .T.
   oSize:AddObject("2NDROW", 100, 50, .T., .T.)
   oSize:Process()
   a2ndRow := {oSize:GetDimension("2NDROW","LININI"),;
   oSize:GetDimension("2NDROW","COLINI"),;
   oSize:GetDimension("2NDROW","LINEND"),;
   oSize:GetDimension("2NDROW","COLEND"),;
   oSize:GetDimension("2NDROW","XSIZE"),;
   oSize:GetDimension("2NDROW","YSIZE")}
   // ## ------------------------------------------ ##
   Aadd(aBotoes, {, {|| U_SPEEDLEG()},"Legenda","Legenda"})
   Aadd(aBotoes, {, {|| Consulta(.T.)},"Atualizar","Atualizar Titulos"})
   oDlgSt := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.F.,,,,,,.T.,,,.T. )
   oBrows := TCBrowse():New(a2ndRow[1],a2ndRow[2],a2ndRow[5],a2ndRow[6],,aCamp,{10,25,25,40,25,25,35,45,45,40,40,25,150,40,100},oDlgSt,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   UpLista()
   oDlgSt:bInit := {|| EnchoiceBar(oDlgSt,{|| oDlgSt:End() }, {|| oDlgSt:End()}, , aBotoes)}
   oDlgSt:Activate(,,,.T.)
Return
Static Function ValidPerg()
   Local aPerg := {}
   aadd(aPerg, {'01','Do Bordero?'    ,'' ,'','mv_ch01','C',06,0,,'G','','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'02','Ate o Bordero?' ,'' ,'','mv_ch02','C',06,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'03','Da Filial?'    ,'' ,'','mv_ch03','C',02,0,,'G','','MV_PAR03','','','','','','','','','','','','','','SM0_01','S','','',''})
   aadd(aPerg, {'04','Ate Filial?'    ,'' ,'','mv_ch04','C',02,0,,'G','','MV_PAR04','','','','','','','','','','','','','','SM0_01','S','','',''})
   aadd(aPerg, {'05','Do Prefixo?'    ,'' ,'','mv_ch05','C',03,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'06','Ate o Prefixo?' ,'' ,'','mv_ch06','C',03,0,,'G','','MV_PAR06','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'07','Do Titulo?'    ,'' ,'','mv_ch07','C',09,0,,'G','','MV_PAR07','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'08','Ate o Titulo?'  ,'' ,'','mv_ch08','C',09,0,,'G','','MV_PAR08','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'09','Do Tipo?'    ,'' ,'','mv_ch09','C',03,0,,'G','','MV_PAR09','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'10','Ate Tipo?'      ,'' ,'','mv_ch10','C',03,0,,'G','','MV_PAR10','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'11','Emissao De?'    ,'' ,'','mv_ch11','D',10,0,,'G','','MV_PAR11','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'12','Emissao Ate?'   ,'' ,'','mv_ch12','D',10,0,,'G','','MV_PAR12','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'13','Vencimento De?' ,'' ,'','mv_ch13','D',10,0,,'G','','MV_PAR13','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'14','Vencimento Ate?','' ,'','mv_ch14','D',10,0,,'G','','MV_PAR14','','','','','','','','','','','','','','','S','','',''})
   aadd(aPerg, {'15','Do Cliente?'    ,'' ,'','mv_ch15','C',06,0,,'G','','MV_PAR15','','','','','','','','','','','','','','SA1','S','','',''})
   aadd(aPerg, {'16','Ate o Cliente?' ,'' ,'','mv_ch16','C',06,0,,'G','','MV_PAR16','','','','','','','','','','','','','','SA1','S','','',''})
   aadd(aPerg, {'17','Da Situação?'   ,'' ,'','mv_ch17','C',02,0,,'G','','MV_PAR17','','','','','','','','','','','','','','SSPEED','S','','',''})
   aadd(aPerg, {'18','Ate a Situação?','' ,'','mv_ch18','C',02,0,,'G','','MV_PAR18','','','','','','','','','','','','','','SSPEED','S','','',''})
   aadd(aPerg, {'19','Ordenar Por?'  ,'' ,'','mv_ch19','N',01,0,,'C','','MV_PAR19','Título','','','','Vencimento','','','Emissão','','','','','','','S','','',''})
   U_SPEEDSX1(aPerg, cPerg)
Return
Static Function oSitTitulo(cValor)
   Local cCor := ""
   cValor := AllTrim(cValor)
   If cValor == "S1"; cCor := "BR_AMARELO"
   ElseIf cValor == "S3"; cCor := "BR_AZUL"
   ElseIf cValor == "S5"; cCor := "BR_VERDE"
   ElseIf cValor == "S9"; cCor := "BR_BRANCO"
   ElseIf cValor == "S6"; cCor := "BR_PINK"
   ElseIf cValor == "S8"; cCor := "BR_MARROM"
   ElseIf cValor == ""  ; cCor := "BR_MARROM"
   ElseIf cValor == "S2"; cCor := "BR_VERMELHO"
   ElseIf cValor == "S4"; cCor := "BR_LARANJA"
   ElseIf cValor == "S10"; cCor := "BR_PRETO"
   EndIf
Return LoadBitmap(GetResources(), cCor)

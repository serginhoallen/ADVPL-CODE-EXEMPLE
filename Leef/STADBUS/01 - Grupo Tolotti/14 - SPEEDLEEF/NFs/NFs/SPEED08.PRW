//{IX} ================================================================================
//{IX} 000031 = User function SPEED08()
//{IX} 000043 = Static Function montaTela()
//{IX} 000067 = Static Function ValidPerg(cPergs)
//{IX} 000081 = Static Function nfsMenu()
//{IX} 000092 = User Function SP08Tran()
//{IX} 000107 = User Function SP08Leg()
//{IX} 000115 = User Function SP08Con()
//{IX} 000143 = User Function SP08RPS()
//{IX} 000160 = User Function SP08CAN()
//{IX} 000175 = User Function SP08XML()
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED08.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 29/01/2020                                                          ##
// Objetivo..: Tela Nota Fiscal de Serviço                                         ##
//           :                                                                     ##
// ##################################################################################
User function SPEED08()
	Private cPerg     := "SPEED08"
	Private cPergTran := "SPEED081"
	Private cPergCanc := "SPEED082"
	Private cCadastro := "Nota Fiscal Serviço - SPEED LEEF"
	ValidPerg(cPerg)
	ValidPerg(cPergTran)
	ValidPerg(cPergCanc)
	If Pergunte(cPerg, .T.)
		montaTela()
	EndIf
Return
Static Function montaTela()
	Local aCores   := {}
	Local aIndArq  := {}
	PRIVATE cCondicao := ""
	cCondicao := "F2_FILIAL == '" + xFilial("SF2") + "' "
	If !Empty(MV_PAR02); cCondicao += ".AND. F2_SERIE == '" + MV_PAR02 + "' "; EndIf
		If MV_PAR01 == 1
			cCondicao += ".AND. F2_SLFLAG $ 'S' "   // Autorizada
		ElseIf MV_PAR01 == 3
			cCondicao += ".AND. F2_SLFLAG $ 'N' "  // Não Autorizadas
		ElseIf MV_PAR01 == 4
			cCondicao +=  ".AND. F2_SLFLAG $ 'T' " // Transmitidas
		ElseIf MV_PAR01 == 5
			cCondicao += ".AND. F2_SLFLAG $ ' ' " // Não Transmitidas
		EndIf
		aRotina := nfsMenu()
		aCores  := {;
		{"F2_SLFLAG == ' '", 'DISABLE' },; // NFS Não Transmitida
		{"F2_SLFLAG == 'S'", 'ENABLE'  },; // NFS Autorizada
		{"F2_SLFLAG == 'T'", 'BR_AZUL' },; // NFS Transmitida
		{"F2_SLFLAG == 'N'", 'BR_PRETO'}} // ; // NFS Não Autorizada
		//{"F2_SLFLAG == 'C'", 'BR_VERMELHO'}} // NFS Cancelada(Speed-Leef)
		Eval({|| FilBrowse("SF2", @aIndArq, @cCondicao)})
		mBrowse(6, 1, 22, 75, "SF2",,,,,,aCores,/*cTopFun*/,/*cBotFun*/,/*nFreeze*/,/*bParBloco*/,/*lNoTopFilter*/,.F.,.F.,)
	EndFilBrw("SF2", aIndArq)
Return NIL
Static Function ValidPerg(cPergs)
	Local aPerg := {}
	If cPergs == "SPEED08"
		aadd(aPerg, {'01','Filtrar Notas','','','mv_ch01','N',01,0,,'C','','MV_PAR01','Autorizadas','','','','Sem filtro','','','Não Autorizadas','','','Transmitidas','','','','S','','','',"Não Transmitidas"})
		aadd(aPerg, {'02','Serie Nota'   ,'','','mv_ch02','C',03,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
	ElseIF cPergs == "SPEED081" .Or. cPergs == "SPEED082"
		aadd(aPerg, {'01','Serie Nota'   ,'','','mv_ch01','C',03,0,,'G','','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
		aadd(aPerg, {'02','Nota Inicial' ,'','','mv_ch02','C',09,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
		aadd(aPerg, {'03','Nota Final'   ,'','','mv_ch03','C',09,0,,'G','','MV_PAR03','','','','','','','','','','','','','','','S','','',''})
		aadd(aPerg, {'04','Emissao De?'  ,'','','mv_ch04','D',10,0,,'G','','MV_PAR04','','','','','','','','','','','','','','','S','','',''})
		aadd(aPerg, {'05','Emissao Ate?' ,'','','mv_ch05','D',10,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
	EndIf
	U_SLNFSSX1(aPerg, cPergs)
Return Nil
Static Function nfsMenu()
	Private aRotina := {}
	aadd(aRotina, {"Pesquisar"      , "AxPesqui"  , 0, 1,0,.F.})
	aadd(aRotina, {"Visualizar Doc" , "AxVisual"  , 0, 2})
	aadd(aRotina, {"Transmissão"    , "U_SP08Tran", 0, 2})
	aadd(aRotina, {"Legenda"        , "U_SP08Leg" , 0, 2})
	aadd(aRotina, {"&Consulta"      , "U_SP08Con" , 0, 2})
	aadd(aRotina, {"Impressão RPS"  , "U_SP08RPS" , 0, 2})
	aadd(aRotina, {"Cancelar RPS"   , "U_SP08CAN" , 0, 2})
	aadd(aRotina, {"Obter XML"      , "U_SP08XML" , 0, 2})
	aadd(aRotina, {"Reenvia Email"  , "U_SP08ENV" , 0, 2})
Return aRotina
User Function SP08Tran()
	Local aArea     := GetArea()
	Local cMsgErr := ""
	Local cNotasOk := ""
	Local cTitulo   := "Speed Leef NFS-e"
	If Pergunte(cPergTran, .T.)
		Processa( {|| U_SPEED09(MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, @cNotasOk, @cMsgErr) }, "Aguarde...", "Buscando Notas Fiscais...", .F. )
		If Empty(cNotasOk)
			Aviso(cTitulo, "Nenhuma nota foi transmitida." + CRLF + cMsgErr, {"OK"}, 3)
		Else
			Aviso(cTitulo, cNotasOk, {"OK"}, 3)
		EndIf
	EndIf
	RestArea(aArea)
Return Nil
User Function SP08Leg()
	Local aLegenda := {}
	Aadd(aLegenda, {"ENABLE"  , "NFS Autorizada"})
	Aadd(aLegenda, {"DISABLE" , "NFS Não Transmitida"})
	Aadd(aLegenda, {"BR_AZUL" , "NFS Transmitida"})
	Aadd(aLegenda, {"BR_PRETO", "NFS Não Autorizada"})
//	Aadd(aLegenda, {'BR_VERMELHO', "NFS Cancelada(Speed-Leef)"})
	BrwLegenda(cCadastro, "Legenda", aLegenda)
Return Nil
User Function SP08Con()
	Local aRet    := Nil
	Local aNota   := Nil
	Local cTitulo := "SPEED LEEF Consulta NFS-e"
	Local cTextoU := ""
	Local cFlag   := ""
	If Empty(SF2->F2_DOC)
		Return Nil
	EndIf
	aNota := { SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA }
	If !Empty(cTextoU := U_SLNFSRET(aRet := U_SLNFSCON(aNota)))
		MsgBox(cTextoU, cTitulo, "ALERT")
	Else
		cTextoU := aRet[1][1] + CRLF + aRet[1][2]
		If AllTrim(Upper(aRet[1][2])) == "AUTORIZADA"
			cFlag := "S"
		ElseIf AllTrim(Upper(aRet[1][2])) == "REJEITADA"
			If AllTrim(SF2->F2_SLFLAG) == "T"
				cFlag := "N"
			EndIf
			cTextoU += CRLF + aRet[1][3]
		EndIf
		If !Empty(cFlag)
			U_SLNFSUP(SF2->(RecNo()), cFlag, aRet[1][1] )
		EndIf
		Aviso(cTitulo, cTextoU, {"OK"}, 3)
	EndIf
Return Nil

User Function SP08RPS()
	Local aRet    := Nil
	Local aNota   := Nil
	Local cTitulo := "SPEED LEEF Impressão RPS"
	Local cTextoU := ""
	If Empty(SF2->F2_DOC)
		Return Nil
	EndIf
	If AllTrim(SF2->F2_SLFLAG) == "S"
		aNota := { SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA }
		If !Empty(cTextoU := U_SLNFSRET(aRet := U_SLNFSRPS(aNota)))
			MsgBox(cTextoU, cTitulo, "ALERT")
		Else
			if !(upper(left(aRet[1][2],1))$"ABCDEFGHIJKLMNOPQRSTUVXZWY")
				aRet2Mail := U_LfnMail(aRet[1][2])
				if len(aRet2Mail) > 0
					aRet[1][2]:=aRet2Mail[1]
				endif
			endi
			U_SLNFSPDF(aRet[1][2])
		EndIf
	EndIf
Return Nil

User Function SP08ENV()
	Local mRet := .T.
	If Empty(SF2->F2_DOC)
		Return Nil
	EndIf
	If AllTrim(SF2->F2_SLFLAG) == "S"
		cDoc:=SF2->F2_DOC
		cSerie:=SF2->F2_SERIE
		SE1->(DbSetorder(1))
		SE1->(Dbseek(xFilial("SE1")+SF2->F2_SERIE+ SF2->F2_DOC))
		if len(aRpsXml:=U_WRPSXML()) >0    // esta no SPEED08.PRW (Busca PDf e XML da Tecnospeed)
			// USAR O SLMAIL() que esta no SPEEDMAIL.PRW
			mRet:=U_SLMAIL('assis@leef.com.br;denise@leef.com.br;dario_borges@yahoo.com.br' ,aRpsXml,cDoc,cSerie)
			if !mRet
				Alert("Problemas ao Enviar Email da NFS seus Boletos, referente a NFS:" + cDoc + "/" + cSerie)
			endif
		endif
	EndIf
Return Nil



User Function SP08CAN()
	Local aArea     := GetArea()
	Local cMsgErr := ""
	Local cNotasOk := ""
	Local cTitulo   := "Speed Leef NFS-e"
	If Pergunte(cPergCanc, .T.)
		Processa( {|| U_SPEED10(MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, @cNotasOk, @cMsgErr) }, "Aguarde...", "Buscando Notas Fiscais...", .F. )
		If Empty(cNotasOk)
			Aviso(cTitulo, "Nenhuma nota foi cancelada." + CRLF + cMsgErr, {"OK"}, 3)
		Else
			Aviso(cTitulo, cNotasOk, {"OK"}, 3)
		EndIf
	EndIf
	RestArea(aArea)
Return Nil

User Function SP08XML()
	Local aRet    := Nil
	Local aNota   := Nil
	Local cTitulo := "SPEED LEEF Obter XML"
	Local cTextoU := ""
	If Empty(SF2->F2_DOC)
		Return Nil
	EndIf
	aNota := { SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA }
	If !Empty(cTextoU := U_SLNFSRET(aRet := U_SLNFSXML(aNota)))
		MsgBox(cTextoU, cTitulo, "ALERT")
	Else
		If !Empty(aRet[1][2])
			Define MsDialog oDlg Title "Obter XML" From 3, 0 to 340, 417 Pixel
			@ 5, 5 Get oMemo Var aRet[1][2] Memo Size 200, 145 Of oDlg Pixel
			Define SButton From 153, 175 Type 1 Action oDlg:End() Enable Of oDlg Pixel
			Activate MsDialog oDlg Center
		EndIf
	EndIf
Return Nil

User Function WRPSXML()  // Função que busca PDF e XML da Tecnospeed
	Local aHeaderStr  := {}
	Local oRest       := NIL
	Local nHandle     := 00
	Local cUrl        := ""
	Local cPatch      := ""
	Local nPosBr      := 0
	Local aAreaXML:=getarea()
	Local aRet    := Nil
	Local aNota   := Nil
	Local cTitulo := "SPEED LEEF Obter XML"
	Local cTextoU := ""
	Local cRpsDoc := SF2->F2_DOC
	Local cRpsSer := SF2->F2_SERIE
	Local cRpsCli := SF2->F2_CLIENTE
	Local cRpsLoj := SF2->F2_LOJA
	Local cRpsXml := ''
	Local cRpsPdf := ''
	Local aRetXml :={}
	//local lBoletoS:= Iif(Empty(SE1->E1_IDSPEED), .T., .F.)
	If Empty(SF2->F2_DOC)
		Return(aRetXml)
	EndIf
	//############### DOWNLOAD DO XML ################################
	aNota := {cRpsDoc, cRpsSer, cRpsCli, cRpsLoj }
	If !Empty(cTextoU := U_SLNFSRET(aRet := U_SLNFSXML(aNota)))
		MsgBox(cTextoU, cTitulo, "ALERT")
	Else
		If !Empty(aRet[1][2])
			cRpsXml := AllTrim(GetNewPar("ITS_FDLOGS", "C:\TOTVS\PDF\"))+alltrim(cRpsDoc)+alltrim(cRpsSer) +'.xml'
			Memowrit(cRpsXml,aRet[1][2])
			AADD(aRetXml,cRpsXml)
		EndIf
	EndIf
//############### DOWNLOAD DO PDF ################################
	aRet    := Nil
	cTextoU := ""
	If Empty(SF2->F2_DOC)
		Return Nil
	EndIf
	If AllTrim(SF2->F2_SLFLAG) == "S"
		If !Empty(cTextoU := U_SLNFSRET(aRet := U_SLNFSRPS(aNota)))
			MsgBox(cTextoU, cTitulo, "ALERT")
		Else
			cRpsPdf:=aRet[1][2]
			AADD(aRetXml,cRpsPdf)
		EndIf
	EndIf
	//############## DOWNLOAD BOLETO  #######################################
	DbSelectArea("YA1")
	YA1->(dbSetOrder(1))
	If YA1->(DbSeek(SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM))
		While (YA1->YA1_FILIAL+YA1->YA1_PREFIX+YA1->YA1_NUM) == SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM
			if YA1->YA1_TIPO <> 'NF '
				YA1->(DbSkip())
				loop
			endif
			if len(alltrim(YA1->YA1_PDFBOL))>0
				cIdImp:=alltrim(YA1->YA1_PDFBOL)
				cRpsXml := AllTrim(GetNewPar("ITS_FDLOGS", "C:\TOTVS\PDF\"))+"BLT_"+alltrim(cRpsDoc)+alltrim(cRpsSer)+YA1->YA1_PARCEL+'.pdf'
				If (nPosBr := AT(".TO", Upper(cIdImp))) > 0
					cUrl   := SubStr(cIdImp, 1, nPosBr+2)
					cPatch := SubStr(cIdImp, nPosBr+3, Len(cIdImp))
					oRest := FwRest():New(cUrl)
					oRest:SetPath(cPatch)
					If oRest:Get(aHeaderStr)
						nHandle := FCreate(cRpsXml)
						FWrite(nHandle, oRest:GetResult())
						FClose(nHandle)
						If File(cRpsXml)
							AADD(aRetXml,cRpsXml)
						EndIf
					EndIf
				EndIf
			endif
			YA1->(DbSkip())
		enddo
	EndIf
	RestArea(aAreaXML)
Return(aRetXml)


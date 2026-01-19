#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175      บAutor  ณFabricio Cargnin    บ Data ณ  23/11/17  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de sele็ใo de gera็ใo de demandas na filial           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED175
********************
Local oPnl
Local aCampos		:= {}
Local cPerg			:= "VED175"
Local lInverte		:= .F.
Local oFontNegr 	:= oSend(TFont(),"New","MS Sans Serif",0,08,,.T.) //Fonte MS Sans Serif em modo negrito
Local aHeader   	:= {}
Local aCols 		:= {}
Local aCpo			:= {}
Local aAlter        := {}
Local lPCPSup		:= U_hasGroup("000011",.T.)

Private oDlg
Private oMark
Private cIndex 		:= CriaTrab(NIl,.f.)
Private cIndex 		:= CriaTrab(NIl,.f.)
Private aCores		:= {}
Private aAlts		:= {}

/// DESABLITADO ROTINA DE FILIAL EM VIRTUDE DO USO DA NOVA ROTINA DE PLANEJAMENTO DA EMPRESA 99   ////

Alert("Rotina desabilitada, utilize a rotinas de planejamento SERVITEC (VED198)")

Return

//// FIM 


fAjusSX1(cPerg)

If lPCPSup
	aAlter:={"Z08_SEQ"}
Endif

If Pergunte(cPerg,.T.)
	
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Gera็ใo de demandas da Filial"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	
	aHeader := fHeader()
	MsgRun("Aguarde, selecionando produtos...",, {|| aCols:=VED175Stru(1)})
	
	oMark :=MsNewGetDados():New(20,1,1,1,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,aAlter,,,,,,oPnlTop,aHeader,aCols)
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:oBrowse:blDblClick := {||  fMark()  }
	
	oBotLib   := TButton():New(001,005,"&Gera Programacao"		,oPnlInf,{|| fGeraProg()}		,55,15,,,,.T.,,,,{||lPCPSup})
	oBotAnali := TButton():New(001,065,"&Atualiza Tela"	,oPnlInf,{|| MsgRun("Aguarde, selecionando produtos...",,{||VED175Stru(3)} )}	,55,15,,,,.T.)
	oBotPesq  := TButton():New(001,125,"&Pesquisar"	,oPnlInf,{|| MsgRun("Aguarde, pesquisando...",,{||VD171Pesq()} )}	,55,15,,,,.T.)
	///	oBotSeq   := TButton():New(001,185,"&Grava Sequencia"	,oPnlInf,{|| MsgRun("Aguarde, gravando sequencias...",,{||VD175SEQ()} )}	,55,15,,,,.T.,,,,{||lPCPSup})
	oBotExc   := TButton():New(001,185,"&Excluir"	,oPnlInf,{|| MsgRun("Aguarde, excluindo...",,{||VD175EXC()} )}	,55,15,,,,.T.,,,,{||lPCPSup})
	oBotExc   := TButton():New(001,245,"&Visual.Operacao"	,oPnlInf,{|| MsgRun("Aguarde...",,{||VD175Visual()} )}	,55,15,,,,.T.)
	oBotExc   := TButton():New(001,305,"&Rot.Alternativo"	,oPnlInf,{|| MsgRun("Aguarde...",,{||VD175SZ5()} )}	,55,15,,,,.T.)
	oBotInc   := TButton():New(001,365,"&Incluir"			,oPnlInf,{|| VD175Inc()}	,55,15,,,,.T.,,,,{||lPCPSup})
	oBotInc   := TButton():New(001,425,"&Alterar"			,oPnlInf,{|| VD175Alt()}	,55,15,,,,.T.,,,,{||lPCPSup})
	oBotInc   := TButton():New(001,485,"&Imprimir OP"			,oPnlInf,{|| VD175Imp()}	,55,15,,,,.T.)
	
	Activate msDialog oDlg Centered On Init fRefresh()
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/16/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh da Dialog                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fRefresh()
**************************
Local lOk			:= .F.
Local bOk			:= {|| .T. }
Local bCancel   	:= {|| oDlg:End() }
Local aButtons		:= {}

aAdd(aButtons,{ "LEGENDA", {||  U_VD175LEG() }  , "Legenda","Legenda" })

EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
oMark:Refresh()
oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os pedidos aptos a serem impressos.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED175Stru(nOpca)
*********************************
Local aTam   	:= {}
Local aItens 	:= {}
Local aPesos	:= {}
Local lPadrao	:=.T.
Local cLegenda  :=""
Local cRotOper:=""
Local cProd:=""
Local cRecurso:=""
Local cDescRec:=""

If nOpca<>1   /// Refresh da tela
	If nOpca==3
		Pergunte("VED175",.T.)
	Endif
	oMark:aCols:={}
Endif



cQuery := " SELECT Z08_SEQ, Z08_DATA, Z08_COD, B1_DESC, Z08_QUANT, Z08_RTOPER ,ISNULL((SB2.B2_QATU-SB2.B2_RESERVA),0) TR_SALDO,  B1_OPERPAD,Z08_OP , Z08_PVGERA, Z08_OPDEST, Z08_STATUS ,Z08_FILORI, Z08.R_E_C_N_O_ REG,"
cQuery += " ISNULL((SB2.B2_QATU-SB2.B2_RESERVA-SB2.B2_QEMP-SB2.B2_QPEDVEN),0) TR_DISP, "
cQuery += " ISNULL((B21.B2_QATU-B21.B2_RESERVA-B21.B2_QEMP-SB2.B2_QPEDVEN),0) TR_DISP01, ( B21.B2_QATU-B21.B2_RESERVA) TR_SALDO01 "
cQuery += " FROM "+RetSqlTab("Z08")
cQuery += " INNER JOIN "+RetSqlTab("SB1")+" ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=Z08_COD AND "+RetSqlDel("SB1")
cQuery += " LEFT JOIN "+RetSqlTab("SB2")+" 	ON SB2.B2_FILIAL='"+xFilial("SB2")+"' AND SB2.B2_COD=Z08_COD AND SB2.B2_LOCAL=B1_LOCPAD AND "+RetSqlDel("SB2")

/*
If cFilant=="03"
	cQuery += " LEFT JOIN "+RetSqlName("SB2")+" B21 ON B21.B2_FILIAL='01' AND B21.B2_COD=Z08_COD AND B21.B2_LOCAL=B1_LOCPAD AND B21.D_E_L_E_T_<>'*' "
Else
	cQuery += " LEFT JOIN "+RetSqlName("SB2")+" B21 ON B21.B2_FILIAL='03' AND B21.B2_COD=Z08_COD AND B21.B2_LOCAL=B1_LOCPAD AND B21.D_E_L_E_T_<>'*' "
Endif	
*/

If cEmpAnt=="99"
	cQuery += " LEFT JOIN "+RetSqlName("SB2")+" B21 ON B21.B2_FILIAL='01' AND B21.B2_COD=Z08_COD AND B21.B2_LOCAL=B1_LOCPAD AND B21.D_E_L_E_T_<>'*' "
Else
	cQuery += " LEFT JOIN "+RetSqlName("SB2")+" B21 ON B21.B2_FILIAL='03' AND B21.B2_COD=Z08_COD AND B21.B2_LOCAL=B1_LOCPAD AND B21.D_E_L_E_T_<>'*' "
Endif	


If mv_par03==2 /// Apenas programados
	
	cQuery += " INNER JOIN "+RetSqlName("SC2")+" SC2 ON C2_FILIAL='"+xFilial("SB2")+"' AND C2_NUM=SUBSTRING(Z08_OPDEST,1,6) AND C2_ITEM=SUBSTRING(Z08_OPDEST,7,2) AND C2_SEQUEN=SUBSTRING(Z08_OPDEST,9,3) AND SC2.D_E_L_E_T_<>'*'  "
	If mv_par07==1
		cQuery += " AND C2_IMPRESS=0 "
	Endif
	
	If mv_par04==2
		cQuery += " AND C2_DATRF=' ' "
	Endif
	
Endif

cQuery += " WHERE "
cQuery += " 	Z08_FILIAL='"+xFilial("Z08")+"' AND "
cQuery += " 	Z08_FILDES='"+cFilant+"' AND "
cQuery += " 	Z08_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'  AND "
cQuery += " 	Z08_PVGERA BETWEEN '"+mv_par08+"' AND '"+mv_par09+"'  "

If mv_par03==1
	cQuery += "  AND Z08_OPDEST=' '  "
Endif


cQuery += "  AND "+RetSqlDel("Z08")
cQuery += "  AND Z08_EMPDES='"+cEmpAnt+"' "
cQuery += " ORDER BY Z08_SEQ, Z08_COD "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

TCSetField("TMP2","C6_ENTREG","D",08,0)
TCSetField("TMP2","Z08_DATA","D",08,0)

SC5->(DBSetOrder(1))
SA1->(DBSetOrder(1))
SG2->(DBSetOrder(1))
SH1->(DBSetOrder(1))
SZ5->(DBSetOrder(1))

While TMP2->(!Eof())
	
	If Empty(TMP2->Z08_STATUS)
		cLegenda:="BR_VERDE"
	Else
		cLegenda:="BR_VERMELHO"
	Endif
	
	
	If SB1->(DBSeek(xFilial("SB1")+cProd))
		If cProd<>TMP2->Z08_COD   .or.cRotOpe<>( If(!Empty(TMP2->Z08_RTOPER),TMP2->Z08_RTOPER,If(Empty(TMP2->B1_OPERPAD),"01",TMP2->B1_OPERPAD)))
			lTemAlt:=fGetRot(TMP2->Z08_COD)
			cProd:=TMP2->Z08_COD
			cRotOper:=""
			cRecurso:=""
			cDescRec:=""
			cRotOpe:=If(!Empty(TMP2->Z08_RTOPER),TMP2->Z08_RTOPER,If(Empty(TMP2->B1_OPERPAD),"01",TMP2->B1_OPERPAD))
			If SG2->(DBSeek(xFilial("SG2")+cProd+cRotOpe))
				If SH1->(DBSeek(xFilial("SH1")+SG2->G2_RECURSO))
					cRecurso:=SG2->G2_RECURSO
					cDescRec:=SH1->H1_DESCRI
				Endif
			Endif
		Endif
	Endif
	
	If  SG2->G2_RECURSO>=mv_par05.and. SG2->G2_RECURSO<=mv_par06
		If !Empty(TMP2->Z08_PVGERA)
			If SC5->(DBSeek(TMP2->(Z08_FILORI+Z08_PVGERA)))
				SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
			Endif
		Endif
		
		lTemZ05:=SZ5->(DBSeek(xFilial("SZ5")+TMP2->Z08_COD))
		
		aadd(aItens,{"LBNO",cLegenda,TMP2->Z08_SEQ,TMP2->Z08_COD,If(lTemZ05,"F","")+If(lTemAlt,"R",""),SUBS(TMP2->B1_DESC,1,20) ,TMP2->Z08_QUANT, TMP2->TR_SALDO, TMP2->TR_DISP, TMP2->TR_SALDO01 , TMP2->TR_DISP01 ,cRecurso,cDescRec,TMP2->Z08_PVGERA,TMP2->Z08_OPDEST, If(!Empty(TMP2->Z08_PVGERA),SA1->A1_NOME,""),TMP2->Z08_OP ,TMP2->Z08_DATA ,TMP2->REG,SG2->(Recno()) ,.F.})
		
	Endif
	
	TMP2->(Dbskip())
	
End

If nOpca<>1   /// Refresh da tela
	///aSort(aItens,,,{|x,y| (x[5]+x[3]) < (y[5]+y[3])})
	oMark:aCols:=aItens
	oMark:oBrowse:Refresh()
Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos pedidos e soma os totalizadores.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMark()
***********************
Local nLin    	:= oMark:oBrowse:nAt
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosStatus:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
Local nPosSeq	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_SEQ"})
Local c

If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
	oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK"           // MARCADO
Else
	oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
EndIf

oMark:oBrowse:Refresh()
oDlg:Refresh()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175     บAutor  ณFabricio Cargnin    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
*************************
Local aHdr := {}

SX3->(DbSetOrder(2))


Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","V","","","","V"})
Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","V","","","","V"})

SX3->(dbSeek("Z08_SEQ"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_COD"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

Aadd(aHdr, {"Rot.Alt.","TR_ALT","@!",1,0,".F.","","C","","V","","","","V"})

SX3->(dbSeek("B1_DESC"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_QUANT"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

If cFilant=="03"
	SX3->(dbSeek("Z08_QUANT"))
	Aadd(aHdr,{Trim("Sld.Est.Filial") , "TR_SALDO" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Disp.Filial") , "TR_DISP" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Est.Matriz") , "TR_SLD01" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Disp.Matriz") , "TR_DISP01" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
Else
	SX3->(dbSeek("Z08_QUANT"))
	Aadd(aHdr,{Trim("Sld.Est.Matriz") , "TR_SALDO" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Disp.Matriz") , "TR_DISP" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Est.Filial") , "TR_SLD01" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	Aadd(aHdr,{Trim("Sld.Disp.Filial") , "TR_DISP01" , "@E 9,999,999.99" , 14 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
Endif

SX3->(dbSeek("G2_RECURSO"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("H1_DESCRI"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 15 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_PVGERA"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_OPDEST"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})


SX3->(dbSeek("A1_NOME"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_OP"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("Z08_DATA"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

Aadd(aHdr,{"Registro" , "RECNO" , "" , 10 , 0,"","","N","","","" ,"","","V",""})

Aadd(aHdr,{"Registro SG2" , "RECSG2" , "" , 10 , 0,"","","N","","","" ,"","","V",""})

/*
SX3->(dbSeek("A1_NOME"))
Aadd(aHdr,{"Cliente" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("A3_NOME"))
Aadd(aHdr,{"Transportadora" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("C5_EMISSAO"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("C6_ENTREG"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

Aadd(aHdr,{Trim("Itens do Pedido") , "TR_ITENS" , "@E 99,999" , 6 , 0,".F.","","C","","V","","","","V"})
Aadd(aHdr,{Trim("Pe็as Pedido") , "TR_PECAS" , "@E 99,999,999" , 10 , 0,".F.","","C","","V","","","","V"})

Aadd(aHdr,{Trim("Itens Liberados") , "TR_LIBERA" , "@E 99,999" , 6 , 0,".F.","","C","","V","","","","V"})
Aadd(aHdr,{Trim("Itens Sem Saldo") , "TR_SSALDO" , "@E 99,999,999" , 10 , 0,".F.","","C","","V","","","","V"})
*/

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta perguntas da tela de libera็ใo do PCP                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusSX1(cPerg)
********************************
Local aArea := GetArea()                                                                         '
Local aHelpPor:={}
Local aHelpEng:={}
Local aHelpSpa:={}

aadd(aHelpEng,"");aadd(aHelpEng,"")
aadd(aHelpSpa,"");aadd(aHelpSpa,"")

aadd(aHelpPor,"Informe o Produto Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"01","Produto de"			,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Informe o Produto Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"02","Produto ate"			,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Lista produtos nใo programados?");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"03","Lista?"		,"","","mv_ch3","N",01,0,1,"C","",""	,"","","mv_par03","Nใo Programados","","","","Programados","","","Ambos","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Lista Apenas Sequenciados?");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"04","Lista Apenas Sequenciados?"		,"","","mv_ch4","N",01,0,1,"C","",""	,"","","mv_par04","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Informe o Recurso Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"05","Recurso de"			,"","","mv_ch1","C",6,0,1,"G","","SH1"	,"","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Informe o Recurso Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"06","Recurso ate"			,"","","mv_ch1","C",6,0,1,"G","","SH1"	,"","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
/*
aHelpPor:={}; aadd(aHelpPor,"Aglutina OPs?");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"07","Aglutina OPs?"		,"","","mv_ch3","N",01,0,1,"C","",""	,"","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
*/

aHelpPor:={}; aadd(aHelpPor,"Apenas OPs nใo impressas?");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"07","Apenas OPs nใo impressas?"		,"","","mv_ch7","N",01,0,1,"C","",""	,"","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aadd(aHelpPor,"Informe o Pedido Inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"08","Pedido de"			,"","","mv_ch8","C",6,0,1,"G","",""	,"","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aadd(aHelpPor,"Informe o Pedido Final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"09","Pedido ate"			,"","","mv_ch9","C",6,0,1,"G","",""	,"","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD175LEG
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("Nใo Programado")})
aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("Jแ Programado")})

BrwLegenda("Programacao","Legenda",aSituacoes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa pedido no browse                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD171Pesq()
**************************
Local cPesquisa := CriaVar("Z08_COD" , .F.)
Local nPosProd 	:=gdFieldPos("Z08_COD" , oMark:aHeader)
Local nPosRecur	:=gdFieldPos("G2_RECURSO" , oMark:aHeader)
Local nPosQuant	:=gdFieldPos("TR_DISP01" , oMark:aHeader)
Local nPosPV	:=gdFieldPos("Z08_PVGERA" , oMark:aHeader)
Local aOpc 		:= {"1-Produto","2-Recurso","3-Sld.Disponivel","4-Pedido" }
Local cCombo    := space(1)
Local nPos		:=0

Private nPos:=0

oMainWnd:ReadClientCoords()

oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
oPesquisa := TGet():New(10,90,bSetGet(cPesquisa),oJanPesq,90,08,,,,,,,,.T.,,,{||.T.})

oBotao := TButton():New(10,150,"&Ok",oJanPesq,{|| nPos:=oCombo:nAt, oJanPesq:End()},30,10,,,,.T.)

Activate msDialog oJanPesq Centered
cTmp := substr(cCombo , 1 , 1)

If nPos==1
	
	aColsAux:=aSort(oMark:aCols,,,{|x,y| (x[nPosProd]) < (y[nPosProd])})
	oMark:aCols:={}
	oMark:aCols:=aColsAux
	
	If cPesquisa != " "
		nPos := aScan(oMark:aCols , {|x| x[nPosProd] == cPesquisa })
		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Alert("Produto nใo encontrado!")
		Endif
	Endif
	
ElseIf nPos==2
	
	aColsAux:=aSort(oMark:aCols,,,{|x,y| (x[nPosRecur]) < (y[nPosRecur])})
	oMark:aCols:={}
	oMark:aCols:=aColsAux
	If cPesquisa != " "
		nPos := aScan(oMark:aCols , {|x| x[nPosRecur] == cPesquisa })
		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Alert("Recurso nใo encontrado!")
		Endif
	Endif
ElseIf nPos==3
	
	aColsAux:=aSort(oMark:aCols,,,{|x,y| (STRZERO(x[nPosQuant]) < STRZERO(y[nPosQuant]))})
	oMark:aCols:={}
	oMark:aCols:=aColsAux
	oMark:oBrowse:refresh()

ElseIf nPos==4
	
	aColsAux:=aSort(oMark:aCols,,,{|x,y| (x[nPosPV]) < (y[nPosPV])})
	oMark:aCols:={}
	oMark:aCols:=aColsAux
	If cPesquisa != " "
		nPos := aScan(oMark:aCols , {|x| x[nPosPV] == cPesquisa })
		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Alert("PV nใo encontrado!")
		Endif
	Endif
	
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  11/23/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Programacao PV/OP/PC                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function  fGeraProg()
****************************
Local aProdAgl:={}
Local lRet:=.F.
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosProd	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_COD"})
Local nPosStatus:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
Local nPosRECNO:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
Local i

If Aviso("Confirma","Confirma gera็ใo da programa็ใo para os itens marcados?",{"Sim","Nao"})==1
	
	MsgRun("Aguarde, aglutinando produtos...",,{|| aProdAgl:= fAglut()} )
	
	If len(aProdAgl)>0
		
		MsgRun("Aguarde, gerando ordens de produ็ใo...",,{|| aProdAgl:=fGeraOP(aProdAgl)} )
		
		oMark:oBrowse:Refresh()
		
	Else
		Alert("Nใo foram localizados itens marcados para gera็ใo!")
	Endif
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  05/24/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAglutina array com produtos para gera็ใo da OP              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAglut()
***********************
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosProd	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_COD"})
Local nPosQuant	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_QUANT"})
Local nPosSeq	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_SEQ"})
Local nPosOPDEST:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_OPDEST"})
Local aProdAgl:={}
Local c
Local cProd	:=""
Local nQuant:=0

Private cPedido

For c:=1 to len(oMark:aCols)
	If Empty(oMark:aCols[c][nPosOPDEST])
		/*
		If mv_par07==1
		If (!Empty(cProd).and.cProd<>oMark:aCols[c][nPosProd]).or.; /// Mudou o produto
		(!Empty(cProd).and.c==len(oMark:aCols).and. nQuant>0) 	/// Ultimo registro do aCols
		aadd(aProdAgl,{cProd,nQuant,.F.,"",0})
		cProd	:=""
		nQuant:=0
		Endif
		
		If oMark:aCols[c][nPosFLAG] == "LBOK" .and.Empty(oMark:aCols[c][nPosSeq])
		Alert("Todos os itens marcados precisam estar com sequencia informada!")
		Return {}
		Endif
		
		If oMark:aCols[c][nPosFLAG] == "LBOK" .and.!Empty(oMark:aCols[oMark:nAt][nPosSeq])
		If Empty(cProd)
		cProd:=oMark:aCols[c][nPosProd]
		nQuant:=oMark:aCols[c][nPosQuant]
		Else
		nQuant+=oMark:aCols[c][nPosQuant]
		Endif
		EndIf
		Else
		*/
		If oMark:aCols[c][nPosFLAG] == "LBOK"
			If Empty(oMark:aCols[c][nPosSeq])
				Alert("Todos os itens marcados precisam estar com sequencia informada!")
				Return {}
			Endif
			aadd(aProdAgl,{oMark:aCols[c][nPosProd],oMark:aCols[c][nPosQuant],.F.,"",c})
			
			
			
		Endif
	Endif
Next c

If !Empty(cProd).and. nQuant>0
	aadd(aProdAgl,{cProd,nQuant,.F.,"",0})
Endif

Return aProdAgl


Static Function fGeraPV(aProdAgl)
*********************************
Local aCabec:=aItem:=aItens:={}
Local cItem	:="00"
Local cTes	:="819"
Local c

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

aCabec := {{"C5_TIPO"    ,"N"             			,Nil},;
{"C5_CLIENTE" ,"22111" 			,Nil},;
{"C5_LOJACLI" ,"01" 			,Nil},;
{"C5_CONDPAG" ,"001" 			,Nil},;
{"C5_TABELA"  ,"STD"  			,Nil}}

For c:=1 to len(aProdAgl)
	
	cItem   :=Soma1(cItem)
	
	aItem := {{"C6_ITEM",	cItem   			,Nil},;
	{"C6_PRODUTO",			aProdAgl[c][1]		,Nil},;
	{"C6_QTDVEN",			aProdAgl[c][2]  		,Nil},;
	{"C6_TES",				cTes 					,Nil}}
	
	aadd(aItens,aItem)
	
	
Next c

MSExecAuto({|x,y,z| MATA410(x,y,z)},aCabec,aItens,3)

If lMsErroAuto
	DisarmTransaction()
	MostraErro()
Else
	cPedido:=SC5->C5_NUM
Endif


Return !lMsErroAuto


Static Function fGeraOP(aProdAgl)
*********************************
Local i, j
Local nPosStatus:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
Local nPosRECNO:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosProd	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_COD"})
Local nPosOPDEST:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_OPDEST"})
Local nPosSeq:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_SEQ"})
Local dDatProd
Local cRoteiro
Local lContinua:=.T.

Private aVD171OPS:={}

Pergunte("MT650OPP",.T.)

dDatProd:=mv_par01

For i:=1 to len(aProdAgl)

    SB1->(DBSetOrder(1))
    SG2->(DBSetOrder(1))

	SB1->(dbSeek(xFilial("SB1") + aProdAgl[i][1]))
	Z08->(DBGoto(oMark:aCols[aProdAgl[i][5]][nPosRECNO]))

	lContinua:=.T.
	
	If !Empty(Z08->Z08_RTOPER)
       cRoteiro:=Z08->Z08_RTOPER
    Else   
       cRoteiro:=If(!Empty(SB1->B1_OPERPAD),SB1->B1_OPERPAD,"01")
    Endif
	
	If SG2->(DBSeek(xFilial("SG2")+SB1->B1_COD+cRoteiro))
	   If SG2->G2_MSBLQL=="1"  /// Roteiro Bloqueado
           If Aviso("Roteiro Bloqueado","O roteiro "+cRoteiro+" do produto "+Alltrim(SB1->B1_COD)+" estแ bloqueado. Deseja continuar com a gera็ใo da OP deste produto?",{"Sim","Nao"})==2
              lContinua:=.F.
           Endif
	   Endif
	Else
           If Aviso("Roteiro Nใo Encontrado","O roteiro "+cRoteiro+" do produto "+Alltrim(SB1->B1_COD)+" nใoa foi localizado. Deseja continuar com a gera็ใo da OP deste produto?",{"Sim","Nao"})==2
              lContinua:=.F.
           Endif
	Endif
	 
	If lContinua
	
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.
		
		cNumOP := GetNumSC2()
		
		aMata650  :={}
		AADD(aMata650,{'C2_NUM'     ,cNumOP		 		,".T."})
		AADD(aMata650,{'C2_ITEM'    ,StrZero(i,2) 		,".T."})
		AADD(aMata650,{'C2_SEQUEN'  ,"001" 				,".T."})
		AADD(aMata650,{'C2_PRODUTO' ,SB1->B1_COD		,NIL})
		AADD(aMata650,{'C2_LOCAL'   ,SB1->B1_LOCPAD     ,NIL})
		AADD(aMata650,{'C2_QUANT'   ,aProdAgl[i][2]     ,NIL})
		AADD(aMata650,{'C2_UM'      ,SB1->B1_UM	     	,NIL})
		AADD(aMata650,{'C2_DATPRI'  ,dDataBase 		 	,".T."})
		AADD(aMata650,{'C2_DATPRF'  ,dDataBase  		,".T."})
		AADD(aMata650,{'C2_TPOP'    ,"F"                ,NIL})
		AADD(aMata650,{'C2_EMISSAO' ,dDataBase 		 	,NIL})
		
		
		If !Empty(Z08->Z08_CLIENT)
			SA1->(DBSetOrder(1))
			AADD(aMata650,{'C2_CLIENTE'  ,Z08->Z08_CLIENT  		,".T."})
			AADD(aMata650,{'C2_LOJA'    ,Z08->Z08_LOJA        ,".T."})
			If SA1->(DBSeek(xFilial("SA1")+Z08->(Z08_CLIENT+Z08_LOJA)))
				AADD(aMata650,{'C2_NOMCLI'    ,SA1->A1_NOME        ,".T."})
			Endif
		ElseIf !Empty(Z08->Z08_PVGERA)
			SC5->(DBSetOrder(1))
			SA1->(DBSetOrder(1))
			If SC5->(DBSeek(Z08->Z08_FILORI+Z08->Z08_PVGERA))
				AADD(aMata650,{'C2_CLIENTE'  ,SC5->C5_CLIENTE  		,".T."})
				AADD(aMata650,{'C2_LOJA'    ,SC5->C5_LOJACLI        ,".T."})
				SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
				AADD(aMata650,{'C2_NOMCLI'    ,SA1->A1_NOME        ,".T."})
			Endif
		ElseIf !Empty(Z08->Z08_OP)
			SC2->(DBSetOrder(1))
			If SC2->(DBSeek(Z08->Z08_FILORI+Z08->Z08_OP))
				AADD(aMata650,{'C2_CLIENTE'  ,SC2->C2_CLIENTE  		,".T."})
				AADD(aMata650,{'C2_LOJA'    ,SC2->C2_LOJA        ,".T."})
				If SA1->(DBSeek(xFilial("SA1")+SC2->(C2_CLIENTE+C2_LOJA)))
					AADD(aMata650,{'C2_NOMCLI'    ,SA1->A1_NOME        ,".T."})
				Endif
			Endif
		Endif
		
		If !Empty(Z08->Z08_RTOPER)
			AADD(aMata650,{'C2_ROTEIRO'  ,Z08->Z08_RTOPER  		,".T."})
		Endif
		
		If Empty(Z08->Z08_DTPROD)
			AADD(aMata650,{'C2_DTPRO'  ,dDatProd  		,".T."})
		Else
			AADD(aMata650,{'C2_DTPRO'  ,Z08->Z08_DTPROD  		,".T."})
		Endif
		
		AADD(aMata650,{'AUTEXPLODE' ,'S'                ,NIL})
		
		//-- Chamada da rotina automatica
		
		msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

		Pergunte("VED175",.F.)
		
		// Mostra Erro na geracao de Rotinas automaticas
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return
		Else
			aProdAgl[i][3]:=.T.
			aProdAgl[i][4]:=SC2->(cNumOP+StrZero(i,2)+"001")
			oMark:aCols[aProdAgl[i][5]][nPosStatus]	:="BR_VERMELHO"
			oMark:aCols[aProdAgl[i][5]][nPosFLAG]	:="LBNO"
			oMark:aCols[aProdAgl[i][5]][nPosOPDEST]	:=aProdAgl[i][4]
			Z08->(DBGoto(oMark:aCols[aProdAgl[i][5]][nPosRECNO]))
			Reclock("Z08",.F.)
			Z08->Z08_OPDEST	:=aProdAgl[i][4]
			Z08->Z08_STATUS	:="O"
			Z08->Z08_SEQ	:=oMark:aCols[aProdAgl[i][5]][nPosSeq]
			Z08->(MSUnlock())
			aadd(aVD171OPS,SC2->C2_FILIAL+aProdAgl[i][4])
		Endif
		
	    MSUnlockAll()
	
	Endif

Next i

If Len(aVD171OPS)=0
	Alert("Nใo foram geradas OPs para os pedidos selecionados. Verifique os saldos em estoque e entradas previstas para os produtos!")
Endif

Pergunte("VED175",.F.)

Return aProdAgl


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณMicrosiga           บ Data ณ  07/30/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD175SEQ()
**************************
Local nPosREC	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
Local nPosSEQ	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_SEQ"})
Local c

Private cPedido

For c:=1 to len(oMark:aCols)
	
	Z08->(DBGoto(oMark:aCols[c][nPosREC]))
	Reclock("Z08",.F.)
	Z08->Z08_SEQ:=oMark:aCols[c][nPosSEQ]
	Z08->(MSUnlock())
	
Next c

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณMicrosiga           บ Data ณ  07/30/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function VD175EXC()
**************************
Local nPosREC:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local c

For c:=1 to len(oMark:aCols)
	If oMark:aCols[c][nPosFLAG]=="LBOK"
		Z08->(DBGoto(oMark:aCols[c][nPosREC]))
		If Empty(Z08->Z08_OPDEST)
			Reclock("Z08",.F.)
			Z08->(DBDelete())
			Z08->(MSUnlock())
		Else
			Alert("Apenas programa็๕es sem OP gerada podem ser excluidas. Exclua a OP "+Z08->Z08_OPDEST+" antes de excluir a programa็ใo!")
		Endif
	Endif
Next c

VED175Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณMicrosiga           บ Data ณ  07/30/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD175Visual()
*****************************
Local nPosREC:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECSG2"})
Local nPosCod:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_COD"})
Private aSize   :={}
Private aInfo   :={}
Private aMemos  :={}
Private aObjects:={}
Private aPosObj :={}
Private nOpcx:=2
Private aItensChk :=  {}

PRIVATE aRotina	:= {{"Pesquisar","AxPesqui"  , 0 , 1, 0, .F.},;  //"Pesquisar"
{"Visualizar","A630Visual", 0 , 2, 0, nil},;  //"Visualizar"
{"Incluir","A630Inclui", 0 , 3, 0, nil},;  //"Incluir"
{"Alterar","A630Altera", 0 , 4, 0, nil},;  //"Alterar"
{"Excluir","A630Deleta", 0 , 5, 3, nil}}	 //"Excluir"


AADD(aObjects,{100,If(SuperGetMV("MV_UNILIN",.F.,.F.),040,020),.T.,.F.,.F.})
AADD(aObjects,{100,100,.T.,.T.,.F.})

aSize:=MsAdvSize()
aInfo:={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj:=MsObjSize(aInfo,aObjects)

If U_VD175G2(oMark:aCols[oMark:nAt][nPosCod],.T.)
	A630Visual("SG2",SG2->(Recno()),nOpcx)	///MATA630
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณMicrosiga           บ Data ณ  07/30/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD175SZ5()
*****************************
Local nPosCod:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_COD"})

Private cCadastro:="Roteiro Alternativo"
Private aRotina:={}

SZ5->(DBSetOrder(1))

If SZ5->(DBSeek(xFilial("SZ5")+oMark:aCols[oMark:nAt][nPosCod]))
	VD175SZ5V(oMark:aCols[oMark:nAt][nPosCod])
Else
	Alert("Cadastro nใo localizado")
Endif

Return


Static Function VD175SZ5V(cProd)
*********************************
Local nUsado	:= 0
Local cProdIn   :=""
Local aHeader2:={}
Local aCols2:={}
Local oFont08 	:= oSend(TFont(),"New","MS Sans Serif",0,08,,.F.) //Fonte MS Sans Serif em modo negrito
Local i, _ni

dbSelectArea("SX3")
SX3->(dbsetorder(1))
SX3->(dbSeek("SZ5"))
While SX3->(!Eof()).And.(x3_arquivo=="SZ5")
	If X3USO(x3_usado).And.cNivel>=x3_nivel.AND.X3_CONTEXT<>"V"
		nUsado ++
		Aadd(aheader2,{X3_TITULO, x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	Endif
	dbSkip()
End

acols2:={}

dbSelectArea("SZ5")
While SZ5->(!Eof()) .And. (xFilial("SZ5") + cProd)==SZ5->(Z5_FILIAL+Z5_COD)
	AADD(acols2,Array(nUsado+1))
	For _ni:=1 to nUsado-1
		acols2[len(acols2)][_ni]:=&(aheader2[_ni,2])
	Next
	acols2[Len(acols2),nUsado+1]:=.F.
	SZ5->(dbSkip())
End

oMainWnd:ReadClientCoords()
oDlgSZ5 := MsDialog():New(oMainWnd:nTop+150,oMainWnd:nLeft+150,oMainWnd:nBottom-150,oMainWnd:nRight-150,OemToAnsi("Aproveitamentos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnlSZ5 := TPanel():New(nil,nil,,oDlgSZ5,,.T.,.F.,,,1,1,,)   //// Painel total
oPnlSZ5:Align := CONTROL_ALIGN_ALLCLIENT

oPnlSZ5Top := TPanel():New(nil,nil,,oPnlSZ5,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlSZ5Top:Align := CONTROL_ALIGN_ALLCLIENT

oPnlSZ5Bot := TPanel():New(nil,nil,,oPnlSZ5,,.T.,.F.,,,30,30,,) /// Painel inferior
oPnlSZ5Bot:Align := CONTROL_ALIGN_BOTTOM

@ 001,001 To (oPnlSZ5Top:nClientHeight/2)-015 ,(oPnlSZ5Top:nClientWidth/2)-001  Label oemtoansi("Aproveitamentos") Of oPnlSZ5Top Pixel

MBPro := MsNewGetDados():New(010, 010, (oPnlSZ5Top:nClientHeight/2)-020, (oPnlSZ5Top:nClientWidth/2)-005,  ,"AllwaysTrue","AllwaysTrue" , , , , , , , , oPnlSZ5Top  ,aHeader2,aCols2)

oBotaoCan	:= TButton():New(005,505,"&Fechar",oPnlSZ5Bot,{|| oDlgSZ5:End()},50,20,,oFont08,,.T.)

Activate Dialog oDlgSZ5 Centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/08/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclusใo de registros na tabela de programa็ใo de produ็ใo  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD175Inc()
**************************
Private cCadastro :="Programacao da Filial"
Private c75RotOper:=""/// Variavel usada na consulta padrใo

AxInclui("Z08")

VED175Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/08/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressใo de OP                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD175Imp()
**************************
Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
Local nPosOPDEST:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z08_OPDEST"})
Local c

Private aVD171OPS:={}


For c:=1 to len(oMark:aCols)
	If oMark:aCols[c][nPosFLAG] == "LBOK".and.!Empty(oMark:aCols[c][nPosOPDEST])
		aadd(aVD171OPS,xFilial("SC2")+oMark:aCols[c][nPosOPDEST])
	Endif
Next c

If len(aVD171OPS)
	asort(aVD171OPS)
	U_VED114B()
Endif

Pergunte("VED175",.F.)

Return


Static Function VD175Alt()
**************************
Local nRECNO:= oMark:aCols[oMark:nAt][aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "RECNO"})]
Private cCadastro :="Programacao da Filial"
Private c75RotOper:=""/// Variavel usada na consulta padrใo

Z08->(DbGoto(nRECNO))

AxAltera("Z08",Z08->(Recno()),4 ,,,,,".T.")

VED175Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณMicrosiga           บ Data ณ  08/09/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetRot(cProd)
******************************
Local lTemAlt:=.F.
Local cQuery:=""

cQuery:=" SELECT COUNT (DISTINCT G2_CODIGO) TR_ROT FROM "+RetSqlTab("SG2")+" WHERE "+ RetSqlCond("SG2")+" AND G2_PRODUTO='"+cProd+"'"

If Select("TMP3") <> 0
	TMP3->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.T.,.F.)

lTemAlt:=TMP3->TR_ROT>1

Return lTemAlt


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED175    บAutor  ณFabricio Cargnin    บ Data ณ  08/09/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta de roteiros cadastrados para o produto            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD175G2(cProduto)


Local oDlg, oLbx
Local aCpos  := {}
Local aRet   := {}
Local cQuery := ""
Local cAlias := GetNextAlias()
Local lRet   :=.F.

c75RotOper:=""/// Variavel usada na consulta padrใo

cQuery := " SELECT DISTINCT SG2.G2_CODIGO, SG2.G2_PRODUTO, SG2.G2_RECURSO, G2_MSBLQL "
cQuery +=   " FROM " + RetSqlName("SG2") + " SG2 "
cQuery +=  " WHERE SG2.D_E_L_E_T_ = ' ' "
cQuery +=    " AND SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
cQuery += " AND SG2.G2_PRODUTO = '" + cProduto + "' "
cQuery += " ORDER BY 2,1 "

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

While (cAlias)->(!Eof())
	aAdd(aCpos,{(cAlias)->(G2_CODIGO), (cAlias)->(G2_PRODUTO), (cAlias)->(G2_RECURSO), If( (cAlias)->(G2_MSBLQL)=="1","S","N")})
	(cAlias)->(dbSkip())
End
(cAlias)->(dbCloseArea())

If Len(aCpos) < 1
	aAdd(aCpos,{" "," "," "," "})
EndIf                            ?

DEFINE MSDIALOG oDlg TITLE "Roteiro de opera็๕es" FROM 0,0 TO 240,500 PIXEL

@ 10,10 LISTBOX oLbx FIELDS HEADER "Roteiro", "Produto","Recurso" ,"Rt.Bloqueado" SIZE 230,95 OF oDlg PIXEL

oLbx:SetArray( aCpos )
oLbx:bLine     := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2], aCpos[oLbx:nAt,3], aCpos[oLbx:nAt,4]}}
oLbx:bLDblClick := {|| {oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}}

DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

If Len(aRet) > 0 .And. lRet
	If Empty(aRet[1])
		lRet:=.F.
	Else
		SG2->(dbSetOrder(1))
		SG2->(dbSeek(xFilial("SG2")+aRet[2]+aRet[1]))
		c75RotOper:=aRet[1]  /// Variavel usada na consulta padrใo
	EndIf
EndIf

Return lRet


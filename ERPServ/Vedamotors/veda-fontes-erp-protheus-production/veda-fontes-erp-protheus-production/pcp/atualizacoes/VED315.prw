#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#Include "protheus.ch"
#Include "FWPrintSetup.ch"

#DEFINE IMP_SPOOL 2
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315     บAutor  ณWillian Wamser    บ Data ณ  04/08/16    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de impressใo de DANFe na expedicao	                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED315()
********************
Local oPnl
Local aCampos		:= {}
Local cPerg			:= "VED315"
Local lInverte		:= .F.
Local oFontNegr 	:= oSend(TFont(),"New","MS Sans Serif",0,08,,.T.) //Fonte MS Sans Serif em modo negrito
Local aHeader   	:= {}
Local aCols 		:= {}
Local aCpo			:= {}
Private oDlg
Private oMark
Private cIndex 		:= CriaTrab(NIl,.f.)
Private oQtdPed
Private oPesos
Private oPed
Private oProd
Private nBLqCred	:= 1
Private cIndex 		:= CriaTrab(NIl,.f.)
Private aCores		:= {}
Private aAlts		:= {}
Private aSaldos170	:= {}

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Impressใo de DANF-e de pedidos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
	
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	
	aHeader := fHeader()
	MsgRun("Aguarde, selecionando pedidos...",, {|| aCols:=VED315Stru(1)})
	
	oMark :=MsNewGetDados():New(20,1,1,1,/*GD_UPDATE*/,,,,,,,,,,oPnlTop,aHeader,aCols)
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:oBrowse:blDblClick := {||  fMark()  }
	
	oBotAnali := TButton():New(001,5,"&Imprimir DANF-e"	,oPnlInf,{||fBuscPed()} ,55,15,,,,.T.)
	oBotAtual := TButton():New(001,065,"&Atualizar"	,oPnlInf,{||MsgRun("Aguarde, atualizando registros...",,{||VED315Stru()} )} ,55,15,,,,.T.)
	oBotAnali := TButton():New(001,125,"&Atualiza Parametros"	,oPnlInf,{|| MsgRun("Aguarde, selecionando pedidos...",,{||VED315Stru(3)} )}	,55,15,,,,.T.)
	oBotPesq  := TButton():New(001,185,"&Pesquisar Pedido"	,oPnlInf,{|| MsgRun("Aguarde, pesquisando pedidos...",,{||VD315Pesq()} )}	,55,15,,,,.T.)

	Activate msDialog oDlg Centered On Init fRefresh()
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315    บAutor  ณWillian Wamser    บ Data ณ  08/16/16   บฑฑ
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

aAdd(aButtons,{ "LEGENDA", {||  U_VD315LEG() }  , "Legenda","Legenda" })

EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
oMark:Refresh()
oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315     บAutor  ณWillian Wamser    บ Data ณ  04/08/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os pedidos aptos a serem impressos.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED315Stru(nOpca)
*********************************
Local aTam   	:= {}
Local aItens 	:= {}
Local aPesos	:= {}
Local lPadrao	:=.T.
Local cLegenda  :=""

//dbSelectArea("SF2")
dbSelectArea("Z11")


If nOpca<>1   /// Refresh da tela
	If nOpca==3
		Pergunte("VED315",.T.)
	
	Else
		Pergunte("VED315",.F.)
	EndIf
	oMark:aCols:={}
Endif

cQuery :=" SELECT "
cQuery +="  	C5_NUM,C5_NOTA,C5_VDVIASE, C5_CLIENTE,C5_LOJACLI,A1_NOME,A4_NOME,C5_EMISSAO,C5_FILIAL, F2_QTIMPNF"
cQuery +=" FROM "
cQuery +="  	Z11010 Z11 "
cQuery +="		    LEFT JOIN SC5010 C5 ON  "
cQuery +="				C5.C5_NUM = Z11.Z11_NUMPED AND Z11.Z11_FILIAL = C5.C5_FILIAL "
cQuery +="			LEFT JOIN SA1010 A1 ON "
cQuery +="				A1.A1_COD = C5.C5_CLIENTE "// AND A1.A1_FILIAL = C5.C5_FILIAL
cQuery +="			LEFT JOIN SA4010 A4 ON "
cQuery +="				A4.A4_COD = C5.C5_TRANSP  "//AND A4.A4_FILIAL = C5.C5_FILIAL
cQuery +="			LEFT JOIN SF2010 F2 ON "
cQuery +="				F2.F2_FILIAL = C5.C5_FILIAL "
cQuery +="				AND F2.F2_DOC = C5.C5_NOTA "
cQuery +="				AND C5.C5_SERIE = F2.F2_SERIE "
cQuery +=" WHERE "
cQuery +=" 		F2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
cQuery +=" 		AND "
cQuery +=" 		C5_NUM BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' ""
cQuery +=" 		AND "
cQuery +=" 		C5_NOTA BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' ""

If mv_par07==1
	cQuery+=" AND ISNULL(F2.F2_FIMP,' ') <>'S'	"	
Endif 

cQuery +=" ORDER BY C5_NUM "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

TCSetField("TMP2","C6_ENTREG","D",08,0)

// atualiza os dados da area temporaria, arquivo com dados
// a serem trabalhados na atualiza็ใo.
SC5->(dbSetOrder(1))
SA4->(dbSetOrder(1))
SA2->(dbSetOrder(1))
SA1->(dbSetOrder(1))
SC9->(dbSetOrder(1))
SC6->(dbSetOrder(1))

While TMP2->(!Eof())
		
	SC5->(dbSeek(TMP2->C5_FILIAL + TMP2->C5_NUM))
	SC9->(dbSeek(TMP2->C5_FILIAL + TMP2->C5_NUM))
	SC6->(dbSeek(TMP2->C5_FILIAL + TMP2->C5_NUM))
	SA1->(DbSeek(xFilial("SA1")+TMP2->C5_CLIENTE+TMP2->C5_LOJACLI))
	SA4->(dbSeek(xFilial("SA4")+ SC5->C5_TRANSP))
    Z11->(DBSetOrder(1))

	IF TMP2->F2_QTIMPNF == 0
		cLegenda:="BR_VERDE"
	ElseIf TMP2->F2_QTIMPNF >0
		cLegenda:="BR_VERMELHO"
	EndIf

	aadd(aItens,{"LBNO",cLegenda,TMP2->C5_NUM,TMP2->C5_NOTA,TMP2->F2_QTIMPNF, TMP2->C5_CLIENTE,TMP2->C5_LOJACLI,SA1->A1_NOME,SA4->A4_NOME,SC5->C5_EMISSAO,.f.})
	
	TMP2->(Dbskip())
End

If nOpca<>1
	oMark:aCols:=aItens
	oMark:oBrowse:Refresh()
Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315     บAutor  ณWillian Wamser    บ Data ณ  04/08/16  บฑฑ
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
Local nPosCli	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "C5_CLIENTE"})
Local nPosLoja  := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "C5_LOJACLI"})
Local nPosLibera:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "TR_LIBERA"})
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
ฑฑบPrograma  ณVED315     บAutor  ณWillian Wamser    บ Data ณ  04/08/16  บฑฑ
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

SX3->(dbSeek("C5_NUM"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("C5_NOTA"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

Aadd(aHdr,{Trim("Vias Impressas") , "F2_QTIMPNF" , "@E 9,999" , 6 , 0,".F.","","C","","V","","","","V"})

SX3->(dbSeek("C5_CLIENTE"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("C5_LOJACLI"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

SX3->(dbSeek("A1_NOME"))
Aadd(aHdr,{"Cliente" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("A3_NOME"))
Aadd(aHdr,{"Transportadora" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

SX3->(dbSeek("C5_EMISSAO"))
Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 20 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315    บAutor  ณWillian Wamser    บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD315LEG
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERMELHO"   	,OemToAnsi("Pedido jแ impresso")})
aAdd(aSituacoes,{"BR_VERDE",OemToAnsi("Pedido nใo impresso")})

BrwLegenda("Impressใo de DANF-e de pedidos","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315    บAutor  ณWillian Wamser    บ Data ณ  08/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa pedido no browse                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD315Pesq()
**************************
Local cPesquisa := CriaVar("C5_NUM" , .F.)
Local nPosPed :=gdFieldPos("C5_NUM" , oMark:aHeader)
Local aOpc 		:= {"1-Numero do Pedido" }
Local cCombo    := space(1)
Local nPos		:=0
oMainWnd:ReadClientCoords()

oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa",,,.F.,,,,,oMainWnd,.T.,,,.F.)

oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
oPesquisa := TGet():New(10,90,bSetGet(cPesquisa),oJanPesq,90,08,,,,,,,,.T.,,,{||.T.})

oBotao := TButton():New(10,150,"&Ok",oJanPesq,{|| oJanPesq:End()},30,10,,,,.T.)

Activate msDialog oJanPesq Centered
cTmp := substr(cCombo , 1 , 1)

If cPesquisa != " "
	nPos := aScan(oMark:aCols , {|x| x[nPosPed] == cPesquisa })
	If nPos<>0
		oMark:oBrowse:nAt:=nPos
		oMark:oBrowse:refresh()
	Else
		Alert("Pedido nใo encontrado!")
	Endif
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED315    บAutor  ณWillian Wamser    บ Data ณ  07/05/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Controle do sequencial de impressใo do pedido              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VDMaxZ11(cPedido)
*******************************
Local cSequen	:="000000"
Local cQuery	:=" "

cQuery += "	SELECT MAX(Z11_SEQ) Z11_SEQ FROM  "+RetSqlTab("Z11")
cQuery += "	WHERE "+RetSqlFil("Z11")
cQuery += "		AND Z11_NUMPED='"+cPedido+"' AND " + RetSqlDel("Z11")


If Select("QZ11") <> 0
	QZ11->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QZ11",.T.,.F.)

If QZ11->(!Eof()).and.!Empty(QZ11->Z11_SEQ)
	cSequen:=QZ11->Z11_SEQ
Endif


Return cSequen


Static Function fBuscaSeq(cPedido)
**********************************
Local cAuxSeq
Local aASeq:={}

cQueryZ11:=" SELECT DISTINCT Z11_SEQ SEQ "
cQueryZ11+=" FROM "+RetSqlTab("Z11")+" WHERE Z11_FILIAL='"+xFilial("Z11")+"' AND Z11_NUMPED='"+cPedido+"' "
cQueryZ11+=" 	AND "+RetSqlDel("Z11")+" ORDER BY Z11_SEQ "

If Select("QRYZ11") <> 0
	QRYZ11->(dbCloseArea())
Endif

TCQUERY cQueryZ11 NEW ALIAS "QRYZ11"

While QRYZ11->(!Eof())
	If !Empty(QRYZ11->SEQ)
		aadd(aASeq,QRYZ11->SEQ)
	Endif
	QRYZ11->(DBSkip())
End

If len(aASeq)>1
	
	oDlgSeq := MSDialog():New(100,100,210,400,"Sele็ใo de Sequencia "+cPedido,,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oSay1  := TSay():New( 010,010,{||"Selecione a sequencia p/ Impressใo do Pedido "+cPedido},oDlgSeq,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
	TComboBox():New(023,50,bSetGet(cAuxSeq),aASeq,55,30,oDlgSeq,,,,,,.T.,,,)
	TButton():New(40,50,"OK",oDlgSeq,{|| oDlgSeq:End() },55,10,,,,.T.,,"Confirma",,,,)
	
	Activate MSDialog oDlgSeq Centered
ElseIf len(aASeq)<>0
	cAuxSeq:=aASeq[1]
Endif

Return cAuxSeq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDXFUN   บAutor  ณWillian Wamser Rosa บ Data ณ  20/01/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que obtem pedidos selecionados na grade.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fBuscPed()

	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosPed	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "C5_NUM"})
	Local j:=1
	Local aNfe:={}
	For j:=1 to len(oMark:aCols)
		
		If oMark:aCols[j][nPosFLAG] == "LBOK"
		
			SC5->(DBSetOrder(1))
			SC5->(DBSeek(xFilial("SC5")+oMark:aCols[j][nPosPed]))
			aadd(aNfe,{SC5->C5_NOTA,SC5->C5_SERIE})
					
		Endif
		
	Next j	
	
	If(len(aNfe)>0)
		U_VED315IM(aNfe,)
		Aviso("DANFE","Impress๕es realizadas com sucesso.",{"OK"},3)
	Else
		Aviso("Aviso!","Por favor, selecione um pedido",{"OK"},3)
	EndIf
		
	aCols := {}
	MsgRun("Aguarde, selecionando pedidos...",, {|| aCols:=VED315Stru()})
	oMark:SetArray(aCols)
	oMark:oBrowse:Refresh()
Return

User Function VED315IM(aNfe,aSequen)
*******************************
	Local i
	//Local aNfeImp :={}
	Local nCont:=1
	Local aCli:={}
	Private aNFs:={}
	Default aSequen:={}

	while (nCont<=len(aNfe))

		//aadd(aNfeImp,{aNfe[nCont][1],aNfe[nCont][2]})

		fPrintDanfe(aNfe[nCont][1],aNfe[nCont][2],aSequen)

		If len(aNFs)>0//.and.Aviso("Imprimir Packing?","Deseja imprimir o packing list das Danfes impressas?",{"Sim","Nao"})==1
			
			//	For i:=1 to len(aNFs)
			//	    SF2->(DBSetOrder(1))
			//	    If SF2->(DBSeek(xFilial("SF2")+aNFs[i][1]+aNFs[i][2]))
			U_VEDR121(.F.,aNFs,.T.)   //// Impressใo packing
			//		Endif
			//    Next i
		Endif
		////SpedDanfe()

		///If len(aSequen)>0 .and. len(aNFs)>0.and.Aviso("Imprimir Residuos?","Deseja imprimir os relat๓rios de resํduos?",{"Sim","Nao"})==1
		/*If len(aNFs)>0//.and.Aviso("Imprimir Residuos?","Deseja imprimir os relat๓rios de resํduos?",{"Sim","Nao"})==1

			////aadd(aNFs,{SF2->F2_DOC,SF2->F2_SERIE})
			For i:=1 to len(aNFs)
				SF2->(DBSetOrder(1))
				SF2->(DBSeek(xFilial("SF2")+aNFs[i][1]+aNFs[i][2]))
				If Ascan(aCli,SF2->(F2_CLIENTE+F2_LOJA))==0
					aadd(aCli,SF2->(F2_CLIENTE+F2_LOJA))
					U_C2VD003(.F.,.T.)   /// Relat๓rio de resํduos do cliente
				Endif
			Next i    

		Endif*/
		nCont:=nCont+1
	EndDo
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGerPDF    บAutor  ณMax Ivan            บ Data ณ  23/04/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a transmissao dos e-mails com os PDFs.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGerDanfe.prw                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPrintDanfe(cNota,cSerie,aSequen)
************************************************
	Local cIdEnt   	:= U_fGetIDEnt()
	Local cPathArq 	:= "C:\smartclient\"
	Local cPathSrv 	:= "\saida\"
	Local cChvNfe  	:= ""
	Local aAreaSX1 	:= SX1->(GetArea())
	Local lGerou
	Local cArqNfe
	Local __RelDir  := cPathArq
	Local oDanfe1
	Local oSetup
	Local nFlags
	Local cAlias  :=	 "SF2"

	Local cFilNfe:=xFilial("SF2")
	Local cEmissao:=DTos(dDatabase)
	Local nTipo:=2
	Local nTpArq:=2
	Local nEnvMail:=2
	Local cPerg := "VED315"

	//Default aNfe:={}
	Default aSequen:={}
	Private lEnd  := .F.

	Private a_172_Seq:=aSequen

		Pergunte("NFSIGW",.F.)
		
		MV_PAR01:=cNota
		MV_PAR02:=cNota
		MV_PAR03:=cSerie
	
	cFilePrint       := cChvNfe
	cArqPdf		   := 'nfe' + cFilePrint + '-procnfe'
	lAdjustToLegacy  := .F.
	__RelDir         := cPathArq
	///			IMP_PDF          := 2
	oDanfe1 := FWMSPrinter():New("oDanfeI", IMP_SPOOL , lAdjustToLegacy,"c:\smartclient\",.F.) //:New("oDanfeI", 6 , lAdjustToLegacy,"c:\smartclient\",.F.)
	///			oDanfe1:lInJob   := .T.
	If !isBlind()
		oDanfe1:cPathPDF := cPathArq
		oDanfe1:lServer  := .F.
	Else
		oDanfe1:cPathPDF := cPathArq
		oDanfe1:lServer  := .T.
	EndIf
	///			oDanfe1:lViewPdf := .F.
	nFlags           := PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	////nFlags           := PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEMARGIN

	oSetup           := FWPrintSetup():New(nFlags, "DANFE")
	u_DANFE_P1(cIdEnt,,,oDanfe1,oSetup) ////,cArqPdf , .f.)

Return

Static Function fAjusSX1(cPerg)
********************************
Local aArea := GetArea()                                                                         

u_xPutSx1(cPerg,"01","Data de"				,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data Inicial"},{""},{""})
u_xPutSx1(cPerg,"02","Data Ate"				,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data Final"},{""},{""})
u_xPutSx1(cPerg,"03","Pedido de"			,"","","mv_ch3","C",6,0,1,"G","","SC5","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o Pedido Inicial"},{""},{""})
u_xPutSx1(cPerg,"04","Pedido Ate"			,"","","mv_ch4","C",6,0,1,"G","","SC5","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o Pedido Final"},{""},{""})
u_xPutSx1(cPerg,"05","Nota de"				,"","","mv_ch5","C",6,0,1,"G","","SF2","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o Nota Inicial"},{""},{""})
u_xPutSx1(cPerg,"06","Nota Ate"				,"","","mv_ch6","C",6,0,1,"G","","SF2","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o Nota Final"},{""},{""})
u_xPutSx1(cPerg,"07","Apenas Pendentes?	"	,"","","mv_ch7","N",01,0,1,"C","","","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{"Define se lista apenas pedido "},{"totalmente separados "},{""})


RestArea(aArea)

Return

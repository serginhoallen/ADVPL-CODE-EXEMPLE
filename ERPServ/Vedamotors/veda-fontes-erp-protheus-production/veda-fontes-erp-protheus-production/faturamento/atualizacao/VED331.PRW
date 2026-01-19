#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  09/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de sele็ใo de gera็ใo de demandas na filial           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED331 ()
********************
	Local cPerg			:= "VED331"
	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local aAlter        := {}
	Local aRecurso 		:={}
	Local cComboRec
	Local cComboImp
	Local cIptTxtOp		:=Space(11)
	Local cIptTxtPd		:=Space(16)

	Private cIptTQtd		:=Space(15)
	Private cIptTQtdP		:=Space(15)
	Private cIptTHrD		:=Space(5)
	Private cIptTHrP		:=Space(5)
	/*Private cIptTDt			:=date()
	Private cIptTDtF		:=date()*/

	Private oDlg
	Private oMark
	Private cIndex 		:= CriaTrab(NIl,.f.)
	Private aCores		:= {}
	Private aAlts		:= {}
	Private nColMrkOrd:=0

	dbSelectArea("Z14")

	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)
		
		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Acompanhamento de Produ็ใo"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.
		
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlCab := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,36,,)
		oPnlCab:Align := CONTROL_ALIGN_TOP

		oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,18,,)
		oPnlInf:Align := CONTROL_ALIGN_BOTTOM
		
		oPnlBot := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,100,100,,)
		
		oPnlBot:Align := CONTROL_ALIGN_BOTTOM

		//Combobox - Recurso
		oSay := TSay():New(05,1,{|| "Recurso:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		aRecurso:=fBuscaRec()
		oComboRec := TComboBox():New(01,23,bSetGet(cComboRec), aRecurso,200,20,oPnlCab,,{|| MsgRun("Aguarde, selecionando OP's...",,{||fCgCbx()})},,,,.T.,,,)
		oComboRec:lEditable:=.F. //Combobox como nใo editavel
		
		//Input Text - CABEวALHO - 1 linha
		oSay := TSay():New(05,223,{|| "OP:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		oIptTxtOp:= TGet():New(01,233,bSetGet(cIptTxtOp),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,{|| MsgRun("Aguarde, selecionando OP's...",,{||fCgIpTxt()})})
		
		oSay := TSay():New(05,275,{|| "Produto:"},oPnlCab,,,,,,.T.,,,68,20,,,,,,.F.)
		oIptTxtPd:= TGet():New(01,296,bSetGet(cIptTxtPd),oPnlCab,54,14,,,,,,,,.T.,,,{||.T.},,,{|| MsgRun("Aguarde, selecionando OP's...",,{||fCgIpTxt()})})

		//Input Text - CABEวALHO - 2 linha
		oSay := TSay():New(23,01,{|| "Hrs.Disp.:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		oIptHrD:= TGet():New(19,25,bSetGet(cIptTHrD),oPnlCab,20,14,,,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.)

		oSay := TSay():New(23,55,{|| "Hrs.Prog.:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		oIptHrP:= TGet():New(19,80,bSetGet(cIptTHrP),oPnlCab,20,14,,,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.)

		oSay := TSay():New(23,110,{|| "Ocupa็ใo:"},oPnlCab,,,,,,.T.,,,30,20,,,,,,.F.)
		oSayOcupa := TSay():New(23,138,{||"" },oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)

		fAltHrsRec() //Preencho os componentes oIptHrP e oIptHrD com as horas do recurso selecionado no componente oComboRec ao inicializar a tela

		/*oSay := TSay():New(23,162,{|| "Data Ini.:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		oIptDt:= TGet():New(19,183,bSetGet(cIptTDt),oPnlCab,40,14,,,,,,,,.T.,,,{||fAltDt()},,,,.F.)

		oSay := TSay():New(23,223,{|| "Data Fim:"},oPnlCab,,,,,,.T.,,,22,20,,,,,,.F.)
		oIptDtF:= TGet():New(19,246,bSetGet(cIptTDtF),oPnlCab,40,14,,,,,,,,.T.,,,{||fAltDt()},,,,.F.)*/

		oBotConPrg:= TButton():New(19,162/*287*/,"&Consultar Prog.",oPnlCab,{|| fbtnConPrg()},55,16,,,,.T.)

		//Combobox - Impresso
		oSay := TSay():New(05,351,{|| "Impresso:"},oPnlCab,,,,,,.T.,,,24,20,,,,,,.F.)
		oComboImp := TComboBox():New(01,376,bSetGet(cComboImp), {"0=Tudo","1=Sim","2=Nใo"},50,20,oPnlCab,,{|| MsgRun("Aguarde, selecionando OP's...",,{||fCgCbx()})},,,,.T.,,,)
		oComboImp:lEditable:=.F. //Combobox como nใo editavel

		//Input Text - RODAPษ
		oSay := TSay():New(05,344,{|| "Qtd.:"},oPnlInf,,,,,,.T.,,,68,20,,,,,,.F.)
		oIptTQtd:= 	TGet():New(01,356,bSetGet(cIptTQtd),oPnlInf,70,14,,,,,,,,.T.,,,{||.T.},,,,.T.)
		
		oSay := TSay():New(05,426,{|| "Qtd. P.:"},oPnlInf,,,,,,.T.,,,68,20,,,,,,.F.)
		oIptTQtdP:= TGet():New(01,443,bSetGet(cIptTQtdP),oPnlInf,70,14,,,,,,,,.T.,,,{||.T.},,,,.T.)

		//Grade Principal
		aHeader := fHeader(0)
		MsgRun("Aguarde, selecionando ordens de produ็ใo pendentes...",, {|| aCols:=VED331Stru(1)})
		
		oMark :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,aAlter,,,,,,oPnlTop,aHeader,aCols)
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oMark:oBrowse:blDblClick := {|| If(oMark:oBrowse:nColPos <>1,  MsgRun("Aguarde, listando recursos...",,{|| fDbClkOMrk() }), fMark() ) }
		OMark:oBrowse:lUseDefaultColors := .F. //tiro as cores padr๕es
		oMark:setArray(aCols)
		OMark:oBrowse:bHeaderClick := {|OMark,nCol| fOrdOMark(nCol)}  
		
		//bot๕es
		oBotAtzT := TButton():New(001,001,"&Atualiza Tela"			,oPnlInf,{|| MsgRun("Aguarde, selecionando OP's...",,{||VED331Stru(2)})}	,55,16,,,,.T.)
		oBotAtzP := TButton():New(001,058,"&Atualiza Parโmetros"	,oPnlInf,{|| MsgRun("Aguarde, selecionando OP's...",,{||VED331Stru(3)} )}	,55,16,,,,.T.)
		oBotImp   := TButton():New(001,0115,"&Imprimir OP"			,oPnlInf,{|| VD331Imp(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06)},55,16,,,,.T.)
		//oBotIncOp   := TButton():New(001,0172,"&Ordens de Produ็ใo"			,oPnlInf,{|| fbtnOrdPro()},55,16,,,,.T.)
		oBotIncOp   := TButton():New(001,0172,"&Incluir OP"			,oPnlInf,{|| fbtnIncOp()},55,16,,,,.T.)
		oBotEdtOp   := TButton():New(001,0229,"&Alterar OP"			,oPnlInf,{|| fbtnEdtOp()},55,16,,,,.T.)
		oBotExcOp   := TButton():New(001,0286,"&Excluir OP"			,oPnlInf,{|| fbtnExcOp()},55,16,,,,.T.)
		oBotAgOp   := TButton():New(001,0514,"&Agendar Prog."		,oPnlInf,{|| fOnClkAgOp()},55,16,,,,.T.)
		oBotImpAge   := TButton():New(001,571,"&Imprimir Prog."		,oPnlInf,{|| fbtnImpAge()},55,16,,,,.T.)
		oBotZerImp   := TButton():New(001,628,"&Zerar Imp. Op"		,oPnlInf,{|| fbtnZrIpOp()},55,16,,,,.T.)
			
		oPnlRLeft := TPanel():New(360,360,,oPnlBot,,.T.,.F.,,,360,360,,)
		oPnlRLeft:Align := CONTROL_ALIGN_LEFT
		
		oPnlRod := TPanel():New(nil,nil,,oPnlBot,,.T.,.F.,,,1,1,,)
		oPnlRod:Align := CONTROL_ALIGN_ALLCLIENT
		
		//Cria็ใo da grade inferior esquerda
		aHeader := fHeader(1)
		aCols   := {}
			
		//OP, QTD_OP ,QTD_PRODUZIDA, G1_COMP, TIPO_PI, SALDO_PI, SALDO_EMPENHO, AS SALDO_ATUAL  
		aadd(aCols   ,{"","","",0,0,0,"",.F.})
		
		oRec := MsNewGetDados():New(1, 1, 1, 1,,,,,Nil,,,,,,oPnlRLeft,aHeader,aCols)
		oRec:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oRec:oBrowse:lUseDefaultColors := .F.
		oRec:oBrowse:blDblClick := {|| If(oRec:oBrowse:nColPos <>0,MsgRun("Aguarde, listando etapas...",,{||fListEtapa(2)} ),) }
		//fMrcOpoMrk()//Seleciona as op's referente ao recurso e data

		//Cria็ใo da grade inferior direita
		aHeader := fHeader(2)
		aCols   := {}

		//C2_NUM, OP , C2_PRODUTO, B1_TIPO, G2_OPERAC, C2_QUANT,  QTD_FIRME, RECURSO_PADRAO,  RECURSO_APT,SALDO,EMPENHO, ENTRADA_PREVISTA,SALDO_DISPONIVEL, QTD_PRODUZIDA,  DT_ULT_APONT, STATUS_OP
		aadd(aCols,{"","","","","",0,0,"","",0,0,0,0,0,ctod(""),"",.f.})

		oEtapa := MsNewGetDados():New(1, 1, 1, 1,/*GD_UPDATE*/,,,,/*aCpo*/,,,,,,oPnlRod,aHeader,aCols)
		oEtapa:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oEtapa:oBrowse:lUseDefaultColors := .F.
		
		Activate msDialog oDlg Centered On Init fRefresh()

	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  08/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente oMark บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdOMark(nCol)

	aArray:=aSort( oMark:aCols,,,{|x,y| x[nCol] < y[nCol]})
	nColMrkOrd:=nCol
 	oMark:setArray(aArray)
 	oMark:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  05/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotZerImp บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnZrIpOp()

	Local aOpMark:={}

	If(fValGdPrin())
		
		If(Aviso("Zerar Impressใo OP","Deseja zerar as impress๕es das OP's selecionadas?",{"Sim","Nao"})=1)
			aOpMark:=fOmrkOpOk()
			fZeraImpOp(aOpMark)
			VED331Stru(2)
		EndIf

	Else
		Aviso("Zerar Impressใo OP","Por favor, marque pelo menos um item.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  05/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por zerar a impressใo das OP's 		  บฑฑ
ฑฑบDesc.     ณ selecionadas										 		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fZeraImpOp(aOp)
	Local i:=1
	
	DbSelectArea("SC2")
	
	while(i<=len(aOp))
			
		DbSetOrder(1) //C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD

		If DbSeek(xFilial("SC2")+aOp[i])
		
			Reclock("SC2", .F.)

				SC2->C2_IMPRESS:=0

			SC2->(MSUnlock())
	
		EndIf

		i+=1
	
	EndDo
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  29/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotConPrg บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnConPrg()

	Local cCodRec:=""

	cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	fAgProg(cCodRec,.F.)
	VED331Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  27/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por reemprimir os dados da Z14010		  บฑฑ
ฑฑบDesc.     ณ por recurso e data.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnImpAge()

	Local cOpInicial:=mv_par01
	Local cOpFinal:=mv_par02

	Private UsaPerg:=.T.
	
	U_VED332()

	mv_par01:=cOpInicial
	mv_par02:=cOpFinal
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por marcar as OP's no componente grade  บฑฑ
ฑฑบDesc.     ณ oMark referente ao recurso e data selecionado.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fMrcOpoMrk()

	Local nPosFLAG:=gdFieldPos("OK" ,oMark:aHeader)
	Local nPosOp:=gdFieldPos("OP" ,oMark:aHeader)
	Local aOp:={}
	Local i:=1
	Local j:=1
	Local lAchou:=.F.

	cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	dDt:=Dtos(oIptDt:cText)

	aOp:=fConsZ14(dDt,cCodRec)
	
	While(j<=len(aOp))
		While (i<=Len(oMark:aCols) .OR. !lAchou)
		
			If (oMark:aCols[i][nPosOp]==aOp[j])
				oMark:aCols[i][nPosFLAG]:="LBOK"
				lAchou:=.T.
			EndIf
			i+=1
		EndDo
		i:=1
		j+=1
	EndDo

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar na Z14010 por data e	  บฑฑ
ฑฑบDesc.     ณ recurso e retornar as OP's em um array.					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fConsZ14 (cData,cRecurso)

	Local cQryZ14:=""
	Local aRetorno:={}
	
	cQryZ14+=" SELECT "
	cQryZ14+=" 	Z14_OP "
	cQryZ14+=" FROM "
	cQryZ14+=" 	"+RetSqlName("Z14")+ " "
	cQryZ14+=" WHERE "
	cQryZ14+=" 	Z14_DATA='"+cData+"' "
	cQryZ14+=" 	AND "
	cQryZ14+=" 	Z14_RECURS='"+cRecurso+"' "
	cQryZ14+=" 	AND "
	cQryZ14+=" 	D_E_L_E_T_<>'*' "
	cQryZ14+=" ORDER BY "
	cQryZ14+=" 	Z14_SEQUEN "

	If Select("QRYZ14") <> 0
		QRYZ14->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQryZ14),"QRYZ14",.T.,.F.)

	While QRYZ14->(!Eof())

		AAdd(aRetorno,QRYZ14->Z14_OP)
			
		QRYZ14->(Dbskip())
		
	End

Return aRetorno*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo OnClick no botใo oBotAgOp	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOnClkAgOp()

	Local cCodRec:=""
	Local aValZ14:={}
		
	//Local cDataAtual:=SubStr(DTOS(date()),7,2)+"/"+SubStr(DTOS(date()),5,2)+"/"+SubStr(DTOS(date()),1,4)
	
	//Verifico se o combobox do recurso esta com um item selecionado
	If (oComboRec:nAt>0) .and. ((SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1))<>"")

		cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
		
		//Verifico se a data nใo ้ vazia
		/*If(!EMPTY(cIptTDt) .AND. !EMPTY(cIptTDtF))
			
			//Verifico se a data selecionada ้ maior ou igual a data atual.
			If(cIptTDt>=Date() .AND. cIptTDtF>=Date())
			
				If(cIptTDt<= cIptTDtF)*/

					// verifico se tem pelo menos uma linha selecionada na grade principal.
					If (fValGdPrin()) 
						
						//Verifico se ja existe alguma das OP's selecionadas na tabela Z14, para o recurso e data ja selecionados.
						aValZ14:=fValRegZ14()
						If (aValZ14[1][1])
							
							Alert("Uma ou vแrias OP's selecionadas jแ estใo no agendamento do recurso "+cCodRec+". As Op's sใo: "+aValZ14[1][2])

						Else

							fAgProg(cCodRec,.T.)
						
						EndIf

					Else

						Alert("Por favor, selecione pelo menos uma ordem de produ็ใo para poder criar um agendamento.")
					EndIf
				/*Else
					Alert("Por favor, verifique as datas, a data inicial nใo pode ser maior que a data final.")
				EndIf
			Else
				Alert("Por favor, selecione datas maiores ou igual a data de hoje("+cDataAtual+") para poder criar um agendamento.")
			EndIf

		Else

			Alert("Por favor, preencha os campos data para poder criar um agendamento.")
		
		EndIf*/
	
	ElseIf (oComboRec:nAt<1) .or.((SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1))="")
	
		Alert("Por favor, selecione um recurso para poder criar um agendamento.")
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar se as Op's selecionadas 	  บฑฑ
ฑฑบDesc.     ณ no componente grade oMark existem na tabela Z14 para a	  บฑฑ
ฑฑบDesc.     ณ data selecionada e recurso selecionado.			 		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValRegZ14()

	Local cCodRec:=""
	//Local dDt:=""
	Local aOp:={}
	Local i:=1
	Local j:=1
	Local aRetorno:={}
	Local lRetorno:=.F.
	Local cOpsZ14:=""
	Local cQryZ14:=""

	Local nPosFLAG:=gdFieldPos("OK" ,oMark:aHeader)
	Local nPosOp:=gdFieldPos("OP" ,oMark:aHeader)
	Local nPosOper:=gdFieldPos("G2_OPERAC" ,oMark:aHeader)

	cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	//dDt:=oIptDt:cText
	
	While (i<=Len(oMark:aCols))
	
		If (oMark:aCols[i][nPosFLAG]=="LBOK")
			AAdd(aOp,{oMark:aCols[i][nPosOp],oMark:aCols[i][nPosOper]})
		EndIf
		i:=i+1
	EndDo

	DBSelectArea("Z14")
	DBSetOrder(1) //Z14_FILIAL+Z14_DATA+Z14_OP+Z14_OPERAC                                                                                                                           
	while(j<=len(aOp))

		cQryZ14+=" SELECT "
		cQryZ14+=" 	Z14_OP "
		cQryZ14+=" FROM "
		cQryZ14+=" 	"+RetSqlName("Z14")+ " "
		cQryZ14+=" WHERE "
		/*cQryZ14+=" 	Z14_DATA='"+cData+"' "
		cQryZ14+=" 	AND "*/
		cQryZ14+=" 	Z14_RECURS='"+cCodRec+"' "
		cQryZ14+=" 	AND "
		cQryZ14+=" 	Z14_OP ='"+aOp[j][1]+"' "
		cQryZ14+=" 	AND "
		cQryZ14+=" 	D_E_L_E_T_<>'*' "
		cQryZ14+=" 	AND "
		cQryZ14+=" 	Z14_FILIAL = '"+xFilial("Z14")+"' "
		
		If Select("QRYZ14") <> 0
			QRYZ14->(dbCloseArea())
		End

		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQryZ14),"QRYZ14",.T.,.F.)

		If(QRYZ14->(!Eof()))
			
			lRetorno:=.T.
			cOpsZ14+=aOp[j][1]+","

		EndIf
		j+=1
		cQryZ14:=""
	EndDo
	
	cOpsZ14:=SubStr(cOpsZ14,1,Len(cOpsZ14)-1)
	
	If (lRetorno)
		AAdd(aRetorno,{.T.,cOpsZ14})
	Else
		AAdd(aRetorno,{.F.,""})
	End
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se a grade principal 	  บฑฑ
ฑฑบDesc.     ณ oMark tem algum registro marcado na tela no check box 	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGdPrin()

	Local nPosFLAG:=gdFieldPos("OK" ,oMark:aHeader)
	Local i:=1
	Local lRetorno:=.F.

	While ((i<=Len(oMark:aCols)).and.(lRetorno=.F.))
	
		If (oMark:aCols[i][nPosFLAG]=="LBOK")
			lRetorno:=.T.	
		EndIf
		i:=i+1
	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter todas as OP's marcadas na 	  บฑฑ
ฑฑบDesc.     ณ grade do componente oMark. 								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOmrkOpOk()

	Local nPosFLAG:=gdFieldPos("OK" ,oMark:aHeader)
	Local nPosOp:=gdFieldPos("OP" ,oMark:aHeader)
	Local i:=1
	Local aRetorno:={}

	While (i<=Len(oMark:aCols))
	
		If (oMark:aCols[i][nPosFLAG]=="LBOK")
			AAdd(aRetorno,oMark:aCols[i][nPosOp])
		EndIf
		i:=i+1
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de agendamento da 	  บฑฑ
ฑฑบDesc.     ณ programacao do recurso.									  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAgProg(cRecurso,lInserir)

	Local aHeader   	:= {}
	Local aCols 		:= {}

	Private oDlgAgProg
	Private lConfirma:=.F.

	oDlgAgProg := MsDialog():New(1,1,800,1400,OemToAnsi("Agendamento da programa็ใo do recurso: "+cRecurso),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAgProg:lMaximized := .F.
	oDlgAgProg:lEscClose  := .F.

	oPnlAgProg := TPanel():New(nil,nil,,oDlgAgProg,,.T.,.F.,,,1,1,,)
	oPnlAgProg:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlAgPRod := TPanel():New(nil,nil,,oDlgAgProg,,.T.,.F.,,,50,18,,)
	oPnlAgPRod:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrAgProg()
	aCols:= fStrAgProg(lInserir)

	oMarkAgProg :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{/*"OK",*/"SEQUENCIA"},,,,,,oPnlAgProg,aHeader,aCols,/*{||U_VD334ALT()}*/)
	oMarkAgProg:oBrowse:blDblClick := {|| If(oMarkAgProg:oBrowse:nColPos <>4,fMrkAgProg(),oMarkAgProg:EditCell(4)) }
	
	oMarkAgProg:oBrowse:bHeaderClick := {|oMarkAgProg,nCol| fOrdoMrkAg(nCol)}  	

	//oBotLeg:= TButton():New(001,474,"Legenda"	,oPnlAgPRod,{|| U_LAGPROG()}	,55,16,,,,.T.)
	oBotLeg:= TButton():New(001,531,"Ord. Grade"	,oPnlAgPRod,{|| fOrdGrade()}	,55,16,,,,.T.)
	oBotExc:= TButton():New(001,588,"&Excluir OP Prog."	,oPnlAgPRod,{|| fbtnExProg()},55,16,,,,.T.)
	oBotInsert:= TButton():New(001,645,"&Gravar Prog."	,oPnlAgPRod,{|| MsgRun("Aguarde, gravando registros na base..",,{||fbtnGvProg()} )}	,55,16,,,,.T.)
	
	oMarkAgProg:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMarkAgProg:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

	ACTIVATE DIALOG oDlgAgProg CENTER
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  26/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oMarkAgProg.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdoMrkAg(nCol)

	nPosOk:=gdFieldPos("OK" ,oMarkAgProg:aHeader)
	nPosStatus:=gdFieldPos("STATUS" ,oMarkAgProg:aHeader)
	nPosStatu2:=gdFieldPos("STATUS2" ,oMarkAgProg:aHeader)
	nPosSeq:=gdFieldPos("SEQUENCIA" ,oMarkAgProg:aHeader)
	nPosOp:=gdFieldPos("OP" ,oMarkAgProg:aHeader)
	nPosOperac:=gdFieldPos("G2_OPERAC" ,oMarkAgProg:aHeader)
	nPosProd:=gdFieldPos("C2_PRODUTO" ,oMarkAgProg:aHeader)
	nPosQuant:=gdFieldPos("C2_QUANT" ,oMarkAgProg:aHeader)
	nPosSldDis:=gdFieldPos("SALDO_DISP" ,oMarkAgProg:aHeader)
	nPosSld30:=gdFieldPos("SALDO_30_DIAS" ,oMarkAgProg:aHeader)
	nPosCodCar:=gdFieldPos("B1_CODCART" ,oMarkAgProg:aHeader)
	nPosDesCar:=gdFieldPos("DESC_CART" ,oMarkAgProg:aHeader)
	nPosTmpPro:=gdFieldPos("TP_PROD_T" ,oMarkAgProg:aHeader)
	nPosDtPro:=gdFieldPos("C2_DTPRO" ,oMarkAgProg:aHeader)
	nPosNomCli:=gdFieldPos("C2_NOMCLI" ,oMarkAgProg:aHeader)
		
 	If(nCol=nPosOk).or.(nCol=nPosStatus).or.(nCol=nPosStatu2)
		Alert("Nใo ้ possivel ordenar por esta coluna.")
	ElseIf(nCol=nPosSeq).or.(nCol=nPosOp) /*.or. (nCol=nPosQuant) .or.(nCol=nPosSldDis).or.(nCol=nPosSld30)*/ 
		aArray:=aSort( oMarkAgProg:aCols,,,{|x,y| val(StrTran(StrTran(cvaltochar(x[nCol]),".",""),",",".")) < val(StrTran(StrTran(cvaltochar(y[nCol]),".",""),",","."))})
		oMarkAgProg:setArray(aArray)
 		oMarkAgProg:oBrowse:Refresh()
	Else
		aArray:=aSort( oMarkAgProg:aCols,,,{|x,y| x[nCol] < y[nCol]})
		oMarkAgProg:setArray(aArray)
 		oMarkAgProg:oBrowse:Refresh()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/07/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por recalculara sequencia da grade 	  บฑฑ
ฑฑบDesc.     ณ oMarkAgProg.										  		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdGrade()

	Local nPosSeq:=gdFieldPos("SEQUENCIA" ,oMarkAgProg:aHeader)
	Local aArray:={}
	//Local i:=1
	
	aArray:= oMarkAgProg:aCols

	/*While (i<=Len(oMarkAgProg:aCols))
	
		oMarkAgProg:aCols[i][nPosSeq]:= cValToChar(i)+" "
			
		i+=1

	EndDo*/

	aArray:=ASort(aArray,/*nInicio*/,/*nCont*/,{ | x,y | VAL(x[nPosSeq]) < VAL(y[nPosSeq]) })

	oMarkAgProg:SetArray(aArray)

	oMarkAgProg:oBrowse:Refresh()
	oDlgAgProg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  05/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se a grade oMarkAgProg	  บฑฑ
ฑฑบDesc.     ณ tem algum registro marcado na tela no check box 	  		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVlGdAgPrg()

	Local nPosFLAG:=gdFieldPos("OK" ,oMarkAgProg:aHeader)
	Local i:=1
	Local lRetorno:=.F.

	While ((i<=Len(oMarkAgProg:aCols)).and.(lRetorno=.F.))
	
		If (oMarkAgProg:aCols[i][nPosFLAG]=="LBOK")
			lRetorno:=.T.	
		EndIf
		i:=i+1
	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  05/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter todas as OP's marcadas na 	  บฑฑ
ฑฑบDesc.     ณ grade do componente oMarkAgProg							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fOpOkAgPrg()

	Local nPosFLAG:=gdFieldPos("OK" ,oMarkAgProg:aHeader)
	Local nPosOp:=gdFieldPos("OP" ,oMarkAgProg:aHeader)
	Local i:=1
	Local aRetorno:={}

	While (i<=Len(oMarkAgProg:aCols))
	
		If (oMarkAgProg:aCols[i][nPosFLAG]=="LBOK")
	
			AAdd(aRetorno,oMarkAgProg:aCols[i][nPosOp])
	
		EndIf
	
		i:=i+1
	
	EndDo
	
Return aRetorno*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  05/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento de marca็ใo da grade da 	  บฑฑ
ฑฑบDesc.     ณ tela fAgProg												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkAgProg()
***********************
	
	//Local nPosFLAG:= aScan(oMarkAgProg:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosSts:= aScan(oMarkAgProg:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	Local nPosSts2:= aScan(oMarkAgProg:aHeader,{|x| AllTrim(x[2]) == "STATUS2"})
		
	If oMarkAgProg:oBrowse:nColPos == nPosSts
		U_LAGPROG()
	ElseIf oMarkAgProg:oBrowse:nColPos == nPosSts2
		U_LAGPROG2()
	Else
		fMrkItem()
	EndIf

	/*If oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG] == "LBNO"
		oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG]:= "LBNO"			// DESMARCADO
	EndIf	*/
	
	oMarkAgProg:oBrowse:Refresh()
	oDlgAgProg:Refresh()
		
Return .T.

Static Function fMrkItem()
	
	Local nPosFLAG:= aScan(oMarkAgProg:aHeader,{|x| AllTrim(x[2]) == "OK"})
	
	//Sำ DEIXO MARCAR SE O ITEM NรO TIVER SIDO EXCLUIDO
	If(oMarkAgProg:aCols[oMarkAgProg:Nat][16]=.F.)
	
		If oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG] == "LBNO"
			oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG]:= "LBOK"           // MARCADO
		Else
			oMarkAgProg:aCols[oMarkAgProg:nAt][nPosFLAG]:= "LBNO"			// DESMARCADO
		EndIf	
	EndIf	
		
	oMarkAgProg:oBrowse:Refresh()
	oDlgAgProg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  28/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotExc.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnExProg()

	Local nPosFLAG:=gdFieldPos("OK" ,oMarkAgProg:aHeader)
	Local nPosStatus:=gdFieldPos("STATUS" ,oMarkAgProg:aHeader)
	Local nPosSeq:=gdFieldPos("SEQUENCIA" ,oMarkAgProg:aHeader)
	Local nPosOP:=gdFieldPos("OP" ,oMarkAgProg:aHeader)
	/*Local nPosDtI:=gdFieldPos("Z14_PDTINI" ,oMarkAgProg:aHeader)
	Local nPosDtF:=gdFieldPos("Z14_PDTFIM" ,oMarkAgProg:aHeader)*/

	Local cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)

	Local i:=1
	Local lSair:=.F.
	Local j:=1
	//Local aExcImpOp:={}

	If(fVlGdAgPrg())
		
		If(Aviso("Exclusใo","Deseja excluir as OP's selecionadas da programa็ใo do recurso "+cCodRec+"?",{"Sim","Nao"})=1)

				While(j<=Len(oMarkAgProg:aCols))
					If (oMarkAgProg:aCols[j][nPosFLAG])=="LBOK"
						If (oMarkAgProg:aCols[j][nPosStatus])=='BR_VERDE'
						
							fExcOpZ14(oMarkAgProg:aCols[j][nPosOP],/*DTOS(oMarkAgProg:aCols[j][nPosDtI]),DTOS(oMarkAgProg:aCols[j][nPosDtF]),*/cCodRec) //Exclusใo na base
							oMarkAgProg:aCols[j][16]:=.T.
							//AAdd(aExcImpOp,oMarkAgProg:aCols[j][nPosOP])
														
						ElseIf (oMarkAgProg:aCols[j][nPosStatus])=='BR_VERMELHO'
							
							oMarkAgProg:aCols[j][16]:=.T.
							
						EndIf
						i:=j+1
						while ((i<=len(oMarkAgProg:aCols))/*.AND.(!lSair)*/)
				
							//If((oMarkAgProg:aCols[i][4]=oMarkAgProg:aCols[j][4]).and.(oMarkAgProg:aCols[i][5]=oMarkAgProg:aCols[j][5]))
								oMarkAgProg:aCols[i][nPosSeq]:=CVALTOCHAR(VAL(oMarkAgProg:aCols[i][nPosSeq])-1)+" "
							//Else
								//lSair:=.T.
							//EndIf
						
							i+=1
						EndDo
						lSair:=.F.
					EndIf
					oMarkAgProg:aCols[j][nPosFLAG]:="LBNO"
					j+=1

				EndDo
				
				//fZeraImpOp(aExcImpOp) //zerar impressใo das OP's excluidas da programa็ใo
				fGvProgZ14(.F.,.T.) //Insere=F, Altera=T
				oMarkAgProg:Refresh()
		
		EndIf
	Else
		Aviso("Exclusใo","Por favor, marque pelo menos um item para poder excluir.",{"Ok"})
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  28/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir os registros da Z14 ou da	  บฑฑ
ฑฑบDesc.     ณ grade do componente oMarkAgProg							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcOpZ14(cOp,/*cPDtIni,cPDtFim,*/cCodRec)
	
	Local cqueryDel:=""
	Local nStatusDel:=0

	cqueryDel+=" UPDATE "
	cqueryDel+=" 	"+RetSqlName("Z14")+" "
	cqueryDel+=" SET "
	cqueryDel+=" 	D_E_L_E_T_='*', "
	cqueryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_, "
	cqueryDel+="	Z14_DTALTE='"+DTOS(Date())+"', "
	cqueryDel+=" 	Z14_HRALTE='"+TIME()+"', "
	cqueryDel+=" 	Z14_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cqueryDel+=" WHERE "
	cqueryDel+=" 	Z14_OP='"+cOp+"' "
	/*cqueryDel+=" 	AND "
	cqueryDel+=" 	Z14_PDTINI BETWEEN '"+cPDtIni+"' AND '"+cPDtFim+"' "
	cqueryDel+=" 	AND "
	cqueryDel+=" 	Z14_PDTFIM BETWEEN '"+cPDtIni+"' AND '"+cPDtFim+"' "*/
	cqueryDel+=" 	AND "
	cqueryDel+=" 	Z14_RECURS='"+cCodRec+"' "
	cqueryDel+=" 	and "
	cqueryDel+=" 	Z14_FILIAL='"+xFilial("Z14")+"' "

	nStatusDel := TCSqlExec(cqueryDel)

	if (nStatusDel < 0)
		conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a a Header para a fun็ใo 	  บฑฑ
ฑฑบDesc.     ณ fAgProg													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHdrAgProg()
*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))
		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {"Leg. Reg.","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		Aadd(aHdr, {"Leg. OP ","STATUS2","@BMP",2,0,".F.","","C","","","","","",""})
		
		Aadd(aHdr,{"Sequ๊ncia","SEQUENCIA", "" , 10 , 0,""/*"U_VD334ALT()"*/,.F.,"","","","" ,"","","",""})

		/*
		SX3->(dbSeek("Z14_PDTINI"))
		Aadd(aHdr,{"P. Dt. Inicial" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("Z14_PDTFIM"))
		Aadd(aHdr,{"P. Dt. Final" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		
		Aadd(aHdr,{"OP","OP", "" , 11 , 0,"",.F.,"","","","" ,"","","",""})

		SX3->(dbSeek("G2_OPERAC"))
		Aadd(aHdr,{"Oper." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_PRODUTO"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("C2_QUANT"))
		Aadd(aHdr,{"Qtd." , SX3->X3_CAMPO ,"@E 9,999,999.99" ,10  , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Sld. Disp.","SALDO_DISP", "@E 9,999,999.99" , 10 , 2,"",.F.,"","","","" ,"","","","V"})

		Aadd(aHdr,{"Sld. 30 Dias","SALDO_30_DIAS", "@E 9,999,999.99" , 10 , 2,"",.F.,"","","","" ,"","","","V"})
	
		SX3->(dbSeek("B1_CODCART"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Desc. Cartela","DESC_CART", "" , 10 , 2,"",.F.,"","","","" ,"","","","V"})

		Aadd(aHdr,{"Setup + Prod.","TP_PROD_T", "" , 8 , 0,"",.F.,"","","","" ,"","","","V"})
		
		SX3->(dbSeek("C2_DTPRO"))
		Aadd(aHdr,{"Dt. Prod." , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_NOMCLI"))
		Aadd(aHdr,{"Nome Cliente" , SX3->X3_CAMPO , SX3->X3_PICTURE , 25 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED330     บAutor  ณWillian Wamser    บ Data ณ  18/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para trocar de valores dos registros na sequencia	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*User Function VD334ALT()

	Local i:=1
	Local cValor:=oMarkAgProg:aCols[oMarkAgProg:nAt][3]
	Local lSair:=.F.

	While ((i<=len(oMarkAgProg:aCols)).and.(lSair=.F.))

		if ((ALLTRIM(oMarkAgProg:aCols[i][3])=CVALTOCHAR(VAL(cValor)+1)) .and. (i<>oMarkAgProg:nAt))
			
			oMarkAgProg:aCols[i][3]:=cValor
			lSair:=.T.
			
		EndIf
		i+=1
	EndDo

Return .T.*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados para a aCols da 	  บฑฑ
ฑฑบDesc.     ณ  fun็ใo fAgProg											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fStrAgProg(lInserir)
*********************************
	
	Local cQry:=""
	Local cQuery:=""
	Local aItens:={}
	Local cCodRec:=""
	Local cOps:=""
	Local aOp:={}
	Local i:=1
	Local nSeq:=1
	/*Local cData:=""
	Local cDataF:=""*/
	Local nSeqAtual:=0
	Local cLegenda:=""
	Local cLegenda2:=""

	aOp:=fOmrkOpOk() //Obtenho as OP's marcadas na grade principal

	//Crio uma string com todas as OP's do array para usar no IN da consulta
	while i<=len(aOp)
		cOps+="'"+aOP[i]+"'"+","
		i+=1
	EndDo

	cOps:= SubStr(cOps,1,len(cOps)-1)

	cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	/*cData:=cIptTDt
	cDataF:=cIptTDtF*/


	nSeqAtual:=fRetSeqZ14(cCodRec/*,DtoS(cData),DtoS(cDataF)*/)

	//Adiciona registros do banco no array
	//------------------------------------------------------------------------------------------------------------------------
	cQuery+= " SELECT "
    cQuery+= "  Z14_SEQUEN, "
	//cQuery+= "  Z14_PDTINI, "
	//cQuery+= "  Z14_PDTFIM, "
    cQuery+= "  Z14_DATA, "
    cQuery+= "  OP, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  G2_OPERAC, "
    cQuery+= "  C2_QUANT, "
	//cQuery += "   (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '01') QTD_PROD, "
	
	cQuery += " 		CASE "
	cQuery += "				WHEN C2_DATRF = ' ' AND (C2_QUJE > 0 OR  (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '"+xFilial("SH6")+"') > 0) THEN 1 "
	cQuery += " 			WHEN C2_DATRF = ' ' AND C2_QUJE = 0 THEN 2 "
	cQuery += " 			WHEN C2_DATRF <> ' ' THEN 3 "
	cQuery += " 		END AS STATUS_OP, "

	cQuery += "   (((B2_QATU-B2_QEMP)-B2_RESERVA)-B2_QPEDVEN) SALDO_DISP, "
	
	cQuery+= " 	CASE "
	cQuery+= " 		WHEN (B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) = 0 THEN "
	cQuery+= " 			0 "
	cQuery+= " 		WHEN B3_MEDIA = 0 THEN "
	cQuery+= " 			0 "
	cQuery+= " 		ELSE "
	cQuery+= " 			COALESCE(ROUND((((B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) / B3_MEDIA) * 30), 0), 0) "
	cQuery+= " END SALDO_30_DIAS, "
	
	cQuery+= "  CASE WHEN  B1_CODCART <> ' 'THEN (SELECT "
	cQuery+= " 	                                    B1_DESC "
	cQuery+= "                                    FROM "
	cQuery+= " 	                                    "+RetSqlName("SB1")+" "
	cQuery+= "                                    WHERE "
	cQuery+= " 	                                    B1_COD=TAB.B1_CODCART "
	cQuery+= " 	                                    AND "
	cQuery+= " 	                                  D_E_L_E_T_<>'*') "
	cQuery+= " 	                            ELSE "
	cQuery+= " 	                                  (SELECT "
	cQuery+= " 	                                    B1_DESC "
	cQuery+= "                                    FROM "
	cQuery+= " 	                                    "+RetSqlName("SB1")+" "
	cQuery+= "                                    WHERE "
	cQuery+= " 	                                    B1_COD=TAB.G2_MAT01 "
	cQuery+= " 	                                    AND "
	cQuery+= " 	                                  D_E_L_E_T_<>'*') "
	cQuery+= " 	                            END "
	cQuery+= " 	                                  DESC_CART, "
	cQuery+= "  CASE WHEN  B1_CODCART <> ' ' THEN B1_CODCART ELSE G2_MAT01 END AS B1_CODCART , "
	cQuery+= "  C2_DTPRO, "
	cQuery+= "  	C2_NOMCLI, "
	//cQuery += "   CONVERT(NVARCHAR,CONVERT(DATETIME,ROUND((((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD)))+G2_SETUP), 4) / 24),108) as TP_PROD_T "
	cQuery += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(ROUND(((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD))),4) AS VARCHAR(10)),'.',',')) +"
	cQuery += "   dbo.HRDTOSEC(REPLACE(CAST(G2_SETUP AS VARCHAR(10)), '.', ','))) TP_PROD_T "
    cQuery+= "  FROM ( "
    cQuery+= "   SELECT "
    cQuery+= "      C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
    cQuery+= "      C2_PRODUTO, "
    cQuery+= "      C2_QUANT, "
    cQuery+= "      G2_OPERAC, "
	cQuery+= "     	SB2.B2_QATU, "
	cQuery+= " 		SB2.B2_QEMP, "
	cQuery+= " 		SB2.B2_RESERVA, "
	cQuery+= " 		SB2.B2_QPEDVEN, "
	cQuery+= " 		B3_MEDIA, "
    cQuery+= "      Z14.Z14_SEQUEN, "
    cQuery+= "      Z14.Z14_DATA, 
	//cQuery+= "  	Z14_PDTINI, "
	//cQuery+= "  	Z14_PDTFIM, "
	cQuery+= "  	SB1.B1_CODCART, "
	cQuery+= "  	C2_NOMCLI, "
	cQuery+= "      C2_QUJE, "
    cQuery+= "      G2_LOTEPAD, "
    cQuery+= "      G2_TEMPAD, "
    cQuery+= "      G2_SETUP, "
	cQuery+= "      G2_MAT01, "
	cQuery+= "      C2_DTPRO, "
	cQuery+= "      C2_DATRF "
    cQuery+= "   FROM "+RetSqlName("SC2")+ " SC2 "
    cQuery+= "      INNER JOIN "+RetSqlName("SG2")+ " SG2 ON G2_FILIAL = '"+xFilial("SG2")+"' "
    cQuery+= "          AND G2_PRODUTO = C2_PRODUTO "
    cQuery+= "          AND G2_CODIGO =( "
    cQuery+= "          CASE "
    cQuery+= "              WHEN C2_ROTEIRO = ' ' THEN '01' "
    cQuery+= "              ELSE C2_ROTEIRO "
    cQuery+= "          END) "
    cQuery+= "          AND SG2.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SB1")+ " SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+= "          AND B1_COD = C2_PRODUTO "
    cQuery+= "          AND C2_LOCAL = B1_LOCPAD "
    cQuery+= "          AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SB2")+ " SB2 ON B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "          AND B2_COD = C2_PRODUTO "
    cQuery+= "          AND B2_LOCAL = B1_LOCPAD "
    cQuery+= "          AND SB2.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SH1")+ " SH1 ON H1_FILIAL = '"+xFilial("SH1")+"' "
    cQuery+= "          AND H1_CODIGO = G2_RECURSO "
    cQuery+= "          AND SH1.D_E_L_E_T_ <> '*' "
    cQuery+= "      INNER JOIN "+RetSqlName("SG1")+ " G1 ON G1_COD = C2_PRODUTO "
    cQuery+= "          AND C2_REVISAO BETWEEN G1_REVINI "
    cQuery+= "          AND G1_REVFIM "
    cQuery+= "          AND G1_FILIAL = '"+xFilial("SG1")+"' "
    cQuery+= "          AND G1.D_E_L_E_T_ = ' ' "
    cQuery+= "      INNER JOIN "+RetSqlName("Z14")+ " Z14 ON "
    cQuery+= "          Z14.Z14_OP = SC2.C2_NUM+C2_ITEM+C2_SEQUEN "
    cQuery+= "          AND Z14.D_E_L_E_T_<>'*' "
    cQuery+= "          AND Z14.Z14_FILIAL = '"+xFilial("Z14")+"' "
    cQuery+= "          AND Z14.Z14_OPERAC = SG2.G2_OPERAC "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SD4")+ " D4PI ON D4_COD = G1_COMP "
    cQuery+= "          AND D4PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND D4PI.D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery+= "          AND D4_QUANT <> 0 "
    cQuery+= "          AND C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB1")+ " B1PI ON B1PI.B1_COD = G1_COMP "
    cQuery+= "          AND B1PI.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+= "          AND B1PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB2")+ " B2PI ON B2PI.B2_COD = B1PI.B1_COD "
    cQuery+= "          AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
    cQuery+= "          AND B2PI.D_E_L_E_T_ = ' ' "
    cQuery+= "          AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+= "      LEFT OUTER JOIN "+RetSqlName("SB3")+ " SB3 ON B3_COD = C2_PRODUTO "
    cQuery+= "          AND B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+= "          AND SB3.D_E_L_E_T_ = ' ' "
    cQuery+= "   WHERE "
    cQuery+= "      C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+= "      AND C2_DATRF = ' ' "
    //cQuery+= "      AND D4PI.D4_COD IS NOT NULL "
    cQuery+= "      AND SC2.D_E_L_E_T_ <> '*' "
    cQuery+= "      AND Z14_RECURS = '"+cCodRec+"' "
    //cQuery+= "      AND Z14_DATA = '"+DtoS(cData)+"' "
	/*cQuery+= "      AND Z14_PDTINI BETWEEN '"+DtoS(cData)+"' AND '"+DtoS(cDataF)+"' "
	cQuery+= "      AND Z14_PDTFIM BETWEEN '"+DtoS(cData)+"' AND '"+DtoS(cDataF)+"' "*/
    cQuery+= "      AND B1PI.B1_TIPO NOT IN('MO', 'II') "
    cQuery+= " GROUP BY "
    cQuery+= "  C2_NUM, "
    cQuery+= "  C2_ITEM, "
    cQuery+= "  C2_SEQUEN, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  C2_QUANT, "
    cQuery+= "  C2_UM, "
    cQuery+= "  C2_EMISSAO, "
    cQuery+= "  C2_DATRF, "
    cQuery+= "  C2_QUJE, "
    cQuery+= "  C2_DTPRO, "
    cQuery+= "  C2_NOMCLI, "
    cQuery+= "  C2_PEDV2, "
    cQuery+= "  C2_SIT, "
    cQuery+= "  G2_RECURSO, "
    cQuery+= "  SB1.B1_EMIN, "
    cQuery+= "  SB1.B1_CODCART, "
    cQuery+= "  H1_DESCRI, "
    cQuery+= "  G2_OPERAC, "
    /*cQuery+= "  G1_COMP, "
    cQuery+= "  G1_QUANT, "
    cQuery+= "  B2PI.B2_QATU, "*/
    cQuery+= "  B3_MEDIA, "
    cQuery+= "  C2_IMPRESS, "
    cQuery+= "  G2_SETUP, "
    cQuery+= "  G2_LOTEPAD, "
    cQuery+= "  G2_TEMPAD, "
    cQuery+= "  Z14.Z14_SEQUEN, "
    cQuery+= "  Z14.Z14_DATA, "
	//cQuery+= "  Z14_PDTINI, "
	//cQuery+= "  Z14_PDTFIM, "
	cQuery+= "  G2_MAT01, "
	cQuery+= "  C2_DTPRO, "
	cQuery+= "     	SB2.B2_QATU, "
	cQuery+= " 		SB2.B2_QEMP, "
	cQuery+= " 		SB2.B2_RESERVA, "
	cQuery+= " 		SB2.B2_QPEDVEN "
	cQuery+= " ) AS TAB "
    cQuery+= " GROUP BY "
    cQuery+= "  OP, "
    cQuery+= "  C2_PRODUTO, "
    cQuery+= "  C2_QUANT, "
    cQuery+= "  G2_OPERAC, "
    cQuery+= "  Z14_SEQUEN, "
    cQuery+= "  Z14_DATA, "
	cQuery+= " 	B2_QATU, "
	cQuery+= " 	B2_QEMP, "
	cQuery+= " 	B2_RESERVA, "
	cQuery+= " 	B2_QPEDVEN, "
	cQuery+= " 	B3_MEDIA, "
	//cQuery+= "  Z14_PDTINI, "
	//cQuery+= "  Z14_PDTFIM, "
	cQuery+= "  B1_CODCART, "
	cQuery+= "  C2_NOMCLI, "
	cQuery+= "      C2_QUJE, "
    cQuery+= "      G2_LOTEPAD, "
    cQuery+= "      G2_TEMPAD, "
    cQuery+= "      G2_SETUP, "
	cQuery+= "      G2_MAT01, "
	cQuery+= "      C2_DTPRO, "
	cQuery += " 	C2_DATRF "
    cQuery+= " ORDER BY "
    /*cQuery+= "  Z14_PDTINI, "
	cQuery+= "  Z14_PDTFIM, "*/
	cQuery+= "  CAST(Z14_SEQUEN AS INT) "

	If Select("QRYBD") <> 0
		QRYBD->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYBD",.T.,.F.)

	cLegenda:="BR_VERDE"



	While QRYBD->(!Eof())

		If(QRYBD->STATUS_OP=1)
			cLegenda2:="BR_AMARELO"
		ElseIf(QRYBD->STATUS_OP=2)
			cLegenda2:="BR_VERDE"
		ElseIf(QRYBD->STATUS_OP=3)
			cLegenda2:="BR_VERMELHO"
		EndIf
		
		aadd(aItens,{"LBNO",cLegenda,cLegenda2,cValToChar(VAL(QRYBD->Z14_SEQUEN))+" ",/*STOD(QRYBD->Z14_PDTINI)*//*STOD(QRYBD->Z14_PDTFIM)*/QRYBD->OP,QRYBD->G2_OPERAC,QRYBD->C2_PRODUTO,QRYBD->C2_QUANT,QRYBD->SALDO_DISP,QRYBD->SALDO_30_DIAS,QRYBD->B1_CODCART,QRYBD->DESC_CART,QRYBD->TP_PROD_T,STOD(QRYBD->C2_DTPRO),QRYBD->C2_NOMCLI,.F.})
				
		QRYBD->(Dbskip())
		
	End
		
	If(lInserir)
		//Adiciona registros selecionados na grade principal no array
		//------------------------------------------------------------------------------------------------------------------------
		cQry += " SELECT "
		cQry += " 	OP, "
		cQry += " 	C2_PRODUTO, "
		cQry += " 	G2_OPERAC, "
		cQry += " 	C2_QUANT, "
		//cQry += "   (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '01') QTD_PROD, "

			
		cQry += " 		CASE "
		cQry += "			WHEN C2_DATRF = ' ' AND (C2_QUJE > 0 OR  (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '"+xFilial("SH6")+"') > 0) THEN 1 "
		cQry += " 			WHEN C2_DATRF = ' ' AND C2_QUJE = 0 THEN 2 "
		cQry += " 			WHEN C2_DATRF <> ' ' THEN 3 "
		cQry += " 		END AS STATUS_OP, "

		cQry += "   (((B2_QATU-B2_QEMP)-B2_RESERVA)-B2_QPEDVEN) SALDO_DISP, "

		cQry += " 	CASE "
		cQry += " 		WHEN (B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) = 0 THEN "
		cQry += " 			0 "
		cQry += " 		WHEN B3_MEDIA = 0 THEN "
		cQry += " 			0 "
		cQry += " 		ELSE "
		cQry += " 			COALESCE(ROUND((((B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) / B3_MEDIA) * 30), 0), 0) "
		cQry += " 		END SALDO_30_DIAS, "
		
		cQry+= "  C2_DTPRO, "

		cQry+= "  	C2_NOMCLI, "

		cQry+= "  CASE WHEN  B1_CODCART <> ' 'THEN (SELECT "
		cQry+= " 	                                    B1_DESC "
		cQry+= "                                    FROM "
		cQry+= " 	                                    "+RetSqlName("SB1")+" "
		cQry+= "                                    WHERE "
		cQry+= " 	                                    B1_COD=TAB.B1_CODCART "
		cQry+= " 	                                    AND "
		cQry+= " 	                                  D_E_L_E_T_<>'*') "
		cQry+= " 	                            ELSE "
		cQry+= " 	                                  (SELECT "
		cQry+= " 	                                    B1_DESC "
		cQry+= "                                    FROM "
		cQry+= " 	                                    "+RetSqlName("SB1")+" "
		cQry+= "                                    WHERE "
		cQry+= " 	                                    B1_COD=TAB.G2_MAT01 "
		cQry+= " 	                                    AND "
		cQry+= " 	                                  D_E_L_E_T_<>'*') "
		cQry+= " 	                            END "
		cQry+= " 	                                  DESC_CART, "
		
		cQry+= "  CASE WHEN  B1_CODCART <> ' ' THEN B1_CODCART ELSE G2_MAT01 END AS B1_CODCART , "
		
		//cQry += "   CONVERT(NVARCHAR,CONVERT(DATETIME,ROUND((((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD)))+G2_SETUP), 4) / 24),108) as TP_PROD_T "
		cQry += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(ROUND(((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD))),4) AS VARCHAR(10)),'.',',')) +"
		cQry += "   dbo.HRDTOSEC(REPLACE(CAST(G2_SETUP AS VARCHAR(10)), '.', ','))) TP_PROD_T "
		cQry += " FROM ( "
		cQry += " 	SELECT "
		cQry += " 		C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
		cQry += " 		C2_PRODUTO, "
		cQry += " 		C2_QUANT, "
		cQry += " 		G2_OPERAC, "
		cQry += "     	SB2.B2_QATU, "
		cQry += " 		SB2.B2_QEMP, "
		cQry += " 		SB2.B2_RESERVA, "
		cQry += " 		SB2.B2_QPEDVEN, "
		cQry += " 		B3_MEDIA, "
		cQry+= "  		SB1.B1_CODCART, "
		cQry+= "  		C2_NOMCLI, "
		cQry+= "  	    C2_QUJE, "
    	cQry+= "    	G2_LOTEPAD, "
    	cQry+= "      	G2_TEMPAD, "
		cQry+= "      	G2_MAT01, "
    	cQry+= "      	G2_SETUP, "
		cQry+= "      	C2_DTPRO, "
		cQry+= "      	C2_DATRF "
		cQry += " 	FROM "+RetSqlName("SC2")+ " SC2 "
		cQry += " 		INNER JOIN "+RetSqlName("SG2")+ " SG2 ON G2_FILIAL = '"+xFilial("SG2")+"' "
		cQry += " 			AND G2_PRODUTO = C2_PRODUTO "
		cQry += " 			AND G2_CODIGO =( "
		cQry += " 				CASE "
		cQry += " 					WHEN C2_ROTEIRO = ' ' THEN '01' "
		cQry += " 				ELSE C2_ROTEIRO "
		cQry += " 				END) "
		cQry += " 			AND SG2.D_E_L_E_T_ <> '*' "
		cQry += " 		INNER JOIN "+RetSqlName("SB1")+ " SB1 ON B1_FILIAL = '"+xFilial("SB1")+"' "
		cQry += " 			AND B1_COD = C2_PRODUTO "
		//cQry += " 			AND C2_LOCAL = B1_LOCPAD "
		cQry += " 			AND SB1.D_E_L_E_T_ <> '*' "
		cQry += " 		INNER JOIN "+RetSqlName("SB2")+ " SB2 ON B2_FILIAL = '"+xFilial("SB2")+"' "
		cQry += " 			AND B2_COD = C2_PRODUTO "
		cQry += " 			AND B2_LOCAL = B1_LOCPAD "
		cQry += " 			AND SB2.D_E_L_E_T_ <> '*' "
		cQry += " 		INNER JOIN "+RetSqlName("SH1")+ " SH1 ON H1_FILIAL = '"+xFilial("SH1")+"' "
		cQry += " 			AND H1_CODIGO = G2_RECURSO "
		cQry += " 			AND SH1.D_E_L_E_T_ <> '*' "
		cQry += " 		INNER JOIN "+RetSqlName("SG1")+ " G1 ON G1_COD = C2_PRODUTO "
		cQry += " 			AND C2_REVISAO BETWEEN G1_REVINI "
		cQry += " 			AND G1_REVFIM "
		cQry += " 			AND G1_FILIAL = '"+xFilial("SG1")+"' "
		cQry += " 			AND G1.D_E_L_E_T_ = ' ' "
		cQry += " 		LEFT OUTER JOIN "+RetSqlName("SD4")+ " D4PI ON D4_COD = G1_COMP "
		cQry += " 			AND D4PI.D_E_L_E_T_ = ' ' "
		cQry += " 			AND D4PI.D4_FILIAL = '"+xFilial("SD4")+"' "
		cQry += " 			AND D4_QUANT <> 0 "
		cQry += " 			AND C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
		cQry += " 		LEFT OUTER JOIN "+RetSqlName("SB1")+ " B1PI ON B1PI.B1_COD = G1_COMP "
		cQry += " 			AND B1PI.B1_FILIAL = ' ' "
		cQry += " 			AND B1PI.D_E_L_E_T_ = ' ' "
		cQry += " 			AND B1PI.B1_TIPO NOT IN('MO', 'II') "
		cQry += " 		LEFT OUTER JOIN "+RetSqlName("SB2")+ " B2PI ON B2PI.B2_COD = B1PI.B1_COD "
		cQry += " 			AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
		cQry += " 			AND B2PI.D_E_L_E_T_ = ' ' "
		cQry += " 			AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
		cQry += " 		LEFT OUTER JOIN "+RetSqlName("SB3")+ " SB3 ON B3_COD = C2_PRODUTO "
		cQry += " 			AND B3_FILIAL = '"+xFilial("SB3")+"' "
		cQry += " 			AND SB3.D_E_L_E_T_ = ' ' "
		cQry += " 	WHERE "
		cQry += " 		C2_FILIAL = '"+xFilial("SC2")+"' "
		cQry += " 		AND C2_DATRF = ' ' "
		//cQry += " 		AND D4PI.D4_COD IS NOT NULL "
		cQry += " 		AND C2_NUM + C2_ITEM + C2_SEQUEN IN ("+cOps+") "
		cQry += " 		AND SC2.D_E_L_E_T_ <> '*' "
		cQry += " 		AND H1_CODIGO ='"+cCodRec+"' "
		cQry += " 		AND B1PI.B1_TIPO NOT IN('MO', 'II') "
		cQry += " 	GROUP BY "
		cQry += " 		C2_NUM, "
		cQry += " 		C2_ITEM, "
		cQry += " 		C2_SEQUEN, "
		cQry += " 		C2_PRODUTO, "
		cQry += " 		C2_QUANT, "
		cQry += " 		C2_UM, "
		cQry += " 		C2_EMISSAO, "
		cQry += " 		C2_DATRF, "
		cQry += " 		C2_QUJE, "
		cQry += " 		C2_DTPRO, "
		cQry += " 		C2_NOMCLI, "
		cQry += " 		C2_PEDV2, "
		cQry += " 		C2_SIT, "
		cQry += " 		G2_RECURSO, "
		cQry += " 		SB1.B1_EMIN, "
		cQry += " 		SB1.B1_CODCART, "
		cQry += " 		H1_DESCRI, "
		cQry += " 		G2_OPERAC, "
		/*cQry += " 		G1_COMP, "
		cQry += " 		G1_QUANT, "
		cQry += " 		B2PI.B2_QATU, "*/
		cQry += " 		B3_MEDIA, "
		cQry += " 		C2_IMPRESS, "
		cQry += " 		G2_SETUP, "
		cQry += " 		G2_LOTEPAD, "
		cQry+= "      	G2_MAT01, "
		cQry += " 		G2_TEMPAD, "
		cQry+= "      	C2_DTPRO, "
		cQry += "     	SB2.B2_QATU, "
		cQry += " 		SB2.B2_QEMP, "
		cQry += " 		SB2.B2_RESERVA, "
		cQry += " 		SB2.B2_QPEDVEN "
		cQry += " 	) AS TAB "
		cQry += " GROUP BY "
		cQry += " 	OP, "
		cQry += " 	C2_PRODUTO, "
		cQry += " 	C2_QUANT, "
		cQry += " 	G2_OPERAC, "
		cQry += " 	B2_QATU, "
		cQry += " 	B2_QEMP, "
		cQry += " 	B2_RESERVA, "
		cQry += " 	B2_QPEDVEN, "
		cQry += " 	B3_MEDIA, "
		cQry+= "      C2_QUJE, "
    	cQry+= "      G2_LOTEPAD, "
    	cQry+= "      G2_TEMPAD, "
    	cQry+= "      G2_SETUP, "
		cQry+= "      B1_CODCART, "
		cQry += " 	  C2_NOMCLI, "
		cQry+= "      G2_MAT01, "
		cQry+= "      	C2_DTPRO, "
		cQry += " 		C2_DATRF "
		cQry += " ORDER BY "
		cQry += " 	SALDO_30_DIAS "
		
		If Select("QRYAGE") <> 0
			QRYAGE->(dbCloseArea())
		End

		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQry),"QRYAGE",.T.,.F.)

		cLegenda:="BR_VERMELHO"
		
			While QRYAGE->(!Eof())

				If(QRYAGE->STATUS_OP=1)
					cLegenda2:="BR_AMARELO"
				ElseIf(QRYAGE->STATUS_OP=2)
					cLegenda2:="BR_VERDE"
				ElseIf(QRYAGE->STATUS_OP=3)
					cLegenda2:="BR_VERMELHO"
				EndIf

				aadd(aItens,{"LBNO",cLegenda,cLegenda2,cValToChar(nSeqAtual+nSeq)+" ",/*cData*//*cDataF*/QRYAGE->OP,QRYAGE->G2_OPERAC,QRYAGE->C2_PRODUTO,QRYAGE->C2_QUANT,QRYAGE->SALDO_DISP,QRYAGE->SALDO_30_DIAS,QRYAGE->B1_CODCART,QRYAGE->DESC_CART,QRYAGE->TP_PROD_T,STOD(QRYBD->C2_DTPRO),QRYAGE->C2_NOMCLI,.F.})
				
			nSeq+=1
			QRYAGE->(Dbskip())
			
		EndDo
	EndIf
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  27/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar ultima sequencia do		  บฑฑ
ฑฑบDesc.     ณ registro filtrando pelo recurso e data.   				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetSeqZ14(cRec/*,cPDtIni,cPDtFim*/)

	Local cQry:=""

	cQry += " SELECT TOP 1 "
 	cQry += " 	Z14_SEQUEN "
	cQry += " FROM "
 	cQry += " 	"+RetSqlName("Z14")+ " "
	cQry += " WHERE "
 	//cQry += " 	Z14_DATA = '"+cData+"' "
	/*cQry += " 	Z14_PDTINI BETWEEN '"+cPDtIni+"' and '"+cPDtFim+"' "
 	cQry += " 	AND "
	cQry += " 	Z14_PDTFIM BETWEEN '"+cPDtIni+"' and '"+cPDtFim+"' "
	cQry += " 	AND "*/
 	cQry += " 	Z14_RECURS='"+cRec+"' "
	cQry += " 	AND "
	cQry += " 	D_E_L_E_T_ <>'*' "
	cQry += " 	AND "
	cQry += " 	Z14_FILIAL ='"+xFilial("Z14")+"' "
	cQry += " ORDER BY  "
 	cQry += " 	CAST(Z14_SEQUEN AS INT) DESC  "

	If Select("QRYZ14") <> 0
		QRYZ14->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQry),"QRYZ14",.T.,.F.)

Return VAL(QRYZ14->Z14_SEQUEN)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela evendo do botใo oBotInsert.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGvProg()

	Local cOpInicial:=mv_par01
	//Local cOpFinal:=mv_par02
	//Local cDtEmissao:=mv_par03
	Local cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	/*Local cData:=cIptTDt
	Local cDataF:=cIptTDtF*/
	//Local aRetorno:={} //Comentado valida็ใo a pedido do Thagor.
	
	Private UsaPerg:=.F.

	//Verifico se existe algum registro que ta ativo, se todos estiverem excluidos emito um erro.
	If(fVdRegProg())

		//Comentado valida็ใo a pedido do Thagor.
		/*aRetorno:=fVloMrkPrg()
		If(aRetorno[1][1])
			Alert("Por favor, verifique a linha "+cValToChar(aRetorno[1][2])+" e a linha "+cValToChar(aRetorno[1][3])+", as duas tem a mesma sequ๊ncia.")
		Else*/
			fGvProgZ14(.T.,.T.)
			Aviso("Opera็ใo","Opera็ใo realizada com sucesso!",{"Ok"})
			
			mv_par01:=cCodRec
			/*mv_par02:=cData
			mv_par03:=cDataF*/

			U_VED332()

			mv_par01:=cOpInicial
			/*mv_par02:=cOpFinal
			mv_par03:=cDtEmissao*/

			fOpProgImp()

			Close(oDlgAgProg)
		//EndIf
	Else
		Aviso("Gravar Registro","Todos os registros estใo excluํdos.",{"Ok"})
		Close(oDlgAgProg)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  11/05/20	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por validar se existe algum item nใo 	  บฑฑ
ฑฑบ          ณexcluido para poder gravar.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVdRegProg()
	Local lRetorno:=.F.
	Local c:=1

	while c<=len(oMarkAgProg:aCols)
		
		If(oMarkAgProg:aCols[c][16]=.f.)
			lRetorno:=.T.
		EndIf
		
		c+=1

	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  27/04/20	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pela impressใo das OP's dentro do botใo  บฑฑ
ฑฑบ          ณgravar agendamento                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOpProgImp()
**************************
	
	Local nOpIni:=mv_par01
	Local nOpFim:=mv_par02
	Local dDataIni:=mv_par03
	Local dDataFim:=mv_par04
	Local cRecIni:=mv_par05
	Local cRecFim:=mv_par06

	//Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosOPDEST:= aScan(oMarkAgProg:aHeader,{|x| AllTrim(x[2]) == "OP"})
	Local c

    Private lVD331OpIm:=.F.	
	Private aVD171OPS:={}

	For c:=1 to len(oMarkAgProg:aCols)
		If(oMarkAgProg:aCols[c][16]=.F.)
			aadd(aVD171OPS,xFilial("SC2")+oMarkAgProg:aCols[c][nPosOPDEST])
		EndIf
	Next c

	If len(aVD171OPS)>0
		asort(aVD171OPS)
		U_VED114B()
		mv_par01:=nOpIni
		mv_par02:=nOpFim
		mv_par03:=dDataIni
		mv_par04:=dDataFim
		mv_par05:=cRecIni
		mv_par06:=cRecFim

		VED331Stru(2)
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se a grade oMarkAgProg	  บฑฑ
ฑฑบDesc.     ณ tem dois itens com a mesma sequencia.				 	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//CUIDADO AO MEXER NESTA FUNวรO
Static Function fVloMrkPrg()

	Local nPosSeq:=gdFieldPos("SEQUENCIA" ,oMarkAgProg:aHeader)
	Local i:=1
	Local j:=1
	
/*	Local s:=1
	Local aMudaPos:={}*/
	
	Local lRetorno:=.F.
	Local aRetorno:={}
	Local cLinErroI:=0
	Local cLinErroJ:=0
	/*Local lSair:=.f.
	Local cPIni:=0
	Local cPFim:=0*/

	/*while(s<=len(oMarkAgProg:aCols))
		
		If (s>1)
			If((oMarkAgProg:aCols[s][4]<>oMarkAgProg:aCols[s-1][4]).or.(oMarkAgProg:aCols[s][5]<>oMarkAgProg:aCols[s-1][5]))
				AAdd(aMudaPos,s)	
			EndIf
		EndIf
		s+=1
	EndDo

	If(len(aMudaPos)=0)
		AAdd(aMudaPos,len(oMarkAgProg:aCols))
	EndIf

	s:=1
	cPIni:=1
	cPFim:=aMudaPos[s]

	While ((i<=Len(oMarkAgProg:aCols)).and.(lRetorno=.F.))

		If(oMarkAgProg:aCols[i][16]=.F.) //se nใo ta excluido
		
			While ((j<=Len(oMarkAgProg:aCols)).and.(lRetorno=.F.).and.(lSair=.F.))

				If(oMarkAgProg:aCols[j][16]=.F.)//se nใo ta excluido
						
						If(i<>j)
						
							If((oMarkAgProg:aCols[i][4]=oMarkAgProg:aCols[j][4]).and.(oMarkAgProg:aCols[i][5]=oMarkAgProg:aCols[j][5]))
														
									If (oMarkAgProg:aCols[i][nPosSeq]==oMarkAgProg:aCols[j][nPosSeq])
						
										lRetorno:=.T.	
										cLinErroI:=i
										cLinErroJ:=j

									EndIf							
													
							Else
								lSair:=.T.
							EndIf
						
						EndIf
					
				EndIf

				If(!(i=aMudaPos[s]-1.and.j=aMudaPos[s]))
					j+=1
				Else
					lSair:=.T.
				EndIf
		
			EndDo
		EndIf
		
		If(!(i=aMudaPos[s]-1.and.j=aMudaPos[s]))
	
			j:=cPFim-(cPFim-cPIni)
	
		Else
	
			If(s<len(aMudaPos))
		
				s+=1
				cPFim:=aMudaPos[s] 
				cPIni:=aMudaPos[s-1]
				j:=aMudaPos[s-1] 
		
			Else
		
				cPFim:=len(oMarkAgProg:aCols)
				cPIni:=aMudaPos[s]
				j:=aMudaPos[s] 
		
			EndIf
	
		EndIf

		lSair:=.F.
		i+=1
	
	EndDo*/

	While ((i<=Len(oMarkAgProg:aCols)).and.(lRetorno=.F.))

		If(oMarkAgProg:aCols[i][16]=.F.) //se nใo ta excluido
		
			While ((j<=Len(oMarkAgProg:aCols)).and.(lRetorno=.F.))

				If(oMarkAgProg:aCols[j][16]=.F.)//se nใo ta excluido
						
						If(i<>j)
						
							If (AllTrim(oMarkAgProg:aCols[i][nPosSeq])==AllTrim(oMarkAgProg:aCols[j][nPosSeq]))
						
										lRetorno:=.T.	
										cLinErroI:=i
										cLinErroJ:=j

							EndIf							
					
						EndIf
					
				EndIf
				j+=1		
			EndDo
			j:=1
		EndIf
		
		i+=1
	
	EndDo

	AAdd(aRetorno,{lRetorno,cLinErroI,cLinErroJ})

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  24/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir ou alterar os registros 	  บฑฑ
ฑฑบDesc.     ณ de agendamento da programa็ใo dos recursos na tabela Z14   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGvProgZ14(lInsere,lAltera)

	Local aColsReg := oMarkAgProg:aCols
	Local nLinha := 1
	/*Local dDtIni:=""
	Local dDtFim:=""*/
	Local cCodRec:=""
	Local cHrDisRec:= cIptTHrD
	Local cHrProg:= cIptTHrP
	Local nPosSeq:=gdFieldPos("SEQUENCIA" ,oMarkAgProg:aHeader)
	Local nPosOP:=gdFieldPos("OP" ,oMarkAgProg:aHeader)
	Local nPosOperac:=gdFieldPos("G2_OPERAC" ,oMarkAgProg:aHeader)

	Local nPosLeg:=gdFieldPos("STATUS" ,oMarkAgProg:aHeader)

	Local cqueryDel:=""
	Local nStatusDel:=0
	
	cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)

	/*dDtIni:=oIptDt:cText
	dDtFim:=oIptDtF:cText*/

	DbSelectArea('Z14')
	
	while(nLinha<= len(aColsReg))

		//ALTERA
		If(lAltera)
			If(aColsReg[nLinha][nPosLeg]=="BR_VERDE")

				DbSetOrder(1) //Z14_FILIAL+Z14_DATA+Z14_OP+Z14_OPERAC+Z14_RECURS                                                                                                                
				If(aColsReg[nLinha][16]=.F.)
					
						cqueryDel+=" UPDATE "
						cqueryDel+=" 	"+RetSqlName("Z14")+" "
						cqueryDel+=" SET "
						cqueryDel+=" 	Z14_SEQUEN='"+cValToChar(aColsReg[nLinha][nPosSeq])+"', "
						cqueryDel+="	Z14_DTALTE='"+DTOS(Date())+"', "
						cqueryDel+=" 	Z14_HRALTE='"+TIME()+"', "
						cqueryDel+=" 	Z14_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
						cqueryDel+=" WHERE "
						cqueryDel+=" 	Z14_OP='"+aColsReg[nLinha][nPosOP]+"' "
						/*cqueryDel+=" 	AND "
						cqueryDel+=" 	Z14_PDTINI BETWEEN '"+DtoS(aColsReg[nLinha][4])+"' AND '"+DtoS(aColsReg[nLinha][5])+"' "
						cqueryDel+=" 	AND "
						cqueryDel+=" 	Z14_PDTFIM BETWEEN '"+DtoS(aColsReg[nLinha][4])+"' AND '"+DtoS(aColsReg[nLinha][5])+"' "*/
						cqueryDel+=" 	AND "
						cqueryDel+=" 	Z14_RECURS='"+cCodRec+"' "
						cqueryDel+=" 	and "
						cqueryDel+=" 	Z14_FILIAL='"+xFilial("Z14")+"' "

						nStatusDel := TCSqlExec(cqueryDel)

						if (nStatusDel < 0)
							conout("TCSQLError() " + TCSQLError())
						endif
					
				EndIf
			EndIf
		EndIf

		//INSERE
		If(lInsere)
			If(aColsReg[nLinha][nPosLeg]=="BR_VERMELHO")
				If(aColsReg[nLinha][16]=.F.)
					RecLock('Z14', .T.)
							
							Z14->Z14_FILIAL:=xFilial("Z14")
							Z14->Z14_DATA:= Date() //dDtIni
							Z14->Z14_SEQUEN:=cValToChar(aColsReg[nLinha][nPosSeq])
							Z14->Z14_OP:=aColsReg[nLinha][nPosOP]
							Z14->Z14_RECURS:=cCodRec
							Z14->Z14_HRRECU:=cHrDisRec
							Z14->Z14_HROCUP:=cHrProg
							Z14->Z14_OPERAC:=aColsReg[nLinha][nPosOperac]
							/*Z14->Z14_PDTINI:=dDtIni
 							Z14->Z14_PDTFIM:=dDtFim*/
							Z14->Z14_DTCADA:=Date()
							Z14->Z14_HRCADA:=TIME()
							Z14->Z14_NUSUCA:=UsrRetName(RetCodUsr())
							Z14->Z14_DTALTE:=Date()
							Z14->Z14_HRALTE:=TIME()
							Z14->Z14_NUSUAL:=UsrRetName(RetCodUsr())

					Z14->(MsUnlock())
				EndIf	
			EndIf
		EndIf
		nLinha:=nLinha+1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  22/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela evendo do botใo oBotExcOp.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnExcOp()

	Local nOpIni := mv_par01
	Local nOpFim := mv_par02
	Local dDataIni := mv_par03
	Local dDataFim := mv_par04
	Local cRecIni := mv_par05
	Local cRecFim := mv_par06
	/*Local cOP :=""

	Private INCLUI:=.F.
	Private ALTERA:=.F.
	
	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))

		ALERT("Por favor, selecione uma linha na grade principal para poder excluir.")
	
	EndIf

	DBSelectArea("SC2")
	DbSetOrder(1)
	DBSeek(xFilial("SC2")+cOP)

	//Abre a tela de ordem de produ็ใo em modo de exclusใo.
	mata650(,5) */
	If(Aviso("Exclusใo de OP","Deseja realmente excluir as OP's selecionadas?",{"Sim","Nao"})=1)	
		fExcOpAuto(fOmrkOpOk())

		mv_par01:=nOpIni
		mv_par02:=nOpFim
		mv_par03:=dDataIni
		mv_par04:=dDataFim
		mv_par05:=cRecIni
		mv_par06:=cRecFim

		VED331Stru(2)
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  17/07/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir Op via rotina automatica.   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcOpAuto(aOps)

	Local aMATA650      := {}       //-Array com os campos
	Local i:=1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ 3 - Inclusao     ณ
	//ณ 4 - Alteracao    ณ
	//ณ 5 - Exclusao     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Local nOpc              := 5
	Private lMsErroAuto     := .F.
		
	//PREPARE ENVIRONMENT EMPRESA "01" FILIAL xFilial("SC2")
	
	While(i<=Len(aOps))
		aMata650  := {{'C2_FILIAL'   ,xFilial("SC2")   ,NIL},;
					{'C2_NUM'      ,SubStr(aOps[i],1,6),NIL},;          
					{'C2_ITEM'     ,SubStr(aOps[i],7,2),NIL},;          
					{'C2_SEQUEN'   ,SubStr(aOps[i],9,3),NIL}}             

		ConOut("Inicio  : "+Time())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se alteracao ou exclusao, deve-se posicionar no registro     ณ
		//ณ da SC2 antes de executar a rotina automatica                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpc == 5
			SC2->(DbSetOrder(1)) // FILIAL + NUM + ITEM + SEQUEN + ITEMGRD
			SC2->(DbSeek(xFilial("SC2")+aOps[i]))
		EndIf
			
		msExecAuto({|x,Y| Mata650(x,Y)},aMata650,nOpc)
		If !lMsErroAuto
			ConOut("Sucesso! ")
			
		Else
			ConOut("Erro!")
			DisarmTransaction()
			MostraErro()
			Return
		EndIf
		
		ConOut("Fim  : "+Time())
		
		//RESET ENVIRONMENT

		i+=1
		aMata650:={}
	EndDo

	If !lMsErroAuto
		Aviso("Exclusใo de OP","Registros excluํdos com sucesso!",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  22/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela evendo do botใo oBotEdtOp.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnEdtOp()

	Local nOpIni := mv_par01
	Local nOpFim := mv_par02
	Local dDataIni := mv_par03
	Local dDataFim := mv_par04
	Local cRecIni := mv_par05
	Local cRecFim := mv_par06
	Local cOP :=""

	Private INCLUI:=.F.
	Private ALTERA:=.T.

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
	
		ALERT("Por favor, selecione uma linha na grade principal para poder alterar.")
	
	EndIf

	DBSelectArea("SC2")
	DbSetOrder(1)
	DBSeek(xFilial("SC2")+cOP)

	//Abre a tela de ordem de produ็ใo em modo de inser็ใo.
	mata650(,4) 
	
	mv_par01:=nOpIni
	mv_par02:=nOpFim
	mv_par03:=dDataIni
	mv_par04:=dDataFim
	mv_par05:=cRecIni
	mv_par06:=cRecFim
	
	VED331Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  20/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela evendo do botใo oBotIncOp.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnIncOp()

	Local nOpIni := mv_par01
	Local nOpFim := mv_par02
	Local dDataIni := mv_par03
	Local dDataFim := mv_par04
	Local cRecIni := mv_par05
	Local cRecFim := mv_par06

	Private INCLUI:=.T.
	Private ALTERA:=.F.
	
	DBSelectArea("SC2")
	DbSetOrder(1)
	
	//Abre a tela de ordem de produ็ใo em modo de inser็ใo.
	mata650(,3) 
	
	mv_par01:=nOpIni
	mv_par02:=nOpFim
	mv_par03:=dDataIni
	mv_par04:=dDataFim
	mv_par05:=cRecIni
	mv_par06:=cRecFim
	
	VED331Stru(2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  20/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela chamada da fun็ใo VD331G2()	 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ para abrir consulta das opera็๕es do produto.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD331Visual()
*****************************

	Local nPosCod:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "C2_PRODUTO"})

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

	If VD331G2(oMark:aCols[oMark:nAt][nPosCod],.T.)
		A630Visual("SG2",SG2->(Recno()),nOpcx)	///MATA630
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  ณWillian Wamser    บ Data ณ  22/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta de roteiros cadastrados para o produto            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD331G2(cProduto)

	Local oDlg, oLbx
	Local aCpos  := {}
	Local aRet   := {}
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local lRet   :=.F.

	c75RotOper:=""/// Variavel usada na consulta padrใo

	cQuery := " SELECT DISTINCT SG2.G2_CODIGO, SG2.G2_PRODUTO, SG2.G2_RECURSO, G2_MSBLQL "
	cQuery += " FROM " + RetSqlName("SG2") + " SG2 "
	cQuery += " WHERE SG2.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND SG2.G2_FILIAL  = '" + xFilial("SG2") + "' "
	cQuery += " 	AND SG2.G2_PRODUTO = '" + cProduto + "' "
	cQuery += " 	AND SG2.G2_MSBLQL  <> 1 "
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento doubleClick na grade oMark  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOMrk()
	
	Local cProd:=""
	//Local cOperac:=""
	Local nPosFerAlt:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "FERRAMENTA"})
	Local nPosOperac:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OPERACAO"})
	Local nPosSitOp:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "C2_SIT"})
	Local nPosQtdOpr:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "QTD_OPER"})
	Local cSitOp:=""

	//fSelectLine()
	
	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cProd:=oMark:aCols[oMark:Nat][gdFieldPos("C2_PRODUTO" , oMark:aHeader)]
		
		ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
	
			Alert("Por favor, selecione uma linha da grade principal para ver as ferramentas alternativas.")
	EndIf

	If oMark:oBrowse:nColPos == nPosFerAlt
		MsgRun("Carregando ferramentas alternativas..",,{|| fTlFerAlt(cProd)})
	EndIf

	If oMark:oBrowse:nColPos == nPosOperac
		MsgRun("Carregando opera็๕es..",,{|| VD331Visual()})
	EndIf

	If oMark:oBrowse:nColPos == nPosSitOp
		cSitOp:= oMark:aCols[oMark:Nat][nPosSitOp]
		MsgRun("Carregando dados das situa็๕es..",,{|| fTlSitOp(cSitOp)})
	EndIf

	If oMark:oBrowse:nColPos == nPosQtdOpr
		MsgRun("Carregando dados das etapas..",,{|| fListEtapa(3)})
	EndIf
	
	If oMark:oBrowse:nColPos <> nPosQtdOpr
		fListSaldo()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  20/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela tela de altera็ใo da situa็ใo da Opบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlSitOp (cSitOp)

	Local cComboSit

	Private oDlgVDExp
	Private lConfirma:=.F.

	oDlgSitOp := MsDialog():New(1,1,100,500,OemToAnsi("Altera็ใo de situa็ใo da OP"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgSitOp:lMaximized := .F.
	oDlgSitOp:lEscClose  := .F.

	oPnlSitOp := TPanel():New(nil,nil,,oDlgSitOp,,.T.,.F.,,,1,1,,)
	oPnlSitOp:Align := CONTROL_ALIGN_ALLCLIENT

	oSay := TSay():New(09,05,{|| "Situa็ใo:"},oPnlSitOp,,,,,,.T.,,,22,20,,,,,,.F.)
	cComboSit:=cSitOp
	oComboSit := TComboBox():New(05,029,bSetGet(cComboSit), {"U=Suspensa",/*"S=Sacramentada",*/"N=Normal",""},100,20,oPnlSitOp,,/*OnChange*/,,,,.T.,,,)
	oComboSit:lEditable:=.F. //Combobox como nใo editavel

	oBotSvAtOp := TButton():New(05,131,"&Salvar"	,oPnlSitOp,{|| MsgRun("Aguarde, salvando altera็ใo..",,{||fCgCbSitOp()} )}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlgSitOp CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  20/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento do botใo oBotSvAtOp    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgCbSitOp()
	
	Local cOP:=""
	Local cSitOp:=""

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
	
		oMark:Nat:=1
		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	EndIf

	If (oComboSit:nAt>0)
		
		cSitOp:=SubStr(oComboSit:aItems[oComboSit:nAt],1,At("=",oComboSit:aItems[oComboSit:nAt])-1)
	Else
		cSitOp:=" "
	EndIf

	fSlvAltSit(cOP,cSitOp)
	VED331Stru(2)
	Close(oDlgSitOp)
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  20/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por salvar a situa็ใo alterada da OP.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSlvAltSit (cOp,cSitOp)
	
	//Altero registro na SC2010
	DbSelectArea("SC2")
	DbSetOrder(1) //C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD

	If DbSeek(xFilial("SC2")+cOp)
		
		Reclock("SC2", .F.)

			SC2->C2_SIT:=cSitOp
		
		SC2->(MSUnlock())
	
	EndIf
	Aviso("Altera็ใo","Altera็ใo realizada com sucesso!",{"Ok"})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  17/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela com as ferramentas	  บฑฑ
ฑฑบDesc.     ณ alternativas.											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlFerAlt(cProd)
****************************************
Local aHeader   	:= {}
Local aCols 		:= {}

Private oDlgVDExp
Private lConfirma:=.F.

oDlgFerAlt := MsDialog():New(1,1,200,500,OemToAnsi("Ferramentas Alternativas"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
oDlgFerAlt:lMaximized := .F.
oDlgFerAlt:lEscClose  := .F.

oPnlFerAlt := TPanel():New(nil,nil,,oDlgFerAlt,,.T.,.F.,,,1,1,,)
oPnlFerAlt:Align := CONTROL_ALIGN_ALLCLIENT


aHeader:=fHdrFerAlt()
aCols:= fStrFerAlt(cProd)


oMarkFerAlt :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*aAlter*/,,,,,,oPnlFerAlt,aHeader,aCols)

oMarkFerAlt:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oMarkFerAlt:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

ACTIVATE DIALOG oDlgFerAlt CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  17/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a a Header para a fun็ใo 	  บฑฑ
ฑฑบDesc.     ณ fTlFerAlt												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHdrFerAlt()
*************************
Local aHdr := {}

SX3->(DbSetOrder(2))

		//Z5_COD,Z5_DESCR
	
		SX3->(dbSeek("Z5_COD"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z5_DESCR"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  17/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados para a aCols da 	  บฑฑ
ฑฑบDesc.     ณ  fun็ใo fTlFerAlt										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fStrFerAlt(cProd)
*********************************
	
	Local cQRySZ5:=""
	Local aItens:={}

	cQRySZ5 += " SELECT "
	cQRySZ5 += " 	Z5_COD, "
 	cQRySZ5 += " 	Z5_DESCR "
	cQRySZ5 += " FROM "
 	cQRySZ5 += " 	"+RetSqlName("SZ5")+" "
	cQRySZ5 += " WHERE "
	cQRySZ5 += " 	Z5_COD = '"+cProd+"' "
	cQRySZ5 += " ORDER BY Z5_SIT "

	If Select("QRYSZ5") <> 0
		QRYSZ5->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQRySZ5),"QRYSZ5",.T.,.F.)

	While QRYSZ5->(!Eof())

			aadd(aItens,{QRYSZ5->Z5_COD,QRYSZ5->Z5_DESCR,.F.})
			
		QRYSZ5->(Dbskip())
		
	End

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por colorir as linhas padr๕es e a   	  บฑฑ
ฑฑบ          ณ selecionada pelo usuแrio                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fSelectLine()
	Local aItens:=oMark:aCols

	IF(LEN(oMark:aCols)>0)
		//oRec:nAt:=1
	    oMark:SetArray(aItens)
        oMark:bWhen := { || Len(aItens) > 0 }

		oMark:oBrowse:SetBlkBackColor({|| GETDCLRDFT(oMark:aCols,oMark:nAt)})
		
	EndIf
	
    IF(LEN(oMark:aCols)>0)
		//oRec:nAt:=1
		oMark:oBrowse:SetBlkBackColor({|| GETDCLR(oMark:aCols,oMark:nAt)})
	EndIf

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por executar as fun็๕es no onChange do  บฑฑ
ฑฑบ          ณ oIptTxtOp                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgIpTxt()

	VED331Stru(2)
	fListSaldo()
	fAltHrsRec()
	oRec:Refresh()
	oEtapa:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por executar as fun็๕es no onChange do  บฑฑ
ฑฑบ          ณ oComboRec                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgCbx()

	VED331Stru(2)
	fAltHrsRec()
	fListSaldo()
	
	oRec:Refresh()
	oEtapa:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  29/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick dos componentes     บฑฑ
ฑฑบDesc.     ณ oIptDt e oIptDtF											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fAltDt()

	fAltHrsRec()
	fAltHrsPro()

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  22/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por carregar o componentes oIptHrD      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltHrsRec()

	Local cCodRec:=""
	Local nDiasDif:=1
	Local i:=1
	Local nHrRec:=0

	If (oComboRec:nAt>0)
		cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	Else
		cCodRec:=" "
	EndIf

	//nDiasDif+=DateDiffDay(cIptTDtF,cIptTDt)

	DBSelectArea("SH1")
	DBSetOrder(1)
	DBSeek(xFilial("SH1")+cCodRec)
	
	while(i<=nDiasDif)
		nHrRec+=SH1->H1_DISP1T
		i+=1
	EndDo
	
	cIptTHrD:=U_fMascHr(cValToChar(nHrRec))
	//cIptTHrD:=U_fMascHr(cValToChar(SH1->H1_DISP1T))
	cIptTHrP:=U_fMascHr("0")

	dbCloseArea("SH1")

	//dou refresh nos campos da tela de totais
	oIptHrD:CtrlRefresh()
	oIptHrP:CtrlRefresh()
	
	oSayOcupa:SetText("0%")
	oSayOcupa:CtrlRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por carregar o componente oIptHrP.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltHrsPro()

	Local nPosFLAG:=gdFieldPos("OK" ,oMark:aHeader)
	Local nPosHrTot:=gdFieldPos("TP_PROD_T" ,oMark:aHeader)
	Local cHoraTot:=""
	Local i:=1
	

	While (i<=Len(oMark:aCols))
	
		If (oMark:aCols[i][nPosFLAG]=="LBOK")
			cHoraTot:=SomaHoras(cHoraTot,oMark:aCols[i][nPosHrTot])
		EndIf
		i:=i+1
	EndDo

	cIptTHrP:=U_fMascHr(cHoraTot)	
	oIptHrP:CtrlRefresh()
	fAltOcupa()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  23/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por carregar o componente oSayOcupa.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltOcupa()
	
	Local cHrProg:=""
	Local cHrRecD:=""
	Local cOcupacao:=""

	cHrProg:=(Hrs2Min(replace(alltrim(cIptTHrP),':','.'))*60)
	cHrRecD:=(Hrs2Min(replace(alltrim(cIptTHrD),':','.'))*60)

	cOcupacao:=cValToChar(Round((cHrProg/cHrRecD)*100,2)) 

	oSayOcupa:SetText(replace(cOcupacao,'.',',')+"%")
	oSayOcupa:CtrlRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  14/04/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados para o componente    บฑฑ
ฑฑบ          ณ oComboRec                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBuscaRec ()
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+=" 	H1_CODIGO,H1_DESCRI "
	cQuery+=" FROM "
 	cQuery+=" 	"+RetSqlName("SH1")+" "
	cQuery+=" WHERE "
 	cQuery+=" 	D_E_L_E_T_<>'*' "
 	cQuery+=" 	AND "
 	cQuery+=" 	H1_GESTAO='S' "
	cQuery+=" ORDER BY 1 "
	
	If Select("QRYREC") <> 0
		QRYREC->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYREC",.T.,.F.)

	While QRYREC->(!Eof())

		AAdd(aRetorno,QRYREC->H1_CODIGO+"="+QRYREC->H1_DESCRI)
		QRYREC->(DBSkip())	
	EndDo

	AAdd(aRetorno,""+"="+"")

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  13/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRegra para colorir a linha selecionada da MSNEWGETDADOS     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function GETDCLR(aCols,nLinha)
  
  Local nRet := 0
  nRet:= CLR_GRAY
 
Return nRet*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  13/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade principal com as cores padrใo   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function GETDCLRDFT(aCols,nLinha)
  Local nRet := 0
  
  	if (nLinha%2=0)
		nRet:=CLR_MAGENTA
	Else
		nRet:=CLR_HMAGENTA
	End	

Return nRet*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  13/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade de recursos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GETCLRREC(aCols,nLinha) // controla as cores da linha
	
	Local nRet:=0

	if (aCols[nLinha][8]=='Sem Saldo')
	//if (aCols[nLinha][3]<oMark:aCols[oMark:Nat][7])
		nRet:=CLR_HRED
	ElseIf (aCols[nLinha][8]=='Com Saldo')
		nRet:=CLR_HGREEN
	End	

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  09/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh da Dialog                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fListSaldo()
**************************
	//Local aItens:={}
	Local cOP 	:= ""
	Local cQuery	:=""
		
	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
	
		oMark:Nat:=1
		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)]
	
	EndIf
	
	cQuery += " SELECT "
  	cQuery += " 	OP, "
  	cQuery += " 	QTD_OP, "
  	cQuery += " 	QTD_PRODUZIDA, "
  	cQuery += " 	G1_COMP, "
  	cQuery += " 	TIPO_PI, "
	cQuery += " 	GRUPO_PI, "
  	cQuery += " 	SALDO_PI, "
  	cQuery += " 	SALDO_EMPENHO_PI AS SALDO_EMPENHO, "
  	cQuery += " 	SALDO_PI - SALDO_EMPENHO_PI AS SALDO_ATUAL, "
	cQuery += " 	STATUS_PI "
	cQuery += " 	FROM ( "
    cQuery += " 	SELECT "
	cQuery += " 		C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
    cQuery += " 		C2_PRODUTO, "
    cQuery += " 		AVG(C2_QUANT) AS QTD_OP, "
    cQuery += " 		AVG(C2_QUJE) QTD_PRODUZIDA, "
    cQuery += " 		B1.B1_TIPO AS TIPO_PA, "
    cQuery += " 		G1_COMP, "
    cQuery += " 		B1PI.B1_TIPO AS TIPO_PI, "
	cQuery += " 		B1PI.B1_GRUPO AS GRUPO_PI, "
    cQuery += " 		AVG(B2_QATU) AS SALDO_PI, "
    cQuery += " 		AVG(B2_QEMP) AS SALDO_EMPENHO_PI, "
	cQuery += " 		CASE 
    cQuery += " 			WHEN ((C2_QUANT-C2_QUJE)*G1_QUANT)>B2PI.B2_QATU THEN 'Sem Saldo' " //0.99
    cQuery += " 			ELSE  'Com Saldo' "//2
    cQuery += " 		END STATUS_PI "
    cQuery += " 	FROM "+RetSqlName("SC2")+" C2 "
    cQuery += " 		INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = C2_PRODUTO "
    cQuery += " 			AND B1.D_E_L_E_T_ = ' ' "
    cQuery += " 			AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += " 		INNER JOIN "+RetSqlName("SG1")+" G1 ON G1_COD = C2_PRODUTO "
    cQuery += " 			AND C2_REVISAO BETWEEN G1_REVINI "
    cQuery += " 			AND G1_REVFIM "
    cQuery += " 			AND G1_FILIAL = '"+xFilial("SG1")+"' "
    cQuery += " 			AND G1.D_E_L_E_T_ = ' ' "
    cQuery += " 		INNER JOIN "+RetSqlName("SB1")+" B1PI ON B1PI.B1_COD = G1_COMP "
    cQuery += " 			AND B1PI.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery += " 			AND B1PI.D_E_L_E_T_ = ' ' "
    cQuery += " 			AND B1PI.B1_TIPO <> 'MO' "
    cQuery += " 		INNER JOIN "+RetSqlName("SD4")+" D4PI ON D4_COD = G1_COMP "
    cQuery += " 			AND D4PI.D_E_L_E_T_ = ' ' "
    cQuery += " 			AND D4PI.D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery += " 			AND D4_QUANT <> 0 "
	cQuery += " 			AND C2_NUM+C2_ITEM+C2_SEQUEN = D4_OP "
    cQuery += " 		INNER JOIN "+RetSqlName("SB2")+" B2PI ON B2PI.B2_COD = B1PI.B1_COD "
    cQuery += " 			AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
    cQuery += " 			AND B2PI.D_E_L_E_T_ = ' ' "
    cQuery += " 			AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery += " 	WHERE "
    cQuery += " 		C2_DATRF = ' ' "
    cQuery += " 		AND C2.C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery += " 		AND C2.D_E_L_E_T_ = ' ' "
    cQuery += " 	GROUP BY "
    cQuery += " 		C2_NUM, "
    cQuery += " 		C2_ITEM, "
    cQuery += " 		C2_SEQUEN, "
    cQuery += " 		C2_PRODUTO, "
    cQuery += " 		B1.B1_TIPO, "
    cQuery += " 		G1_COMP, "
    cQuery += " 		B1PI.B1_TIPO, "
	cQuery += " 		B1PI.B1_GRUPO, "
	cQuery += " 		C2_QUANT,
	cQuery += " 		G1_QUANT, "
	cQuery += " 		B2PI.B2_QATU, "
	cQuery += " 		C2_QUJE "
  	cQuery += " ) AS TAB "
	cQuery += " WHERE OP = '"+cOP+"' "
	cQuery += " ORDER BY "
	cQuery += " 	SALDO_PI "
	
	If Select("TMP3") <> 0
		TMP3->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.T.,.F.)

	oRec:aCols := {}
	While TMP3->(!Eof())

		//OP, QTD_OP ,QTD_PRODUZIDA, G1_COMP, TIPO_PI, SALDO_PI, SALDO_EMPENHO, SALDO_ATUAL
		AAdd(oRec:aCols , {TMP3->OP,/*TMP3->QTD_OP , TMP3->QTD_PRODUZIDA ,*/ TMP3->G1_COMP,TMP3->TIPO_PI,TMP3->GRUPO_PI,TMP3->SALDO_PI,TMP3->SALDO_EMPENHO,TMP3->SALDO_ATUAL,TMP3->STATUS_PI, .F.})
		
		TMP3->(DBSkip())

	EndDo

	IF(LEN(oRec:aCols)>0)
			oRec:nAt:=1
			oRec:oBrowse:SetBlkBackColor({|| GETCLRREC(oRec:aCols,oRec:nAt)})
	EndIf

	oRec:Refresh()
	fListEtapa(1)
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  13/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade de recursos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GETCLRETA(aCols,nLinha) // controla as cores da linha
	Local nRet:=0

	if (ALLTRIM(aCols[nLinha][16])=='ENCERRADA')
		nRet:=CLR_HRED
		ElseIF ALLTRIM(aCols[nLinha][16])=='AGUARDANDO PRODUCAO'
			nRet:=CLR_HGREEN
			ElseIf ALLTRIM(aCols[nLinha][16])=='EM PRODUCAO'
				nRet:=CLR_YELLOW
	EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  09/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh da Dialog                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fListEtapa(nTipo)
**************************
	
	/*	O parโmetro nTipo foi feito para quando ter o valor 1 filtrar por OP(Grade Principal, campo C2_NUM)
	  	e quando ter o valor 2 filtrar por produto(Grade Secundแria).
		Com a Op็ใo tr๊s ele filtra por numero de OP inteira (C2_NUM+C2_ITEM+C2_SEQUEN) */

	Local cQuery:=""
	Local cNum:= ""
	Local cProd:= ""
	Local cOp:=""
	Local cImpress:=""
	
	//Obtem G1_COMP
	IF(LEN(oRec:aCols)>0 .AND. oRec:Nat>0)

		cProd:=oRec:aCols[oRec:Nat][gdFieldPos("G1_COMP" , oRec:aHeader)]

	EndIf

	//Obtem C2_NUM
	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)
		
		cNum:=oMark:aCols[oMark:Nat][34] //aqui no segundo parametro do array sempre vai o numero da posi็ใo do campo c2_num, pois ele nใo ta no aHeader.

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
		oMark:Nat:=1
		cNum:=oMark:aCols[oMark:Nat][34] //aqui no segundo parametro do array sempre vai o numero da posi็ใo do campo c2_num, pois ele nใo ta no aHeader.
	
	EndIf

	//Obtem OP
	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)
		
		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)] //aqui no segundo parametro do array sempre vai o numero da posi็ใo do campo c2_num, pois ele nใo ta no aHeader.

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
		oMark:Nat:=1
		cOP:=oMark:aCols[oMark:Nat][gdFieldPos("OP" , oMark:aHeader)] //aqui no segundo parametro do array sempre vai o numero da posi็ใo do campo c2_num, pois ele nใo ta no aHeader.
	
	EndIf

	cQuery += " SELECT "
	cQuery += " 	C2_NUM, "
	cQuery += " 	OP, "
	cQuery += " 	C2_PRODUTO, "
	cQuery += " 	B1_TIPO, "
	cQuery += " 	G2_OPERAC, "
	cQuery += " 	C2_QUANT, "
	cQuery += " 	C2_QUJE AS QTD_FIRME, "
	cQuery += " 	G2_RECURSO AS RECURSO_PADRAO, "
	cQuery += " 	H6_RECURSO AS RECURSO_APT, "
	cQuery += " 	SALDO, "
	cQuery += " 	EMPENHO, "
	cQuery += " 	ENTRADA_PREVISTA, "
	cQuery += " 	SALDO_DISPONIVEL, "
	//cQuery += " 	SUM(H6_QTDPROD) AS QTD_PRODUZIDA, "

	cQuery += "(SELECT SUM(H6_QTDPROD)  FROM SH6010 H6 WHERE H6_OP = OP AND H6_OPERAC = G2_OPERAC AND H6_FILIAL ='01' AND H6.D_E_L_E_T_ = ' ') AS QTD_PRODUZIDA, "

	cQuery += " 	MAX(H6_DTAPONT) AS DT_ULT_APONT, "
	cQuery += " 	STATUS_ID, "
	cQuery += " 	STATUS_OP, "
	cQuery += " 	C2_IMPRESS "
	cQuery += " FROM( "
	cQuery += " 	SELECT "
	cQuery += " 		C2_NUM, "
	cQuery += " 		C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
	cQuery += " 		C2_PRODUTO, "
	cQuery += " 		B1_TIPO, "
	cQuery += " 		G2_OPERAC, "
	cQuery += " 		C2_QUANT, "
	cQuery += " 		C2_IMPRESS, "
	cQuery += " 		C2_QUJE, "
	cQuery += " 		G2_RECURSO, "
	cQuery += " 		B2_QATU AS SALDO, "
	cQuery += " 		B2_QEMP AS EMPENHO, "
	cQuery += " 		B2_SALPEDI AS ENTRADA_PREVISTA, "
	cQuery += " 		(B2_QATU - B2_QEMP) AS SALDO_DISPONIVEL, "
	cQuery += " 		CASE "
	cQuery += "				WHEN C2_DATRF = ' ' AND (C2_QUJE > 0 OR H6_QTDPROD > 0) THEN 1 "
	cQuery += " 			WHEN C2_DATRF = ' ' AND C2_QUJE = 0 THEN 2 "
	cQuery += " 			WHEN C2_DATRF <> ' ' THEN 3 "
	cQuery += " 		END AS STATUS_ID, "
	cQuery += " 		CASE "
	cQuery += "				WHEN C2_DATRF = ' ' AND (C2_QUJE > 0 OR H6_QTDPROD > 0) THEN 'EM PRODUCAO' "
	cQuery += " 			WHEN C2_DATRF = ' ' AND C2_QUJE = 0 THEN 'AGUARDANDO PRODUCAO' "
	cQuery += " 			WHEN C2_DATRF <> ' ' THEN 'ENCERRADA' "
	cQuery += " 		END AS STATUS_OP "
	cQuery += " 	FROM "+RetSqlName("SC2")+" C2 "
	
	cQuery += " 		INNER JOIN "+RetSqlName("SG2")+" G2 ON G2_PRODUTO = C2_PRODUTO "
	//cQuery += " 			AND G2_MSBLQL <> '1' "
	cQuery += " 			AND G2_FILIAL = '"+xFilial("SG2")+"' "
	cQuery += " 			AND G2.D_E_L_E_T_ = ' ' "
	cQuery += " 			AND C2_ROTEIRO = G2_CODIGO "

	//cQuery += "   (SELECT COUNT(G2_OPERAC) FROM SG2010 G2C WHERE G2C.D_E_L_E_T_ = ' ' AND  G2C.G2_PRODUTO = C2_PRODUTO AND G2C.G2_CODIGO = TAB.G2_CODIGO) AS QTD_OPERAC, "
	
	cQuery += " 		INNER JOIN "+RetSqlName("SB1")+" B1PI ON B1PI.B1_COD = C2_PRODUTO "
	cQuery += " 			AND B1PI.D_E_L_E_T_ = ' ' "
	cQuery += " 			AND B1PI.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery += " 			AND B1PI.B1_TIPO IN ('PA','PI', 'PS', 'MP','XE','PS') " //INCLUIDO CADASTROS PA,XE,PS
	cQuery += " 		INNER JOIN "+RetSqlName("SB2")+" B2PI ON B2PI.B2_COD = B1PI.B1_COD "
	cQuery += " 			AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
	cQuery += " 			AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery += " 			AND B2PI.D_E_L_E_T_ = ' ' "
	cQuery += " 		LEFT OUTER JOIN "+RetSqlName("SH6")+" H6 ON H6_OP = (C2_NUM+C2_ITEM+C2_SEQUEN) "
	cQuery += " 			AND H6_OPERAC = G2_OPERAC "
	cQuery += " 			AND H6_FILIAL = '"+xFilial("SH6")+"' "
	cQuery += " 			AND H6.D_E_L_E_T_ = ' ' "

	cQuery += " 	WHERE "
	cQuery += " 		C2.C2_FILIAL = '"+xFilial("SC2")+"' "
	cQuery += " 		AND C2.D_E_L_E_T_ = ' ' "
	
	If(nTipo=1)
		cQuery += " 		AND  C2_NUM = '"+cNum+"' "
	ElseIf (nTipo=2)
		cQuery += " 		AND  C2_PRODUTO= '"+cProd+"' "
	ElseIf (nTipo=3)
		cQuery += " 		AND  (C2_NUM+C2_ITEM+C2_SEQUEN) = '"+cOp+"' "
	End
	
	cQuery += " 	) AS TAB "
	cQuery += " 	LEFT OUTER JOIN "+RetSqlName("SH6")+" H6 ON H6_OP = OP "
	cQuery += " 		AND H6_OPERAC = G2_OPERAC "
	cQuery += " 		AND H6_FILIAL = '"+xFilial("SH6")+"' "
	cQuery += " 		AND H6.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY "
	cQuery += " 	C2_NUM, "
	cQuery += " 	OP, "
	cQuery += " 	C2_PRODUTO, "
	cQuery += " 	B1_TIPO, "
	cQuery += " 	G2_OPERAC, "
	cQuery += " 	C2_QUANT, "
	cQuery += " 	C2_QUJE, "
	cQuery += " 	G2_RECURSO, "
	cQuery += " 	SALDO, "
	cQuery += " 	EMPENHO, "
	cQuery += " 	ENTRADA_PREVISTA, "
	cQuery += " 	SALDO_DISPONIVEL, "
	cQuery += " 	STATUS_OP, "
	cQuery += " 	C2_IMPRESS, "
	cQuery += " 	STATUS_ID, "
	cQuery += " 	H6_RECURSO "
	cQuery += " ORDER BY "
	cQuery += " 	STATUS_ID "

	If Select("TMP3") <> 0
		TMP3->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.T.,.F.)

	//TCSetField("TMP3","C6_ENTREG","D",08,0)


	oEtapa:aCols := {}
	While TMP3->(!Eof())

		If Empty(TMP3->C2_IMPRESS) .OR. (cValToChar(TMP3->C2_IMPRESS)="") .OR.(TMP3->C2_IMPRESS=0)
			cImpress:="N"
		Else
			cImpress:="I"
		Endif

		/* OP , C2_PRODUTO, B1_TIPO, G2_OPERAC, C2_QUANT,  QTD_FIRME, RECURSO_PADRAO,  RECURSO_APT,SALDO,EMPENHO, ENTRADA_PREVISTA,
		SALDO_DISPONIVEL, QTD_PRODUZIDA,  DT_ULT_APONT, STATUS_OP*/
		AAdd(oEtapa:aCols , {TMP3->OP ,cImpress,TMP3->C2_PRODUTO,TMP3->B1_TIPO,TMP3->G2_OPERAC,TMP3->C2_QUANT,TMP3->QTD_FIRME,TMP3->RECURSO_PADRAO,TMP3->RECURSO_APT,;
		TMP3->SALDO,TMP3->EMPENHO,TMP3->ENTRADA_PREVISTA,TMP3->SALDO_DISPONIVEL,TMP3->QTD_PRODUZIDA,STOD(TMP3->DT_ULT_APONT),TMP3->STATUS_OP, .F.})
		TMP3->(DBSkip())
	End

	IF(LEN(oEtapa:aCols)>0)
		oEtapa:nAt:=1
		oEtapa:oBrowse:SetBlkBackColor({|| GETCLRETA(oEtapa:aCols,oEtapa:nAt)})
	EndIf

	oEtapa:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  09/04/20   บฑฑ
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

	Local bOk			:= {|| .T. }
	Local bCancel   	:= {|| oDlg:End() }
	Local aButtons		:= {}

	aAdd(aButtons,{ "LEGENDA", {||  U_VD331LEG() }  , "Legenda","Legenda" })

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331     บAutor  Willian Wamser    บ Data ณ  09/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Filtra os dados para a grade principal.  	              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED331Stru(nOpcao)
*********************************
	
	Local aItens 	:= {}
	Local cLegenda  :=""
	Local cImpress:="N"
	Local cCodRec:=""
	Local cCodProd:=""
	Local cCodImp:="0"

	Local cIptTxtOp:=""
	Local cQtd:=0
	Local cQtdP:=0
	
	cIptTQtd:=0
	cIptTQtdP:=0

	cCodImp:=SubStr(oComboImp:aItems[oComboImp:nAt],1,At("=",oComboImp:aItems[oComboImp:nAt])-1)

	If (oComboRec:nAt>0)
		
		cCodRec:=SubStr(oComboRec:aItems[oComboRec:nAt],1,At("=",oComboRec:aItems[oComboRec:nAt])-1)
	Else
		cCodRec:=" "
	EndIf

	cIptTxtOp:=alltrim(oIptTxtOp:cText)
	
	cCodProd:=alltrim(oIptTxtPd:cText)

	If nOpcao<>1   /// Refresh da tela
		If nOpcao==3
			Pergunte("VED331",.T.)
		Endif
		oMark:aCols:={}
	Endif

	cQuery := " SELECT "
	cQuery += "   OP, "
	cQuery += "   C2_PRODUTO, "
	cQuery += "   C2_UM, "
	cQuery += "   C2_EMISSAO, "
	cQuery += "   C2_DATRF, "
	cQuery += "   C2_QUJE, "
	cQuery += "   C2_DTPRO, "
	cQuery += "   C2_NOMCLI, "
	cQuery += "   C2_PEDV2, "
	cQuery += "   C2_SIT, "
	cQuery += "   G2_RECURSO, "
	cQuery += "   B1_EMIN, "
	//cQuery += "   B1_CODCART, "

	cQuery += "   CASE WHEN  B1_CODCART <> ' ' THEN B1_CODCART ELSE G2_MAT01 END AS B1_CODCART , "

	cQuery += "   H1_DESCRI, "
	cQuery += "   G2_OPERAC, "
	cQuery += "   B2_QATU, "
	cQuery += "   B2_QEMP, "
	cQuery += "   B2_RESERVA, "
	cQuery += "   B2_QPEDVEN, "
	cQuery += "   SUM(STATUS_PI) STATUS_PI, "
	cQuery += "	  C2_IMPRESS, "
	cQuery += "	  C2_QUANT, "
	cQuery += "	  C2_NUM, "
	cQuery += "   Z14_DATA, "
	cQuery += "   G2_CODIGO, "

	cQuery += "   (SELECT COUNT(G2_OPERAC) FROM SG2010 G2C WHERE G2C.D_E_L_E_T_ = ' ' AND  G2C.G2_PRODUTO = C2_PRODUTO AND G2C.G2_CODIGO = TAB.G2_CODIGO) AS QTD_OPERAC, "
    
	cQuery += "   (SELECT TOP 1  "
	//cQuery += "   	CASE WHEN  (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '01') <= SUM(C2_QUANT)  THEN 	'PROX. RECURSO '+(SELECT TOP 1 G2_RECURSO FROM SG2010 G2C WHERE G2C.D_E_L_E_T_ = ' ' AND  G2C.G2_PRODUTO = C2_PRODUTO AND G2C.G2_CODIGO = TAB.G2_CODIGO AND G2C.G2_OPERAC>TAB.G2_OPERAC) "
	//cQuery += "   ELSE G2_OPERAC "
	cQuery += "    	G2_OPERAC "
	//cQuery += "    END FROM SG2010 G2C WHERE G2C.D_E_L_E_T_ = ' ' AND  G2C.G2_PRODUTO = C2_PRODUTO AND G2C.G2_CODIGO = TAB.G2_CODIGO AND G2C.G2_OPERAC = TAB.G2_OPERAC ORDER BY G2_OPERAC) AS ETAPA, "
	cQuery += "    FROM SG2010 G2C WHERE G2C.D_E_L_E_T_ = ' ' AND  G2C.G2_PRODUTO = C2_PRODUTO AND G2C.G2_CODIGO = TAB.G2_CODIGO AND G2C.G2_OPERAC = TAB.G2_OPERAC ORDER BY G2_OPERAC) AS ETAPA, "
   	
	cQuery += "   (SELECT SUM(H6_QTDPROD) FROM SH6010 WHERE OP = H6_OP  AND H6_OPERAC = TAB.G2_OPERAC AND D_E_L_E_T_ = '' AND H6_FILIAL = '01') QTD_PROD, "

	cQuery += "   CASE "
	cQuery += "   	WHEN (B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) = 0 THEN 0 "
	cQuery += "   	WHEN B3_MEDIA = 0 THEN 0 "
	cQuery += "   ELSE COALESCE( "
	cQuery += "   	ROUND((((B2_QATU - B2_QPEDVEN - B2_RESERVA - B2_QEMP) / B3_MEDIA) * 30),0),0) "
	cQuery += "   END SALDO_30_DIAS,"

	cQuery += "   QTDE_FER_ALT, "
	cQuery += "   QTDE_OPERAC, "
	cQuery += "   (((B2_QATU-B2_QEMP)-B2_RESERVA)-B2_QPEDVEN) SALDO_DISP, "
	cQuery += "   G2_SETUP, "
	//cQuery += "   CONVERT(NVARCHAR, CONVERT(DATETIME,G2_SETUP/24), 108) AS TEMPO_SETUP, "
	cQuery += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(G2_SETUP AS VARCHAR(10)), '.', ','))) AS TEMPO_SETUP, "
	//cQuery += "   CONVERT(NVARCHAR, CONVERT(DATETIME,ROUND(((C2_QUANT-C2_QUJE)/((G2_LOTEPAD/G2_TEMPAD))),4)/24), 108) AS TEMPO_PROD, "
	cQuery += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(ROUND(((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD))),4) AS VARCHAR(10)),'.',','))) TEMPO_PROD,"
	cQuery += "   ROUND(((C2_QUANT-C2_QUJE)/((G2_LOTEPAD/G2_TEMPAD))),4) as TEMPO_PROD_DEC, "
	//cQuery += "   CONVERT(NVARCHAR,CONVERT(DATETIME,ROUND((((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD)))+G2_SETUP), 4) / 24),108) as TP_PROD_T, "
	cQuery += "   dbo.SECTOHR(dbo.HRDTOSEC(REPLACE(CAST(ROUND(((C2_QUANT - C2_QUJE) /((G2_LOTEPAD / G2_TEMPAD))),4) AS VARCHAR(10)),'.',',')) +"
	cQuery += "   dbo.HRDTOSEC(REPLACE(CAST(G2_SETUP AS VARCHAR(10)), '.', ','))) TP_PROD_T, "
	cQuery += "   B1_PE "
	cQuery += " FROM ( "
	cQuery += "       SELECT "
	cQuery += "         C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
	cQuery += "         C2_PRODUTO, "
	cQuery += "         C2_QUANT, "
	cQuery += "         C2_UM, "
	cQuery += "         C2_EMISSAO, "
	cQuery += "         C2_DATRF, "
	cQuery += "         C2_QUJE, "
	cQuery += "         C2_DTPRO, "
	cQuery += "         C2_NOMCLI, "
	cQuery += "         C2_PEDV2, "
	cQuery += "         C2_SIT, "
	cQuery += "         G2_RECURSO, "
	cQuery += "         SB1.B1_EMIN, "
	cQuery += "         SB1.B1_CODCART, "
	cQuery += "         H1_DESCRI, "
	cQuery += "         G2_OPERAC, "
	/*cQuery += "         SUM(SB2.B2_QATU ) B2_QATU, "
	cQuery += "         SUM(SB2.B2_QEMP )B2_QEMP, "
	cQuery += "         SUM(SB2.B2_RESERVA)B2_RESERVA, "
	cQuery += "         SUM(SB2.B2_QPEDVEN)B2_QPEDVEN, "*/
	cQuery += "         SB2.B2_QATU, "
	cQuery += "         SB2.B2_QEMP, "
	cQuery += "         SB2.B2_RESERVA, "
	cQuery += "         SB2.B2_QPEDVEN, "
	cQuery += "   		G2_CODIGO, "
	cQuery += "         G1_COMP, "
	cQuery += " 		G2_MAT01, "
	cQuery += "         G1_QUANT, "
	cQuery += "         CASE "
	cQuery += "           WHEN ((C2_QUANT-C2_QUJE) * G1_QUANT) > B2PI.B2_QATU THEN 0.99 "
	cQuery += "           ELSE 2 "
	cQuery += "         END STATUS_PI, "
	cQuery += "         B3_MEDIA, "
	cQuery += "			C2_IMPRESS, "
	cQuery += "			C2_NUM, "
	cQuery += "   		Z14_DATA, "
	
	cQuery += " 		(SELECT "
	cQuery += " 			COUNT(SZ5.Z5_COD) "
	cQuery += " 		 FROM "
	cQuery += " 			"+RetSqlName("SZ5")+" SZ5 "
	cQuery += " 		 WHERE "
	cQuery += " 			SZ5.Z5_COD = C2_PRODUTO "
	cQuery += "           	AND SZ5.D_E_L_E_T_ <> '*' ) QTDE_FER_ALT,  "

	cQuery += " 		(select count(SG2_QTDE.G2_CODIGO) from(SELECT "
	cQuery += " 		SG2.G2_CODIGO "
	cQuery += " 		FROM "+RetSqlName("SG2")+" SG2 "
	cQuery += " 		WHERE "
	cQuery += " 		SG2.D_E_L_E_T_ <> '*' "
	cQuery += " 		AND SG2.G2_FILIAL = '  ' "
	cQuery += " 		AND SG2.G2_PRODUTO =  C2_PRODUTO "
	cQuery += " 		AND SG2.G2_MSBLQL  <> 1 "
	cQuery += " 		GROUP BY "
	cQuery += " 		SG2.G2_CODIGO) as SG2_QTDE) AS QTDE_OPERAC, "
	cQuery += "   		G2_SETUP, "
	cQuery += "   		G2_LOTEPAD, "
	cQuery += "   		G2_TEMPAD, "
	cQuery += "   		SB1.B1_PE "
	
	cQuery += "       FROM "+RetSqlName("SC2")+" SC2 "
	cQuery += "         INNER JOIN "+RetSqlName("SG2")+" SG2 ON G2_FILIAL = ' ' "
	cQuery += "           AND G2_PRODUTO = C2_PRODUTO "
	cQuery += "           AND G2_CODIGO =( "
	cQuery += "             CASE "
	cQuery += "               WHEN C2_ROTEIRO = ' ' THEN '01' "
	cQuery += "               ELSE C2_ROTEIRO "
	cQuery += "             END "
	cQuery += "             ) "
	cQuery += "           AND SG2.D_E_L_E_T_ <> '*' "
	cQuery += "         INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL = '' "
	cQuery += "           AND B1_COD = C2_PRODUTO "
	//cQuery += "           AND C2_LOCAL = B1_LOCPAD "
	cQuery += "           AND SB1.D_E_L_E_T_ <> '*' "
	cQuery += "         INNER JOIN "+RetSqlName("SB2")+" SB2 ON B2_FILIAL = '01' "
	cQuery += "           AND B2_COD = C2_PRODUTO "
	cQuery += "           AND B2_LOCAL = B1_LOCPAD  "
	cQuery += "           AND SB2.D_E_L_E_T_ <> '*' "
	cQuery += "         INNER JOIN "+RetSqlName("SH1")+" SH1 ON H1_FILIAL = ' ' "
	cQuery += "           AND H1_CODIGO = G2_RECURSO "
	cQuery += "           AND SH1.D_E_L_E_T_ <> '*' "
	cQuery += "         INNER JOIN "+RetSqlName("SG1")+" G1 ON G1_COD = C2_PRODUTO "
	cQuery += "           AND C2_REVISAO BETWEEN G1_REVINI "
	cQuery += "           AND G1_REVFIM "
	cQuery += "           AND G1_FILIAL = ' ' "
	cQuery += "           AND G1.D_E_L_E_T_ = ' ' "

	cQuery+= "      LEFT JOIN "+RetSqlName("Z14")+ " Z14 ON "
    cQuery+= "          Z14.Z14_OP = SC2.C2_NUM+C2_ITEM+C2_SEQUEN "
    cQuery+= "          AND Z14.D_E_L_E_T_<>'*' "
    cQuery+= "          AND Z14.Z14_FILIAL = '"+xFilial("Z14")+"' "
    cQuery+= "          AND Z14.Z14_OPERAC = SG2.G2_OPERAC "

	cQuery += " 		LEFT OUTER JOIN "+RetSqlName("SD4")+" D4PI ON D4_COD = G1_COMP "
    cQuery += " 			AND D4PI.D_E_L_E_T_ = ' ' "
    cQuery += " 			AND D4PI.D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery += " 			AND D4_QUANT <> 0 "
	cQuery += " 			AND C2_NUM+C2_ITEM+C2_SEQUEN = D4_OP "

	cQuery += "         LEFT OUTER JOIN "+RetSqlName("SB1")+" B1PI ON B1PI.B1_COD = G1_COMP "
	cQuery += "           AND B1PI.B1_FILIAL = ' ' "
	cQuery += "           AND B1PI.D_E_L_E_T_ = ' ' "
	cQuery += "           AND B1PI.B1_TIPO NOT IN('MO', 'II') "
	cQuery += "         LEFT OUTER JOIN "+RetSqlName("SB2")+" B2PI ON B2PI.B2_COD = B1PI.B1_COD "
	cQuery += "           AND B1PI.B1_LOCPAD = B2PI.B2_LOCAL "
	cQuery += "           AND B2PI.D_E_L_E_T_ = ' ' "
	cQuery += "           AND B2PI.B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery += "         LEFT OUTER JOIN "+RetSqlName("SB3")+" SB3 ON B3_COD = C2_PRODUTO "
	cQuery += "           AND B3_FILIAL = '"+xFilial("SB3")+"' "
	cQuery += "           AND SB3.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE "
	cQuery += "   C2_FILIAL = '"+xFilial("SC2")+"' "
	cQuery += "   AND C2_DATRF = ' ' "
	//cQuery += "   AND D4PI.D4_COD IS NOT NULL "
	
	If (cCodProd=="")
		If (cIptTxtOp<>"")
		cQuery += "   AND C2_NUM + C2_ITEM + C2_SEQUEN BETWEEN '"+cIptTxtOp+"'  AND '"+cIptTxtOp+"' "	
		ElseIf (cIptTxtOp="")
		cQuery += "   AND C2_NUM + C2_ITEM + C2_SEQUEN BETWEEN '"+mv_par01+"'  AND '"+mv_par02+"' "
		EndIf
		
		If (cIptTxtOp=="")
			cQuery += "   AND C2_EMISSAO BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
			//cQuery += "   AND SC2.D_E_L_E_T_ <> '*' "

			If(cCodRec<>"" .And. val(cCodRec)>0)
				cQuery += "   AND H1_CODIGO BETWEEN '"+cCodRec+"' AND '"+cCodRec+"' "
			Else
				cQuery += "   AND H1_CODIGO BETWEEN '"+cCodRec+"' AND 'ZZZZZZ' "
			EndIf
		EndIf
	ElseIf (cCodProd<>"")
		cQuery += "   AND SC2.C2_PRODUTO = '"+cCodProd+"' "
	EndIf

	If cCodImp =="1" //Sim
		
		cQuery += "   AND C2_IMPRESS > 0 "
		
		ElseIF cCodImp =="2" //Nใo
		
			cQuery += "   AND C2_IMPRESS = 0 "
	
	EndIf
	cQuery += "   AND SC2.D_E_L_E_T_ <> '*' "
	cQuery += "   AND B1PI.B1_TIPO NOT IN('MO', 'II') "
	cQuery += " GROUP BY "
	cQuery += "   C2_NUM, "
	cQuery += "   C2_ITEM, "
	cQuery += "   C2_SEQUEN, "
	cQuery += "   C2_PRODUTO, "
	cQuery += "   C2_QUANT, "
	cQuery += "   C2_UM, "
	cQuery += "   C2_EMISSAO, "
	cQuery += "   C2_DATRF, "
	cQuery += "   C2_QUJE, "
	cQuery += "   C2_DTPRO, "
	cQuery += "   C2_NOMCLI, "
	cQuery += "   C2_PEDV2, "
	cQuery += "   C2_SIT, "
	cQuery += "   G2_RECURSO, "
	cQuery += "   SB1.B1_EMIN, "
	cQuery += "   SB1.B1_CODCART, "
	cQuery += "   H1_DESCRI, "
	cQuery += "   G2_OPERAC, "
	cQuery += "   G1_COMP, "
	cQuery += "   G1_QUANT, "
	cQuery += "   B2PI.B2_QATU, "
	cQuery += "   B3_MEDIA,"
	cQuery += "   C2_IMPRESS, "
	cQuery += "   G2_SETUP, "
	cQuery += "   G2_LOTEPAD, "
	cQuery += "   G2_TEMPAD, "
	cQuery += "   Z14_DATA, "
	cQuery += "   SB2.B2_QPEDVEN, "
    cQuery += "   SB2.B2_QATU, "
	cQuery += "   SB2.B2_QEMP, "
	cQuery += "   SB2.B2_RESERVA, "
	cQuery += "   G2_CODIGO, "
	cQuery += "   G2_MAT01, "
	cQuery += "   SB1.B1_PE "
	cQuery += " ) AS TAB "
	cQuery += " GROUP BY "
	cQuery += " 	C2_NUM, "
	cQuery += " 	OP, "
	cQuery += " 	C2_PRODUTO, "
	cQuery += " 	C2_QUANT, "
	cQuery += " 	C2_UM, "
	cQuery += " 	C2_EMISSAO, "
	cQuery += " 	C2_DATRF, "
	cQuery += " 	C2_QUJE, "
	cQuery += " 	C2_DTPRO, "
	cQuery += " 	C2_NOMCLI, "
	cQuery += " 	C2_PEDV2, "
	cQuery += " 	C2_SIT, "
	cQuery += " 	G2_RECURSO, "
	cQuery += " 	B1_EMIN, "
	cQuery += " 	B1_CODCART, "
	cQuery += " 	H1_DESCRI, "
	cQuery += " 	G2_OPERAC, "
	cQuery += " 	B2_QATU, "
	cQuery += " 	B2_QEMP, "
	cQuery += " 	B2_RESERVA, "
	cQuery += " 	B2_QPEDVEN, "
	cQuery += " 	B3_MEDIA, "
	cQuery += " 	C2_IMPRESS, "
	cQuery += " 	QTDE_FER_ALT, "
	cQuery += " 	QTDE_OPERAC, "
	cQuery += "   	G2_SETUP, "
	cQuery += "   	G2_LOTEPAD, "
	cQuery += "   	G2_TEMPAD, "
	cQuery += "   	Z14_DATA, "
	cQuery += "	    G2_CODIGO, "
	cQuery += "   	G2_MAT01, "
	cQuery += "   	B1_PE "
	cQuery += " ORDER BY " 
	cQuery += " 	SALDO_30_DIAS,OP "
	/*cQuery += " 	G2_RECURSO ASC, "
	cQuery += " 	(B2_QATU - B2_QEMP - B2_RESERVA - B2_QPEDVEN), "
	cQuery += " 	C2_DTPRO ASC, "
	cQuery += " 	C2_NOMCLI ASC "*/
	
	If Select("TMP2") <> 0
		TMP2->(dbCloseArea())
	End

//	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

  	//cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "TMP2"

	While TMP2->(!Eof())
		
		If Empty(TMP2->C2_IMPRESS) .OR. (cValToChar(TMP2->C2_IMPRESS)="") .OR.(TMP2->C2_IMPRESS=0)
			cImpress:="N"
		Else
			cImpress:="I"
		Endif

		If(fConsOPZ14(TMP2->OP))
			cLegenda:="BR_AMARELO"
			ElseIf(TMP2->STATUS_PI%2=0)
				cLegenda:="BR_VERDE"
				ElseIF(TMP2->STATUS_PI%2<>0)
					cLegenda:="BR_VERMELHO"
		EndIf

		if(TMP2->QTD_OPERAC>1)
			cLegenda:="BR_AZUL"
		EndIf

		If((TMP2->QTD_PROD>=TMP2->C2_QUANT) .AND. (TMP2->QTD_OPERAC>1))
			cLegenda:="BR_VIOLETA"
		EndIf

		//Somo campo de quantidade e quantidade produzida
		cQtd+=TMP2->C2_QUANT
		cQtdP+=TMP2->C2_QUJE
		
		//aadd(aItens,{"LBNO",cLegenda,TMP2->Z08_SEQ,TMP2->Z08_COD,If(lTemZ05,"F","")+If(lTemAlt,"R",""),SUBS(TMP2->B1_DESC,1,20) ,TMP2->Z08_QUANT, TMP2->TR_SALDO, TMP2->TR_DISP, TMP2->TR_SALDO01 , TMP2->TR_DISP01 ,cRecurso,cDescRec,TMP2->Z08_PVGERA,TMP2->Z08_OPDEST, If(!Empty(TMP2->Z08_PVGERA),SA1->A1_NOME,""),TMP2->Z08_OP ,TMP2->Z08_DATA ,TMP2->REG,SG2->(Recno()) ,.F.})
		aadd(aItens,{"LBNO",cLegenda,STOD(TMP2->Z14_DATA) ,cImpress,TMP2->QTD_OPERAC, TMP2->ETAPA,TMP2->QTD_PROD,TMP2->OP,TMP2->C2_PRODUTO,TMP2->C2_UM,TMP2->C2_QUANT,TMP2->C2_QUJE,TMP2->B1_CODCART,TMP2->B2_QATU,TMP2->SALDO_DISP,TMP2->SALDO_30_DIAS,TMP2->B1_PE,cValToChar(TMP2->TP_PROD_T),TMP2->C2_SIT,STOD(TMP2->C2_DTPRO),TMP2->C2_NOMCLI,TMP2->QTDE_FER_ALT,TMP2->QTDE_OPERAC,TMP2->G2_OPERAC,STOD(TMP2->C2_EMISSAO),STOD(TMP2->C2_DATRF), TMP2->C2_PEDV2, TMP2->G2_RECURSO,TMP2->H1_DESCRI,TMP2->B1_EMIN,TMP2->B2_QEMP,TMP2->B2_RESERVA,TMP2->B2_QPEDVEN,TMP2->C2_NUM,.F.})
			
		TMP2->(Dbskip())
		
	End

	//atualizo variaveis dos campos de totais da tela
	cIptTQtd:=TRANSFORM(cQtd, "@E 9,999,999.99") 
	cIptTQtdP:=TRANSFORM(cQtdP,"@E 9,999,999.99") 
	//dou refresh nos campos da tela de totais
	oIptTQtd:CtrlRefresh()
	oIptTQtdP:CtrlRefresh()

	If(nColMrkOrd>0)
		aItens:=aSort( aItens,,,{|x,y| x[nColMrkOrd] < y[nColMrkOrd]})
	 	//oMark:setArray(aArray)
	EndIf

	If nOpcao<>1   /// Refresh da tela
		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331     บAutor  Willian Wamser    บ Data ณ  29/04/20 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para verificar se determinada OP esta 		  บฑฑ
ฑฑบ          ณ presente na tabela Z14010 como nใo deletada.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsOPZ14 (cOp)

	Local cQryZ14:=""
	Local lAchou:=.F.
	
	cQryZ14+=" SELECT "
	cQryZ14+=" 	Z14_OP "
	cQryZ14+=" FROM "
	cQryZ14+=" 	"+RetSqlName("Z14")+ " "
	cQryZ14+=" WHERE "
	/*cQryZ14+=" 	Z14_DATA='"+cData+"' "
	cQryZ14+=" 	AND "
	cQryZ14+=" 	Z14_RECURS='"+cRecurso+"' "
	cQryZ14+=" 	AND "*/
	cQryZ14+=" 	Z14_OP ='"+cOp+"' "
	cQryZ14+=" 	AND "
	cQryZ14+=" 	D_E_L_E_T_<>'*' "
	cQryZ14+=" 	AND "
	cQryZ14+=" 	Z14_FILIAL = '"+xFilial("Z14")+"' "
	/*cQryZ14+=" ORDER BY "
	cQryZ14+=" 	Z14_SEQUEN "*/

	If Select("QRYZ14") <> 0
		QRYZ14->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQryZ14),"QRYZ14",.T.,.F.)

	If(QRYZ14->(!Eof()))
		lAchou:=.T.
	EndIf

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331     บAutor  Willian Wamser    บ Data ณ  09/04/20 	  บฑฑ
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
	
	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	
	If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
	EndIf

	fAltHrsPro()
	
	oMark:oBrowse:Refresh()
	oDlg:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331     บAutor  Willian Wamser    บ Data ณ  09/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpc)
*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	If nOpc == 0

		/*"LBNO",cLegenda,cImpress,TMP2->OP,TMP2->C2_PRODUTO,TMP2->C2_UM,TMP2->C2_QUANT,TMP2->C2_QUJE,TMP2->B2_QATU,TMP2->SALDO_30_DIAS,TMP2->C2_SIT,STOD(TMP2->C2_DTPRO),TMP2->C2_NOMCLI,TMP2->QTDE_FER_ALT,TMP2->QTDE_OPERAC,
		TMP2->G2_OPERAC,STOD(TMP2->C2_EMISSAO),STOD(TMP2->C2_DATRF), TMP2->C2_PEDV2, TMP2->G2_RECURSO,TMP2->B1_EMIN,TMP2->B1_CODCART,TMP2->H1_DESCRI,TMP2->B2_QEMP,TMP2->B2_RESERVA,TMP2->B2_QPEDVEN,TMP2->C2_NUM,.F.*/

		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})
		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

		SX3->(dbSeek("Z14_DATA"))
		Aadd(aHdr,{"Dt. Prog." , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr, {"IMP","IMPRESSO","",1,0,".F.","","C","","","","","",""})

		Aadd(aHdr,{"Qtd. Oper." , "QTD_OPER" , "", 10 , 2,"",.F.,"","","","" ,"","","","V"})

		Aadd(aHdr, {"Etapa","ETAPA","",20,0,".F.","","C","","","","","",""})
		
		Aadd(aHdr,{"Qtd. Prod." , "QTD_PROD" , "@E 9,999,999.99", 10 , 2,"",.F.,"","","","" ,"","","","V"})
						
		Aadd(aHdr,{"OP","OP", "" , 11 , 0,"",.F.,"","C","","" ,"","","",""})

		SX3->(dbSeek("C2_PRODUTO"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("C2_UM"))
		Aadd(aHdr,{"Un. M." , SX3->X3_CAMPO , "" , 2 , 0,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("C2_QUANT"))
		Aadd(aHdr,{"Qtd." , SX3->X3_CAMPO ,"@E 9,999,999.99" ,10  , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_QUJE"))
		Aadd(aHdr,{"Qtd. P." , SX3->X3_CAMPO ,"@E 9,999,999.99" , 10  , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("B1_CODCART"))
		Aadd(aHdr,{"Mat. Prima" , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B2_QATU"))
		Aadd(aHdr,{"Sld. Atual" , SX3->X3_CAMPO , "@E 9,999,999.99" , 10 ,2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Sld. Disp." , "SALDO_DISP" , "@E 9,999,999.99", 10 , 2,"",.F.,"","","","" ,"","","","V"})

		Aadd(aHdr,{"Sld. 30 Dias","SALDO_30_DIAS", "@E 9,999,999.99" , 10 , 2,"",.F.,"","","","" ,"","","","V"})
		
		SX3->(dbSeek("B1_PE"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Setup + Prod.","TP_PROD_T", "" , 8 , 0,"",.F.,"","","","" ,"","","","V"})

		SX3->(dbSeek("C2_SIT"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("C2_DTPRO"))
		Aadd(aHdr,{"Dt. Prod." , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_NOMCLI"))
		Aadd(aHdr,{"Nome Cliente" , SX3->X3_CAMPO , SX3->X3_PICTURE , 25 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Fer. Alt.","FERRAMENTA", "" , 3 , 0,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Roteiro","OPERACAO", "" , 3 , 0,"",.F.,"","","","" ,"","","",""})

		SX3->(dbSeek("G2_OPERAC"))
		Aadd(aHdr,{"Oper." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_EMISSAO"))
		Aadd(aHdr,{"Dt. Emis." , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_DATRF"))
		Aadd(aHdr,{"Dt. R. Fim" , SX3->X3_CAMPO , SX3->X3_PICTURE , 8 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_PEDV2"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("G2_RECURSO"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , "" , 7 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
		SX3->(dbSeek("H1_DESCRI"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 15 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B1_EMIN"))
		Aadd(aHdr,{"Ponto Ped." , SX3->X3_CAMPO ,"@E 9,999,999.99" , 6 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B2_QEMP"))
		Aadd(aHdr,{"Qtd. Emp." , SX3->X3_CAMPO , "@E 9,999,999.99" , 8 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B2_RESERVA"))
		Aadd(aHdr,{"Qtd. Res." , SX3->X3_CAMPO , "@E 9,999,999.99" ,8 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B2_QPEDVEN"))
		Aadd(aHdr,{"Qtd. P. Ven." , SX3->X3_CAMPO , "@E 9,999,999.99" , 8 , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		//Aadd(aHdr, {"Rot.Alt.","TR_ALT","@!",1,0,".F.","","C","","V","","","","V"})

		//Aadd(aHdr,{"Registro" , "RECNO" , "" , 10 , 0,"","","N","","","" ,"","","V",""})

		//Aadd(aHdr,{"Registro SG2" , "RECSG2" , "" , 10 , 0,"","","N","","","" ,"","","V",""})

	EndIf
	
	If nOpc == 1
		//OP, QTD_OP ,QTD_PRODUZIDA, G1_COMP, TIPO_PI, SALDO_PI, SALDO_EMPENHO, AS SALDO_ATUAL  
	
		//SX3->(dbSeek("OP"))
		Aadd(aHdr,{"OP","OP", "" , 11 , 0,"",.F.,"","","","" ,"","","",""})
				
		//Aadd(aHdr,{"Qtde. OP","QTD_OP", "" , 15 , 2,"",.F.,"","","","" ,"","","","V"})
		//Aadd(aHdr,{"Qtde. Prod.","QTD_PRODUZIDA", "@E 9,999,999.999999" , 15 , 2,"",.F.,"","","","" ,"","","","V"})

		SX3->(dbSeek("G1_COMP"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("B1_TIPO"))
		Aadd(aHdr,{"Tipo", "TIPO_PI" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		SX3->(dbSeek("B1_GRUPO"))
		Aadd(aHdr,{"Grupo", "GRUPO_PI" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B2_QATU"))
		Aadd(aHdr,{"Qtd. Saldo", "SALDO_PI" , "@E 9,999,999.99" , SX3->X3_TAMANHO , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Sld. Emp." , "SALDO_EMPENHO" , "@E 9,999,999.99", 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Sld. Atual" , "SALDO_ATUAL" , "@E 9,999,999.99", 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Status" , "STATUS_PI" , "", 9 , 0,"",.F.,"","","","" ,"","","",""})

	EndIf

	If nOpc == 2
		
		/*OP , C2_PRODUTO, B1_TIPO, G2_OPERAC, C2_QUANT,  QTD_FIRME, RECURSO_PADRAO,  RECURSO_APT,SALDO,EMPENHO, ENTRADA_PREVISTA,
		SALDO_DISPONIVEL, QTD_PRODUZIDA,  DT_ULT_APONT, STATUS_OP*/

		SX3->(dbSeek("OP"))
		Aadd(aHdr,{"OP","OP", "" , 11 , 0,"",.F.,"","","","" ,"","","","V"})

		Aadd(aHdr, {"IMP","IMPRESSO","",1,0,".F.","","C","","","","","",""})

		SX3->(dbSeek("C2_PRODUTO"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("B1_TIPO"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("G2_OPERAC"))
		Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("C2_QUANT"))
		Aadd(aHdr,{"Qtd." , SX3->X3_CAMPO , "@E 9,999,999.99" , SX3->X3_TAMANHO , 2,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		
		Aadd(aHdr,{"Qtd. Firme.","QTD_FIRME", "@E 9,999,999.99" , 15 , 2,"",.F.,"","","","" ,"","","",""})
				
		Aadd(aHdr,{"Recurso Padrao","RECURSO_PADRAO", "" , 11 , 0,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Recurso Apt.","RECURSO_APT", "" , 11 , 0,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Qtd. Saldo.","SALDO", "@E 9,999,999.99" , 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Qtd. Empenho.","EMPENHO", "@E 9,999,999.99" , 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Qtd. Prevista","ENTRADA_PREVISTA", "@E 9,999,999.99" , 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Sld. Disp." , "SALDO_DISPONIVEL" , "@E 9,999,999.99", 15 , 2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Qtd. Produzida" , "QTD_PRODUZIDA" , "@E 9,999,999.99", 15 ,2,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Dt. Ult. Apt.","DT_ULT_APONT", "" , 11 , 0,"",.F.,"","","","" ,"","","",""})
		
		Aadd(aHdr,{"Status OP","RECURSO_PADRAO", "" , 20 , 0,"",.F.,"","","","" ,"","","",""})

	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ 		09/04/20  บฑฑ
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
Local aArea := GetArea()                                                                        
Local aHelpPor:={}
Local aHelpEng:={}
Local aHelpSpa:={}

aadd(aHelpEng,"");aadd(aHelpEng,"")
aadd(aHelpSpa,"");aadd(aHelpSpa,"")

aHelpPor:={}; aadd(aHelpPor,"Ordem de produ็ใo inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"01","OP Inicial"		,"","","mv_ch1","C",15,0,1,"G","",/*"SC2"*/,"","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Ordem de produ็ใo final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"02","OP Final"			,"","","mv_ch2","C",15,0,1,"G","",/*"SC2"*/,"","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Data de emissใo inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"03","Emissใo Inicial"	,"","","mv_ch3","D",8,0,1,"G","",/*"SC2"*/,"","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Data de emissใo final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"04","Emissใo Final"	,"","","mv_ch4","D",8,0,1,"G","",/*"SC2"*/,"","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

/*aHelpPor:={}; aadd(aHelpPor,"Recurso inicial");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"05","Recurso Inicial"		,"","","mv_ch5","C",15,0,1,"G","","SH1"	,"","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}; aadd(aHelpPor,"Recurso final");aadd(aHelpPor,"")
U_XPutSx1(cPerg,"06","Recurso Final"			,"","","mv_ch6","C",15,0,1,"G","","SH1"	,"","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)*/

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  09/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD331LEG
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("OP concluํda")})
aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("OP nใo concluํda")})
aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("OP jแ inclusa na programa็ใo")})
aAdd(aSituacoes,{"BR_AZUL"  	,OemToAnsi("OP com mais de uma etapa")})
aAdd(aSituacoes,{"BR_VIOLETA"  	,OemToAnsi("OP aguardando ser produzida")})

BrwLegenda("Acompanhamento de Produ็ใo","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  24/04/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function LAGPROG()
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("OP gravada na programa็ใo")})
aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("OP nใo gravada na programa็ใo")})

BrwLegenda("Legenda - Status do registro","Legenda",aSituacoes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  30/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function LAGPROG2()
*********************
Local aSituacoes := {}

aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("OP aguardando produ็ใo.")})
aAdd(aSituacoes,{"BR_AMARELO"   	,OemToAnsi("OP em produ็ใo.")})
//aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("OP encerrada.")})

BrwLegenda("Legenda - Status da OP","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331    บAutor  Willian Wamser    บ Data ณ  13/04/20	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pela impressใo das OP's                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD331Imp(nOpIni,nOpFim,dDataIni,dDataFim,cRecIni,cRecFim)
**************************

	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosOPDEST:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OP"})
	//Local nPosRec:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "G2_RECURSO"})
	Local c
	Local nPosOpEtp:= aScan(oEtapa:aHeader,{|x| AllTrim(x[2]) == "OP"})
	//Local nPosRecEtp:= aScan(oEtapa:aHeader,{|x| AllTrim(x[2]) == "RECURSO_PADRAO"})

	//Private aVD331REC:={}
	Private aVD171OPS:={}
	Private lVD331OpIm:=.T.

	For c:=1 to len(oMark:aCols)
		If oMark:aCols[c][nPosFLAG] == "LBOK".and.!Empty(oMark:aCols[c][nPosOPDEST])
			aadd(aVD171OPS,xFilial("SC2")+oMark:aCols[c][nPosOPDEST])
			//aadd(aVD331REC,{xFilial("SC2")+oMark:aCols[c][nPosOPDEST],oMark:aCols[c][nPosRec]})
		Endif
	Next c
	If ((len(aVD171OPS)=0) .and. (oEtapa:Nat>0))
		aadd(aVD171OPS,xFilial("SC2")+oEtapa:aCols[oEtapa:Nat][nPosOpEtp])
		//aadd(aVD331REC,{xFilial("SC2")+oEtapa:aCols[oEtapa:Nat][nPosOpEtp],oEtapa:aCols[oEtapa:Nat][nPosRecEtp]})
	EndIf

	If len(aVD171OPS)>0
		asort(aVD171OPS)
		U_VED114B()
		mv_par01:=nOpIni
		mv_par02:=nOpFim
		mv_par03:=dDataIni
		mv_par04:=dDataFim
		mv_par05:=cRecIni
		mv_par06:=cRecFim

		VED331Stru(2)
	Endif

Return
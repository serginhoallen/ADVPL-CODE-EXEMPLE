#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  05/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de cadastro de horas disponiveis por recurso diario.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED380()
	********************
	Local aHdrItem:={}
	//Local cPerg:="VED380"

	Private oDlg
	Private oMarkItem
	Private aColsItem:={}
	Private lReadOnly:=.T.

	Private cIptRecurs:=Space(6)
	Private cIptDesRec:=Space(30)
	Private cIptRecurF:=Space(6)
	Private cIptDesReF:=Space(30)
	Private cIptDtInic:=date()//Space(8)
	Private cIptDtFina:=date()//Space(8)
	Private cIptHoras:=Space(5)//Space(8)
	Private cCbxDiaSem:="0"
	Private cCbxDiaSef:="0"

	cIptRecurs:='000001'
	cIptRecurF:='000001'

	//fAjusSX1(cPerg)

	//If Pergunte(cPerg,.T.)

		aadd(aColsItem,{"LBNO",,,,,,,,.F.})

		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Horas diแrias do recurso"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.

		//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,60,,)
		oPnlCab:Align := CONTROL_ALIGN_TOP

		oPnlCorpo := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,500,,)
		oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
		oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

		aHdrItem := fHeader()

		DbSelectArea("Z30")

		//oPnlCab

		//linha 1
		oIptRecurs:= TGet():New(05,05,bSetGet(cIptRecurs),oPnlCab,50,14,,,,,,,,.T.,,,{||.T.},,,{||fcgnRecurs()},.F.,,"SH1",,,,,,,,'Rec. Inicial',1)
		oIptDesRec:= TGet():New(05,57,bSetGet(cIptDesRec),oPnlCab,180,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Recurso',1)
		oIptRecurF:= TGet():New(05,239,bSetGet(cIptRecurF),oPnlCab,50,14,,,,,,,,.T.,,,{||.T.},,,{||fcgnRecurF()},.F.,,"SH1",,,,,,,,'Rec. Final',1)
		oIptDesReF:= TGet():New(05,291,bSetGet(cIptDesReF),oPnlCab,180,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Recurso',1)
		
		oCbxDiaSem:= TComboBox():New(05,473,bSetGet(cCbxDiaSem), {"","1=Domingo","2=Segunda-Feira","3=Ter็a-Feira","4=Quarta-Feira","5=Quinta-Feira","6=Sexta-Feira","7=Sแbado"} ,70,20,oPnlCab,,{|| fCgnDiaSem()},,,,.T.,,,,,,,,,,'Dia Semana De',1)
		oCbxDiaSeF:= TComboBox():New(05,545,bSetGet(cCbxDiaSef), {"","1=Domingo","2=Segunda-Feira","3=Ter็a-Feira","4=Quarta-Feira","5=Quinta-Feira","6=Sexta-Feira","7=Sแbado"} ,70,20,oPnlCab,,{|| fCgnDiaSef()},,,,.T.,,,,,,,,,,'Dia Semana At้',1)
		
		//linha 2
		oIptDtInic:= TGet():New(35,05,bSetGet(cIptDtInic),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,{||fCgnDtIni()},.F.,,,,,,,,,,'Dt. Inicial',1)
		oIptDtFina:= TGet():New(35,67,bSetGet(cIptDtFina),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,{||fCgnDtFin()},.F.,,,,,,,,,,'Dt. Final',1)
		oIptHoras:= TGet():New(35,129,bSetGet(cIptHoras),oPnlCab,60,14,,,,,,,,.T.,,,{||.T.},,,,.F.,,,,,,,,,,'Horas',1)
		oBotGravar:= TButton():New(42,191,"&Alterar Dados",oPnlCab,{||fBtnAltDad()},55,16,,,,.T.)

		//oPnlCorpo

		//Grade itens

		oMarkItem :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z30_DATA','Z30_RECURS','Z30_HORAS'},,,,,,oPnlCorpo,aHdrItem,aColsItem)
		//oMarkItem:oBrowse:blDblClick := {|| fDbClkItem()}
		oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oMarkItem:oBrowse:bHeaderClick := {|oMarkItem,nCol| fOrdoMrk(nCol)}
		fgetDadSQL(0)

		fcgnRecurs()
		fcgnRecurF()

		//oPnlRodape
		oBotAtuali:= TButton():New(01,05,"&Atualizar Grade"     ,oPnlRodape,{||fbtnAtuali()},55,16,,,,.T.)
		//oBotAnali := TButton():New(01,63,"&Atualiza Parametros"	,oPnlRodape,{||fgetDadSQL(1)}	,55,16,,,,.T.)
		//oBotMarDes:= TButton():New(01,63,"&Marca/Desmarca"      ,oPnlRodape,{||fbtnMarDes()},55,16,,,,.T.)
		
		oBotPesq  := TButton():New(01,63,"&Pesq. Registro"	,oPnlRodape,{||fPesqProj()},55,16,,,,.T.)
		oBotAltQtd:= TButton():New(01,120,"&Imp. Calendแrio"	,oPnlRodape,{||fbtnImpCal()},55,16,,,,.T.)
		oBotGravar:= TButton():New(01,177,"&Gravar"	            ,oPnlRodape,{||MsgRun("Aguarde, salvando as altera็๕es..",,{|| fBtnGravar()})},55,16,,,,.T.)
		
		/*oBotPesq  := TButton():New(01,120,"&Pesq. Registro"	,oPnlRodape,{||fPesqProj()},55,16,,,,.T.)
		oBotAltQtd:= TButton():New(01,177,"&Imp. Calendแrio"	,oPnlRodape,{||fbtnImpCal()},55,16,,,,.T.)
		oBotGravar:= TButton():New(01,234,"&Gravar"	            ,oPnlRodape,{||MsgRun("Aguarde, salvando as altera็๕es..",,{|| fBtnGravar()})},55,16,,,,.T.)*/

		Activate msDialog oDlg Centered

	//EndIf

Return

Static Function fCgnDtIni()

	MsgRun("Aguarde, atualizando a grade..",,{|| fgetDadSQL(0)})

Return

Static Function fCgnDtFin()

	MsgRun("Aguarde, atualizando a grade..",,{|| fgetDadSQL(0)})

Return

Static Function fCgnDiaSem()

	MsgRun("Aguarde, atualizando a grade..",,{|| fgetDadSQL(0)})

Return

Static Function fCgnDiaSef()

	MsgRun("Aguarde, atualizando a grade..",,{|| fgetDadSQL(0)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  06/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar os campos de filtro    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAltDad()

	If(cIptRecurs=='' .OR. empty(cIptRecurs))
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo recurso nใo pode estar vazio. Por favor, verifique.",{"Ok"})
		oIptRecurs:SetFocus()
		Return
	ElseIf(cIptRecurF=='' .OR. empty(cIptRecurF))
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo recurso nใo pode estar vazio. Por favor, verifique.",{"Ok"})
		oIptRecurF:SetFocus()
		Return
	Elseif(empty(cIptDtInic))
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo data inicial nใo pode estar vazio. Por favor, verifique.",{"Ok"})
		oIptDtInic:SetFocus()
		Return
	ElseIf(empty(cIptDtFina))
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo data final nใo pode estar vazio. Por favor, verifique.",{"Ok"})
		oIptDtFina:SetFocus()
		Return
	ElseIf(cIptDtInic>cIptDtFina)
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo data inicial nใo pode ter uma data maior que o campo data final. Por favor, verifique.",{"Ok"})
		oIptDtInic:SetFocus()
		Return
	ElseIf(cIptHoras=='' .OR. empty(cIptHoras))
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo hora nใo pode estar vazio. Por favor, verifique.",{"Ok"})
		oIptHoras:SetFocus()
		Return
	ElseIf(AT(".", cIptHoras )==0)
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo hora nใo tem '.' como separador. Por favor, verifique.",{"Ok"})
		oIptHoras:SetFocus()
		Return
	ElseIf(Len(AllTrim(cIptHoras))<>5)
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo hora tem que ter 5 caracteres. Por favor, verifique.",{"Ok"})
		oIptHoras:SetFocus()
		Return
	ElseIf(Val(cIptHoras)>24)
		Aviso("Alterar Dados - Horas diแrias do recurso","O campo hora nใo pode ser maior que 24 horas. Por favor, verifique.",{"Ok"})
		oIptHoras:SetFocus()
		Return
	Else
		If(Aviso("Alterar Dados - Horas diแrias do recurso","Deseja realmente alterar os registros?",{"Sim","Nao"})=1)
			fAlteraZ30()
			Aviso("Alterar Dados - Horas diแrias do recurso","Altera็ใo realizada com sucesso!",{"Ok"})
			fgetDadSQL(0)
		Else
			Aviso("Alterar Dados - Horas diแrias do recurso","Opera็ใo abortada.",{"Ok"})
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  06/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por fazer o update de altera็ใo na Z30. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAlteraZ30()

	Local cqueryDel:=""
	Local nStatusDel:=0

	cqueryDel+=" UPDATE "
	cqueryDel+=" "+RetSqlName("Z30")+" "
	cqueryDel+=" SET "
	cqueryDel+=" Z30_HORAS = '"+cIptHoras+"', "
	cqueryDel+=" Z30_DTALTE ='"+DTOS(Date())+"', "
	cqueryDel+=" Z30_HRALTE='"+Time()+"', "
	cqueryDel+=" Z30_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cqueryDel+=" WHERE "
	cqueryDel+=" Z30_DATA BETWEEN '"+dtos(cIptDtInic)+"' AND '"+dtos(cIptDtFina)+"' "
	cqueryDel+=" AND "
	cqueryDel+=" Z30_RECURS BETWEEN '"+cIptRecurs+"' AND '"+cIptRecurF+"'"
	cqueryDel+=" AND "
	cqueryDel+=" D_E_L_E_T_<>'*' "
	cqueryDel+=" AND "
	cqueryDel+=" Z30_FILIAL='"+xFilial("Z30")+"' "

	If(cCbxDiaSem<>''.and.cCbxDiaSef<>'')
		cqueryDel+="   AND "
		cqueryDel+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1)) BETWEEN '"+cCbxDiaSem+"' AND '"+cCbxDiaSef+"' "
	ElseIf(cCbxDiaSem<>''.and.cCbxDiaSef=='')
		cqueryDel+="   AND "
		cqueryDel+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1)) = '"+cCbxDiaSem+"' "
	EndIf

	/*If(cCbxDiaSem<>'')
		cqueryDel+="   AND "
		cqueryDel+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1))='"+cCbxDiaSem+"' "
	EndIf*/

	nStatusDel := TCSqlExec(cqueryDel)

	if (nStatusDel < 0)
		conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  06/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oIptRecurs.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgnRecurs()
	DBSelectArea("SH1")
	DbSetOrder(1)
	DBSeek(xFilial("SH1")+cIptRecurs)
	cIptDesRec:= SH1->H1_DESCRI
	DBCloseArea("SH1")
	fgetDadSQL(0)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  13/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oIptRecurs.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgnRecurF()
	DBSelectArea("SH1")
	DbSetOrder(1)
	DBSeek(xFilial("SH1")+cIptRecurF)
	cIptDesReF:= SH1->H1_DESCRI
	DBCloseArea("SH1")
	fgetDadSQL(0)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380      บAutor  Willian Wamser    บ Data ณ  06/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oMarkItem.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdoMrk(nCol)

	//nPosOk:=gdFieldPos("OK" ,oMarkItem:aHeader)
	nPosData:=gdFieldPos("Z30_DATA" ,oMarkItem:aHeader)
	nPosRecurs:=gdFieldPos("Z30_RECURS" ,oMarkItem:aHeader)
	nPosHoras:=gdFieldPos("Z30_HORAS" ,oMarkItem:aHeader)
	nPosRecno:=gdFieldPos("RECNO" ,oMarkItem:aHeader)

 	/*If(nCol=nPosOk).or.(nCol=nPosStatus)
		Alert("Nใo ้ possivel ordenar por esta coluna.")
ElseIf(nCol=nPosSeq).or.(nCol=nPosOp) /*.or. (nCol=nPosQuant) .or.(nCol=nPosSldDis).or.(nCol=nPosSld30)*/
	//	aArray:=aSort( oMarkItem:aCols,,,{|x,y| val(StrTran(StrTran(cvaltochar(x[nCol]),".",""),",",".")) < val(StrTran(StrTran(cvaltochar(y[nCol]),".",""),",","."))})
	//	oMarkItem:setArray(aArray)
 	//	oMarkItem:oBrowse:Refresh()
	//Else
		aArray:=aSort( oMarkItem:aCols,,,{|x,y| x[nCol] < y[nCol]})
		oMarkItem:setArray(aArray)
 		oMarkItem:oBrowse:Refresh()
	//EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380    บAutor  ณWillian Wamser    บ Data ณ  29/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnImpCal()
	U_VED380A()
	fgetDadSQL(0)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380    บAutor  ณWillian Wamser    บ Data ณ  29/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProj()
	**************************
	Local cPesquisa := Space(200)
	Local nPosData :=gdFieldPos("Z30_DATA" , oMarkItem:aHeader)
	Local nPosRecurs :=gdFieldPos("Z30_RECURS" , oMarkItem:aHeader)

	Local aOpc 		:= {"1 - Data","2 - Dia da Semana","3 - Recurso","4 - Desc. Recurso"} //colocado na desc componente o c๓digo 3 para ser usada na fun็ใo de procura "U_PsqArray"
	Local cCombo    := space(1)
	Local nPos		:=0

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

	If cPesquisa != " "
		If(cTmp=="1")

			nPos := aScan(oMarkItem:aCols , {|x| x[nPosData] = CTOD(cPesquisa)})
			//nPos := aScan(oMarkItem:aCols , {|x| Upper(AllTrim(dtos(x[nPosData]))) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="2")

			nPos:=U_PsqArray(oMarkItem:aCols,VAL(cTmp),AllTrim(cPesquisa))

		ElseIf(cTmp=="3")

			nPos := aScan(oMarkItem:aCols , {|x| Upper(AllTrim(x[nPosRecurs])) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="4")

			nPos:=U_PsqArray(oMarkItem:aCols,VAL(cTmp),AllTrim(cPesquisa))
				
		EndIf

		If nPos<>0
			oMarkItem:oBrowse:nAt:=nPos
			//oMarkItem:oBrowse:refresh()
			//oDlg:Refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotGravar.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()

	Local aItens:={}
	Local i:=1
	Local j:=1

	aItens:=fgetLines()

	If(Len(aItens)<1)
		Aviso("Gravar - Horas diแrias do recurso","Por favor, selecione pelo menos um registro na grade.",{"Ok"})
		Return
	EndIf

	While (i<=Len(aItens))

		//AAdd(aRetorno,{oMarkItem:aCols[i][nPosData],oMarkItem:aCols[i][nPosRecurs],oMarkItem:aCols[i][nPosHoras],oMarkItem:aCols[i][nPosRecno]})

		If(Empty(aItens[i][1]))
			Aviso("Gravar - Horas diแrias do recurso","O campo data na linha "+AllTrim(STR(i))+" esta vazio. Por favor, verifique.",{"Ok"})
			Return
		EndIf

		While (j<=Len(aItens))
			If(i<>j)
				If(aItens[i][1]==aItens[j][1] .AND.  aItens[i][2]==aItens[j][2]) //Se a data e recurso iguais
					Aviso("Gravar - Horas diแrias do recurso","O campo data na linha "+AllTrim(STR(i))+" ้ igual a data da linha "+AllTrim(STR(j))+". Por favor, verifique.",{"Ok"})
					Return
				EndIf
			EndIf

			j+=1

		EndDo
		j:=1

		If(Empty(aItens[i][2]) .or. aItens[i][2]=='')
			Aviso("Gravar - Horas diแrias do recurso","O campo recurso na linha "+AllTrim(STR(i))+" esta vazio. Por favor, verifique.",{"Ok"})
			Return
		EndIf

		If(!U_380CsRec(aItens[i][2]))
			Aviso("Gravar - Horas diแrias do recurso","O campo recurso na linha "+AllTrim(STR(i))+" esta com um c๓digo invแlido. Por favor, verifique.",{"Ok"})
			Return
		EndIf
		If(Empty(aItens[i][3]) .or. aItens[i][3]=='')
			Aviso("Gravar - Horas diแrias do recurso","O campo hora na linha "+AllTrim(STR(i))+" esta vazio. Por favor, verifique.",{"Ok"})
			Return
		EndIf

		If(AT(".", aItens[i][3] )==0)
			Aviso("Gravar - Horas diแrias do recurso","O campo hora na linha "+AllTrim(STR(i))+" nใo tem '.' como separador. Por favor, verifique.",{"Ok"})
			Return
		EndIf

		If(Len(AllTrim(aItens[i][3]))<>5)
			Aviso("Gravar - Horas diแrias do recurso","O campo hora na linha "+AllTrim(STR(i))+" tem que ter 5 caracteres. Por favor, verifique.",{"Ok"})
			Return
		EndIf

		If(Val(aItens[i][3])>24)
			Aviso("Gravar - Horas diแrias do recurso","O campo hora na linha "+AllTrim(STR(i))+" nใo pode ser maior que 24 horas. Por favor, verifique.",{"Ok"})
			Return
		EndIf
		i+=1

	EndDo

	fInsAltZ30()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do coordenador realmente existe. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 380CsRec(cCodRecurs)

	Local lRetorno:=.F.

	DBSelectArea("SH1")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("SH1")+cCodRecurs)
	DBCloseArea("SH1")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380      บAutor  Willian Wamser    บ Data ณ  05/01/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z30010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ30()

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0
	Local nPosRecno:=gdFieldPos("RECNO" ,oMarkItem:aHeader)
	Local nPosData:=gdFieldPos("Z30_DATA" ,oMarkItem:aHeader)
	Local nPosRecurs:=gdFieldPos("Z30_RECURS" ,oMarkItem:aHeader)
	Local nPosHoras:=gdFieldPos("Z30_HORAS" ,oMarkItem:aHeader)

	while (i<= Len(oMarkItem:aCols))

			If(Empty(oMarkItem:aCols[i][nPosRecno]))

				Reclock("Z30" , .T.)

				Z30->Z30_DATA:=oMarkItem:aCols[i][nPosData]
				Z30->Z30_RECURS:=oMarkItem:aCols[i][nPosRecurs]
				Z30->Z30_HORAS:=oMarkItem:aCols[i][nPosHoras]
				Z30->Z30_DTCADA:=Date()
				Z30->Z30_HRCADA:=TIME()
				Z30->Z30_NUSUCA:=UsrRetName(RetCodUsr())
				Z30->Z30_DTALTE:=Date()
				Z30->Z30_HRALTE:=TIME()
				Z30->Z30_NUSUAL:=UsrRetName(RetCodUsr())
				Z30->Z30_FILIAL:=xFilial("Z30")

				Z30->(MSUnlock())

			ElseIf(!Empty(oMarkItem:aCols[i][nPosRecno]))

				if(oMarkItem:aCols[i][7])

						cqueryDel+=" UPDATE "
						cqueryDel+=" 	"+RetSqlName("Z30")+" "
						cqueryDel+=" SET "
						cqueryDel+=" 	Z30_DATA = '"+dtos(oMarkItem:aCols[i][nPosData])+"', "
						cqueryDel+=" 	Z30_RECURS = '"+oMarkItem:aCols[i][nPosRecurs]+"', "
						cqueryDel+=" 	Z30_HORAS = '"+oMarkItem:aCols[i][nPosHoras]+"', "
						cqueryDel+=" 	Z30_DTALTE ='"+DTOS(Date())+"', "
						cqueryDel+=" 	Z30_HRALTE='"+Time()+"', "
						cqueryDel+=" 	Z30_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
						cqueryDel+=" WHERE "
						cqueryDel+=" 	R_E_C_N_O_ = '"+cValToChar(oMarkItem:aCols[i][nPosRecno])+"' "
						cqueryDel+=" 	AND "
						cqueryDel+=" 	D_E_L_E_T_<>'*' "
						cqueryDel+=" 	AND "
						cqueryDel+=" 	Z30_FILIAL='"+xFilial("Z30")+"' "

						nStatusDel := TCSqlExec(cqueryDel)

						if (nStatusDel < 0)
							conout("TCSQLError() " + TCSQLError())
						endif

						cqueryDel:=""

				EndIf
			Else
				If(!Empty(oMarkItem:aCols[i][nPosRecno]))
					//Exclui item da base
					fExcluiZ30(oMarkItem:aCols[i][nPosRecno])

				EndIf
			EndIf

		i+=1

	EndDo

	Aviso("Gravar - Horas diแrias do recurso","Altera็๕es realizadas com sucesso!",{"Ok"})
	fgetDadSQL(0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380      บAutor  Willian Wamser    บ Data ณ  05/01/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z30. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ30(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z30")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z30_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z30_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z30_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z30_FILIAL='"+xFilial("Z30")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380    บAutor  ณWillian Wamser    บ Data ณ  28/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo criada para retornar os registros selecionados da    บฑฑ
ฑฑบDesc.     ณgrade do componente oMarkItem.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetLines()

	//Local nPosMark:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosData:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_DATA"})
	Local nPosRecurs:=aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_RECURS"})
	Local nPosHoras:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_HORAS"})
	Local nPosRecno:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	Local i:=1
	Local aRetorno:={}

	While (i<=Len(oMarkItem:aCols))
		// If(oMarkItem:aCols[i][nPosMark]=='LBOK')
		AAdd(aRetorno,{oMarkItem:aCols[i][nPosData],oMarkItem:aCols[i][nPosRecurs],oMarkItem:aCols[i][nPosHoras],oMarkItem:aCols[i][nPosRecno]})
		//EndIf
		i+=1
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotAtuali.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAtuali()

	MsgRun("Aguarde, atualizando dados..",,{||fgetDadSQL(0)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380  บAutor  ณWillian Wamser    บ Data ณ  23/09/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fbtnMarDes()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkItem:aCols)

		If(oMarkItem:aCols[i][nPosFLAG]="LBOK")
			oMarkItem:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkItem:aCols[i][nPosFLAG]="LBNO")
			oMarkItem:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkItem.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fDbClkItem()
	fMrkItem()
Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380    บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkItem.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fMrkItem()

	Local nPosFLAG:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosData:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_DATA"})
	Local nPosReCurs:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_RECURS"})
	Local nPosHoras:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z30_HORAS"})

	If(oMarkItem:oBrowse:nColPos<>nPosData .AND. oMarkItem:oBrowse:nColPos<>nPosReCurs .AND. oMarkItem:oBrowse:nColPos<>nPosHoras)

		If oMarkItem:aCols[oMarkItem:nAt][nPosFLAG] == "LBNO"
			oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBNO"
		EndIf
	ElseIf(oMarkItem:oBrowse:nColPos=nPosData)

		oMarkItem:EditCell(nPosData)

	ElseIf(oMarkItem:oBrowse:nColPos=nPosReCurs)

		oMarkItem:EditCell(nPosReCurs)

	ElseIf(oMarkItem:oBrowse:nColPos=nPosHoras)

		oMarkItem:EditCell(nPosHoras)

	Else
		//oMarkItem:EditCell(nPosQtdCal)
	EndIf

	oMarkItem:oBrowse:Refresh()
	oDlg:Refresh()

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380     บAutor  Willian Wamser    บ Data ณ  23/09/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkItem                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpcao)
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	SX3->(dbSeek("Z30_DATA"))
	Aadd(aHdr,{" Data" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD380ALT()"/*"U_VD380DT()"*/,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	Aadd(aHdr,{"Dia Semana","DIASEM", "" , 50 , 0,"",.F.,"","N","","" ,"","","",""})

	SX3->(dbSeek("Z30_RECURS"))
	Aadd(aHdr,{" Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD380RC()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("H1_DESCRI"))
	Aadd(aHdr,{"Desc. Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , 300 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z30_HORAS"))
	Aadd(aHdr,{"Horas" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"U_VD380ALT()"/*"U_VD380HR()"*/,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	Aadd(aHdr,{"Registro","RECNO", "" , 6 , 0,"",.F.,"","N","","" ,"","","",""})

Return aHdr

User Function VD380ALT()
	
	oMarkItem:aCols[oMarkItem:nAt][7]:=.T.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED380     บAutor  ณWillian Wamser    บ Data ณ  05/01/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do recurso na oMarkItem.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD380RC()

	Local nPosDsRec:=gdFieldPos("H1_DESCRI" ,oMarkItem:aHeader)
	//Local nPosData:=gdFieldPos("Z30_DATA" ,oMarkItem:aHeader)
	//Local nPosHoras:=gdFieldPos("Z30_HORAS" ,oMarkItem:aHeader)
	//Local nPosRecno:=gdFieldPos("RECNO" ,oMarkItem:aHeader)


	DBSelectArea("SH1")
	DbSetOrder(1)
	DBSeek(xFilial("SH1")+&(READVAR()))
	oMarkItem:aCols[oMarkItem:nat][nPosDsRec]:= SH1->H1_DESCRI
	oMarkItem:oBrowse:Refresh()
	DBCloseArea("SH1")

	//fBtnGrava2(oMarkItem:aCols[oMarkItem:nat][nPosData],&(READVAR()),oMarkItem:aCols[oMarkItem:nat][nPosHoras],oMarkItem:aCols[oMarkItem:nat][nPosRecno],oMarkItem:aCols[oMarkItem:nat][6])

	U_VD380ALT()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED380      บAutor  Willian Wamser    บ Data ณ  23/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados da consulta SQL para บฑฑ
ฑฑบDesc.     ณ alimentar o componente oMarkItem.    					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadSQL(nOpc)

	Local cQuery:=""
	Local aItens:={}

	If nOpc=1
		Pergunte("VED380",.T.)
		oMarkItem:aCols:={}
	EndIf

	cQuery+=" SELECT "
	cQuery+="   Z30_DATA, "
	cQuery+="   dbo.FDIA_SEMANA_EXT (CAST(Z30_DATA AS DATE)) DIASEM, "
	cQuery+="   Z30_RECURS, "
	cQuery+="   H1_DESCRI, "
	cQuery+="   Z30_HORAS, "
	cQuery+="   Z30.R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+="   "+RetSqlName("Z30")+" Z30 "
	cQuery+="       INNER JOIN "+RetSqlName("SH1")+" SH1 ON "
	cQuery+="           SH1.H1_CODIGO = Z30.Z30_RECURS "
	cQuery+=" WHERE "
	cQuery+="   Z30.D_E_L_E_T_ <>'*' "
	cQuery+="   AND "
	
	/*cQuery+="   Z30.Z30_DATA BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
	cQuery+="   AND "
	cQuery+="   Z30.Z30_RECURS BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "*/
	
	If(!Empty(cIptDtInic).and.!Empty(cIptDtFina))
		cQuery+="   Z30.Z30_DATA BETWEEN '"+dtos(cIptDtInic)+"' AND '"+DTOS(cIptDtFina)+"' "
	ElseIf(!Empty(cIptDtInic).and.Empty(cIptDtFina))
		cQuery+="   Z30.Z30_DATA = '"+dtos(cIptDtInic)+"' "
	Else
		Return
	EndIf

	cQuery+="   AND "
	
	If(Alltrim(cIptRecurs)<>''.and. Alltrim(cIptRecurF)<>'')
		cQuery+="   Z30.Z30_RECURS BETWEEN '"+cIptRecurs+"' AND '"+cIptRecurF+"' "
	ElseIf(cIptRecurs<>''.and.cIptRecurF=='')
		cQuery+="   Z30.Z30_RECURS = '"+cIptRecurs+"' "
	Else
		Return
	EndIf

	If(cCbxDiaSem<>''.and.cCbxDiaSef<>'')
		cQuery+="   AND "
		cQuery+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1)) BETWEEN '"+cCbxDiaSem+"' AND '"+cCbxDiaSef+"' "
	ElseIf(cCbxDiaSem<>''.and.cCbxDiaSef=='')
		cQuery+="   AND "
		cQuery+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1)) = '"+cCbxDiaSem+"' "
	EndIf
	
	/*If(cCbxDiaSem<>'')
		cQuery+="   AND "
		cQuery+="   CAST(dbo.FDIA_SEMANA (CAST(Z30_DATA AS DATE)) AS VARCHAR(1))='"+cCbxDiaSem+"' "
	EndIf*/

	cQuery+="   AND "
	cQuery+="   Z30.Z30_FILIAL='"+xFilial("Z30")+"' "
	cQuery+=" ORDER BY CAST(Z30_DATA AS DATE) "

	If Select("QRYSQL") <> 0
		QRYSQL->(dbCloseArea())
	End

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSQL"

	IF(QRYSQL->(!Eof()))
		While QRYSQL->(!Eof())

			//ALERT(QRYSQL->DIASEM)
			aadd(aItens,{/*"LBNO",*/STOD(QRYSQL->Z30_DATA),QRYSQL->DIASEM,QRYSQL->Z30_RECURS,QRYSQL->H1_DESCRI,QRYSQL->Z30_HORAS,QRYSQL->RECNO,.F.,.F.})

			QRYSQL->(Dbskip())

		EndDo
	Else

		aadd(aItens,{/*"LBNO",*/,,,,,,.F.,.F.})
	EndIf

	oMarkItem:aCols:=aItens
	oMarkItem:oBrowse:Refresh()
	oDlg:Refresh()

Return

/*Static Function fAjusSX1(cPerg)
	********************************
	Local aArea := GetArea()

	U_XPutSx1(cPerg,"01","Data Inicial","","","mv_ch1","D",08,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a data inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final","","","mv_ch2","D",08,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a data final"},{""},{""})
	U_XPutSx1(cPerg,"03","Recurso Inicial","","","mv_ch3","C",06,0,1,"G","","SH1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o recurso inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Recurso Final","","","mv_ch4","C",06,0,1,"G","","SH1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe oo recurso final"},{""},{""})

	RestArea(aArea)

Return*/

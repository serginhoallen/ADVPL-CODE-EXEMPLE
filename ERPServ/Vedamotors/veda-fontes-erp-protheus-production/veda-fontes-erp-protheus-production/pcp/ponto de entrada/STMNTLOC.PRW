#Include 'Protheus.ch'
#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*/{Protheus.doc} STMNTLOC
Realizar alteracao no campo LOCALIZACAO do cadastro de Produtos - Especifico Vedamotors
@author Crele C. Da Costa
@since 16/10/2015
@version 1.0
@see (links_or_references)
/*/

User Function STMNTLOC()

	Private oDlg
    Private lReadOnly:=.T.

    Private cLocAtual:=Space(30)
    Private cNovLocal:=Space(30)

	oDlg := MsDialog():New(1,1,150,300,OemToAnsi("Alt. de local de estoque do produto"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	//oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
		//oPnlCorpo
			oPnlCorpo := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,150,300,,)
			oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

        	
        	oIptCodPro:= TGet():New(05,15,bSetGet(cLocAtual),oPnlCorpo,60,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Local Atual',1)
        	oIptDesPro:= TGet():New(05,77,bSetGet(cNovLocal),oPnlCorpo,60,14,,,,,,,,.T.,,,{||.T.},,,,.F.,,,,,,,,,,'Novo Local',1)

			fLoadLocal()
			oIptDesPro:SetFocus()
        	   
	//oPnlRodape
        oBotSalvar:= TButton():New(35,15,"&Salvar"     ,oPnlCorpo,{||fbtnSalvar()},60,16,,,,.T.)
        oBotCancel:= TButton():New(35,77,"&Cancelar"      ,oPnlCorpo,{|| fBtnCancel()},60,16,,,,.T.)

	Activate msDialog oDlg Centered 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  STMNTLOC      บAutor  Willian Wamser    บ Data ณ  05/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que carrega local do estoque do produto.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLoadLocal()

	DBSelectArea("SB1")
	
	cLocAtual:= SB1->B1_LOCFIS
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  STMNTLOC      บAutor  Willian Wamser    บ Data ณ  05/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evendo onClick do componente oBotCancel.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnCancel()

	Close(oDlg)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  STMNTLOC      บAutor  Willian Wamser    บ Data ณ  05/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evendo onClick do componente oBotSalvar.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnSalvar()

	If(!Empty(cNovLocal).and.(cNovLocal<>""))
		If(Aviso("Alt. de local de estoque do produto","Deseja realmente alterar a localiza็ใo de estoque do produto?",{"Sim","Nao"})=1)
			
			SB1->(RecLock("SB1", .F.))
				SB1->B1_LOCFIS := cNovLocal
			SB1->(msUnlock("SB1"))
			Aviso("Alt. de local de estoque do produto","Local de estoque alterado com sucesso!",{"Ok"})
			Close(oDlg)
		Else
			Aviso("Alt. de local de estoque do produto","Opera็ใo abortada.",{"Ok"})
			Close(oDlg)
		EndIf
	Else
		Aviso("Alt. de local de estoque do produto","Por favor, preencha o novo local de estoque para prosseguir.",{"Ok"})
		oIptDesPro:SetFocus()
	EndIf

Return

/*User Function STMNTLOC()

Local aParam		:= {}
Local __mvpar01	:= mv_par01

if !empty(SB1->B1_LOCFIS)
	
	__LocFis	:= SB1->B1_LOCFIS
	
else
	__LocFis	:= space(TamSx3('B1_LOCFIS')[1])
	
endif

IF PARAMBOX( {{1,"Localiza็ใo",__LocFis,"@!",".T.","",".T.",100,.T.}	;
	},"Altera็ใo Localiza็ใo",@aParam)
	
	SB1->(RecLock("SB1", .F.))
	SB1->B1_LOCFIS := mv_par01
	SB1->(msUnlock("SB1"))
	
	APMSGALERT("Localiza็ใo Alterada com Sucesso!","Localiza็ใo")
	
ENDIF

mv_par01	:= __mvpar01

Return*/
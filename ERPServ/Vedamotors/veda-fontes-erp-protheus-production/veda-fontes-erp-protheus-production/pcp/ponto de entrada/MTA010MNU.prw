#INCLUDE "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"
/*
+-------------------------------------------------------------------------------+
!                             FICHA TECNICA DO PROGRAMA    	                 	!
+-------------------------------------------------------------------------------+
!Programa          	! MTA010MNU													!
+-------------------+-----------------------------------------------------------+
!Descricao			! PE para inclusใo de novas rotinas no menu no cadastro de 	!
!					! produtos													! 
+-------------------+-----------------------------------------------------------+
!Autor         		! RCO CONS DIGITAL											!
+-------------------+-----------------------------------------------------------+
!Data de Criacao  	! 08/09/09								                	!
+-------------------+-----------------------------------------------------------+
*/
User Function MTA010MNU()
*************************
Local cUsrOU	:= SUPERGETMV("MV_USRTOU",,"000000")
Local lInatRot	:=U_hasGroup("000015",.T.)
	
	/*IF RETCODUSR()$cUsrOU
		Aadd(aRotina,{'Copiar de Filial*','U_URBA016()',0,3,0,NIL})
	ENDIF*/

	Aadd(aRotina,{'Base de Conhecimento','U_VED339(.T.)',0,3,0,NIL})
	
	Aadd(aRotina,{'Localizacao *','U_STMNTLOC()',0,3,0,NIL})

	Aadd(aRotina,{'Loc. Fํsicos *','U_tlLocFis(SB1->B1_COD)',0,3,0,NIL})

	Aadd(aRotina,{'Importa Dados *','U_VED478(SB1->B1_COD)',0,3,0,NIL})
	
	If lInatRot
		Aadd(aRotina,{'Inativa Roteiro','U_VDINATRT()',0,3,0,NIL})
	Endif
	
Return


User function VDINATRT()
************************

If Aviso("Inativar Roteiro","Deseja inativar o roteiro de opera็๕es do produto?",{"Sim","Nใo"})==1
   Reclock("SB1",.F.)
   SB1->B1_OPERPAD:="ZZ"
   SB1->(MSUnlock())    
	Aviso("Inativar Roteiro","Roteiro inativado com sucesso. Para desfazer, basta preencher o campo Roteiro Padrใo no cadastro de produtos com um roteiro vแlido.",{"Fechar"})   

Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MTA010MNU  บAutor  ณWillian Wamser    บ Data ณ  14/05/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo por criar a tela de consulta de locais fํsicos        ฑฑ
ฑฑบDesc.     ณde produtos.											       ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function tlLocFis(cProduto)

	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local cNomeTela:=""
	
	Private oDlg
	Private lConfirma:=.F.
	Private oMark

	cNomeTela:="Locais fํsicos do produto: "+cProduto

	oDlg := MsDialog():New(1,1,300,600,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .F.
	oDlg:lEscClose  := .F.

	oPnlBody := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlBody:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlRodape := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM
	
	aHeader:=fHdrProdu()
	aCols:= fgetDados(cProduto,1)

	oMark :=MsNewGetDados():New(100,100,100,100,/*GD_INSERT+GD_UPDATE+GD_DELETE*/,"AllwaysTrue","AllwaysTrue",,/*{'Z20_PRODUT'}*/,,,,,,oPnlBody,aHeader,aCols,)
				
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	ACTIVATE DIALOG oDlg CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MTA010MNU  บAutor  ณWillian Wamser    บ Data ณ  14/05/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por monta o Header da grade oMark.        ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fHdrProdu()

	Local aHdr := {}

	SX3->(DbSetOrder(2))

	SX3->(dbSeek("Z40_LOCFIS"))
	Aadd(aHdr,{"Local Fํsico" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO, SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MTA010MNU  บAutor  ณWillian Wamser    บ Data ณ  14/05/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por alimentar a grade oMark.		   	   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fgetDados(cProduto,nOpc)

	Local cQuery:=""
	Local aItens:={}
	
	cQuery+= " SELECT "
	cQuery+= " 	SB1.B1_LOCFIS LOCAL "
	cQuery+= " FROM "
	cQuery+= " 	"+RetSqlName("SB1")+" SB1 "
	cQuery+= " WHERE "
	cQuery+= " 	SB1.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	SB1.B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+= " 	AND "
	cQuery+= " 	B1_COD='"+cProduto+"' "

	cQuery+= " UNION ALL "
	
	cQuery+= " SELECT "
	cQuery+= " 	Z40_LOCFIS LOCAL "
	cQuery+= " FROM "
	cQuery+= " 	"+RetSqlName("Z40")+" Z40 "
	cQuery+= " WHERE "
	cQuery+= " 	Z40.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	Z40_FILIAL='"+xFilial("Z40")+"' "
	cQuery+= " 	AND "
	cQuery+= " 	Z40_PRODUT='"+cProduto+"' "
	cQuery+= " GROUP BY "
	cQuery+= " 	Z40_LOCFIS "
	cQuery+= " HAVING "
	cQuery+= " 	SUM(Z40_QTDMOV)>0 "

	If Select("QRYLOCFIS") <> 0
		QRYLOCFIS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYLOCFIS"

	While QRYLOCFIS->(!Eof())
		
		aadd(aItens,{QRYLOCFIS->LOCAL,.F.})	
		
		QRYLOCFIS->(Dbskip())

	EndDo

	If nOpc<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMark:aCols:=aItens
			oMark:oBrowse:Refresh()
			//oMark:oBrowse:SetBlkBackColor({|| GETCLR(oMarkItem:aCols,oMarkItem:nAt)})			
		EndIf
	Endif	
 
Return aItens

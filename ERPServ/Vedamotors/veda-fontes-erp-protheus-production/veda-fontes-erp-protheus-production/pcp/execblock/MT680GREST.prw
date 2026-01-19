#INCLUDE "PROTHEUS.CH"
#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST  บAutor  ณFabricio Cargnin  บ Data ณ  31/01/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE ap๓s o estorno do apontamento por produ็ใo               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MT680GREST()
	**************************
	//Local lAchou:=.F.
	Local aSave:=GetArea()
	ZH6->(DBSetOrder(1))

	If ZH6->(DBSeek(xFilial("ZH6")+SH6->H6_IDENT))
		While ZH6->(!EOF()) .and. alltrim(ZH6->ZH6_IDENT)==alltrim(SH6->H6_IDENT)
			RecLock("ZH6",.F.)
			ZH6->(DBDelete())
			ZH6->(MsUnLock())
			ZH6->(DBSkip())
		End
		fTelaMovim(SH6->H6_PRODUTO,(SH6->H6_QTDPROD*-1),alltrim(SH6->H6_IDENT))
	Endif

	RestArea(aSave)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST    บAutor  Willian Wamser    บ Data ณ  05/05/21  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que monta a tela de movimenta็ใo de endere็o.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTelaMovim(cProduto,nQtde,cIdent)

	Private cIptEndere:=space(30)
	Private cMemObs:=""
	Private oDlgVDExp
	Private lConfirma:=.F.
	
	oDlgEndPro := MsDialog():New(1,1,290,500,OemToAnsi("Motivo do estorno"),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgEndPro:lMaximized := .F.
	oDlgEndPro:lEscClose  := .F.

	oPnlEndPro := TPanel():New(nil,nil,,oDlgEndPro,,.T.,.F.,,,1,1,,)
	oPnlEndPro:Align := CONTROL_ALIGN_ALLCLIENT

	//oIptEndere:= TGet():New(001,002,bSetGet(cIptEndere),oPnlEndPro,248,14,,,,,,,,.T.,,,{||.T.},,,,.F./*READONLY*/,,,,,,,,,,'Endere็o',1)

	oMemoObs := tMultiget():new(0001/*0025*/,02,bSetGet(cMemObs),oPnlEndPro,248,118,,,,,,.T.,,,,,,.F.,,,,,,'Motivo',1)

	oBotSalvar := TButton():New(127,195,"&Salvar"	,oPnlEndPro,{|| fbtnSalvar(cProduto,nQtde,cMemObs,cIdent)}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlgEndPro CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST      บAutor  Willian Wamser    บ Data ณ  05/05/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento do botใo oBotSalvar.    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnSalvar(cProduto,nQtde,mObs,cIdent)

	Local cLocFis:=""
	Local lExRegZ40:=.F.

	//If (cIptEndere<>"" .and. !Empty(cIptEndere))
		If (mObs<>"" .and. !Empty(mObs))
			If (Len(mObs)>=15)
				//If(fValLocFis(cIptEndere,cProduto))
					
					lExRegZ40:=fCsZ40Reg(cIdent)
					
					If(lExRegZ40)
						cLocFis:=fCsZ40Iden(cIdent)
						U_fCadaZ40(cProduto,cLocFis,nQtde,mObs,cIdent)
						//U_fCadaZ40(cProduto,cIptEndere,nQtde,mObs,cIdent)
						fEstornZ39(cIdent,cProduto,mObs)
					Else
						fEstornZ39(cIdent,cProduto,mObs)
					EndIf
				
					Aviso("Motivo do estorno","Apontamento estornado.",{"Ok"})
					Close(oDlgEndPro)
				
				/*Else
					Aviso("Motivo do estorno","Por favor, verifique o endere็o informado, o mesmo nใo ้ vแlido.",{"Ok"})
					oIptEndere:SetFocus()
				EndIf*/
			Else
				Aviso("Motivo do estorno","Por favor, o motivo deve ter no mํnimo 15 caracteres.",{"Ok"})
				oMemoObs:SetFocus()	
			EndIf
		Else
			Aviso("Motivo do estorno","Por favor, preencha o motivo do estorno.",{"Ok"})
			oMemoObs:SetFocus()
		EndIf
	/*Else
		Aviso("Motivo do estorno","Por favor, preencha o campo de endere็o.",{"Ok"})
		oIptEndere:SetFocus()
	EndIf*/

Return

Static Function fEstornZ39(cIdent,cProduto,mObs)

	Local cUpdate:=""
	Local nStatusDel:=0

	cUpdate+=" UPDATE "
	cUpdate+=" 	"+RetSqlName("Z39")+" "
	cUpdate+=" SET "
	cUpdate+=" 	Z39_ESTORN='S', "
	//cUpdate+=" 	Z39_OBS='"+mObs+"', "
	cUpdate+=" 	Z39_OBS = CONVERT(VARBINARY(1024), '"+mObs+"'), "
	//cUpdate+=" 	Z39_OBS = CONVERT(VARBINARY(1024), '"+StrTran(aItens[i][3],"'","''")+"') "
	cUpdate+=" 	Z39_DTALTE ='"+DTOS(Date())+"', "
	cUpdate+=" 	Z39_HRALTE='"+Time()+"', "
	cUpdate+=" 	Z39_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdate+=" WHERE "
	cUpdate+=" 	D_E_L_E_T_<>'*' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z39_FILIAL='"+xFilial("Z39")+"' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z39_IDENT='"+cIdent+"' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z39_PRODUT='"+cProduto+"' "
	cUpdate+=" 	AND "
	cUpdate+="  Z39_ESTORN='N' "

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		conout("fEstornZ39 TCSQLError() " + TCSQLError())
	endif	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST      บAutor  Willian Wamser    บ Data ณ  05/05/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar se o local fisico existe  บฑฑ
ฑฑบDesc.     ณ na tabela Z40.											  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fValLocFis(cLocFis,cProduto)

	Local cquery:=""
	Local lRetorno:=.F.

	cquery+=" SELECT "
	cquery+="  Z40_LOCFIS "
	cquery+=" FROM "
	cquery+="  Z40010 "
	cquery+=" WHERE "
	cquery+="  D_E_L_E_T_<>'*' "
	cquery+="  AND "
	cquery+="  Z40_FILIAL='"+xFilial("Z40")+"' "
	cquery+="  AND "
	cquery+="  Z40_LOCFIS='"+cLocFis+"' "
	cquery+="  AND "
	cquery+="  Z40_PRODUT='"+cProduto+"' "

	If Select("QRYZ40") <> 0
		QRYZ40->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ40"

	lRetorno:=(QRYZ40->(!Eof()))
		
Return lRetorno*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST      บAutor  Willian Wamser    บ Data ณ  14/05/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar local fisico por			  บฑฑ
ฑฑบDesc.     ณ por identifica็ใo na Z40.    							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCsZ40Iden(cIdent)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+=" SELECT TOP 1 "
	cQuery+=" 	Z40_LOCFIS "
	cQuery+=" FROM "
	cQuery+=" 	Z40010 "
	cQuery+=" WHERE "
	cQuery+=" 	Z40_FILIAL='"+xFilial("Z40")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z40_IDENT='"+cIdent+"' "
	cQuery+=" ORDER BY  "
	cQuery+=" 	R_E_C_N_O_ "

	If Select("QRYZ40EST") <> 0
		QRYZ40EST->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ40EST"

	If(QRYZ40EST->(!Eof()))
		cRetorno:=QRYZ40EST->Z40_LOCFIS
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT680GREST      บAutor  Willian Wamser    บ Data ณ  14/05/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar local fisico por			  บฑฑ
ฑฑบDesc.     ณ por identifica็ใo na Z40.    							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCsZ40Reg(cIdent)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	Z40010 "
	cQuery+=" WHERE "
	cQuery+=" 	Z40_FILIAL='"+xFilial("Z40")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z40_IDENT='"+cIdent+"' "

	If Select("QRYZ40IDE") <> 0
		QRYZ40IDE->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ40IDE"

	lRetorno:=QRYZ40IDE->(!Eof())
	
Return lRetorno


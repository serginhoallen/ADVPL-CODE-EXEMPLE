#Include "Protheus.ch"

User Function SD3250I()

Return

/*->>> Desabilitado por Fabricio Cargnin em 15/03/2017 : Rotina de retrabalho modelo antigo

	Local aAreaSD3	:= SD3->(GetArea())
	Local aAreaSB2	:= SB2->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local cProduto	:= SD3->D3_COD
	Local cOp 		:= SD3->D3_OP
	Local nQtde 	:= SD3->D3_QUANT
	Local cLocal1	:= SD3->D3_LOCAL
	Local cLocal	:= SuperGetMv("VM_LOCREP",.F.,"")

	Return //Nao usar!!!

	If Empty(cLocal)
		Return
	EndIf

	DbSelectArea("SC2")
	DbSetOrder(1)
	DbGoTop()

	If DbSeek(xFilial("SC2")+cOP) .And. !Empty(SC2->C2_OPORIG) .And. SC2->C2_TIPOOP == "R"

		Processa( {|| VEDREQUI(cProduto, cLocal, nQtde, cOP, .F.) }, "Efetuando requisição de " + CValToChar(nQtde) + " na Ordem de Produção de Retrabalho " + cOP)
		Processa( {|| VEDREQUI(cProduto, cLocal1, nQtde, cOP, .T.) }, "Efetuando ajustes de custo do apontamento...")

	EndIf

	RestArea(aAreaSD3)
	RestArea(aAreaSB2)
	RestArea(aAreaSB1)



Static Function VEDREQUI(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local nCusto	:= 0
	Local cLocPad := ""
	Local cCodigoTM	:= SuperGetMv(IIF(lAjust, "VM_MOVREP1", "VM_MOVREP"),.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.
	
	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET", {"Parâmetro do movimento de requisição de retrabalho não configurado"}, 5, {"Configure o parâmetro VM_MOVRET com o movimento de requisição para retrabalho"}, 5 )
		Return
	EndIf
	
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := Posicione("SB2",1,xFilial("SB2")+cCodProd+cLocPad, "B2_CM1") * nQtde

	_aCab1 := { {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 	,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 				,NIL})
	AADD(_aItem, {"D3_QUANT" 	,IIF(lAjust, 0, nQtde)	,NIL})
	AADD(_aItem, {"D3_OPRET"	,cOp					,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp					,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	
	If lAjust
		AADD(_aItem, {"D3_CUSTO1",nCusto,NIL})
	EndIf
	
	AADD(_aItem, {"D3_DOC",space(TamSx3('D3_DOC')[1]),NIL})

	AADD(_aTotItem,_aItem) 
	
	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao

	If lMsErroAuto

		Mostraerro() 
		DisarmTransaction() 

	EndIf

Return

*/

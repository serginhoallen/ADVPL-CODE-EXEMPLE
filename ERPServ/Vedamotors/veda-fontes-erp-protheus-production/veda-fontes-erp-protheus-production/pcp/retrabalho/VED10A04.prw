#Include "Protheus.ch"

User Function VED10A04()

	Local aArea := GetArea()
	Local cQuery := ""
	Local cAlias := "_TRB"
	Local nQuant := SC2->(C2_QUANT - C2_QUJE)
	Local lReprocesso := SC2->C2_TIPOOP == "R"
	Local cCodProd := SC2->C2_PRODUTO
	Local cOp := SC2->C2_NUM
	Local cItem := SC2->C2_ITEM
	Local cSequen := SC2->C2_SEQUEN
	Local cLocal := SuperGetMv("VM_LOCREP", .F., "")
	Local cLocal1 := SC2->C2_LOCAL            
	Local cCodigoTM1 := SuperGetMv("VM_MOVREP1",.F., "")
	Local cCodigoTM := SuperGetMv("VM_MOVREP",.F., "")
	
	//Caso não seja uma OP de reprocesso, não há o que estornar 
	If !lReprocesso
		MsgInfo("Esta OP não é de reprocesso!")
		Return
	EndIf
	
	If nQuant <= 0
		MsgInfo("Não existe saldo para ser estornarnado...")
		Return
	EndIf
	
	If !MsgYesNo("Tem certeza que deseja efetuar o estorno da OP " + cOp+cItem+cSequen +"?")
		Return
	EndIf
	
	VEDESTORN(cCodProd, cLocal1, nQuant, cOp, cCodigoTM1)
	VEDESTORN(cCodProd, cLocal, nQuant, cOp, cCodigoTM)
	
	RestArea(aArea)

Return

Static Function VEDESTORN(cCodProd, cLocal, nQtde, cOp, cCodigoTM)

	Local _aCab1 := {}
	Local _aItem := {}
	Local _atotitem := {}
	Local cUm := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")
	
	Private lMsErroAuto := .F.                      
	
	Conout("Estornando OP " + cOP, "Na quantidade de " + cValToChar(nQtde), "No movimento " + cCodigoTM)
	
	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVREP", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
		Return
	EndIf

	_aCab1 := { {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 	,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 				,NIL})
	AADD(_aItem, {"D3_QUANT" 	,nQtde				,NIL})
	AADD(_aItem, {"D3_OPRET"	,cOp					,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp					,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	
	AADD(_aItem, {"D3_DOC",space(TamSx3('D3_DOC')[1]),NIL})

	AADD(_aTotItem,_aItem)
	
	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_aTotItem,3) //Inclusao

	If lMsErroAuto

		Mostraerro() 
		DisarmTransaction() 

	EndIf

Return
#Include "Protheus.ch"

User Function VED10A01()

	Local oDlg
	Local aArea	:= GetArea() 
	Local nOpct 	:= 2
	Local cOp		:= ""
	Local cItem	:= ""
	Local cSequen	:= ""
	Local cUm		:= ""
	Local cOpOrig := SC2->(C2_NUM + C2_ITEM + C2_SEQUEN)
	Local cProduto:= SC2->C2_PRODUTO
	Local cDesc	:= Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_DESC")
	Local cMotivo := Space(TamSx3("C2_MOTIRET")[1])
	Local cLocal	:= SuperGetMv("VM_LOCRET", .F., "")
	Local cLocal1	:= SC2->C2_LOCAL
	Local nQtde	:= 0
	Local lRetorno:= .T.
	Local dDataPri:= DATE()
	Local dDataPrf:= DATE()
	
	//O que fazer quando já houver retrabalho?
	//If VEDBUSCOP(cOpOrig)
	//	MsgStop("Já existe retrabalho para esta OP!")
	//	Return
	//EndIf
	
	//O que fazer se já for de retrabalho?
	If SC2->C2_TIPOOP == "T"
		MsgStop("Esta OP já é de Retrabalho!")
		Return
	EndIf
	
	//Parametro em branco, deve ser preenchido
	If Empty(cLocal)
		ShowHelpDlg ( "VM_LOCRET", {"Parâmetro do armazém VM_LOCRET não está configurado"}, 5, {"Acesse o configurador e ajuste o parâmetro com o armazem utilizado para retrabalho"}, 5 )
		Return	
	EndIf
	
	//Não pode estar no mesmo armazem
	If cLocal == SC2->C2_LOCAL
		ShowHelpDlg ( "VM_LOCRET", {"Parâmetro do armazém VM_LOCRET está igual a da OP original"}, 5, {"Acesse o configurador e ajuste o parâmetro com o armazem utilizado para retrabalho"}, 5 )
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE "Registro de Ordem de Produção de Retrabalho" From 9,0 To 25,75 OF oMainWnd 
	
		//Campos para visualizacao
		CriaCampo(@oDlg,15,005,cOpOrig		,"OP Original:"	,,.F.)
		CriaCampo(@oDlg,15,065,cProduto		,"Produto:"		,,.F.)
		CriaCampo(@oDlg,15,125,cDesc		,"Descrição:"		,,.F.)
		CriaCampo(@oDlg,15,235,dDataBase	,"Emissão:"		,,.F.)
		
		//Campos para editar
		CriaCampo(@oDlg,55,005,@cMotivo		,"Motivo:"			,					,,{|| NaoVazio(@cMotivo	)})
		CriaCampo(@oDlg,55,115,@nQtde		,"Quantidade:"	,"@E 999,999.99"	,,{|| NaoVazio(@nQtde	)})
		CriaCampo(@oDlg,55,175,@dDataPri	,"Previsão ini.:"	,					,,{|| NaoVazio(@dDataPri	) .And. VEDDATA(dDataPri, dDataPrf)})
		CriaCampo(@oDlg,55,235,@dDataPrf	,"Previsão fim.:"	,					,,{|| NaoVazio(@dDataPrf	) .And. VEDDATA(dDataPri, dDataPrf)})
		
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpct := 1,oDlg:End()},{|| nOpct := 2, oDlg:End()})
	
	If nOpct == 1 
	
		cItem	:= StrZero(1, Tamsx3("C2_ITEM")[1])
		cSequen	:= StrZero(1, Tamsx3("C2_SEQUEN")[1])
		cOp 	:= StrZero(Val(GetSxeNum("SC2", "C2_NUM")) + 1, TamSx3("C2_NUM")[1])
	
		Processa( {|| VEDREQUI(cProduto, cLocal1, nQtde, cOP+cItem+cSequen, .F., @lRetorno) }, "")
		
		If lRetorno
		
			Processa( {|| VEDREQUI(cProduto, cLocal , nQtde, cOP+cItem+cSequen, .T., @lRetorno) }, "")
			
		EndIf
		
		//Caso tenha efetuado a transferência de armazem, cria a Ordem de Produção de Retrabalho
		If lRetorno
		
			cUm		:= Posicione("SB1", 1, xFilial("SB1")+cProduto, "B1_UM")
			cOper	:= SC2->C2_ROTEIRO
			
			//Sem rotina automatica para não ter problemas de ajustes de empenho e saldo
			RecLock("SC2", .T.)
			
				SC2->C2_FILIAL	:= xFilial("SC2")
				SC2->C2_NUM 	:= cOP
				SC2->C2_ITEM	:= cItem
				SC2->C2_SEQUEN	:= cSequen
				SC2->C2_PRODUTO	:= cProduto
				SC2->C2_LOCAL 	:= "QR"//cLocal1
				SC2->C2_UM		:= cUm
				SC2->C2_QUANT	:= nQtde
				SC2->C2_DATPRI	:= dDataPri
				SC2->C2_DATPRF	:= dDataPrf
				SC2->C2_EMISSAO	:= dDataBase
				SC2->C2_TPOP	:= "F" //Firme
				SC2->C2_ROTEIRO	:= cOper
				
				SC2->C2_TIPOOP	:= "T" //Retrabalho
				SC2->C2_OPORIG	:= cOpOrig
				SC2->C2_MOTIRET	:= cMotivo
			
			MsUnlock()
			
			ConfirmSX8()
			
		EndIf
		
	EndIf
	
	RestArea(aArea)

Return

Static Function GERASALDO(cProduto, cLocal, lRetorno)

	Local PARAMIXB1 := {}

	Private lMsErroAuto := .F.

	Begin Transaction

		AADD(PARAMIXB1,{"B9_COD"	,cProduto,})	
		AADD(PARAMIXB1,{"B9_LOCAL"	,cLocal	,})	
		AADD(PARAMIXB1,{"B9_QINI"	,0		,})

		MSExecAuto({|x,y| MATA220(x,y)},PARAMIXB1,3)

		If lMsErroAuto
			lRetorno := .F.
			MostraErro()
		EndIf

	End Transaction

Return

Static Function VEDREQUI(cCodProd, cLocal, nQtde, cOp, lAjust, lRetorno)

	Local _aCab1 		:= {}
	Local _aItem 		:= {}
	Local _atotitem	:= {}
	Local nCusto		:= 0
	Local cLocPad 	:= ""
	Local cPar		:= IIF(lAjust, "VM_MOVRET1", "VM_MOVRET")
	Local cTipoPar	:= IIF(lAjust, "Devolução", "Requisição")
	Local cCodigoTM	:= SuperGetMv(cPar,.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.
	
	If Empty(cCodigoTM)
		ShowHelpDlg ( cPar, {"Parâmetro do movimento de " + cTipoPar + " de retrabalho não configurado"}, 5, {"Configure o parâmetro " + cPar + " com o movimento de " + cTipoPar + " para retrabalho"}, 5 )
		Return
	EndIf
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	
	//Verifica se já existe o armazem destino em questão
	DbSelectArea("SB2")
	DbGoTop()
	DbSetOrder(1) //B2_FILIAL+B2_COD+B2_LOCAL
	
	If !DbSeek(xFilial("SB2")+cCodProd+cLocal)
	
		//Se não existir cria o armazem
		
		Processa( {|| GERASALDO(cCodProd, cLocal, @lRetorno) }, "Gerando saldos atuais para o armazem " + cLocal)
		
		If !lRetorno
			Return
		EndIf
		
	EndIf

	_aCab1 := { {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
	AADD(_aItem, {"D3_QUANT" 	,nQtde				,NIL})
	AADD(_aItem, {"D3_QUANT2" 	,nQtde				,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp				,NIL})
	AADD(_aItem, {"D3_OPRET"	,cOp				,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	
	AADD(_aItem, {"D3_DOC",space(TamSx3('D3_DOC')[1]),NIL})

	AADD(_atotitem,_aitem) 
	
	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao

	If lMsErroAuto 

		Mostraerro() 
		DisarmTransaction() 
		lRetorno := .F.

	EndIf

Return

Static Function CriaCampo(oParent,nLin, nCol, uConteudo, cTitulo, _cPict, _lBlock, _bValid, _cF3)

	Local cF3
	Local cPict
	Local bValid    
	Local oCampo           
	Local oFont 
	Local nWidth 	:= 100
	Local nHeight	:= 09 
	Local nDif	:= 10
	
	bValid 	:= IIF(_bValid	== Nil, {||.T.}	, _bValid	)
	cF3 		:= IIF(_cF3		== Nil, ""		, _cF3		)
	cPict 	:= IIF(_cPict 	== Nil, ""		, _cPict		)
	
	//Se não for caracter ou ser pequeno
	If ValType(uConteudo) <> "C"  .Or. Len(uConteudo) < 20
		nWidth := 50
	EndIf     
	 
	@ nLin,nCol SAY cTitulo OF oParent PIXEL COLOR CLR_HBLUE FONT oFont
	@ nLin+nDif,nCol MSGET oCampo VAR uConteudo SIZE nWidth,nHeight OF oParent PIXEL COLOR CLR_BLUE FONT oFont When IIF(_lBlock <> Nil, _lBlock, .T.) Valid Eval(bValid) Picture cPict F3 cF3 HasButton

Return oCampo

Static Function VEDBUSCOP(cOpOrig)

	Local lRetorno := .F.
	Local cQuery := ""
	Local cAlias := "TRB"
	
	cQuery += "Select C2_NUM From " + RetSqlName("SC2") + " SC2 "
	cQuery += "Where D_E_L_E_T_ = '' And C2_FILIAL = '" + xFilial("SC2") + "' "
	cQuery += "And C2_OPORIG = '" + cOpOrig + "' AND C2_DATRF <> '' And C2_TIPOOP = 'T' "
	
	cQuery := ChangeQuery(cQuery)
	
	//Verifica se já existe
	If Select(cAlias) > 0
		DbSelectArea(cAlias)
		DbCloseArea()
	EndIf 

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAlias,.T.,.F.)
	
	//caso não seja final de arquivo, então existe uma OP de retrabalho
	lRetorno := (cAlias)->(!EoF())
	
	//Fecha
	DbSelectArea(cAlias)
	DbCloseArea()

Return lRetorno

Static Function VEDDATA(dDataPri, dDataPrf)

	Local lRetorno := .T.
	
	If dDataPri > dDataPrf
		lRetorno := .F.
		ShowHelpDlg ("Data", {"Data de previsão inicial maior que final"}, 5, {"Informe uma data inicial inferior a " + DtoC(dDataPrf) + " ou uma data final maior que " + DtoC(dDataPri)}, 5 )
	EndIf

Return lRetorno

//Revisão 000 - FABRICIO E. RECHE
//Revisão 001 - FABRICIO E. RECHE - 15/05/2013 - Removido verificação de op já possuir retrabalho
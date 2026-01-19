#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT680EST  ºAutor  ³Fabricio Cargnin    º Data ³  09/19/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Bloqueio estorno de apontamento de produção para usuários  º±±
±±º          ³ não autorizados                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT680EST()
************************
Local lRet:=.F.
Local lUsrCanEst:= U_HasGroup("000013",.T.)

If !lUsrCanEst
   Alert("Usuário sem permissão de estorno de produção. Verifique suas permissões com o Administrador do sistema! - MT680EST")
Else
   lRet:=.T.  
Endif


Return lRet

/*	->>> Desabilitado por Fabricio Cargnin em 15/03/2017 : Rotina de retrabalho modelo antigo

	Local aArea 		:= GetArea()
	Local lOk 			:= PARAMIXB[1] == 2
	Local cProduto		:= SH6->H6_PRODUTO
	Local cOp 			:= SH6->H6_OP
	Local nQtde 		:= SH6->H6_QTDPROD
	Local cLocal1		:= SH6->H6_LOCAL
	Local cLocal 		:= SuperGetMv("VM_LOCREP",.F.,"")
	Local aAreaTab		:= SaveArea1({"SC2","SD3","SB1","SD4","SH6"})

	Local cLocPad	:= Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_LOCPAD")
	Local cLocalRet	:= SuperGetMv("VM_LOCRET",.F.,"")

	If !lOk
		Return
	EndIf
	
	If Empty(cLocal)
		Return
	EndIf

	DbSelectArea("SC2")
	DbSetOrder(1)

	If SC2->(DbSeek(xFilial("SC2")+cOP))

		If !Empty(SC2->C2_OPORIG) .And. SC2->C2_TIPOOP == "R"
	
			Processa( {|| VEDREQUI(cProduto, cLocal, nQtde, cOP, .F.) }, "Efetuando devolução de " + CValToChar(nQtde) + " na Ordem de Produção de Reprocesso " + cOP)
	
		ElseIf !Empty(SC2->C2_OPORIG) .And. SC2->C2_TIPOOP == "T"   .and. SuperGetMV("VD_MT680ES",.F.,.T.)/// OP de Retrabalho desfaz movimento de devolução de requisição 

			Processa( {|| VEDREQUIT(cProduto, cLocalRet	, nQtde, cOP, .T.) }, "Efetuando devolucao no local de Retrabalho...")

			Processa( {|| VEDREQUIT(cProduto, cLocPad	, nQtde, cOP, .F.) }, "Efetuando requisicao de " + CValToChar(nQtde) + " na Ordem de Produção de Retrabalho " + cOP)
	
		EndIf
	
	Endif

	RestArea1(aAreaTab)
	RestArea(aArea)


Return

Static Function VEDREQUI(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 := {}
	Local _aItem := {}
	Local _atotitem := {}
	Local lRetorno := .T.
	Local nCusto := 0      
	Local cLocPad := ""
	Local cCodigoTM := SuperGetMv(IIF(lAjust, "VM_MOVREP", "VM_MOVREP1"),.F.,"")    ///// VM_MOVRET2=017   VM_MOVRET=515
	Local cUm := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")
    
    Local aAreaSC2:=SaveArea1({"SC2"})
    
	Private lMsErroAuto := .F.
	
	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVREP", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
		Return
	EndIf
	
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := Posicione("SB2",1,xFilial("SB2")+cCodProd+cLocPad, "B2_CM1") * nQtde

	_aCab1 := {{"D3_DOC",CriaVar('D3_DOC'),NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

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

	AADD(_aTotItem,_aItem) 
	
	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao

	If lMsErroAuto

		Mostraerro() 
		DisarmTransaction() 
		
	Else
		
		RestArea1(aAreaSC2)
		//Abre a OP novamente
		
		DbSelectArea("SC2")
		RecLock("SC2", .F.)
		SC2->C2_DATRF := CToD("  /  /  ")
		MsUnlock()

	EndIf

Return

//Revisão 001 - FABRICIO E. RECHE - 24/04/2013 - Adicionada função CriaVar para geração do campo D3_DOC e aviso no log


Static Function VEDREQUIT(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local cLocPad 	:= ""
	Local cDoc		:= ""
	Local nCusto	:= 0
	Local cCodigoTM	:= SuperGetMv(IIF(lAjust, "VM_MOVRET2", "VM_MOVRET"),.F.,"")   ///// VM_MOVRET2=017   VM_MOVRET=515
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVREP", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
		Return
	EndIf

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

	cDoc := CriaVar('D3_DOC')
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := Posicione("SB2",1,xFilial("SB2")+cCodProd+cLocPad, "B2_CM1") * nQtde

	_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd	,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 		,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 	,NIL})
	AADD(_aItem, {"D3_QUANT" 	,(nQtde)	,NIL})
	AADD(_aItem, {"D3_OPRET"	,cOp		,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp		,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase	,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase	,NIL})

	If lAjust
		AADD(_aItem, {"D3_CUSTO1",nCusto,NIL})
	EndIf

	AADD(_aTotItem,_aItem)

	MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao

	If lMsErroAuto

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do retrabalho (" + IIF(lAjust, "VM_MOVRET2", "VM_MOVRET") + ").")
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

Return
*/

#Include "Protheus.ch"
#Include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT681INC  ºAutor  ³Fabricio Cargnin    º Data ³  06/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE após apontamento de produção MOD2                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT681INC()
Local dDatEncerr:=SC2->C2_DATRF
Local aAreaSC2	:=SC2->(GetArea())
Local aAreaSB1	:=SB1->(GetArea())
Local aAreaSG2	:=SG2->(GetArea())
Local aAreaSB2	:=SB2->(GetArea())

Local aArea     :=GetArea()

If !Empty(SC2->C2_DATRF)
	Reclock("SC2",.F.)
	SC2->C2_DATRF:=ctod(" ")
	SC2->(MSUnlock())
	
	U_fZeraEmp(SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))  /// Garantia que todos os empenhos serão zerados
	
///	fVDReqMOD()  /// Desabilitado em fevereiro/2020 (Requisição será feita conforme empenho da MOD de apoio calculado no A250ARD4)
	
	RestArea(aAreaSC2)

	Reclock("SC2",.F.)
	SC2->C2_DATRF:=dDatEncerr
	SC2->(MSUnlock())
Else
///	fVDReqMOD()
Endif

If SC2->C2_ROTEIRO=="RT"   /// 	Quanto OP é de retrabalho transfere o material produzido para o armazém padrão do produto
   	SB1->(DBSetOrder(1))
   	SB1->(DBSeek(xFilial("SB1")+SC2->C2_PRODUTO))
    If SB1->B1_LOCPAD<>SH6->H6_LOCAL
	   	SG2->(DBSetOrder(1))
	   	If SG2->(DBSeek(xFilial("SG2")+SC2->C2_PRODUTO+SC2->C2_ROTEIRO+SH6->H6_OPERAC))
		   	SG2->(DBSkip())
		   	If SG2->(Eof()).or.SG2->G2_PRODUTO<>SC2->C2_PRODUTO.or.SC2->C2_ROTEIRO<>"RT"  /// Última operação do roteiro
		       fTransfere()
		    Endif
	    Endif
	Endif
Endif

MSUnlockAll()

RestArea(aAreaSC2)
RestArea(aAreaSB1)
RestArea(aAreaSG2)
RestArea(aAreaSB2)
RestArea(aArea)

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT681INC  ºAutor  ³Fabricio Cargnin    º Data ³  06/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a transferencia do material para o armazém originalº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fTransfere()
****************************
Local aItem:={}
Local aAuto := {}		

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

aadd(aAuto,{NextNumero("SD3",2,"D3_DOC",.T.),dDataBase})  //Cabecalho		

//Itens a Incluir				
aadd(aItem,SB1->B1_COD		) //Prod.Orig.		
aadd(aItem,SB1->B1_DESC		) //Desc.Orig.
aadd(aItem,SB1->B1_UM		) //UM Orig.
aadd(aItem,SC2->C2_LOCAL	)///Armazem Orig.
aadd(aItem,""				) //Endereco Orig.
aadd(aItem,SB1->B1_COD		) //Prod.Destino
aadd(aItem,SB1->B1_DESC		) //Desc.Destino
aadd(aItem,SB1->B1_UM		) //UM Destino
aadd(aItem,SB1->B1_LOCPAD	) //Armazem Destino
aadd(aItem,""				) //EndereÃ§o Destino
aadd(aItem,""				) //Numero Serie
aadd(aItem,""				) //Lote
aadd(aItem,""				) //Sub-Lote
aadd(aItem,CTOD("")			) //Validade
aadd(aItem,0				) //Potencia
aadd(aItem,SH6->H6_QTDPROD	) //Quantidade
aadd(aItem,0				) ////Qt 2aUM
aadd(aItem,""				) //Estornado
aAdd(aItem," "				)//D3_NUMSEQ
aAdd(aItem,""				)//D3_LOTECTL
aAdd(aItem,cTod(" ")		)//D3_DTVALID
aAdd(aItem," "				)//D3_ITEMGRD
///  aAdd(aItem,CriaVar("D3_IDDCF",.f.))//D3_IDDCF   /// Retirado por Fabricio em 26/10/2020 -> Erro na rotina automática
aAdd(aItem," "				)//D3_OBSERVA

/*
Titulo     Campo      Tipo Tamanho Decimal
---------- ---------- ---- ------- -------
Prod.Orig. D3_COD      C        15       0
Desc.Orig. D3_DESCRI   C        30       0
UM Orig.   D3_UM       C         2       0
Armazem Or D3_LOCAL    C         2       0
Endereco O D3_LOCALIZ  C        15       0
Prod.Desti D3_COD      C        15       0
Desc.Desti D3_DESCRI   C        30       0
UM Destino D3_UM       C         2       0
Armazem De D3_LOCAL    C         2       0
Endereco D D3_LOCALIZ  C        15       0
Numero Ser D3_NUMSERI  C        20       0
Lote       D3_LOTECTL  C        10       0
Sub-Lote   D3_NUMLOTE  C         6       0
Validade   D3_DTVALID  D         8       0
Potencia   D3_POTENCI  N         6       2
Quantidade D3_QUANT    N        12       3
Qt 2aUM    D3_QTSEGUM  N        12       2
Estornado  D3_ESTORNO  C         1       0
Sequencia  D3_NUMSEQ   C         6       0
Lote Desti D3_LOTECTL  C        10       0
Validade D D3_DTVALID  D         8       0
Item Grade D3_ITEMGRD  C         3       0
Id DCF     D3_IDDCF    C         6       0
Observação D3_OBSERVA  C        30       0
*/

aadd(aAuto,aItem)								

MSExecAuto({|x,y| mata261(x,y)},aAuto,3)				

If lMsErroAuto	.and. Subs(Funname(),1,3)$"/MAT/VED/"		
	MostraErro()
EndIf		

Return



Static Function fVDReqMOD()
***************************
Local aSaveSH1:=SH1->(GetArea())

SH1->(DBSetOrder(1))
If SH1->(DBSeek(xFilial("SH1")+SH6->H6_RECURSO)).and.!Empty(SH1->H1_ZVDCC)
	fMovimenta(SH1->H1_ZVDCC)
Endif

RestArea(aSaveSH1)

Return


Static Function	fMovimenta()
****************************
Local aAutoIts:={}
Local cProdMod:="MOD"+SH1->H1_ZVDCC
Local cQuery:=""


If  SB1->(DBSeek(xFilial("SB1")+cProdMod))	
	
	
	cQuery += " SELECT SUM(D3_QUANT) REQMOD FROM "+RetSqlTab("SD3")+","+RetSqlTab("ZH6")
	cQuery += " WHERE ZH6_FILIAL = '"+xFilial("ZH6")+"' "
	cQuery += " 	AND ZH6_OP = '"+SH6->H6_OP+"' "			
	cQuery += " 	AND ZH6_OPERAC = '"+SH6->H6_OPERAC+"' "									
	cQuery += " 	AND ZH6_RESURS = '"+SH6->H6_RECURSO+"' "									
	cQuery += " 	AND ZH6_IDENT = ' ' "
	cQuery += " 	AND ZH6.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND D3_FILIAL = '"+xFilial("SD3")+"' "
	cQuery += " 	AND D3_OP = '"+SH6->H6_OP+"' "			
	cQuery += " 	AND D3_IDENT = '"+SH6->H6_IDENT+"' "									
	cQuery += " 	AND D3_COD = 'MOD"+SH1->H1_CCUSTO+"' "									
	cQuery += " 	AND SD3.D_E_L_E_T_ <> '*' AND D3_ESTORNO<>'S' "

	If Select("SH6MOD") <> 0
		SH6REC->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "SH6MOD" New

	If SH6MOD->REQMOD>0

		DbSelectArea("SD3")
		
		aAdd(aAutoIts,{"D3_DOC",NextNumero("SD3",2,"D3_DOC",.T.) ,Nil})
		
		aAdd(aAutoIts, {"D3_TM"      , "501"            , Nil})
		aAdd(aAutoIts, {"D3_EMISSAO" , dDataBase        , Nil})
		
		aAdd(aAutoIts, {"D3_COD"     , cProdMod		   	, Nil})
		aAdd(aAutoIts, {"D3_UM"      , SB1->B1_UM      	, Nil})
		aAdd(aAutoIts, {"D3_QUANT"   , SH6MOD->REQMOD  	, Nil})
		aAdd(aAutoIts, {"D3_LOCAL"   , SB1->B1_LOCPAD	, Nil})
		aAdd(aAutoIts, {"D3_OP"   	 , SH6MOD->REQMOD	, Nil})
		
		msExecAuto({|x,y| Mata240(x,y)},aAutoIts,3)
		
		If lMsErroAuto
			
			MostraErro()
		
		Endif
	
	Endif

Endif

Return





/*   ->>> Desabilitado por Fabricio Cargnin em 15/03/2017 : Rotina de retrabalho modelo antigo
	Local aAreas := {}

	Local cProduto	:= SH6->H6_PRODUTO
	Local cOp 		:= SH6->H6_OP
	Local nQtde 		:= SH6->H6_QTDPROD
	Local cLocal1		:= SH6->H6_LOCAL
	Local cLocPad	:= Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_LOCPAD")
	Local cOperac		:= SH6->H6_OPERAC
	Local lUlt		:= .F.
	Local cLocalRet	:= SuperGetMv("VM_LOCRET",.F.,"")
	Local cLocalRep	:= SuperGetMv("VM_LOCREP",.F.,"")

	AADD(aAreas, SH6->(GetArea()))
	AADD(aAreas, SC2->(GetArea()))
	AADD(aAreas, SG2->(GetArea()))
	AADD(aAreas, SD3->(GetArea()))
	
	DbSelectArea("SG2")
	DbSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
	DbGoTop()
	DbSeek(xFilial("SG2")+cProduto)

	While SG2->(!EoF()) .And. SG2->G2_FILIAL == xFilial("SG2") .And. SG2->G2_PRODUTO == cProduto

		//Verifica se é a última operação
		lUlt := cOperac >= SG2->G2_OPERAC

		SG2->(Dbskip())

	EndDo
	DbSelectArea("SC2")
	DbSetOrder(1)
	DbGoTop()

	If DbSeek(xFilial("SC2")+cOP) .And. !Empty(SC2->C2_OPORIG)

		If SC2->C2_TIPOOP == "T" 

			If Empty(cLocalRet)
				CLEARAREA(aAreas)
				Return
			EndIf

			Processa( {|| VEDREQUIT(cProduto, cLocalRet, nQtde, cOP, .F.) }, "Efetuando requisição de " + CValToChar(nQtde) + " na Ordem de Produção de Retrabalho " + cOP)
			Processa( {|| VEDREQUIT(cProduto, cLocPad, nQtde, cOP, .T.) }, "Efetuando devolução de quantidade padrão...")
			//Processa( {|| VEDREQUIT(cProduto, cLocal1, nQtde, cOP, .T.) }, "Efetuando ajustes de custo do apontamento...")
			If SH6->H6_PT == "T" //Quando for apontamento total, devolve o custo
				Processa( {|| VEDREQUIT2(cProduto, cLocPad, nQtde, cOP, .T.) }, "Efetuando devolução padrão...")
			EndIf

		ElseIf  SC2->C2_TIPOOP == "R"

			If Empty(cLocalRep)
				CLEARAREA(aAreas)
				Return
			EndIf

			Processa( {|| VEDREQUIR(cProduto, cLocalRep, nQtde, cOP, .F.) }, "Efetuando requisição de " + CValToChar(nQtde) + " na Ordem de Produção de Reprocesso " + cOP)
			
			If lUlt
				Processa( {|| VEDREQUIR(cProduto, cLocPad, nQtde, cOP, .T.) }, "Efetuando ajustes de custo do apontamento...")
			EndIf

			If SH6->H6_PT == "T" //Quando for apontamento total, devolve o custo
				Processa( {|| VEDREQUIR2(cProduto, cLocPad, nQtde, cOP, .T.) }, "Efetuando devolução de custo...")
			EndIf

			CAJABREOP(@lUlt, cProduto, cOperac) //Não permite que encerre a OP

		EndIf
		
		DbSelectArea("SB2")
		DbSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL
		DbGoTop()
		
		If DbSeek(xFilial("SB2")+"QR"+cProduto)
		
			RecLock("SB2", .F.)
				SB2->B2_SALPEDI := 0
			MsUnlock()
		
		EndIf

	EndIf

	If SH6->H6_QTDEREP > 0 .And. Empty(SC2->C2_OPORIG)

		CAJABREOP(@lUlt, cProduto, cOperac) //Não permite que encerre a OP

	EndIf

	If SH6->H6_LOCAL == "QR"		

		//Se for a última operação, limpa no QR
		If lUlt
			RestArea(aAreas[4]) //Retorna para o ponto da SD3 em que estava, ou seja, sua produção...
			VEDSD3()
		EndIf

	EndIf

	CLEARAREA(aAreas)

Return



Static Function VEDSD3()

	Local cTm := SuperGetMv("VM_MOVQR",.F.,"")
	Local _aItem := {}
	Local aMata250 := Array(2)

	lMSErroAuto := .F.

	If Empty(cTm)
		ShowHelpDlg ( "VM_MOVQR1", ;
					{"Parâmetro do movimento de requisição valorizada para acerto do armazém 'QR' não configurado"}, 5, ;
					{"Configure o parâmetro VM_MOVQR1 com o movimento de requisição valorizado"}, 5 )
	EndIf

	aMata250[1] := { {"D3_TM" ,cTm , NIL}, {"D3_EMISSAO" ,dDataBase, NIL} }
	aMata250[2] := {}

	AADD(_aItem, {"D3_FILIAL"	, SD3->D3_FILIAL	, NIL})
	AADD(_aItem, {"D3_COD" 		, SD3->D3_COD		, NIL})
	AADD(_aItem, {"D3_LOCAL" 	, SD3->D3_LOCAL		, NIL})
	AADD(_aItem, {"D3_UM" 		, SD3->D3_UM		, NIL})
	AADD(_aItem, {"D3_QUANT" 	, SD3->D3_QUANT		, NIL})
	AADD(_aItem, {"D3_CUSTO1" 	, SD3->D3_CUSTO1	, NIL})

	AADD(aMata250[2],_aItem)

	MSExecAuto({|x,y,z| MATA241(x,y,z)},aMata250[1],aMata250[2],3)

	BEGIN TRANSACTION

		If lMSErroAuto

			AutoGrLog("Erro ao efetuar o acerto das movimentações do armazém QR")
			AutoGrLog(Replicate("-",80))

			DisarmTransaction()
			MostraErro()
			RollBackSX8()
		Else
			ConfirmSX8()
		EndIf

	END TRANSACTION

Return

Static Function CAJABREOP(lUlt, cProduto, cOperac)

	DbSelectArea("SG2")
	DbSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
	DbGoTop()
	DbSeek(xFilial("SG2")+cProduto)

	While SG2->(!EoF()) .And. SG2->G2_FILIAL == xFilial("SG2") .And. SG2->G2_PRODUTO == cProduto

		//Verifica se é a última operação
		lUlt := cOperac >= SG2->G2_OPERAC

		SG2->(Dbskip())

	EndDo

	//Não pode finalizar, pois sendo a última o sistema faz isso
	If lUlt
		DbSelectArea("SH6")
		RecLock("SH6", .F.)
			SH6->H6_PT := "P"
		MsUnlock()

		DbSelectArea("SC2")
		RecLock("SC2", .F.)
			SC2->C2_DATRF := cToD("  /  /  ")
		MsUnlock()
	EndIf

Return

Static Function CLEARAREA(aAreas)

	Local nX := 0

	For nX := 1 To Len(aAreas)
		RestArea(aAreas[nX])
	Next nX

Return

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

Static Function VEDREQUIT2(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local cLocPad 	:= ""
	Local cDoc		:= ""
	Local nCusto	:= 0
	Local cCodigoTM	:= SuperGetMv("VM_MOVRET3",.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET3", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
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

	cDoc	:= CriaVar('D3_DOC')
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := VEDCUSTO(cOp)

	_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
	AADD(_aItem, {"D3_QUANT" 	,0 					,NIL}) //Não é para passar a quantidade, apenas o custo!
	AADD(_aItem, {"D3_OPRET"	,cOp				,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp				,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_CUSTO1"	,nCusto				,NIL})

	AADD(_aTotItem,_aItem)

	If nCusto > 0
		MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao
	EndIf

	If lMsErroAuto

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do retrabalho (VM_MOVRET3).")
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

Return

Static Function VEDCUSTO(cOp)

	Local nCusto := 0
	Local cAlias := GetNextAlias()
	Local cQuery := ""

	cQuery += "Select * From " + RetSqlName("SD3") + " SD3 "
	cQuery += "Where SD3.D_E_L_E_T_ = '' And D3_FILIAL = '" + xFilial("SD3") + "' "
	cQuery += "And D3_ESTORNO = '' And D3_OP = '" + cOp + "' "
	cQuery += "And Left(D3_CF,2) = 'RE' " //Apenas requisições

	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),cAlias,.T.,.F.)

	TCSetField(cAlias, "D3_CUSTO1", "N", TamSx3("D3_CUSTO1")[1], TamSx3("D3_CUSTO1")[2])

	While (cAlias)->(!EoF())

		nCusto += (cAlias)->D3_CUSTO1

	    (cAlias)->(DbSkip())

	EndDo

	If Select(cAlias) > 0
		DbSelectArea(cAlias)
		DbCloseArea()
	EndIf

Return nCusto

Static Function VEDREQUIR(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local nCusto	:= 0
	Local cLocPad := ""
	Local cDoc := ""
	Local cCodigoTM	:= SuperGetMv(IIF(lAjust, "VM_MOVREP1", "VM_MOVREP"),.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET", {"Parâmetro do movimento de requisição de retrabalho não configurado"}, 5, {"Configure o parâmetro VM_MOVRET com o movimento de requisição para retrabalho"}, 5 )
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

	AADD(_aItem, {"D3_COD" 	,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 				,NIL})
	AADD(_aItem, {"D3_QUANT" 	,nQtde	,NIL})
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

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do reprocesso" + IIF(lAjust, "VM_MOVREP1", "VM_MOVREP"))
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

Return

Static Function VEDREQUIR2(cCodProd, cLocal, nQtde, cOp, lAjust)

	Local _aCab1 	:= {}
	Local _aItem 	:= {}
	Local _atotitem	:= {}
	Local lRetorno	:= .T.
	Local cLocPad 	:= ""
	Local cDoc		:= ""
	Local nCusto	:= 0
	Local cCodigoTM	:= SuperGetMv("VM_MOVRET3",.F.,"")
	Local cUm		:= Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_UM")

	Private lMsErroAuto := .F.

	If Empty(cCodigoTM)
		ShowHelpDlg ( "VM_MOVRET3", {"Parâmetro do movimento de requisição de reprocesso não configurado"}, 5, {"Configure o parâmetro VM_MOVREP com o movimento de requisição para reprocesso"}, 5 )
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

	cDoc	:= CriaVar('D3_DOC')
	cLocPad := Posicione("SB1",1,xFilial("SB1")+cCodProd, "B1_LOCPAD")
	nCusto := VEDCUSTO(cOp)

	_aCab1 := {{"D3_DOC",cDoc,NIL}, {"D3_TM" ,cCodigoTM , NIL}, {"D3_EMISSAO" ,dDataBase, NIL}}

	AADD(_aItem, {"D3_COD" 		,cCodProd			,NIL})
	AADD(_aItem, {"D3_UM" 		,cUm 				,NIL})
	AADD(_aItem, {"D3_LOCAL" 	,cLocal 			,NIL})
	AADD(_aItem, {"D3_QUANT" 	,0					,NIL}) //Não é para passar a quantidade, apenas o custo!
	AADD(_aItem, {"D3_OPRET"	,cOp				,NIL})
	AADD(_aItem, {"D3_IDENT"	,cOp				,NIL})
	AADD(_aItem, {"D3_EMISSAO"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_DTLANC"	,dDataBase			,NIL})
	AADD(_aItem, {"D3_CUSTO1"	,nCusto				,NIL})

	AADD(_aTotItem,_aItem)

	If nCusto > 0
		MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3) //Inclusao
	EndIf

	If lMsErroAuto

		AutoGrLog(Replicate("-",80))
		AutoGrLog("Erro na transferência do reprocesso (VM_MOVRET3).")
		AutoGrLog("Documento: " + cDoc)
		AutoGrLog("Armazem: " + cLocal)
		AutoGrLog("Movimento: " + cCodigoTM)
		AutoGrLog("Produto: " + cCodProd)
		AutoGrLog(Replicate("-",80))

		Mostraerro()
		DisarmTransaction()

	EndIf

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

//Revisão 001 - FABRICIO E. RECHE - 24/04/2013 - Adicionada função CriaVar para geração do campo D3_DOC e aviso no log
//Revisão 002 - FABRICIO E. RECHE - 26/04/2013 - Adicionada verificação para apontamentos de uma única operação para reprocesso
//Revisão 003 - FABRICIO E. RECHE - 15/05/2013 - Adicionada função VEDREQUIR2 para devolução de custo do reprocesso
//Revisão 004 - FABRICIO E. RECHE - 11/06/2013 - Adicionado movimentação valorizada para remover o custo do armazem QR
//Revisão 005 - FABRICIO E. RECHE - 14/06/2013 - Removida função de devolução de valor para o armazem QR no retrabalho

*/

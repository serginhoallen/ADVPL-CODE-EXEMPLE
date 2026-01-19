#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE 'MATA200.CH'

User Function KATA200()

	Local aArea    := GetArea()
	Local cCodOrig := Criavar("G1_COMP" ,.F.)
	Local cCodDest := Criavar("G1_COMP" ,.F.)
	Local cGrpOrig := Criavar("G1_GROPC",.F.)
	Local cGrpDest := Criavar("G1_GROPC",.F.)
	Local cOpcOrig := Criavar("G1_OPC"  ,.F.)
	Local cOpcDest := Criavar("G1_OPC"  ,.F.)
	Local cQtdOrig := Space(50)
	Local cQtdDest := Space(50)

	Local oSay,oSay2
	Local lOk:=.F.

	SetPrvt("oDlg1","oBtn1","oBtn2","oGrp1","oSay1","oSay2","oSay3","oSay4","oGet1","oGet2","oGet3","oGet4")
	SetPrvt("oSay5","oSay6","oSay7","oSay8","oGet5","oGet6","oGet7","oGet8")

	oDlg1      := MSDialog():New( 129,221,430,1280,"Substituiçao de Componente",,,.F.,,,,,,.T.,,,.T. )
	oBtn1      := TButton():New( 004,476,"Confirmar",oDlg1,{||lOk:= K200PrSubs(cCodOrig,cGrpOrig,cOpcOrig,cQtdOrig,cCodDest,cGrpDest,cOpcDest,cQtdDest)},044,020,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 004,420,"Cancelar",oDlg1,{||oDlg1:End()},052,020,,,,.T.,,"",,,,.F. )
	oGrp1      := TGroup():New( 028,008,072,524,"Componente Original",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay1      := TSay():New( 048,012,{||"Componente"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2      := TSay():New( 048,200,{||"Grupo Opcio."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
	oSay3      := TSay():New( 048,288,{||"Item Opcion."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
	oSay4      := TSay():New( 048,376,{||"Quantidade"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGet1      := TGet():New( 044,052,{|u| If(PCount()>0,cCodOrig:=u,cCodOrig)},oGrp1,144,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cCodOrig",,)
	oGet2      := TGet():New( 044,236,{|u| If(PCount()>0,cGrpOrig:=u,cGrpOrig)},oGrp1,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGrpOrig",,)
	oGet3      := TGet():New( 044,324,{|u| If(PCount()>0,cOpcOrig:=u,cOpcOrig)},oGrp1,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cOpcOrig",,)
	oGet4      := TGet():New( 044,412,{|u| K200Quant(cCodOrig,cQtdOrig,cCodDest,cQtdDest)},cQtdOrig,,,oGrp1,076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"",,,,,,)
	oGrp2      := TGroup():New( 092,008,136,524,"Novo Componente",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay5      := TSay():New( 116,012,{||"Componente"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay6      := TSay():New( 116,200,{||"Grupo Opcio."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay7      := TSay():New( 116,288,{||"Item Opcion."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay8      := TSay():New( 116,376,{||"Quantidade"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGet5      := TGet():New( 112,052,{|u| If(PCount()>0,cCodDest:=u,cCodDest)},oGrp2,144,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cCodDest",,)
	oGet6      := TGet():New( 112,236,{|u| If(PCount()>0,cGrpDest:=u,cGrpDest)},oGrp2,036,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGrpDest",,)
	oGet7      := TGet():New( 112,324,{|u| If(PCount()>0,cOpcDest:=u,cOpcDest)},oGrp2,036,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cOpcDest",,)
	oGet8      := TGet():New( 112,408,{|u| If(PCount()>0,cQtdDest:=u,cQtdDest)},oGrp2,080,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cQtdDest",,)

	oDlg1:Activate(,,,.T.)

	If lOk
		Processa({|| u_K200PrSubs(cCodOrig,cGrpOrig,cOpcOrig,cQtdOrig,cCodDest,cGrpDest,cOpcDest,cQtdDest) })
	EndIf

Return

Static Function K200Quant(cCodOrig,cQtdOrig,cCodDest,cQtdDest)
	Local SOSV := GetNextAlias()
	Local SOSB := GetNextAlias()
	Local cQuery

	If !EMPTY(cCodOrig) .And. Empty(cQtdOrig)
		cQuery :="SELECT G1_COD, G1_COMP, G1_GROPC, G1_OPC, G1_QUANT"
		cQuery +=" FROM "+RetSqlName('SG1')+""
		cQuery +=" WHERE G1_COD ='"+alltrim(cCodOrig)+"'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SOSB,.T.,.T.)

		cQtdOrig := (SOSB)->G1_QUANT

		Return
	Endif

	If !EMPTY(cCodDest) .And. Empty(cQtdDest)
		cQuery :="SELECT G1_COD, G1_COMP, G1_GROPC, G1_OPC, G1_QUANT"
		cQuery +=" FROM "+RetSqlName('SG1')+""
		cQuery +=" WHERE G1_COD ='"+Alltrim(cCodDest)+"'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SOSV,.T.,.T.)

		cQtdDest := (SOSV)->G1_QUANT

		Return
	Endif

Return

Static Function K200PrSubs(cCodOrig,cGrpOrig,cOpcOrig,cQtdOrig,cCodDest,cGrpDest,cOpcDest,cQtdDest)

	Local cFilSG1     := ""
	Local cQrySG1     := ""
	Local aIndexSG1   := {}
	Local aBackRotina := MenuDef()

	Local lPyme:= Iif(Type("__lPyme") <> "U",__lPyme,.F.)
	Local lRevAut := SuperGetMv("MV_REVAUT",.F.,.F.)
	Local oTrocaSg1
	Local nI
	Local cQuery
	Local aFields 			:= {}
	Local aCampos			:= {}
	Local aStruct			:= {}
	Local nCont				:= 0

	Local cQuery
	Local SSOX   := GetNextAlias()
	Local SSOZ   := GetNextAlias()

	Private cAliasQry 		:= ""
	PRIVATE cAliasTemp 	  	:= ""

	Default cSeqOrig := Nil

	PRIVATE cCodOrig2  := cCodOrig
	PRIVATE aDadosOrig := {cCodOrig,cGrpOrig,cOpcOrig,cQtdOrig,cSeqOrig}

	PRIVATE aDadosDest:= {cCodDest,cGrpDest,cQtdDest,cOpcDest}
	PRIVATE cMarca200 := ThisMark()
	PRIVATE cCadastro := OemToAnsi(STR0050)
	PRIVATE aRotina   :=  {  {"Substituir"," Processa({|| U_K200DoSub()}, 'Substituindo componentes  ... ' ) ", 0 , 1}}
	Private oMark

	cCodOrig := Alltrim(cCodOrig)
	cGrpOrig := Alltrim(cGrpOrig)
	cOpcOrig := Alltrim(cOpcOrig)
	cQtdOrig := Alltrim(cQtdOrig)

	cCodDest := Alltrim(cCodDest)
	cGrpDest := Alltrim(cGrpDest)
	cOpcDest := Alltrim(cOpcDest)
	cQtdDest := Alltrim(cQtdDest)

	If !isnumeric(cQtdOrig)
		Alert("O campo quantiade deve ser preenchido somente com numeros")
		Return.F.
	EndIf

	If !isnumeric(cQtdDest)
		Alert("O campo quantiade deve ser preenchido somente com numeros")
		Return.F.
	EndIf

	IF Val(cQtdOrig) > 0 .AND. Val(cQtdDest) > 0

		If !EMPTY(cCodOrig) .AND. !EMPTY(cQtdOrig)
			cQuery :="SELECT G1_COD, G1_COMP, G1_GROPC, G1_OPC, G1_QUANT"
			cQuery +=" FROM "+RetSqlName('SG1')+""
			cQuery +=" WHERE G1_COD ='"+alltrim(cCodOrig)+"'"
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SSOX,.T.,.T.)

			If Val(cQtdOrig) > (SSOX)->G1_QUANT
				Alert("Quantidade inserida no Componente "+(SSOX)->G1_COD+" Original é maior que a quantidade do componente, quantidade da estrutura disponivel = "+cValToChar((SSOX)->G1_QUANT))
				Return.F.
			EndIf

		EndIf

		If !EMPTY(cCodDest) .AND. !EMPTY(cQtdDest)
			cQuery :="SELECT G1_COD, G1_COMP, G1_GROPC, G1_OPC, G1_QUANT"
			cQuery +=" FROM "+RetSqlName('SG1')+""
			cQuery +=" WHERE G1_COD ='"+Alltrim(cCodDest)+"'"
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SSOZ,.T.,.T.)

			If Val(cQtdDest) > (SSOZ)->G1_QUANT
				Alert("Quantidade inserida no Novo Componente é maior que a quantidade do componente,  quantidade da estrutura disponivel = "+cValToChar((SSOX)->G1_QUANT))
				Return.F.
			EndIf

		EndIf

	EndIf

	if !l200Auto

		cAliasQry 		:= GetNextAlias()
		cAliasTemp 	  	:= GetNextAlias()
		oTrocaSg1 		:= FWTemporaryTable():New(cAliasTemp)

		//Campos da Tabela Temporaria
		aCampos :=  {;
			{"G1_OK"		,"C", TAMSX3("G1_OK")[1]		,0						},;
			{"G1_FILIAL"	,"C", TAMSX3("G1_FILIAL")[1]	,TAMSX3("G1_FILIAL")[2]	},;
			{"G1_COD"		,"C", TAMSX3("G1_COD")[1]		,TAMSX3("G1_COD")[2]	},;
			{"G1_DESC"		,"C", TAMSX3("G1_DESC")[1]		,TAMSX3("G1_DESC")[2]	},;
			{"G1_COMP"		,"C", TAMSX3("G1_COMP")[1]		,TAMSX3("G1_COMP")[2]	},;
			{"G1_DESC2"		,"C", TAMSX3("G1_DESC")[1]		,TAMSX3("G1_DESC")[2]	},;
			{"G1_TRT"		,"C", TAMSX3("G1_TRT")[1]		,TAMSX3("G1_TRT")[2]	},;
			{"G1_QUANT"		,"N", TAMSX3("G1_QUANT")[1]		,TAMSX3("G1_QUANT")[2]	},;
			{"G1_PERDA"		,"N", TAMSX3("G1_PERDA")[1]	    ,TAMSX3("G1_PERDA")[2]	},;
			{"G1_POTENCI"	,"N", TAMSX3("G1_POTENCI")[1]	,TAMSX3("G1_POTENCI")[2]},;
			{"G1_REC"		,"N", 8							,0						}}

		//Campos que vão aparecer na GRID.
		aFieldG :=  {;
			{"Filial"		,"G1_FILIAL"	,"C", TAMSX3("G1_FILIAL")[1]	,TAMSX3("G1_FILIAL")[2]	,""},;
			{"Codigo"		,"G1_COD"		,"C", TAMSX3("G1_COD")[1]		,TAMSX3("G1_COD")[2]	,""},;
			{"Descrição"	,"G1_DESC"		,"C", TAMSX3("G1_DESC")[1]		,TAMSX3("G1_DESC")[2]	,""},;
			{"Componente" 	,"G1_COMP"		,"C", TAMSX3("G1_COMP")[1]		,TAMSX3("G1_COMP")[2]	,""},;
			{"Descrição"	,"G1_DESC2"		,"C", TAMSX3("G1_DESC")[1]		,TAMSX3("G1_DESC")[2]	,""},;
			{"Sequencia"	,"G1_TRT"		,"C", TAMSX3("G1_TRT")[1]		,TAMSX3("G1_TRT")[2]	,""},;
			{"Quantidade"	,"G1_QUANT"		,"N", TAMSX3("G1_QUANT")[1]		,TAMSX3("G1_QUANT")[2]	,""},;
			{"Indice Perda"	,"G1_PERDA"		,"N", TAMSX3("G1_PERDA ")[1]	,TAMSX3("G1_PERDA")[2]	,""},;
			{"Potencia"		,"G1_POTENCI"	,"N", TAMSX3("G1_POTENCI")[1]	,TAMSX3("G1_POTENCI")[2],""}}

		oTrocaSg1:SetFields( aCampos )
		oTrocaSg1:AddIndex("IND", {"G1_FILIAL","G1_COD","G1_COMP"} )

		oTrocaSg1:Create()

		//Query Busca dados para alimentar grid MarkBrowse
		//PERSONALIZAÇAO KLL
		cQuery := " SELECT G1_FILIAL, G1_COD, G1_COMP, G1_TRT, G1_QUANT, G1_PERDA, G1_POTENCI, R_E_C_N_O_ REC  "
		cQuery += " FROM "+ RETSQLNAME("SG1") + " SG1 "
		cQuery += " WHERE " + RetSqlCond("SG1")
		cQuery += " And G1_COMP='"+cCodOrig+"'"
		cQuery += " AND G1_FIM >= '"+DTOS(DATE())+"' " //KLL - APENAS REVISÕES ATIVAS HOJE
		//cQuery += " AND G1_COD = '0797428402' " //APAGAR APENAS PARA TESTES

		If !lPyme
			cQuery += " And G1_GROPC='"+cGrpOrig+"'"
			cQuery += " And G1_OPC='"+cOpcOrig+"'"
		EndIf

		If !IsProdProt(cCodOrig) .And. !IsProdProt(cCodDest)
			cQuery += " And 1 = 1 "
		Else
			cQuery += " And 1 = 2 "
		Endif

		cQuery += " AND (SELECT COUNT(*) FROM "+RetSqlName('SB1')+" SB1 WHERE B1_COD=G1_COD AND (B1_REVATU=G1_REVFIM OR G1_REVFIM='ZZZ') AND "
		cQuery +=  RetSqlCond("SB1") +   ") > 0"

		MPSysOpenQuery( cQuery, cAliasQry )

		DbSelectArea(cAliasQry)

		while (cAliasQry)->(!eof())

			RECLOCK(cAliasTemp, .T.)
			REPLACE (cAliasTemp)->G1_FILIAL		WITH 	(cAliasQry)->G1_FILIAL
			REPLACE (cAliasTemp)->G1_COD		WITH 	(cAliasQry)->G1_COD
			REPLACE (cAliasTemp)->G1_COMP		WITH 	(cAliasQry)->G1_COMP
			REPLACE (cAliasTemp)->G1_DESC		WITH 	POSICIONE('SB1',1,XFILIAL('SB1')+(cAliasQry)->G1_COD,'B1_DESC')
			REPLACE (cAliasTemp)->G1_DESC2		WITH 	POSICIONE('SB1',1,XFILIAL('SB1')+(cAliasQry)->G1_COMP,'B1_DESC')
			REPLACE (cAliasTemp)->G1_TRT		WITH 	(cAliasQry)->G1_TRT
			REPLACE (cAliasTemp)->G1_QUANT		WITH 	(cAliasQry)->G1_QUANT
			REPLACE (cAliasTemp)->G1_PERDA		WITH 	(cAliasQry)->G1_PERDA
			REPLACE (cAliasTemp)->G1_POTENCI	WITH 	(cAliasQry)->G1_POTENCI
			REPLACE (cAliasTemp)->G1_REC		WITH 	(cAliasQry)->REC
			(cAliasTemp)->(MSUNLOCK())

			(cAliasQry)->(dbskip())
		Enddo

		dbSelectArea(cAliastemp)
		dbSetOrder(1)
		dbGoTop()

		If (cAliastemp)->(Eof())
			If !IsBlind()
				MsgInfo("Nenhuma estrutura em revisão atual possui o produto de Origem para substituição.","KATA200-Substituição de Componentes")
			Endif
		Else

			oMark := FWMarkBrowse():New()
			oMark:SetAlias(cAliastemp)
			oMark:SetTemporary(.T.)
			oMark:SetDescription( OemToAnsi(STR0050) )
			oMark:SetFieldMark("G1_OK")
			oMark:SetFields(aFieldG)
			oMark:SetAllMark({|| U_k200AllMark()})

			oMark:Activate()

		EndIf
	else
		K200DoSub()
	Endif

	aRotina:=ACLONE(aBackRotina)

	if !l200Auto
		oTrocaSg1:Delete()
		(cAliasQry)->(dbCloseArea())
	endif

Return Nil

//Grava a substituicao dos componentes
//Sintaxe   ³ K200DoSub(ExpC1,ExpN1,ExpN2,ExpC2,ExpC3,ExpL1)
//ExpC1 = Alias do arquivo	              (OPC)               
//ExpN1 = Numero do registro             (OPC)               
//ExpN2 = Numero da opcao selecionada    (OPC)               
//ExpC2 = Marca para substituicao                           
//ExpL1 = Inverte marcacao                                   

User Function K200DoSub(cAlias,nRecno,nOpc,cMarca200,lInverte)
	Local aRecnosSG1:= {}
	Local aRecnosSGF:= {}
	Local aRecnoSEM := {}
	Local aAreaSGF	:= SGF->(GetArea())
	Local lRet		:= .F.
	Local nRecnoSGF
	Local nz := 0
	Local nI := 0
	Local aOrdens := {}
	Local lRevAut   := SuperGetMv("MV_REVAUT",.F.,.F.)
	Local cRevProd  := ""

	Local cFiltro   := ""
	Local cTRT      := ''
	Local nQuant    := 0
	Local cQuery    := ''
	Local cQuery2   := ''
	Local cAliasTmp := GetNextAlias()
	Local aAtualiza := {}

	Local cFilSG1 := ""

	Local lBkpInc := INCLUI
	Local lBkpAlt := ALTERA
	Local nTotal  := 0
	Local nError  := 0
	Local nSucess := 0
	Local cCodPai := ""
	Local lProc   := .F.
	Local aDadosInt := {}
	Local nJ        := 0
	Local cAliasRev := ""
	Local cLocProc  := GetMvNNR('MV_LOCPROC','99')
	Local cLocal
	Local lAltEmp   := .F.
	Local nPos      := 0

	Local aErrEstrut := {}
	Local lAtualiza := .F.

	Local cCodOrig:=Criavar("G1_COMP",.F.),cCodDest:=Criavar("G1_COMP",.F.)
	Local cOpcOrig:=Criavar("C2_OPC",.F.),cGrpOrig := ''
	Local lRvSBZ 	:= lPCPREVATU .And. SuperGetMV("MV_ARQPROD",.F.,"SB1") == 'SBZ' // Validade se utiliza Revisao pela tabela SBZ
	Local cMark		:= ""
	Local aRectemp	:= {}
	Local ntemp		:= 0

	Private aIntegPPI := {}
	Private _cArqProd := SuperGetMV("MV_ARQPROD",.F.,"SB1")

	If Type("lMsErroAuto") == "U"
		Private lMsErroAuto := .F.
	EndIF

	Pergunte('MTA200', .F.)

	If l200Auto
		lRet := .T.
		For nI := 1 to len(aAutoItens)

			SG1->(dbSetOrder(2))
			If SG1->(dbSeek(xFilial("SG1")+aDadosOrig[1]+aAutoItens[nI,2]))
				While SG1->(!Eof()) .And. SG1->G1_FILIAL == xFilial("SG1") .And. SG1->G1_COMP == aDadosOrig[1] .And. SG1->G1_COD == aAutoItens[nI,2]

					If aDadosOrig[4] != Nil .And. SG1->G1_TRT != aDadosOrig[4]
						SG1->(dbSkip())
						Loop
					EndIf

					lRet := k200VldOper(aRecnosSGF,aRecnoSEM)
					If !lRet
						Exit
					EndIf

					AADD(aRecnosSG1,SG1->(Recno()))
					SG1->(dbSkip())
				EndDo
				If !lRet
					Exit
				EndIf
			Endif
		Next nI
	Else

		SGF->(dbSetOrder(2))

		dbSelectArea(cAliastemp)
		(cAliastemp)->(dbgotop())

		nTotReg := Contar(cAliastemp,"!Eof()")
		(cAliastemp)->(DbGoTop())

		cMark := oMark:Mark()
		While (cAliastemp)->(!Eof()) .And. (cAliastemp)->G1_FILIAL == xFilial("SG1")

			IncProc()

			// Verifica os registros marcados para substituicao
			If (cAliastemp)->G1_OK == cMark
				lRet := .T.
				SG1->(DbGoTo((cAliastemp)->G1_REC))
				lRet := k200VldOper(aRecnosSGF,aRecnoSEM)

				If !lRet
					Exit
				EndIf

				AADD(aRecnosSG1,(cAliastemp)->G1_REC )  // Itens Alterados
				AADD(aRectemp,(cAliastemp)->(RECNO()) ) // Guarda Itens Alterados para excluir da temporaria quando reabrir o MarkBrowse
			EndIf
			(cAliastemp)->(dbSkip())
		EndDo

	EndIf

	If lRet

		For nz := 1 to Len(aRecnoSEM)
			SG1->(dbGoTo(aRecnoSEM[nz]))

			dbSelectArea('SC2')
			SC2->(dbSetOrder(2))
			if SC2->(dbSeek(xFilial('SC2')+SG1->G1_COD))
				While SC2->(!Eof()) .AND. SC2->C2_PRODUTO == SG1->G1_COD

					if A650DefLeg(1) .OR. A650DefLeg(2) // Prevista ou em aberto
						dbSelectArea('SD4')
						SD4->(dbSetOrder(1))
						IF SD4->(dbSeek(xFilial('SD4')+SG1->G1_COMP+Padr(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,TamSX3('D4_OP')[1])+SG1->G1_TRT))
							While SD4->(!EOF()) .AND. SD4->D4_COD == SG1->G1_COMP .AND.;
									SD4->D4_OP == Padr(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,TamSX3('D4_OP')[1]) .AND.;
									SD4->D4_TRT == SG1->G1_TRT

								nResult := aScan(aOrdens,{|x| x[2] == SD4->D4_OP})

								if nResult == 0
									aAdd(aOrdens,{.T.,SD4->D4_OP, SC2->C2_PRODUTO, {SD4->(Recno())}, .F., SG1->(Recno())})
								Else
									aadd(aOrdens[nResult][4],SD4->(Recno()))
								Endif

								SD4->(dbSkip())
							End
						Endif
					Endif

					SC2->(dbSkip())
				End
			Endif
		Next

		// Grava a substituicao de componentes
		IF !lRevAut
			cGrpOrig := aDadosDest[2]
			cCodOrig := cCodOrig2
			cOpcOrig := aDadosDest[3]
			cCodDest := aDadosDest[1]
			If Len(aRecnosSG1) < 1001 .And. Len(aRecnosSG1) > 0  //tratamento para oracle pois tem limite de 1000 itens no "IN"
				cQuery2 := " WHERE G1_COD <> '"+aDadosDest[1]+"' AND R_E_C_N_O_ IN ("
				For nz:=1 to Len(aRecnosSG1)
					If nz > 1
						cQuery2+= ","
					EndIf
					cQuery2+= "'"+Str(aRecnosSG1[nz],10,0)+"'"
				Next nz
				cQuery2 += ")"

				// Primeiro busca os registros que serão alterados
				cQuery := "SELECT SG1.G1_COD, SG1.R_E_C_N_O_, "
				If "G1_REVINI+G1_REVFIM" $ FWX2Unico("SG1")
					cQuery += " (SELECT COUNT(SG12.G1_COD) "
					cQuery += "    FROM " + RetSqlName("SG1") + " SG12 "

					If  lRvSBZ // revisao pela sbz
						cQuery += "	LEFT JOIN " + RetSqlName("SBZ") + " SBZ ON SBZ.BZ_FILIAL = '" + xFilial('SBZ')+ "'  AND SBZ.D_E_L_E_T_ = ' ' "
					Else
						cQuery += "	LEFT JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1')+ "' AND SB1.D_E_L_E_T_ = ' ' "
					EndIf
					cQuery += "   WHERE SG12.G1_FILIAL  = '" + xFilial('SG1')+ "' "
					cQuery += "     AND SG12.G1_COD     = SG1.G1_COD "
					cQuery += "     AND SG12.G1_COMP    = '"+aDadosDest[1]+"' "
					cQuery += "     AND SG12.G1_TRT     = SG1.G1_TRT "

					IF lRvSBZ
						cQuery += " 	AND SBZ.BZ_COD = SG1.G1_COD "
					ELSE
						cQuery += " 	AND SB1.B1_COD = SG1.G1_COD "
					ENDIF

					cQuery += " 	  AND SG12.D_E_L_E_T_ = ' ' "
					If lRvSBZ // revisao pela sbz
						cQuery += "	AND SBZ.BZ_REVATU BETWEEN SG12.G1_REVINI AND SG12.G1_REVFIM "
					Else
						cQuery += "	AND SB1.B1_REVATU BETWEEN SG12.G1_REVINI AND SG12.G1_REVFIM "
					EndIf
					cQuery += "	) EXISTE "
				Else
					cQuery += " (SELECT COUNT(SG12.G1_COD) "
					cQuery += "    FROM " + RetSqlName("SG1") + " SG12 "
					cQuery += "   WHERE SG12.G1_FILIAL  = '" + xFilial('SG1')+ "' "
					cQuery += "     AND SG12.G1_COD     = SG1.G1_COD "
					cQuery += "     AND SG12.G1_COMP    = '"+aDadosDest[1]+"' "
					cQuery += "     AND SG12.G1_TRT     = SG1.G1_TRT "
					cQuery += " 	  AND SG12.D_E_L_E_T_ = ' ' "
					cQuery += "	) EXISTE "
				EndIf
				cQuery += "FROM " + RetSqlName("SG1") + " SG1 "
				cQuery += cQuery2

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

				While (cAliasTmp)->(!EOF())

					If (cAliasTmp)->EXISTE > 0
						AADD(aErrEstrut, {(cAliasTmp)->G1_COD,"Componente já Cadastrado na Estrutura."}) //"Componente já Cadastrado na Estrutura."
						(cAliasTmp)->(dbSkip())
						Loop
					EndIf
					aadd(aAtualiza,(cAliasTmp)->R_E_C_N_O_)

					(cAliasTmp)->(dbSkip())
				End

				(cAliasTmp)->(dbCloseArea())

				If Len(aAtualiza) > 0
					// Depois atualiza
					cQuery := "UPDATE "
					cQuery += RetSqlName("SG1")+" "
					cQuery += "SET G1_COMP = '"+aDadosDest[1]+"' , G1_GROPC = '"+aDadosDest[2]+"' , G1_OPC = '"+aDadosDest[3]+"'"
					cQuery += " WHERE G1_COD <> '"+aDadosDest[1]+"' AND R_E_C_N_O_ IN ("
					For nz:=1 to Len(aAtualiza)
						If nz > 1
							cQuery += ","
						EndIf
						cQuery += "'"+Str(aAtualiza[nz],10,0)+"'"
					Next nz
					cQuery += ")"

					TcSqlExec(cQuery)
				EndIf
			Else
				For nz:=1 to Len(aRecnosSG1)
					lAtualiza := .F.
					cQuery2 := " WHERE G1_COD <> '"+aDadosDest[1]+"' AND R_E_C_N_O_ = "
					cQuery2 += "'"+Str(aRecnosSG1[nz],10,0)+"'"
					// Primeiro busca os registros que serão alterados
					cQuery := "SELECT SG1.G1_COD, SG1.R_E_C_N_O_, "
					If "G1_REVINI+G1_REVFIM" $ FWX2Unico("SG1")
						cQuery += " (SELECT COUNT(SG12.G1_COD) "
						cQuery += "    FROM " + RetSqlName("SG1") + " SG12 "
						If lRvSBZ
							cQuery += "	LEFT JOIN " + RetSqlName("SBZ") + " SBZ ON SBZ.BZ_FILIAL = '" + xFilial('SBZ')+ "' AND SBZ.BZ_COD = SG1.G1_COD AND SBZ.D_E_L_E_T_ = ' ' "
						Else
							cQuery += "	LEFT JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1')+ "'  AND SB1.D_E_L_E_T_ = ' ' "
						EndIf
						cQuery += "   WHERE SG12.G1_FILIAL  = '" + xFilial('SG1')+ "' "
						cQuery += "     AND SG12.G1_COD     = SG1.G1_COD "
						cQuery += "     AND SG12.G1_COMP    = '"+aDadosDest[1]+"' "
						cQuery += "     AND SG12.G1_TRT     = SG1.G1_TRT "

						IF lRvSBZ
							cQuery += " 	AND SBZ.BZ_COD = SG1.G1_COD "
						ELSE
							cQuery += " 	AND SB1.B1_COD = SG1.G1_COD "
						ENDIF

						cQuery += " 	  AND SG12.D_E_L_E_T_ = ' ' "
						If lPCPREVATU .And. _cArqProd == 'SBZ'
							cQuery += "	AND SBZ.BZ_REVATU BETWEEN SG12.G1_REVINI AND SG12.G1_REVFIM "
						Else
							cQuery += "	AND SB1.B1_REVATU BETWEEN SG12.G1_REVINI AND SG12.G1_REVFIM "
						EndIf
						cQuery += "	) EXISTE "
					Else
						cQuery += " (SELECT COUNT(SG12.G1_COD) "
						cQuery += "    FROM " + RetSqlName("SG1") + " SG12 "
						cQuery += "   WHERE SG12.G1_FILIAL  = '" + xFilial('SG1')+ "' "
						cQuery += "     AND SG12.G1_COD     = SG1.G1_COD "
						cQuery += "     AND SG12.G1_COMP    = '"+aDadosDest[1]+"' "
						cQuery += "     AND SG12.G1_TRT     = SG1.G1_TRT "
						cQuery += " 	  AND SG12.D_E_L_E_T_ = ' ' "
						cQuery += "	) EXISTE "
					EndIf
					cQuery += "FROM " + RetSqlName("SG1") + " SG1 "
					cQuery += cQuery2

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

					While (cAliasTmp)->(!EOF())
						If (cAliasTmp)->EXISTE > 0
							AADD(aErrEstrut, {(cAliasTmp)->G1_COD,"Componente já Cadastrado na Estrutura."}) //"Componente já Cadastrado na Estrutura."
							(cAliasTmp)->(dbSkip())
							Loop
						EndIf

						aadd(aAtualiza,(cAliasTmp)->R_E_C_N_O_)
						lAtualiza := .T.

						(cAliasTmp)->(dbSkip())
					End

					(cAliasTmp)->(dbCloseArea())

					If lAtualiza
						// Depois atualiza
						cQuery := "UPDATE "
						cQuery += RetSqlName("SG1")+" "
						cQuery += "SET G1_COMP = '"+aDadosDest[1]+"' , G1_GROPC = '"+aDadosDest[2]+"' , G1_OPC = '"+aDadosDest[3]+"'"
						cQuery += cQuery2

						TcSqlExec(cQuery)
					EndIf
				Next nz
			EndIf
		Else
			dbSelectArea("SG1")
			cFiltro := SG1->(dbFilter())
			SG1->(dbClearFilter())

			For nz:=1 to Len(aRecnosSG1)

				//POSICIONA NO REGISTRO DA SG1 PARA PEGAR O PRODUTO PAI E AS INFORMAÇÕES PARA GRAVAR O REGISTRO NOVO
				SG1->(dbGoto(aRecnosSG1[NZ]))

				//PELO PRODUTO PAI, POSICIONA A SB1, SALVA O VALOR DA REVISÃO E INCREMENTA
				SB1->(dbSeek(xFilial("SB1")+SG1->G1_COD))

				//PEGA REVISÃO
				cRevProd :=IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU) //SB1->B1_REVATU
				cGrpOrig := aDadosDest[2]
				cCodOrig := cCodOrig2
				cOpcOrig := aDadosDest[3]
				cCodDest := aDadosDest[1]

				lIgnora := .f.
				cAvisos := ""

				If SG1->(dbSeek(xFilial("SG1")+SB1->B1_COD+cCodDest+SG1->G1_TRT))

					If SG1->G1_REVFIM > cRevProd //Revisão maior que a atual?!
						cAvisos += "Prod. " + ALLTRIM(SB1->B1_COD) + " - Comp. " + alltrim(cCodDest) + " - Tem revisão inconsistente ... " + ENTER
					EndIf

				EndIf

				//Retorna para o registro correto da SG1.
				SG1->(dbGoto(aRecnosSG1[NZ]))

				//Grava o Fim na data de hoje
				RecLock("SG1",.f.)
				SG1->G1_FIM := dDatabase -1
				MsUnlock()

				IF lPCPREVTAB
					PCPREVTAB(SB1->B1_COD,Soma1(cRevProd) )
				ELSE
					//ATUALIZA REVISÃO DA SB1 - G1_COD (PRODUTO PAI)
					Reclock("SB1",.F.)
					Replace B1_REVATU With Soma1(cRevProd)
					MsUnlock()
				ENDIF

				aadd(aAtualiza,aRecnosSG1[NZ])

				//PEGA INFORMAÇÕES DA SG1 PARA CRIAR NOVO REGISTRO
				aDadosG1 := {SG1->G1_COD,;
					aDadosDest[1],;
					SG1->G1_TRT,;
					SG1->G1_QUANT,;
					SG1->G1_PERDA,;
					Date(),;
					STOD("20491231"),;
					SG1->G1_OBSERV,;
					SG1->G1_FIXVAR,;
					aDadosDest[2],;
					aDadosDest[3],;
					Soma1(cRevProd),;
					Soma1(cRevProd),;
					SG1->G1_NIV,;
					SG1->G1_NIVINV,;
					SG1->G1_POTENCI,;
					SG1->G1_OK,;
					SG1->G1_VECTOR,;
					SG1->G1_TIPVEC,;
					SG1->G1_VLCOMPE}

				//ATUALIZA A REVISAO FINAL DOS DEMAIS COMPONENTES
				cQuery := " SELECT SG1.R_E_C_N_O_ G1REC "
				cQuery +=   " FROM " + RetSqlName("SG1") + " SG1 "
				cQuery +=  " WHERE SG1.D_E_L_E_T_ = ' ' "
				cQuery +=    " AND SG1.G1_FILIAL = '" + xFilial("SG1") + "' "
				cQuery +=    " AND SG1.G1_COD    = '" + aDadosG1[1] + "' "
				cQuery +=    " AND SG1.R_E_C_N_O_ <> " + cValToChar(aRecnosSG1[NZ])

				cQuery := ChangeQuery(cQuery)

				cAliasRev := GetNextAlias()

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasRev,.T.,.T.)

				While (cAliasRev)->(!Eof())
					SG1->(dbGoTo((cAliasRev)->(G1REC)))

					If SG1->(RecNo()) == aRecnosSG1[NZ] .Or. SG1->G1_REVFIM != cRevProd
						(cAliasRev)->(dbSkip())
						Loop
					EndIf

					Reclock("SG1",.F.)
					Replace SG1->G1_REVFIM With aDadosG1[13]
					SG1->(MsUnlock())

					(cAliasRev)->(dbSkip())
				End
				(cAliasRev)->(dbCloseArea())

				A200RevisG5(aDadosG1[1],,lRevAut)

				//CRIA UM REGISTRO COM O COMPONENTE DESTINO, COM REVISAO INICIAL IGUAL A NOVA REVISAO CRIADA
				Reclock("SG1",.T.)
				Replace G1_FILIAL  With xFilial("SG1")
				Replace G1_COD     With aDadosG1[1]
				Replace G1_COMP    With aDadosG1[2]
				Replace G1_TRT     With aDadosG1[3]
				Replace G1_QUANT   With aDadosG1[4]
				Replace G1_PERDA   With aDadosG1[5]
				Replace G1_INI     With aDadosG1[6]
				Replace G1_FIM     With aDadosG1[7]
				Replace G1_OBSERV  With aDadosG1[8]
				Replace G1_FIXVAR  With aDadosG1[9]
				Replace G1_GROPC   With aDadosG1[10]
				Replace G1_OPC     With aDadosG1[11]
				Replace G1_REVINI  With aDadosG1[12]
				Replace G1_REVFIM  With aDadosG1[13]
				Replace G1_NIV     With aDadosG1[14]
				Replace G1_NIVINV  With aDadosG1[15]
				Replace G1_POTENCI With aDadosG1[16]
				Replace G1_OK      With aDadosG1[17]
				Replace G1_VECTOR  With aDadosG1[18]
				Replace G1_TIPVEC  With aDadosG1[19]
				Replace G1_VLCOMPE With aDadosG1[20]
				cGrpOrig := aDadosG1[10]
				cCodOrig := cCodOrig2
				cOpcOrig := aDadosG1[11]
				cCodDest := aDadosG1[2]
				MsUnlock()

			Next nz

			//SG1->(dbSetFilter({||&cFiltro},cFiltro))
			cFilSG1 := cFiltro
			If !l200Auto
				oMark:Refresh()
			EndIF
		EndIF

		Pergunte('MTA200',.F.)

		cFilSG1 := cFiltro
		IF !l200Auto
			oMark:Refresh()
		EndIf

		// Grava a substituicao de componentes na tabela SGF
		dbSelectArea("SGF")
		if Len(aRecnosSGF) > 0
			For nz:=1 to Len(aRecnosSGF)
				SGF->(dbGoto(aRecnosSGF[NZ]))

				// Verificar os empenhos das ordens de produção em aberto
				IF CVALTOCHAR(MV_PAR04) == '1'
					dbSelectArea("SD4")

					cAlias  := GetNextAlias()

					If AllTrim(Upper(TcGetDb())) $ "|POSTGRES|ORACLE|DB2|"
						BeginSql Alias cAlias
						SELECT SD4.D4_OP, SC2.C2_PRODUTO, SC2.R_E_C_N_O_, SD4.R_E_C_N_O_ SD4RECNO FROM %Table:SD4% SD4
						INNER JOIN %Table:SC2% SC2 ON SD4.D4_OP = SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN
						WHERE SC2.C2_FILIAL  = %Exp:SGF->GF_FILIAL% AND
							  SC2.C2_PRODUTO = %Exp:SGF->GF_PRODUTO% AND
							  SD4.D4_COD     = %Exp:SGF->GF_COMP% AND
							  SD4.D4_TRT     = %Exp:SGF->GF_TRT% AND
							  SC2.%NotDel%
						EndSql

					Else
						BeginSql Alias cAlias
						SELECT SD4.D4_OP, SC2.C2_PRODUTO, SC2.R_E_C_N_O_, SD4.R_E_C_N_O_ SD4RECNO FROM %Table:SD4% SD4
						INNER JOIN %Table:SC2% SC2 ON SD4.D4_OP = SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN
						WHERE SC2.C2_FILIAL  = %Exp:SGF->GF_FILIAL% AND
							  SC2.C2_PRODUTO = %Exp:SGF->GF_PRODUTO% AND
							  SD4.D4_COD     = %Exp:SGF->GF_COMP% AND
							  SD4.D4_TRT     = %Exp:SGF->GF_TRT% AND
							  SC2.%NotDel%
						EndSql
					EndIf

					While (cAlias)->(!EOF())
						SC2->(dbGoTo((cAlias)->R_E_C_N_O_))

						if A650DefLeg(1) .OR. A650DefLeg(2) // Prevista ou em aberto
							nResult := aScan(aOrdens,{|x| x[2] == (cAlias)->D4_OP})

							if nResult == 0
								aAdd(aOrdens,{.T.,(cAlias)->D4_OP, (cAlias)->C2_PRODUTO, {(cAlias)->SD4RECNO}, .F., SG1->(Recno())})
							Else
								aadd(aOrdens[nResult][4],(cAlias)->SD4RECNO)
							Endif
						Endif

						(cAlias)->(dbSkip())
					End

					(cAlias)->(dbCloseArea())
				EndIf

				Reclock("SGF",.F.)
				Replace SGF->GF_COMP With aDadosDest[1]
				MsUnlock()
			Next nz

			If PCPIntgPPI()
				ALTERA := .T.
				INCLUI := .F.
				cFiltro := SG1->(dbFilter())
				SG1->(dbClearFilter())
				SG1->(dbSetOrder(1))
				For nz:=1 to Len(aRecnosSG1)
					SG1->(dbGoto(aRecnosSG1[nz]))
					//Verifica se deve ser processado. (filtros)
					cCodPai := SG1->G1_COD
					lProc := .F.
					SG1->(dbSeek(xFilial("SG1")+SG1->G1_COD)) //Posiciona no primeiro componente
					While SG1->(!Eof()) .And. SG1->(G1_FILIAL+G1_COD) == xFilial("SG1")+cCodPai
						If PCPFiltPPI("SG1", SG1->G1_COD, "SG1")
							lProc := .T.
							Exit
						EndIf
						SG1->(dbSkip())
					End
					If lProc
						nTotal++
						If MATA200PPI(, SG1->G1_COD, .F., .F., .T.)
							nSucess++
							aAdd(aDadosInt, {SG1->G1_COD,"", STR0062, STR0082}) //"OK" // "Processado com sucesso"
						Else
							nError++
						EndIf
					EndIf
				Next nz

				If Len(aIntegPPI) > 0
					For nz := 1 To Len(aIntegPPI)
						aAdd(aDadosInt, {aIntegPPI[nz,1], "", STR0083, aIntegPPI[nz,2]}) //"Erro"
					Next nz
					For nz := 1 To Len(aDadosInt)
						aDadosInt[nz,2] := POSICIONE('SB1',1,XFILIAL('SB1')+aDadosInt[nz,1],'B1_DESC')
					Next nz

					erroPPI(aDadosInt, nTotal, nSucess, nError)
				EndIf

				IF !l200Auto
					oMark:Refresh()
				EndIf
				ALTERA := lBkpAlt
				INCLUI := lBkpInc
			EndIf
		EndIf

		// Replicar alteração para os empenhos da ordem
		IF Len(aOrdens) > 0

			// Eliminar ordens que não tiveram SG1 atualizado
			For nI := Len(aOrdens) to 1 Step - 1
				nResult := ASCAN(aAtualiza,aOrdens[nI][6])

				if nResult == 0
					ADEL(aOrdens, nI)
					ASIZE(aOrdens, Len(aOrdens)-1)
				Endif
			Next

			aMata380 := {}
			nQuant   := 0

			If !l200Auto
				If Len(aOrdens) > 0 .And. MATA637LIS(aOrdens)
					lAltEmp := .T.
				EndIF
			else
				nPos :=	aScan(aAutoCab,{|x| x[1] == "ALTEMPENHO"})
				If ( nPos > 0 .And. aAutoCab[nPos,2] == "S" .And. Len(aOrdens) > 0)
					lAltEmp	:= .T.
				Else
					lAltEmp	:= .F.
				EndIf
			EndIF

			if lAltEmp

				For nI := 1 to Len(aOrdens)

					if aOrdens[nI][1] == .T.

						nQuant := 0
						aMata380 := {}

						For nJ := 1 to Len(aOrdens[nI][4])

							SD4->(dbGoTo(aOrdens[nI][4][nJ]))

							nQuant += SD4->D4_QUANT
							cTRT   := SD4->D4_TRT

							aAdd( aMata380, {{'D4_OP'     , SD4->D4_OP     , Nil}, ;
								{'D4_COD'    , SD4->D4_COD    , Nil}, ;
								{'D4_TRT'    , SD4->D4_TRT    , Nil}, ;
								{'D4_LOTECTL', SD4->D4_LOTECTL, Nil}, ;
								{'D4_NUMLOTE', SD4->D4_NUMLOTE, Nil}})

							MsExecAuto( { |x,y| MATA380(x,y) }, aMata380[1] , 5 )
							If lMsErroAuto
								MostraErro()
							EndIf

							aMata380 := {}

						Next

						dbSelectArea('SB1')
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial('SB1')+aDadosDest[1]))

						cLocal := If(SB1->B1_APROPRI=="I",cLocProc,SB1->B1_LOCPAD)

						dbSelectArea('SC2')
						SC2->(dbSetOrder(1))
						SC2->(dbSeek(xFilial('SC2')+aOrdens[nI][2]))

						aMata380 := {}

						dbSelectArea('SB2')
						SB2->(dbSetOrder(1))
						if !SB2->(dbSeek(xFilial("SB2")+aDadosDest[1]+cLocal))
							CriaSB2(aDadosDest[1],cLocal)
						Endif

						aAdd( aMata380, {{'D4_OP'    , aOrdens[nI][2], Nil}, ;
							{'D4_COD'    , aDadosDest[1] , Nil}, ;
							{'D4_LOCAL'  , cLocal        , Nil}, ;
							{'D4_QTDEORI', nQuant        , Nil},;
							{'D4_QUANT'  , nQuant        , Nil},;
							{'D4_DATA'   , SC2->C2_DATPRI, Nil},;
							{'D4_TRT'    , cTRT          , Nil}})

						MsExecAuto( { |x,y| MATA380(x,y) }, aMata380[1] , 3 )
						If lMsErroAuto
							MostraErro()
						EndIf
					EndIf
				Next
			Endif
		EndIf

		dbSelectArea("SG1")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| M200SUB - Ponto de entrada executado apos a gravacao  |
		//|           da substituicao dos componentes             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("M200SUB")
			ExecBlock("M200SUB",.F.,.F.,aRecnosSG1)
		EndIf

		// Altera conteudo do parametro de niveis
		If Len(aRecnosSG1) > 0
			a200NivAlt()
		EndIf

	EndIf

	SGF->(RestArea(aAreaSGF))

	If Len(aErrEstrut) > 0
		K200ErrStr(aErrEstrut)
	EndIf

	if !empty(cAvisos)
		Aviso('Atenção', "Avisos: "+cAvisos, {'Ok'}, 03)
	endif

	MsgAlert("Processo finalizado!","F I M")

	If lRet .And. !l200Auto

		//Apaga Itens da Temporaria para nao aparecer novamente na query.
		if len(aRectemp) > 0
			for ntemp := 1 to len(aRectemp)
				(cAliastemp)->(dbgoto(aRectemp[ntemp]) )
				RECLOCK(cAliastemp, .F.)
				(cAliastemp)->(dbDelete())
				(cAliastemp)->(MSUNLOCK())
			Next ntemp
			oMark:Refresh()
		Endif

		oMark:GetOwner():End()
		oMark := FWMarkBrowse():New()
		oMark:SetAlias(cAliastemp)
		oMark:SetDescription( OemToAnsi(STR0050) )
		oMark:SetFieldMark( "G1_OK" )
		oMark:SetTemporary(.T.)
		oMark:SetFields(aFieldG)
		oMark:SetAllMark({|| U_k200AllMark()})

		oMark:Activate()
	EndIf

Return

//Validar a operação x Componente
Static Function k200VldOper(aRecnosSGF,aRecnoSEM)

	Local lRet := .T.
	Local cProdNew := aDadosDest[1] //PRODUTO NOVO

// Valida SGF - Oper. x Compon.
	If SGF->(dbSeek(xFilial("SGF")+SG1->G1_COD))
		While SGF->(!Eof()) .And. SGF->(GF_FILIAL) == xFilial("SGF") .And. SGF->GF_PRODUTO == SG1->G1_COD
			If SGF->GF_COMP == SG1->G1_COMP // Encontra o componente a ser substituido
				nRecnoSGF := SGF->(Recno())
				If SGF->(dbSeek(xFilial("SGF")+SG1->G1_COD+SGF->GF_ROTEIRO+cProdNew))

					//Exclui o registro da SGF - será recriado - Personalização KLL
					Reclock("SGF",.f.)
					SGF->( dbDelete() )
					MsUnlock()

					SGF->(DBSkip())
					Loop

				EndIf
				SGF->(dbGoto(nRecnoSGF))
				AADD(aRecnosSGF,nRecnoSGF)
			EndIf
			SGF->(dbSkip())
		EndDo
	ElseIf CVALTOCHAR(MV_PAR04) == '1'
		AADD(aRecnoSEM,SG1->(Recno()))
	Endif

Return lRet

//Inicializa a descricao dos codigos digitados    
Static Function A200IniDsc(nOpcao,oSay,cProduto,cProdDesOr)
	Local aEstruOrig := {}
	Local lRet		 := .T.

	Default cProdDesOr := Criavar("G1_COMP",.F.)

	Private nEstru   := 0

	SB1->(MsSeek(xFilial("SB1")+cProduto))

	If nOpcao == 1
		cDescOrig:=SB1->B1_DESC
		// Preenche descricao do produto
		oSay:SetText(cDescOrig)
	ElseIf nOpcao == 2
		cDescDest:=SB1->B1_DESC
		// Preenche descricao do produto
		oSay:SetText(cDescDest)
	EndIf
// Troca a cor do texto para vermelho
	oSay:SetColor(CLR_HRED,GetSysColor(15))

	If !Empty(cProdDesOr)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Os produtos origem e destino foram informados. Explode sempre o produto destino. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aEstruOrig := Estrut( If(nOpcao == 2,cProduto,cProdDesOr) ,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o produto origem ja' existe na estrutura do produto destino			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (aScan(aEstruOrig,{|x| x[3] == If(nOpcao == 2,cProdDesOr,cProduto) }) > 0)
			Help(' ',1,'A200NODES')
			lRet := .F.
		EndIf
	EndIf

Return (lRet)


//Validacao final da estrutura
User Function K200SubOK(cCodOrig,cGrpOrig,cOpcOrig,cQtdOrig,cCodDest,cGrpDest,cOpcDest,cQtdDest)
	Local lRet:=.T.
	Local aAreaAnt := GetArea()

//Valida a utilização do conceito de versão da produção em conjunto com o conceito de componentes opcionais
	If AliasInDic("SVC") .And. (!Empty(cGrpDest) .Or. !Empty(cOpcDest))
		dbSelectArea("SVC")
		dbSetOrder(1)
		If SVC->(DbSeek(xFilial("SVC")))
			Help( ,  , "Help", ,  "Não é permitido utilizar a versão da produção em conjunto com o conceito de Componentes Opcionais.",;  //
			1, 0, , , , , , {"Para a utilização dos opcionais, não pode haver versão de produção cadastrada."})  //
			lRet := .F.
		EndIf
	EndIf

	Do Case
	Case Vazio(cCodOrig) .Or. !ExistCpo("SB1",cCodOrig)
		lRet:=.F.
		Help('', 1, 'A200PRDORI')
	Case Vazio(cCodDest) .Or. !ExistCpo("SB1",cCodDest)
		lRet:=.F.
		Help('', 1, 'A200PRDDES')
	EndCase

	RestArea(aAreaAnt)

Return lRet


//Monta tela para exibir o que não foi substituído pelo componente já existir na estrutura.
Static Function K200ErrStr(aErrEstrut)
	Local aHeader  := { }
	Local aSizes   := { }
	Local oDlg
	Local oPanel
	Local oGroup
	Local oBrowse
	aAdd(aHeader,STR0038) //Produto
	aAdd(aHeader,STR0086) //Mensagem
	aAdd(aSizes,60)
	aAdd(aSizes,100)
	aAdd(aSizes,30)
	aAdd(aSizes,70)
	aAdd(aSizes,30)
	aAdd(aSizes,70)

	DEFINE MSDIALOG oDlg TITLE "Listagem de Inconsistências" FROM 0,0 TO 350,800 PIXEL //
	oPanel:= tPanel():Create(oDlg, 1, 1,,,,,,, 350, 800)
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT
	oGroup:= TGroup():New(05,07,152,396,"Dados",oPanel,,,.T.) //
	oBrowse := TWBrowse():New(14,12,380,135,,aHeader,aSizes,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,.T.,.T.)
	oBrowse:SetArray(aErrEstrut)
	oBrowse:bLine := {||{ aErrEstrut[oBrowse:nAT,01],aErrEstrut[oBrowse:nAt,02]}}
	DEFINE SBUTTON FROM 158,370 TYPE 1 ACTION (oDlg:End()) ENABLE OF oPanel
	ACTIVATE MSDIALOG oDlg CENTER

Return .T.



//Rotina para marcar todos
User Function k200AllMark()

	Local aArea := GetArea()

	dbSelectArea(cAliastemp)
	dbGoTop()

	While (cAliastemp)->(!Eof())

		If ((cAliastemp)->G1_OK <> omark:mark())
			RecLock(cAliastemp, .F.)
			(cAliastemp)->G1_OK := omark:mark()
			MSUnlock()
		ElseIf ((cAliastemp)->G1_OK == omark:mark())
			RecLock(cAliastemp , .F.)
			(cAliastemp)->G1_OK := "  "
			MSUnlock()
		EndIf

		(cAliastemp)->(dbSkip())

	EndDo

	RestArea(aArea)

	oMark:Refresh()
	oMark:GoTop()

Return Nil

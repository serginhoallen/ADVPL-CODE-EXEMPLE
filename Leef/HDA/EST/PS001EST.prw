#Include 'topconn.ch'
#Include 'protheus.ch'


User Function PS001EST()
Private aRotina:= {}
Private cCadastro:= "Operações x Componentes"

MenuDef()

dbSelectArea("SZ3")
dbSetOrder(1)
dbGoTop()
Set Filter to Empty(SZ3->Z3_COMPON)

mBrowse(6, 1, 22, 75, "SZ3")

DbSelectArea("SZ3")
SET FILTER TO
DbClearFilter()
DbSetOrder(1)

Return()


User Function PM001EST(cOpc)
Local oDlg := NIL
Local lCont := .T.
Local aButtons := {}
Local nOpca := 0
Local oPanelTop := NIL
Local oPanelBot := NIL
Local oSay := NIL
Local oGet := NIL
Local aHeader := {}
Local aCols := {}
Local aCposHead := {}
Local nX := 0
Local cFilho := ''
Local cDesc := Space(len(SB1->B1_DESC))
Private _cCod := Space(len(SB1->B1_COD))
Private _cRot := Space(len(SG2->G2_CODIGO))
Private _oGetd := NIL

aCposHead := {"Z3_OPERAC","Z3_COMPON","Z3_SEQ","Z3_DSCCOM"}

DbSelectArea("SX3")
DbSetOrder(2)           
For nX := 1 to len(aCposHead)
	If DbSeek(aCposHead[nX])
			AADD(aHeader, { AllTrim(X3Titulo()),;
			SX3->X3_CAMPO      ,;
			SX3->X3_PICTURE    ,;
			SX3->X3_TAMANHO    ,;
			SX3->X3_DECIMAL    ,;
			SX3->X3_VALID      ,;
			SX3->X3_USADO      ,;
			SX3->X3_TIPO       ,;
			SX3->X3_F3		   ,;
			SX3->X3_CONTEXT   	,;
			SX3->X3_CBOX	   	,;
			SX3->X3_RELACAO   ,;
			SX3->X3_WHEN,;
			SX3->X3_VISUAL  	,;
			SX3->X3_VLDUSER   ,;
			SX3->X3_PICTVAR   ,;
			SX3->X3_OBRIGAT,;
			.T.  })
	Else
		MsgInfo("Problemas na estrutura da tabela. Verifique!")
		Return()
	EndIf
Next nX

If cOpc != '3'
	_cCod := SZ3->Z3_COD
	cDesc := SZ3->Z3_DESC
	_cRot := SZ3->Z3_ROT
	cFilho := ''
	SB1->(DbSetOrder(1))
	SZ3->(DbSetOrder(1))
	If SZ3->(DbSeek(xFilial("SZ3")+_cCod+_cRot))
		While !SZ3->(EOF()) .and. SZ3->Z3_FILIAL+SZ3->Z3_COD+SZ3->Z3_ROT == xFilial("SZ3")+_cCod+_cRot
			If !Empty(SZ3->Z3_COMPON)
				if SB1->(DbSeek(xFilial("SB1")+SZ3->Z3_COMPON))
					cFilho := SB1->B1_DESC
				Endif
				aadd(aCols,{SZ3->Z3_OPERAC,SZ3->Z3_COMPON,SZ3->Z3_SEQ,cFilho,.F.})
			Endif
			SZ3->(DbSkip())
		End
	Endif
Endif
If cOpc $ '5/2'
	nMan := 0
Else
	nMan := GD_INSERT + GD_UPDATE + GD_DELETE
Endif


DEFINE MSDIALOG odlg TITLE cCadastro FROM 0,0 TO 800,800 PIXEL OF oMainWnd
odlg:lmaximized:=.t.
oPanelTop:= TPanel():New(01, 01, "", oDlg,,,,,, 1, 30)
oPanelTop:Align := CONTROL_ALIGN_TOP
@ 007, 010 SAY oSay VAR 'Produto' OF oPanelTop PIXEL
@ 005, 050 MSGET oGet VAR _cCod WHEN cOpc=='3' F3 "SB1" Valid _vldProd(@cDesc) OF oPanelTop SIZE 120,010 PIXEL		
@ 005, 170 MSGET oGet VAR cDesc WHEN .F. OF oPanelTop SIZE 300,010 PIXEL

@ 007, 480 SAY oSay VAR 'Roteiro' OF oPanelTop PIXEL
@ 005, 520 MSGET oGet VAR _cRot WHEN cOpc=='3' valid _vldRot() OF oPanelTop SIZE 040,010 PIXEL

oPanelBot:= TPanel():New(01, 01, "", oDlg,,,,,, 10, 40)
oPanelBot:Align := CONTROL_ALIGN_ALLCLIENT
_oGetd := MsNewGetDados():New(080,010,200,314,nMan,"U_LK001EST()","allwaystrue()",,,/*freeze*/,,/*fieldok*/,/*superdel*/,/*delok*/,oPanelBot,aheader,acols)
_oGetd:obrowse:Align:= CONTROL_ALIGN_ALLCLIENT
ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg, {|| iif(_tudoOK(),(nOpca:=1,oDlg:End()),(nOpca:=0))},{|| oDlg:End()},, aButtons)) CENTERED

If nOpca == 1 //Confirmou

	If cOpc == '3'
		RecLock("SZ3",.T.)
		SZ3->Z3_FILIAL := xFilial("SZ3")
		SZ3->Z3_COD := _cCod
		SZ3->Z3_DESC := cDesc
		SZ3->Z3_ROT := _cRot
		SZ3->(MsUnlock())
	Endif
	
	If cOpc == '4'
		cQuery := " DELETE "+RetSqlName("SZ3")+" WHERE Z3_COD = '"+_cCod+"' AND Z3_ROT = '"+_cRot+"' AND Z3_COMPON <> '' "
		TcSqlExec(cQuery)
	Endif
	If cOpc $ '3/4'		
		For nX :=1 to len(_ogetD:aCols)
			If !GdDeleted(nX,_oGetD:aHeader,_oGetD:aCols)
				RecLock("SZ3",.T.)
				SZ3->Z3_FILIAL := xFilial("SZ3")
				SZ3->Z3_COD := _cCod
				SZ3->Z3_ROT := _cRot
				SZ3->Z3_OPERAC := GdFieldGet("Z3_OPERAC",nX,NIL,_oGetD:aHeader,_oGetD:aCols)
				SZ3->Z3_COMPON := GdFieldGet("Z3_COMPON",nX,NIL,_oGetD:aHeader,_oGetD:aCols) 
				SZ3->Z3_SEQ := GdFieldGet("Z3_SEQ",nX,NIL,_oGetD:aHeader,_oGetD:aCols)
				SZ3->(MsUnlock())
			Endif
		Next nX
	Endif
	
	If cOpc == '5' .and. msgYesNo("Deseja realmente excluir as definições desse produto x roteiro?")
		cQuery := " DELETE "+RetSqlName("SZ3")+" WHERE Z3_COD = '"+_cCod+"' AND Z3_ROT = '"+_cRot+"' "
		TcSqlExec(cQuery)
	Endif
	
Endif

Return

User Function LK001EST()
Local lRet := .T.
Local nX := _oGetD:nAt
Local nY := 0

If !GdDeleted(nX,_oGetD:aHeader,_oGetD:aCols)
	If lRet .and. Empty(GdFieldGet("Z3_OPERAC",nX,NIL,_oGetD:aHeader,_oGetD:aCols))
		MsgInfo("Operação Obrigatória.")
		lRet := .F.	
	Endif
	
	If lRet .and. Empty(GdFieldGet("Z3_COMPON",nX,NIL,_oGetD:aHeader,_oGetD:aCols))
		MsgInfo("Componente Obrigatório.")
		lRet := .F.	
	Endif
	
	If lRet 
		For nY := 1 to len(_oGetD:acols) //para cada linha eu percorro tudo novamente para ver se não há registro duplicado
			If nY <> nX
				If !GdDeleted(nY,_oGetD:aHeader,_oGetD:aCols)
					If GdFieldGet("Z3_OPERAC",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_OPERAC",nX,NIL,_oGetD:aHeader,_oGetD:aCols) .and. ;
						GdFieldGet("Z3_COMPON",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_COMPON",nX,NIL,_oGetD:aHeader,_oGetD:aCols) .and. ;
						GdFieldGet("Z3_SEQ",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_SEQ",nX,NIL,_oGetD:aHeader,_oGetD:aCols)
						lRet := .F.
						MsgInfo("Operação x Componente x Sequencia já informado!")
						Exit
					Endif
				Endif
			Endif
		Next nY
	Endif
Endif

return lRet


Static Function _tudoOk()
Local lRet := .T.
Local nX := 0
Local nY := 0
Local lTem := .F.

If Empty(_cCod)
	lRet := .F.
	MsgInfo("Produto obrigatório!")
Endif
If lRet .and. Empty(_cRot)
	lRet := .F.
	MsgInfo("Roteiro obrigatório!")
Endif
If lRet
	For nX := 1 to len(_oGetD:acols)
		If !lRet
			Exit
		Endif
		If !GdDeleted(nX,_oGetD:aHeader,_oGetD:aCols)
			lTem := .T.
			For nY := 1 to len(_oGetD:acols) //para cada linha eu percorro tudo novamente para ver se não há registro duplicado
				If nY <> nX
					If !GdDeleted(nY,_oGetD:aHeader,_oGetD:aCols)
						If GdFieldGet("Z3_OPERAC",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_OPERAC",nX,NIL,_oGetD:aHeader,_oGetD:aCols) .and. ;
							GdFieldGet("Z3_COMPON",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_COMPON",nX,NIL,_oGetD:aHeader,_oGetD:aCols) .and. ;
							GdFieldGet("Z3_SEQ",nY,NIL,_oGetD:aHeader,_oGetD:aCols) == GdFieldGet("Z3_SEQ",nX,NIL,_oGetD:aHeader,_oGetD:aCols)
							lRet := .F.
							MsgInfo("Operação x Componente já informado!")
							Exit
						Endif
					Endif
				Endif
			Next nY
		Endif
	Next nX
Endif

Return lRet

Static Function _vldRot()
Local lRet := .T.

If !Empty(_cRot) .and. !Empty(_cCod)
	SG2->(DbSetOrder(1))
	If !SG2->(DbSeek(xFilial("SG2")+_cCod+_cRot))
		_cRot := Space(len(SG2->G2_CODIGO))
		lRet := .F.
		MsgInfo("Roteiro não encontrado para o produto selecionado.")
	Endif
Endif

If lRet
	SZ3->(DbSetOrder(1))
	If SZ3->(DbSeek(xFilial("SZ3")+_cCod+_cRot))
		_cRot := Space(len(SG2->G2_CODIGO))	
		lRet := .F.
		MsgINfo("Definições já encontradas para esse produto x roteiro.")
	Endif
Endif

Return lRet



Static Function _vldProd(cDesc)
Local lRet := .T.
Local cMsg := ''

If !Empty(_cCod)
	SB1->(DbSetOrder(1))
	If SB1->(DbSeek(xFilial("SB1")+_cCod))
		cDesc := SB1->B1_DESC
		SG2->(DbSetOrder(1))
		If !SG2->(DbSeek(xFilial("SG2")+_cCod))
			lRet := .F.
			cMsg := 'Roteiro não encontrado para esse produto.'
		Endif
		If lRet
			SG1->(DbSetOrder(1))
			If !SG1->(DbSeek(xFilial("SG1")+_cCod))
				lRet := .F.
				cMsg := 'Estrutura não encontrada para esse produto.'
			Endif
		Endif
	Else
		lRet := .F.
		cMsg := 'Produto não encontrado'
	Endif
Endif

_cRot := Space(len(SG2->G2_CODIGO))

If !lRet
	cDesc := Space(len(SB1->B1_DESC))
	_cCod := Space(len(SB1->B1_COD))
	MsgINfo(cMsg)
Endif


Return lRet

Static Function MenuDef()
aRotina := {}
AADD(aRotina, {"Pesquisar"      , "AxPesqui"   , 0, 1})
AADD(aRotina, {"Visualizar"     , "U_PM001EST('2')"   , 0, 2})
AADD(aRotina, {"Incluir"        , "U_PM001EST('3')"   , 0, 3})
AADD(aRotina, {"Alterar"        , "U_PM001EST('4')"   , 0, 4})
AADD(aRotina, {"Excluir"        , "U_PM001EST('5')"   , 0, 5})
Return

User Function VL001EST(nTp)
Local lRet := .T.
Local cCnt := &(ReadVar())

If !Empty(cCnt) .and. (Empty(_cCod) .or. Empty(_cRot))
	lRet := .F.
	msgInfo("Necessário informar o Produto e o Roteiro primeiramente.")
Else	
	If nTp == 1 //validação do campo Z3_OPERAC
		If !Empty(M->Z3_OPERAC)
			SG2->(DbSetOrder(1))
			If !SG2->(DbSeek(xFilial("SG2")+_cCod+_cRot+M->Z3_OPERAC))
				MsgInfo("Operação não encontrada nesse produto/roteiro.")
				lRet := .F.
			Endif
		Endif
	Endif
	If nTp == 2 //validação do campo Z3_COMPON
		If !Empty(M->Z3_COMPON)
			SB1->(DbSetORder(1))
			If !SB1->(DbSeek(xFilial("SB1")+M->Z3_COMPON))
				lRet := .F.
				MsgInfo("Produto não encontrado.")
			Endif
			If lRet
				If !lGetEst(_cCod, M->Z3_COMPON)
					MsgInfo("Componente não encontrado nesse produto/estrutura.")
					lRet := .F.
				Else
					GdFieldPut("Z3_SEQ",SG1->G1_TRT,_oGetd:nAt,_oGetd:aHeader,_oGetd:acols)
				EndIf
				//SG1->(DbSetOrder(1))
				//If !SG1->(DbSeek(xFilial("SG1")+_cCod+M->Z3_COMPON))
				//	MsgInfo("Componente não encontrado nesse produto/estrutura.")
				//	lRet := .F.
				//Else
				//	GdFieldPut("Z3_SEQ",SG1->G1_TRT,_oGetd:nAt,_oGetd:aHeader,_oGetd:acols)
				//Endif
			Endif
		Endif
	Endif
Endif
Return lRet
/*
Ezequiel Pianegonda
19/12/2016
Valida de o componente existe na estrutura
*/
Static Function lGetEst(cProd, cComp)
Local lRet	:= .F.
Local aArea	:= GetArea()
//Local cEst:= ""//20180413
Local cEst	:= Nil //20180413
Local ESTRU	:= GetNextAlias() //20180413
Private nEstru:= 0

ESTRUT2(cProd, 1, ESTRU /*"ESTRU"*/, cEst)

(ESTRU)->(dbGoTop())

Do While !(ESTRU)->(EOF())
	If (ESTRU)->COMP == cComp
		lRet:= .T.
	EndIf
	
	(ESTRU)->(dbSkip())
EndDo


FIMESTRUT2(ESTRU /*"ESTRU"*/, cEst)
RestArea(aArea)
			
Return lRet
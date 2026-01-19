#include 'totvs.ch'
#include "rwmake.ch"

// altera as notas fiscais de entrada

User Function DW_ALTNFE()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {}
Local cRoda  := ""
Local bRoda  := {|| .T.}
Local xRet   := Nil

PRIVATE aRotina := {{ "Pesquisar","AxPesqui"  ,0,1},;	
					{ "Alterar","U_Dw_AltEntra",0,4,20},;
					{ "Legenda","U_DW_LEGENT" ,0,3,0} }

PRIVATE cCadastro := "Alteração de Documento de Entrada"

aCores := {	{"F1_TIPO == 'N'",'ENABLE' },;  	// Normal
			{ "F1_TIPO == 'D'",'BR_AMARELO'},;	// Devolução
			{ "F1_TIPO == 'B'",'BR_AZUL'},;     // Beneficiamento
			{ "F1_TIPO == 'C'",'BR_PINK'},; 	// Compl. Preco/Frete
			{ "F1_TIPO == 'I'",'BR_PRETO'},; 	// Compl. ICMS/IPI
			{ "F1_TIPO == ' ' ",'DISABLE'}} 
 
If __CUSERID <> "000000"
	MsgAlert("Rotina disponivel apenas para o Administrador")
	Return
Endif

mBrowse( 6, 1,22,75,"SF1",,,,,,aCores)


dbSelectArea("SC7")
dbSetOrder(1)
dbClearFilter()

Return(.T.)


User Function Dw_AltEntra(cAlias,nReg,nOpc)

Local aArea     := GetArea()
Local aLiberado := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aPosGet   := {}
Local aRegSD1   := {}
Local aRegSCV   := {}
Local aInfo     := {}
Local aHeadSD1  := {}
Local lLiber 	:= .F.
Local lTransf	:= .F.
Local lGrade	:= MaGrade()
Local lBloqueio := .T.
Local lNaoFatur := .F.
Local lContrat  := .F.
Local lQuery    := .F.
Local lContinua := .T.
Local nOpcA		:= 0
Local nUsado    := 0
Local nCntFor   := 0
Local nTotalPed := 0
Local nTotalDes := 0
Local nPIdentB6 := 0
Local nPNfOrig  := 0
Local nPSerOrig := 0
Local nPItOrig  := 0
Local nAux	    := 0
Local nNumDec   := TamSX3("D1_TOTAL")[2]
Local nGetLin   := 0
Local nStack    := GetSX8Len()
Local cArqQry   := "SD1"
Local cCadastro := "Altera Documento de Entrada"
Local cCampo    := ""
Local oDlg
Local oGetd
Local oSAY1
Local oSAY2
Local oSAY3
Local oSAY4


#IFDEF TOP
	Local aStruSC6 := {}
	Local cQuery   := ""
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na LinhaOk                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aCols      := {}
PRIVATE aHeader    := {}
PRIVATE aColsGrade := {}
PRIVATE aHeadgrade := {}
PRIVATE aHeadFor   := {}
PRIVATE aColsFor   := {}
PRIVATE N          := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTELA[0][0],aGETS[0]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega perguntas do MATA440 e MATA410                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ



//Pergunte("MTA440",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
If !SoftLock(cAlias)
	lContinua := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa desta forma para criar uma nova instancia de variaveis private ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "SF1", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SD1")
While ( !Eof() .And. (SX3->X3_ARQUIVO == "SD1") )

	nUsado++
	Aadd(aHeader,{ TRIM(X3Titulo()),;
	SX3->X3_CAMPO,;
	SX3->X3_PICTURE,;
	SX3->X3_TAMANHO,;
	SX3->X3_DECIMAL,;
	SX3->X3_VALID,;
	SX3->X3_USADO,;
	SX3->X3_TIPO,;
	SX3->X3_ARQUIVO,;
	SX3->X3_CONTEXT } )



	dbSelectArea("SX3")
	dbSkip()
EndDo


If ( lContinua )
	dbSelectArea("SD1")
	dbSetOrder(1)

	If TcSrvType()<>"AS/400" .And. !InTransact() .And. Ascan(aHeader,{|x| x[8] == "M"}) == 0
		cArqQry := "SD1"
		aStruSD1:= SD1->(dbStruct())
		lQuery  := .T.
		cQuery := "SELECT SD1.*,SD1.R_E_C_N_O_ SD1RECNO "
		cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
		cQuery += "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
		cQuery += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
		cQuery += "SD1.D1_SERIE = '"+SF1->F1_SERIE+"' AND "
		cQuery += "SD1.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(SD1->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		dbSelectArea("SD1")
		dbCloseArea()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqQry,.T.,.T.)
		For nCntFor := 1 To Len(aStruSD1)
			If ( aStruSD1[nCntFor,2]<>"C" )
				TcSetField(cArqQry,aStruSD1[nCntFor,1],aStruSD1[nCntFor,2],aStruSD1[nCntFor,3],aStruSD1[nCntFor,4])
			EndIf
		Next nCntFor
	Else

	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( !Eof() .And. (cArqQry)->D1_FILIAL == xFilial("SF1") .And. (cArqQry)->D1_DOC == SF1->F1_DOC .And. lContinua )

		AADD(aCols,Array(Len(aHeader)+1))
		For nCntFor := 1 To Len(aHeader)
			cCampo := Alltrim(aHeader[nCntFor,2])
			If ( aHeader[nCntFor,10] # "V" )
				aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nCntFor] := CriaVar(cCampo)
			EndIf
		Next nCntFor
		nTotalPed += (cArqQry)->D1_TOTAL


		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda os registros do SC6 para posterior gravacao                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aRegSD1,If(lQuery,(cArqQry)->SD1RECNO,(cArqQry)->(RecNo())))
		dbSelectArea(cArqQry)
		dbSkip()
	EndDo

	If ( lQuery )
		dbSelectArea(cArqQry)
		dbCloseArea()
		ChkFile("SD1",.F.)
		dbSelectArea("SD1")
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao ache nenhum item , abandona rotina.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lContinua )
	If ( Len(aCols) == 0 )
		lContinua := .F.
		Help(" ",1,"A410S/ITEM")
	EndIf


EndIf
If ( lContinua )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .t. } )
	//AAdd( aObjects, { 100, 015, .t., .f. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )
	//nGetLin := aPosObj[3,1]

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	EnChoice( "SF1", nReg, nOpc, , , , , aPosObj[1],,3,,,)

	oGetd:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,,,.F.,,,,,,,,,,)

	Private oGetDad:=oGetd

	ACTIVATE MSDIALOG oDlg ON INIT   (EnchoiceBar(oDlg,{||nOpcA:=If(oGetd:TudoOk().And.Obrigatorio(aGets,aTela),1,0),oDlg:End()},{||oDlg:End()},,))


	_lRet := .F.
	If nOpcA == 1
		Begin Transaction
		_lRet := u_DW_GrvNfe(aHeader,aCols)
		EvalTrigger()
		End Transaction
	EndIf

	If _lRet .and. MsgYesNo("Deseja Reprocessar o Documento ?","Reprocessamento")
		U_GravaSX1("MTA930    ", "01", M->F1_EMISSAO )
		U_GravaSX1("MTA930    ", "02", M->F1_EMISSAO )
		U_GravaSX1("MTA930    ", "03", 1 )
		U_GravaSX1("MTA930    ", "04", M->F1_DOC )
		U_GravaSX1("MTA930    ", "05", M->F1_DOC )
		U_GravaSX1("MTA930    ", "06", M->F1_SERIE )
		U_GravaSX1("MTA930    ", "07", M->F1_SERIE )
		U_GravaSX1("MTA930    ", "08", "      " )
		U_GravaSX1("MTA930    ", "09", "ZZZZZZ" )
		U_GravaSX1("MTA930    ", "10", "  " )
		U_GravaSX1("MTA930    ", "11", "ZZ" )
		U_GravaSX1("MTA930    ", "12", "  " )
		U_GravaSX1("MTA930    ", "13", "ZZ" )

		MATA930()
	Endif
	//SetKey(VK_F4,)

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Destrava Todos os Registros                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsUnLockAll()
RestArea(aArea)
Return( nOpcA )


user Function DW_GrvNfe(aHeader,aCols)


Local _nPosItem := aScan(aHeader, {|x| AllTrim(x[2])=="D1_ITEM"})
Local _nPosCod  := aScan(aHeader, {|x| AllTrim(x[2])=="D1_COD"})
Local _cCliente := M->F1_FORNECE
Local _cLoja    := M->F1_LOJA
Local _cDoc     := M->F1_DOC
Local _cSerie   := M->F1_SERIE
Local _lGravou  := .F.
Local _nNumReg  := 0
bCampo 	:= {|nCPO| Field(nCPO) }


DbSelectArea("SF1")
DbSetOrder(1)//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
If DbSeek(xFilial("SF1")+_cDoc+_cSerie+_cCliente+_cLoja)

	RecLock("SF1",.F.)
	For nY := 1 TO FCount()
		FieldPut(nY,M->&(EVAL(bCampo,nY)))
		_lGravou  := .T.
	Next nY

	MsUnlock()

Endif

if _lGravou
	DbSelectArea("SD1")
	DbSetOrder(1)	//D1_FILIAL+D1_DOC+D1_SERIE+D1_CLIENTE+D1_LOJA+D1_COD+D1_ITEM

	//substitui todos valores do acols para a tabela SD1.
	For nX := 1 to Len(aCols)
		//Posiciona no registro do SD1
		If DbSeek(xFilial("SD1")+_cDoc+_cSerie+_cCliente+_cLoja+aCols[nX][_nPosCod]+aCols[nX][_nPosItem])
			RecLock("SD1",.F.)

			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					SD1->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					_lGravou  := .T.
				EndIf
			Next nY

			MsunLock()
		Endif
	Next nX
Endif

if _lGravou // valida informações e totaliza impostos no cabeçalho

	//Soma valores dos itens
	aStru  := SF1->(dbStruct())

	cQuery := "Select SUM(D1_VALICM) as F1_VALICM,"
	cQuery += " SUM(D1_BASEICM) as F1_BASEICM, "
	cQuery += " SUM(D1_VALIPI)  as F1_VALIPI, "
	cQuery += " SUM(D1_BASEIPI) as F1_BASEIPI, "
	cQuery += " SUM(D1_TOTAL)   as F1_VALMERC, "
	cQuery += " SUM(D1_BRICMS)  as F1_BRICMS, "
	cQuery += " SUM(D1_ICMSRET) as F1_ICMSRET, "
	cQuery += " SUM(D1_DESPESA) as F1_DESPESA, "
	cQuery += " SUM(D1_VALIMP1) as F1_VALIMP1, "
	cQuery += " SUM(D1_VALIMP2) as F1_VALIMP2, "
	cQuery += " SUM(D1_VALIMP3) as F1_VALIMP3, "
	cQuery += " SUM(D1_VALIMP4) as F1_VALIMP4, "
	cQuery += " SUM(D1_VALIMP5) as F1_VALIMP5, "
	cQuery += " SUM(D1_VALIMP6) as F1_VALIMP6, "
	cQuery += " SUM(D1_BASIMP1) as F1_BASIMP1, "
	cQuery += " SUM(D1_BASIMP2) as F1_BASIMP2, "
	cQuery += " SUM(D1_BASIMP3) as F1_BASIMP3, "
	cQuery += " SUM(D1_BASIMP4) as F1_BASIMP4, "
	cQuery += " SUM(D1_BASIMP5) as F1_BASIMP5, "
	cQuery += " SUM(D1_BASIMP6) as F1_BASIMP6 "
	cQuery += " from "+RetSqlName("SD1") +" SD1"
	cQuery += " where SD1.D_E_L_E_T_ = ' ' "
	cQuery += " and D1_FILIAL = '" + xFilial("SD1") + "'"
	cQuery += " and D1_DOC = '"+_cDoc+"'"
	cQuery += " and D1_SERIE = '"+_cSerie+"'"
	cQuery += " and D1_FORNECE = '"+_cCliente+"'"
	cQuery += " and D1_LOJA = '"+_cLoja+"'"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"_SD1",.F.,.T.)

	For nX := 1 To len(aStru)
		If aStru[nX][2] <> "C" .And. FieldPos(aStru[nX][1])<>0
			TcSetField("_SD1",aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
		EndIf
	Next nX


	DBSelectArea("_SD1")
	_SD1->(DbGotop())
	DO While _SD1->(!Eof())
		_nNumReg += 1
		_SD1->(DbSkip())
	EndDO
	_SD1->(DbGotop())

	_cDif := ""
	DbSelectArea("SF1")
	DbSetOrder(1)//F1_FILIAL+F1_DOC+F1_SERIE+F1_CLIENTE+F1_LOJA
	If DbSeek(xFilial("SF1")+_cDoc+_cSerie+_cCliente+_cLoja) .and. _nNumReg == 1

		_cPict := PesqPict("SF1", "F1_VALBRUT")

		If SF1->F1_VALICM <> _SD1->F1_VALICM
			_cDif += "VALICM  - Calculado : " + Transform(_SD1->F1_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASEICM <> _SD1->F1_BASEICM
			_cDif += "BASEICM - Calculado : " + Transform(_SD1->F1_BASEICM ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASEICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIPI <> _SD1->F1_VALIPI
			_cDif += "VALIPI  - Calculado : " + Transform(_SD1->F1_VALIPI ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIPI ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASEIPI <> _SD1->F1_BASEIPI
			_cDif += "BASEIPI - Calculado : " + Transform(_SD1->F1_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALMERC <> _SD1->F1_VALMERC
			_cDif += "VALMERC - Calculado : " + Transform(_SD1->F1_VALMERC ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALMERC ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BRICMS <> _SD1->F1_BRICMS
			_cDif += "BRICMS  - Calculado : " + Transform(_SD1->F1_BRICMS ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BRICMS ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_ICMSRET <> _SD1->F1_ICMSRET
			_cDif += "ICMSRET - Calculado : " + Transform(_SD1->F1_ICMSRET ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_ICMSRET ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_DESPESA <> _SD1->F1_DESPESA
			_cDif += "DESPESA - Calculado : " + Transform(_SD1->F1_DESPESA ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_DESPESA ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP1 <> _SD1->F1_VALIMP1
			_cDif += "IMP1    - Calculado : " + Transform(_SD1->F1_VALIMP1 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP1 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP2 <> _SD1->F1_VALIMP2
			_cDif += "IMP2    - Calculado : " + Transform(_SD1->F1_VALIMP2 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP2 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP3 <> _SD1->F1_VALIMP3
			_cDif += "IMP3    - Calculado : " + Transform(_SD1->F1_VALIMP3 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP3 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP4 <> _SD1->F1_VALIMP4
			_cDif += "IMP4    - Calculado : " + Transform(_SD1->F1_VALIMP4 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP4 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP5 <> _SD1->F1_VALIMP5
			_cDif += "VALCOF  - Calculado : " + Transform(_SD1->F1_VALIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP5 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_VALIMP6 <> _SD1->F1_VALIMP6
			_cDif += "VALPIS  - Calculado : " + Transform(_SD1->F1_VALIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_VALIMP6 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP1 <> _SD1->F1_BASIMP1
			_cDif += "BASIMP1 - Calculado : " + Transform(_SD1->F1_BASIMP1 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP1 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP2 <> _SD1->F1_BASIMP2
			_cDif += "BASIMP2 - Calculado : " + Transform(_SD1->F1_BASIMP2 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP2 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP3 <> _SD1->F1_BASIMP3
			_cDif += "BASIMP3 - Calculado : " + Transform(_SD1->F1_BASIMP3 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP3 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP4 <> _SD1->F1_BASIMP4
			_cDif += "BASIMP4 - Calculado : " + Transform(_SD1->F1_BASIMP4 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP4 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP5 <> _SD1->F1_BASIMP5
			_cDif += "BASECOF - Calculado : " + Transform(_SD1->F1_BASIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP5 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF1->F1_BASIMP6 <> _SD1->F1_BASIMP6
			_cDif += "BASEPIS - Calculado : " + Transform(_SD1->F1_BASIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF1->F1_BASIMP6 ,_cPict) + CHR(13)+CHR(10)
		Endif

	Endif

	If !Empty(_cDif)

		If MsgYesNo("Encontradas divergencias entre cabeçalho e itens da nota fiscal. Deseja corrigir automaticamente?"+CHR(13)+CHR(10)+_cDif,"Divergencia")
			RecLock("SF1",.F.)
			SF1->F1_VALICM  := _SD1->F1_VALICM
			SF1->F1_BASEICM := _SD1->F1_BASEICM
			SF1->F1_VALIPI  := _SD1->F1_VALIPI
			SF1->F1_BASEIPI := _SD1->F1_BASEIPI
			SF1->F1_VALMERC := _SD1->F1_VALMERC
			SF1->F1_BRICMS  := _SD1->F1_BRICMS
			SF1->F1_ICMSRET := _SD1->F1_ICMSRET
			SF1->F1_DESPESA := _SD1->F1_DESPESA
			SF1->F1_VALIMP1 := _SD1->F1_VALIMP1
			SF1->F1_VALIMP2 := _SD1->F1_VALIMP2
			SF1->F1_VALIMP3 := _SD1->F1_VALIMP3
			SF1->F1_VALIMP4 := _SD1->F1_VALIMP4
			SF1->F1_VALIMP5 := _SD1->F1_VALIMP5
			SF1->F1_VALIMP6 := _SD1->F1_VALIMP6
			SF1->F1_BASIMP1 := _SD1->F1_BASIMP1
			SF1->F1_BASIMP2 := _SD1->F1_BASIMP2
			SF1->F1_BASIMP3 := _SD1->F1_BASIMP3
			SF1->F1_BASIMP4 := _SD1->F1_BASIMP4
			SF1->F1_BASIMP5 := _SD1->F1_BASIMP5
			SF1->F1_BASIMP6 := _SD1->F1_BASIMP6
			MsUnLock()

		Endif
	Endif


	 _SD1->(dbCloseArea())
Endif



Return _lGravou


User Function DW_LEGENT()
Local aCores := {}

aCores := {{"ENABLE","Normal"},;
{"BR_AMARELO","Devolução"},;
{"BR_AZUL","Beneficiamento"},;
{"BR_PRETO","Compl. ICMS/IPI"},;
{"BR_PINK","Compl. Preco/Frete"},;
{"DISABLE","N/A"}}
BrwLegenda(cCadastro,"Legenda",aCores)
			
Return(.T.)
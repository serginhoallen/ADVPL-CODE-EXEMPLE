#include "rwmake.ch"

User Function DW_AltDoc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {}
Local cRoda  := ""
Local bRoda  := {|| .T.}
Local xRet   := Nil


PRIVATE aRotina := { { "Pesquisar","AxPesqui"  ,0,1},;		//"Pesquisar"
{ "Alterar","U_Dw_AltSaida",0,4,20},;  	//"Alterar"
{ "Legenda","U_DW_ALTLEG" ,0,3,0} }    //"Legenda"

PRIVATE cCadastro := "Alteração de Documento de Saída"


aCores := {{"F2_TIPO == 'N'",'ENABLE' },;
{ "F2_TIPO == 'D'",'BR_AMARELO'},;
{ "F2_TIPO == ' ' ",'DISABLE'}}

If __CUSERID <> "000000"
	MsgAlert("Rotina disponivel apenas para o Administrador")
	Return
Endif
//SetKey(VK_F12,{|| a410Ativa()})

mBrowse( 6, 1,22,75,"SF2",,,,,,aCores)


dbSelectArea("SC5")
dbSetOrder(1)
dbClearFilter()
//SetKey(VK_F12,Nil)
Return(.T.)


User Function Dw_AltSaida(cAlias,nReg,nOpc)

Local aArea     := GetArea()
Local aLiberado := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aPosGet   := {}
Local aRegSD2   := {}
Local aRegSCV   := {}
Local aInfo     := {}
Local aHeadSD2  := {}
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
Local nNumDec   := TamSX3("D2_TOTAL")[2]
Local nGetLin   := 0
Local nStack    := GetSX8Len()
Local cArqQry   := "SD2"
Local cCadastro := "Altera Documento de Saída"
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
RegToMemory( "SF2", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SD2")
While ( !Eof() .And. (SX3->X3_ARQUIVO == "SD2") )
	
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
	dbSelectArea("SD2")
	dbSetOrder(1)
	
	If TcSrvType()<>"AS/400" .And. !InTransact() .And. Ascan(aHeader,{|x| x[8] == "M"}) == 0
		cArqQry := "SD2"
		aStruSD2:= SD2->(dbStruct())
		lQuery  := .T.
		cQuery := "SELECT SD2.*,SD2.R_E_C_N_O_ SD2RECNO "
		cQuery += "FROM "+RetSqlName("SD2")+" SD2 "
		cQuery += "WHERE SD2.D2_FILIAL='"+xFilial("SD2")+"' AND "
		cQuery += "SD2.D2_DOC='"+SF2->F2_DOC+"' AND "
		cQuery += "SD2.D2_SERIE = '"+SF2->F2_SERIE+"' AND "
		cQuery += "SD2.D_E_L_E_T_<>'*' "
		cQuery += "ORDER BY "+SqlOrder(SD2->(IndexKey()))
		
		cQuery := ChangeQuery(cQuery)
		
		dbSelectArea("SD2")
		dbCloseArea()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqQry,.T.,.T.)
		For nCntFor := 1 To Len(aStruSD2)
			If ( aStruSD2[nCntFor,2]<>"C" )
				TcSetField(cArqQry,aStruSD2[nCntFor,1],aStruSD2[nCntFor,2],aStruSD2[nCntFor,3],aStruSD2[nCntFor,4])
			EndIf
		Next nCntFor
	Else
		
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( !Eof() .And. (cArqQry)->D2_FILIAL == xFilial("SF2") .And. (cArqQry)->D2_DOC == SF2->F2_DOC .And. lContinua )
		
		AADD(aCols,Array(Len(aHeader)+1))
		For nCntFor := 1 To Len(aHeader)
			cCampo := Alltrim(aHeader[nCntFor,2])
			If ( aHeader[nCntFor,10] # "V" )
				aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nCntFor] := CriaVar(cCampo)
			EndIf
		Next nCntFor
		nTotalPed += (cArqQry)->D2_TOTAL
		
		
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda os registros do SC6 para posterior gravacao                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aRegSD2,If(lQuery,(cArqQry)->SD2RECNO,(cArqQry)->(RecNo())))
		dbSelectArea(cArqQry)
		dbSkip()
	EndDo
	
	If ( lQuery )
		dbSelectArea(cArqQry)
		dbCloseArea()
		ChkFile("SD2",.F.)
		dbSelectArea("SD2")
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
	
	EnChoice( "SF2", nReg, nOpc, , , , , aPosObj[1],,3,,,)
	
	oGetd:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,,,.F.,,,,,,,,,,)
	
	Private oGetDad:=oGetd
	
	ACTIVATE MSDIALOG oDlg ON INIT   (EnchoiceBar(oDlg,{||nOpcA:=If(oGetd:TudoOk().And.Obrigatorio(aGets,aTela),1,0),oDlg:End()},{||oDlg:End()},,))
	
	
	_lRet := .F.
	If nOpcA == 1
		Begin Transaction
		_lRet := u_DW_GrvDoc(aHeader,aCols)
		EvalTrigger()
		End Transaction
	EndIf
	
	If _lRet .and. MsgYesNo("Deseja Reprocessar o Documento ?","Reprocessamento")
		U_GravaSX1("MTA930    ", "01", M->F2_EMISSAO )
		U_GravaSX1("MTA930    ", "02", M->F2_EMISSAO )
		U_GravaSX1("MTA930    ", "03", 2 )  //PEGA PELO PRESEL SAIDASP2
		U_GravaSX1("MTA930    ", "04", M->F2_DOC )
		U_GravaSX1("MTA930    ", "05", M->F2_DOC )
		U_GravaSX1("MTA930    ", "06", M->F2_SERIE )
		U_GravaSX1("MTA930    ", "07", M->F2_SERIE )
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


user Function DW_GrvDoc(aHeader,aCols)


Local _nPosItem := aScan(aHeader, {|x| AllTrim(x[2])=="D2_ITEM"})
Local _nPosCod  := aScan(aHeader, {|x| AllTrim(x[2])=="D2_COD"})
Local _cCliente := M->F2_CLIENTE
Local _cLoja    := M->F2_LOJA
Local _cDoc     := M->F2_DOC
Local _cSerie   := M->F2_SERIE
Local _lGravou  := .F.
Local _nNumReg  := 0
bCampo 	:= {|nCPO| Field(nCPO) }


DbSelectArea("SF2")
DbSetOrder(2)//F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
If DbSeek(xFilial("SF2")+_cCliente+_cLoja+_cDoc+_cSerie)
	
	RecLock("SF2",.F.)
	For nY := 1 TO FCount()
		FieldPut(nY,M->&(EVAL(bCampo,nY)))
		_lGravou  := .T.
	Next nY
	
	MsUnlock()
	
Endif

if _lGravou
	DbSelectArea("SD2")
	DbSetOrder(3)	//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	
	//substitui todos valores do acols para a tabela SD2.
	For nX := 1 to Len(aCols)
		//Posiciona no registro do SD2
		If DbSeek(xFilial("SD2")+_cDoc+_cSerie+_cCliente+_cLoja+aCols[nX][_nPosCod]+aCols[nX][_nPosItem])
			RecLock("SD2",.F.)
			
			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					SD2->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					_lGravou  := .T.
				EndIf
			Next nY
			
			MsunLock()
		Endif
	Next nX
Endif

if _lGravou // valida informações e totaliza impostos no cabeçalho
	
	//Verificar
	/*F2_VALICM
	F2_BASEICM
	F2_VALIPI
	F2_BASEIPI
	F2_VALMERC
	F2_BRICMS
	F2_ICMSRET
	F2_DESPESA
	F2_BASIMP1
	F2_BASIMP2
	F2_BASIMP3
	F2_BASIMP4
	F2_BASIMP5
	F2_BASIMP6
	F2_VALIMP1
	F2_VALIMP2
	F2_VALIMP3
	F2_VALIMP4
	F2_VALIMP5
	F2_VALIMP6*/
	
	//Soma valores dos itens
	aStru  := SF2->(dbStruct())
	
	cQuery := "Select SUM(D2_VALICM) as F2_VALICM,"
	cQuery += " SUM(D2_BASEICM) as F2_BASEICM, "
	cQuery += " SUM(D2_VALIPI)  as F2_VALIPI, "
	cQuery += " SUM(D2_BASEIPI) as F2_BASEIPI, "
	cQuery += " SUM(D2_TOTAL)   as F2_VALMERC, "
	cQuery += " SUM(D2_BRICMS)  as F2_BRICMS, "
	cQuery += " SUM(D2_ICMSRET) as F2_ICMSRET, "
	cQuery += " SUM(D2_DESPESA) as F2_DESPESA, "
	cQuery += " SUM(D2_VALIMP1) as F2_VALIMP1, "
	cQuery += " SUM(D2_VALIMP2) as F2_VALIMP2, "
	cQuery += " SUM(D2_VALIMP3) as F2_VALIMP3, "
	cQuery += " SUM(D2_VALIMP4) as F2_VALIMP4, "
	cQuery += " SUM(D2_VALIMP5) as F2_VALIMP5, "
	cQuery += " SUM(D2_VALIMP6) as F2_VALIMP6, "
	cQuery += " SUM(D2_BASIMP1) as F2_BASIMP1, "
	cQuery += " SUM(D2_BASIMP2) as F2_BASIMP2, "
	cQuery += " SUM(D2_BASIMP3) as F2_BASIMP3, "
	cQuery += " SUM(D2_BASIMP4) as F2_BASIMP4, "
	cQuery += " SUM(D2_BASIMP5) as F2_BASIMP5, "
	cQuery += " SUM(D2_BASIMP6) as F2_BASIMP6 "
	cQuery += " from "+RetSqlName("SD2") +" SD2"
	cQuery += " where SD2.D_E_L_E_T_ = ' ' "
	cQuery += " and D2_FILIAL = '" + xFilial("SD2") + "'"
	cQuery += " and D2_DOC = '"+_cDoc+"'"
	cQuery += " and D2_SERIE = '"+_cSerie+"'"
	cQuery += " and D2_CLIENTE = '"+_cCliente+"'"
	cQuery += " and D2_LOJA = '"+_cLoja+"'"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"_SD2",.F.,.T.)
	
	For nX := 1 To len(aStru)
		If aStru[nX][2] <> "C" .And. FieldPos(aStru[nX][1])<>0
			TcSetField("_SD2",aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
		EndIf
	Next nX
	
	
	DBSelectArea("_SD2")
	_SD2->(DbGotop())
	DO While _SD2->(!Eof())
		_nNumReg += 1
		_SD2->(DbSkip())
	EndDO
	_SD2->(DbGotop())
	
	_cDif := ""
	DbSelectArea("SF2")
	DbSetOrder(2)//F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
	If DbSeek(xFilial("SF2")+_cCliente+_cLoja+_cDoc+_cSerie) .and. _nNumReg == 1
		
		_cPict := PesqPict("SF2", "F2_VALBRUT")
		
		If SF2->F2_VALICM <> _SD2->F2_VALICM
			_cDif += "VALICM  - Calculado : " + Transform(_SD2->F2_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASEICM <> _SD2->F2_BASEICM
			_cDif += "BASEICM - Calculado : " + Transform(_SD2->F2_BASEICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASEICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIPI <> _SD2->F2_VALIPI
			_cDif += "VALIPI  - Calculado : " + Transform(_SD2->F2_VALIPI ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIPI ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASEIPI <> _SD2->F2_BASEIPI
			_cDif += "BASEIPI - Calculado : " + Transform(_SD2->F2_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALICM ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALMERC <> _SD2->F2_VALMERC
			_cDif += "VALMERC - Calculado : " + Transform(_SD2->F2_VALMERC ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALMERC ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BRICMS <> _SD2->F2_BRICMS
			_cDif += "BRICMS  - Calculado : " + Transform(_SD2->F2_BRICMS ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BRICMS ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_ICMSRET <> _SD2->F2_ICMSRET
			_cDif += "ICMSRET - Calculado : " + Transform(_SD2->F2_ICMSRET ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_ICMSRET ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_DESPESA <> _SD2->F2_DESPESA
			_cDif += "DESPESA - Calculado : " + Transform(_SD2->F2_DESPESA ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_DESPESA ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP1 <> _SD2->F2_VALIMP1
			_cDif += "IMP1    - Calculado : " + Transform(_SD2->F2_VALIMP1 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP1 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP2 <> _SD2->F2_VALIMP2
			_cDif += "IMP2    - Calculado : " + Transform(_SD2->F2_VALIMP2 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP2 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP3 <> _SD2->F2_VALIMP3
			_cDif += "IMP3    - Calculado : " + Transform(_SD2->F2_VALIMP3 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP3 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP4 <> _SD2->F2_VALIMP4
			_cDif += "IMP4    - Calculado : " + Transform(_SD2->F2_VALIMP4 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP4 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP5 <> _SD2->F2_VALIMP5
			_cDif += "VALCOF  - Calculado : " + Transform(_SD2->F2_VALIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP5 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_VALIMP6 <> _SD2->F2_VALIMP6
			_cDif += "VALPIS  - Calculado : " + Transform(_SD2->F2_VALIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP6 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP1 <> _SD2->F2_BASIMP1
			_cDif += "BASIMP1 - Calculado : " + Transform(_SD2->F2_BASIMP1 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP1 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP2 <> _SD2->F2_BASIMP2
			_cDif += "BASIMP2 - Calculado : " + Transform(_SD2->F2_BASIMP2 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP2 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP3 <> _SD2->F2_BASIMP3
			_cDif += "BASIMP3 - Calculado : " + Transform(_SD2->F2_BASIMP3 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP3 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP4 <> _SD2->F2_BASIMP4
			_cDif += "BASIMP4 - Calculado : " + Transform(_SD2->F2_BASIMP4 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP4 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP5 <> _SD2->F2_BASIMP5
			_cDif += "BASECOF - Calculado : " + Transform(_SD2->F2_BASIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP5 ,_cPict) + CHR(13)+CHR(10)
		Endif
		If 	SF2->F2_BASIMP6 <> _SD2->F2_BASIMP6
			_cDif += "BASEPIS - Calculado : " + Transform(_SD2->F2_BASIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP6 ,_cPict) + CHR(13)+CHR(10)
		Endif
		
	Endif
	
	If !Empty(_cDif)
		
		If MsgYesNo("Encontradas divergencias entre cabeçalho e itens da nota fiscal. Deseja corrigir automaticamente?"+CHR(13)+CHR(10)+_cDif,"Divergencia")
			RecLock("SF2",.F.)
			SF2->F2_VALICM  := _SD2->F2_VALICM
			SF2->F2_BASEICM := _SD2->F2_BASEICM
			SF2->F2_VALIPI  := _SD2->F2_VALIPI
			SF2->F2_BASEIPI := _SD2->F2_BASEIPI
			SF2->F2_VALMERC := _SD2->F2_VALMERC
			SF2->F2_BRICMS  := _SD2->F2_BRICMS
			SF2->F2_ICMSRET := _SD2->F2_ICMSRET
			SF2->F2_DESPESA := _SD2->F2_DESPESA
			SF2->F2_VALIMP1 := _SD2->F2_VALIMP1
			SF2->F2_VALIMP2 := _SD2->F2_VALIMP2
			SF2->F2_VALIMP3 := _SD2->F2_VALIMP3
			SF2->F2_VALIMP4 := _SD2->F2_VALIMP4
			SF2->F2_VALIMP5 := _SD2->F2_VALIMP5
			SF2->F2_VALIMP6 := _SD2->F2_VALIMP6
			SF2->F2_BASIMP1 := _SD2->F2_BASIMP1
			SF2->F2_BASIMP2 := _SD2->F2_BASIMP2
			SF2->F2_BASIMP3 := _SD2->F2_BASIMP3
			SF2->F2_BASIMP4 := _SD2->F2_BASIMP4
			SF2->F2_BASIMP5 := _SD2->F2_BASIMP5
			SF2->F2_BASIMP6 := _SD2->F2_BASIMP6
			MsUnLock()
			
		Endif
	Endif
	
	
	 _SD2->(dbCloseArea())
Endif



Return _lGravou


User Function DW_ALTLEG()
Local aCores := {}

aCores := {{"ENABLE","Normal"},;
{"BR_AMARELO","Devolução"},;
{"DISABLE","N/A"}}
BrwLegenda(cCadastro,"Legenda",aCores)

Return(.T.)

#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

#DEFINE MAXITENS 500

/*__________________________________________________________________________
╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕
╕╕+-----------------------------------------------------------------------+╕╕
╕╕╕FunГЮo    ╕ RFUN27B  ╕ Autor ╕ Joao Elso      ╕ Data ╕ 2018/11/20	  ╕╕╕
╕╕+----------+------------------------------------------------------------╕╕╕
╕╕╕DescriГЮo ╕Cadastro de beneficiario seguro de vida					  ╕╕╕
╕╕+----------+------------------------------------------------------------╕╕╕
╕╕╕ Uso      ╕Concebra                                                    ╕╕╕
╕╕+-----------------------------------------------------------------------+╕╕
╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕╕
*/

User Function RFUN27B
	local aArea := getArea()
	local cField := ""

	private gwFields := {}
	private gwFBrw := {}
	private gwAlias := "GWSRA"
	private gwTab

	Private cCadastro := "Cadastro de Beneficiarios"
	Private aRotina := {{ "Visualizar"	,"U_RFUN27BV()"		,0	,2	,0	,.T.	}	,;	//"Visualizar"
	{ "Incluir"		,"U_RFUN27BI()"	    ,0	,3	,0	,.T.	}	,;	//"Incluir"
	{ "Alterar"		,"U_RFUN27BA()"   	,0	,4	,0	,.T.	}	,;	//"Alterar"
	{ "Excluir"		,"U_RFUN27BE()"	    ,0	,5	,0	,.T.	} 	}	//"Excluir"

	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

	MONTATRAB()

	DbSelectArea(gwTab:GetAlias())

	/*
	[n][1]  -->  DescriГЦo do campo
	[n][2]  -->  Nome do campo
	[n][3]  -->  Tipo do dado: ⌠C■ (caracter), ⌠N■ (numИrico), ⌠D■ (data), etc.
	[n][4]  -->  Tamanho
	[n][5]  -->  NЗmero de casas decimais
	[n][6]  -->  Picture (formataГЦo dos dados)
	*/

	mBrowse( 6,1,22,75,gwTab:GetAlias(),gwFBrw)

	gwTab:Delete() 
	DbCloseArea('TMP')
	restArea(aArea)
Return


STATIC FUNCTION MONTATRAB() 
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	
	local nI := 1
	
	DbSelectArea("ZZ8")
	
	DbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(DbGoTop())
	
	if SX3->(DbSeek("SRA"))
		while !SX3->(EoF()) .AND. SX3->X3_ARQUIVO == 'SRA'
			if (SX3->X3_BROWSE == 'S' .OR. alltrim(SX3->X3_CAMPO) == 'RA_FILIAL') .AND. SX3->X3_CONTEXT <> 'V'
				aAdd(gwFBrw,{ALLTRIM(SX3->X3_TITULO), ALLTRIM(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO, SX3->X3_DECIMAL,alltrim(SX3->X3_PICTURE)})
				aAdd(gwFields,      { ALLTRIM(SX3->X3_CAMPO)     ,     SX3->X3_TIPO     , SX3->X3_TAMANHO          , SX3->X3_DECIMAL}) 
			endif
			SX3->(DbSkip())
		enddo
	endif	
	/*
	FWTemporaryTable():New( [<cAlias>], [<aFields>] )-> Objeto FWTemporaryTable
	cAlias Caracter Alias a ser utilizado pela tabela.
	aFields Array Array com estrutura de campos:
	[1] Nome
	[2] Tipo
	[3] Tamanho
	[4] Decimal
	*/
	gwTab := FWTemporaryTable():New( gwAlias )
	gwTab:SetFields( gwFields )	

	gwTab:AddIndex("indice1", {"RA_FILIAL","RA_MAT"} )

	gwTab:Create()

	cQuery := "SELECT DISTINCT SRA.*  " + cEoL
	cQuery += "FROM SRA010 SRA" + cEoL
	cQuery += "INNER JOIN ZZ8010 ZZ8 ON ZZ8.ZZ8_FILIAL = SRA.RA_FILIAL AND ZZ8.ZZ8_MAT = SRA.RA_MAT AND ZZ8.D_E_L_E_T_ = SRA.D_E_L_E_T_" + cEoL
	cQuery += "WHERE SRA.D_E_L_E_T_ <> '*'" + cEoL

	MemoWrite("C:\temp\RFUN27B.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	MPSysOpenQuery( cQuery, 'TMP' )

	DbSelectArea('TMP')

	While !TMP->(Eof()) 
		RecLock(gwAlias, .T.)
		for nI := 1 to len(gwFields)
			cField :=  gwFields[nI][1]
			if gwFields[nI][2] == 'C' .OR. gwFields[nI][2] == 'N'
				GWSRA->&cField :=  TMP->&cField
			elseif gwFields[nI][2] == 'D'
				GWSRA->&cField :=  StoD(TMP->&cField)
			endif
		next
		GWSRA->(msUnlock()) 
		TMP->(dbskip())
	Enddo 

RETURN 


User Function RFUN27BI(cAlias,nReg,nOpc)
	Local oDlg 		:= Nil
	Local lGravou		:= .F.
	Local nOpcA			:= 0
	local nOpc := 0
	Local oGetD			:= Nil
	Local aGet			:= {}
	Local nSaveSX8		:= GetSX8Len()
	Local aNoFields		:= {}			// Campos que nяo serяo adicionados ao aHeader
	Local bkpinclui		:= INCLUI
	Local bkpaltera		:= ALTERA

	Private aCols		:= {}
	Private aHeader		:= {}
	Private nPosLotCtl  := 0
	Private nPosDValid  := 0
	Private gwFilial	:= xFilial("ZZ8")
	Private gwMat:= CriaVar("ZZ8_MAT")

	///ииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииии╞
	//=Montagem do Array do Cabecalho                                          =
	//ЬииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииЭ

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("ZZ8_FILIAL")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	dbSeek("ZZ8_MAT")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

	///иииииииииииииииииииииии╞
	//=Montagem aHeader, aCols=
	//ЬиииииииииииииииииииииииЭ

	aNoFields := {	"ZZ8_FILIAL"	,"ZZ8_MAT"	}

	nOpc := 3
	INCLUI := .T.
	ALTERA := .F.

	If Len(aHeader) == 0 .AND. Len(aCols) == 0
		FillGetDados(	nOpc			,"ZZ8"			,		1		,/*cSeek*/		,;
		/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
		/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
		/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	Endif

	//aCols[1][GdFieldPos("Z6_ITEM")] := "01"

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSizeAut 	    := MsAdvSize()

	AAdd( aObjects, { 0,    65, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela

	@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,2] MSGET gwFilial	SIZE 060,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZZ8_FILIAL")  ;
	WHEN .F. ;

	@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,4] MSGET gwMat  SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("ZZ8_MAT") ;
	WHEN VisualSX3("ZZ8_MAT");
	F3 'SRA'

	oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_f27BLOK()", "U_f27BTOK()","+++ZZ8_SEQ",.T.,NIL,NIL,NIL,MAXITENS)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,IIF(oGetd:TudoOk().And. U_f27BTOK(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

	If ( nOpcA == 1 )

		Begin Transaction

			lGravou := f27Grava(1)

			If ( lGravou )

				EvalTrigger()

				While ( GetSX8Len() > nSaveSx8 )

					ConfirmSx8()

				EndDo

			EndIf

		End Transaction

	EndIf

	While ( GetSX8Len() > nSaveSx8 )

		RollBackSx8()

	EndDo

	INCLUI := bkpinclui
	ALTERA := bkpaltera

	fRefresh(nOpc,gwFilial,gwMat,nOpcA)

Return(lGravou)

User Function RFUN27BA(cAlias,nReg,nOpc)
	Local oDlg 		:= Nil
	Local lGravou		:= .F.
	Local nOpcA			:= 0
	Local oGetD			:= Nil
	Local aGet			:= {}
	Local nSaveSX8		:= GetSX8Len()
	Local aNoFields		:= {}			// Campos que nяo serяo adicionados ao aHeader
	Local bkpinclui		:= INCLUI
	Local bkpaltera		:= ALTERA
	Local aTravas		:= {}	
	Local lTravas		:= .T.		
	Local mbFil := gwAlias + '->RA_FILIAL'
	local mbMat := gwAlias + '->RA_MAT'

	Private aCols		:= {}
	Private aHeader		:= {}
	Private nPosLotCtl  := 0
	Private nPosDValid  := 0
	Private gwFilial	:= &mbFil
	Private gwMat:= &mbMat

	///ииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииии╞
	//=Montagem do Array do Cabecalho                                          =
	//ЬииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииЭ

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("ZZ8_FILIAL")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	dbSeek("ZZ8_MAT")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

	///иииииииииииииииииииииии╞
	//=Montagem aHeader, aCols=
	//ЬиииииииииииииииииииииииЭ
	cSeek	:= gwFilial + gwMat 
	cWhile	:= "ZZ8->ZZ8_FILIAL + ZZ8->ZZ8_MAT"
	aNoFields := {	"ZZ8_FILIAL"	,"ZZ8_MAT"	}

	nOpc := 4
	INCLUI := .F.
	ALTERA := .T.


	If Len(aHeader) == 0 .AND. Len(aCols) == 0
		lTravas := FillGetDados(	nOpc,"ZZ8",1,cSeek,	{|| &cWhile }	,{|| .T. },aNoFields,/*aYesFields*/	,/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("ZZ8", aTravas) }	)
	Endif


	If ( lTravas )

		DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

		aSize           := {}
		aObjects        := {}
		aInfo           := {}
		aSizeAut 	    := MsAdvSize()

		AAdd( aObjects, { 0,    65, .T., .F. } )
		AAdd( aObjects, { 100, 100, .T., .T. } )

		aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects )
		aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
		{{10,40,105,140,200,234,275,200,225,260,285,265},;
		If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
		Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
		{6,34,200,215},;
		{6,34,80,113,160,185},;
		{6,34,245,268,260},;
		{10,50,150,190},;
		{273,130,190},;
		{8,45,80,103,139,173,200,235,270},;
		{133,190,144,190,289,293},;
		{142,293,140},;
		{9,47,188,148,9,146} } )

		oDlg:lMaximized := .T. //Maximiza a janela

		@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,2] MSGET gwFilial	SIZE 060,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		WHEN .F. ;

		@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,4] MSGET gwMat  SIZE 150,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		VALID CheckSX3("ZZ8_MAT") ;
		WHEN VisualSX3("ZZ8_MAT");
		F3 'SRA'

		oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc, "U_f27BLOK()", "U_f27BTOK()","+++ZZ8_SEQ",.T.,NIL,NIL,NIL,MAXITENS)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,IIF(oGetd:TudoOk().And. U_f27BTOK(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

		If ( nOpcA == 1 )

			Begin Transaction

				lGravou := f27Grava(2)

				If ( lGravou )

					EvalTrigger()

					While ( GetSX8Len() > nSaveSx8 )

						ConfirmSx8()

					EndDo

				EndIf

			End Transaction

		EndIf
	Endif

	While ( GetSX8Len() > nSaveSx8 )

		RollBackSx8()

	EndDo

	AtDestravaReg( aTravas )

	INCLUI := bkpinclui
	ALTERA := bkpaltera

Return(lGravou)

user function gMat(gwMat)
	local nSeq := "000"
	local cQuery := ""
	Local cEoL := chr(13)+chr(10)
	local gwFilial := xFilial("ZZ8")

	cQuery := "SELECT MAX(ZZ8_SEQ) AS ZZ8_SEQ " + cEoL
	cQuery += "FROM "+RetSqlName("ZZ8")+" ZZ8" +cEoL
	cQuery += "WHERE ZZ8.D_E_L_E_T_ <> '*' " + cEoL
	cQuery += " AND ZZ8_FILIAL = '"+gwFilial+"' AND ZZ8_MAT = '"+gwMat+"'" + cEoL

	MemoWrite("C:\temp\RFUN27B.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZ8") > 0
		XZZ8->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZ8"
	dbSelectArea("XZZ8")
	XZZ8->(dbGoTop())
	if !XZZ8->(EoF())
		nSeq := PadL((val(XZZ8->ZZ8_SEQ) + 1),3,"0")
	endif
return nSeq

User function RFUN27BV
	Local oDlg 		:= Nil
	Local lGravou		:= .F.
	Local nOpcA			:= 0
	Local oGetD			:= Nil
	Local aGet			:= {}
	Local nSaveSX8		:= GetSX8Len()
	Local aNoFields		:= {}			// Campos que nяo serяo adicionados ao aHeader
	Local bkpinclui		:= INCLUI
	Local bkpaltera		:= ALTERA
	Local aTravas		:= {}	
	Local lTravas		:= .T.		
	Local mbFil := gwAlias + '->RA_FILIAL'
	local mbMat := gwAlias + '->RA_MAT'


	Private aCols		:= {}
	Private aHeader		:= {}
	Private nPosLotCtl  := 0
	Private nPosDValid  := 0
	Private gwFilial	:= &mbFil
	Private gwMat:= &mbMat

	///ииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииии╞
	//=Montagem do Array do Cabecalho                                          =
	//ЬииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииЭ

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("ZZ8_FILIAL")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	dbSeek("ZZ8_MAT")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

	///иииииииииииииииииииииии╞
	//=Montagem aHeader, aCols=
	//ЬиииииииииииииииииииииииЭ
	cSeek	:= gwFilial + gwMat 
	cWhile	:= "ZZ8->ZZ8_FILIAL + ZZ8->ZZ8_MAT"
	aNoFields := {	"ZZ8_FILIAL"	,"ZZ8_MAT"	}

	nOpc := 2
	INCLUI := .F.
	ALTERA := .F.

	If Len(aHeader) == 0 .AND. Len(aCols) == 0
		lTravas := FillGetDados(	nOpc,"ZZ8",1,cSeek,	{|| &cWhile }	,{|| .T. },aNoFields,/*aYesFields*/	,/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("ZZ8", aTravas) }	)
	Endif


	If ( lTravas )

		DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

		aSize           := {}
		aObjects        := {}
		aInfo           := {}
		aSizeAut 	    := MsAdvSize()

		AAdd( aObjects, { 0,    65, .T., .F. } )
		AAdd( aObjects, { 100, 100, .T., .T. } )

		aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects )
		aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
		{{10,40,105,140,200,234,275,200,225,260,285,265},;
		If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
		Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
		{6,34,200,215},;
		{6,34,80,113,160,185},;
		{6,34,245,268,260},;
		{10,50,150,190},;
		{273,130,190},;
		{8,45,80,103,139,173,200,235,270},;
		{133,190,144,190,289,293},;
		{142,293,140},;
		{9,47,188,148,9,146} } )

		oDlg:lMaximized := .T. //Maximiza a janela

		@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,2] MSGET gwFilial	SIZE 060,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		WHEN .F. ;

		@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,4] MSGET gwMat  SIZE 150,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		VALID CheckSX3("ZZ8_MAT") ;
		WHEN .F.;
		F3 'SRA'

		oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue()" /*"U_f27BLOK()"*/, "AllwaysTrue()"/*"U_f27BTOK()"*/,"+++ZZ8_SEQ",.T.,NIL,NIL,NIL,MAXITENS)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})

		If ( nOpcA == 1 )

			Begin Transaction

				lGravou := f27Grava(2)

				If ( lGravou )

					EvalTrigger()

					While ( GetSX8Len() > nSaveSx8 )

						ConfirmSx8()

					EndDo

				EndIf

			End Transaction

		EndIf
	Endif

	While ( GetSX8Len() > nSaveSx8 )

		RollBackSx8()

	EndDo

	AtDestravaReg( aTravas )

	INCLUI := bkpinclui
	ALTERA := bkpaltera

Return(lGravou)

User function RFUN27BE
	Local oDlg 		:= Nil
	Local lGravou		:= .F.
	Local nOpcA			:= 0
	Local oGetD			:= Nil
	Local aGet			:= {}
	Local nSaveSX8		:= GetSX8Len()
	Local aNoFields		:= {}			// Campos que nяo serяo adicionados ao aHeader
	Local bkpinclui		:= INCLUI
	Local bkpaltera		:= ALTERA
	Local aTravas		:= {}	
	Local lTravas		:= .T.		
	Local mbFil := gwAlias + '->RA_FILIAL'
	local mbMat := gwAlias + '->RA_MAT'



	Private aCols		:= {}
	Private aHeader		:= {}
	Private nPosLotCtl  := 0
	Private nPosDValid  := 0
	Private gwFilial	:= &mbFil
	Private gwMat:= &mbMat

	///ииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииии╞
	//=Montagem do Array do Cabecalho                                          =
	//ЬииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииииЭ

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("ZZ8_FILIAL")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	dbSeek("ZZ8_MAT")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

	///иииииииииииииииииииииии╞
	//=Montagem aHeader, aCols=
	//ЬиииииииииииииииииииииииЭ
	cSeek	:= gwFilial + gwMat 
	cWhile	:= "ZZ8->ZZ8_FILIAL + ZZ8->ZZ8_MAT"
	aNoFields := {	"ZZ8_FILIAL"	,"ZZ8_MAT"	}

	nOpc := 5
	INCLUI := .F.
	ALTERA := .F.

	If Len(aHeader) == 0 .AND. Len(aCols) == 0
		lTravas := FillGetDados(	nOpc,"ZZ8",1,cSeek,	{|| &cWhile }	,{|| .T. },aNoFields,/*aYesFields*/	,/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/,/*aHeaderAux*/,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("ZZ8", aTravas) }	)
	Endif


	If ( lTravas )

		DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

		aSize           := {}
		aObjects        := {}
		aInfo           := {}
		aSizeAut 	    := MsAdvSize()

		AAdd( aObjects, { 0,    65, .T., .F. } )
		AAdd( aObjects, { 100, 100, .T., .T. } )

		aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects )
		aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
		{{10,40,105,140,200,234,275,200,225,260,285,265},;
		If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
		Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
		{6,34,200,215},;
		{6,34,80,113,160,185},;
		{6,34,245,268,260},;
		{10,50,150,190},;
		{273,130,190},;
		{8,45,80,103,139,173,200,235,270},;
		{133,190,144,190,289,293},;
		{142,293,140},;
		{9,47,188,148,9,146} } )

		oDlg:lMaximized := .T. //Maximiza a janela

		@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,2] MSGET gwFilial	SIZE 060,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		WHEN .F. ;

		@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
		@ 039,aPosGet[1,4] MSGET gwMat  SIZE 150,011 	OF oDlg PIXEL ;
		PICTURE "@!" ;
		VALID CheckSX3("ZZ8_MAT") ;
		WHEN .F.;
		F3 'SRA'

		oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue()" /*"U_f27BLOK()"*/, "AllwaysTrue()"/*"U_f27BTOK()"*/,"+++ZZ8_SEQ",.T.,NIL,NIL,NIL,MAXITENS)

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})

		If ( nOpcA == 1 )

			Begin Transaction

				lGravou := f27Grava(3)

				If ( lGravou )

					EvalTrigger()

					While ( GetSX8Len() > nSaveSx8 )

						ConfirmSx8()

					EndDo

				EndIf

			End Transaction

		EndIf
	Endif

	While ( GetSX8Len() > nSaveSx8 )

		RollBackSx8()

	EndDo

	AtDestravaReg( aTravas )

	INCLUI := bkpinclui
	ALTERA := bkpaltera

	fRefresh(nOpc,gwFilial,gwMat,nOpcA)

Return(lGravou)


Static Function f27Grava(nOpcao) // nOpcao >> 1 - Inclusao;  2 - Alteracao;  3 - Exclusao
	
	Local nCntFor := 1
	Local nCntFor2:= 0
	
	private mv_par01 := ""
	private mv_par02 := ""
	private mv_par03 := ""
	private mv_par04 := ""
	private mv_par05 := ""
	private mv_par06 := ""

	nUsado  := Len(aHeader)
	lGravou := .F.
	



	Do Case

		Case ( nOpcao <> 3 ) // Diferente de exclusao

		// Diego Bueno - 13/06/2016 - Deleta todos os itens para gravar os itens que estao no aCols
		dbSelectArea("ZZ8")
		ZZ8->(dbSetOrder(1))	

		If ZZ8->( dbSeek(gwFilial  + M->gwMat  ) )
			while(ZZ8->(ZZ8_FILIAL+ZZ8_MAT) == (gwFilial  + M->gwMat  )) 
				RecLock("ZZ8",.F.)
				dbDelete()
				ZZ8->(MsUnLock())
				ZZ8->(DbSkip())
			enddo
		Endif



		For nCntFor := 1 To Len(aCols) 

			If !aCols[nCntFor][nUsado+1]  // Regsitro nЦo deletado


				RecLock("ZZ8",.T.)


				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						ZZ8->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2

				ZZ8->ZZ8_FILIAL := gwFilial
				ZZ8->ZZ8_MAT	:= M->gwMat			

				lGravou := .T.
				ZZ8->(MsUnLock())

			Else // Registro deletado
				LOOP


			EndIf

		Next nCntFor

		OtherWise

		For nCntFor := 1 To Len(aCols)

			dbSelectArea("ZZ8")
			dbSetOrder(1)
			If ( dbSeek(gwFilial + M->gwMat ))
				RecLock("ZZ8")
				dbDelete()
			EndIf

		Next

	EndCase



Return(lGravou)

static function fRefresh(gwOp,rFilial,rMat,nOpcA)
	local oBrowser := GetMBrowse()
	local aArea := getArea()
	local gwUnlock := gwAlias + "->(MsUnLock())"
	
	Local nI := 1
	
	if nOpcA == 1
		if gwOp == 3 //Inclusao
			dbSelectArea("SRA")
			SRA->(DbSetOrder(1))//

			if SRA->(DbSeek(rFilial + rMat))
				RecLock(gwAlias, .T.)
				for nI := 1 to len(gwFields)
					cField :=  gwFields[nI][1]
					if gwFields[nI][2] == 'C' .OR. gwFields[nI][2] == 'N'
						GWSRA->&cField :=  SRA->&cField
					elseif gwFields[nI][2] == 'D'
						GWSRA->&cField :=  SRA->&cField
					endif
				next
				&gwUnlock
			endif

		elseif gwOp == 5 //Exclusao
			dbSelectArea(gwAlias)
			RecLock(gwAlias, .F.)
			dbDelete()
			&gwUnlock
		endif
	endif
	oBrowser:Refresh
	restArea(aArea)
return

user function f27BLOK()
	local lRet := .T.
	local nPosPer := 0

	nPosPer:= aScan(aHeader,{|x| AllTrim(x[2])=="ZZ8_PERCEN" })

	if aCols[n][nPosPer] > 100 .AND. !aCols[n][len(aCols[n])]
		MsgStop("Erro Percentual Superior a 100","Erro Percentual")
		return .F.
	endif

return lRet

user function f27BTOK()
	local lRet := .T.
	local nPosPer := 0
	local xCount := 1
	local gwPer := 0

	nPosPer:= aScan(aHeader,{|x| AllTrim(x[2])=="ZZ8_PERCEN" })

	for xCount := 1 to len(aCols) 
		if !aCols[xCount][len(aCols[xCount])]
			gwPer += aCols[xCount][nPosPer]
		endif
	next xCount
	if gwPer <> 100
		MsgStop("Erro Percentual diferente de 100","Erro Percentual")
		return .F.
	endif
return lRet
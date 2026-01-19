#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

*------------------------------------*
//CONTROLE DE MANUTENCAO DE FALTAS // 
*------------------------------------*
User Function MntFalta()

Local aIndexSRA		:= {}		
Local cPerg 		:= Substr("EGPEBCALC"+Space(10),1,10)
Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }

Private aRotina	:=	{	{	"Visualizar" , "U_mntvis", 0 , 2},;  	//"Visualizar" 
						{	"Alterar" , "U_mntalt", 0 , 4}}  	//"Alterar"
									

cCadastro := OemToAnsi("Manutencao") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

Return

*----------------------------------------*
//Rotina de Visualização de Registros  // 
*----------------------------------------*
User Function mntvis(cAlias,nReg,nOpcx)

Local a090nField
Local nCnt
Local nSavRec
Local oFont
Local oGroup
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME         
Private aRegs	:= {}
Private cPerg   := Substr("NEWCALCB"+Space(10),1,10)

a090nField 	:= {"ZA_FILIAL","ZA_MAT"}
nSavRec     := RecNo()
cAlias      := "SZA"

dbSelectArea( cAlias )
dbSetOrder(1) //ZA_FILIAL+ZA_MAT+DTOS(ZA_UTILDE)
IF !dbSeek(cFil__ + cMat)
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0
While !Eof() .And. ZA_FILIAL + ZA_MAT == cFil__ + cMat 
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")           
	dbGoTo(nSavRec)
	Return( .F. )
Endif

Private aTELA[0,0],aGETS[0],aHeader[0],nUsado:=0


Aadd(aHeader,{'Periodo Inicial'	,	'ZA_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZA' } )
Aadd(aHeader,{'Periodo Final'	,	'ZA_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZA' } )
Aadd(aHeader,{'Quant Falta VT'	,	'ZA_QTDVT'     	, '999'					,03, 0, '', '', 'N', 'SZA' } )
Aadd(aHeader,{'Quant Falta VR'	,	'ZA_QTDVR'     	, '999'					,03, 0, '', '', 'N', 'SZA' } )

dbSelectArea(cAlias)
dbSetOrder(1) //ZA_FILIAL+ZA_MAT+DTOS(ZA_UTILDE)
dbSeek( cFil__ + cMat )

nOpcA := 0
Private aCols[nCnt,4] //aki
		
nCnt   :=0
nUsado :=0
While !Eof() .And. ZA_FILIAL + ZA_MAT == cFil__ + cMat
		nCnt++			
		
		aCols[nCnt,01] := SZA->ZA_UTILDE 
		aCols[nCnt,02] := SZA->ZA_UTILATE				
		aCols[nCnt,03] := SZA->ZA_QTDVT
		aCols[nCnt,04] := SZA->ZA_QTDVR
		
	dbSkip()
EndDo

nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Manutencao de Faltas - Beneficios") From 9,0 To 28,80 OF oMainWnd  
// Monta Cabecalho
@ 16.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5,  28.0  SAY OemToAnsi(cMat)
@ 16.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5,  82.0  SAY OemToAnsi(cNome)

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.F.,,2,,1000)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()})

cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )

Return Nil

*-------------------------------------*
//Rotina de Alteracao de Registros  // 
*-------------------------------------*
User Function mntalt(cAlias,nReg,nOpcx)

Local a090nField := {}
Local aVirtual   := {}
Local aRegAltera := {}
Local cMat       := SRA->RA_MAT
Local cNome      := SRA->RA_NOME
Local cFil__	 := SRA->RA_FILIAL
Local nCnt
Local nSavRec
Local oFont
Local oGroup
Private aRegs		:= {}
Private cPerg   	:= Substr("NEWCALCB"+Space(10),1,10)

a090nField := {"ZA_FILIAL","ZA_MAT"}

nValLanc         := 0
nValCalc         := 0
nSavRec          := RecNo()
cAlias           := "SZA"

dbSelectArea( cAlias )
dbSetOrder(1) //ZA_FILIAL+ZA_MAT
IF !dbSeek(cFil__ + cMat)
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0
While !Eof() .And. ZA_FILIAL + ZA_MAT == cFil__ + cMat 
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return .F.
Endif

//Monta a entrada de dados do Arquivo
Private aTELA[0,0],aGETS[0],aHeader[0],Continua:=.F.,nUsado:=0
	

Aadd(aHeader,{'Periodo Inicial'	,	'ZA_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZA' } )
Aadd(aHeader,{'Periodo Final'	,	'ZA_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZA' } )
Aadd(aHeader,{'Quant Falta VT'	,	'ZA_QTDVT'     	, '999'					,03, 0, '', '', 'N', 'SZA' } )
Aadd(aHeader,{'Quant Falta VR'	,	'ZA_QTDVR'     	, '999'					,03, 0, '', '', 'N', 'SZA' } )
	

dbSelectArea( cAlias )
dbSetOrder(1) //ZA_FILIAL+ZA_MAT
dbSeek( cFil__ + cMat)
nOpcA := 0
Private aCols[nCnt,5] //AKI ALTERAR TAMANHO DO ACOLS + 1

nCnt   :=0
nUsado :=0
While !Eof() .And. ZA_FILIAL + ZA_MAT == cFil__ + cMat
		nCnt++			
		
		aCols[nCnt,01] := SZA->ZA_UTILDE 
		aCols[nCnt,02] := SZA->ZA_UTILATE				
		aCols[nCnt,03] := SZA->ZA_QTDVT
		aCols[nCnt,04] := SZA->ZA_QTDVR
		aCols[nCnt,05] := .F.

		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

aColsAnt := aClone(aCols)
nOpca := 0

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Manutencao de Faltas - Beneficios") From 9,0 To 28,80 OF oMainWnd  //"Valores Variaveis"
// Monta Cabecalho
@ 16.5, 	03.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5, 	28.0  SAY OemToAnsi(cMat)
@ 16.5, 	55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5, 	82.0  SAY OemToAnsi(cNome)

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.T.,,,,1000)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()})
If nOpcA == 1
	Begin Transaction
		gp090Grava(cAlias,aVirtual,aRegAltera)
		//Processa Gatilhos
		EvalTrigger()
	End Transaction
Endif

cAlias := "SRA"
dbSelectArea(cAlias)

Return Nil


*-----------------------------------*
//Rotina de Inclusao de Registros  // 
*-----------------------------------*
Static Function Gp090GrInc( cAlias , aVirtual , nIniciar  )
Local nUsado	:= 04 //Aki - numero de campos do aCols

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZA->ZA_FILIAL	:= SRA->RA_FILIAL
		SZA->ZA_MAT		:= SRA->RA_MAT

      
		For nY := 1 To Len(aHeader)
			cCampo := Trim(aHeader[nY,2])
			If Ascan(aVirtual,cCampo) # 0
				Loop
			Endif
			xConteudo := aCols[nX,nY]
			&cCampo := xConteudo
		Next nY
	Endif
Next nX
Return( NIL )  

*-----------------------------------*
//Rotina de Gravacao de Registros  //                                                                              
*-----------------------------------*
Static Function Gp090Grava(cAlias,aVirtual,aRegAltera)

Local lTudoIgual	:= .F.
Local nX			:= 0.00
Local nY			:= 0.00
Local nRegAltera	:= 0.00 
Local nUsado		:= 04 //Aki - numero de campos do aCols

Begin Transaction
	dbSelectArea(cAlias)
	If !Empty( aRegAltera )
		nRegAltera := Len(aRegAltera)
		For nX := 1 To nRegAltera

			If !aCols[nX,nUsado+1] .and. ( lTudoIgual := fCompArray( aCols[nX] , aColsAnt[nX]  ) )
				Loop
			Endif

			( cAlias )->( dbGoto( aRegAltera[nX] ) )
			RecLock(cAlias,.F.,.T.)
			
			If aCols[nX,nUsado+1]
				( cAlias )->( dbDelete() )
			Else
				For nY := 1 To Len(aHeader)
					cCampo := Trim(aHeader[nY,2])
					If Ascan(aVirtual,cCampo) # 0
						Loop
					Endif
					xConteudo := aCols[nX,nY]
					&cCampo := xConteudo
				Next nY
			Endif
		Next nX
		If Len(aCols) > nRegAltera  // Se Trata de Inclusao de Itens
			Gp090GrInc( cAlias , aVirtual , nRegAltera+1   )
		Endif
	Else
		Gp090GrInc( cAlias , aVirtual , 1   )
	Endif
	
End Transaction

Return( .T. )

*-------------------------------*
//CONTROLE DE SALDO DE FALTAS // 
*-------------------------------*
User Function MntFSaldo()

Local aIndexSRA		:= {}		
Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }

Private aRotina	:=	{{"Alterar" , "U_mntflt", 0 , 4}}  	//"Alterar"
									

cCadastro := OemToAnsi("Manutencao") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

Return

*-------------------------------------*
//Rotina de Alteracao de Registros  // 
*-------------------------------------*
User Function mntflt(cAlias,nReg,nOpcx)

Local aVirtual   := {}
Local aRegAltera := {}
Local cMat       := SRA->RA_MAT
Local cNome      := SRA->RA_NOME
Local cFil__	 := SRA->RA_FILIAL
Local nCnt
Local nSavRec
Local oFont
Local oGroup

nValLanc         := 0
nValCalc         := 0
nSavRec          := RecNo()
cAlias           := "SZC"

dbSelectArea( cAlias )
dbSetOrder(1) //ZC_FILIAL+ZC_MAT
IF !dbSeek(cFil__ + cMat)
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0
While !Eof() .And. ZC_FILIAL + ZC_MAT == cFil__ + cMat 
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return .F.
Endif

//Monta a entrada de dados do Arquivo
Private aTELA[0,0],aGETS[0],aHeader[0],Continua:=.F.,nUsado:=0
	
Aadd(aHeader,{'Saldo Falta VT'	,	'ZC_QTDVT'     	, '999'					,03, 0, '', '', 'N', 'SZC' } )
Aadd(aHeader,{'Saldo Falta VR'	,	'ZC_QTDVR'     	, '999'					,03, 0, '', '', 'N', 'SZC' } )
	

dbSelectArea( cAlias )
dbSetOrder(1) //ZC_FILIAL+ZC_MAT
dbSeek( cFil__ + cMat)
nOpcA := 0
Private aCols[nCnt,3] //AKI ALTERAR TAMANHO DO ACOLS + 1

nCnt   :=0
nUsado :=0
While !Eof() .And. ZC_FILIAL + ZC_MAT == cFil__ + cMat
		nCnt++			
		
		aCols[nCnt,01] := SZC->ZC_QTDVT
		aCols[nCnt,02] := SZC->ZC_QTDVR
		aCols[nCnt,03] := .F.

		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

aColsAnt := aClone(aCols)
nOpca := 0

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Manutencao de Saldo de Faltas - Beneficios") From 9,0 To 28,80 OF oMainWnd  //"Valores Variaveis"
// Monta Cabecalho
@ 16.5, 	03.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5, 	28.0  SAY OemToAnsi(cMat)
@ 16.5, 	55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5, 	82.0  SAY OemToAnsi(cNome)

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.T.,,,,1000)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()})
If nOpcA == 1
	Begin Transaction
		gp0Grava(cAlias,aVirtual,aRegAltera)
		//Processa Gatilhos
		EvalTrigger()
	End Transaction
Endif

cAlias := "SRA"
dbSelectArea(cAlias)

Return Nil


*-----------------------------------*
//Rotina de Inclusao de Registros  // 
*-----------------------------------*
Static Function Gp0GrInc( cAlias , aVirtual , nIniciar  )
Local nUsado	:= 02 //Aki - numero de campos do aCols

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZC->ZC_FILIAL	:= SRA->RA_FILIAL
		SZC->ZC_MAT		:= SRA->RA_MAT

      
		For nY := 1 To Len(aHeader)
			cCampo := Trim(aHeader[nY,2])
			If Ascan(aVirtual,cCampo) # 0
				Loop
			Endif
			xConteudo := aCols[nX,nY]
			&cCampo := xConteudo
		Next nY
	Endif
Next nX
Return( NIL )  

*-----------------------------------*
//Rotina de Gravacao de Registros  //                                                                              
*-----------------------------------*
Static Function Gp0Grava(cAlias,aVirtual,aRegAltera)

Local lTudoIgual	:= .F.
Local nX			:= 0.00
Local nY			:= 0.00
Local nRegAltera	:= 0.00 
Local nUsado		:= 02 //Aki - numero de campos do aCols

Begin Transaction
	dbSelectArea(cAlias)
	If !Empty( aRegAltera )
		nRegAltera := Len(aRegAltera)
		For nX := 1 To nRegAltera

			If !aCols[nX,nUsado+1] .and. ( lTudoIgual := fCompArray( aCols[nX] , aColsAnt[nX]  ) )
				Loop
			Endif

			( cAlias )->( dbGoto( aRegAltera[nX] ) )
			RecLock(cAlias,.F.,.T.)
			
			If aCols[nX,nUsado+1]
				( cAlias )->( dbDelete() )
			Else
				For nY := 1 To Len(aHeader)
					cCampo := Trim(aHeader[nY,2])
					If Ascan(aVirtual,cCampo) # 0
						Loop
					Endif
					xConteudo := aCols[nX,nY]
					&cCampo := xConteudo
				Next nY
			Endif
		Next nX
		If Len(aCols) > nRegAltera  // Se Trata de Inclusao de Itens
			Gp0GrInc( cAlias , aVirtual , nRegAltera+1   )
		Endif
	Else
		Gp0GrInc( cAlias , aVirtual , 1   )
	Endif
	
End Transaction

Return( .T. )

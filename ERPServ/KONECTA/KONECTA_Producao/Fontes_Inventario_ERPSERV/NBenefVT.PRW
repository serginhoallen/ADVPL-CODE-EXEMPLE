#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function NBenefVT()

Local cPerg 		:= Substr("EGPEBCALC"+Space(10),1,10)
Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }

aAdd(aRegs,{cPerg,'01' ,'MesAno          ?',''				 ,''			 ,'mv_ch1','C'  ,06     ,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''})
AjustaSx1(aRegs)
Pergunte(cPerg,.F.) 

Private aRotina	:=	{	{	"Manutencao" , "U_altbvt", 0 , 3},;  	//"Alterar"						
						{   "Calcular","U_CALNEWVT",0,3},;
						{   "Calc HE","U_VTDHE",0,4},;
						{   "Calc Reemb","U_REEMBVT",0,5}}

cCadastro := OemToAnsi("Lancamentos de VT") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

Return

*----------------------------------------*
//Rotina de Visualização de Registros  // 
*----------------------------------------*
User Function visbvt(cAlias,nReg,nOpcx)

Local a090nField
Local nCnt
Local nSavRec
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME         
Private aRegs	:= {}
Private cPerg   := Substr("NEWCALCB"+Space(10),1,10)

aAdd(aRegs,{cPerg,'01','Mes/Ano:','','','mv_ch1','C',06,0,0,'G','NaoVazio   ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
AjustaSx1(aRegs)
Pergunte(cPerg)

cAnoMes 	:= Mv_par01 //Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)
a090nField 	:= {"Z3_MAT","Z3_MESANO"}
nSavRec     := RecNo()
cAlias      := "SZ3"

dbSelectArea( cAlias )
dbSetOrder(3) //Z3_FILIAL+Z3_MAT+Z3_MESANO+Z3_TIPO
IF !dbSeek(cFil__ + cMat + cAnoMes)
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0
While !Eof() .And. Z3_FILIAL + Z3_MAT + Z3_MESANO  == cFil__ + cMat + cAnoMes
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


Aadd(aHeader,{'Periodo Inicial'	,	'Z3_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZ3' } )
Aadd(aHeader,{'Periodo Final'	,	'Z3_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZ3' } )
Aadd(aHeader,{'Mes/Ano'			,	'Z3_MESANO'		, '@!'					,06, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Codigo'			,	'Z3_COD' 		, '@!'					,03, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Descricao'		,	'Z3_DESC' 		, '@!'					,15, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Valor Unit'		,	'Z3_VALUNIT' 	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quantidade'		,	'Z3_QTD'     	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Falta'		,	'Z3_QTDF'     	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant SRH'		,	'Z3_QTDSRH '   	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant CMPL'		,	'Z3_QTDCMPL'   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Dias'		,	'Z3_QTDDD  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant D Afast'	,	'Z3_QTDDA  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant D Feriado'	,	'Z3_QTDDF  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Adto'		,	'Z3_QTDADT '   	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Valor Adto'		,	'Z3_VALADT '   	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Valor Total'		,	'Z3_VALTOT'  	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Tipo Calc'		,	'Z3_TIPO'   	, '@!'					,01, 0, '', '', 'C', 'SZ3' } )

dbSelectArea(cAlias)
dbSetOrder(3) //Z3_FILIAL+Z3_MAT+Z3_MESANO+Z3_TIPO
dbSeek( cFil__ + cMat + cAnoMes )

nOpcA := 0
Private aCols[nCnt,17] //aki
		
nCnt   :=0
nUsado :=0
While !Eof() .And. Z3_FILIAL + Z3_MAT + Z3_MESANO  == cFil__ + cMat + cAnoMes
		nCnt++			
		
		aCols[nCnt,01] := SZ3->Z3_UTILDE 
		aCols[nCnt,02] := SZ3->Z3_UTILATE				
		aCols[nCnt,03] := SZ3->Z3_MESANO				
		aCols[nCnt,04] := SZ3->Z3_COD
		aCols[nCnt,05] := SZ3->Z3_DESC
		aCols[nCnt,06] := SZ3->Z3_VALUNIT
		aCols[nCnt,07] := SZ3->Z3_QTD
		aCols[nCnt,08] := SZ3->Z3_QTDF
		aCols[nCnt,09] := SZ3->Z3_QTDSRH 
		aCols[nCnt,10] := SZ3->Z3_QTDCMPL
		aCols[nCnt,11] := SZ3->Z3_QTDDD  
		aCols[nCnt,12] := SZ3->Z3_QTDDA  
		aCols[nCnt,13] := SZ3->Z3_QTDDF  
		aCols[nCnt,14] := SZ3->Z3_QTDADT 
		aCols[nCnt,15] := SZ3->Z3_VALADT
		aCols[nCnt,16] := SZ3->Z3_VALTOT
		aCols[nCnt,17] := SZ3->Z3_TIPO
		
	dbSkip()
EndDo

nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento de VT") From 9,0 To 28,80 OF oMainWnd  
// Monta Cabecalho
@ 16.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5,  28.0  SAY OemToAnsi(cMat)
@ 16.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5,  82.0  SAY OemToAnsi(cNome)
@ 16.5,  200.0  SAY OemToAnsi("Periodo:") 
@ 16.5,  225.0  SAY OemToAnsi(Substr(cAnoMes,5,2) +'/'+ Substr(cAnoMes,1,4))

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.F.,,2,,1000)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()})

cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )

Return Nil

*-------------------------------------*
//Rotina de Alteracao de Registros  // 
*-------------------------------------*
User Function altbvt(cAlias,nReg,nOpcx)

Local a090nField := {}
Local aVirtual   := {}
Local aRegAltera := {}
Local cMat       := SRA->RA_MAT
Local cNome      := SRA->RA_NOME
Local cFil__	 := SRA->RA_FILIAL
Local nCnt
Local nSavRec
Private aRegs		:= {}
Private cPerg   	:= Substr("NEWCALCB"+Space(10),1,10)

aAdd(aRegs,{cPerg,'01','Mes/Ano:','','','mv_ch1','C',06,0,0,'G','NaoVazio   ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
AjustaSx1(aRegs)

Pergunte(cPerg)
cAnoMes := Mv_par01 //Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)


a090nField := {"Z3_MAT","Z3_MESANO"}

nValLanc         := 0
nValCalc         := 0
nSavRec          := RecNo()
cAlias           := "SZ3"

dbSelectArea( cAlias )
dbSetOrder(3) //Z3_FILIAL+Z3_MAT+Z3_MESANO+Z3_TIPO
If !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
Endif

nCnt := 0
While !Eof() .And. Z3_FILIAL + Z3_MAT + Z3_MESANO  == cFil__ + cMat + cAnoMes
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
	
Aadd(aHeader,{'Periodo Inicial'	,	'Z3_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZ3' } )
Aadd(aHeader,{'Periodo Final'	,	'Z3_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZ3' } )
Aadd(aHeader,{'Mes/Ano'			,	'Z3_MESANO'		, '@!'					,06, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Codigo'			,	'Z3_COD' 		, '@!'					,03, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Descricao'		,	'Z3_DESC' 		, '@!'					,15, 0, '', '', 'C', 'SZ3' } )
Aadd(aHeader,{'Valor Unit'		,	'Z3_VALUNIT' 	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quantidade'		,	'Z3_QTD'     	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Falta'		,	'Z3_QTDF'     	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant SRH'		,	'Z3_QTDSRH '   	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant CMPL'		,	'Z3_QTDCMPL'   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Dias'		,	'Z3_QTDDD  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant D Afast'	,	'Z3_QTDDA  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant D Feriado'	,	'Z3_QTDDF  '   	, '999'					,02, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Quant Adto'		,	'Z3_QTDADT '   	, '999'					,03, 0, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Valor Adto'		,	'Z3_VALADT '   	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Valor Total'		,	'Z3_VALTOT'  	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ3' } )
Aadd(aHeader,{'Tipo Calc'		,	'Z3_TIPO'   	, '@!'					,01, 0, '', '', 'C', 'SZ3' } )
	

dbSelectArea( cAlias )
dbSetOrder(3) //Z3_FILIAL+Z3_MAT+Z3_MESANO+Z3_TIPO
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,18] //AKI ALTERAR TAMANHO DO ACOLS + 1

nCnt   :=0
nUsado :=0
While !Eof() .And. Z3_FILIAL + Z3_MAT + Z3_MESANO  == cFil__ + cMat + cAnoMes
		nCnt++			
		
		aCols[nCnt,01] := SZ3->Z3_UTILDE 
		aCols[nCnt,02] := SZ3->Z3_UTILATE				
		aCols[nCnt,03] := SZ3->Z3_MESANO				
		aCols[nCnt,04] := SZ3->Z3_COD
		aCols[nCnt,05] := SZ3->Z3_DESC
		aCols[nCnt,06] := SZ3->Z3_VALUNIT
		aCols[nCnt,07] := SZ3->Z3_QTD
		aCols[nCnt,08] := SZ3->Z3_QTDF
		aCols[nCnt,09] := SZ3->Z3_QTDSRH 
		aCols[nCnt,10] := SZ3->Z3_QTDCMPL
		aCols[nCnt,11] := SZ3->Z3_QTDDD  
		aCols[nCnt,12] := SZ3->Z3_QTDDA  
		aCols[nCnt,13] := SZ3->Z3_QTDDF  
		aCols[nCnt,14] := SZ3->Z3_QTDADT 
		aCols[nCnt,15] := SZ3->Z3_VALADT
		aCols[nCnt,16] := SZ3->Z3_VALTOT
		aCols[nCnt,17] := SZ3->Z3_TIPO
		aCols[nCnt,18] := .F.

		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

aColsAnt := aClone(aCols)
nOpca := 0

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento VT") From 9,0 To 28,80 OF oMainWnd  //"Valores Vari veis"
// Monta Cabecalho
@ 16.5, 	03.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5, 	28.0  SAY OemToAnsi(cMat)
@ 16.5, 	55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5, 	82.0  SAY OemToAnsi(cNome)
@ 16.5,  160.0  SAY OemToAnsi("Periodo:") 
@ 16.5,  185.0  SAY OemToAnsi(cAnoMes)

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
Local nUsado	:= 17 //Aki - numero de campos do aCols
Local nx := 0 
Local ny := 0 

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZ3->Z3_FILIAL	:= SRA->RA_FILIAL
		SZ3->Z3_MAT		:= SRA->RA_MAT
      	SZ3->Z3_MESANO 	:= cAnoMes
      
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
Local nUsado		:= 17 //Aki - numero de campos do aCols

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
//Ajustando Grupo de Perguntas //                                                                              
*-------------------------------*
Static FUNCTION AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()

_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF
	
NEXT

RETURN

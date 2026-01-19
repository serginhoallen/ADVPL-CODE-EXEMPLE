#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

User Function NewBenef()

Local cPerg 		:= Substr("EGPEBCALC"+Space(10),1,10)
Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }

aAdd(aRegs,{cPerg,'01' ,'MesAno          ?',''				 ,''			 ,'mv_ch1','C'  ,06     ,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''})
AjustaSx1(aRegs)
Pergunte(cPerg,.F.) 

Private aRotina	:=	{	{	"Visualizar" , "U_epebvis", 0 , 2},;  	//"Visualizar" 
						{	"Manutencao" , "U_epebalt", 0 , 3},;  	//"Alterar"
						{   "Arquivo","U_ARQVR2",0,4},;     		//Gerar Arquivo
						{   "Calc Reemb","U_NEWREEMB",0,5},;     	//Calcular Reembolso						
						{   "Calc HE","U_BNFHE",0,6},;     		//Calcular Benef s/ HE						
						{   "Calcular","U_CALBNEW",0,7}}				

cCadastro := OemToAnsi("Lancamentos de VR") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

Return

*----------------------------------------*
//Rotina de Visualização de Registros  // 
*----------------------------------------*
User Function epebvis(cAlias,nReg,nOpcx)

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
a090nField 	:= {"Z4_MAT","Z4_MESANO"}
nSavRec     := RecNo()
cAlias      := "SZ4"

dbSelectArea( cAlias )
dbSetOrder(2) //Z4_FILIAL+Z4_MAT+Z4_MESANO+Z4_TIPO
IF !dbSeek(cFil__ + cMat + cAnoMes)
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0
While !Eof() .And. Z4_FILIAL + Z4_MAT + Z4_MESANO  == cFil__ + cMat + cAnoMes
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

Aadd(aHeader,{'Semana'			,	'Z4_SEMANA'		, '@!'					,02, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Periodo Inicial'	,	'Z4_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZ4' } )
Aadd(aHeader,{'Periodo Final'	,	'Z4_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZ4' } )
Aadd(aHeader,{'Mes/Ano'			,	'Z4_MESANO'		, '@!'					,06, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Codigo'			,	'Z4_COD' 		, '@!'					,03, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Descricao'		,	'Z4_DESC' 		, '@!'					,15, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Valor Unit'		,	'Z4_VALUNIT' 	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quantidade'		,	'Z4_QTD'     	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Falta'		,	'Z4_QTDF'     	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant SRH'		,	'Z4_QTDSRH '   	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant CMPL'		,	'Z4_QTDCMPL'   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Dias'		,	'Z4_QTDDD  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant D Afast'	,	'Z4_QTDDA  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant D Feriado'	,	'Z4_QTDDF  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Adto'		,	'Z4_QTDADT '   	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Valor Adto'		,	'Z4_VALADT '   	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Valor Total'		,	'Z4_VALTOT'  	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Tipo Calc'		,	'Z4_TIPO'   	, '@!'					,01, 0, '', '', 'C', 'SZ4' } )

dbSelectArea(cAlias)
dbSetOrder(2) //Z4_FILIAL+Z4_MAT+Z4_MESANO+Z4_TIPO
dbSeek( cFil__ + cMat + cAnoMes )

nOpcA := 0
Private aCols[nCnt,18] //aki
		
nCnt   :=0
nUsado :=0
While !Eof() .And. Z4_FILIAL + Z4_MAT + Z4_MESANO  == cFil__ + cMat + cAnoMes
		nCnt++			
		                                 
		aCols[nCnt,01] := SZ4->Z4_SEMANA
		aCols[nCnt,02] := SZ4->Z4_UTILDE 
		aCols[nCnt,03] := SZ4->Z4_UTILATE				
		aCols[nCnt,04] := SZ4->Z4_MESANO				
		aCols[nCnt,05] := SZ4->Z4_COD
		aCols[nCnt,06] := SZ4->Z4_DESC
		aCols[nCnt,07] := SZ4->Z4_VALUNIT
		aCols[nCnt,08] := SZ4->Z4_QTD
		aCols[nCnt,09] := SZ4->Z4_QTDF
		aCols[nCnt,10] := SZ4->Z4_QTDSRH 
		aCols[nCnt,11] := SZ4->Z4_QTDCMPL
		aCols[nCnt,12] := SZ4->Z4_QTDDD  
		aCols[nCnt,13] := SZ4->Z4_QTDDA  
		aCols[nCnt,14] := SZ4->Z4_QTDDF  
		aCols[nCnt,15] := SZ4->Z4_QTDADT 
		aCols[nCnt,16] := SZ4->Z4_VALADT
		aCols[nCnt,17] := SZ4->Z4_VALTOT
		aCols[nCnt,18] := SZ4->Z4_TIPO
		
	dbSkip()
EndDo

nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento de VR") From 9,0 To 28,80 OF oMainWnd  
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
User Function epebalt(cAlias,nReg,nOpcx)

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


a090nField := {"Z4_MAT","Z4_MESANO"}

nValLanc         := 0
nValCalc         := 0
nSavRec          := RecNo()
cAlias           := "SZ4"

dbSelectArea( cAlias )
dbSetOrder(2) //Z4_FILIAL+Z4_MAT+Z4_MESANO+Z4_TIPO
If !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
Endif

nCnt := 0
While !Eof() .And. Z4_FILIAL + Z4_MAT + Z4_MESANO  == cFil__ + cMat + cAnoMes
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

Aadd(aHeader,{'Semana'			,	'Z4_SEMANA'		, '@!'					,02, 0, '', '', 'C', 'SZ4' } )	
Aadd(aHeader,{'Periodo Inicial'	,	'Z4_UTILDE'		, ''					,08, 0, '', '', 'D', 'SZ4' } )
Aadd(aHeader,{'Periodo Final'	,	'Z4_UTILATE'	, ''					,08, 0, '', '', 'D', 'SZ4' } )
Aadd(aHeader,{'Mes/Ano'			,	'Z4_MESANO'		, '@!'					,06, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Codigo'			,	'Z4_COD' 		, '@!'					,03, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Descricao'		,	'Z4_DESC' 		, '@!'					,15, 0, '', '', 'C', 'SZ4' } )
Aadd(aHeader,{'Valor Unit'		,	'Z4_VALUNIT' 	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quantidade'		,	'Z4_QTD'     	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Falta'		,	'Z4_QTDF'     	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant SRH'		,	'Z4_QTDSRH '   	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant CMPL'		,	'Z4_QTDCMPL'   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Dias'		,	'Z4_QTDDD  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant D Afast'	,	'Z4_QTDDA  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant D Feriado'	,	'Z4_QTDDF  '   	, '999'					,02, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Quant Adto'		,	'Z4_QTDADT '   	, '999'					,03, 0, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Valor Adto'		,	'Z4_VALADT '   	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Valor Total'		,	'Z4_VALTOT'  	, '@E 999,999,999.99'	,12, 2, '', '', 'N', 'SZ4' } )
Aadd(aHeader,{'Tipo Calc'		,	'Z4_TIPO'   	, '@!'					,01, 0, '', '', 'C', 'SZ4' } )
	

dbSelectArea( cAlias )
dbSetOrder(2) //Z4_FILIAL+Z4_MAT+Z4_MESANO+Z4_TIPO
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,19] //AKI ALTERAR TAMANHO DO ACOLS + 1

nCnt   :=0
nUsado :=0
While !Eof() .And. Z4_FILIAL + Z4_MAT + Z4_MESANO  == cFil__ + cMat + cAnoMes
		nCnt++			
		
		aCols[nCnt,01] := SZ4->Z4_SEMANA
		aCols[nCnt,02] := SZ4->Z4_UTILDE 
		aCols[nCnt,03] := SZ4->Z4_UTILATE				
		aCols[nCnt,04] := SZ4->Z4_MESANO				
		aCols[nCnt,05] := SZ4->Z4_COD
		aCols[nCnt,06] := SZ4->Z4_DESC
		aCols[nCnt,07] := SZ4->Z4_VALUNIT
		aCols[nCnt,08] := SZ4->Z4_QTD
		aCols[nCnt,09] := SZ4->Z4_QTDF
		aCols[nCnt,10] := SZ4->Z4_QTDSRH 
		aCols[nCnt,11] := SZ4->Z4_QTDCMPL
		aCols[nCnt,12] := SZ4->Z4_QTDDD  
		aCols[nCnt,13] := SZ4->Z4_QTDDA  
		aCols[nCnt,14] := SZ4->Z4_QTDDF  
		aCols[nCnt,15] := SZ4->Z4_QTDADT 
		aCols[nCnt,16] := SZ4->Z4_VALADT
		aCols[nCnt,17] := SZ4->Z4_VALTOT
		aCols[nCnt,18] := SZ4->Z4_TIPO
		aCols[nCnt,19] := .F.

		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

aColsAnt := aClone(aCols)
nOpca := 0

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento VR") From 9,0 To 28,80 OF oMainWnd  //"Valores Vari veis"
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
Local nUsado	:= 18 //Aki - numero de campos do aCols
Local nY := 0 
Local nX := 0 

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZ4->Z4_FILIAL	:= SRA->RA_FILIAL
		SZ4->Z4_MAT		:= SRA->RA_MAT
      	SZ4->Z4_MESANO 	:= cAnoMes
      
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
Local nUsado		:= 18 //Aki - numero de campos do aCols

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

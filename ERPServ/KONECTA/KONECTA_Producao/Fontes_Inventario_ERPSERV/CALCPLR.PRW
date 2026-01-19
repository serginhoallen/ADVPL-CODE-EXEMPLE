#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

*--------------------------------------------*
//CALCULO DE PLR SEGUINDO REGRAS DA URANET //
*--------------------------------------------*
User Function CALC_PLR()

Local aIndexSRA		:= {}		//Variavel Para Filtro
Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }		//Variavel para Filtro
Private cPerg 		:= Substr("XCALC_PLR"+Space(10),1,10)

aAdd(aRegs,{cPerg,'01' ,'MesAno          ?',''				 ,''			 ,'mv_ch1','C'  ,06     ,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''})
ValidPerg(aRegs,cPerg)

Private aRotina	:=	{	{	"Visualizar" 	, "U_egpebvis", 0 , 2},;
						{	"Manutencao" 	, "U_egpebalt", 0 , 4},;
						{	"Calcular" 		, "U_PROCPLR", 0 , 5},;
						{   "Integrar"		,"U_INTPLR",0,6},;   
						{   "Arquivo"		,"U_ARQPLR",0,7}}		

cCadastro := OemToAnsi("Lancamentos PLR") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

*-----------------------------------------------*
//FUNCAO UTILIZADA PARA REALIZAR VISUALIZACAO // 
*-----------------------------------------------*
User Function egpebvis(cAlias,nReg,nOpcx)

Local a090nField
Local nCnt
Local nSavRec
Local oFont
Local oGroup   
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME  
Local cCC 		:= SRA->RA_CC   
Local cAdm__	:= ALLTRIM(DTOC(SRA->RA_ADMISSA))
Local cCodCC_	:= POSICIONE("CTT",1,xFILIAL("CTT") + cCC, "CTT_DESC01")
Local nSal__	:= SRA->RA_SALARIO
       
Pergunte(cPerg)
cAnoMes := Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)


//³Campos nao Editaveis                                          ³
a090nField 		:= {"Z9_MAT","Z9_ANOMES"}
nSavRec        	:= RecNo()
cAlias         	:= "SZ9"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum dado no arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( cAlias )
IF !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0

While !Eof() .And. Z9_FILIAL + Z9_MAT + Z9_ANOMES  == cFil__ + cMat + cAnoMes
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")           
	dbGoTo(nSavRec)
	Return( .F. )
Endif

//³ Monta a entrada de dados do arquivo
Private aTELA[0,0],aGETS[0],aHeader[0],nUsado:=0
	
//³ CARREGANDO O AHEADER E O ACOLS
dbSelectArea("SX3") 
dbGoTop()           
dbSetOrder(1)
dbSeek(cAlias)
While !Eof() .And. ( X3_ARQUIVO == cAlias )
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
		nUsado++
		Aadd(aHeader,{ TRIM(X3Titulo()), X3_CAMPO, X3_PICTURE,X3_TAMANHO, X3_DECIMAL, X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO } )
	Endif
	dbSkip()
EndDo

dbSelectArea(cAlias)
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,nUsado]
		
nCnt   :=0
nUsado :=0
While !Eof() .And. Z9_FILIAL + Z9_MAT  + Z9_ANOMES == cFil__ + cMat + cAnoMes
		nCnt++
		nUsado:=0
		dbSelectArea("SX3") 
		dbGoTop()           
		dbSetOrder(1)
		dbSeek(cAlias)
		While !Eof() .And. X3_ARQUIVO == cAlias
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
				If  X3USO(x3_usado) .And. cNivel >= X3_NIVEL
					nUsado++								
					aCols[nCnt,nUsado] := &(cAlias+"->"+X3_CAMPO)
				EndIF
			Endif
			dbSkip()
		EndDo
		dbSelectArea(cAlias)
	
	dbSkip()
EndDo

//CARREGANDO A TELA
nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento PLR") From 9,0 To 28,80 OF oMainWnd  
@ 16.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5,  28.0  SAY OemToAnsi(cMat)
@ 16.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5,  82.0  SAY OemToAnsi(cNome)
@ 16.5,  200.0  SAY OemToAnsi("Dta Admissao:") 
@ 16.5,  235.0  SAY OemToAnsi(cAdm__)
@ 27.5,  3.0  SAY OemToAnsi("Centro de Custo:")  
@ 27.5,  48.0  SAY OemToAnsi(cCC + " - " + cCodCC_)
@ 27.5,  200.0  SAY OemToAnsi("Salario:")  
@ 27.5,  225.0  SAY OemToAnsi(AllTrim(Transform(nSal__, "@E 9,999,999.99")))

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.F.,,2,,1000)
ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp090Alt  ³ Autor ³ EQUIPE TOTVS          º Data ³99.99.99  º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
User Function egpebalt(cAlias,nReg,nOpcx)

Local a090nField := {}
Local aVirtual   := {}
Local aRegAltera := {}
Local aSitFunc	 := RetSituacao( SRA->RA_FILIAL , SRA->RA_MAT , .F. )
Local nCnt
Local nSavRec
Local oFont
Local oGroup
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME  
Local cCC 		:= SRA->RA_CC   
Local cAdm__	:= ALLTRIM(DTOC(SRA->RA_ADMISSA))
Local cCodCC_	:= POSICIONE("CTT",1,xFILIAL("CTT") + cCC, "CTT_DESC01")
Local nSal__	:= SRA->RA_SALARIO
       
Pergunte(cPerg)
cAnoMes := Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)


//³Campos nao Editaveis                                          ³
a090nField 		:= {"Z9_MAT","Z9_ANOMES"}
nSavRec        	:= RecNo()
cAlias         	:= "SZ9"   

//³ Verifica se o Funcionario Esta Demitido                      ³
IF aSitFunc[1] == "D"
   	Help(" ",1,"A090DEMITI")
EndIF
		
IF aSitFunc[1] == "A"
	Help(" ",1,"A090AFASTA")
ElseIF aSitFunc[1] == "F"
	Help(" ",1,"A090FERIAS")
ElseIF aSitFunc[1] == "T"  
	Help(" ",1,"A090TRANSF")
EndIF

dbSelectArea( cAlias )
IF !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0

While !Eof() .And. Z9_FILIAL + Z9_MAT + Z9_ANOMES  == cFil__ + cMat + cAnoMes
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")           
	dbGoTo(nSavRec)
	Return( .F. )
Endif
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0,0],aGETS[0],aHeader[0],nUsado:=0
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3") 
dbGoTop()           
dbSetOrder(1)
dbSeek(cAlias)
While !Eof() .And. ( X3_ARQUIVO == cAlias )
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
		nUsado++
		Aadd(aHeader,{ TRIM(X3Titulo()), X3_CAMPO, X3_PICTURE,X3_TAMANHO, X3_DECIMAL, X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO } )
	Endif
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,nUsado+1]
		
nCnt   :=0
nUsado :=0
While !Eof() .And. Z9_FILIAL + Z9_MAT  + Z9_ANOMES == cFil__ + cMat + cAnoMes
		nCnt++
		nUsado:=0
		dbSelectArea("SX3") 
		dbGoTop()           
		dbSetOrder(1)
		dbSeek(cAlias)
		While !Eof() .And. X3_ARQUIVO == cAlias
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
				If X3USO(x3_usado) .And. cNivel >= X3_NIVEL
					nUsado++								
					aCols[nCnt,nUsado] := &(cAlias+"->"+X3_CAMPO)
				EndIF
			Endif
			dbSkip()
		EndDo
		aCols[nCnt,nUsado+1] := .F.
		dbSelectArea(cAlias)
		// Guarda o Numero do Registro
		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o corpo dos valores variaveis                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
// Copia o vetor aCols
aColsAnt := aClone(aCols)
nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento PLR") From 9,0 To 28,80 OF oMainWnd  
// Monta Cabecalho
@ 16.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5,  28.0  SAY OemToAnsi(cMat)
@ 16.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5,  82.0  SAY OemToAnsi(cNome)
@ 16.5,  200.0  SAY OemToAnsi("Dta Admissao:") 
@ 16.5,  235.0  SAY OemToAnsi(cAdm__)
@ 27.5,  3.0  SAY OemToAnsi("Centro de Custo:")  
@ 27.5,  48.0  SAY OemToAnsi(cCC + " - " + cCodCC_)
@ 27.5,  200.0  SAY OemToAnsi("Salario:")  
@ 27.5,  225.0  SAY OemToAnsi(AllTrim(Transform(nSal__, "@E 9,999,999.99")))

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.T.,,,,1000)
ACTIVATE MSDIALOG oDlg center ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()})
If nOpcA == 1
	Begin Transaction
		gp090Grava(cAlias,aVirtual,aRegAltera)
		//Processa Gatilhos
		EvalTrigger()
	End Transaction
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)

Return Nil

*-----------------------------------------------------------*
//ROTINA PARA MANUTENCAO NA TABELA SZ9 - ALTERACAO E EXCLUSAO
*-----------------------------------------------------------*
Static Function Gp090Grava(cAlias,aVirtual,aRegAltera)

Local lTudoIgual	:= .F.
Local nX			:= 0.00
Local nY			:= 0.00
Local nRegAltera	:= 0.00 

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

*---------------------------------------------------*
//ROTINA PARA MANUTENCAO NA TABELA SZ9 - INCLUSAO //
*---------------------------------------------------*
User Function Gp090GrInc( cAlias , aVirtual , nIniciar  )
Local nHor1     := 0
Local nHorDec   := 0

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZ0->Z0_FILIAL	:= cFilial
		SZ0->Z0_MAT		:= SRA->RA_MAT
      SZ0->Z0_ANOMES := cAnoMes
      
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


*----------------------------*
//ROTINA DE CALCULO DE PLR  //
*----------------------------*
User Function PROCPLR()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("TICALCPLR" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia   

Private lAbortPrint := .F.            
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Calculando PLR") 
	
	Aadd(aRegs,{cPerg,"01","Filial De     ?","","","mv_cha","C",002,0,0,"G","","mv_par01"          ,"","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02"          ,"","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"03","C. Custo De   ?","","","mv_chc","C",010,0,0,"G","","mv_par03"          ,"","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"04","C. Custo Ate  ?","","","mv_chd","C",010,0,0,"G","","mv_par04"          ,"","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"05","Matricula De  ?","","","mv_che","C",006,0,0,"G","","mv_par05"          ,"","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"06","Matricula Ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06"          ,"","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"07","Sindicato De  ?","","","mv_chg","C",002,0,0,"G","","mv_par07"          ,"","","","","","","","","","","","","","","","","","","","","","","","","RCE"})
	Aadd(aRegs,{cPerg,"08","Sindicato Ate ?","","","mv_chh","C",002,0,0,"G","","mv_par08"          ,"","","","","","","","","","","","","","","","","","","","","","","","","RCE"})	
	aAdd(aRegs,{cPerg,"09","Data Inicial  ?","","","mv_chl","D",008,0,0,"G","NaoVazio",  "mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	aAdd(aRegs,{cPerg,"10","Data Final    ?","","","mv_chm","D",008,0,0,"G","NaoVazio",  "mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	aAdd(aRegs,{cPerg,"11","Valor PLR     ?","","","mv_chj","N",012,2,0,"G","NaoVazio",  "mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	aAdd(aRegs,{cPerg,"12","Categorias     ","","","mv_chc","C",012,0,0,"G","fCategoria","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	
	//ValidPerg(aRegs,cPerg) 
	AjustaSx1(aRegs) 
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Calculando PLR") ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| ProcCalc__(),"Gerando arquivo ..."}) 
	Endif	

Return   

***********************************
// PROCESSANDO O CALCULO DO PLR  //
***********************************
Static Function ProcCalc__()       

Local 	aArea01		:= GetArea()
Private cFilDe		:= MV_PAR01
Private cFilAte		:= MV_PAR02
Private cCCDe		:= MV_PAR03
Private cCCAte		:= MV_PAR04
Private cMatDe		:= MV_PAR05
Private cMatAte		:= MV_PAR06
Private cSindDe		:= MV_PAR07
Private cSindAte	:= MV_PAR08
Private dPerIni		:= DtoS(MV_PAR09)
Private dPerFim		:= DtoS(MV_PAR10)   
Private nValPlr		:= MV_PAR11
Private aTbFalta_	:= {}
Private aFalta__	:= {} 
Private nAvos_		:= 0
Private nPerc_		:= 0 
Private nHoras_		:= 0 
Private nFaltas_	:= 0  
Private cFaltas_	:= ""
Private cFil__		:= ""
Private cMat__		:= ""
Private cNome__		:= ""
Private cCC__		:= ""
Private nValFunc__	:= 0 
Private cCategoria  := ALLTRIM(mv_par12)
Private cCat		:= ""  
Private aAfast__	:= {} 

If Empty(Alltrim(cCategoria))
	MsgAlert("Parametros obrigatorios nao preenchidos !")
	Return
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha a Variavel cCatFun - ('M','H') ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCat := "("
For nx := 1 to Len(cCategoria)
   If Substr(cCategoria,nx,1) != "*"
	   If cCat == "("
    	  cCat += "'"
	   Else
    	  cCat += "','"
	   EndIF
	   cCat += Substr(cCategoria,nx,1)
	EndIF   
Next
cCat += "')"     

If Year(MV_PAR09) <> Year(MV_PAR10)
	MsgStop("Parametros preenchidos incorretamente.")       
	Return
EndIf

//FUNCAO RESPONSAVEL PARA PESQUISAR TABELA DE FALTA
MsAguarde({|lEnd| fTabFal__(@lEnd)},"Filtrando...","Selecionando Tabela de Faltas...",.T.)

//FUNCAO RESPONSAVEL PELA APURACAO DAS FALTAS DO PERIODO SELECIONADO //
MsAguarde({|lEnd| fPesqFal__(@lEnd)},"Filtrando...","Selecionando Faltas...",.T.)

//FUNCAO RESPONSAVEL PELA APURACAO DO PERIODO DE AFASTAMENTO//
MsAguarde({|lEnd| fCarSR8__(@lEnd)},"Filtrando...","Selecionando Afastamentos...",.T.)

//FUNCAO RESPONSAVEL PELO CALUCLO DO PLR //
MsAguarde({|lEnd| fCalcPlr__(@lEnd)},"Processando...","Calculando PLR...",.T.)

RestArea(aArea01)
Return

**********************************
// PESQUINSANDO TABELA DE FALTA //
**********************************
Static Function fTabFal__(lEnd)

Local aArea02	:= GetArea()

	aTbFalta_	:= {} 

	dbSelectArea("RCC")	 
	If	dbSeek(xFilial("RCC") + "U005") 
		While !EOF() .And. RCC->RCC_CODIGO == 'U005'
			aAdd(aTbFalta_,{Val(Substr(RCC_CONTEU,24,3)),;			//[01] - CARGA HORARIA
				Val(Substr(RCC_CONTEU,27,6)),;                      //[02] - QTD FALTA - 01
               	Val(Substr(RCC_CONTEU,33,6)),;                      //[03] - PERCENTUAL - 01
               	Val(Substr(RCC_CONTEU,39,6)),;                      //[04] - HORAS - 01               	
				Val(Substr(RCC_CONTEU,45,6)),;                      //[05] - QTD FALTA - 02
               	Val(Substr(RCC_CONTEU,51,6)),;                      //[06] - PERCENTUAL - 02
               	Val(Substr(RCC_CONTEU,57,6)),;                      //[07] - HORAS - 02
				Val(Substr(RCC_CONTEU,63,6)),;                      //[08] - QTD FALTA - 03
               	Val(Substr(RCC_CONTEU,69,6)),;                      //[09] - PERCENTUAL - 03
               	Val(Substr(RCC_CONTEU,75,6)),;                      //[10] - HORAS - 03
				Val(Substr(RCC_CONTEU,81,6)),;                      //[11] - QTD FALTA - 04
               	Val(Substr(RCC_CONTEU,87,6)),;                      //[12] - PERCENTUAL - 04
               	Val(Substr(RCC_CONTEU,93,6)),;                      //[13] - HORAS - 04
				Val(Substr(RCC_CONTEU,99,6)),;                      //[14] - QTD FALTA - 05
               	Val(Substr(RCC_CONTEU,105,6)),;                     //[15] - PERCENTUAL - 05
               	Val(Substr(RCC_CONTEU,111,6))})                     //[16] - HORAS - 05
		    dbskip()
		EndDo                                                                                                                                  						
	EndIf      

RestArea(aArea02)
Return     


********************************************
// PESQUINSANDO FALTA NA FICHA FINANCEIRA //
********************************************
Static Function fPesqFal__(lEnd)     

Local aArea03	:= GetArea()
Local cSrd		:= ""    
Local nFaltas__	:= 0 
Local nReemb__	:= 0
Local nSald__	:= 0  
Local cFilx__	:= ""
Local cMatx__	:= ""
Local cFilx0__	:= ""
Local cMatx0__	:= ""
Local cChv__ 	:= ""
    
	aFalta__ := {} 
	cSrd := ""
	cSrd := " SELECT RD_FILIAL, RD_MAT,RD_PD, SUM(RD_HORAS) HORAS FROM " + RETSQLNAME("SRD") 
	cSrd += " WHERE RD_FILIAL >= '" + cFilDe + "' AND RD_FILIAL <= '" + cFilAte + "' "
	cSrd += " AND RD_MAT >= '" + cMatDe + "' AND RD_MAT <= '" + cMatAte + "' "
	cSrd += " AND RD_CC >= '" + cCCDe + "' AND RD_CC <= '" + cCCAte + "' "  
	cSrd += " AND RD_DATARQ >= '" + Substr(dPerIni,1,6) + "' AND RD_DATARQ <= '" + Substr(dPerFim,1,6) + "' "
	cSrd += " AND RD_PD IN ('402','227') "
	cSrd += " AND D_E_L_E_T_ <> '*' "
	cSrd += " GROUP BY RD_FILIAL, RD_MAT, RD_PD "
	cSrd += " ORDER BY RD_FILIAL, RD_MAT, RD_PD "
	cSrd := CHANGEQUERY(cSrd)                  
		                                   
	If Select("SRD_A") > 0
		dbSelectArea("SRD_A")
	    dbCloseArea()
	EndIf
		
	TCQUERY cSrd NEW ALIAS "SRD_A" 
		                                                                   
	DBSelectArea("SRD_A") 
	dbGoTop()          
	While !SRD_A->(EOF()) 
	
		cFilx__	:= SRD_A->RD_FILIAL
		cMatx__	:= SRD_A->RD_MAT
		
		If cChv__ <> (cFilx__ + cMatx__)			
				
			nSald__ := Round(nFaltas__ - nReemb__,2)
	                             
			If nSald__ > 0  	                             	
				aADd(aFalta__,{cFilx0__, cMatx0__, nSald__})
			EndIf
			
			nFaltas__	:= 0 
			nReemb__	:= 0 

		EndIf
		
		If SRD_A->RD_PD == "402" 
			nFaltas__	:= SRD_A->HORAS
		EndIf

		If SRD_A->RD_PD == "227" 
			nReemb__	:= SRD_A->HORAS
		EndIf     	
	     
		cFilx0__	:= SRD_A->RD_FILIAL
		cMatx0__	:= SRD_A->RD_MAT
		cChv__ 		:= (cFilx__ + cMatx__)			
		SRD_A->(dbSkip())
	EndDo
	
	/*
	GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO PESQUISADO
	*/	
	nSald__ := Round(nFaltas__ - nReemb__,2)
	If nSald__ > 0  	                             	
		aADd(aFalta__,{cFilx0__, cMatx0__, nSald__})
	EndIf
				
	If Select("SRD_A") > 0 
		dbSelectArea("SRD_A")
	    dbCloseArea()
	EndIf 

RestArea(aArea03)
Return  

*******************************
// PESQUINSANDO AFASTAMENTOS //
*******************************
Static Function fCarSR8__(lEnd)     

Local aArea06	:= GetArea()   
Local cSr8		:= ""
Local nQtd__	:= 0   
Local nPs_0		:= 0  
Local nDiasX	:= 0

	cSr8 := ""
	cSr8 := " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR8") + " B "
	cSr8 += " WHERE A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "' "
	cSr8 += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "' "
	cSr8 += " AND A.RA_CC >= '" + cCCDe + "' AND A.RA_CC <= '" + cCCAte + "' "  
	cSr8 += " AND A.RA_SINDICA >= '" + cSindDe + "' AND A.RA_SINDICA <= '" + cSindAte + "' "  	
	cSr8 += " AND A.RA_CATFUNC IN " + cCat 
	cSr8 += " AND A.RA_ADMISSA <= '" + dPerFim + "' "                		
	cSr8 += " AND (A.RA_DEMISSA = '' OR A.RA_DEMISSA >= '" + dPerFim + "' "
	cSr8 += " OR (A.RA_DEMISSA >= '" + dPerIni + "' AND  A.RA_DEMISSA <= '" + dPerFim + "')) "  		
	cSr8 += " AND (B.R8_DATAFIM = '' OR B.R8_DATAFIM >= '" + dPerFim + "' "
	cSr8 += " OR (B.R8_DATAINI >= '" + dPerIni + "' AND  B.R8_DATAFIM <= '" + dPerFim + "') "  		
	cSr8 += " OR (B.R8_DATAINI <= '" + dPerIni + "' AND  B.R8_DATAFIM >= '" + dPerIni + "')) "  			
	//cSr8 += " AND B.R8_TIPO IN ('O','P','X') "  
	cSr8 += " AND B.R8_TIPOAFA IN ('003','004','005','006','014','017','019') "  
	cSr8 += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "
	cSr8 += " AND A.RA_FILIAL = B.R8_FILIAL "
	cSr8 += " AND A.RA_MAT = B.R8_MAT "
	cSr8 += " AND A.D_E_L_E_T_ <> '*' "
	cSr8 += " AND B.D_E_L_E_T_ <> '*' "
	cSr8 += " ORDER BY A.RA_FILIAL, A.RA_MAT "
	cSr8 := CHANGEQUERY(cSr8)                  
		                                   
	If Select("SR8_A") > 0
		dbSelectArea("SR8_A")
	    dbCloseArea()
	EndIf
		
	TCQUERY cSr8 NEW ALIAS "SR8_A" 
		                                                                   
	DBSelectArea("SR8_A") 
	dbGoTop()          
	While !SR8_A->(EOF())
	
			nQtd__	:= 0  
			nPs_0	:= 0  
			nDiasX	:= 0
			
			If 	SR8_A->R8_TIPO $ ("P/O")
				nDiasX := 15
			EndIf			
			    
			If Year(STOD(SR8_A->R8_DATAINI)+nDiasX) == Year(STOD(dPerIni)) .And. Empty(SR8_A->R8_DATAFIM)
			   
				If DAY(STOD(SR8_A->R8_DATAINI)+nDiasX) > 15 
				
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(dPerFim) )
				Else
				
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(dPerFim) ) + 1                                                                                    
				
				EndIf
				
			ElseIf Year(STOD(SR8_A->R8_DATAINI)+nDiasX) < Year(STOD(dPerIni)) .And. Empty(SR8_A->R8_DATAFIM)
						
				nQtd__ 	:= 12 
				
			ElseIf Year(STOD(SR8_A->R8_DATAINI)+nDiasX) < Year(STOD(dPerIni))  .And. Year(STOD(SR8_A->R8_DATAFIM)) == Year(STOD(dPerFim))
				
					If DAY(STOD(SR8_A->R8_DATAFIM)) > 15 		
					
						nQtd__ 	:= DateDiffMonth( STOD(dPerIni) , STOD(SR8_A->R8_DATAFIM) ) + 1
											
					ElseIf DAY(STOD(SR8_A->R8_DATAFIM)) <= 15 		
						
						nQtd__ 	:= DateDiffMonth( STOD(dPerIni) , STOD(SR8_A->R8_DATAFIM) )               						
						
					EndIf     
			
			ElseIf Year(STOD(SR8_A->R8_DATAINI)+nDiasX) == Year(STOD(dPerIni)).And. Year(STOD(SR8_A->R8_DATAFIM)) == Year(STOD(dPerFim))
									
				If DAY(STOD(SR8_A->R8_DATAINI)+nDiasX) < 15 .And. DAY(STOD(SR8_A->R8_DATAFIM)) > 15 		
				
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(SR8_A->R8_DATAFIM) ) + 1 
					
				ElseIf DAY(STOD(SR8_A->R8_DATAINI)+nDiasX) > 15 .And. DAY(STOD(SR8_A->R8_DATAFIM)) <= 15 		
				
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(SR8_A->R8_DATAFIM) ) - 1
									
				Else		
					
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(SR8_A->R8_DATAFIM) )               						
					
				EndIf  
					
			ElseIf Year(STOD(SR8_A->R8_DATAINI)+nDiasX) == Year(STOD(dPerIni)) .And. Year(STOD(SR8_A->R8_DATAFIM)) > Year(STOD(dPerFim))
					
					nQtd__ 	:= DateDiffMonth( STOD(SR8_A->R8_DATAINI)+nDiasX , STOD(dPerFim) ) + 1
					
			ElseIf Year(STOD(SR8_A->R8_DATAINI)+nDiasX) < Year(STOD(dPerIni)) .And. Year(STOD(SR8_A->R8_DATAFIM)) > Year(STOD(dPerFim))
						
					nQtd__ 	:= 12   															
				
			EndIf
			
			If nQtd__ > 0  
			
				If ( nPs_0 := Ascan(aAfast__, { |x| (X[1] + X[2]) == (SR8_A->R8_FILIAL + SR8_A->R8_MAT) })) > 0        
	            
					aAfast__[nPs_0,3] := (aAfast__[nPs_0,3] + nQtd__)
				
				Else
				
					aADd(aAfast__,{	SR8_A->RA_FILIAL,;
									SR8_A->RA_MAT,;
									nQtd__})          
				EndIf
			EndIf
	
		SR8_A->(dbSkip())
	EndDo
				
	If Select("SR8_A") > 0 
		dbSelectArea("SR8_A")
	    dbCloseArea()
	EndIf   

RestArea(aArea06)
Return

********************
// CALCULANDO PLR //
********************
Static Function fCalcPlr__(lEnd)

Local aArea04	:= GetArea()
Local cSra		:= ""  
Local nPs_		:= 0  
Local nPs_1		:= 0 
Local nPs_2		:= 0 

	cSra := ""
	cSra := " SELECT * FROM " + RETSQLNAME("SRA") + " A " 
	cSra += " WHERE A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "' "
	cSra += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "' "
	cSra += " AND A.RA_CC >= '" + cCCDe + "' AND A.RA_CC <= '" + cCCAte + "' "  
	cSra += " AND A.RA_SINDICA >= '" + cSindDe + "' AND A.RA_SINDICA <= '" + cSindAte + "' "  	
	cSra += " AND A.RA_CATFUNC IN " + cCat 
	cSra += " AND A.RA_ADMISSA <= '" + dPerFim + "' "                	
	cSra += " AND (A.RA_DEMISSA = '' OR A.RA_DEMISSA >= '" + dPerFim + "' "
	cSra += " OR (A.RA_DEMISSA >= '" + dPerIni + "' AND  A.RA_DEMISSA <= '" + dPerFim + "')) "  	
	cSra += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "
	cSra += " AND A.D_E_L_E_T_ <> '*' "
	cSra += " ORDER BY A.RA_FILIAL, A.RA_MAT "
	cSra := CHANGEQUERY(cSra)                  
		                                   
	If Select("SRA_A") > 0
		dbSelectArea("SRA_A")
	    dbCloseArea()
	EndIf
		
	TCQUERY cSra NEW ALIAS "SRA_A" 
		                                                                   
	DBSelectArea("SRA_A") 
	dbGoTop()          
	While !SRA_A->(EOF())  
	
		nAvos_		:= 0
		nPerc_		:= 0 
		nHoras_		:= 0 
		nFaltas_	:= 0 
		nPs_		:= 0 
		nPs_1		:= 0 
		nPs_2		:= 0 
		nValFunc__  := 0 
		cFil__		:= ""
		cMat__		:= ""
		cNome__		:= ""
		cCC__		:= ""
		cFaltas_	:= "" 
		
		*************************
		//CARREGANDO VARIAVEIS //
		*************************		                         
		cFil__	:= Alltrim(SRA_A->RA_FILIAL)
		cMat__	:= AllTrim(SRA_A->RA_MAT)
		cNome__	:= Alltrim(SRA_A->RA_NOMECMP)
		cCC__	:= AllTrim(SRA_A->RA_CC)
			
		********************************
		// CALCULANDO AVOS DE DIREITO //
		******************************** 
		
		If (STOD(SRA_A->RA_ADMISSA) < STOD(dPerIni)) .And. (Empty(SRA_A->RA_DEMISSA) .Or. stod(SRA_A->RA_DEMISSA) > STOD(dPerfim))
			nAvos_ := 12		
		EndIf
		
		If nAvos_ = 0
		
			If !Empty(SRA_A->RA_DEMISSA) .And. (stod(SRA_A->RA_DEMISSA) < STOD(dPerfim)) 
			
				If Year(STOD(SRA_A->RA_ADMISSA)) == Year(STOD(SRA_A->RA_DEMISSA))
									
					If DAY(STOD(SRA_A->RA_ADMISSA)) <= 15 .And. DAY(STOD(SRA_A->RA_DEMISSA)) >= 15 		
					
						nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(SRA_A->RA_DEMISSA) ) + 1

					ElseIf DAY(STOD(SRA_A->RA_ADMISSA)) > 15 .And. DAY(STOD(SRA_A->RA_DEMISSA)) < 15 		
					
						nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(SRA_A->RA_DEMISSA) ) - 1

										
					Else	
					
						nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(SRA_A->RA_DEMISSA) )                						
					
					EndIf  

				ElseIf (Year(STOD(SRA_A->RA_ADMISSA)) < Year(STOD(SRA_A->RA_DEMISSA))) 

					If DAY(STOD(SRA_A->RA_DEMISSA)) >= 15 		
					
						nAvos_ := Month(STOD(SRA_A->RA_DEMISSA)) 
										
					ElseIf DAY(STOD(SRA_A->RA_DEMISSA)) < 15 		
					
						nAvos_ := Month(STOD(SRA_A->RA_DEMISSA)) - 1                						
					
					EndIf  
				
				Else
				
					If DAY(STOD(SRA_A->RA_DEMISSA)) >= 15 		
					
						nAvos_ := Month(STOD(SRA_A->RA_DEMISSA)) 
										
					ElseIf DAY(STOD(SRA_A->RA_DEMISSA)) < 15 		
					
						nAvos_ := Month(STOD(SRA_A->RA_DEMISSA)) - 1                						
					
					EndIf  
					
				EndIf
			
			ElseIf !Empty(SRA_A->RA_DEMISSA) .And. (stod(SRA_A->RA_DEMISSA) > STOD(dPerfim)) 

				If DAY(STOD(SRA_A->RA_ADMISSA)) <= 15 
					nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(dPerfim) ) + 1				
				Else			
					nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(dPerfim) )
				EndIf

			
			Else
			
				If DAY(STOD(SRA_A->RA_ADMISSA)) <= 15 
					nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(dPerfim) ) + 1				
				Else			
					nAvos_ := DateDiffMonth( STOD(SRA_A->RA_ADMISSA) , STOD(dPerfim) )
				EndIf
							
			EndIf	 
		
		EndIf  
		
		***********************************
		// ABATENDO AVOS DE AFASTAMENTO //
		*********************************** 	
		If nAvos_ > 0 
			If ( nPs_2 := Ascan(aAfast__, { |x| (X[1] + X[2]) == (SRA_A->RA_FILIAL + SRA_A->RA_MAT) })) > 0 
				nAvos_ := (nAvos_ - aAfast__[nPs_2,3])
			EndIf		
		EndIf
		
		************************
		// PESQUISANDO FALTAS //
		************************ 
		If nAvos_ > 0 
		
			If ( nPs_ := Ascan(aFalta__, { |x| (X[1] + X[2]) == (SRA_A->RA_FILIAL + SRA_A->RA_MAT) })) > 0 
			
				nHoras_ :=  aFalta__[nPs_,3]    
				
				If ( nPs_1 := Ascan(aTbFalta_, { |x| X[1] == SRA_A->RA_HRSMES })) > 0 
				
					If nHoras_ > aTbFalta_[nPs_1,16]
						nValFunc__ 	:= 0     
						nPerc_		:= aTbFalta_[nPs_1,15] 
						cFaltas_	:= "5"//aTbFalta_[nPs_1,14]
						
					ElseIf  nHoras_ <= aTbFalta_[nPs_1,04]
						nPerc_		:= aTbFalta_[nPs_1,03] 
						cFaltas_	:= "1" //aTbFalta_[nPs_1,02]
											
						nValFunc__ 	:= ((nValPlr/12) * nAvos_) 
						nValFunc__  := Round(((nValFunc__ * nPerc_)/100),2) 
						
					ElseIf  (nHoras_ > aTbFalta_[nPs_1,04]) .And. (nHoras_ <= aTbFalta_[nPs_1,07])
						nPerc_		:= aTbFalta_[nPs_1,06] 
						cFaltas_	:= "2" //aTbFalta_[nPs_1,05]
											
						nValFunc__ 	:= ((nValPlr/12) * nAvos_) 
						nValFunc__  := Round(((nValFunc__ * nPerc_)/100),2)   
						
					ElseIf  (nHoras_ > aTbFalta_[nPs_1,07]) .And. (nHoras_ <= aTbFalta_[nPs_1,10])
						nPerc_		:= aTbFalta_[nPs_1,09] 
						cFaltas_	:= "3"//aTbFalta_[nPs_1,08]
											
						nValFunc__ 	:= ((nValPlr/12) * nAvos_) 
						nValFunc__  := Round(((nValFunc__ * nPerc_)/100),2) 
					
					ElseIf  (nHoras_ > aTbFalta_[nPs_1,10]) .And. (nHoras_ <= aTbFalta_[nPs_1,13])
						nPerc_		:= aTbFalta_[nPs_1,12] 
						cFaltas_	:= "4"//aTbFalta_[nPs_1,11]
											
						nValFunc__ 	:= ((nValPlr/12) * nAvos_) 
						nValFunc__  := Round(((nValFunc__ * nPerc_)/100),2) 
						 
				   	EndIf		
				
				EndIf    
			
			Else
			    
			    cFaltas_    := "0"
			    nPerc_		:= 110  
			    nValFunc__ 	:= ((nValPlr/12) * nAvos_) 
			    nValFunc__  := Round(((nValFunc__ * nPerc_)/100),2) 	    
			    
			EndIf	 
		
		EndIf
		
		*************************************
	    //GRAVANDO REGISTRO NA TABELA - SZ9// 
	    *************************************
	    fGrvSZ9()
	
		SRA_A->(dbSkip())
	EndDo
				
	If Select("SRA_A") > 0 
		dbSelectArea("SRA_A")
	    dbCloseArea()
	EndIf 	                              


RestArea(aArea04)
Return  

*************************************
//GRAVANDO REGISTRO NA TABELA - SZ9// 
*************************************
Static Function fGrvSZ9()

Local aArea05	:= GetArea()

dbSelectArea("SZ9")
dbSetOrder(1)
dbGoTop()
	If dbSeek(cFil__+cMat__+ Substr(dPerFim,1,6))
		SZ9->(RecLock('SZ9',.F.))
	Else
		SZ9->(RecLock('SZ9',.T.))
	EndIf		          
	
	SZ9->Z9_FILIAL	:= cFil__
	SZ9->Z9_MAT		:= cMat__
	SZ9->Z9_NOME    := cNome__
	SZ9->Z9_CC		:= cCC__
	SZ9->Z9_AVOS	:= nAvos_ 
	SZ9->Z9_HORAS	:= nHoras_ 
	SZ9->Z9_FXFALTA	:= cFaltas_
	SZ9->Z9_PERC	:= nPerc_
	SZ9->Z9_VALOR	:= nValFunc__ 
	SZ9->Z9_ANOMES	:= Substr(dPerFim,1,6)
	
	SZ9->(MsUnLock())

RestArea(aArea05)
Return

*------------------------------------------*
//ROTINA DE INTEGRACAO DO CALCULO DE PLR  //
*------------------------------------------*
User Function INTPLR()  

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("0INTXPLR" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia   

Private lAbortPrint := .F.            
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Integrando Calculando PLR") 
	
	Aadd(aRegs,{cPerg,"01","Filial De     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"03","C. Custo De   ?","","","mv_chc","C",010,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"04","C. Custo Ate  ?","","","mv_chd","C",010,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"05","Matricula De  ?","","","mv_che","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"06","Matricula Ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"07","Sindicato De  ?","","","mv_chg","C",002,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","RCE"})
	Aadd(aRegs,{cPerg,"08","Sindicato Ate ?","","","mv_chh","C",002,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","RCE"})
	Aadd(aRegs,{cPerg,"09","Comp (AAAAMM) ?","","","mv_cha","C",006,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""})	

	//ValidPerg(aRegs,cPerg) 	
	AjustaSx1(aRegs)
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Integrando Calculando PLR") ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| IntCalc__(),"Gerando arquivo ..."}) 
	Endif	

Return   

*************************************************
// PROCESSANDO O INTEGRACAO DO CALCULO DO PLR  //
*************************************************
Static Function IntCalc__()       
  

Local aAreax 	:= GetArea()
Local cSrc		:= ""    
Local cVrb__	:= "069"
Local cFilDe	:= MV_PAR01
Local cFilAte	:= MV_PAR02
Local cCCDe		:= MV_PAR03
Local cCCAte	:= MV_PAR04
Local cMatDe	:= MV_PAR05
Local cMatAte	:= MV_PAR06
Local cSindDe	:= MV_PAR07
Local cSindAte	:= MV_PAR08   
Local cComp__	:= mv_par09 
Local lRecSRC	:= .F.

	cSrc := ""
	cSrc := " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ9") + " B "
	cSrc += " WHERE A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "' "
	cSrc += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "' "
	cSrc += " AND A.RA_CC >= '" + cCCDe + "' AND A.RA_CC <= '" + cCCAte + "' "  
	cSrc += " AND A.RA_SINDICA >= '" + cSindDe + "' AND A.RA_SINDICA <= '" + cSindAte + "' "  	
	cSrc += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "
	cSrc += " AND A.RA_DEMISSA = '' "
	cSrc += " AND A.RA_FILIAL = B.Z9_FILIAL "
	cSrc += " AND A.RA_MAT = B.Z9_MAT "     
	cSrc += " AND B.Z9_VALOR > 0 "
	cSrc += " AND A.D_E_L_E_T_ <> '*' "
	cSrc += " AND B.D_E_L_E_T_ <> '*' "
	cSrc += " ORDER BY A.RA_FILIAL, A.RA_MAT " 
	cSrc := CHANGEQUERY(cSrc)                  
		                                   
	If Select("SRC_NEW") > 0
		dbSelectArea("SRC_NEW")
	    dbCloseArea()
	EndIf
		
	TCQUERY cSrc NEW ALIAS "SRC_NEW" 
		                                                                   
	DBSelectArea("SRC_NEW") 
	dbGoTop()          
	While !SRC_NEW->(EOF())  
	    
		dbSelectArea("SRC")
		dbSetOrder(1)
		If  dbSeek(SRC_NEW->RA_FILIAL + SRC_NEW->RA_MAT + cVrb__ )
		   lRecSRC := .F.
		Else 
		   lRecSRC := .T.
		EndIF  
	
		Reclock("SRC",lRecSRC)			
			SRC->RC_FILIAL   	:= SRC_NEW->RA_FILIAL 
			SRC->RC_MAT		  	:= SRC_NEW->RA_MAT 
			SRC->RC_PD		  	:= cVrb__
		    SRC->RC_VALOR       := SRC_NEW->Z9_VALOR
		    SRC->RC_TIPO1		:= "V"              
   		    SRC->RC_TIPO2		:= "G" 
		    SRC->RC_CC			:= SRC_NEW->Z9_CC
		    SRC->RC_ROTEIR		:= "PLR"
		    SRC->RC_PROCES		:= SRC_NEW->RA_PROCES 
		    SRC->RC_PERIODO		:= cComp__ 
		    SRC->RC_SEMANA		:= "01"
		    SRC->RC_DTREF	    := StoD(cComp__+"01")
   		    SRC->RC_DATA	    := StoD(cComp__+"01")
		SRC->(MsUnLock())
        dbCloseArea("SRC")   
        
        //dbSelectArea("SR1")
		//dbSetOrder(1)
		//If  dbSeek(SRC_NEW->RA_FILIAL + SRC_NEW->RA_MAT + "01" + cVrb__ )
		   //lRecSRC := .F.
		//Else 
		   //lRecSRC := .T.
		//EndIF  
	
		//Reclock("SR1",lRecSRC)			
			//SR1->R1_FILIAL   	:= SRC_NEW->RA_FILIAL 
			//SR1->R1_MAT		  	:= SRC_NEW->RA_MAT 
			//SR1->R1_PD		  	:= cVrb__
		    //SR1->R1_VALOR       := SRC_NEW->Z9_VALOR
		    //SR1->R1_TIPO1		:= "V"              
   		    //SR1->R1_TIPO2		:= "G" 
		    //SR1->R1_CC			:= SRC_NEW->Z9_CC
   		    //SR1->R1_SEMANA		:= "01" 
   		    //SR1->R1_DATA		:= Date()
		//SR1->(MsUnLock())
        //dbCloseArea("SR1")                      

	SRC_NEW->(dbSkip())
	EndDo
				
	If Select("SRC_NEW") > 0 
		dbSelectArea("SRC_NEW")
	    dbCloseArea()
	EndIf 
      
	MsgAlert("Rotina de integracao concluida com sucesso !")

Return

*----------------------------------------------*
//ROTINA DE GERACAO DE ARQ DO CALCULO DE PLR  //
*----------------------------------------------*
User Function ARQPLR() 

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("41CALCPLR_Y" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private lAbortPrint := .F.
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Planilha - Conferencia PLR")
	
	Aadd(aRegs,{cPerg,"01","Filial De     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"03","C. Custo De   ?","","","mv_chc","C",010,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"04","C. Custo Ate  ?","","","mv_chd","C",010,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"05","Matricula De  ?","","","mv_che","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"06","Matricula Ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	aAdd(aRegs,{cPerg,"07","Caminho       ?","","","mv_chg","C",050,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	aAdd(aRegs,{cPerg,"08","Ano           ?","","","mv_chg","C",004,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	
	
	//ValidPerg(aRegs,cPerg) 
	AjustaSx1(aRegs) 
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Gerando Planilha em Excel") ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| GeraArq__(),"Gerando arquivo ..."}) 
	Endif	

Return Nil      

Static Function GeraArq__()

Local xaRea			:= GetArea() 
Local oExcel 		:= FWMSEXCEL():NEW()
Local cFilDe		:= MV_PAR01
Local cFilAte		:= MV_PAR02
Local cCCDe			:= MV_PAR03
Local cCCAte		:= MV_PAR04
Local cMatDe		:= MV_PAR05
Local cMatAte		:= MV_PAR06  
Local cPatch		:= ALLTRIM(mv_par07)
Local cAno___		:= ALLTRIM(mv_par08)
Local cQry_			:= ""
Local cDescCC__		:= "" 

If empty(cAno___)
	MsgAlert("Parametros incorretos !")
	Return
EndIf
                                        
	// 2- ABA -> FUNCIONARIO ANALITICO
	oExcel:ADDWORKSHEET	("PLR") 
	oExcel:ADDTABLE 	("PLR", "Analítico")
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Filial'		 		,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Matricula'	   			,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Nome'					,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Cod CC'				,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Desc CC'				,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Qtd Avos'				,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Horas Faltas'			,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Percentual'			,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Valor'			 		,1,1)
	oExcel:ADDCOLUMN	("PLR", "Analítico",'Referencia'		 	,1,1)
		
	/*
	REALIZANDO A CONSULTA - SCRIPT SQL 
	*/
	cQry_ := ""
	cQry_ := "SELECT * FROM " + RETSQLNAME("SZ9") 
	cQry_ += " WHERE Z9_FILIAL >= '" + cFilDe + "' AND Z9_FILIAL <= '" + cFilAte + "' "
	cQry_ += " AND Z9_MAT >= '" + cMatDe + "' AND Z9_MAT <= '" + cMatAte + "' "
	cQry_ += " AND Z9_CC >= '" + cCCDe + "' AND Z9_CC <= '" + cCCAte + "' "   
	cQry_ += " AND Substring(Z9_ANOMES,1,4) = '" + cAno___ + "' "  
	cQry_ += " AND D_E_L_E_T_ <> '*' "    
	cQry_ += " ORDER BY Z9_FILIAL, Z9_MAT "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 
	
		cDescCC__		:= ""
		cDescCC__		:= AllTrim(POSICIONE("CTT",1,xFILIAL("CTT") + VRB_1->Z9_CC, "CTT_DESC01"))
	
		oExcel:ADDROW		("PLR", "Analítico",{ VRB_1->Z9_FILIAL,;
													   VRB_1->Z9_MAT,;
												       VRB_1->Z9_NOME,;
												       VRB_1->Z9_CC,;
												       cDescCC__,;
												       VRB_1->Z9_AVOS,;
												       VRB_1->Z9_HORAS,;
												       VRB_1->Z9_PERC,;
													   VRB_1->Z9_VALOR,;
													   Substr(VRB_1->Z9_ANOMES,5,2) + "/" + Substr(VRB_1->Z9_ANOMES,1,4)})
		   
	
	VRB_1->(dbSkip())		
	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf 	        
	
	fErase(cPatch)

	If At(".",Alltrim(cPatch)) > 0 
		cPatch := Substr(cPatch,1,At(".",Alltrim(cPatch))) + "XML"
	Else
		cPatch := AllTrim(cPatch) + ".XML"
	EndIF 
	
	//ABRINDO DIRETAMENTE NO EXCEL

	IF ( ApOleClient("MsExcel") )  
		oExcelApp:= MsExcel():New()
		oExcelApp:WorkBooks:Open( cPatch )
		oExcelApp:SetVisible(.T.)
		oExcelApp:=oExcelApp:Destroy()
	EndIf
	
	
	//CRIANDO E FECHANDO O ARQUIVO XML
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cPatch )
	oExcel := FreeObj(oExcel) 
	
	               
RestArea(xaRea)
Return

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

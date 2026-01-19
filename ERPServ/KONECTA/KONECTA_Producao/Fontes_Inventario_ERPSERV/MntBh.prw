#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"


*--------------------------------------------*
//CALCULO DE PLR SEGUINDO REGRAS DA URANET //
*--------------------------------------------*
User Function MntBh()

Local aRegs 		:= {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }		//Variavel para Filtro
Private cPerg 		:= Substr("BH989712"+Space(10),1,10)     
Private lAbortPrint := .F.
Private nSldP := 0
Private nSldD := 0 
Private nSldT := 0 
Private cTpSld:= ""

aAdd(aRegs,{cPerg,'01' ,'MesAno          ?',''				 ,''			 ,'mv_ch1','C'  ,06     ,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''})
AjustaSx1(aRegs)   

/*
Private aRotina	:=	{	{	"Manutencao" 	, "U_egpebalt", 0 , 4},;
						{	"Calcular" 		, "U_PROCPLR", 0 , 5},;
						{   "Integrar"		,"U_INTPLR",0,6},;   
						{   "Arquivo"		,"U_ARQPLR",0,7}}		
*/

Private aRotina	:=	{	{	"Analitico" 	, "U_egpebviz", 0 , 2},;
						{	"Sintetico" 	, "U_egpviz", 0 , 4},;
						{   "Modif Status"	,"U_fmdFSts",0,2},;
						{   "Bloq Pgto"		,"U_fblqpgtox",0,2}}					
		

cCadastro := OemToAnsi("Lancamentos BANCO DE HORAS") 

If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

User Function egpebviz(cAlias,nReg,nOpcx)

Local a090nField
Local nCnt
Local nSavRec
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME  
Local cCC 		:= SRA->RA_CC   
Local cAdm__	:= ALLTRIM(DTOC(SRA->RA_ADMISSA))
Local cCodCC_	:= POSICIONE("CTT",1,xFILIAL("CTT") + cCC, "CTT_DESC01")
Local nSal__	:= SRA->RA_SALARIO
       
Pergunte(cPerg)
cAnoMes := Mv_par01

//³Campos nao Editaveis                                          ³
a090nField 		:= {"ZI_MAT","ZI_COMP"}
nSavRec        	:= RecNo()
cAlias         	:= "SZI"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum dado no arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( cAlias )
dbSetOrder(3)
IF !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0

While !Eof() .And. ZI_FILIAL + ZI_MAT + ZI_COMP  == cFil__ + cMat + cAnoMes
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
dbSetOrder(3)
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,nUsado]
		
nCnt   :=0
nUsado :=0
While !Eof() .And. ZI_FILIAL + ZI_MAT + ZI_COMP  == cFil__ + cMat + cAnoMes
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

//COMPONDO O SALDO DA COMPETENCIA SELECIONADA
nSldP := 0
nSldD := 0 
nSldT := 0 
cTpSld:= ""
U_fSldBch(@cFil__, @cMat, @cAnoMes, @nSldP, @nSldD, @nSldT, "1", @cTpSld)

If cTpSld == "1"
	cTpSld := "Positivo"
else
	cTpSld := "Negativo"
EndIf

//RETORNANDO AO ALIAS CORRETO
dbSelectArea(cAlias)

//CARREGANDO A TELA
nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento Bco Horas") From 9,0 To 28,80 OF oMainWnd  
@ 30.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 30.5,  28.0  SAY OemToAnsi(cMat)
@ 30.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 30.5,  82.0  SAY OemToAnsi(cNome)
@ 30.5,  200.0  SAY OemToAnsi("Dta Admissao:") 
@ 30.5,  235.0  SAY OemToAnsi(cAdm__)
@ 36.5,  3.0  SAY OemToAnsi("Centro de Custo:")  
@ 36.5,  48.0  SAY OemToAnsi(cCC + " - " + cCodCC_)
@ 36.5,  200.0  SAY OemToAnsi("Salario:")  
@ 36.5,  225.0  SAY OemToAnsi(AllTrim(Transform(nSal__, "@E 9,999,999.99")))

@ 42.5,  3.0  SAY OemToAnsi("Creditos:")  
@ 42.5,  48.0  SAY OemToAnsi(AllTrim(Str(nSldP)))
@ 48.5,  3.0  SAY OemToAnsi("Debitos:")  
@ 48.5,  48.0  SAY OemToAnsi(AllTrim(Str(nSldD)))

@ 58.5,  3.0  SAY OemToAnsi("S A L D O:")  
@ 58.5,  48.0  SAY OemToAnsi(AllTrim(Str(nSldT)) + " - " + cTpSld)

@ 48.5,  200.0  SAY OemToAnsi("Saldo Original:") 
@ 48.5,  235.0  SAY OemToAnsi(AllTrim(Str(nSldT)) + " - " + cTpSld)

@ 58.5,  200.0  SAY OemToAnsi("S T A T U S:") 
@ 58.5,  235.0  SAY OemToAnsi("Original")

oGet := MSGetDados():New(70,5,128,315,nOpcx,,,"",.F.,,2,,1000)
ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )

Return Nil

User Function egpviz(cAlias,nReg,nOpcx)

Local a090nField
Local nCnt
Local nSavRec
Local cFil__	:= SRA->RA_FILIAL
Local cMat     	:= SRA->RA_MAT
Local cNome   	:= SRA->RA_NOME  
Local cCC 		:= SRA->RA_CC   
Local nSldOrN	:= 0 
Local nSldOrP	:= 0
Local cAdm__	:= ALLTRIM(DTOC(SRA->RA_ADMISSA))
Local cCodCC_	:= POSICIONE("CTT",1,xFILIAL("CTT") + cCC, "CTT_DESC01")
Local nSal__	:= SRA->RA_SALARIO
       
Pergunte(cPerg)
cAnoMes := Mv_par01

//³Campos nao Editaveis                                          ³
a090nField 		:= {"ZH_MAT","ZH_COMP"}
nSavRec        	:= RecNo()
cAlias         	:= "SZH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum dado no arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( cAlias )
dbSetOrder(2)
IF !dbSeek( cFil__ + cMat + cAnoMes )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
EndIF

nCnt := 0

While !Eof() .And. ZH_FILIAL + ZH_MAT + ZH_COMP  == cFil__ + cMat + cAnoMes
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
dbSetOrder(2)
dbSeek( cFil__ + cMat + cAnoMes )
nOpcA := 0
Private aCols[nCnt,nUsado]
		
nCnt   :=0
nUsado :=0
While !Eof() .And. ZH_FILIAL + ZH_MAT + ZH_COMP  == cFil__ + cMat + cAnoMes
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

//COMPONDO O SALDO DA COMPETENCIA SELECIONADA
nSldP := 0
nSldD := 0 
nSldT := 0 
nSldOrN:= 0 
nSldOrP:= 0
cTpSld:= ""

//Busca Saldo de Banco de Horas Sintetico
fSdBhS(@cFil__, @cMat, @cAnoMes, @nSldP, @nSldD, @nSldT, "1", @cTpSld, @nSldOrN, @nSldOrP )

If cTpSld == "1"
	cTpSld := "Positivo"
else
	cTpSld := "Negativo"
EndIf

//RETORNANDO AO ALIAS CORRETO
dbSelectArea(cAlias)

//CARREGANDO A TELA
nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Lancamento Bco Horas") From 9,0 To 28,80 OF oMainWnd  
@ 30.5,   3.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 30.5,  28.0  SAY OemToAnsi(cMat)
@ 30.5,  55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 30.5,  82.0  SAY OemToAnsi(cNome)
@ 30.5,  200.0  SAY OemToAnsi("Dta Admissao:") 
@ 30.5,  235.0  SAY OemToAnsi(cAdm__)
@ 36.5,  3.0  SAY OemToAnsi("Centro de Custo:")  
@ 36.5,  48.0  SAY OemToAnsi(cCC + " - " + cCodCC_)
@ 36.5,  200.0  SAY OemToAnsi("Salario:")  
@ 36.5,  225.0  SAY OemToAnsi(AllTrim(Transform(nSal__, "@E 9,999,999.99")))
@ 58.5,  3.0  SAY OemToAnsi("S A L D O:")  
@ 58.5,  48.0  SAY OemToAnsi(AllTrim(Str(nSldT)) + " - " + cTpSld)

@ 48.5,  200.0  SAY OemToAnsi("Saldo Orig Neg:") 
@ 48.5,  245.0  SAY OemToAnsi(AllTrim(Str(nSldOrN)) )


@ 58.5,  200.0  SAY OemToAnsi("Saldo Orig Pos:") 
@ 58.5,  245.0  SAY OemToAnsi(AllTrim(Str(nSldOrP)) )

/*
@ 58.5,  200.0  SAY OemToAnsi("S T A T U S:") 
@ 58.5,  235.0  SAY OemToAnsi("Original")
*/

oGet := MSGetDados():New(70,5,128,315,nOpcx,,,"",.F.,,2,,1000)
ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )

Return Nil

//Busca Saldo de Banco de Horas Sintetico
Static Function fSdBhS(cFix, cMax, cComx, nSldP, nSldD, nSldT, cTpbsc, cTpSld, nSldOrN, nSldOrP )

Local cQry := ""

cQry := "SELECT ZH_QUANTP, ZH_QUANTN, ZH_QTDORIP, ZH_QTDORIN FROM " + RETSQLNAME("SZH")+" SZH "  
cQry += " WHERE SZH.D_E_L_E_T_ <> '*' "
cQry += " AND SZH.ZH_COMP = '" + cComx + "' " 
cQry += " AND SZH.ZH_FILIAL = '" + cFix + "' "
cQry += " AND SZH.ZH_MAT = '" + cMax + "' "
cQry += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("AWTR") > 0
	dbSelectArea("AWTR")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "AWTR" 
                                                                     
DBSelectArea("AWTR") 
dbGoTop()          
While !AWTR->(EOF()) 

	If AWTR->ZH_QUANTP > 0 //SALDO POSITIVO
		cTpSld 	:= "1"
		nSldT   := AWTR->ZH_QUANTP
	Else
		cTpSld := "2"
		nSldT  := AWTR->ZH_QUANTN
	EndIf

	nSldOrP  := AWTR->ZH_QTDORIP
	nSldOrN  := AWTR->ZH_QTDORIN

AWTR->(dbSkip())
EndDo

If Select("AWTR") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("AWTR")
    dbCloseArea()
EndIf 

Return

//Rotina utilizada para mudar o status da competencia de banco apos o pagamento na FOPAG
User Function fmdFSts()

Local nOpca 		:= 0
Local aRegs			:= {}
Local cPerg 		:= Substr("2367BH"+Space(10),1,10)
Local aSays			:= {}
Local aButtons		:= {}

cCadastro := OemToAnsi("Modificando status - Banco de Horas Konecta") 

Aadd(aRegs,{cPerg,"01","Competencia :","","","mv_che","C",006,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Modificando status - Banco de Horas Konecta" ) )  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	MsAguarde({|lEnd| fmdfSts__(@lEnd)},"Fechamento !","Modificando o Status da Competencia...",.T.)
	Aviso("Concluido","Rotina concluida !",{"OK"}) 
Endif

Return Nil

Static Function fmdfSts__(lEnd)

Local cUpd__	:= ""
Local cCompSts	:= ""
Local dDtin_	:= ""
Local dDtFin_	:= ""
Local nCtrl_	:= 0 

cCompSts	:= AllTrim(mv_par01)

If !Empty(cCompSts)

	cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("SZH") + " SET ZH_STATUS = '2' "
	cUpd__	+= " WHERE 1=1 "
	cUpd__	+= " AND ZH_COMP = '" + cCompSts + "' "
	cUpd__	+= " AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
EndIf

dbSelectArea("RCC")
If	dbSeek(xFilial("RCC") + "U777") 
		While !EOF() .And. RCC->RCC_CODIGO == 'U777' 
			IF Substr(RCC->RCC_CONTEU,1,6) == cCompSts
				
				nCtrl_++
				dDtin_ := AllTrim(Substr(RCC->RCC_CONTEU,7,8)) 
				dDtFin_:= AllTrim(Substr(RCC->RCC_CONTEU,15,8)) 	
				
			Endif
			Dbskip()
		EndDo
Endif

If !Empty(dDtin_) .and. !Empty(dDtFin_) .and. nCtrl_ == 1

	cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("SPI") + " SET PI_STATUS  = 'B', PI_DTBAIX = '" + dtos(date()) + "' "
	cUpd__	+= " WHERE 1=1 "
	cUpd__	+= " AND PI_DATA >= '" + dDtin_ + "' "
	cUpd__	+= " AND PI_DATA <= '" + dDtFin_ + "' "
	cUpd__	+= " AND PI_STATUS = ' ' "
	cUpd__	+= " AND PI_DTBAIX = ' ' "
	cUpd__	+= " AND D_E_L_E_T_ <> '*' "
	//TcSqlExec(cUpd__) 

EndIf

Return

//Rotina utilizada para mudar o status da competencia de banco apos o pagamento na FOPAG
User Function fblqpgtox()

Local nOpca 		:= 0
Local aRegs			:= {}
Local cPerg 		:= Substr("2SADA7BH"+Space(10),1,10)
Local aSays			:= {}
Local aButtons		:= {}

cCadastro := OemToAnsi("Modificando status individual - Banco de Horas Konecta") 

Aadd(aRegs,{cPerg,"01","Filial 		:","","","mv_che","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Matricula   :","","","mv_che","C",006,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Competencia :","","","mv_che","C",006,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Modificando status individual - Banco de Horas Konecta" ) )  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	MsAguarde({|lEnd| fStsindv__(@lEnd)},"Fechamento !","Modificando o Status Individual ...",.T.)
	Aviso("Concluido","Rotina concluida !",{"OK"}) 
Endif

Return Nil

Static Function fStsindv__(lEnd)

Local cUpd__	:= ""
Local cCompSts	:= ""
Local cFilx_	:= ""
Local cMatx_	:= ""

cFilx_		:= AllTrim(mv_par01)
cMatx_		:= AllTrim(mv_par02)
cCompSts	:= AllTrim(mv_par03)

If Empty(cFilx_) .or. Empty(cMatx_) .or. Empty(cCompSts)
	FWAlertWarning("Parametros obrigatorios nao preenchidos !", "Parametros Invalidos !")
	Return
EndIf

If !Empty(cCompSts)
	cUpd__	:= ""
	cUpd__	:= "UPDATE " + RETSQLNAME("SZH") + " SET ZH_STATUS = '3' "
	cUpd__	+= " WHERE 1=1 "
	cUpd__	+= " AND ZH_FILIAL = '" + cFilx_ + "' "
	cUpd__	+= " AND ZH_MAT = '" + cMatx_ + "' "
	cUpd__	+= " AND ZH_COMP = '" + cCompSts + "' "
	cUpd__	+= " AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
EndIf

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

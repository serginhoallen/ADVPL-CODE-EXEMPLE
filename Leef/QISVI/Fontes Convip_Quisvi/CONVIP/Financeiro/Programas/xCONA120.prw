#Include "Cona120.Ch"
#Include "PROTHEUS.Ch"

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ConA120  ³ Autor ³ Wagner Xavier         ³ Data ³ 01.12.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calculo das Sinteticas - Saldos de Abertura                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ConA120(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

User Function xConA120()

Local nOpca := 0
Local aSays := {}, aButtons := {}
Local cMoedas  := ''
Local cXFilial := ''
Local cProcNam := ''
Local aResult[1]
Private cCadastro := OemToAnsi(STR0001)  //"Saldos de Abertura - Sint‚ticas"

#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF

AADD(aSays,OemToAnsi( STR0004 ) )
AADD(aSays,OemToAnsi( STR0005 ) )
AADD(aSays,OemToAnsi( STR0006 ) )

AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

Processa({|lEnd| RunProc()})

IF nOpca == 1
	#IFDEF TOP
	   cProcNam := "CON026"
	   If ExistProc( cProcNam ) .And. ( TcSrvType() <> "AS/400" )
	      aResult := TCSPExec( xProcedures(cProcNam),;
	                            SM0->M0_CODFIL )
	  		If Empty(aResult)
				MsgAlert('Erro na chamada do processo')
			Elseif aResult[1] == "01" .or. aResult[1] == "1"
				MsgAlert('Atualizacao OK')
			Else
				MsgAlert('Atualizacao com Erro')
			Endif
		Else
	#ENDIF
	If GetMv("MV_CTASUP") != "S"
		Processa({|lEnd| Ca120Proc()})
	Else	
		Processa({|lEnd| Ca120Proc1()})
	EndIf
	#IFDEF TOP
		EndIf
	#ENDIF
Endif

Return Nil

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ca120Proc ³ Autor ³ Wagner Xavier         ³ Data ³ 01.12.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de Saldos de Abertura - sem conta pai          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca120proc(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/
Static Function Ca120Proc()

LOCAL i,cNivant
LOCAL cSeek
Local nMoedas
Local aAreaSi1 := SI1->(GetArea())

// Variaveis utilizadas na chamada da stored procedure - TOP
Local aSaldo[9]

ProcRegua(SI1->(RecCount())*5)

// Conta quantas moedas o sistema esta usando
nMoedas := ContaMoeda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Sint‚ticas em cruzeiros                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nCont := 1 to 9
	aSaldo[nCont] := 0 
Next
		
dbSelectArea("SI1")
dbSetOrder(5)
dbSeek(cFilial)

While !eof() .and. I1_FILIAL == cFilial
	cNivant:=I1_NIVEL
	If Empty(I1_NIVEL)
		DbSkip()
		Loop
	EndIF
	While !Eof() .and. cNivant=I1_NIVEL
		IncProc()
		aSaldo[Val(cNivant)] := aSaldo[Val(cNivant)]+I1_SALANT
		dbSkip()
	Enddo
	IF Eof() .or. I1_FILIAL != cFilial
		Exit
	EndIF
	IF I1_NIVEL > cNivant
		Loop
	EndIF
	Reclock("SI1",.f.)
	Replace SI1->I1_SALANT With aSaldo[Val(cNivant)]
	aSaldo[Val(cNivant)] := 0
	MsUnlock()
EndDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Sint‚ticas em outras moedas                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:=2 to nMoedas
	cMoeda:=Str(i,1)
	IF Empty(MV_MOEDA&cMoeda)
		Exit
	EndIF
	dbSelectArea("SI1")
	DbSetOrder(5)
	dbSeek(cFilial,.t.)

	For nCont := 1 to 9
		aSaldo[nCont] := 0
	Next nCont

	While !Eof() .and. I1_FILIAL == cFilial
		dbSelectArea("SI7")
		dbSetOrder(1)
		dbSeek(cFilial+SI1->I1_CODIGO+cMoeda)
		IF !Found()
			dbSelectArea("SI1")
			dbSkip()
			Loop
		Endif
		dbSelectArea("SI1")
		cNivant:=I1_NIVEL
		If Empty(I1_NIVEL)
			DbSkip()
			Loop
		EndIF
		While !Eof() .and. cNivant=I1_NIVEL
			dbSelectArea("SI7")
			dbSetOrder(1)
			dbSeek(cFilial+SI1->I1_CODIGO+cMoeda)
			IF !Found()
				dbSelectArea("SI1")
				dbSkip()
				Loop
			EndIF
			IncProc()
			dbSelectArea("SI7")
			aSaldo[Val(cNivant)]+= I7_SALANT
			dbSelectArea("SI1")
			DbSkip()
		EndDO
		IF Eof() .or. I1_FILIAL != cFilial
			Exit
		EndIF
		IF I1_NIVEL > cNivant
			Loop
		EndIF
		dbSelectArea("SI7")
		If dbSeek(cFilial+SI1->I1_CODIGO+cMoeda)
			Reclock("SI7")
			Replace SI7->I7_SALANT With aSaldo[Val(cNivant)]
			aSaldo[Val(cNivant)]:=0
			msUnlock()
		Endif
		dbSelectArea("SI1")
	EndDO
Next i

SI1->(RestArea(aAreaSi1))
Return Nil

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ca120Proc1³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de Saldos de Abertura - com conta superior     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca120proc1(void)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

Static Function Ca120Proc1()

Local aValor := {0,0,0,0,0}
Local nMoedas
Local nReg
Local nCont
Local cContaSup := ""
Local aAreaSi1 := SI1->(GetArea())

// Conta quantas moedas o sistema esta usando
nMoedas := ContaMoeda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera saldos das sint‚ticas                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI1")
dbSetOrder(6)
dbSeek(xFilial()+"S",.t.)

ProcRegua(SI1->(RecCount())+SI7->(RecCount()))

While !Eof() .And. xFilial() == SI1->I1_FILIAL 
	If SI1->I1_CLASSE == "S"
		RecLock("SI1")
			Replace I1_SALANT	With 0
		MsUnLock()
	
		dbSelectArea("SI7")
		dbSetOrder(1)
		If dbSeek(xFilial()+SI1->I1_CODIGO)
			While !Eof() .And. xFilial() == SI7->I7_FILIAL .And.;
					SI7->I7_CODIGO == SI1->I1_CODIGO

				RecLock("SI7")
					Replace I7_SALANT	With 0
				MsUnLock()
	
				dbSkip()
			EndDo
		EndIf	
	EndIf
	
	dbSelectArea("SI1")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Sint‚ticas por conta superior.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SI1")
dbSetOrder(6)
dbSeek(xFilial()+"A",.t.)

ProcRegua(SI1->(RecCount())+SI7->(RecCount()))

While !Eof() .And. xFilial() == SI1->I1_FILIAL .And. SI1->I1_CLASSE != "S"
	nReg := Recno()
	aValor[1] := SI1->I1_SALANT
	
	dbSelectArea("SI7")
	For nCont := 2 To nMoedas
		If	dbSeek(xFilial()+SI1->I1_CODIGO+Str(nCont,1))
			aValor[nCont] := SI7->I7_SALANT
		EndIf
	Next nCont
	
	dbSelectArea("SI1")
	
	cContaSup := SI1->I1_CTASUP
	
	While ! Eof() .And. xFilial() == SI1->I1_FILIAL .And. !Empty(SI1->I1_CTASUP)
		IncProc()

		nCont := 1
		cContaSup := SI1->I1_CTASUP
		
		For nCont := 1 To nMoedas
			If nCont == 1
				dbSetOrder(1)
				If dbSeek(xFilial()+cContaSup)
					RecLock("SI1")
					Replace I1_SALANT	With SI1->I1_SALANT + aValor[1]
					MsUnLock()
				EndIf
			Else
				dbSelectArea("SI7")
				dbSetOrder(1)
				If dbSeek(xFilial()+cContaSup+Str(nCont,1))
					RecLock("SI7")
					Replace I7_SALANT	With SI7->I7_SALANT + aValor[nCont]
					MsUnLock()
				EndIf
				
				dbSelectArea("SI1")
			EndIf
		Next nCont
	EndDo
	
	dbSetOrder(6)
	dbGoto(nReg)
	dbSkip()
EndDo
SI1->(RestArea(aAreaSi1))
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Sint‚ticas por conta superior.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function RunProc()

Pergunte("CVDNAT",.T.)

dbSelectArea("SI1")
dbGotop()
ProcRegua(LastRec())

While !Eof()
	
	RecLock("SI1",.F.)
		SI1->I1_SALANT	:=	0
	MsUnLock()

	dbSelectArea("SI1")
	dbSkip()
	IncProc()
End

_cFilSE5 := ""
_cFilSE5 := _cFilSE5 + "E5_FILIAL == '"+xFilial("SE5")+"' .And. "
_cFilSE5 := _cFilSE5 + "Dtos(E5_DATA) >= '"+Dtos(MV_PAR03)+"' .And. "
_cFilSE5 := _cFilSE5 + "Dtos(E5_DATA) <= '"+Dtos(MV_PAR04)+"' .And. "
_cFilSE5 := _cFilSE5 + "!Empty(E5_NATUREZ) "

dbSelectArea("SE5")
IndRegua("SE5",CriaTrab(,.F.),"E5_FILIAL+E5_NATUREZ",,_cFilSE5,"Selecionando ...")
dbGotop()
ProcRegua(LastRec())

While !Eof()
	
	dbSelectArea("SED")
	dbSeek(xFilial("SED")+SE5->E5_NATUREZ)
	
	dbSelectArea("SI1")
    dbSeek(xFilial("SI1")+SED->ED_CONTA)
    
    If !Eof()
		RecLock("SI1",.F.)
			SI1->I1_SALANT	+=	SE5->E5_VALOR
		MsUnLock()
	Else
//		alert("Nao achei a natureza e conta " + AllTrim(SE5->E5_NATUREZ) + " - " +AllTrim(SED->ED_CONTA))
	EndIf

	dbSelectArea("SE5")
	dbSkip()
	IncProc()
End

dbSelectArea("SE5")
RetIndex()
Set Filter To
dbGotop()

Return(.T.)

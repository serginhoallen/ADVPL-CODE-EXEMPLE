#include "rwmake.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_INSSE  บAutor  ณMicrosiga           บ Data ณ  01/26/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ML_INSSE()


Local cCadastro := "Gera Registros - Lote Valores INSS Empresa"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .T.

AADD(aSays,"Este programa tem como objetivo Gera Lote contendo os valores referentes   ")
AADD(aSays,"as verbas 742 - INSS EMPRESA                                               ")
AADD(aSays,"          743 - INSS TERCEIROS                                             ")
AADD(aSays,"          744 - INSS AC TRABALHO                                           ")

//AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg ) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Continua() } )
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Funcao Processamento                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function Continua()

//cArq := "C:\INSS"+Dtos(dDataBase)+".TXT"
cArq:= Alltrim(GetMv("ML_ARQINSS"))+Dtos(dDataBase)+".TXT"
nHdl := fCreate(cArq)
_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha
If nHdl==-1
	MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
	Return
Endif

_Flag := 0
_Hist := space(40)

DbSelectarea("SRZ")
DBSetorder(1)
DbSeek(xFilial("SRZ"),.f.)

Dbgotop()

While !Eof()
	
	If !SRZ->RZ_PD$"742*743*744"
		DbSelectArea("SRZ")
		DbSkip()
		Loop
	Endif
	
	If SRZ->RZ_MAT <> "zzzzzz"
		DbSelectArea("SRZ")
		DbSkip()
		Loop
	Endif
	
	If SRZ->RZ_CC == "zzzzzzzzz"
		DbSelectArea("SRZ")
		DbSkip()
		Loop
	Endif
	
	If !SRZ->RZ_TIPO$("FL/13")
		DbSelectArea("SRZ")
		DbSkip()
		Loop
	Endif
	
	_CcDeb:=SRZ->RZ_CC
	
	//Historico
	If SRZ->RZ_PD == "742"
		_Hist:="VALOR INSS PARTE EMPRESA "+left(MESEXTENSO(month(DDATABASE))+space(9),9)+"/"+alltrim(STR(YEAR(DDATABASE)))
	Endif
	If SRZ->RZ_PD == "743"
		_Hist:="VALOR %TERCEIROS         "+left(MESEXTENSO(month(DDATABASE))+space(9),9)+"/"+alltrim(STR(YEAR(DDATABASE)))
	Endif
	If SRZ->RZ_PD == "744"
		_Hist:="VALOR % ACIDENTE TRABALHO"+left(MESEXTENSO(month(DDATABASE))+space(9),9)+"/"+alltrim(STR(YEAR(DDATABASE)))
	Endif
	
	//Conta Debito	
	IF ALLTRIM(SUBSTR(SRZ->RZ_CC,1,2)) == "12"
		_Debito:="422020002"
	ELSEIF ALLTRIM(SRZ->RZ_CC) == "11101" //PRO LABORE
		_Debito:="421010002"
	ELSEIF ALLTRIM(SUBSTR(SRZ->RZ_CC,1,2)) == "11" .AND. ALLTRIM(SRZ->RZ_CC) <> "11101"
		_Debito:="421020002"
	ENDIF
	
	_Codigo  := "222"
	_Tipo    := "X"
	_Credito := "211250200"
	//   _Histor  := _Hist
	_Valor   := StrZero(SRZ->RZ_VAL*100,17,0)
	//   _CcDeb   := Space(09)
	_Resto   := Space(1)
	cLin := _Codigo+_Tipo+_Credito+_cCDeb+_Debito+_Hist+_Valor+_Resto+_Fim
	If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
			Exit
		Endif
	Endif
	
	DbSelectArea("SRZ")
	DbSkip()
	
Enddo

fClose(nHdl)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza os parametros do CON260 do SX1                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"01")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 1
	SX1->X1_CNT01  := ""
	MsUnlock()
Endif

DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"02")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 2
	SX1->X1_CNT01  := ""
	MsUnlock()
Endif

DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"03")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 0
	SX1->X1_CNT01  := cArq
	MsUnlock()
Endif

DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"04")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 0
	SX1->X1_CNT01  := "8891"
	MsUnlock()
Endif

DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"05")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 2
	SX1->X1_CNT01  := ""
	MsUnlock()
Endif

DbSelectArea("SX1")
DbSeek(PADR("CTB500", Len(SX1->X1_GRUPO))+"06")
If Found()
	RecLock("SX1",.F.)
	SX1->X1_PRESEL := 0
	SX1->X1_CNT01  := "90"
	MsUnlock()
Endif

CTBA500() //CHAMA CONTABILIZACAO TXT

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida o TudoOk do Processamento                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _TudoOk()

Local _aArea    := GetArea()
Local _lRet     := .T.

RestArea(_aArea)
Return(_lRet)
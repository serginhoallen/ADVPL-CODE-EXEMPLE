#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#include "topconn.ch"

User Function _ImprInc

cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Relatorio "
cDesc2  :="das Admissao no perido selecionado para inclusoes no Vr Beneficios"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg:= padr("GERREF",len(SX1->X1_GRUPO)," ")
titulo  :="Relacao Inclusao VR Beneficios"
wnrel   :="GERREF"
nTipo   :=0
nLin    :=0
nTamNf  :=32

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := "Relacao Inclusao VR Beneficios"
cabec1 := "Filial    Mat       Nome                                         CPF            C.custo"
cabec2 := "                                                                                            "
*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
*****                1         2         3         4         5         6         7         8         9         10
*****      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

#IFDEF WINDOWS
	RptStatus ({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    RptStatus ({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    Function RptDetail
	Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
_nValor:=0

SetPrc(0,0)

Set Device To Print

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o Arquivo na ordem correta.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_dInicio:=firstday(mv_par05)

_sQuery := " SELECT * "
_sQuery += " FROM " + retsqlname ("SRA")
_sQuery += " WHERE D_E_L_E_T_ <> '*'"
_sQuery += " AND RA_FILIAL BETWEEN '" + MV_PAR01 +"' AND'" + MV_PAR02 + "'"
_sQuery += " AND RA_MAT BETWEEN '" + MV_PAR03 +"' AND'" + MV_PAR04 + "'"
_sQuery += " AND RA_ADMISSA BETWEEN '" + DTOS(_dInicio) +"' AND'" + DTOS(MV_PAR05) + "'"
_sQuery += " AND RA_CATFUNC IN ('H','M')"
_sQuery += " ORDER BY RA_FILIAL,RA_MAT"

tcquery _sQuery new alias _trb1
tcsetfield("_trb1","RA_ADMISSA","D")
tcsetfield("_trb1","RA_DEMISSA","D")
count to _nLastRec
ProcRegua(_nLastRec)

_trb1 -> (dbgoTop ())

Do while !eof()
	
	IncProc("Gerando Relatorio")
	
	
	DbselectArea("SZU")
	DbSetOrder(1)
	DbSeek(xFilial("SZU")+_trb1->ra_cc,.f.)
	
	If !found()
		DbSelectArea("_TRB1")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("_TRB1")
	
	If li > 56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	@li, 00 PSAY _TRB1->RA_FILIAL
	@li, 10 PSAY _TRB1->RA_MAT
	@li, 20 PSAY _TRB1->RA_NOME
	@li, 65 PSAY _TRB1->RA_CIC
	@li, 80 PSAY _TRB1->RA_CC
	@li, 95 PSAY POSICIONE("CTT",1,xFilial("CTT")+_TRB1->RA_CC,"CTT_DESC01")
	li:=li+1
	
	DbSelectArea("_TRB1")
	DbSkip()
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"03","Matricula De       ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"04","Matricula Ate      ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"05","Data Referencia    ?","","","mv_ch5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return

//-----------------------------------------------------------------------

User Function RH_IMPHG()

cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
ValidPerg1()
Pergunte(cPerg,.F.)

#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Dados Para a Tabela SRA"
	@ 33, 014 SAY "da empresa Stadtbus Filial Botucatu"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRATRAN_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRATRAN_Ok()
oDlg1:End() //Close(oDlg1)
Processa( {|| RunProc1() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc1()
_cArquivo := ALLTRIM(MV_PAR01)
_nArq := fOpen(_cArquivo,0)

ProcRegua(RecCount())

aCampos := {}
AADD(aCampos,{"LINHA_STR"  ,"C",200,0})

cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"

DbSelectArea(cArqTra)
Index on SUBSTR(LINHA_STR,101,11)to &cArqTra1
APPEND FROM &mv_par01 SDF

_xValor:=0
_xValor1:=0

//IF getmv("MV_FOLMES") <> "201602"
//   Aviso("Este processo nao deve ser gerado neste periodo")
//   Return
//Endif


DbSelectArea(cArqTra)
DbSeek(" ",.T.)

Do While !Eof()
	
	_cPis:=substr(linha_STR,101,11)
	//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
	//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
	_xFilial:='010106'
	_nSal:=VAL(substr(linha_STR,122,07))
	_Insmed:= substr(linha_STR,143,02)
	
	DbSelectArea("SRA")
	DbSetOrder(6)
	DbSeek(_xFilial+_cPis,.f.)
	
	if found()
		
		Reclock("SRA",.f.)
		SRA->RA_SALARIO := _nSal
		If _Insmed == '20'
		SRA->RA_INSMED := 220
		Endif
		If _Insmed == '20'
		SRA->RA_INSMED := 220
		Endif
		If _Insmed == '40'
		SRA->RA_INSMAX := 220
		Endif
		
		MsUnlock()
		
	Endif
	
	DbSelectArea(cArqTra)
	DbSkip()
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o Arquivo de Trabalho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cArqTra)
DbCloseArea()
cDelArq:=cArqTra+".DBF"
Ferase(cDelArq)
cDelArq:=cArqTra1+".CDX"
Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg1()
Local I
Local J
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return

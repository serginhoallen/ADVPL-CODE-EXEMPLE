#Include "PROTHEUS.CH"

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ CVENTRADA³ Autor ³ Alexandre A. Lima   ³ Data ³ 20.04.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relacao das notas de entrada                          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                  										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico 								  			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

User Function CVENTRADA()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL wnrel
LOCAL cDesc1 := "Este relatorio e utilizado para conciliar as entradas de nota fiscal"
LOCAL cDesc2 := "com a contabilidade."
LOCAL cDesc3 := ""
LOCAL cString:= "SD1"
Tamanho:= "G"

PRIVATE titulo
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nomeprog:="CVENTRADA"
PRIVATE aLinha	:= { }
PRIVATE cPerg	:="CVENTRADA"
PRIVATE nLastKey:=0
Private Limite := 220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas				 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := "CVENTRADA" //Nome Default do relatorio em Disco
titulo := OemToAnsi("Relacao de Entradas")
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| _Fa300Imp(@lEnd,wnRel,cString)},titulo)

Return

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ _FA300Imp ³ Autor ³ Alexandre A. Lima ³ Data ³ 28.02.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relacao de Entradas                   	  		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ _FA300Imp(lEnd,wnRelm,Cstring)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Parametro 1 - lEnd	 - A‡Æo do CodeBlock				  ³±±
±±³ 		    ³ Parametro 2 - wnRel	 - T¡tulo do relat¢rio			  ³±±
±±³ 		    ³ Parametro 3 - cString - Mensagem 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Generico 											      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

Static Function _FA300Imp(lEnd,wnRel,cString)

cbtxt	 := SPACE(10)
cbcont	 := 0
li		 := 80
m_pag	 := 1
_nSaldoIni:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//          10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210       220
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

cabec1 := 'Numero/Serie Dt.Emissao Cod.Fornecedor Razao Social                       Base Calc. Icms         Vlr do Icms Vlr Total do Produto         Vlr do IPI      Valor Total da Nota    Vlr do  PIS       Vlr do COFINS  '
cabec2 := ''
cabec(titulo,cabec1,cabec2,nomeprog,tamanho)

lQuery := .T.

cQueryD1 := "SELECT * FROM "
cQueryD1 += RetSqlName("SB1") + " SB1 , "+ RetSqlName("SD1")+ " SD1 , "+ RetSqlName("SF4")+" SF4 "
cQueryD1 += " WHERE SB1.B1_COD = D1_COD AND D1_FILIAL = '"+xFilial("SD1")+"'"
cQueryD1 += " AND F4_FILIAL = '"+xFilial("SF4")+"' AND SD1.D1_TES = F4_CODIGO AND F4_ESTOQUE = 'S' AND F4_PODER3 = 'N' "
cQueryD1 += " AND D1_DTDIGIT >= '"+DTOS(mv_par01)+"' AND D1_DTDIGIT <= '"+DTOS(mv_par02)+"'"
cQueryD1 += " AND D1_CF >= '"+mv_par03+"' AND D1_CF <= '"+mv_par04+"'"
cQueryD1 += " AND D1_ORIGLAN <> 'LF' AND D1_TIPO <> 'D' "
cQueryD1 += " AND SD1.D_E_L_E_T_<>'*' AND SF4.D_E_L_E_T_<>'*'"
cQuery := cQueryD1
cQuery += " ORDER BY D1_DOC "
		
cQuery:=ChangeQuery(cQuery)
MsAguarde({|| dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPSD1",.F.,.T.)},"Aguarde...")

dbSelectArea("TMPSD1")	
dbGoTop()
SetRegua(LastRec())

_nGVlrVlr	:= 0	
_nGBaseIcm	:= 0
_nGVlrIcm	:= 0
_nGVlrIpi	:= 0
_nGVlrPIS	:= 0
_nGVlrCOF	:= 0
_nGVlrTot	:= 0	

While !Eof()

	_cDoc		:= TMPSD1->D1_DOC
	_cSerie		:= TMPSD1->D1_SERIE
	_cCfOP		:= TMPSD1->D1_CF
	_dDtDigit	:= TMPSD1->D1_DTDIGIT
	_cFornece	:= TMPSD1->D1_FORNECE
	_cLoja		:= TMPSD1->D1_LOJA
	
	dbSelectArea("SA2")
	dbSeek(xFilial("SA2")+_cFornece + _cLoja )

	dbSelectArea("TMPSD1")	
	
	_cNome := SA2->A2_NOME
	
	_nVlrVlr	:= 0	
	_nBaseIcm	:= 0
	_nVlrIcm	:= 0
	_nVlrIpi	:= 0
	_nVlrPIS	:= 0
	_nVlrCOF	:= 0
	_nVlrTot	:= 0
	
	While _cDoc == TMPSD1->D1_DOC
	
		_nBaseIcm += TMPSD1->D1_BASEICM
		_nVlrIcm += TMPSD1->D1_VALICM
		_nVlrVlr += TMPSD1->D1_TOTAL
		_nVlrIpi += TMPSD1->D1_VALIPI
		_nVlrTot += TMPSD1->D1_TOTAL + TMPSD1->D1_VALIPI
		If TMPSD1->D1_CVVLPIS == 0
			_nVlrPIS += TMPSD1->D1_VALIMP6
		Else
			_nVlrPIS += TMPSD1->D1_CVVLPIS
		EndIf
		If TMPSD1->D1_CVVLCOF == 0
			_nVlrCOF += TMPSD1->D1_VALIMP5
		Else
			_nVlrCOF += TMPSD1->D1_CVVLCOF
		EndIf

		dbSkip()
		IncRegua()

	End
			
	@ li,000 PSAY _cDoc + "/" +_cSerie
	@ li,015 PSAY Stod(_dDTDIGIT)
	@ li,025 PSAY _cFornece + "/" + _cLoja
	@ li,035 PSAY _cNome
	@ li,075 Psay Transform(_nBaseIcm,"@E 999,999,999.99")
	@ li,095 Psay Transform(_nVlrIcm,"@E 999,999,999.99")
	@ li,115 Psay Transform(_nVlrVlr,"@E 999,999,999.99")
	@ li,135 Psay Transform(_nVlrIpi,"@E 999,999,999.99")
	@ li,155 Psay Transform(_nVlrTot,"@E 999,999,999.99")
	@ li,175 Psay Transform(_nVlrPIS,"@E 999,999,999.99")
	@ li,195 Psay Transform(_nVlrCOF,"@E 999,999,999.99")

	_nGVlrVlr	+= _nVlrVlr	
	_nGBaseIcm	+= _nBaseIcm
	_nGVlrIcm	+= _nVlrIcm
	_nGVlrIpi	+= _nVlrIpi
	_nGVlrPIS	+= _nVlrPis
	_nGVlrCOF	+= _nVlrCof
	_nGVlrTot	+= _nVlrTot

	_nVlrVlr	:= 0	
	_nBaseIcm	:= 0
	_nVlrIcm	:= 0
	_nVlrIpi	:= 0
	_nVlrPIS	:= 0
	_nVlrCOF	:= 0
	_nVlrTot	:= 0

	Li ++

	IF lEnd
		@PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")
		Exit
	Endif

	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
	Endif

End

TMPSD1->(dbCloseArea())

@ li,010 Psay "=================================== FIM DAS ENTRADAS ========================================"

Li ++

IF li > 58
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
Endif

@ li, 000 Psay " TOTAL GERAL "
@ li,075 Psay Transform(_nGBaseIcm,"@E 999,999,999.99")
@ li,095 Psay Transform(_nGVlrIcm,"@E 999,999,999.99")
@ li,115 Psay Transform(_nGVlrVlr,"@E 999,999,999.99")
@ li,135 Psay Transform(_nGVlrIpi,"@E 999,999,999.99")
@ li,155 Psay Transform(_nGVlrTot,"@E 999,999,999.99")
@ li,175 Psay Transform(_nGVlrPIS,"@E 999,999,999.99")
@ li,195 Psay Transform(_nGVlrCOF,"@E 999,999,999.99")

li ++

IF li != 80
	roda(cbcont,cbtxt,"G")
Endif

_nGVlrVlr	:= 0	
_nGBaseIcm	:= 0
_nGVlrIcm	:= 0
_nGVlrIpi	:= 0
_nGVlrPIS	:= 0
_nGVlrCOF	:= 0
_nGVlrTot	:= 0

If aReturn[5] = 1
	Set Printer To
	dbCommit()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return
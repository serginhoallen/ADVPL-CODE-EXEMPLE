#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ KFAT117  ³ Autor ³ Marcelo Cardoso       ³ Data ³ 02.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Clientes ativos por setor e vendedor          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 09.06.00 ³ Marco Canello ³ Inclusao de param.Posicao de Freguesia     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User function kfat117()

cPerg    := Padr("KFT117",Len(SX1->X1_GRUPO), " ")

_ValidPerg()

Pergunte(cPerg,.F.)

lAbortPrint := .F.
lEnd    := .f.
aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
ctes    := ""
li      := 80
m_pag   := 1
cString := "SA1"
cDesc1  := OemToAnsi("Este programa tem como objetivo gerar um relatorio dos clientes")
cDesc2  := OemToAnsi("ativos, geral, por vendedor. Alem de informar sobre a")
cDesc3  := OemToAnsi("abertura e encerramento destes no periodo solicitado.")
tamanho := "M"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:= wnrel   :="KFAT117"
nLastKey:= 0
titulo  := "Relatorio de Clientes Ativos"
cCancel := "*** CANCELADO PELO OPERADOR ***"
SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

bBloco := {|lAbortPrint|Imprime()}
MSAGUARDE(bBloco,"Aguarde...",,.T.)

Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ IMPRIME  ³ Autor ³ Marcelo Cardoso       ³ Data ³ 02.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Clientes que nao compraram                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function Imprime

//            0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1      := ""
cabec2      := ""
titulo      := titulo+" de "+ dtoc(mv_par01) + " ate " + dtoc(mv_par02)

If Li >=60
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	_lcab := .T.
	@ li,00 psay replicate("*",132)
	li := li + 1
EndIf

DbSelectArea("SA1")
MSProcTXT("Clientes por Vendedor ...")
// Conta e imprime o total de clientes por VENDEDOR
_sQuery := ""
_sQuery := "SELECT A1.A1_VEND, "
_sQuery += "       A3.A3_NOME, "
_sQuery += "       COUNT(A1.A1_COD) AS TOTAL "
_sQuery += " FROM "+RetSqlName("SA1")+" A1 , "
_sQuery += "      "+RetSqlName("SA3")+" A3  "
_sQuery += " WHERE A1.D_E_L_E_T_ = '' "
_sQuery += " AND A3.D_E_L_E_T_ = '' "
_sQuery += " AND A1.A1_VEND = A3.A3_COD "
_sQuery += " AND A1.A1_FILIAL = '" + xFilial("SA1") + "'"
_sQuery += " AND A3.A3_FILIAL = '" + xFilial("SA3") + "'"
_sQuery += " AND A1.A1_VEND BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
If ( mv_par03 == 1 )
	_sQuery += " AND (A1.A1_DTCANC > '" + dtos(mv_par02) + "'"
	_sQuery += " OR A1.A1_POSFREG = 'S') "
ElseIf ( mv_par03 == 2 )
	_sQuery += " AND (A1.A1_POSFREG = 'N' OR A1.A1_DTCANC <> '') "
EndIf

If !empty(mv_par06)
	_sQuery += " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par06,1,8) + "' AND '" + substr(mv_par06,10,8) + "'"
	If !empty(mv_par07)
		_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
		If !empty(mv_par08)
			_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
		EndIf
	EndIf
	_sQuery += " ) "
EndIf
_sQuery += " GROUP BY A1.A1_VEND, A3.A3_NOME"
_sQuery += " ORDER BY A1.A1_VEND"
_sQuery := CHANGEQUERY(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),"TMP",.f.,.f.)

Li := Li + 2

MSProcTXT("Clientes Ativos por Vendedor ...")
@ Li,000 Psay "Clientes Ativos por Vendedor"
Li := Li + 2

nTotal := 0

While !eof()
	
	If Li >=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		_lcab := .T.
		@ li,00 psay replicate("*",132)
		li := li + 1
	EndIf
	
	@ Li,000 Psay TMP->A1_VEND
	@ Li,009 Psay TMP->A3_NOME
	@ Li,051 Psay TMP->TOTAL
	nTotal := nTotal + TMP->TOTAL
	Li := Li + 1
	DbSkip()
End

Li := Li+1
If Li >=60
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	@ li,00 pSay replicate('*',132)
	li := li + 1
EndIf
@ Li,000 Psay "Total de Clientes Ativos por Vendedor"
@ Li,051 Psay nTotal

DbSelectArea("TMP")
DbCloseArea()
DbSelectArea("SA1")

Li := Li + 4

// Conta e imprime o total de clientes abertos no mes
MSProcTXT("Clientes Abertos ...")
_sQuery := ""
_sQuery := "SELECT A1.A1_COD, "
_sQuery += "       A1.A1_NOME, "
_sQuery += "       A1.A1_END, "
_sQuery += "       A1.A1_MUN, "
_sQuery += "       A1.A1_VEND "
_sQuery += "  FROM "+RetSqlName("SA1")+" A1 "
_sQuery += " WHERE A1.D_E_L_E_T_ = '' "
_sQuery += " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
_sQuery += " AND A1.A1_DTCAD BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
_sQuery += " AND A1.A1_VEND BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
If ( mv_par03 == 1 )
	_sQuery += " AND A1.A1_POSFREG = 'S' "
ElseIf ( mv_par03 == 2 )
	_sQuery += " AND A1.A1_POSFREG = 'N' "
EndIf
If !empty(mv_par06)
	_sQuery += " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par06,1,8) + "' AND '" + substr(mv_par06,10,8) + "'"
	If !empty(mv_par07)
		_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
		If !empty(mv_par08)
			_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
		EndIf
	EndIf
	_sQuery += " ) "
EndIf
_sQuery += " ORDER BY A1.A1_NOME"
_sQuery := CHANGEQUERY(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),"TMP",.f.,.f.)

@ Li,000 Psay "Clientes abertos de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02)
Li := Li + 2
nQtdClientes := 0

Do While !eof()
	
	If Li >=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		_lcab := .T.
		@ li,00 psay replicate("*",132)
		li := li + 1
		@ Li,000 Psay "Clientes abertos de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02)
		Li := Li + 2
	EndIf
	
	@ Li,000 Psay TMP->A1_COD
	@ Li,009 Psay TMP->A1_NOME
	@ Li,051 Psay TMP->A1_MUN
	@ Li,067 Psay TMP->A1_VEND
	//@ Li,077 Psay TMP->A1_POTENCI
	Li := Li + 1
	nQtdClientes := nQtdClientes + 1
	DbSkip()
End

Li := Li + 2
@ Li,000 Psay "Total Clientes Abertos no Mes: " + alltrim(str(nQtdClientes))

DbSelectArea("TMP")
DbCloseArea()
DbSelectArea("SA1")

// Conta e imprime o total de clientes encerrados no mes
MSProcTXT("Clientes Encerrados ...")

If mv_par09 == 1	// calcula litragens
   
   _sQuery := ""
	_sQuery := "SELECT A1.A1_COD, "
	_sQuery += "       MAX(A1.A1_NOME) A1_NOME, "
	_sQuery += "       MAX(A1.A1_END) A1_END, "
	_sQuery += "       MAX(A1.A1_MOTCANC) A1_MOTCANC, "
	_sQuery += "       MAX(A1.A1_MUN) A1_MUN, "
	_sQuery += "       MAX(A1.A1_VEND) A1_VEND, "
	_sQuery += "       MAX(A1.A1_POTENCI) A1_POTENCI, "
	_sQuery += "       SUM(ZY_LITROS) LITROS, "
	_sQuery += "       SUM(ZY_VALOR) VALOR "
	_sQuery += "  FROM "+RetSqlName("SA1")+" A1 "
	_sQuery += " LEFT JOIN "+RetSqlName("SZY")+" ZY ON ZY.ZY_CLI = A1.A1_COD "
	_sQuery += "                                   AND ZY.D_E_L_E_T_ = '' "
	_sQuery += "                                   AND ZY.ZY_FILIAL = '" + xFilial("SZY") + "'"
	_sQuery += "                                   AND ZY.ZY_LOJA = A1.A1_LOJA "
	_sQuery += "                                   AND ZY.ZY_ANO BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' "
	_sQuery += " WHERE A1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1.A1_FILIAL = '" + xFilial("SA1") + "'"
	_sQuery += " AND A1.A1_DTCANC BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' "
	_sQuery += " AND A1.A1_VEND BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
	If !empty(mv_par06)
		_sQuery += " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par06,1,8) + "' AND '" + substr(mv_par06,10,8) + "'"
		If !empty(mv_par07)
			_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
			If !empty(mv_par08)
				_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
			EndIf
		EndIf
		_sQuery += " ) "
	EndIf
	_sQuery += " GROUP BY A1.A1_COD, A1.A1_LOJA"
	_sQuery += " ORDER BY A1.A1_COD, A1.A1_LOJA"
	
Else	// Nao calcula litragens
	_sQuery := ""
	_sQuery := "SELECT A1.A1_COD, "
	_sQuery += "       A1.A1_NOME, "
	_sQuery += "       A1.A1_END, "
	_sQuery += "       A1.A1_MUN, "
	_sQuery += "       A1.A1_VEND, "
	_sQuery += "       A1.A1_MOTCANC "
	_sQuery += "  FROM "+RetSqlName("SA1")+" A1 "
	_sQuery += " WHERE A1.D_E_L_E_T_ = '' "
	_sQuery += "   AND A1.A1_FILIAL    = '"+xFilial("SA1")+"'"
	_sQuery += "   AND A1.A1_DTCANC    BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"' "
	_sQuery += "   AND A1.A1_VEND      BETWEEN '"+mv_par04+"' AND '"+mv_par05+"' "
	If !empty(mv_par06)
		_sQuery += " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par06,1,8) + "' AND '" + substr(mv_par06,10,8) + "'"
		If !empty(mv_par07)
			_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
			If !empty(mv_par08)
				_sQuery += " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
			EndIf
		EndIf
		_sQuery += " ) "
	EndIf
	_sQuery += " ORDER BY A1.A1_COD, A1.A1_LOJA"
EndIf

_sQuery := CHANGEQUERY(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),"TMP",.f.,.f.)

li := li + 3
@ Li,000 Psay "Clientes encerrados de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02)
@ li,086 pSay "Litragem      Valor (Base " + mv_par10 + " a " + mv_par11 + ")"
Li := Li + 2
nQtdClientes := 0

Do While !eof()
	
	If Li >=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		_lcab := .T.
		@ li,00 psay replicate("*",132)
		li := li + 1
		@ Li,000 Psay "Clientes encerrados de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02)
		@ li,086 pSay "Litragem      Valor (Base " + mv_par10 + " a " + mv_par11 + ")"
		li := li + 2
	EndIf
	
	@ Li,000 Psay TMP->A1_COD
	@ Li,009 Psay TMP->A1_NOME
	@ Li,051 Psay TMP->A1_MUN
	@ Li,067 Psay TMP->A1_VEND
	//@ Li,077 Psay TMP->A1_POTENCI
	
	If mv_par09 == 1
		
		@ Li,085 Psay TMP->LITROS PICTURE('@E 99,999.99')
		@ Li,096 Psay TMP->VALOR  PICTURE('@E 99,999.99')
		@ Li,107 Psay Left(TMP->A1_MOTCANC,28)
		
	EndIf
	Li := Li + 1
	nQtdClientes := nQtdClientes + 1
	DbSkip()
End

DbSelectArea("TMP")
DbCloseArea()
DbSelectArea("SA1")

Li := Li + 2
@ Li,000 Psay "Total de Clientes Encerrados no mes: " + alltrim(str(nQtdClientes))

If ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Evandro Mugnol       ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()
local _aArea  := GetArea()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    PYME  GRPSXG
AADD(_aRegs,{cPerg,  "01", "Data de   ?                  ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})
AADD(_aRegs,{cPerg,  "02", "Data ate  ?                  ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})
AADD(_aRegs,{cPerg,  "03", "Posicao freguesia  ?         ", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",           "mv_par03", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})
AADD(_aRegs,{cPerg,  "04", "Do vendedor        ?         ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "S",   ""})
AADD(_aRegs,{cPerg,  "05", "Ate o vendedor     ?         ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "S",   ""})
AADD(_aRegs,{cPerg,  "06", "Intervalo cliente 1?         ", "",    "",    "mv_ch6", "C", 19, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "S",   ""})
AADD(_aRegs,{cPerg,  "07", "Intervalo cliente 2?         ", "",    "",    "mv_ch7", "C", 19, 0,  0,     "G", "",           "mv_par07", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "S",   ""})
AADD(_aRegs,{cPerg,  "08", "Intervalo cliente 3?         ", "",    "",    "mv_ch8", "C", 19, 0,  0,     "G", "",           "mv_par08", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "S",   ""})
AADD(_aRegs,{cPerg,  "09", "Calcular litragens ?         ", "",    "",    "mv_ch9", "N", 01, 0,  0,     "C", "",           "mv_par09", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})
AADD(_aRegs,{cPerg,  "10", "Ano litragem de    ?         ", "",    "",    "mv_cha", "C", 04, 0,  0,     "G", "",           "mv_par10", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})
AADD(_aRegs,{cPerg,  "11", "Ano litragem ate   ?         ", "",    "",    "mv_chb", "C", 04, 0,  0,     "G", "",           "mv_par11", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"Nota fiscal inicial.                    ", "                                        ", "                                        "}})
//AADD (_aHelps, {"02", {"Nota fiscal final.                      ", "                                        ", "                                        "}})
//AADD (_aHelps, {"03", {"Informe a série a ser considerada       ", "                                        ", "                                        "}})
//AADD (_aHelps, {"04", {"Qual o tipo de operação.                ", "                                        ", "                                        "}})
//AADD (_aHelps, {"05", {"Qual o tipo de visualização.            ", "                                        ", "                                        "}})
//AADD (_aHelps, {"06", {"Data da saída da nota fiscal.           ", "                                        ", "                                        "}})
//AADD (_aHelps, {"07", {"Hora da saída da nota fiscal.           ", "                                        ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
    If ! DbSeek (cPerg + _aRegs [_i, 2])
       RecLock("SX1", .T.)
    Else
       RecLock("SX1", .F.)
    Endif
    For _j := 1 to FCount ()
       // Campos CNT nao sao gravados para preservar conteudo anterior.
       If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
          FieldPut(_j, _aRegs [_i, _j])
       Endif
    Next
    MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
   if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
      reclock("SX1", .F.)
      dbdelete()
      msunlock()
   endif
   dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
   PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return
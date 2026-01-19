#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_FCT   ³ Autor ³ Jose Vergani          ³ Data ³18/01/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Faturamento por Cidade                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_FCT()

cString     := "SF2"
titulo      := "Faturamento por Cidade"
cDesc1      := "Este programa ira emitir relatorio gerencial do faturamento "
cDesc2      := "por cidade conforme os parametros estabelecidos.            "
cDesc3      := "Especifico para a distribuidora Divibom."
tamanho     := "M"
aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg       := Padr("MLFCIT",Len(SX1->X1_GRUPO))
nTipo       := 0
cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText       := " "
cbcont      := 0
cbtext      := space(10)
li          := 80
m_pag       :=1
nomeprog    :="MLFCIT"
wnrel       :="MLFCIT"
nLastKey    := 0

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
	Return
Endif

//----------------------------------
// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })


Return

//-----------------------
Static Function rptdetail()

titulo := "Faturamento por Cidade - "+dtoc(mv_par13) + " ate " + dtoc(mv_par14)

// ------------------------------------------------------------------------------------------------
// inicio da impressao
// ------------------------------------------------------------------------------------------------

//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "NOME DO CLIENTE                           CODIGO   POT   TABELA    VENDEDOR   COORDENADOR         LITROS            REAIS"
cabec2 := ""
//

_cCid := "###############"
_t01  := _t02 := _t03:= 0


// faturamento por cidade
_aArea    := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery := "SELECT SA1.A1_MUN, "
_sQuery += "       SA1.A1_NOME, "
_sQuery += "       SA1.A1_COD, "
_sQuery += "       SA1.A1_VEND, "
_sQuery += "       SA1.A1_COORDE, "
_sQuery += "       SA1.A1_TABELA, "
_sQuery += "       SZE.ZE_POPULA, "
_sQuery += "       SZE.ZE_DISTAN, "
_sQuery += "       (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS POTENCIAL, "
//_sQuery += "       SA1.A1_LITRAGA, "
//_sQuery += "       SA1.A1_LITRAGB "
_sQuery += "       SUM(SD2.D2_QTSEGUM) AS LITROS, "
_sQuery += "       SUM(SD2.D2_TOTAL) AS VALOR "
_sQuery += " FROM "+RetSqlName("SD2")+" SD2, "
_sQuery += "      "+RetSqlName("SB1")+" SB1, "
_sQuery += "      "+RetSqlName("SA1")+" SA1, "
_sQuery += "      "+RetSqlName("SF4")+" SF4, "
_sQuery += "      "+RetSqlName("SZE")+" SZE "
_sQuery += " WHERE SD2.D_E_L_E_T_ = '' "
_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SF4.D_E_L_E_T_ = '' "
_sQuery += "   AND SZE.D_E_L_E_T_ = '' "
_sQuery += "   AND SD2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
_sQuery += "   AND SB1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
_sQuery += "   AND SF4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
_sQuery += "   AND SZE.ZE_FILIAL  = '"+XFILIAL("SZE")+"' "
_sQuery += "   AND SD2.D2_COD     = SB1.B1_COD "
_sQuery += "   AND SD2.D2_CLIENTE = SA1.A1_COD "
_sQuery += "   AND SD2.D2_TES     = SF4.F4_CODIGO "
_sQuery += "   AND SF4.F4_CALCLIT = 'S' "
_sQuery += "   AND SD2.D2_QTDEDEV = 0 "
_sQuery += "   AND LEFT(SA1.A1_MUN,15) = LEFT(SZE.ZE_MUN,15) "
_sQuery += "   AND SA1.A1_MUN     BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
_sQuery += "   AND SA1.A1_TABELA  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
_sQuery += "   AND SA1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
_sQuery += "   AND SA1.A1_COORDE  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
_sQuery += "   AND SB1.B1_GRUPO   BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
//_sQuery += "   AND A1.A1_POTENCI BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
_sQuery += "   AND SD2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR13)+"' AND '"+DTOS(MV_PAR14)+"' "
if mv_par15 == 1
	_sQuery += "   AND SA1.A1_POSFREG = 'S' "
elseif mv_par15 == 2
	_sQuery += "   AND SA1.A1_POSFREG = 'N' "
endif
_sQuery += " GROUP BY SA1.A1_MUN, "
_sQuery += "          SA1.A1_NOME, "
_sQuery += "          SA1.A1_COD, "
_sQuery += "          SA1.A1_VEND, "
_sQuery += "          SA1.A1_COORDE, "
_sQuery += "          SA1.A1_TABELA, "
_sQuery += "          CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END, "
_sQuery += "          SZE.ZE_POPULA, "
_sQuery += "          SZE.ZE_DISTAN "
_sQuery += " ORDER BY SA1.A1_MUN, "
_sQuery += "          SA1.A1_NOME"
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
Do While !(cTmpAlias)->(EOF())
	
	IncProc("Calculando cidade:... "+left((cTmpAlias)->a1_mun , 30 )  )
	
	If li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	If _cCid <> (cTmpAlias)->a1_mun
		li++
		@ li, 000 psay "C I D A D E --> " + left((cTmpAlias)->a1_mun , 30 )
		@ li, 045 psay "DIST.: " + STR((cTmpAlias)->ze_distan, 8)
		@ li, 070 psay "POPU.: " + STR((cTmpAlias)->ze_popula, 8)
		@ li, 095 psay "PARAM: " + STR(mv_par16, 5 )
		@ li, 115 psay "DIVIS: " + STR((cTmpAlias)->ze_popula/mv_par16 , 5 )
		li++
		li++
		_cCid := (cTmpAlias)->a1_mun
	endif
	
	@ li, 000 psay left( (cTmpAlias)->a1_nome , 40 )
	@ li, 042 psay (cTmpAlias)->a1_cod
	@ li, 052 psay (cTmpAlias)->potencial
	@ li, 060 psay (cTmpAlias)->a1_tabela
	@ li, 070 psay (cTmpAlias)->a1_vend
	@ li, 083 psay (cTmpAlias)->a1_coorde
	@ li, 090 psay (cTmpAlias)->litros     picture "@E 999,999,999.99"
	@ li, 107 psay (cTmpAlias)->valor      picture "@E 999,999,999.99"
	li++
	
	//@ li, 090 psay cid -> litros     picture "@E 999,999,999.99"
	//@ li, 107 psay cid -> valor      picture "@E 999,999,999.99"
	//li++
	
	_t01 := _t01 + (cTmpAlias)->litros //(cTmpAlias)->a1_litraga
	_t02 := _t02 + (cTmpAlias)->valor //(cTmpAlias)->a1_litragb
	_t03 := _t03 + 1
	
	//dbselectarea("CID")
	(cTmpAlias)->(DbSkip())
	
	if _cCid <>(cTmpAlias)->a1_mun
		li++
		@ li, 010 psay "** Total ->"
		@ li, 059 psay "Clientes:"
		@ li, 070 psay _t03 picture "@E 99999"
		@ li, 090 psay _t01 picture "@E 999,999,999.99"
		@ li, 107 psay _t02 picture "@E 999,999,999.99"
		li++
		_t01:=_t02:=_t03:=0
	endif
	
enddo

roda(cbCont,cbText,Tamanho)

// Deleta e fecha os arquivos temporarios
//dbSelectArea("CID")
(cTmpAlias)->(dbCloseArea())
RestArea(_aArea)

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

RETURN

//Cria Perguntas no SX1
Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
AADD(_aRegs,{cPerg, "01", "Cidade de                    ?", "",    "",    "mv_ch1", "C", 35, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZE", ""})
AADD(_aRegs,{cPerg, "02", "Cidade ate                   ?", "",    "",    "mv_ch2", "C", 35, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZE", ""})
AADD(_aRegs,{cPerg, "03", "Tabela de                    ?", "",    "",    "mv_ch3", "C", 03, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "DA0", ""})
AADD(_aRegs,{cPerg, "04", "Tabela ate                   ?", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "DA0", ""})
AADD(_aRegs,{cPerg, "05", "Vendedor de                  ?", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "06", "Vendedor ate                 ?", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "07", "Coordenador de               ?", "",    "",    "mv_ch7", "C", 06, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "08", "Coordenador ate              ?", "",    "",    "mv_ch8", "C", 06, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "09", "Grupo de                     ?", "",    "",    "mv_ch9", "C", 04, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
AADD(_aRegs,{cPerg, "10", "Grupo ate                    ?", "",    "",    "mv_cha", "C", 04, 0,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
AADD(_aRegs,{cPerg, "11", "Potencial de                 ?", "",    "",    "mv_chb", "C", 01, 0,  0,     "G", "",   "mv_par11", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "12", "Potencial ate                ?", "",    "",    "mv_chc", "C", 01, 0,  0,     "G", "",   "mv_par12", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "13", "Emissao de                   ?", "",    "",    "mv_chd", "D", 08, 0,  0,     "G", "",   "mv_par13", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "14", "Emissao ate                  ?", "",    "",    "mv_che", "D", 08, 0,  0,     "G", "",   "mv_par14", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "15", "Clientes do tipo             ?", "",    "",    "mv_chf", "N", 01, 0,  0,     "C", "",   "mv_par15", "Ativos",     "",           "",           "",   "",   "Inativos",   "",           "",           "",   "",   "Ambos",         "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "16", "Divisor                      ?", "",    "",    "mv_chg", "N", 05, 0,  0,     "G", "",   "mv_par16", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})

_aHelps = {}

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
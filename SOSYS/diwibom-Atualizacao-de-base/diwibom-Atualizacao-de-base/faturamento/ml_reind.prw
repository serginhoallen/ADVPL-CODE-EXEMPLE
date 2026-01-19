#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_REIND ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jan/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de indenizacoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ML_REIND()

cPerg := Padr("REINDD",Len(SX1->X1_GRUPO))

ValidPerg()
Pergunte(cPerg,.F.)

lAbortPrint := .F.
lEnd    := .f.
aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
li      := 80
m_pag   := 1
cString	:= "SZB"
cDesc1	:= "Este programa tem como objetivo, demonstrar as"
cDesc2   := "indenizacoes."
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "ML_REIND"
wnrel	   := nomeprog
nLastKey := 0
titulo   := "Relatorio de Indenizacoes"
cCancel  := "***** CANCELADO PELO OPERADOR *****"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01              Vendedor de                           ³
//³ mv_par02              Vendedor ate                          ³
//³ mv_par03              Data                                  ³
//³ mv_par04              Data                                  ³
//³ mv_par05              Motivo de                             ³
//³ mv_par06              Motivo ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|| RptDetail() })

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_REIND  ºAutor  ³Microsiga           º Data ³  03/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()

cbcont:=0
cbtxt:= space(10)
li:=155
m_pag:=1

// inicio da impressao dos dados
_cInd    := "######"
_cVende  := "######"
_tQuantT := 0
_ntVend  := 0
_ntGera  := 0
_nGQtd   := 0

If mv_par07 == 1 //LAYOUT ANALITICO

//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := " Cliente    Nome do cliente                          Dt.Inden.                 Nt.Fiscal     Valor indenizado    Motivo   Qtd itens"
cabec2 := "            Produto                                  Quantidade                Vlr. Unitario             Vlr. Total                "

_aArea    := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SA3.A3_COD, "
_sQuery += "        SA3.A3_NOME, "
_sQuery += "		  SZB.ZB_CLIENTE, "
_sQuery += "		  SZB.ZB_LOJA, "
_sQuery += "		  SZB.ZB_NOMCLI, "
_sQuery += "		  SZB.ZB_DATA, "
_sQuery += "		  SZB.ZB_NOTA, "
_sQuery += "		  SZB.ZB_TOTAL, "
_sQuery += "		  SZB.ZB_MOTIND, "
_sQuery += "		  SZB.ZB_CODIGO, " 
_sQuery += "		  SZB.ZB_OBSERV, "
_sQuery += "		  SZC.ZC_PRODUTO, "
_sQuery += "        SZC.ZC_DESCRI, "
_sQuery += "		  SZC.ZC_QUANT, "
_sQuery += "		  SZC.ZC_VLRUNI, "
_sQuery += "		  SZC.ZC_TOTAL "
_sQuery += "   FROM " +RetSqlName("SA3") + " SA3, "
_sQuery += "        " +RetSqlName("SZB") + " SZB, "
_sQuery += "        " +RetSqlName("SZC") + " SZC, "
_sQuery += "		  " +RetSqlName("SA1") + " SA1 "
_sQuery += "  WHERE SA3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
_sQuery += "    AND SZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
_sQuery += "    AND SZC.ZC_FILIAL  = '"+XFILIAL("SZC")+"' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
_sQuery += "    AND SA3.D_E_L_E_T_ = '' "
_sQuery += "    AND SZB.D_E_L_E_T_ = '' "
_sQuery += "    AND SZC.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND SZC.ZC_CODIGO  = SZB.ZB_CODIGO "
_sQuery += "    AND SA1.A1_COD     = SZB.ZB_CLIENTE "
_sQuery += "    AND SA1.A1_LOJA    = SZB.ZB_LOJA "
_sQuery += "    AND SA1.A1_VEND    = SA3.A3_COD "
_sQuery += "    AND SA1.A1_VEND    BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SZC.ZC_PRODUTO BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
_sQuery += "    AND SZB.ZB_DATA    BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
_sQuery += "    AND SZB.ZB_MOTIND  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
_sQuery += " ORDER BY SA3.A3_COD, "
_sQuery += "          SZB.ZB_NOMCLI "
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
TCSetField(cTmpAlias,"ZB_DATA","D")
dbselectarea(cTmpAlias)
(cTmpAlias)->(dbgotop())
setregua(lastrec())

(cTmpAlias)->(DbGoTop())
While !(cTmpAlias)->(Eof())
	
	incregua()
	
	if li >= 60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	endif
	
	if _cVende <> (cTmpAlias)->a3_cod
		li++
		@ li, 001 psay "Vendedor: "+(cTmpAlias)->a3_cod + "-" +(cTmpAlias)->a3_nome
		li++
		_cVende := (cTmpAlias)->a3_cod
	endif
	
	If _cInd <> (cTmpAlias)->zb_codigo
		
		@ li, 001 psay ALLTRIM((cTmpAlias)->zb_cliente) + "-" + (cTmpAlias)->zb_loja   picture "@!"
		@ li, 011 psay (cTmpAlias)->zb_nomcli                           picture "@!"
		@ li, 052 psay (cTmpAlias)->zb_data                             picture "99/99/99"
		@ li, 065 psay (cTmpAlias)->zb_data                             picture "99/99/99"
		@ li, 080 psay (cTmpAlias)->zb_nota                             picture "@!"
		@ li, 095 psay (cTmpAlias)->zb_total                            picture "@E 999,999.99"
		@ li, 112 psay (cTmpAlias)->zb_motind                           picture "@!"
		_tQuant := 0
	   _cInd   := (cTmpAlias)->zb_codigo
	EndIf
	
	//ANALITICO IMPRIME OS PRODUTOS CONFORME OS PARAMETROS SELECIONADOS
	If _cInd == (cTmpAlias)->zb_codigo
	   li++
	   @ li, 011 psay ALLTRIM((cTmpAlias)->zc_produto)+"-"+ALLTRIM((cTmpAlias)->zc_descri)
	   @ li, 060 psay (cTmpAlias)->zc_quant  picture "@E 999"
	   @ li, 082 psay (cTmpAlias)->zc_vlruni picture "@E 999,999.99"
	   @ li, 105 psay (cTmpAlias)->zc_total  picture "@E 999,999.99"
	   _tQuantT += (cTmpAlias)->zc_quant
	   li++
	   @ li, 000 psay ALLTRIM(UPPER((cTmpAlias)->zb_observ))
	EndIf
	
	li++
	_nTVend += (cTmpAlias)->zb_total
	_nTGera += (cTmpAlias)->zb_total
	_nGQtd  += _tQuant
	
	
	(cTmpAlias)->(DbSkip())
	
	if _cVende <> (cTmpAlias)->a3_cod
		li++
		@ li, 045 psay "Total ->"
		@ li, 060 psay _tQuantT picture "@E 999"
		@ li, 095 psay _nTVend  picture "999,999.99"
		_nTVend  := 0
		_tQuantT := 0
		if ! (cTmpAlias)->(eof())
			li:=80
		endif
	endif
	
enddo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

Else //LAYOUT SINTETICO

//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := " Cliente    Nome do cliente                          Dt.Inden.                 Nt.Fiscal     Valor indenizado    Motivo   Qtd itens"
cabec2 := ""

_aArea    := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT A3.A3_COD, "
_sQuery += "        A3.A3_NOME, "
_sQuery += "		  ZB.ZB_CLIENTE, "
_sQuery += "		  ZB.ZB_LOJA, "
_sQuery += "		  ZB.ZB_NOMCLI, "
_sQuery += "		  ZB.ZB_DATA, "
_sQuery += "		  ZB.ZB_NOTA, "
_sQuery += "		  ZB.ZB_TOTAL, "
_sQuery += "		  ZB.ZB_MOTIND, "
_sQuery += "		  ZB.ZB_CODIGO "
_sQuery += "   FROM " +RetSqlName("SA3") + " A3, "
_sQuery += "        " +RetSqlName("SZB") + " ZB, "
_sQuery += "		  " +RetSqlName("SA1") + " A1 "
_sQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
_sQuery += "    AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND ZB.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.A1_COD     = ZB.ZB_CLIENTE "
_sQuery += "    AND A1.A1_LOJA    = ZB.ZB_LOJA "
_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
_sQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
_sQuery += "    AND ZB.ZB_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
_sQuery += "    AND ZB.ZB_MOTIND BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
_sQuery += " ORDER BY A3.A3_COD, "
_sQuery += "          ZB.ZB_NOMCLI "
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
TCSetField(cTmpAlias,"ZB_DATA","D")
dbselectarea(cTmpAlias)
(cTmpAlias)->(dbgotop())
setregua(lastrec())

(cTmpAlias)->(DbGoTop())
While !(cTmpAlias)->(Eof())
	
	incregua()
	
	if li >= 60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	endif
	
	if _cVende <> (cTmpAlias)->a3_cod
		li++
		@ li, 001 psay "Vendedor: "+alltrim((cTmpAlias)->a3_cod) + " - " +ALLTRIM((cTmpAlias)->a3_nome)
		li++
		_cVende := (cTmpAlias)->a3_cod
	endif
	
	@ li, 001 psay (cTmpAlias)->zb_cliente + "-" + (cTmpAlias)->zb_loja   picture "@!"
	@ li, 011 psay (cTmpAlias)->zb_nomcli                           picture "@!"
	@ li, 052 psay (cTmpAlias)->zb_data                             picture "99/99/99"
	@ li, 065 psay (cTmpAlias)->zb_data                             picture "99/99/99"
	@ li, 080 psay (cTmpAlias)->zb_nota                             picture "@!"
	@ li, 095 psay (cTmpAlias)->zb_total                            picture "@E 999,999.99"
	@ li, 112 psay (cTmpAlias)->zb_motind                           picture "@!"
	
	_tQuant := 0
   _aAreaTmp := GetArea()
   cTmpAlia2 := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT SUM(SZC.ZC_QUANT) QUANT "
   _sQuery += "   FROM "+RetSQLName("SZC")+ " SZC "
   _sQuery += "  WHERE SZC.D_E_L_E_T_ = '' "
   _sQuery += "    AND SZC.ZC_FILIAL  = '"+xFilial("SZC")+"' "
   _sQuery += "    AND SZC.ZC_CODIGO  = '"+(cTmpAlias)->ZB_CODIGO+"'"
   DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlia2,.F.,.F.)
	While !(cTmpAlia2)->(Eof())
	   _tQuant := (cTmpAlia2)->quant
	   (cTmpAlia2)->(DbSkip())
	EndDo
	(cTmpAlia2)->(DbCloseArea())
	RestArea(_aAreaTmp)
	
	@ li, 120 psay _tQuant  picture "99999"
	
	li++
	_nTVend += (cTmpAlias)->zb_total
	_nTGera += (cTmpAlias)->zb_total
	_nGQtd  += _tQuant
	
	
	(cTmpAlias)->(DbSkip())
	
	if _cVende <> (cTmpAlias)->a3_cod
		li++
		@ li, 065 psay "Total ->"
		@ li, 095 psay _nTVend  picture "999,999.99"
		_nTVend := 0
		if ! (cTmpAlias)->(eof())
			li:=80
		endif
	endif
	
enddo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

EndIf

li++
li++
@ li, 065 psay "Total geral ->"
@ li, 095 psay _nTGera  picture "999,999.99"
//@ li, 120 psay _nGQtd   picture "99999"


if ( li != 80 )
	roda(cbcont,cbtxt,tamanho)
endif

if ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
endif

ms_flush()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function ValidPerg ()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
AADD(_aRegs,{cPerg, "01", "Vendedor de                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "02", "Vendedor ate                 ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
AADD(_aRegs,{cPerg, "03", "Data                         ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "04", "Data                         ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "05", "Motivo Indeniz De            ?", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZ4", ""})
AADD(_aRegs,{cPerg, "06", "Motivo Indeniz Ate           ?", "",    "",    "mv_ch6", "C", 03, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZ4", ""})
AADD(_aRegs,{cPerg, "07", "Tipo do Relatorio            ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",   "mv_par07", "Analitico",  "",           "",           "",   "",   "Sintetico",  "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
AADD(_aRegs,{cPerg, "08", "Produto Indenizado De        ?", "",    "",    "mv_ch8", "C", 15, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
AADD(_aRegs,{cPerg, "09", "Produto Indenizado Ate       ?", "",    "",    "mv_ch9", "C", 15, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

restarea(_aArea)

Return
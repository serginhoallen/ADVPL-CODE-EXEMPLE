#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ WBREST01  ³ Autor ³ Valmor Marchi         ³ Data ³ 16.07.21³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Saldo Em Estoque (Cópia do KEST002 da Diwibom)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para WB Congelados                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Grupo de Perguntas no SX1 : WBREST01 º
//ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹
//º  mv_par01 : Grupo Inicial          º
//º  mv_par02 : Grupo Final            º
//º  mv_par03 : Produto Inicial        º
//º  mv_par04 : Produto Final          º
//º  mv_par05 : Imp.Saldo Positivo S/N º
//º  mv_par06 : Tipo de Produto        º
//º             1 - Ativos             º
//º             2 - Nao Ativos         º
//º             3 - Todos              º
//º  mv_par07 : Almoxarifado  de       º
//º  mv_par08 : Almoxarifado ate       º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

User Function WBREST01()

Local nLin         := 80

cbcont   := 0
li       := 80
m_pag    := 01
tamanho  := "M"
cString  := "SB2"
cPerg    := Padr("WBREST01",Len(SX1->X1_GRUPO))
cbtxt    := space(10)
wnrel    := "WBREST01"
nomeprog := wnrel
titulo   := "Saldo em Estoque"
cDesc1   := "Relacao de Saldo em Estoque em Caixas e Unidades"
cDesc2   := "Especifico WB Congelados"
cDesc3   := ""
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

//	     	              1         2         3			4			 5			  6			7			 8			  9			10			 11		  12
//           0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
cabec1   := "                                                                                  .................Saldo............."
cabec2   := "Produto.............................................................. Qtde/Caixa  Caixas... Avulsos..... Unidades...."
wnrel    :=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
    Set Filter To
    Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
    Set Filter To
    Return
Endif

nTipo := If(aReturn[4]==1,15,18)

_sQuery := ""
_sQuery += " SELECT B1.B1_COD, "
_sQuery += "          B1.B1_GRUPO, "
_sQuery += "          B1.B1_SUBGPO, "
_sQuery += "          B1.B1_DESC, "
_sQuery += "          B1.B1_UM, "
_sQuery += "          B1.B1_QTDPL, "
_sQuery += "          B1.B1_QE, "
_sQuery += "          B2.B2_QATU AS QUANT, "
_sQuery += "          BM.BM_DESC, "
_sQuery += "          B2.B2_LOCAL AS ALX,"
//_sQuery += "          B2.B2_QATU * (CASE B1.B1_CONV  WHEN 0 THEN 1 ELSE B1.B1_CONV end)  AS LITROS,"
_sQuery += "          B2.B2_QATU / (CASE B1.B1_QTDPL WHEN 0 THEN 1 ELSE B1.B1_QTDPL end) AS PALETS"
_sQuery += "   FROM "+RetSqlName("SB1")+" B1 ,"
_sQuery += "        "+RetSqlName("SB2")+" B2 ,
_sQuery += "        "+RetSqlName("SBM")+" BM "
_sQuery += "  WHERE B1.D_E_L_E_T_ = '' "
_sQuery += "    AND B2.D_E_L_E_T_ = '' "
_sQuery += "    AND BM.D_E_L_E_T_ = '' "
_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
_sQuery += "    AND B2.B2_FILIAL  = '"+XFILIAL("SB2")+"' "
_sQuery += "    AND BM.BM_FILIAL  = '"+XFILIAL("SBM")+"' "
_sQuery += "    AND B1.B1_GRUPO   = BM.BM_GRUPO"
_sQuery += "    AND B2.B2_COD     = B1.B1_COD"
_sQuery += "    AND ( (B1.B1_GRUPO   BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
_sQuery += "    AND B1.B1_COD     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
_sQuery += "    AND B2.B2_LOCAL   BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' )""
_sQuery += "      OR ( B1.B1_COD   ='15' AND B2.B2_LOCAL   ='06' ))"
If ( mv_par06 == 1 )
   _sQuery += "    AND B1.B1_ATIVO = 'S' "
EndIf
If ( mv_par06 == 2 )
	_sQuery += "    AND B1.B1_ATIVO = 'N' "
EndIf
If mv_par05 == 1
	_sQuery += "    AND B2.B2_QATU > 0 "
Endif
/*If !Empty(mv_par09) .And. !Empty(mv_par10) //Filtro por Fornecedor
	_sQuery += " "
Endif
*/
_sQuery += " ORDER BY B1.B1_GRUPO, "
_sQuery += "          B1.B1_SUBGPO, "
_sQuery += "          B1.B1_DESC "
TCQuery _sQuery NEW ALIAS "TMP"

ProcRegua(reccount())

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//Funcao de Impressao
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

DbSelectArea("TMP")
DbGoTop()

xChv := ""

xCxQtd := xAvQtd := xUnQtd :=	0
xTQtd := xTLts := xTPal :=	0

While !EOF()

	IncProc()
	
	If Li>70
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	If xChv <> B1_GRUPO
		@ li,000 Psay "Grupo: "+B1_GRUPO+" - "+BM_DESC
		xChv := B1_GRUPO
		li := li + 1
	Endif

	@ li,000 Psay LEFT(B1_COD+" "+B1_DESC,70)
	//@ li,051 Psay Alltrim(B1_UM)+"/"+strzero(B1_QTDPL,4)
	@ li,070 Psay Alltrim(B1_UM)+"/"+strzero(B1_QE,4)
	
	//@ li,062 Psay QUANT  Picture "@E 9999,999.99"
	_nQtdeCaixas := Int(QUANT/Iif(B1_QE = 0,1,B1_QE))
	@ li,078 Psay _nQtdeCaixas  Picture "@E 9999,999.99"

 /*  if B1_GRUPO == "0004"
   	@ li,074 Psay 0.00   Picture "@E 9999,999.99"
   else      
   	@ li,074 Psay LITROS Picture "@E 9999,999.99"
   endif 	
*/
	_nQtdeAvulsa :=  Mod(QUANT,Iif(B1_QE = 0,1,B1_QE))
	@ li,092 Psay _nQtdeAvulsa Picture "@E 9999,999.99"

	/*
   if B1_QTDPL == 0
   
	   @ li,086 Psay 0.00 Picture "@E 9999,999.99"
   	xSPal := xSPal + 0

   else
   
	   @ li,086 Psay NoRound(PALETS,2) Picture "@E 9999,999.99"
   	xSPal := xSPal + PALETS

	endif
	*/

	//@ li,086 Psay QUANT Picture "@E 9999,999.99"
	@ li,105 Psay QUANT Picture "@E 9999,999.99"
	
	
	xCxQtd := xCxQtd + _nQtdeCaixas
	xAvQtd := xAvQtd + _nQtdeAvulsa
	xUnQtd := xUnQtd + QUANT
/*	if b1_grupo <> "0004"
   	xSLts := xSLts + LITROS
   endif 	
*/
	li := li + 1
	dbskip()
	
	If xChv <> B1_GRUPO
		/*
		@ li,000 Psay "Total do Grupo "+xChv
		@ li,061 Psay xSQtd Picture "@E 9,999,999.99"
		@ li,073 Psay xSLts Picture "@E 9,999,999.99"
		@ li,085 Psay xSPal Picture "@E 9,999,999.99"
		li := li + 2
		*/

		@ li,000 Psay "Total do Grupo "+xChv
		@ li,078 Psay xCxQtd Picture "@E 9,999,999.99"
		@ li,092 Psay xAvQtd Picture "@E 9,999,999.99"
		@ li,105 Psay xUnQtd Picture "@E 9,999,999.99"
		li := li + 2

		xTQtd := xTQtd + xCxQtd		
	   xTLts := xTLts + xAvQtd
		xTPal :=	xTPal + xUnQtd
		
		xCxQtd := xAvQtd := xUnQtd :=	0
	Endif

EndDo

li := li+1                                        

If Li>=70
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
Endif

/*
@ Li,000 Psay "Total Geral"                    
@ li,061 Psay xTQtd Picture "@E 9999,999.99"
@ li,073 Psay xTLts Picture "@E 9999,999.99"
@ li,085 Psay xTPal Picture "@E 9999,999.99"
*/

@ Li,000 Psay "Total Geral"                    
@ li,079 Psay xTQtd Picture "@E 9999,999.99"
@ li,093 Psay xTLts Picture "@E 9999,999.99"
@ li,106 Psay xTPal Picture "@E 9999,999.99"

dbSelectArea("TMP")
dbCloseArea("TMP")

If ( Li != 80 )
	roda(cbcont,cbtxt,tamanho)
EndIf

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return

//Cria Perguntas no SX1
static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
	AADD(_aRegs,{cPerg, "01", "Grupo inicial                ?", "",    "",    "mv_ch1", "C", 04, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
	AADD(_aRegs,{cPerg, "02", "Grupo final                  ?", "",    "",    "mv_ch2", "C", 04, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
	AADD(_aRegs,{cPerg, "03", "Produto inicial              ?", "",    "",    "mv_ch3", "C", 15, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
	AADD(_aRegs,{cPerg, "04", "Produto final                ?", "",    "",    "mv_ch4", "C", 15, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
	AADD(_aRegs,{cPerg, "05", "Imp.Saldo positivo           ?", "",    "",    "mv_ch5", "N", 01, 0,  0,     "C", "",   "mv_par05", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "06", "Tipo de produto              ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Ativo",      "",           "",           "",   "",   "Inativo",    "",           "",           "",   "",   "Todos",         "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "07", "Almoxarifado  de             ?", "",    "",    "mv_ch7", "C", 02, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "08", "Almoxarifado ate             ?", "",    "",    "mv_ch8", "C", 02, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
   //AADD(_aRegs,{cPerg, "09", "Fornecedor inicial           ?", "",    "",    "mv_ch9", "C", 15, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA2", ""})
	//AADD(_aRegs,{cPerg, "10", "Fornecedor final             ?", "",    "",    "mv_ch10","C", 15, 0,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA2", ""})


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

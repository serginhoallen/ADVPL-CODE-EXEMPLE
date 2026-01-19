#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_CTBES ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio para contabilizacao dos estoques                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ML_CTBES()

cPerg := Padr("RCTBES",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

cString  :="SB1"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir o relatorio")
cDesc2   := OemToAnsi("dos produtos em estoque para contabilizacao ")
cDesc3   := ""
tamanho  :="M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog :="ML_CTBES"
nLastKey := 0
li       := 80
m_pag    := 1


//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro        ³
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Produto  De                      ³
//³ mv_par02  Produto Ate                      ³
//³ mv_par03  Data Fechamento do estoque       ³
//³ mv_par04  Almoxarifado de                  ³
//³ mv_par05  Almoxarifado ate                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg   := Padr("RCTBES",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte("RCTBES",.t.)

titulo  := "Contabilizacao dos estoques"
cCancel := "***** CANCELADO PELO OPERADOR *****"
wnrel   := "ML_CTBES"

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

cCabec1 := "Data do fechamento dos estoques "+dtoc(mv_par03)
cCabec2 := "PRODUTO    DESCRICAO                                SLD ATUAL      CUSTO UNIT.    VLR FINANC    BASE TRIBUT       ALMOX "
//                    1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//          01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//          X-------------X  X-------------------------X   XXX,XXX.XX         X,XXX,XXX.XX        X,XXX,XXX.XX
                                   

_sQuery := " SELECT DISTINCT(B9_DATA) as DATA FROM SB9010 WHERE B9_DATA = '" + DTOS(mv_par03) + "' "
TCQuery _sQuery NEW ALIAS "_B9"     

If Empty(_B9->DATA )
	lFechamento := .F.
Else	
	lFechamento := .T.
Endif


dbSelectArea("_B9")
dbCloseArea()




     
If lFechamento

_sQuery := ""
_sQuery := " SELECT SB1.B1_COD,"
_sQuery += "        SB1.B1_GRUPO, "
_sQuery += "        SB1.B1_DESC, "
_sQuery += "        SB1.B1_VLR_ICM, "
_sQuery += "        SB1.B1_IPI, "
_sQuery += "        SB1.B1_VLR_IPI, "
_sQuery += "        SB9.B9_LOCAL AS ALMOX, "
_sQuery += "        SB9.B9_QINI AS QUANT, "
_sQuery += "        SB9.B9_CM1 as CUSTOM, "
_sQuery += "        ((SB1.B1_UPRC+SB1.B1_VLR_IPI) * SB9.B9_QINI) AS VALORCP, "
_sQuery += "        (SB9.B9_QINI * SB1.B1_VLR_ICM) AS BASE "
_sQuery += "   FROM "+RetSqlName("SB1")+" SB1 ,"
_sQuery += "        "+RetSqlName("SB9")+" SB9 "
_sQuery += "  WHERE SB1.D_E_L_E_T_ = '' "
_sQuery += "    AND SB9.D_E_L_E_T_ = '' "
_sQuery += "    AND SB1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
_sQuery += "    AND SB9.B9_FILIAL  = '"+XFILIAL("SB9")+"' "
_sQuery += "    AND SB9.B9_COD     = SB1.B1_COD"
_sQuery += "    AND SB1.B1_COD     BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
_sQuery += "    AND SB9.B9_DATA    = '"+DTOS(mv_par03)+"' "
_sQuery += "    AND SB9.B9_LOCAL   BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
_sQuery += "    AND SB9.B9_QINI > 0 "
_sQuery += "    AND SB1.B1_TIPO = 'PA' "
_sQuery += " ORDER BY SB9.B9_LOCAL, "
_sQuery += "          SB1.B1_COD, "
_sQuery += "          SB1.B1_DESC "


Else    

MsgAlert("Não foi localizado fechamento para a data, serão utilizados valores do recálculo do custo médio")

_sQuery := ""
_sQuery := " SELECT SB1.B1_COD,"
_sQuery += "        SB1.B1_GRUPO, "
_sQuery += "        SB1.B1_DESC, "
_sQuery += "        SB1.B1_VLR_ICM, "
_sQuery += "        SB1.B1_IPI, "
_sQuery += "        SB1.B1_VLR_IPI, "
_sQuery += "        SB2.B2_LOCAL AS ALMOX, "
_sQuery += "        SB2.B2_QFIM AS QUANT, "
_sQuery += "        Round(SB2.B2_VFIM1/SB2.B2_QFIM,4) as CUSTOM, "
_sQuery += "        ((SB1.B1_UPRC+SB1.B1_VLR_IPI) * SB2.B2_QFIM) AS VALORCP, "
_sQuery += "        (SB2.B2_QFIM * SB1.B1_VLR_ICM) AS BASE "
_sQuery += "   FROM "+RetSqlName("SB1")+" SB1 ,"
_sQuery += "        "+RetSqlName("SB2")+" SB2 "
_sQuery += "  WHERE SB1.D_E_L_E_T_ = '' "
_sQuery += "    AND SB2.D_E_L_E_T_ = '' "
_sQuery += "    AND SB1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
_sQuery += "    AND SB2.B2_FILIAL  = '"+XFILIAL("SB2")+"' "
_sQuery += "    AND SB2.B2_COD     = SB1.B1_COD"
_sQuery += "    AND SB1.B1_COD     BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
_sQuery += "    AND SB2.B2_LOCAL   BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
_sQuery += "    AND SB2.B2_QFIM > 0 "
_sQuery += "    AND SB1.B1_TIPO = 'PA' "
_sQuery += " ORDER BY SB2.B2_LOCAL, "
_sQuery += "          SB1.B1_COD, "
_sQuery += "          SB1.B1_DESC "

Endif



_sQuery := CHANGEQUERY(_sQuery)
TCQuery _sQuery NEW ALIAS "TMP"

ProcRegua(reccount())
Processa( { ||_Relato() } )

Set Device To Screen

dbSelectArea("TMP")
dbCloseArea()

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return



//*******************************************
//Funcao _Relato - Impressao do Relatorio
//*******************************************
Static Function _Relato()

DbSelectArea("TMP")
_tQuant  := 0
_tCustto := 0
_tBase   := 0
_cAlmox := "##"
_cVez   := 1

do while !eof()
	_xALMOX   := ALMOX
	_xQUANT   := QUANT
	//_xVALOR   := VALOR
	//_xIPI     := B1_IPI
	//_xVLR_IPI := B1_VLR_IPI
	_xCOD     := B1_COD
	_xDESC    := B1_DESC
	_xBASE    := BASE
	_xSUBTOT  := CUSTOM
	
	if _cAlmox <> _xALMOX
		if _cVez == 2
			li++
			@ li, 011 PSAY "Total geral -->"
			@ li, 051 PSAY _tQuant             PICTURE "@E 999,999.99"
			@ li, 080 PSAY _tCustto            PICTURE "@E 9,999,999.99"
			//@ li, 096 PSAY _tBase              PICTURE "@E 9,999,999.99"
		endif
		_cAlmox  := _xALMOX
		_tQuant  := 0
		_tCustto := 0
		_tBase   := 0
		li:=61
		_cVez:=2
	endif
	
	IncProc()
	
	If ( li > 60 )
		li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho)
		li++
	Endif
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial()+_xCOD)
	If !Found()
		MsgInfo("Nao localizado o Produto: " +_xCOD,"Atencao!!!")
	Endif
	@ li, 001 PSAY left(_xCOD,9)      PICTURE "@!"
	@ li, 011 PSAY left(_xDESC,35)    PICTURE "@!"
	// Calculo Custo Unitario
	//_xVAR1 := ((SB1->B1_UPRC    * 12) / 100)
	//_xVAR2 := ((SB1->B1_VLR_ICM * 17) / 100)
	//_xVAR3 := _xVAR2 - _xVAR1
	// Se for IPI Pautado
	//If _xVLR_IPI > 0
	  //	_xVAR4 := _xVLR_IPI
	//Else
	  //	_xVAR4 := ((SB1->B1_UPRC * _xIPI) / 100)
  //	Endif
	//_xSUBTOT := SB1->B1_UPRC + _xVAR4
	//MsgAlert(_xSUBTOT)  
	//_xVAR5 := round(_xSUBTOT * 1.0925 , 2 ) - _xSUBTOT
  //	MsgAlert(_xVAR5)
	_xCUSTUN := _xSUBTOT 
	//MsgAlert(_xCUSTUN)
   //_xCUSTUN := round(_xSUBTOT * 1.0925 , 2 ) - _xSUBTOT
  	//_xCUSTUN := round((_xSUBTOT + _xVAR3) * 0.9075 , 2 )
  	 _xCUSTTO := (_xQUANT * _xCUSTUN)
	@ li, 051 PSAY _xQUANT             PICTURE "@E 999,999.99"
	@ li, 067 PSAY _xCUSTUN            PICTURE "@E 9,999,999.99"
	@ li, 080 PSAY _xCUSTTO            PICTURE "@E 9,999,999.99"
	@ li, 096 PSAY _xBASE              PICTURE "@E 9,999,999.99"
	@ li, 117 PSAY _xALMOX             PICTURE "@!"
	_tQuant  := _tQuant  + _xQUANT
	_tCustto := _tCustto + _xCUSTTO
	_tBase   := _tBase   + _xBASE
	li++
	dbselectarea("TMP")
	dbskip()
enddo

li++
@ li, 011 PSAY "Total geral -->"
@ li, 051 PSAY _tQuant             PICTURE "@E 999,999.99"
@ li, 080 PSAY _tCustto            PICTURE "@E 9,999,999.99"
//@ li, 096 PSAY _tBase              PICTURE "@E 9,999,999.99"
li++

@ li,001 PSAY "."

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ TOTVS Development    ³ Data ³00/00/0000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05   F3     PYME   GRPSXG
AADD(_aRegs,{cPerg, "01", "Produto De         ?          ", "",    "",    "mv_ch1", "C", 15, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SB1",  "",    ""})
AADD(_aRegs,{cPerg, "02", "Produto Ate        ?          ", "",    "",    "mv_ch2", "C", 15, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SB1",  "",    ""})
AADD(_aRegs,{cPerg, "03", "Data Fechamento    ?          ", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "04", "Almoxarifado De    ?          ", "",    "",    "mv_ch4", "C", 02, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "05", "Almoxarifado Ate   ?          ", "",    "",    "mv_ch5", "C", 02, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Intervalo de Produtos Inicial.          ", "                                        ", "                                        "}})
AADD (_aHelps, {"02", {"Intervalo de Produtos Final.            ", "                                        ", "                                        "}})
AADD (_aHelps, {"03", {"Data do Fechamento dos Estoques.        ", "                                        ", "                                        "}})
AADD (_aHelps, {"04", {"Intervalo de Almoxarifados Inicial.     ", "                                        ", "                                        "}})
AADD (_aHelps, {"05", {"Intervalo de Almoxarifados Final.       ", "                                        ", "                                        "}})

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
	MsUnlock("SX1")
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock("SX1")
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return
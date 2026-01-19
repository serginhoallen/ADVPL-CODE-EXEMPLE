#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CREDSUL  ³ Autor ³ Evandro Mugnol        ³ Data ³ 29.09.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Titulos Vencidos p/ Vendedor                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom Ltda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Credsul()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CbTxt    := ""
CbCont   := ""
wnrel    := ""
nOrdem   := ""
tamanho  := "M"
limite   := 132
titulo   := "Titulos Vencidos p/ Vendedor"
cDesc1   := "Este programa ira emitir a relacao de titulos vencidos do contas a receber"
cDesc2   := "por vendedor."
cDesc3   := ""
cString  := "SE1"
nTipo    := 18
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
nomeprog := "CREDSUL"
aLinha   := {}
nLastKey := 0
wnrel    := nomeprog
cPerg    := Padr("KD1605",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do cliente                            ³
//³ mv_par02              Ate o cliente                         ³
//³ mv_par03              Da loja                               ³
//³ mv_par04              Ate a loja                            ³
//³ mv_par05              Do vendedor                           ³
//³ mv_par06              Ate o vendedor                        ³
//³ mv_par07              Do vencimento                         ³
//³ mv_par08              Ate o vencimento                      ³
//³ mv_par09              Do tipo                               ³
//³ mv_par10              Ate o tipo                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := SetPrint(cString,wnrel,cperg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,"",,,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RptDetail() })

Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao RptDetail                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()
Local cAliasTmp := GetNextAlias()
cbcont := 0
m_pag  := 1
li     := 80
cbtxt  := space(10)

//        10        20        30        40        50        60        70        80        90       100       110       120       130
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
cabec1 := "C L I E N T E                                   NUMERO       TP       DATA       DATA          VALOR   DIAS  JUROS  VALOR      TOTAL"
cabec2 := "                                NUMERO BANCARIO TITULO             EMISSAO     VENCTO         TITULO ATRASO AO DIA  JUROS  A RECEBER"

_sQuery := ""
_sQuery := " SELECT SE1.E1_NUMBCO, "
_sQuery += "        SE1.E1_VEND1, "
_sQuery += "        SE1.E1_CLIENTE, "
_sQuery += "        SE1.E1_LOJA, "
_sQuery += "        SE1.E1_NUM, "
_sQuery += "        SE1.E1_PARCELA, "
_sQuery += "        SE1.E1_TIPO, "
_sQuery += "        SE1.E1_EMISSAO, "
_sQuery += "        SE1.E1_VENCREA,"
_sQuery += "        SE1.E1_SALDO, "
_sQuery += "        SE1.E1_VALJUR, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA3.A3_NOME, "
_sQuery += "        SA1.A1_MUN, "
_sQuery += "        SA1.A1_END, "
_sQuery += "        SA1.A1_CEP,
_sQuery += "        SA1.A1_CGC, "
_sQuery += "        SA1.A1_TEL, "
_sQuery += "        SA1.A1_INSCR, "
_sQuery += "        SA1.A1_BAIRRO, "
_sQuery += "        SA1.A1_CONTATO "
_sQuery += " FROM "+RetSqlName("SE1")+" SE1 (NOLOCK), "
_sQuery += "      "+RetSqlName("SA1")+" SA1 (NOLOCK), "
_sQuery += "      "+RetSqlName("SA3")+" SA3 (NOLOCK) "
_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA3.D_E_L_E_T_ = '' "
_sQuery += "   AND SE1.E1_FILIAL  = '"+xFilial("SE1")+"' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"' "
_sQuery += "   AND SE1.E1_CLIENTE = SA1.A1_COD "
_sQuery += "   AND SE1.E1_LOJA    = SA1.A1_LOJA "
_sQuery += "   AND SE1.E1_VEND1   = SA3.A3_COD "
_sQuery += "   AND SE1.E1_SALDO   > 0 "
_sQuery += "   AND SE1.E1_CLIENTE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "   AND SE1.E1_LOJA    BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += "   AND SE1.E1_VEND1   BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
_sQuery += "   AND SE1.E1_VENCREA BETWEEN '"+dtos(mv_par07)+"' AND '"+dtos(mv_par08)+"' "
_sQuery += "   AND SE1.E1_TIPO    BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
_sQuery += " ORDER BY SE1.E1_VEND1, "
_sQuery += "          SE1.E1_VENCREA,"
_sQuery += "          SE1.E1_TIPO, "
_sQuery += "          SE1.E1_NUM "

_sQuery := changequery(_sQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp,.F.,.F.)
TCSETFIELD(cAliasTmp, "E1_EMISSAO", "D")
TCSETFIELD(cAliasTmp, "E1_VENCREA", "D")

_xGerTit := 0
_xGerVal := 0
_xGerJur := 0
_xGerRec := 0
cCliente :="-"

SetRegua((cAliasTmp)->(LastRec()))
(cAliasTmp)->(DbGoTop())

Do While !(cAliasTmp)->(Eof())
	
	Titulo   := "TITULOS VENCIDOS - VENDEDOR: "+ALLTRIM((cAliasTmp)->E1_VEND1)+"-"+AllTrim((cAliasTmp)->A3_NOME)+" - ENTRE:"+Dtoc(mv_par07)+" E:"+Dtoc(mv_par08)
	cVend    := (cAliasTmp)->E1_VEND1
	_xTotTit := 0
	_xTotVal := 0
	_xTotJur := 0
	_xTotRec := 0
	Do While (cAliasTmp)->E1_VEND1 == cVend .And. !(cAliasTmp)->(Eof())
		
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		
		Do While (cAliasTmp)->E1_VEND1 == cVend .And. !(cAliasTmp)->(Eof()) .And. li<=58
			
			IncRegua()
			
			If (cAliasTmp)->E1_CLIENTE + (cAliasTmp)->E1_LOJA # cCliente
				@ li, 000 PSAY ALLTRIM((cAliasTmp)->E1_CLIENTE+"/"+(cAliasTmp)->E1_LOJA+"-"+(cAliasTmp)->A1_NOME)
				@ li, 051 PSAY "CGC: " + TRAN((cAliasTmp)->A1_CGC,"@R 99.999.999/9999-99")
				@ li, 076 PSAY "IE: " + (cAliasTmp)->A1_INSCR
				@ li, 099 PSAY "CONTATO: " + (cAliasTmp)->A1_CONTATO
				li++
				@ li, 000 PSAY "ENDEREÇO: " + alltrim((cAliasTmp)->A1_END)
				@ li, 051 PSAY "BAIRRO: " + alltrim((cAliasTmp)->A1_BAIRRO)
				@ li, 080 PSAY "CIDADE: " + alltrim((cAliasTmp)->A1_MUN)
				@ li, 108 PSAY "CEP: " + tran((cAliasTmp)->A1_CEP,"@R 99999-999")
				li++
				@ li, 108 PSAY "FONE: " + (cAliasTmp)->A1_TEL
				li++
				
				cCliente:=(cAliasTmp)->E1_CLIENTE + (cAliasTmp)->E1_LOJA
			Else
				li++
			Endif
			
			@ li, 032 PSAY IIF(EMPTY((cAliasTmp)->E1_NUMBCO),"0",ALLTRIM((cAliasTmp)->E1_NUMBCO))
			@ li, 048 PSAY (cAliasTmp)->E1_NUM
			@ li, 058 PSAY (cAliasTmp)->E1_PARCELA
			@ li, 061 PSAY (cAliasTmp)->E1_TIPO
			@ li, 064 PSAY (cAliasTmp)->E1_EMISSAO
			@ li, 075 PSAY (cAliasTmp)->E1_VENCREA
			@ li, 086 PSAY (cAliasTmp)->E1_SALDO             PICTURE "@E 999,999,999.99"
			@ li, 103 PSAY dDataBase-(cAliasTmp)->E1_VENCREA PICTURE "9999"
			@ li, 108 PSAY (cAliasTmp)->E1_VALJUR            PICTURE "@E 999.99"
			
			If dDataBase-(cAliasTmp)->E1_VENCREA > 0
				_nJuros := (dDataBase-(cAliasTmp)->E1_VENCREA) * (cAliasTmp)->E1_VALJUR
			Else
				_nJuros := 0
			Endif
			@ li, 115 PSAY _nJuros                         PICTURE "@E 999.99"
			@ li, 122 PSAY (cAliasTmp)->E1_SALDO + _nJuros PICTURE "@E 999,999.99"
			_xTotTit := _xTotTit + 1
			_xTotVal := _xTotVal + (cAliasTmp)->E1_SALDO
			_xTotJur := _xTotJur + _nJuros
			_xTotRec := _xTotRec + ((cAliasTmp)->E1_SALDO + _nJuros)
			_xGerTit := _xGerTit + 1
			_xGerVal := _xGerVal + (cAliasTmp)->E1_SALDO
			_xGerJur := _xGerJur + _nJuros
			_xGerRec := _xGerRec + ((cAliasTmp)->E1_SALDO + _nJuros)
			
			(cAliasTmp)->(DbSkip())
			
			li++
			
		Enddo
		
		li++
		@ li, 051 PSAY "______"
		@ li, 086 PSAY "______________"
		@ li, 115 PSAY "______"
		@ li, 122 PSAY "__________"
		li++
		@ li, 000 PSAY "T O T A L    V E N D E D O R    ==> "
		@ li, 051 PSAY _xTotTit PICTURE "@E 999999"
		@ li, 086 PSAY _xTotVal PICTURE "@E 999,999,999.99"
		@ li, 115 PSAY _xTotJur PICTURE "@E 999.99"
		@ li, 122 PSAY _xTotRec PICTURE "@E 999,999.99"
	Enddo
Enddo
(cAliasTmp)->(DbCloseArea())

li+=2
@ li, 000 PSAY "T O T A L    G  E  R  A  L      ==> "
@ li, 051 PSAY _xGerTit PICTURE "@E 999999"
@ li, 086 PSAY _xGerVal PICTURE "@E 999,999,999.99"
@ li, 115 PSAY _xGerJur PICTURE "@E 999.99"
@ li, 122 PSAY _xGerRec PICTURE "@E 999,999.99"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3     PYME   GRPSXG   HELP  PICTURE     IDFIL
AADD(_aRegs,{cPerg, "01", "Do Cliente ?                  ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "02", "Ate Cliente ?                 ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "03", "Da Loja ?                     ", "",    "",    "mv_ch3", "C", 02, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "04", "Ate Loja ?                    ", "",    "",    "mv_ch4", "C", 02, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "05", "Do Vendedor ?                 ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "06", "Ate Vendedor ?                ", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "07", "Do Vencimento ?               ", "",    "",    "mv_ch7", "D", 08, 0,  0,     "G", "",           "mv_par07", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "08", "Ate Vencimento ?              ", "",    "",    "mv_ch8", "D", 08, 0,  0,     "G", "",           "mv_par08", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "09", "Do Tipo ?                     ", "",    "",    "mv_ch9", "C", 03, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "05",  "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "10", "Ate Tipo ?                    ", "",    "",    "mv_cha", "C", 03, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "05",  "",    "",      "",   "",         "" })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"Nota fiscal inicial.                    ", "                                        ", "                                        "}})
//AADD (_aHelps, {"02", {"Nota fiscal final.                      ", "                                        ", "                                        "}})
//AADD (_aHelps, {"03", {"Informe a série a ser considerada       ", "                                        ", "                                        "}})
//AADD (_aHelps, {"04", {"Qual o tipo de operação.                ", "                                        ", "                                        "}})
//AADD (_aHelps, {"05", {"Qual o tipo de visualização.            ", "                                        ", "                                        "}})
//AADD (_aHelps, {"06", {"Imprime no verso da pagina o restante   ", "dos itens da dafe.                      ", "                                        "}})
//AADD (_aHelps, {"07", {"Data da saída da nota fiscal.           ", "                                        ", "                                        "}})
//AADD (_aHelps, {"08", {"Hora da saída da nota fiscal.           ", "                                        ", "                                        "}})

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
Return(.T.)
#include "rwmake.ch"

user function ML_BLGE()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_BLGE  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio do boletim geral                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Ano/mes  de                                  ³
//³ mv_par02     // Ano/mes ate                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ6"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "do boletim geral conforme parametros selecionados."
cDesc3  := ""
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLBLGE",Len(SX1->X1_GRUPO))
titulo  := "Boletim Geral"
wnrel   := "ML_BLGE"
nTipo   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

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

RptStatus({|| RptDetail()})
Return
Static Function RptDetail()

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:="Linha    Modalidade    Sentido   Horario     Pass.Rodov    Pass.Perc.    Viag.Norm.    Viag.Ref.     Viag.Expr   Lugar Ofert    Renda Manif    Renda Nao/Man    Taxa Rodov    Taxa Perc    Tarif max mes  Tp Isent."
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

_XTnpsgrod  := 0
_XTnpsgper  := 0
_XTnvianor  := 0
_XTnviaref  := 0
_XTnviaexp  := 0
_XTnlugofe  := 0
_XTrendman  := 0
_XTrendnao  := 0

_PTnpsgrod  := 0
_PTnpsgper  := 0
_PTnvianor  := 0
_PTnviaref  := 0
_PTnviaexp  := 0
_PTnlugofe  := 0
_PTrendman  := 0
_PTrendnao  := 0

If mv_par01 == mv_par02
	titulo  += " - Ref. Periodo: "+Subs(mv_par01,5,2)+" / "+Subs(mv_par01,1,4)
Else
	titulo  += " - Ref. Periodo: "+Subs(mv_par01,5,2)+" / "+Subs(mv_par01,1,4)+" Ate "+Subs(mv_par02,5,2)+" / "+Subs(mv_par02,1,4)
Endif

dbselectArea("SZ6")
dbsetorder(1)
dbseek(xFilial("SZ6") + mv_par01 , .t. )
do while ! eof () .and. Z6_FILIAL + Z6_ANOMES <= xFilial("SZ6") + mv_par02
	
	IncRegua()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	if sz6 -> z6_anomes < mv_par01 .or. sz6 -> z6_anomes > mv_par02
		dbselectarea("SZ6")
		dbskip()
		loop
	endif
	// NAO Gera Registros de Isencao
	If SZ6->Z6_TPISEN > "00" .And. SZ6->Z6_TPISEN <> "04"
		dbselectarea("SZ6")
		dbskip()
		loop
	endif
	
	@ li, 000 psay sz6 -> z6_linha     picture "@!"
	@ li, 009 psay sz6 -> z6_modalid   picture "@!"
	@ li, 024 psay sz6 -> z6_sentido   picture "@!"
	@ li, 034 psay sz6 -> z6_horario   picture "99:99"
	@ li, 047 psay sz6 -> z6_npsgrod   picture "99999"
	@ li, 061 psay sz6 -> z6_npsgper   picture "99999"
	@ li, 076 psay sz6 -> z6_nvianor   picture "99999"
	@ li, 089 psay sz6 -> z6_nviaref   picture "99999"
	@ li, 103 psay sz6 -> z6_nviaexp   picture "99999"
	@ li, 116 psay sz6 -> z6_nlugofe   picture "99999"
	@ li, 128 psay sz6 -> z6_rendman   picture "99,999.99"
	@ li, 144 psay sz6 -> z6_rendnao   picture "99,999.99"
	@ li, 163 psay sz6 -> z6_txrodov   picture "999.99"
	@ li, 176 psay sz6 -> z6_txperc    picture "999.99"
	@ li, 191 psay sz6 -> z6_txmax     picture "999.99"
	@ li, 200 psay SZ6->Z6_TPISEN
	li++
	
	_XTnpsgrod  += sz6 -> z6_npsgrod
	_XTnpsgper  += sz6 -> z6_npsgper
	_XTnvianor  += sz6 -> z6_nvianor
	_XTnviaref  += sz6 -> z6_nviaref
	_XTnviaexp  += sz6 -> z6_nviaexp
	_XTnlugofe  += sz6 -> z6_nlugofe
	_XTrendman  += sz6 -> z6_rendman
	_XTrendnao  += sz6 -> z6_rendnao
	
	_PTnpsgrod  += sz6 -> z6_npsgrod
	_PTnpsgper  += sz6 -> z6_npsgper
	_PTnvianor  += sz6 -> z6_nvianor
	_PTnviaref  += sz6 -> z6_nviaref
	_PTnviaexp  += sz6 -> z6_nviaexp
	_PTnlugofe  += sz6 -> z6_nlugofe
	_PTrendman  += sz6 -> z6_rendman
	_PTrendnao  += sz6 -> z6_rendnao
	
	dbselectarea("SZ6")
	dbskip()
enddo

li++
li++

@ li, 000 psay "Total --> "
@ li, 047 psay _PTnpsgrod   picture "99999"
@ li, 061 psay _PTnpsgper   picture "99999"
@ li, 076 psay _PTnvianor   picture "99999"
@ li, 089 psay _PTnviaref   picture "99999"
@ li, 103 psay _PTnviaexp   picture "99999"
@ li, 116 psay _PTnlugofe   picture "99999"
@ li, 128 psay _PTrendman   picture "99,999.99"
@ li, 144 psay _PTrendnao   picture "99,999.99"

cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)

_PTnpsgrod  := 0
_PTnpsgper  := 0
_PTnvianor  := 0
_PTnviaref  := 0
_PTnviaexp  := 0
_PTnlugofe  := 0
_PTrendman  := 0
_PTrendnao  := 0

dbselectArea("SZ6")
dbsetorder(1)
dbseek(xFilial("SZ6") + mv_par01 , .t. )
do while ! eof () .and. Z6_FILIAL + Z6_ANOMES <= xFilial("SZ6") + mv_par02
	
	IncRegua()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	if sz6 -> z6_anomes < mv_par01 .or. sz6 -> z6_anomes > mv_par02
		dbselectarea("SZ6")
		dbskip()
		loop
	endif
	// So Gera Registros de Isencao
	If SZ6->Z6_TPISEN <= "00" .Or. SZ6->Z6_TPISEN == "04"
		dbselectarea("SZ6")
		dbskip()
		loop
	endif
	
	@ li, 000 psay sz6 -> z6_linha     picture "@!"
	@ li, 009 psay sz6 -> z6_modalid   picture "@!"
	@ li, 024 psay sz6 -> z6_sentido   picture "@!"
	@ li, 034 psay sz6 -> z6_horario   picture "99:99"
	@ li, 047 psay sz6 -> z6_npsgrod   picture "99999"
	@ li, 061 psay sz6 -> z6_npsgper   picture "99999"
	@ li, 076 psay sz6 -> z6_nvianor   picture "99999"
	@ li, 089 psay sz6 -> z6_nviaref   picture "99999"
	@ li, 103 psay sz6 -> z6_nviaexp   picture "99999"
	@ li, 116 psay sz6 -> z6_nlugofe   picture "99999"
	@ li, 128 psay sz6 -> z6_rendman   picture "99,999.99"
	@ li, 144 psay sz6 -> z6_rendnao   picture "99,999.99"
	@ li, 163 psay sz6 -> z6_txrodov   picture "999.99"
	@ li, 176 psay sz6 -> z6_txperc    picture "999.99"
	@ li, 191 psay sz6 -> z6_txmax     picture "999.99"
	@ li, 200 psay SZ6->Z6_TPISEN
	li++
	
	_XTnpsgrod  += sz6 -> z6_npsgrod
	_XTnpsgper  += sz6 -> z6_npsgper
	_XTnvianor  += sz6 -> z6_nvianor
	_XTnviaref  += sz6 -> z6_nviaref
	_XTnviaexp  += sz6 -> z6_nviaexp
	_XTnlugofe  += sz6 -> z6_nlugofe
	_XTrendman  += sz6 -> z6_rendman
	_XTrendnao  += sz6 -> z6_rendnao
	
	_PTnpsgrod  += sz6 -> z6_npsgrod
	_PTnpsgper  += sz6 -> z6_npsgper
	_PTnvianor  += sz6 -> z6_nvianor
	_PTnviaref  += sz6 -> z6_nviaref
	_PTnviaexp  += sz6 -> z6_nviaexp
	_PTnlugofe  += sz6 -> z6_nlugofe
	_PTrendman  += sz6 -> z6_rendman
	_PTrendnao  += sz6 -> z6_rendnao
	
	dbselectarea("SZ6")
	dbskip()
enddo

li++
li++

@ li, 000 psay "Total --> "
@ li, 047 psay _PTnpsgrod   picture "99999"
@ li, 061 psay _PTnpsgper   picture "99999"
@ li, 076 psay _PTnvianor   picture "99999"
@ li, 089 psay _PTnviaref   picture "99999"
@ li, 103 psay _PTnviaexp   picture "99999"
@ li, 116 psay _PTnlugofe   picture "99999"
@ li, 128 psay _PTrendman   picture "99,999.99"
@ li, 144 psay _PTrendnao   picture "99,999.99"

li++
li++

@ li, 000 psay "Total Geral --> "
@ li, 047 psay _XTnpsgrod   picture "99999"
@ li, 061 psay _XTnpsgper   picture "99999"
@ li, 076 psay _XTnvianor   picture "99999"
@ li, 089 psay _XTnviaref   picture "99999"
@ li, 103 psay _XTnviaexp   picture "99999"
@ li, 116 psay _XTnlugofe   picture "99999"
@ li, 128 psay _XTrendman   picture "99,999.99"
@ li, 144 psay _XTrendnao   picture "99,999.99"

If li!=80
	Roda(0,"",Tamanho)
Endif

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Ano/mes  de        ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ano/mes ate        ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})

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
#include "rwmake.ch"
#include "topconn.ch"

user function RH_RELREFEI()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZV"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "com a Relacao de Desconto do Ticket Refeicao"
cDesc3  := ""
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("RELREX",Len(SX1->X1_GRUPO))
titulo  := "Relacao Green Card Beneficios"
wnrel   := "RELREF"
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

_xCCAnt:="xxx"
_xDef:=""
_xCont:=0
_cCC:="xx"
_Valor:=0
_Valor1:=0
_ValorT:=0
_ValorT1:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:="Mat     Nome                                      Sit       Dt Adm    Dt Dem    Faltas    Atest    Ferias     Total       Valor      Desc"
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890


cQuery:=" SELECT * FROM " + RetSqlName("SZV")
cQuery+=" WHERE ZV_MAT BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
cQuery+=" AND ZV_CC BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
cQuery+=" AND ZV_MESREF = '"+MV_PAR07+"'"
cQuery+=" AND D_E_L_E_T_ <> '*'"
cQuery+=" AND ZV_FILIAL = '"+xFilial('SZV')+"'"
If mv_par08 == 1
	cQuery+=" ORDER BY ZV_CC, ZV_NOME"
Else
	cQuery+=" ORDER BY ZV_NOME"
Endif

TCQUERY cQuery NEW ALIAS "_TRB"

DbSelectArea("_TRB")
DbGoTop()
Do While !eof()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	If !eMPTY(_TRB->ZV_DEMISSA)	.aND.SubStr(_TRB->ZV_DEMISSA,1,6) < MV_PAR07
		dbSkip()
		Loop
	Endif
	
	If _trb->ZV_CC <> _cCC
		If _Valor + _Valor1 > 0
			li := li + 2
			@ li, 080 PSAY "Total Centro Custo ----> "
			@ li, 120 PSAY _Valor  Picture "@E 9,999.99"
			@ li, 130 PSAY _Valor1 Picture "@E 9,999.99"
			_ValorT:=_ValorT+_Valor
			_ValorT1:=_ValorT1+_Valor1
			_Valor:=0
			_Valor1:=0
		Endif
		li := li + 2
		_cDescCC:=POSICIONE("CTT",1,xFilial("CTT")+_trb->ZV_CC,"CTT_DESC01")
		@ li, 000 PSAY "----> "+_TRB->ZV_CC+"-"+_cDescCC
		li := li + 2
	Endif
	
	li := li + 1
	@ li, 000 PSAY _TRB->ZV_MAT
	@ li, 009 PSAY _TRB->ZV_NOME
	@ li, 050 PSAY _TRB->ZV_TPAFAST
	@ li, 057 PSAY substr(_TRB->ZV_ADMISSA,7,2)+"/"+substr(_TRB->ZV_ADMISSA,5,2)+"/"+substr(_TRB->ZV_ADMISSA,1,4)
	@ li, 069 PSAY substr(_TRB->ZV_DEMISSA,7,2)+"/"+substr(_TRB->ZV_DEMISSA,5,2)+"/"+substr(_TRB->ZV_DEMISSA,1,4)
	@ li, 085 PSAY _TRB->ZV_FALTAS
	@ li, 092 PSAY _TRB->ZV_ATEST
	@ li, 100 PSAY _TRB->ZV_FERIAS
	@ li, 110 PSAY _TRB->ZV_TOTAL Picture "9999"
	@ li, 120 PSAY _TRB->ZV_VALOR Picture "@E 9,999.99"
	@ li, 130 PSAY _TRB->ZV_DESC  Picture "@E 9,999.99"
	
	_cCc:=_TRB->ZV_CC
	_Valor:=_Valor+_trb->zv_valor
	_Valor1:=_Valor1+_trb->zv_desc
	
	DbSelectarea("_TRB")
	DbSkip()
EnDDo
li := li + 2
@ li, 080 PSAY "Total Centro Custo ----> "
@ li, 120 PSAY _Valor  Picture "@E 9,999.99"
@ li, 130 PSAY _Valor1 Picture "@E 9,999.99"
_ValorT:=_ValorT+_Valor
_ValorT1:=_ValorT1+_Valor1
_Valor:=0
_Valor1:=0
li := li + 2
@ li, 080 PSAY "Total GERAL ----> "
@ li, 118 PSAY _ValorT  Picture "@E 999,999.99"
@ li, 130 PSAY _ValorT1 Picture "@E 99,999.99"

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

_TRB->(DbCloseArea())

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","SM0"})
AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","SM0"})
AADD(aRegs,{cPerg,"03","C.Custo De         ?","","","mv_ch3","C",09,0,0,"G","","mv_par03","","","","","","","","","","","","","","","CTT"})
AADD(aRegs,{cPerg,"04","C.Custo Ate        ?","","","mv_ch4","C",09,0,0,"G","","mv_par04","","","","","","","","","","","","","","","CTT"})
AADD(aRegs,{cPerg,"05","Matricula De       ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","SRA"})
AADD(aRegs,{cPerg,"06","Matricula Ate      ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","SRA"})
AADD(aRegs,{cPerg,"07","Mes Referencia     ?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ordem              ?","","","mv_ch8","C",01,0,0,"C","","mv_par08","C.Custo+Nome","","","","","Alfabetica","","","","","","","","",""})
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

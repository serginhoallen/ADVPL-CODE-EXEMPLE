#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_DICR  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio da diferenca dos cobradores                      ³±±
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

user function ml_dicr ()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Colaborador de                               ³
//³ mv_par02     // Colaborador ate                              ³
//³ mv_par03     // Data   de                                    ³
//³ mv_par04     // Data  ate                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ5"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "das diferencas dos colaboradores"
cDesc3  := ""
tamanho := "M"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLDICR",Len(SX1->X1_GRUPO))
titulo  := "Relatorio de Diferenca dos Cobradores"
wnrel   := "ML_DICR"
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

If mv_par05==1
	titulo:=titulo+" - Analitico de "+DTOC(mv_par03)+" a "+DTOC(mv_par04)
Else
	titulo:=titulo+" - Sintetico de "+DTOC(mv_par03)+" a "+DTOC(mv_par04)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:="                                       Data                 Diferenca de Vales                      Diferenca de Valores"
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

SZ5->(dbSetOrder(1))
#IFNDEF TOP
	dbSeek(cFilial+mv_par01+DTOS(mv_par03),.T.)
#ELSE
	cOrder := SqlOrder(IndexKey())
#ENDIF
cQuery:= " SELECT 	SZ5.Z5_MAT, SRA.RA_NOME, SZ5.Z5_DATA, SZ5.Z5_DIFVALE, SZ5.Z5_DIFVLR "
cQuery+= " FROM 	"+RetSQLName("SZ5")+" SZ5, "
cQuery+= "			"+RetSQLName("SRA")+" SRA "
cQuery+= " WHERE	SZ5.D_E_L_E_T_ 		!= '*' "
cQuery+= "			AND SRA.D_E_L_E_T_ 	!= '*' "
cQuery+= "			AND SZ5.Z5_FILIAL 	= '"+xFilial("SZ5")+"' "
cQuery+= "			AND SRA.RA_FILIAL 	= '"+xFilial("SRA")+"' "
cQuery+= "			AND SZ5.Z5_MAT		= SRA.RA_MAT "
cQuery+= "			AND SZ5.Z5_MAT		BETWEEN '"+mv_par01+"' 			AND '"+mv_par02+"' "
cQuery+= "			AND SZ5.Z5_DATA		BETWEEN '"+DTOS(mv_par03)+"' 	AND '"+DTOS(mv_par04)+"' "
cQuery+= "ORDER BY SRA.RA_NOME, SZ5.Z5_DATA"
//cQuery+= " ORDER BY "+ cOrder

cQuery:= ChangeQuery(cQuery)
TCQuery cQuery new alias _trb
TCSetField ("_trb", "SZ5.Z5_DATA", "D")

_cMat	:= ""
_nPar1  := 0
_nPar2	:= 0
_nT1	:= 0
_nT2	:= 0
_nT3	:= 0
do while ! _trb->(EOF())
	IncRegua()
	
	If li>70 .and. !Empty(_cMat)
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		li := 8
	Endif
	if _cMat != _trb->(Z5_MAT)
		if _cMat != ""
			if mv_par05 == 1
				li++
				@ li, 003 psay "** Total  ->"
			endif
			@ li, 065 psay _nPar1 picture "99999"
			@ li, 105 psay _nPar2 picture "99,999.99"
			@ li, 119 psay "=>"
			@ li, 123 psay _nPar2+(_nPar1*GETMV("ML_PASURBO")) picture "99,999.99"
			_nT3:= _nT3 + _nPar2+(_nPar1*GETMV("ML_PASURBO"))
			li++
			li++
			_nT1  := _nT1+_nPar1
			_nT2  := _nT2+_nPar2
			_nPar1:= 0
			_nPar2:= 0
		endif
		
		If li>70
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
			li := 9
		Endif
		_cMat:= _trb->(Z5_MAT)
		@ li, 000 PSAY _trb->(Z5_MAT)
		@ li, 008 PSAY "- "+_trb->(RA_NOME)
	endif
	
	if mv_par05 == 1
		li++
		@ li, 038 psay stod(_trb->(Z5_DATA))
		@ li, 065 psay _trb->(Z5_DIFVALE)   	picture "99999"
		@ li, 105 psay _trb->(Z5_DIFVLR)    	picture "99,999.99"
		//		li++
	endif
	_nPar1:= _nPar1+_trb->(Z5_DIFVALE)
	_nPar2:= _nPar2+_trb->(Z5_DIFVLR)
	
	_trb->(dbskip())
enddo
_trb->(DBCloseArea())

_nT3:= _nT3 + _nPar2+(_nPar1*GETMV("ML_PASURBO"))
_nT1:= _nT1 +_nPar1
_nT2:= _nT2 +_nPar2

If li>65
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	li := 8
Endif

// imprime o total da ultima criatura
if mv_par05 == 1
	li++
	@ li, 038 psay "** Total  ->"
EndIf
@ li, 065 psay _nPar1 picture "99999"
@ li, 105 psay _nPar2 picture "99,999.99"
@ li, 119 psay "=>"
@ li, 123 psay _nPar2+(_nPar1*GETMV("ML_PASURBO")) picture "99,999.99"
// imprime total geral
li++
li++
@ li, 038 psay "** Total  Geral ->"
@ li, 065 psay _nt1 picture "99999"
@ li, 105 psay _nt2 picture "99,999.99"
@ li, 123 psay _nt3 picture "99,999.99"

IF li!=80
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
AADD(aRegs,{cPerg,"01","Colaborador de     ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","SRA"})
AADD(aRegs,{cPerg,"02","Colaborador ate    ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","SRA"})
AADD(aRegs,{cPerg,"03","Data   de          ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data  ate          ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Tipo Relatorio     ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})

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

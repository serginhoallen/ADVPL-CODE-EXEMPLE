#include "rwmake.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_MVCR  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de movimento por carro                           ³±±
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

user function ml_mvcr ()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Carro  de                                    ³
//³ mv_par02     // Carro ate                                    ³
//³ mv_par03     // Data   de                                    ³
//³ mv_par04     // Data  ate                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ5"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "do movimento por carro."
cDesc3  := ""
tamanho := "M"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLMVCR",Len(SX1->X1_GRUPO))
titulo  := "Relatorio de Movimento p/Carro"
wnrel   := "ML_MVCR"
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
cabec1:="Cobrador    Data    Linha    Roleta inicial   Roleta final    Passag.  Vales   Isentos  Cont.Vales     Valor Arrec    Codigo"
cabec2:=""
//*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

_cCarro  := "################"
_t01:=_t02:=_t02a:=_t03:=_t04:=0
_g01:=_g02:=_g02a:=_g03:=_g04:=0

dbselectArea("SZ5")
dbsetorder(4)
dbseek(xFilial("SZ5") + mv_par01 , .t. )
do while ! eof () .and. z5_filial + z5_carro <= xFilial("SZ5") + mv_par02
	IncRegua()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	if sz5 -> z5_carro < mv_par01 .or. sz5 -> z5_carro > mv_par02
		dbselectarea("SZ5")
		dbskip()
		loop
	endif
	
	if sz5 -> z5_data < mv_par03 .or. sz5 -> z5_data > mv_par04
		dbselectarea("SZ5")
		dbskip()
		loop
	endif
	if _cCarro  == "################"
		@ li, 000 psay sz5 -> z5_carro     picture "@!"
		@ li, 008 psay "- "+posicione("ST9",1,xFilial("ST9") + sz5 -> z5_carro , "T9_NOME" )
		li++
		_cCarro := sz5 -> z5_carro
	endif             

	if _cCarro <> sz5 -> z5_carro
		@ li, 023 psay "** Total do carro ->"
		@ li, 059 psay _t01  picture "9999999"
		@ li, 068 psay _t02  picture "9999999"
		@ li, 078 psay _t04  picture "9999999"
		@ li, 086 psay _t02a picture "99999999"
		if _t02 <> _t02a
			@ li, 094 psay "*"
		endif
		@ li, 100 psay _t03  picture "9,999,999.99"
		li++
		li++
		_t01:=_t02:=_t04:=_t02a:=_t03:=0
		
		@ li, 000 psay sz5 -> z5_carro     picture "@!"
		@ li, 008 psay "- "+posicione("ST9",1,xFilial("ST9") + sz5 -> z5_carro , "T9_NOME" )
		li++
		_cCarro := sz5 -> z5_carro
	endif

	//_vales := (sz5 -> z5_vt + sz5 -> z5_pe + sz5 -> z5_integr + sz5 -> z5_vttc + IIF(CNUMEMP $ "0106",sz5->z5_petc2,sz5->z5_petc))
	_vales := (sz5 -> z5_vt + sz5 -> z5_pe + sz5 -> z5_integr + SZ5->Z5_VT_ELET + SZ5->Z5_PE_ELET + sz5 -> z5_vttc + IIF(CNUMEMP $ "0106",sz5->z5_petc2,sz5->z5_petc))	//	Alterado em 23/01/2013 por Dario Jr
	@ li, 001 psay sz5 -> z5_mat       picture "@!"
	@ li, 010 psay sz5 -> z5_data      picture "99/99/99"
	@ li, 021 psay sz5 -> z5_linha     picture "@!"
	@ li, 028 psay sz5 -> z5_roletai   picture "9999999999"
	@ li, 044 psay sz5 -> z5_roletaf   picture "9999999999"
	@ li, 061 psay sz5 -> z5_qtpsg     picture "99999"
	@ li, 070 psay _vales              picture "99999"
	@ li, 080 psay sz5 -> z5_isentos   picture "99999"
	@ li, 086 psay sz5 -> z5_vtinfor   picture "99999999"
	@ li, 100 psay sz5 -> z5_vlrarr    picture "9,999,999.99"
	@ li, 118 psay sz5 -> z5_cod       picture "@!"
	li++
	
	_t01 := _t01  + sz5 -> z5_qtpsg
	_t02 := _t02  + _vales
	_t04 := _t04  + sz5 -> z5_isentos
	_t02a:= _t02a + sz5 -> z5_vtinfor
	_t03 := _t03  + sz5 -> z5_vlrarr
	_g01 := _g01  + sz5 -> z5_qtpsg
	_g02 := _g02  + _vales
    _g04 := _g04  + sz5 -> z5_isentos
	_g02a:= _g02a + sz5 -> z5_vtinfor
	_g03 := _g03  + sz5 -> z5_vlrarr
	
	dbselectarea("SZ5")
	dbskip()
enddo
@ li, 023 psay "** Total do carro ->"
@ li, 059 psay _t01  picture "9999999"
@ li, 068 psay _t02  picture "9999999"
@ li, 078 psay _t04  picture "9999999"
@ li, 086 psay _t02a picture "99999999"
if _t02 <> _t02a
	@ li, 094 psay "*"
endif
@ li, 100 psay _t03  picture "9,999,999.99"
li++
li++

@ li, 023 psay "** Total Geral    ->"
@ li, 059 psay _g01  picture "9999999"
@ li, 068 psay _g02  picture "9999999"
@ li, 078 psay _g04  picture "9999999"
@ li, 086 psay _g02a picture "99999999"
if _g02 <> _g02a
	@ li, 094 psay "*"
endif
@ li, 100 psay _g03  picture "9,999,999.99"
li++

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
AADD(aRegs,{cPerg,"01","Carro  de          ?","","","mv_ch1","C",16,0,0,"G","","mv_par01","","","","","","","","","","","","","","ST9",""})
AADD(aRegs,{cPerg,"02","Carro ate          ?","","","mv_ch2","C",16,0,0,"G","","mv_par02","","","","","","","","","","","","","","ST9",""})
AADD(aRegs,{cPerg,"03","Data   de          ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data  ate          ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","",""})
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
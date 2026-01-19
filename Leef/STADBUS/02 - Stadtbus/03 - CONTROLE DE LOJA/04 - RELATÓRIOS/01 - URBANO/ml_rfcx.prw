#include "rwmake.ch"
#include "TopConn.ch"
#include "Protheus.ch"


/*/{Protheus.doc} ML_RFCX
Relatorio de fechamento de caixa
@author Stadtbus
@since 01/08/2006
@version 1.0
@table SC5,SM0,SZ5,SZ3,SX1
/*/user function ML_RFCX()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_RFCX  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de fechamento de caixa                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 02/01/07 ³ Jose Vergani  ³ Somatorio dos vale transportes (so estava  ³±±
±±³          ³               ³ imprimindo os vale transportes azuis - há  ³±±
±±³          ³               ³ quatro cores - e passa a somar e imprimir  ³±±
±±³          ³               ³ o total de vale transportes informados     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Linha  de                                    ³
//³ mv_par02     // Linha ate                                    ³
//³ mv_par03     // Data   de                                    ³
//³ mv_par04     // Data  ate                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ5"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "do fechamento do caixa.                              "
cDesc3  := "                                                     "
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 2, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLRFCX",Len(SX1->X1_GRUPO))
titulo  := "Relatorio do Fechamento de Caixa ("+alltrim(SM0->M0_FILIAL)+")"
wnrel   := "ML_RFCX"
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

_cTipo := space(01)
If mv_par05==1
	_cTipo := "U"
ElseIf mv_par05==2
	_cTipo := "E"
ElseIf mv_par05==3
	_cTipo := "R"
EndIf
If mv_par06==1
	titulo:=titulo+" - Analitico"
Else
	titulo:=titulo+" - Sintetico"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par06==1
	if CNUMEMP $ "01010103"
		if _cTipo == "R"
			//cabec1:="                       Roleta      Roleta     Ate     Acima                               Valor                                  "
			//cabec2:="  Linha      Data      Inicial     Final     30 km    30 km   Passag   Vales  Isentos     Arrecad.     Codigo    Quilom.      IPK"
			cabec1:="|LINHA    |        ROLETA     |ATE      |ACIMA DE |                             | VALOR      |      |              QUILOMETRAGEM                  |"
			cabec2:="|DATA     |INICIAL  |FINAL    |30 Km    |30 Km    |PASSAG.  |VALES    |ISENTOS  |ARRECAD.    |CODIGO|INICIAL     |FINAL       |TOT.PERC. |IPK     |"
		else
			//cabec1:="                           Roleta          Roleta                                        Valor                                   "
			//cabec2:="  Linha      Data          Inicial         Final    Passageiro     Vales    Isentos     Arrecad.     Codigo     Quilom.       IPK"
			cabec1:="|LINHA    |        ROLETA     |                             | VALOR      |      |              QUILOMETRAGEM                |"
			cabec2:="|DATA     |INICIAL  |FINAL    |PASSAG.  |VALES    |ISENTOS  |ARRECAD.    |CODIGO|INICIAL    |FINAL      |TOT.PERC. |IPK     |"

		endif
	ElseIf	CNUMEMP $ "01010104"
			cabec1:="|LINHA    |      ROLETA       |                                       | VALOR      |      |              QUILOMETRAGEM             |"
			cabec2:="|DATA     |INICIAL  |FINAL    |PASSAG.  |VALES    |P.E. 100%|ISENTOS  |ARRECAD.    |CODIGO|INICIAL    |FINAL      |TOT.PERC.|IPK   |"
	ElseIf	CNUMEMP $ "01010109;01010110"
			cabec1:="|LINHA    |        ROLETA     |                             | VALOR      |      |              QUILOMETRAGEM                |"
			cabec2:="|DATA     |INICIAL  |FINAL    |PASSAG.  |VALES    |ISENTOS  |ARRECAD.    |CODIGO|INICIAL    |FINAL      |TOT.PERC. |IPK     |"
	ElseIf	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
			//cabec1:="Linha      Data       Roleta inicial    Roleta final       Passageiro       Vales        Valor Arrec.    Codigo   Quilom.      IPK"
			//cabec2:=""
			cabec1:="|LINHA    |        ROLETA     |                   | VALOR      |      |              QUILOMETRAGEM                |"
			cabec2:="|DATA     |INICIAL  |FINAL    |PASSAG.  |VALES    |ARRECAD.    |CODIGO|INICIAL    |FINAL      |TOT.PERC. |IPK     |"
	Else
			//cabec1:="Linha      Data       Roleta inicial    Roleta final       Passageiro       Vales        Valor Arrec.    Codigo   Quilom.      IPK"
			//cabec2:=""
			cabec1:="|LINHA    |        ROLETA     |                   | VALOR      |      |  QUILOMETRAGEM    |"
			cabec2:="|DATA     |INICIAL  |FINAL    |PASSAG.  |VALES    |ARRECAD.    |CODIGO|TOT.PERC. |IPK     |"


	EndIf
Else
	cabec1:="                                 |PASSAG.    |VALES      |ISENTOS    |ARRECAD.    |                                  |KM.TOT.PERC.|IPK    |"
	cabec2:=""
EndIf

/********************************************************************************************************************************/
/*	Alterado por Dario Jr em 07/06/2018 - Define Tamanho e posicionamento de impressão conforme número de caracteres por linha	*/
If	Len(Cabec1)	< 130
	tamanho := "M"
Else
	tamanho := "G"
EndIf
/****************************************************************************************************************************************/
/*	Fim de: Alterado por Dario Jr em 07/06/2018 - Define Tamanho e posicionamento de impressão conforme número de caracteres por linha	*/

_ndia0 := _ndia30 := _ndiapsg := _ndiaval := _ndiaisen := _ndiavlr := _ndiakin := _ndiakfi :=0
_ntot0 := _ntot30 := _ntotpsg := _ntotval := _ntotisen := _ntotvlr := _ntotkin := _ntotkfi := _nTtPe100	:= 0
_nlin0 := _nlin30 := _nlinpsg := _nlinval := _nlinisen := _nlinvlr := _nlinkin := _nlinkfi := _nLiPe100 := 0
_nger0 := _nger30 := _ngerpsg := _ngerval := _ngerisen := _ngervlr := _ngerkin := _ngerkfi := _nGePe100 := 0


_cTLinha := "#"
_cLinha  := "######"
_dData   := CTOD("01/01/01")
dbselectArea("SZ5")
If mv_par05 == 4
	dbsetorder(7)
	dbseek(xFilial("SZ5") + " " + mv_par01 , .t. )
else
	dbsetorder(2)
	If ! MsSeek(xFilial("SZ5") + mv_par01  + DtoS(MV_PAR03) , .t. )
		IncRegua()	
	EndIf
endif

While !EOF("SZ5") .And. SZ5->Z5_FILIAL == xFilial("SZ5")
	IncRegua()
	If li>65
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	if sz5 -> z5_linha < mv_par01 .or. sz5 -> z5_linha > mv_par02
		dbselectarea("SZ5")
		dbskip()
		loop
	endif
	if (sz5 -> z5_data < mv_par03 .or. sz5 -> z5_data > mv_par04)
		dbselectarea("SZ5")
		dbskip()
		loop
	endif
	/****************************************************************************************************/
	/*	Alterado por Dario Jr em 07/06/2018 - Imprime apenas tipos de linha selecionados nos parâmetros	*/
	If !Empty(_cTipo)		
		if alltrim(sz5->z5_tlinha) != alltrim(str(mv_par05))
			dbselectarea("SZ5")
			dbskip()
			loop
		endif
	EndIf
	/*	Fim de: Alterado por Dario Jr em 07/06/2018 - Imprime apenas tipos de linha selecionados nos parâmetros	*/
	/************************************************************************************************************/
	if _cLinha  == "######"
		if mv_par05 = 4
			li++
			@ li, 000 psay "Tipo Linha: "+if(sz5->z5_TLinha="1","URBANO",if(sz5->z5_TLinha="2","ESPECIAL","RURAL"))
			li++
			li++
		endif
		@ li, 000 psay sz5 -> z5_linha     picture "@!"
		@ li, 008 psay "- "+posicione("SZ3",1,xFilial("SZ3") + sz5 -> z5_linha , "Z3_DESCRI" )
		li++
		_cTLinha := sz5->z5_tlinha
		_clinha  := sz5->z5_linha
		_dData   := sz5->z5_data
	endif
	if _dData <> sz5 -> z5_data .and. mv_par06==2
		@ li, 000 psay if(mv_par06=1,"Total","     ")
		ImpDet()
		li++
		If mv_par06 == 1
			li++
		endif
		_ndia0  := _ndia30 := _ndiapsg := _ndiaval := _ndiaisen := _ndiavlr := _ndiakin := _ndiakfi :=0
	endif
	if _cLinha <> sz5 -> z5_linha
		@ li, 000 psay "Total"
		_xDIFKM := (_ntotkfi-_ntotkin)
		if CNUMEMP $ "01010103"
			if _cTipo == "R"
				@ li, 030 psay "|"
				@ li, 031 psay _ntot0    				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _ntot30   				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _ntotpsg 				picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay _ntotval 				picture "999999999"
				@ li, 070 psay "|"
				@ li, 071 psay _ntotisen 				picture "999999999"
				@ li, 080 psay "|"
				@ li, 081 psay _ntotvlr 				picture "@E 9,999,999.99"
				@ li, 093 psay "|"
				@ li, 134 psay "|"
				@ li, 135 psay _xDIFKM             		picture "@E 999999999"
				@ li, 144 psay "|"
				@ li, 145 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
				@ li, 154 psay "|"
			else                                                         
				@ li, 030 psay "|"
				@ li, 031 psay _ntotpsg 				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _ntotval 				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _ntotisen 				picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay _ntotvlr 				picture "@E 9,999,999.99"
				@ li, 073 psay "|"
				@ li, 104 psay "|"
				@ li, 105 psay _xDIFKM             		picture "@E 999999999"
				@ li, 114 psay "|"
				@ li, 115 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
				@ li, 124 psay "|"
			endif
		elseif	CNUMEMP $ "01010104"
			@ li, 030 psay "|"
			@ li, 031 psay _ntotpsg 				picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay _ntotval 				picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay _nTtPe100 				picture "999999999"
			@ li, 060 psay "|"
			@ li, 061 psay _ntotisen 				picture "999999999"
			@ li, 070 psay "|"
			@ li, 071 psay _ntotvlr 				picture "@E 9,999,999.99"
			@ li, 083 psay "|"
			@ li, 114 psay "|"
			@ li, 115 psay _xDIFKM             		picture "@E 999999999"
			@ li, 124 psay "|"
			@ li, 125 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
			@ li, 134 psay "|"
		elseif	CNUMEMP $ "01010109;01010110"
			@ li, 030 psay "|"
			@ li, 031 psay _ntotpsg 				picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay _ntotval 				picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay _ntotisen 				picture "999999999"
			@ li, 060 psay "|"
			@ li, 061 psay _ntotvlr 				picture "@E 9,999,999.99"
			@ li, 073 psay "|"
			@ li, 104 psay "|"
			@ li, 105 psay _xDIFKM             		picture "@E 999999999"
			@ li, 114 psay "|"
			@ li, 115 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
			@ li, 124 psay "|"
		elseIf	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
			@ li, 030 psay "|"
			@ li, 031 psay _ntotpsg 				picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay _ntotval 				picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay _ntotvlr 				picture "@E 9,999,999.99"
			@ li, 063 psay "|"
			@ li, 094 psay "|"
			@ li, 095 psay _xDIFKM             		picture "@E 999999999"
			@ li, 104 psay "|"
			@ li, 105 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
			@ li, 114 psay "|"
		else
			@ li, 030 psay "|"
			@ li, 031 psay _ntotpsg 				picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay _ntotval 				picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay _ntotvlr 				picture "@E 9,999,999.99"
			@ li, 063 psay "|"
			@ li, 071 psay _xDIFKM             		picture "@E 999999999"
			@ li, 080 psay "|"
			@ li, 081 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
			@ li, 090 psay "|"
		endif
		li++
		_ntot0 := _ntot30 := _ntotpsg := _ntotval := _ntotisen := _ntotvlr := _ntotkin := _ntotkfi := _nTtPe100 := 0
		
		if _cTLinha <> sz5 -> z5_tlinha .and. mv_par05 == 4
			li++
			@ li, 000 psay "Total Tipo Linha: "+if(_cTLinha="1","URBANO",if(_cTLinha="2","ESPECIAL","RURAL"))
			_xDIFKM := (_nlinkfi-_nlinkin)
			if CNUMEMP $ "01010103"
				if _cTipo == "R"
					@ li, 030 psay "|"
					@ li, 031 psay _nlin0    				picture "999999999"
					@ li, 040 psay "|"
					@ li, 041 psay _nlin30   				picture "999999999"
					@ li, 050 psay "|"
					@ li, 051 psay _nlinpsg 				picture "999999999"
					@ li, 060 psay "|"
					@ li, 061 psay _nlinval 				picture "999999999"
					@ li, 070 psay "|"
					@ li, 071 psay _nlinisen 				picture "999999999"
					@ li, 080 psay "|"
					@ li, 081 psay _nlinvlr 				picture "@E 9,999,999.99"
					@ li, 093 psay "|"
					@ li, 134 psay "|"
					@ li, 135 psay _xDIFKM             		picture "@E 999999999"
					@ li, 144 psay "|"
					@ li, 145 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
					@ li, 154 psay "|"
				else
					@ li, 030 psay "|"
					@ li, 031 psay _nlinpsg 				picture "999999999"
					@ li, 040 psay "|"
					@ li, 041 psay _nlinval 				picture "999999999"
					@ li, 050 psay "|"
					@ li, 051 psay _nlinisen 				picture "999999999"
					@ li, 060 psay "|"
					@ li, 061 psay _nlinvlr 				picture "@E 9,999,999.99"
					@ li, 073 psay "|"
					@ li, 104 psay "|"
					@ li, 105 psay _xDIFKM             		picture "@E 999999999"
					@ li, 114 psay "|"
					@ li, 115 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
					@ li, 124 psay "|"
				endif
			elseif	CNUMEMP $ "01010104"
				@ li, 030 psay "|"
				@ li, 031 psay _nlinpsg 				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _nlinval 				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _nLiPe100 				picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay _nlinisen 				picture "999999999"
				@ li, 070 psay "|"
				@ li, 071 psay _nlinvlr 				picture "@E 9,999,999.99"
				@ li, 083 psay "|"
				@ li, 114 psay "|"
				@ li, 115 psay _xDIFKM             		picture "@E 999999999"
				@ li, 124 psay "|"
				@ li, 125 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
				@ li, 134 psay "|"
			elseif	CNUMEMP $ "01010109;01010110"
				@ li, 030 psay "|"
				@ li, 031 psay _nlinpsg 				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _nlinval 				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _nlinisen 				picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay _nlinvlr 				picture "@E 9,999,999.99"
				@ li, 073 psay "|"
				@ li, 104 psay "|"
				@ li, 105 psay _xDIFKM             		picture "@E 999999999"
				@ li, 114 psay "|"
				@ li, 115 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
				@ li, 124 psay "|"
			elseIf	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
				@ li, 030 psay "|"
				@ li, 031 psay _nlinpsg 				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _nlinval 				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _nlinvlr 				picture "@E 9,999,999.99"
				@ li, 063 psay "|"
				@ li, 094 psay "|"
				@ li, 095 psay _xDIFKM             		picture "@E 999999999"
				@ li, 104 psay "|"
				@ li, 105 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
				@ li, 114 psay "|"
			else
				@ li, 030 psay "|"
				@ li, 031 psay _nlinpsg 				picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay _nlinval 				picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay _nlinvlr 				picture "@E 9,999,999.99"
				@ li, 063 psay "|"
				@ li, 071 psay _xDIFKM             		picture "@E 999999999"
				@ li, 080 psay "|"
				@ li, 081 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
				@ li, 090 psay "|"
			endif
			li++
			_nlin0 := _nlin30 := _nlinpsg := _nlinval := _nlinisen := _nlinvlr := _nlinkin := _nlinkfi := _nLiPe100 := 0
			li++
			@ li, 000 psay "Tipo Linha: "+if(sz5->z5_TLinha="1","URBANO",if(sz5->z5_TLinha="2","ESPECIAL","RURAL"))
			li++
			li++
			_cTLinha := sz5 -> z5_tlinha
		endif
		
		li++
		@ li, 000 psay sz5 -> z5_linha     picture "@!"
		@ li, 008 psay "- "+posicione("SZ3",1,xFilial("SZ3") + sz5 -> z5_linha , "Z3_DESCRI" )
		li++
		_cLinha  := sz5 -> z5_linha
		_dData   := sz5 -> z5_data
	endif
	
	IF MV_PAR06 == 1
		@ li, 000 psay "|"
		@ li, 001 psay sz5 -> z5_data	picture "99/99/99"
		_xDIFKM := (sz5->z5_kmfim-sz5->z5_kmini)
		if CNUMEMP $ "01010103"
			If _cTipo == "R"
				@ li, 010 psay "|"
				@ li, 011 psay sz5 -> z5_roletai	picture "999999999"
				@ li, 020 psay "|"
				@ li, 021 psay sz5 -> z5_roletaf	picture "999999999"
				@ li, 030 psay "|"
				@ li, 031 psay sz5 -> z5_qtrur0		picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay sz5 -> z5_qtrur30	picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay sz5 -> z5_qtpsg		picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay sz5 -> z5_vtinfor	picture "999999999"
				@ li, 070 psay "|"
				@ li, 071 psay sz5 -> z5_isentos	picture "999999999"
				@ li, 080 psay "|"
				@ li, 081 psay sz5 -> z5_vlrarr		picture "@E 9,999,999.99"
				@ li, 093 psay "|"
				@ li, 094 psay sz5 -> z5_cod		picture "@!"
				@ li, 110 psay "|"
				@ li, 111 psay sz5 -> z5_kmini		picture "@E 999,999,999"
				@ li, 122 psay "|"
				@ li, 123 psay sz5 -> z5_kmfim		picture "@E 999,999,999"
				@ li, 134 psay "|"
				@ li, 135 psay _xDIFKM				picture "@E 999999999"
				@ li, 144 psay "|"
				@ li, 145 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
				@ li, 154 psay "|"
			Else
				@ li, 010 psay "|"
				@ li, 011 psay sz5 -> z5_roletai	picture "999999999"
				@ li, 020 psay "|"
				@ li, 021 psay sz5 -> z5_roletaf	picture "999999999"
				@ li, 030 psay "|"
				@ li, 031 psay sz5 -> z5_qtpsg		picture "999999999"
				@ li, 040 psay "|"
				@ li, 041 psay sz5 -> z5_vtinfor	picture "999999999"
				@ li, 050 psay "|"
				@ li, 051 psay sz5 -> z5_isentos	picture "999999999"
				@ li, 060 psay "|"
				@ li, 061 psay sz5 -> z5_vlrarr		picture "@E 9,999,999.99"
				@ li, 073 psay "|"
				@ li, 074 psay sz5 -> z5_cod		picture "@!"
				@ li, 080 psay "|"
				@ li, 081 psay sz5 -> z5_kmini		picture "@E 999,999,999"
				@ li, 092 psay "|"
				@ li, 093 psay sz5 -> z5_kmfim		picture "@E 999,999,999"
				@ li, 104 psay "|"
				@ li, 105 psay _xDIFKM				picture "@E 999999999"
				@ li, 114 psay "|"
				@ li, 115 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
				@ li, 124 psay "|"
			EndIf
		elseif	CNUMEMP $ "01010104"
			@ li, 010 psay "|"
			@ li, 011 psay sz5 -> z5_roletai		picture "999999999"
			@ li, 020 psay "|"
			@ li, 021 psay sz5 -> z5_roletaf		picture "999999999"
			@ li, 030 psay "|"
			@ li, 031 psay sz5 -> z5_qtpsg			picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay sz5 -> z5_vtinfor		picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay sz5->Z5_PE_100X			picture "999999999"
			@ li, 060 psay "|"
			@ li, 061 psay sz5 -> z5_isentos		picture "999999999"
			@ li, 070 psay "|"
			@ li, 071 psay sz5 -> z5_vlrarr			picture "@E 9,999,999.99"
			@ li, 083 psay "|"
			@ li, 084 psay sz5 -> z5_cod			picture "@!"
			@ li, 090 psay "|"
			@ li, 091 psay sz5 -> z5_kmini			picture "@E 999,999,999"
			@ li, 102 psay "|"
			@ li, 103 psay sz5 -> z5_kmfim			picture "@E 999,999,999"
			@ li, 114 psay "|"
			@ li, 115 psay _xDIFKM					picture "@E 999999999"
			@ li, 124 psay "|"
			@ li, 125 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
			@ li, 134 psay "|"
		Elseif CNUMEMP $ "01010109;01010110"
			@ li, 010 psay "|"
			@ li, 011 psay sz5 -> z5_roletai		picture "999999999"
			@ li, 020 psay "|"
			@ li, 021 psay sz5 -> z5_roletaf		picture "999999999"
			@ li, 030 psay "|"
			@ li, 031 psay sz5 -> z5_qtpsg			picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay sz5 -> z5_vtinfor		picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay sz5 -> z5_isentos		picture "999999999"
			@ li, 060 psay "|"
			@ li, 061 psay sz5 -> z5_vlrarr			picture "@E 9,999,999.99"
			@ li, 073 psay "|"
			@ li, 074 psay sz5 -> z5_cod			picture "@!"
			@ li, 080 psay "|"
			@ li, 081 psay sz5 -> z5_kmini			picture "@E 999,999,999"
			@ li, 092 psay "|"
			@ li, 093 psay sz5 -> z5_kmfim			picture "@E 999,999,999"
			@ li, 104 psay "|"
			@ li, 105 psay _xDIFKM					picture "@E 999999999"
			@ li, 114 psay "|"
			@ li, 115 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
			@ li, 124 psay "|"
		ElseIf	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
			@ li, 010 psay "|"
			@ li, 011 psay sz5 -> z5_roletai		picture "999999999"
			@ li, 020 psay "|"
			@ li, 021 psay sz5 -> z5_roletaf		picture "999999999"
			@ li, 030 psay "|"
			@ li, 031 psay sz5 -> z5_qtpsg			picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay sz5 -> z5_vtinfor		picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay sz5 -> z5_vlrarr			picture "@E 9,999,999.99"
			@ li, 063 psay "|"
			@ li, 064 psay sz5 -> z5_cod			picture "@!"
			@ li, 070 psay "|"
			@ li, 071 psay sz5 -> z5_kmini			picture "@E 999,999,999"
			@ li, 082 psay "|"
			@ li, 083 psay sz5 -> z5_kmfim			picture "@E 999,999,999"
			@ li, 094 psay "|"
			@ li, 095 psay _xDIFKM					picture "@E 999999999"
			@ li, 104 psay "|"
			@ li, 105 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
			@ li, 114 psay "|"
		Else
			@ li, 010 psay "|"
			@ li, 011 psay sz5 -> z5_roletai		picture "999999999"
			@ li, 020 psay "|"
			@ li, 021 psay sz5 -> z5_roletaf		picture "999999999"
			@ li, 030 psay "|"
			@ li, 031 psay sz5 -> z5_qtpsg			picture "999999999"
			@ li, 040 psay "|"
			@ li, 041 psay sz5 -> z5_vtinfor		picture "999999999"
			@ li, 050 psay "|"
			@ li, 051 psay sz5 -> z5_vlrarr			picture "@E 9,999,999.99"
			@ li, 063 psay "|"
			@ li, 064 psay sz5 -> z5_cod			picture "@!"
			@ li, 070 psay "|"
			@ li, 071 psay _xDIFKM					picture "@E 999999999"
			@ li, 080 psay "|"
			@ li, 081 psay U__Ipk(_xDIFKM,sz5->z5_qtpsg)	picture "@E 999.99"
			@ li, 090 psay "|"
		EndIf
		li++
	EndIf
	_cTLinha := sz5 -> z5_tlinha
	_cLinha  := sz5 -> z5_linha
	_dData   := sz5 -> z5_data
	
	_ndia0    := _ndia0    + sz5 -> z5_qtrur0
	_ndia30   := _ndia30   + sz5 -> z5_qtrur30
	_ndiapsg  := _ndiapsg  + sz5 -> z5_qtpsg
	_ndiaval  := _ndiaval  + sz5 -> z5_vtinfor
	_ndiaisen := _ndiaisen + sz5 -> z5_isentos
	_ndiavlr  := _ndiavlr  + sz5 -> z5_vlrarr
	_ndiakin  := _ndiakin  + sz5 -> z5_kmini
	_ndiakfi  := _ndiakfi  + sz5 -> z5_kmfim
	
	_ntot0    := _ntot0    + sz5 -> z5_qtrur0
	_ntot30   := _ntot30   + sz5 -> z5_qtrur30
	_ntotpsg  := _ntotpsg  + sz5 -> z5_qtpsg
	_ntotval  := _ntotval  + sz5 -> z5_vtinfor
	_ntotisen := _ntotisen + sz5 -> z5_isentos
	_ntotvlr  := _ntotvlr  + sz5 -> z5_vlrarr
	_ntotkin  := _ntotkin  + sz5 -> z5_kmini
	_ntotkfi  := _ntotkfi  + sz5 -> z5_kmfim
	_nTtPe100 := _nTtPe100 + SZ5->Z5_PE_100X
	
	_nlin0    := _nlin0    + sz5 -> z5_qtrur0
	_nlin30   := _nlin30   + sz5 -> z5_qtrur30
	_nlinpsg  := _nlinpsg  + sz5 -> z5_qtpsg
	_nlinval  := _nlinval  + sz5 -> z5_vtinfor
	_nlinisen := _nlinisen + sz5 -> z5_isentos
	_nlinvlr  := _nlinvlr  + sz5 -> z5_vlrarr
	_nlinkin  := _nlinkin  + sz5 -> z5_kmini
	_nlinkfi  := _nlinkfi  + sz5 -> z5_kmfim
	_nLiPe100 := _nLiPe100 + SZ5->Z5_PE_100X
	
	_nger0    := _nger0    + sz5 -> z5_qtrur0
	_nger30   := _nger30   + sz5 -> z5_qtrur30
	_ngerpsg  := _ngerpsg  + sz5 -> z5_qtpsg
	_ngerval  := _ngerval  + sz5 -> z5_vtinfor
	_ngerisen := _ngerisen + sz5 -> z5_isentos
	_ngervlr  := _ngervlr  + sz5 -> z5_vlrarr
	_ngerkin  := _ngerkin  + sz5 -> z5_kmini
	_ngerkfi  := _ngerkfi  + sz5 -> z5_kmfim
	_nGePe100 := _nGePe100 + SZ5->Z5_PE_100X
	
	If (_ndia0+_ndia30+_ndiapsg+_ndiaval+_ndiaisen+_ndiavlr) > 0
		if _dData <> sz5 -> z5_data .and. mv_par06==2
			@ li, 000 psay if(mv_par06=1,"Total","     ")
			ImpDet()
			li++
			If mv_par06 == 1
				li++
			endif
			_ndia0  := _ndia30 := _ndiapsg := _ndiaval := _ndiaisen := _ndiavlr := _ndiakin := _ndiakfi :=0
		endif
	EndIf

	dbselectarea("SZ5")
	dbskip()
enddo

_xDIFKM := (_ntotkfi-_ntotkin)
@ li, 000 psay "Total"
if CNUMEMP $ "01010103"
	if _cTipo == "R"
		@ li, 030 psay "|"
		@ li, 031 psay _ntot0   				picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _ntot30  				picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _ntotpsg 				picture "999999999"
		@ li, 060 psay "|"
		@ li, 061 psay _ntotval	 				picture "999999999"
		@ li, 070 psay "|"
		@ li, 071 psay _ntotisen				picture "999999999"
		@ li, 080 psay "|"
		@ li, 081 psay _ntotvlr 				picture "@E 9,999,999.99"
		@ li, 093 psay "|"
		@ li, 134 psay "|"
		@ li, 135 psay _xDIFKM             		picture "@E 999999999"
		@ li, 144 psay "|"
		@ li, 145 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
		@ li, 154 psay "|"
	else
		@ li, 030 psay "|"
		@ li, 031 psay _ntotpsg 				picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _ntotval	 				picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _ntotisen				picture "999999999"
		@ li, 060 psay "|"
		@ li, 061 psay _ntotvlr 				picture "@E 9,999,999.99"
		@ li, 073 psay "|"
		@ li, 104 psay "|"
		@ li, 105 psay _xDIFKM             		picture "@E 999999999"
		@ li, 114 psay "|"
		@ li, 115 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
		@ li, 124 psay "|"
	endif
elseif CNUMEMP $ "01010104"
	@ li, 030 psay "|"
	@ li, 031 psay _ntotpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ntotval	 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nTtPe100 				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _ntotisen				picture "999999999"
	@ li, 070 psay "|"
	@ li, 071 psay _ntotvlr 				picture "@E 9,999,999.99"
	@ li, 083 psay "|"
	@ li, 114 psay "|"
	@ li, 115 psay _xDIFKM             		picture "@E 999999999"
	@ li, 124 psay "|"
	@ li, 125 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
	@ li, 134 psay "|"
elseif CNUMEMP $ "01010109;01010110"
	@ li, 030 psay "|"
	@ li, 031 psay _ntotpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ntotval	 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ntotisen				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _ntotvlr 				picture "@E 9,999,999.99"
	@ li, 073 psay "|"
	@ li, 104 psay "|"
	@ li, 105 psay _xDIFKM             		picture "@E 999999999"
	@ li, 114 psay "|"
	@ li, 115 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
	@ li, 124 psay "|"
elseif	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
	@ li, 030 psay "|"
	@ li, 031 psay _ntotpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ntotval 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ntotvlr 				picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 094 psay "|"
	@ li, 095 psay _xDIFKM             		picture "@E 999999999"
	@ li, 104 psay "|"
	@ li, 105 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
	@ li, 114 psay "|"
else
	@ li, 030 psay "|"
	@ li, 031 psay _ntotpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ntotval 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ntotvlr 				picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 071 psay _xDIFKM             		picture "@E 999999999"
	@ li, 080 psay "|"
	@ li, 081 psay U__Ipk(_xDIFKM,_ntotpsg) picture "@E 999.99"
	@ li, 090 psay "|"
endif
li++
li++
If li>65
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
Endif
@ li, 000 psay "Total Tipo Linha: "+if(_cTLinha="1","URBANO",if(_cTLinha="2","ESPECIAL","RURAL"))
_xDIFKM := (_nlinkfi-_nlinkin)
if CNUMEMP $ "01010103"
	if _cTipo == "R"
		@ li, 030 psay "|"
		@ li, 031 psay _nlin0    				picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _nlin30   				picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _nlinpsg 				picture "999999999"
		@ li, 061 psay "|"
		@ li, 061 psay _nlinval 				picture "999999999"
		@ li, 070 psay "|"
		@ li, 071 psay _nlinisen 				picture "999999999"
		@ li, 080 psay "|"
		@ li, 081 psay _nlinvlr 				picture "@E 9,999,999.99"
		@ li, 093 psay "|"
		@ li, 134 psay "|"
		@ li, 135 psay _xDIFKM             		picture "@E 999999999"
		@ li, 144 psay "|"
		@ li, 145 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
		@ li, 154 psay "|"
	else
		@ li, 030 psay "|"
		@ li, 031 psay _nlinpsg 				picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _nlinval 				picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _nlinisen 				picture "999999999"
		@ li, 060 psay "|"
		@ li, 061 psay _nlinvlr 				picture "@E 9,999,999.99"
		@ li, 073 psay "|"
		@ li, 104 psay "|"
		@ li, 105 psay _xDIFKM             		picture "@E 999999999"
		@ li, 114 psay "|"
		@ li, 115 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
		@ li, 124 psay "|"
	endif
elseif CNUMEMP $ "01010104"
	@ li, 030 psay "|"
	@ li, 031 psay _nlinpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _nlinval	 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nLiPe100 				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _nlinisen				picture "999999999"
	@ li, 070 psay "|"
	@ li, 071 psay _nlinvlr 				picture "@E 9,999,999.99"
	@ li, 083 psay "|"
	@ li, 114 psay "|"
	@ li, 115 psay _xDIFKM             		picture "@E 999999999"
	@ li, 124 psay "|"
	@ li, 125 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
	@ li, 134 psay "|"
elseif CNUMEMP $ "01010109;01010110"
	@ li, 030 psay "|"
	@ li, 031 psay _nlinpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _nlinval 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nlinisen 				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _nlinvlr 				picture "@E 9,999,999.99"
	@ li, 073 psay "|"
	@ li, 104 psay "|"
	@ li, 105 psay _xDIFKM             		picture "@E 999999999"
	@ li, 114 psay "|"
	@ li, 115 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
	@ li, 124 psay "|"
elseif	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
	@ li, 030 psay "|"
	@ li, 031 psay _nlinpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _nlinval 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nlinvlr 				picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 094 psay "|"
	@ li, 095 psay _xDIFKM             		picture "@E 999999999"
	@ li, 104 psay "|"
	@ li, 105 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
	@ li, 114 psay "|"
else
	@ li, 030 psay "|"
	@ li, 031 psay _nlinpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _nlinval 				picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nlinvlr 				picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 071 psay _xDIFKM             		picture "@E 999999999"
	@ li, 080 psay "|"
	@ li, 081 psay U__Ipk(_xDIFKM,_nlinpsg) picture "@E 999.99"
	@ li, 090 psay "|"
endif
li++
li++
If li>65
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
Endif
_xDIFKM := (_ngerkfi-_ngerkin)
@ li, 000 psay "Geral"
if CNUMEMP $ "01010103"
	if _cTipo == "R"
		@ li, 030 psay "|"
		@ li, 031 psay _nger0					picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _nger30					picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _ngerpsg					picture "999999999"
		@ li, 060 psay "|"
		@ li, 061 psay _ngerval					picture "999999999"
		@ li, 070 psay "|"
		@ li, 071 psay _ngerisen				picture "999999999"
		@ li, 080 psay "|"
		@ li, 081 psay _ngervlr					picture "@E 9,999,999.99"
		@ li, 093 psay "|"
		@ li, 134 psay "|"
		@ li, 135 psay _xDIFKM					picture "@E 999999999"
		@ li, 144 psay "|"
		@ li, 145 psay U__Ipk(_xDIFKM,_ngerpsg)	picture "@E 999.99"
		@ li, 154 psay "|"
	else
		@ li, 030 psay "|"
		@ li, 031 psay _ngerpsg					picture "999999999"
		@ li, 040 psay "|"
		@ li, 041 psay _ngerval					picture "999999999"
		@ li, 050 psay "|"
		@ li, 051 psay _ngerisen				picture "999999999"
		@ li, 060 psay "|"
		@ li, 061 psay _ngervlr					picture "@E 9,999,999.99"
		@ li, 073 psay "|"
		@ li, 104 psay "|"
		@ li, 105 psay _xDIFKM					picture "@E 999999999"
		@ li, 114 psay "|"
		@ li, 115 psay U__Ipk(_xDIFKM,_ngerpsg) picture "@E 999.99"
		@ li, 124 psay "|"
	endif
elseif CNUMEMP $ "01010104"
	@ li, 030 psay "|"
	@ li, 031 psay _ngerpsg 				picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ngerval					picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _nGePe100				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _ngerisen				picture "999999999"
	@ li, 070 psay "|"
	@ li, 071 psay _ngervlr					picture "@E 9,999,999.99"
	@ li, 083 psay "|"
	@ li, 114 psay "|"
	@ li, 115 psay _xDIFKM					picture "@E 999999999"
	@ li, 124 psay "|"
	@ li, 125 psay U__Ipk(_xDIFKM,_ngerpsg)	picture "@E 999.99"
	@ li, 134 psay "|"
elseif CNUMEMP $ "01010109;01010110"
	@ li, 030 psay "|"
	@ li, 031 psay _ngerpsg					picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ngerval					picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ngerisen				picture "999999999"
	@ li, 060 psay "|"
	@ li, 061 psay _ngervlr					picture "@E 9,999,999.99"
	@ li, 073 psay "|"
	@ li, 104 psay "|"
	@ li, 105 psay _xDIFKM					picture "@E 999999999"
	@ li, 114 psay "|"
	@ li, 115 psay U__Ipk(_xDIFKM,_ngerpsg)	picture "@E 999.99"
	@ li, 124 psay "|"
elseif	CNUMEMP $ "01010101|01010105|01010106|01010107|01170100|"
	@ li, 030 psay "|"
	@ li, 031 psay _ngerpsg					picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ngerval					picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ngervlr					picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 094 psay "|"
	@ li, 095 psay _xDIFKM					picture "@E 999999999"
	@ li, 104 psay "|"
	@ li, 105 psay U__Ipk(_xDIFKM,_ngerpsg)	picture "@E 999.99"
	@ li, 114 psay "|"
else
	@ li, 030 psay "|"
	@ li, 031 psay _ngerpsg					picture "999999999"
	@ li, 040 psay "|"
	@ li, 041 psay _ngerval					picture "999999999"
	@ li, 050 psay "|"
	@ li, 051 psay _ngervlr					picture "@E 9,999,999.99"
	@ li, 063 psay "|"
	@ li, 071 psay _xDIFKM					picture "@E 999999999"
	@ li, 080 psay "|"
	@ li, 081 psay U__Ipk(_xDIFKM,_ngerpsg)	picture "@E 999.99"
	@ li, 090 psay "|"
endif

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o IPK                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function _IPK(_nKMPER,_nQTDPAS)

Local _nIPK := 0

If _nKMPER < 0
	_nKMPER := 0
Endif

_nIPK := (_nQTDPAS / _nKMPER )

Return(_nIPK)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Linha Detalhe                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function IMPDET()

@ li, 006 psay "|"
@ li, 010 psay _dData              picture "99/99/99"
@ li, 020 psay "|"
_xDIFKM := (_ndiakfi-_ndiakin)
if CNUMEMP $ "01010103"
	if _cTipo == "R"
		@ li, 045 psay _ndia0    				picture "9999999"
		@ li, 054 psay _ndia30   				picture "9999999"
		@ li, 063 psay _ndiapsg 				picture "9999999"
		@ li, 071 psay _ndiaval 				picture "9999999"
		@ li, 079 psay _ndiaisen 				picture "9999999"
		@ li, 087 psay _ndiavlr 				picture "@E 9,999,999.99"
		@ li, 114 psay _xDIFKM             		picture "@E 999999"
		@ li, 122 psay U__Ipk(_xDIFKM,_ndiapsg) picture "@E 99,999.99"
	else
		@ li, 052 psay _ndiapsg 				picture "9999999"
		@ li, 062 psay _ndiaval 				picture "9999999"
		@ li, 078 psay _ndiaisen 				picture "99999"
		@ li, 084 psay _ndiavlr 				picture "@E 9,999,999.99"
		@ li, 112 psay _xDIFKM             		picture "@E 999999"
		@ li, 122 psay U__Ipk(_xDIFKM,_ndiapsg) picture "@E 99,999.99"
	endif
elseif CNUMEMP $ "01010104"
	@ li, 052 psay _ndiapsg 				picture "999999999"
	@ li, 062 psay _ndiaval 				picture "999999999"
	@ li, 072 psay _nDiPe100 				picture "999999999"
	@ li, 082 psay _ndiaisen 				picture "999999999"
	@ li, 092 psay _ndiavlr 				picture "@E 9,999,999.99"
	@ li, 112 psay _xDIFKM             		picture "@E 999999999"
	@ li, 122 psay U__Ipk(_xDIFKM,_ndiapsg) picture "@E 99,999.99"
elseif CNUMEMP $ "01010109;01010110"
	@ li, 052 psay _ndiapsg 				picture "999999999"
	@ li, 062 psay _ndiaval 				picture "999999999"
	@ li, 078 psay _ndiaisen 				picture "999999999"
	@ li, 084 psay _ndiavlr 				picture "@E 9,999,999.99"
	@ li, 112 psay _xDIFKM             		picture "@E 999999999"
	@ li, 122 psay U__Ipk(_xDIFKM,_ndiapsg) picture "@E 99,999.99"
else
	@ li, 061 psay _ndiapsg 				picture "9999999"
	@ li, 076 psay _ndiaval 				picture "9999999"
	@ li, 089 psay _ndiavlr 				picture "@E 9,999,999.99"
	@ li, 114 psay _xDIFKM             		picture "@E 999999"
	@ li, 122 psay U__Ipk(_xDIFKM,_ndiapsg) picture "@E 99,999.99"
endif

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Linha  de     ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","SZ3","","","","",""})
AADD(aRegs,{cPerg,"02","Linha ate     ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","SZ3","","","","",""})
AADD(aRegs,{cPerg,"03","Data   de     ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data  ate     ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Tipo de Linha ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Urbano","","","","","Especial","","","","","Rural","","","","","Todas","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Tipo Relatorio?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})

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

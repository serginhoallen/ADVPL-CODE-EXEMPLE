#include "rwmake.ch"


/*/{Protheus.doc} ML_RESM
Relatorio do resumo mensal - urbano
@author Stadtbus
@since 01/08/2006
@version 1.0
@table SZ5,SX1
/*/user function ML_RESM()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_RESM  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio do resumo mensal - urbano                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³09/10/2013³ Dario Jr      ³INCLUSÃO DOS CAMPOS IDOSOS 60-64a E         ³±±
±±³          ³                ESCOLAR 100% NO CÁLCULO DA COLUNA 'ISENTOS' ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Periodo  de                                  ³
//³ mv_par02     // Periodo ate                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ5"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "do resumo mensal de passageiros,passes e pagantes"
cDesc3  := ""
tamanho := "M"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLRESM",Len(SX1->X1_GRUPO))
titulo  := "Resumo Mensal - Urbano ("+alltrim(SM0->M0_FILIAL)+")"
wnrel   := "ML_RESM"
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
Do Case
	Case CNUMEMP $ "01010100"																															/**/
		cabec1:="Data           Passageiros            Passes      Isentos      Pagantes             Valor                     Quilom.       IPK    "	/**///"Data         Passageiros    Isentos      Total         Passes       Pagantes   Valor       Quilom.     IPK "						/**/
	Case CNUMEMP $ "01010103"
		cabec1:="Data         Passageiros     Isentos      Total      Passes        Pagantes           Valor                 Quilom.       IPK    "
	Case CNUMEMP $ "01010104"
		cabec1:="Data           Passageiros   Isentos    Total    Passes   Pagantes                   Valor                   Quilom.      IPK    "
	Case CNUMEMP $ "01010106"																															/**/
		cabec1:="Data         Passageiros    Isentos 100%      Integrações      Total         Passes       Pagantes   Valor       Quilom.     IPK "	/**/
	Case CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"	//	Cachoeirinha;Rosario do Sul;Luiz Eduardo Magalhães;Teutônia 										/**/
		cabec1:="Data         Passageiros    Isentos        Passes             Pagantes            Valor                      Quilom.     IPK "		/**/
	Otherwise	
		cabec1:="Data         Passageiros              Passes                 Pagantes             Valor                     Quilom.       IPK    "	/**/
endCase

cabec2:=""
// Cria arquivo temporario
aCampos := {}

AADD(aCampos,{"TRB_DATA"   ,"D",08,0})     // Data
AADD(aCampos,{"TRB_TLINHA" ,"C",01,0})     // Tipo de Linha
AADD(aCampos,{"TRB_PSGE"   ,"N",12,2})     // Numero de passageiros
AADD(aCampos,{"TRB_ISEN"   ,"N",12,2})     // Numero de isentos
AADD(aCampos,{"TRB_PASS"   ,"N",12,2})     // Numero de passes
AADD(aCampos,{"TRB_VLRAR"  ,"N",12,2})     // Valor Arrecadado
AADD(aCampos,{"TRB_KM"     ,"N",12,2})     // KM Percorrida
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/	AADD(aCampos,{"TRB_INTEG"   ,"N",12,2})     // Numero de Integrações			/**/
/**/	AADD(aCampos,{"TRB_TOTAL"	,"N",12,2})     // Total Passes + Pagantes			/**/
/**/	AADD(aCampos,{"TRB_PAGTE"	,"N",12,2})     // Numero de Pagantes				/**/
/* 																						  */
/******************************************************************************************/
/* Alterado em 02/10/2014 por Dario Jr													  */
/**/	If	cNumEmp	=	"01010104"															/**/
/**/		AADD(aCampos,{"TRB_PE100X"   ,"N",12,2})     // Passe Escolar 100%			/**/
/**/	EndIf																			/**/
/******************************************************************************************/

cAlias  := "TRB"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)
cArqTRB1:=Substr(cArqTRB,1,7)+"1"
cArqTRB2:=Substr(cArqTRB,1,7)+"2"

dbselectarea("TRB")
Index on dtos(TRB_DATA)+TRB_TLINHA to &cArqTRB1

IndRegua("TRB",cArqTrb,"dtos(TRB_DATA)+TRB_TLINHA")

aTLinha := {}
aTotal1 := {}
aTotal2 := {}
aTotal3 := {}
aTotal4 := {}
aTotal5 := {}

aTotal6 := {}
aTotal7 := {}
aTotal8 := {}
aTotal9 := {}




dbselectarea("SZ5")
dbsetorder(3)
dbseek(xFilial("SZ5") + dtos( mv_par01) , .t. )
do while ! eof () .and. z5_filial + dtos(z5_data) <= xFilial("SZ5") + dtos(mv_par02)

	dbselectarea("TRB")
	if dbseek( dtos(sz5 -> z5_data) + sz5 -> z5_tlinha )
		reclock("TRB", .f. )
	else
		reclock("TRB", .t. )
	endif
	
	TRB_DATA	:= sz5 -> z5_data
	TRB_TLINHA	:= sz5 -> z5_tlinha
	TRB_PSGE	:= TRB_PSGE  + sz5 -> z5_qtpsg
	nSubtrai	:= (SZ5->Z5_VTINFOR + SZ5->Z5_ISENTOS + SZ5->Z5_PETC2)
	TRB_INTEG	:= TRB_INTEG + SZ5->Z5_INTEGR
	TRB_TOTAL	:= TRB_TOTAL + (sz5->z5_qtpsg - sz5->z5_isentos - SZ5->Z5_INTEGR)
	TRB_PAGTE	:= TRB_PAGTE + (sz5->z5_qtpsg - (sz5->z5_isentos - SZ5->Z5_INTEGR - sz5->z5_vtinfor)) - SZ5->Z5_INTEGR
	TRB_PASS	:= TRB_PASS  + sz5 -> z5_vtinfor
	TRB_VLRAR	:= TRB_VLRAR + sz5 -> z5_vlrarr
	TRB_KM		:= TRB_KM    + (sz5->z5_KMFIM - sz5->z5_KMINI)

	/******************************************************************************************/
	/* Alterado em 09/10/2013 por Dario Jr													  */
	/**/IF CNUMEMP $ "01010105|01010107|01170100|"															/**/
	/**/	TRB_ISEN	:= TRB_ISEN  + sz5->z5_isentos + SZ5->Z5_ID_100X + SZ5->Z5_PE_100X	/**/
	/**/ELSE																				/**/
	/**/	TRB_ISEN	:= TRB_ISEN  + sz5->z5_isentos										/**/
	/**/ENDIF																				/**/
	/******************************************************************************************/
	/* Alterado em 02/10/2014 por Dario Jr													  */
	/**/If	cNumEmp	=	"01010104"																/**/
	/**/	TRB_PE100X	:=	TRB_PE100X	+	SZ5->Z5_PE_100X									/**/
	/**/EndIf																				/**/
	/******************************************************************************************/


	msunlock()
	
	I := Ascan(aTLinha,SZ5->Z5_TLINHA)
	If I != 0
		aTotal1[I] := aTotal1[I] + SZ5->Z5_QTPSG
		aTotal2[I] := aTotal2[I] + SZ5->Z5_VTINFOR
		aTotal3[I] := aTotal3[I] + SZ5->Z5_VLRARR
		/******************************************************************************************/
		/* Alterado em 16/10/2013 por Dario Jr													  */
		/**/IF CNUMEMP $ "01010105|01010107|01170100|"															/**/
		/**/	aTotal4[I] := aTotal4[I] + SZ5->Z5_ISENTOS + SZ5->Z5_ID_100X + SZ5->Z5_PE_100X	/**/
		/**/ELSE																				/**/
		/**/	aTotal4[I] := aTotal4[I] + SZ5->Z5_ISENTOS										/**/
		/**/ENDIF																				/**/
		/******************************************************************************************/
		aTotal5[I] := aTotal5[I] + (SZ5->Z5_KMFIM - SZ5->Z5_KMINI)
		aTotal6[I] := aTotal6[I] + SZ5->Z5_INTEGR
		aTotal7[I] := aTotal7[I] + /*SZ5->Z5_VTINFOR + */(SZ5->Z5_QTPSG - (sz5->z5_isentos + SZ5->Z5_INTEGR))
		aTotal8[I] := aTotal8[I] + SZ5->Z5_QTPSG - (sz5->z5_isentos + SZ5->Z5_INTEGR) - sz5->z5_vtinfor
		/******************************************************************************************/
		/* Alterado em 02/10/2014 por Dario Jr													  */
		/**/If	cNumEmp	=	"01010104"																/**/
		/**/	aTotal9[I] := aTotal9[I] + SZ5->Z5_PE_100X										/**/
		/**/EndIf																				/**/
		/******************************************************************************************/
	Else
		Aadd (aTLinha   ,SZ5->Z5_TLINHA)
		Aadd (aTotal1   ,SZ5->Z5_QTPSG)
		Aadd (aTotal2   ,SZ5->Z5_VTINFOR)
		Aadd (aTotal3   ,SZ5->Z5_VLRARR)
		/******************************************************************************************/
		/* Alterado em 16/10/2013 por Dario Jr													  */
		/**/IF CNUMEMP $ "01010105|01010107|01170100|"															/**/
		/**/	Aadd (aTotal4   ,SZ5->Z5_ISENTOS + SZ5->Z5_ID_100X + SZ5->Z5_PE_100X)			/**/
		/**/ELSE																				/**/
		/**/	Aadd (aTotal4   ,SZ5->Z5_ISENTOS)												/**/
		/**/ENDIF																				/**/
		/******************************************************************************************/
		Aadd (aTotal5   ,(SZ5->Z5_KMFIM - SZ5->Z5_KMINI))
		Aadd (aTotal6   ,SZ5->Z5_INTEGR)
		Aadd (aTotal7   ,SZ5->Z5_QTPSG - (sz5->z5_isentos + SZ5->Z5_INTEGR))
		Aadd (aTotal8   ,SZ5->Z5_QTPSG - (sz5->z5_isentos + SZ5->Z5_INTEGR) - sz5->z5_vtinfor)
		/******************************************************************************************/
		/* Alterado em 02/10/2014 por Dario Jr													  */
		/**/If	cNumEmp	=	"01010104"																/**/
		/**/	Aadd (aTotal9   ,SZ5->Z5_PE_100X)												/**/
		/**/EndIf																				/**/
		/******************************************************************************************/
	EndIf
	
	dbselectarea("SZ5")
	dbskip()
enddo

// Impressao do relatorio
_nd01:=_nd02:=_nd03:=_nd04:=_nd05:=_nd06:=0
_nt01:=_nt02:=_nt03:=_nt04:=_nt05:=_nt06:=0
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/_nd07:=_nd08:=_nd09:=_nd10:=0														/**/
/**/_nt07:=_nt08:=_nt09:=_nt10:=0														/**/
/* 																						  */
/******************************************************************************************/
_dData   := CTOD("01/01/01")

dbselectArea("TRB")
dbgotop()
do while !eof()
	incregua()
	
	if li > 65
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	
	if _dData <> trb_data
		if _dData != CTOD("01/01/01")
			@ li, 000 psay _dData

		/******************************************************************************************/
		/* Alterado em 06/02/2013 por Dario Jr													  */
		/**/IF CNUMEMP $ "01010100"																	/**/
		/**/	@ li, 015 psay _nd01 				picture "@E 99999999"						/**/
		/**/	@ li, 035 psay _nd02 				picture "@E 99999999"						/**/
		/**/	@ li, 049 psay _nd05				picture "@E 99999999"						/**/
		/**/	@ li, 061 psay _nd03 				picture "@E 99999999"						/**/
		/**/	@ li, 081 psay _nd04 				picture "@E 999,999.99"						/**/
		/**/	@ li, 109 psay _nd06 				picture "@E 999999"							/**/
		/**/	@ li, 117 psay U__Ipk(_nd06,_nd01)	picture "@E 99,999.99"						/**/
		/******************************************************************************************/
		ELSEIF CNUMEMP $ "01010103"
				@ li, 015 psay _nd01 				picture "@E 99999999"
				@ li, 027 psay _nd05 				picture "@E 99999999"
				@ li, 039 psay (_nd01-_nd05) 		picture "@E 99999999"
				@ li, 051 psay _nd02 				picture "@E 99999999"
				@ li, 067 psay _nd03 				picture "@E 99999999"
		/******************************************************************************************/
		/* Alterado em 02/10/2014 por Dario Jr													  */
		/**/ELSEIF CNUMEMP $ "01010104"																/**/
		/**/	@ li, 015 psay _nd01 				picture "@E 99999999"						/**/
		/**/	@ li, 025 psay _nd05 				picture "@E 99999999"						/**/
		///**/	@ li, 035 psay _nd10 				picture "@E 99999999"						/**/
		/**/	@ li, 035 psay (_nd01-_nd05) 		picture "@E 99999999"						/**/
		/**/	@ li, 045 psay (_nd02 + _nd10) 		picture "@E 99999999"						/**/
		/**/	@ li, 055 psay (_nd03 - _nd10)		picture "@E 99999999"						/**/
		/******************************************************************************************/
		/* Alterado em 21/03/2012 por Dario Jr													  */
		/**/ELSEIF CNUMEMP $ "01010106"																/**/
		/**/	@ li, 015 psay _nd01 				picture "@E 99999999"						/**/
		/**/	@ li, 032 psay _nd05 				picture "@E 99999999"						/**/
		/**/	@ li, 049 psay _nd07				picture "@E 99999999"						/**/
		/**/	@ li, 060 psay _nd08 				picture "@E 99999999"						/**/
		/**/	@ li, 074 psay _nd02 				picture "@E 99999999"						/**/
		/**/	@ li, 088 psay _nd03 				picture "@E 99999999"						/**/
		/**/	@ li, 098 psay _nd04 				picture "@E 999,999.99"						/**/
		/**/	@ li, 112 psay _nd06 				picture "@E 999999"							/**/
		/**/	@ li, 119 psay U__Ipk(_nd06,_nd01)	picture "@E 99,999.99"						/**/
		/**/ELSEIF CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"												/**/
				@ li, 015 psay _nd01 				picture "@E 99999999"
				@ li, 025 psay _nd05 				picture "@E 99999999"
				@ li, 040 psay _nd02 				picture "@E 99999999"
				@ li, 061 psay _nd03 				picture "@E 99999999"
			ELSE
				@ li, 015 psay _nd01 				picture "@E 99999999"
				@ li, 035 psay _nd02 				picture "@E 99999999"
				@ li, 061 psay _nd03 				picture "@E 99999999"
		/**/ENDIF																				/**/
		Endif
	/**/If !CNUMEMP $ "01010100;01010106"																/**/
			@ li, 081 psay _nd04 					picture "@E 999,999.99"
			@ li, 109 psay _nd06 					picture "@E 999999"	
			@ li, 117 psay U__Ipk(_nd06,_nd01)    	picture "@E 99,999.99"
	/**/Endif																				/**/
	/*																						  */
	/******************************************************************************************/
		li++
		li++
	//endif
		_nd01:=_nd02:=_nd03:=_nd04:=_nd05:=_nd06:=0
		/******************************************************************************************/
		/* Alterado em 21/03/2012 por Dario Jr													  */
		/**/_nd07:=_nd08:=_nd09:=_nd10:=0														/**/
		/*																						  */
		/******************************************************************************************/
		_dData := trb_data
	endif
	
	_pagante := Abs(trb_psge - trb_isen - trb_pass)
	If mv_par03 == 1
		@ li, 000 psay if(trb_tlinha="1","URBANO",if(trb_tlinha="2","ESPECIAL","RURAL"))
		Do Case
		Case CNUMEMP $ "01010103"
			@ li, 015 psay trb_psge  			picture "@E 99999999"
			@ li, 027 psay trb_isen  			picture "@E 99999999"
			@ li, 039 psay (trb_psge-trb_isen) 	picture "@E 99999999"
			@ li, 051 psay trb_pass  			picture "@E 99999999"
			@ li, 067 psay _pagante  			picture "@E 99999999"
	/******************************************************************************************/
	/* Alterado em 02/10/2014 por Dario Jr													  */
	/**/Case CNUMEMP $ "01010104"																/**/
	/**/	@ li, 015 psay trb_psge  			picture "@E 99999999"						/**/
	/**/	@ li, 025 psay trb_isen  			picture "@E 99999999"						/**/
	///**/	@ li, 035 psay TRB_PE100X  			picture "@E 99999999"						/**/
	/**/	@ li, 035 psay (trb_psge-trb_isen) 	picture "@E 99999999"						/**/
	/**/	@ li, 045 psay (trb_pass+TRB_PE100X)picture "@E 99999999"						/**/
	/**/	@ li, 055 psay (_pagante-TRB_PE100X)picture "@E 99999999"						/**/
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/Case CNUMEMP $ "01010106"																/**/
	/**/	//_total 	 := Abs(trb_psge - (trb_isen + TRB_INTEG))							/**/
	/**/	_pagante := Abs(TRB_TOTAL - trb_pass)		   									/**/
	/**/	@ li, 015 psay trb_psge  			picture "@E 99999999"						/**/
	/**/	@ li, 032 psay trb_isen  			picture "@E 99999999"						/**/
	/**/																					/**/
	/**/	@ li, 049 psay TRB_INTEG  			picture "@E 99999999"						/**/
	/**/	@ li, 060 psay TRB_TOTAL			picture "@E 99999999"						/**/
	/**/																					/**/
	/**/	@ li, 074 psay trb_pass  			picture "@E 99999999"						/**/
	/**/			 																		/**/
	/**/	@ li, 088 psay _pagante	  			picture "@E 99999999"						/**/
	/**/	@ li, 098 psay trb_vlrar 				picture "@E 999,999.99"	   				/**/
	/**/	@ li, 112 psay trb_km              		picture "@E 999999"		   				/**/
	/**/	@ li, 119 psay U__Ipk(trb_km,trb_psge)  picture "@E 99,999.99"	   				/**/
	/*																					  	  */
	/**/Case CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"												/**/
			@ li, 015 psay trb_psge  			picture "@E 99999999"
			@ li, 025 psay trb_isen  			picture "@E 99999999"
			@ li, 040 psay trb_pass  			picture "@E 99999999"
			@ li, 061 psay _pagante  			picture "@E 99999999"
	/******************************************************************************************/
		Otherwise
			@ li, 015 psay trb_psge  			picture "@E 99999999"
			@ li, 035 psay trb_pass  			picture "@E 99999999"
			@ li, 049 psay trb_isen  			picture "@E 99999999"
			@ li, 061 psay _pagante  			picture "@E 99999999"
		end Case
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/	If !CNUMEMP $ "01010106"															/**/
			@ li, 081 psay trb_vlrar 				picture "@E 999,999.99"
			@ li, 109 psay trb_km              		picture "@E 999999"
			@ li, 117 psay U__Ipk(trb_km,trb_psge)  picture "@E 99,999.99"
	/**/	Endif																			/**/
	/*																					  	  */
	/******************************************************************************************/


		li++


	endif
	
	_nd01 := _nd01 + trb_psge
	_nd05 := _nd05 + trb_isen
	_nd02 := _nd02 + trb_pass
	_nd03 := _nd03 + _pagante
	_nd04 := _nd04 + trb_vlrar
	_nd06 := _nd06 + trb_km
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/_nd07 := _nd07 + TRB_INTEG	   														/**/
	/**/_nd08 := _nd08 + TRB_TOTAL	   														/**/
	/**/_nd09 := _nd09 + TRB_PAGTE	   														/**/
	/******************************************************************************************/
	/* Alterado em 03/10/2014 por Dario Jr													  */
	/**/If CNUMEMP $ "01010104"		   															/**/
	/**/	_nd10 := _nd10 + TRB_PE100X	   													/**/
	/**/EndIf					   															/**/
	/******************************************************************************************/
	
	_nt01 := _nt01 + trb_psge
	_nt05 := _nt05 + trb_isen
	_nt02 := _nt02 + trb_pass
	_nt03 := _nt03 + _pagante
	_nt04 := _nt04 + trb_vlrar
	_nt06 := _nt06 + trb_km
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/_nt07 := _nt07 + TRB_INTEG	   														/**/
	/**/_nt08 := _nt08 + TRB_TOTAL	   														/**/
	/**/_nt09 := _nt09 + TRB_PAGTE	   														/**/
	/******************************************************************************************/
	/* Alterado em 03/10/2014 por Dario Jr													  */
	/**/If CNUMEMP $ "01010104"		   															/**/
	/**/	_nt10 := _nt10 + TRB_PE100X	   													/**/
	/**/EndIf					   															/**/
	/******************************************************************************************/
	
	dbselectarea("TRB")
	dbskip()
enddo

@ li, 000 psay _dData
If CNUMEMP $ "01010103"
	@ li, 015 psay _nd01 				picture "@E 99999999"
	@ li, 027 psay _nd05 				picture "@E 99999999"
	@ li, 039 psay (_nd01-_nd05) 		picture "@E 99999999"
	@ li, 051 psay _nd02 				picture "@E 99999999"
	@ li, 067 psay _nd03 				picture "@E 99999999"
/******************************************************************************************/
/* Alterado em 02/10/2014 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010104"																/**/
/**/	@ li, 015 psay _nd01 				picture "@E 99999999"						/**/
/**/	@ li, 025 psay _nd05 				picture "@E 99999999"						/**/
///**/	@ li, 035 psay _nd10 				picture "@E 99999999"						/**/
/**/	@ li, 035 psay (_nd01-_nd05) 		picture "@E 99999999"						/**/
/**/	@ li, 045 psay (_nd02 +	_nd10)		picture "@E 99999999"						/**/
/**/	@ li, 055 psay (_nd03 -	_nd10)		picture "@E 99999999"						/**/
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010106"	   															/**/
/**/	@ li, 015 psay _nd01 				picture "@E 99999999"						/**/
/**/	@ li, 032 psay _nd05 				picture "@E 99999999"						/**/
/**/	@ li, 049 psay _nd07				picture "@E 99999999"						/**/
/**/	@ li, 060 psay _nd08				picture "@E 99999999"						/**/
/**/	@ li, 074 psay _nd02 				picture "@E 99999999"						/**/
/**/	@ li, 088 psay _nd03 				picture "@E 99999999"						/**/
/**/	@ li, 098 psay _nd04 				picture "@E 999,999.99"						/**/
/**/	@ li, 112 psay _nd06 				picture "@E 999999"							/**/
/**/	@ li, 119 psay U__Ipk(_nd06,_nd01)	picture "@E 99,999.99"						/**/
/******************************************************************************************/
ElseIf CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"
	@ li, 015 psay _nd01 				picture "@E 99999999"
	@ li, 025 psay _nd05 				picture "@E 99999999"
	@ li, 040 psay _nd02 				picture "@E 99999999"
	@ li, 061 psay _nd03 				picture "@E 99999999"
Else
	@ li, 015 psay _nd01 				picture "@E 99999999"
	@ li, 035 psay _nd02 				picture "@E 99999999"
	@ li, 049 psay _nd05 				picture "@E 99999999"
	@ li, 061 psay _nd03 				picture "@E 99999999"
Endif
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/If !CNUMEMP $ "01010106"																/**/
	@ li, 081 psay _nd04 					picture "@E 999,999.99"
	@ li, 109 psay _nd06               		picture "@E 999999"
	@ li, 117 psay U__Ipk(_nd06,_nd01)    	picture "@E 99,999.99"
/**/Endif	   																			/**/
/*																					  	  */
/******************************************************************************************/
li++
li++
@ li, 005 psay "Total -->"
If CNUMEMP $ "01010103"
	@ li, 015 psay _nt01 				picture "@E 99999999"
	@ li, 027 psay _nt05 				picture "@E 99999999"
	@ li, 039 psay (_nt01-_nt05) 		picture "@E 99999999"
	@ li, 051 psay _nt02 				picture "@E 99999999"
	@ li, 067 psay _nt03 				picture "@E 99999999"
/******************************************************************************************/
/* Alterado em 02/10/2014 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010104"																/**/
/**/	@ li, 015 psay _nt01 				picture "@E 99999999"						/**/
/**/	@ li, 025 psay _nt05 				picture "@E 99999999"						/**/
///**/	@ li, 035 psay _nt10 				picture "@E 99999999"						/**/
/**/	@ li, 035 psay (_nt01-_nt05) 		picture "@E 99999999"						/**/
/**/	@ li, 045 psay (_nt02 + _nt10)		picture "@E 99999999"						/**/
/**/	@ li, 055 psay (_nt03 -	_nd10)		picture "@E 99999999"						/**/
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010106"																/**/
/**/	@ li, 015 psay _nt01 				picture "@E 99999999"						/**/
/**/	@ li, 032 psay _nt05 				picture "@E 99999999"						/**/
/**/	@ li, 049 psay _nt07				picture "@E 99999999"						/**/
/**/	@ li, 060 psay _nt08 				picture "@E 99999999"						/**/
/**/	@ li, 074 psay _nt02 				picture "@E 99999999"						/**/
/**/	@ li, 088 psay _nt03 				picture "@E 99999999"						/**/
/**/	@ li, 098 psay _nt04 				picture "@E 999,999.99"						/**/
/**/	@ li, 112 psay _nt06 				picture "@E 999999"	  						/**/
/**/	@ li, 119 psay U__Ipk(_nt06,_nt01)	picture "@E 99,999.99"						/**/
/******************************************************************************************/
ElseIf CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"
	@ li, 015 psay _nt01 				picture "@E 99999999"
	@ li, 025 psay _nt05 				picture "@E 99999999"
	@ li, 040 psay _nt02 				picture "@E 99999999"
	@ li, 061 psay _nt03 				picture "@E 99999999"
Else
	@ li, 015 psay _nt01 				picture "@E 99999999"
	@ li, 035 psay _nt02 				picture "@E 99999999"
	@ li, 049 psay _nt05 				picture "@E 99999999"
	@ li, 061 psay _nt03 				picture "@E 99999999"
Endif
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/If !CNUMEMP $ "01010106"
	@ li, 081 psay _nt04 					picture "@E 999,999.99"
	@ li, 109 psay _nt06               		picture "@E 999999"
	@ li, 117 psay U__Ipk(_nt06,_nt01)      picture "@E 99,999.99"
/**/Endif	   																			/**/
/*																					  	  */
/******************************************************************************************/

li++
li++
For I = 1 to Len(aTLinha)
	if li > 65
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	@ li, 000 psay if(aTLinha[I]="1","URBANO",if(aTLinha[I]="2","ESPECIAL","RURAL"))
	If CNUMEMP $ "01010103"
		@ li, 015 psay aTotal1[I]				 		picture "@E 99999999"
		@ li, 027 psay aTotal4[I]				 		picture "@E 99999999"
		@ li, 039 psay aTotal1[I]-aTotal4[I] 	 		picture "@E 99999999"
		@ li, 051 psay aTotal2[I]				 		picture "@E 99999999"
		@ li, 067 psay aTotal1[I]-aTotal4[I]-aTotal2[I]	picture "@E 99999999"
	/**********************************************************************************************/
	/* Alterado em 02/10/2014 por Dario Jr														  */
	/**/ElseIf CNUMEMP $ "01010104"																	/**/
	/**/	@ li, 015 psay aTotal1[I] 									picture "@E 99999999"	/**/
	/**/	@ li, 025 psay aTotal4[I] 									picture "@E 99999999"	/**/
	///**/	@ li, 035 psay aTotal9[I] 									picture "@E 99999999"	/**/
	/**/	@ li, 035 psay (aTotal1[I]-aTotal4[I]) 						picture "@E 99999999"	/**/
	/**/	@ li, 045 psay aTotal2[I] +	aTotal9[I]						picture "@E 99999999"	/**/
	/**/	@ li, 055 psay aTotal1[I]-aTotal4[I]-aTotal2[I]-aTotal9[I]	picture "@E 99999999"	/**/
	/**********************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ "01010106"																/**/
	/**/	@ li, 015 psay aTotal1[I] 						picture "@E 99999999"			/**/
	/**/	@ li, 032 psay aTotal4[I]						picture "@E 99999999"			/**/
	/**/	@ li, 049 psay aTotal6[I]						picture "@E 99999999"			/**/
	/**/	@ li, 060 psay aTotal7[I] 						picture "@E 99999999"			/**/
	/**/	@ li, 074 psay aTotal2[I] 						picture "@E 99999999"			/**/
	/**/	@ li, 088 psay aTotal8[I] 						picture "@E 99999999"			/**/
	/**/	@ li, 098 psay aTotal3[I] 						picture "@E 999,999.99"			/**/
	/**/	@ li, 112 psay aTotal5[I] 						picture "@E 999999"		   		/**/
	/**/	@ li, 119 psay U__Ipk(aTotal5[I],aTotal1[I])	picture "@E 99,999.99"			/**/
	/******************************************************************************************/
	ElseIF CNUMEMP $ "01010105|01010107|01010109|01010110|01170100|"
		@ li, 015 psay aTotal1[I]				 		picture "@E 99999999"
		@ li, 025 psay aTotal4[I]						picture "@E 99999999"
		@ li, 040 psay aTotal2[I]				 		picture "@E 99999999"
		@ li, 061 psay aTotal1[I]-aTotal2[I]-aTotal4[I]	picture "@E 99999999"
	Else
		@ li, 015 psay aTotal1[I]				 		picture "@E 99999999"
		@ li, 035 psay aTotal2[I]				 		picture "@E 99999999"
		@ li, 049 psay aTotal4[I]						picture "@E 99999999"
		@ li, 061 psay aTotal1[I]-aTotal2[I]-aTotal4[I]	picture "@E 99999999"
	Endif
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/If !CNUMEMP $ "01010106"																/**/
	/**/	@ li, 081 psay aTotal3[I]					 picture "@E 999,999.99"			/**/
	/**/	@ li, 109 psay aTotal5[I]					 picture "@E 999999"				/**/
	/**/	@ li, 117 psay U__Ipk(aTotal5[I],aTotal1[I]) picture "@E 99,999.99"				/**/
	/**/Endif	   																			/**/
	/******************************************************************************************/
	li++
Next I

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

TRB->(DbCloseArea())

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Periodo  de   ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Periodo ate   ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Tipo Relatorio?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})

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

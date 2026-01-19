#include "rwmake.ch"

/*/{Protheus.doc} ml_cfdg
Relatorio de conferencia de digitacao - CAIXA  
@author Stadbus
@since 01/08/2006
@version 1.0
@table SZ5
/*/user function ml_cfdg()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_CFDG  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de conferencia de digitacao - CAIXA              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³ 21/03/2012 - Dario Jr	                                  ³±±
±±³ Alterações³ Inclusão de colunas somente para filial "Botucatu"		  ³±±
±±³           ³ Data     Data   Conferência    Cobrador    Carro   		  ³±±
±±³           ³ Total Roleta Isentos 100%   Integração  Isentos 50%   	  ³±±
±±³           ³ VT    PE    VT(PR)    PE(PR)    						  ³±±
±±³           ³ Contagem (Informado Conferido)    						  ³±±
±±³           ³ Parecer (Dif. Vales Dif. Valores)    Código				  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Vanderlei                                 ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 28/12/2012 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de colunas somente para filial "Matriz"		  ³±±
±±³           ³ ISENTOS    INTEGRAÇÕES        VT ELET   PE ELET   		  ³±±
±±³           ³ - Regra da coluna PARECER (Dif Vales, Dif. Valores)   	  ³±±
±±³           ³ SOMAR AOS VALES OS VT'S ELET. E PE'S ELET.                ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Zaqueu                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 29/09/2013 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de colunas somente para filial "Rosário do Sul"³±±
±±³           ³ VR ELETRONICO, PE ELETRONICO, IDOSO 60-64a, ISENTOS 100%  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 30/09/2013 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de colunas somente para filial "BAGÉ"		  ³±±
±±³           ³ VT URCAMP												  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 30/09/2013 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de colunas somente para filial "CACHOEIRINHA"  ³±±
±±³           ³ IDOSO 60-64a											  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 09/10/2013 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de colunas somente para filial "CACHOEIRINHA"  ³±±
±±³           ³ Escolar 100%											  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 16/10/2013 - Dario Jr	                                  ³±±
±±³           ³ - Alteração de Cálculo somente para filial "BAGÉ"  		  ³±±
±±³           ³ Somar a coluna VT (URC) na coluna Confer				  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³ 02/10/2014 - Dario Jr	                                  ³±±
±±³           ³ - Inclusão de Coluna somente filial "CPO BOM" 	 		  ³±±
±±³           ³ Inserir coluna 'Escolar 100%'							  ³±±
±±³           ³ entre as colunas 'Integr' e	'VT'						  ³±±
±±³           ³                            							      ³±±
±±³           ³ Solicitado por: Harlei                                    ³±±
±±³           ³ --------------------------------------------------------- ³±±
±±³           ³                            							      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Data   de                                    ³
//³ mv_par02     // Data  ate                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ5"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "da conferencia de digitacao do caixa."
cDesc3  := ""
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2,,,1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLCFDG",Len(SX1->X1_GRUPO))
titulo  := "Relatorio de conferencia de digitacao - caixa ("+alltrim(SM0->M0_FILIAL)+")"
wnrel   := "ML_CFDG"
nTipo   := 0
li		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

//If !CNUMEMP $ '0100'	//	MATRIZ
	RptStatus({|| RptDetail()})
//Else
//	Processa({|| RELGRAF()},"Criando Relatorio","Impressáo de Relatorio Grafico")
//Endif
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

//@ li, 000 PSAY "             1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22"
//	li         += 1
//@ li, 000 PSAY "   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
//	li         += 1
/**************************************************************************************************************************************************************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr																																																  */
/* Alterado em 28/12/2012 por Dario Jr																																																  */
/* Alterado em 29/09/2013 por Dario Jr																																																  */
/* Alterado em 30/09/2013 por Dario Jr																																																  */
/* Alterado em 09/10/2013 por Dario Jr																																																  */
If		CNUMEMP $ '01010100'		// Matriz
		cabec1:="   Data    |                                         |Total                                                                          |      CONTAGEM      |        PARECER        |                 "
		cabec2:="Conferência| Cobrador                        |Carro  |Roleta |Isentos |Integr  |VT      |PE      |VT(TC)  |PE(TC)  |VT(ELT) |PE(ELT) |Inform   |Confer    |Dif.Vale    |Dif.Valor |           Codigo"
ElseIf	CNUMEMP $ "01010103"		// Bagé
		cabec1:="  Data  |                                            |Total                                                                                    |CONTAGEM           |PARECER                               "
		cabec2:="Confer|        Cobrador                    |Carro  |Roleta   |Isentos  |Integr   |VT       |PE       |VT(PR)   |PE(PR)   |VT(URC)  |PE(URC)  |Inform   |Confer   |Dif.Vales|Dif.Valor| Codigo"
ElseIf	CNUMEMP $ "01010104"		// Campo Bom
//		cabec1:="             Data                                                     Total                                                            CONTAGEM             PARECER                               "
//		cabec2:="  Data      Confer.     Cobrador                   Carro           Roleta  Isentos  Integr    VT      PE    VT(TC) PE(TC)  PE(UR)  Inform  Confer  Dif.Vales    Dif.Valor                Codigo"
		cabec1:="  Data  |                                            |Total                                                                                    |CONTAGEM           |PARECER                               "
		cabec2:="Confer|        Cobrador                    |Carro  |Roleta   |Isentos  |Integr   |PE 100%  |VT       |PE       |VT(PR)   |PE(PR)   |PE(URC)  |Inform   |Confer   |Dif.Vales|Dif.Valor| Codigo"
ElseIf CNUMEMP $ "01010105|01170100|"		// Cachoeirinha
		cabec1:="  Data  |                                               |Total                                                                          |CONTAGEM           |PARECER                               "
		cabec2:="Confer  |        Cobrador                     |Carro    |Roleta   |Isentos  |Id 60-64a|PE 100%  |VT       |PE       |VT(PR)   |PE(PR)   |Inform   |Confer   |Dif.Vales|Dif.Valor| Codigo"
ElseIf CNUMEMP $ "01010106"		// Botucatu
		cabec1:="             Data                                                     Total   Isentos          Isentos                                      CONTAGEM                PARECER                               "
		cabec2:="    Data      Confer.     Cobrador                      Carro         Roleta    100%    Integr   50%     VT      PE    VT(PR)   PE(PR)      Inform     Confer       Dif.Vales    Dif. Valor		Código "
ElseIf CNUMEMP $ "01010107"		// Rosário do Sul
		cabec1:="  Data  |                                            |Total                                                                          |      CONTAGEM     |        PARECER     |               "
		cabec2:="Confer|        Cobrador                    |Carro  |Roleta   |Isen100% |Id 60-64a|VT       |PE       |VT(ELT)  |PE(ELT)  |Inform   |Confer   |Dif.Vale |Dif.Valor| Codigo"
ElseIf CNUMEMP $ "01010109" .And. MV_PAR05 == 3 .And. MV_PAR06 == 'R08'	// Luiz E. Magalhães, linha rural 08
		cabec1:="  Data  |                                            |Total                                                                          |      CONTAGEM     |        PARECER     |               "
		cabec2:="Confer|        Cobrador                    |Carro  |Roleta   |ISENTOS  |TRECHO 1 |TRECHO 2 |TRECHO 3 |TRECHO 4 |                   |Inform   |Confer   |Dif.Vale |Dif.Valor| Codigo"
ElseIf CNUMEMP $ "01010109;01010110"		// Teutônia
		cabec1:="  Data  |                                            |Total                                                                          |      CONTAGEM     |        PARECER    |               "
		cabec2:="Confer|        Cobrador                    |Carro  |Roleta   |Isen100% |VT       |PE       |VT(ELT)  |PE(ELT)  |VT(PR)   |PE(PR)   |Inform   |Confer   |Dif.Vale |Dif.Valor|Codigo"
Else
		cabec1:="Data      Dt Confer.  Cobrador                         Carro          Total          VT      PE       VT(TC)    PE(TC)          CONTAGEM                   PARECER              Codigo"
		cabec2:="                                                                      Roleta                                              Informado  Conferido     Dif.Vales   Dif.Valores            "

Endif
/*  																																																								  */
/**************************************************************************************************************************************************************************************************************************************/
_t01 := _t02 := _t03 := _t04 := _t05 := _t06 := _t07 := _t08 := _t09 := _t10 := _t11 := _t12 := _t13 := _t14 := 0
_t15 := _t16 := _t17 := _t18 := _t19 := _t20 := _t21 := _t22 := 0
_g01 := _g02 := _g03 := _g04 := _g05 := _g06 := _g07 := _g08 := _g09 := _g10 := _g11 := _g12 := _g13 := _g14 := 0
_g15 := _g16 := _g17 := _g18 := _g19 := _g20 := _g21 := _g22 := 0

cAliasSZ5 := GetNextAlias()
aStruSZ5  := SZ5->( dbStruct() )
cQuery := " SELECT SZ5.*, SRA.RA_NOME "
cQuery += " FROM "+RetSqlName("SZ5")+" SZ5, "+RetSqlName("SRA")+" SRA "
cQuery += " WHERE "
cQuery += " SZ5.Z5_FILIAL ='"+xFilial("SZ5")+"' AND "
cQuery += " SRA.RA_FILIAL ='"+xFilial("SRA")+"' AND "
cQuery += " SZ5.Z5_MAT    = SRA.RA_MAT AND "
cQuery += " SZ5.Z5_MAT     between '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
ALERT("MV_PAR05: " + cValToChar(MV_PAR05))
If MV_PAR05 == 1
	cQuery += " SZ5.Z5_TLINHA = '1' AND "
ElseIf MV_PAR05 == 2
	cQuery += " SZ5.Z5_TLINHA = '2' AND "
ElseIf MV_PAR05 == 3
	cQuery += " SZ5.Z5_TLINHA = '3' AND "
EndIf	
cQuery += " SZ5.Z5_DATA    between '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "' AND "
cQuery += " SZ5.D_E_L_E_T_ = ' ' AND "
cQuery += " SRA.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SZ5.Z5_FILIAL, SZ5.Z5_DATA, SRA.RA_NOME "

cQuery := ChangeQuery( cQuery )

dbUseArea( .t., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSZ5, .f., .t. )

For nLoop := 1 To Len( aStruSZ5 )
	If aStruSZ5[ nLoop, 2 ] <> "C"
		TcSetField( cAliasSZ5, aStruSZ5[nLoop,1],       aStruSZ5[nLoop,2],aStruSZ5[nLoop,3],aStruSZ5[nLoop,4])
	EndIf
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantamento de Dados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasSZ5)
DbGoTop()
Do While !( cAliasSZ5 )->(Eof())
	If li>70
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,15)
	Endif
	_t01 := _t02 := _t03 := _t04 := _t05 := _t06 := _t07 := _t08 := _t09 := _t10 := _t11 := 0
	_t12 := _t13 := _t14 := _t15 := _t16 := _t17 := _t18 := _t19 := _t20 := _t21 := _t22 := 0

	_lMESMO    := .T.
	_xDATA     := (cAliasSZ5)->Z5_DATA
	cWhile1    := "Dtos(_xDATA) == Dtos((cAliasSZ5)->Z5_DATA) .And. !( cAliasSZ5 )->(Eof())"

	@ li, 000 PSAY "Data: "+ Dtoc(_xDATA)
	li         += 1
	DbSelectArea( cAliasSZ5 )
	Do While _lMESMO .And. !Eof() // mesma
		If li>62
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		
		_inform := ( cAliasSZ5 ) -> (z5_vt + z5_vttc + z5_pe + z5_integr + z5_petc + z5_petc2 + z5_peurc )
		If !CNUMEMP $ '01010100'	//	MATRIZ
			//@ li, 000 psay ( cAliasSZ5 ) -> z5_data      picture "99/99/99"
			@ li, 000 psay ( cAliasSZ5 ) -> z5_dtconf    picture "99/99/99"		//010
			@ li, 012 psay Left( ( cAliasSZ5 ) -> ra_nome , 30 )				//022
			@ li, 046 psay ( cAliasSZ5 ) -> z5_carro     picture "@!"			//054
		Else
			@ li, 000 psay ( cAliasSZ5 ) -> z5_dtconf    picture "99/99/99"
			@ li, 012 psay Left( ( cAliasSZ5 ) -> ra_nome , 30 )
			@ li, 046 psay ( cAliasSZ5 ) -> z5_carro     picture "@!"
		Endif
	/******************************************************************************************/
	/******************************************************************************************/
	/* Alterado em 30/09/2013 por Dario Jr													  */
		if CNUMEMP $ "01010103"	// BAGÉ
	/******************************************************************************************/
	/* Alterado em 16/10/2013 por Dario Jr													  */
	/**/	_inform += ( cAliasSZ5 ) -> Z5_VTURC									  		/**/
	/**/	@ li, 054 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg		)),08)		/**/
	/**/	@ li, 064 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_isentos	)),08)		/**/
	/**/	@ li, 074 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_integr	)),08)		/**/
	/**/	@ li, 084 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vt		)),08)		/**/
	/**/	@ li, 094 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_pe		)),08)		/**/
	/**/	@ li, 104 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vttc		)),08)		/**/
	/**/	@ li, 114 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_petc		)),08)		/**/
	/**/	@ li, 124 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_VTURC		)),08)		/**/
	/**/	@ li, 134 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_peurc		)),08)		/**/
	/**/	@ li, 164 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vtinfor	)),08)		/**/
	/**/	@ li, 174 psay "|" + PADL(Alltrim(STR(_inform						)),08)		/**/
	/**/	@ li, 184 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvale	)),08)		/**/
	/**/	@ li, 194 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvlr	)),08)		/**/
	/**/	@ li, 204 psay "|" + PADL(Alltrim(( cAliasSZ5 ) -> z5_cod			 ),08)		/**/
	/**/	@ li, 214 psay "|"														  		/**/
	/******************************************************************************************/
	/**/ElseIf CNUMEMP $ '01010104'	//	CAMPO BOM
	/******************************************************************************************/
	/* Alterado em 02/10/2014 por Dario Jr													  */
	/**/	//_inform += ( cAliasSZ5 ) -> Z5_VTURC									  		/**/
	/**/	@ li, 054 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg		)),08)		/**/
	/**/	@ li, 064 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_isentos	)),08)		/**/
	/**/	@ li, 074 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_integr	)),08)		/**/
	/**/	@ li, 084 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_PE_100X	)),08)		/**/
	/**/	@ li, 094 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vt		)),08)		/**/
	/**/	@ li, 104 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_pe		)),08)		/**/
	/**/	@ li, 114 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vttc		)),08)		/**/
	/**/	@ li, 124 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_petc		)),08)		/**/
	/**/	@ li, 134 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_peurc		)),08)		/**/
	/**/	@ li, 144 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vtinfor	)),08)		/**/
	/**/	@ li, 154 psay "|" + PADL(Alltrim(STR(_inform						)),08)		/**/
	/**/	@ li, 164 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvale	)),08)		/**/
	/**/	@ li, 174 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvlr	)),08)		/**/
	/**/	@ li, 184 psay "|" + PADL(Alltrim(( cAliasSZ5 ) -> z5_cod			 ),08)		/**/
	/**/	@ li, 194 psay "|"														  		/**/
	/******************************************************************************************/
/*
			@ li, 070 psay ( cAliasSZ5 ) -> z5_qtpsg     picture "99999"
			@ li, 078 psay ( cAliasSZ5 ) -> z5_isentos   picture "99999"
			@ li, 086 psay ( cAliasSZ5 ) -> z5_integr    picture "99999"
			@ li, 094 psay ( cAliasSZ5 ) -> z5_vt        picture "99999"
			@ li, 102 psay ( cAliasSZ5 ) -> z5_pe        picture "99999"
			@ li, 110 psay ( cAliasSZ5 ) -> z5_vttc      picture "99999"
			@ li, 118 psay ( cAliasSZ5 ) -> z5_petc      picture "99999"
			@ li, 126 psay ( cAliasSZ5 ) -> z5_peurc     picture "99999"
			@ li, 134 psay ( cAliasSZ5 ) -> z5_vtinfor   picture "99999"
			@ li, 142 psay _inform                       picture "99999"
			@ li, 150 psay ( cAliasSZ5 ) -> z5_difvale   picture "99999"
			@ li, 160 psay ( cAliasSZ5 ) -> z5_difvlr    picture "999,999.99"
			@ li, 196 psay ( cAliasSZ5 ) -> z5_cod
*/
	/******************************************************************************************/
	/* Alterado em 21/03/2012 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ "01010106"	// BOTUCATU													/**/
	/**/_inform := (cAliasSZ5)->(z5_vt + z5_vttc + z5_pe + z5_petc + z5_petc2 + z5_peurc)	/**/
	/**/	@ li, 070 psay ( cAliasSZ5 ) -> z5_qtpsg     picture "99999"					/**/
	/**/	@ li, 078 psay ( cAliasSZ5 ) -> z5_isentos   picture "99999"					/**/
	/**/	@ li, 088 psay ( cAliasSZ5 ) -> z5_integr    picture "99999"					/**/
	/**/	@ li, 095 psay ( cAliasSZ5 ) -> Z5_PETC2     picture "99999"					/**/
	/**/	@ li, 104 psay ( cAliasSZ5 ) -> z5_vt        picture "99999"					/**/
	/**/	@ li, 112 psay ( cAliasSZ5 ) -> z5_pe        picture "99999"					/**/
	/**/	@ li, 118 psay ( cAliasSZ5 ) -> z5_vttc      picture "99999"					/**/
	/**/	@ li, 128 psay ( cAliasSZ5 ) -> z5_petc      picture "99999"					/**/
	/**/	@ li, 140 psay ( cAliasSZ5 ) -> z5_vtinfor   picture "99999"					/**/
	/**/	@ li, 150 psay _inform                       picture "99999"					/**/
	/**/	@ li, 164 psay ( cAliasSZ5 ) -> z5_difvale   picture "99999"					/**/
	/**/	@ li, 176 psay ( cAliasSZ5 ) -> z5_difvlr    picture "999,999.99"				/**/
	/**/	@ li, 194 psay ( cAliasSZ5 ) -> z5_cod					  						/**/
	/******************************************************************************************/
	/* Alterado em 30/09/2013 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ "01010105|01170100|"	// CACHOEIRINHA												/**/
	/**/	_inform := (cAliasSZ5)->(z5_vt + z5_vttc + z5_pe + z5_petc + z5_peurc)			/**/
	/**/	@ li, 057 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg		)),08)		/**/
	/**/	@ li, 067 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_isentos	)),08)		/**/
	/**/	@ li, 077 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_ID_100X	)),08)		/**/
	/******************************************************************************************/
	/* Alterado em 09/10/2013 por Dario Jr													  */
	/**/	@ li, 087 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_PE_100X	)),08)		/**/
	/******************************************************************************************/
	/**/	@ li, 097 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vt		)),08)		/**/
	/**/	@ li, 107 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_pe		)),08)		/**/
	/**/	@ li, 117 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vttc		)),08)		/**/
	/**/	@ li, 127 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_petc		)),08)		/**/
	/**/	@ li, 137 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vtinfor	)),08)		/**/
	/**/	@ li, 147 psay "|" + PADL(Alltrim(STR(_inform						)),08)		/**/
	/**/	@ li, 157 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvale	)),08)		/**/
	/**/	@ li, 167 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvlr	)),08)		/**/
	/**/	@ li, 177 psay "|" + PADL(Alltrim(( cAliasSZ5 ) -> z5_cod			 ),08)		/**/
	/**/	@ li, 187 psay "|"														  		/**/
	/******************************************************************************************/
	/* Alterado em 28/12/2012 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ '01010100'	//	MATRIZ
	/**/	_inform := (cAliasSZ5)->(Z5_VT+Z5_VTTC+Z5_PE+Z5_PETC+Z5_VT_ELET+Z5_PE_ELET)		/**/
	/**/	@ li, 054 psay ( cAliasSZ5 ) -> z5_qtpsg     picture "99999"					/**/
	/**/	@ li, 062 psay ( cAliasSZ5 ) -> z5_isentos   picture "99999"					/**/
	/**/	@ li, 071 psay ( cAliasSZ5 ) -> z5_INTEGR    picture "99999"					/**/
	/**/	@ li, 080 psay ( cAliasSZ5 ) -> z5_VT		 picture "99999"					/**/
	/**/	@ li, 089 psay ( cAliasSZ5 ) -> z5_PE        picture "99999"					/**/
	/**/	@ li, 098 psay ( cAliasSZ5 ) -> z5_VTTC      picture "99999"					/**/
	/**/	@ li, 107 psay ( cAliasSZ5 ) -> z5_PETC      picture "99999"					/**/
	/**/	@ li, 116 psay ( cAliasSZ5 ) -> z5_VT_ELET   picture "99999"					/**/
	/**/	@ li, 125 psay ( cAliasSZ5 ) -> z5_PE_ELET   picture "99999"					/**/
	/**/	@ li, 134 psay ( cAliasSZ5 ) -> z5_VTINFOR   picture "99999"					/**/
	/**/	@ li, 144 psay _inform					     picture "99999"					/**/
	/**/	@ li, 155 psay ( cAliasSZ5 ) -> z5_DIFVALE   picture "999,999.99"				/**/
	/**/	@ li, 168 psay ( cAliasSZ5 ) -> z5_DIFVLR    picture "999,999.99"				/**/
	/**/	@ li, 190 psay ( cAliasSZ5 ) -> z5_COD											/**/
	/******************************************************************************************/
	/******************************************************************************************/
	/* Alterado em 29/09/2013 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ '01010107'	//	ROSARIO DO SUL
	/**/	_inform := (cAliasSZ5)->(Z5_VT+Z5_VTTC+Z5_PE+Z5_PETC+Z5_VT_ELET+Z5_PE_ELET)		/**/
	/**/	@ li, 054 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg  )),08)			/**/
	/**/	@ li, 064 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> Z5_ISENTOS)),08)			/**/
	/**/	@ li, 074 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> Z5_ID_100X)),08)			/**/
	/**/	@ li, 084 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VT	 )),08)			/**/
	/**/	@ li, 094 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_PE     )),08)			/**/
	/**/	@ li, 104 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VT_ELET)),08)			/**/
	/**/	@ li, 114 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_PE_ELET)),08)			/**/
	/**/	@ li, 124 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VTINFOR)),08)			/**/
	/**/	@ li, 134 psay "|" + PADL(alltrim(STR(_inform					 )),08)			/**/
	/**/	@ li, 144 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_DIFVALE)),08)			/**/
	/**/	@ li, 154 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_DIFVLR )),08)			/**/
	/**/	@ li, 164 psay "|" + PADL(alltrim(( cAliasSZ5 ) -> z5_COD		  ),08)  		/**/
	/**/	@ li, 174 psay "|"														  		/**/
	/******************************************************************************************/
	/******************************************************************************************/
	/* Alterado em 03/03/2013 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ "01010109" .And. MV_PAR05 == 3	.And. MV_PAR06 == 'R08'				  	/**/
	/**/						// Luiz E. Magalhães, linha rural 							/**/
	/**/	@ li, 054 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg  )),08)		/**/
	/**/	@ li, 064 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_ISENTOS)),08)		/**/
	/**/	@ li, 074 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_TRECHO1)),08)		/**/
	/**/	@ li, 084 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_TRECHO2)),08)		/**/
	/**/	@ li, 094 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_TRECHO3)),08)		/**/
	/**/	@ li, 104 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> Z5_TRECHO4)),08)		/**/
	/**/	@ li, 114 psay "|"														  		/**/
	/**/	@ li, 134 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_vtinfor)),08)		/**/
	/**/	@ li, 144 psay "|" +	PADL(Alltrim(STR(_inform					)),08)		/**/
	/**/	@ li, 154 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvale)),08)		/**/
	/**/	@ li, 164 psay "|" +	PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_difvlr )),08)		/**/
	/**/	@ li, 174 psay "|" +	PADL(Alltrim(( cAliasSZ5 ) -> z5_cod		 ),08)		/**/
	/**/	@ li, 184 psay "|"														  		/**/
	/******************************************************************************************/
	/******************************************************************************************/
	/* Alterado em 12/05/2014 por Dario Jr													  */
	/**/ElseIf CNUMEMP $ '01010109;01010110'	//	TEUTONIA
	/**/	_inform := (cAliasSZ5)->(Z5_VT+Z5_VTTC+Z5_PE+Z5_PETC+Z5_VT_ELET+Z5_PE_ELET)		/**/
	/**/	@ li, 054 psay "|" + PADL(Alltrim(STR(( cAliasSZ5 ) -> z5_qtpsg  )),08)			/**/
	/**/	@ li, 064 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> Z5_ISENTOS)),08)			/**/
	/**/	@ li, 074 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VT	 )),08)			/**/
	/**/	@ li, 084 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_PE     )),08)			/**/
	/**/	@ li, 094 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VT_ELET)),08)			/**/
	/**/	@ li, 104 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_PE_ELET)),08)			/**/
	/**/	@ li, 114 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VTTC	 )),08)			/**/
	/**/	@ li, 124 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_PETC	 )),08)			/**/
	/**/	@ li, 134 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_VTINFOR)),08)			/**/
	/**/	@ li, 144 psay "|" + PADL(alltrim(STR(_inform					 )),08)			/**/
	/**/	@ li, 154 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_DIFVALE)),08)			/**/
	/**/	@ li, 164 psay "|" + PADL(alltrim(STR(( cAliasSZ5 ) -> z5_DIFVLR )),08)			/**/
	/**/	@ li, 174 psay "|" + PADL(alltrim(( cAliasSZ5 ) -> z5_COD		  ),08)  		/**/
	/**/	@ li, 184 psay "|"														  		/**/
	/******************************************************************************************/
		Else
			@ li, 070 psay ( cAliasSZ5 ) -> z5_qtpsg     picture "99999"
			@ li, 082 psay ( cAliasSZ5 ) -> z5_vt        picture "99999"
			@ li, 090 psay ( cAliasSZ5 ) -> z5_pe        picture "99999"
			@ li, 100 psay ( cAliasSZ5 ) -> z5_vttc      picture "99999"
			@ li, 110 psay ( cAliasSZ5 ) -> z5_petc      picture "99999"
			@ li, 124 psay ( cAliasSZ5 ) -> z5_vtinfor   picture "99999"
			@ li, 134 psay _inform                       picture "99999"
			@ li, 147 psay ( cAliasSZ5 ) -> z5_difvale   picture "99999"
			@ li, 160 psay ( cAliasSZ5 ) -> z5_difvlr    picture "999,999.99"
			@ li, 176 psay ( cAliasSZ5 ) -> z5_cod
	/**/Endif														  						/**/
	/**/_t12 := _t12 + ( cAliasSZ5 ) -> Z5_PETC2					  						/**/
	/**/_t16 := _t16 + ( cAliasSZ5 ) -> Z5_ID_100X					  						/**/
	/**/_t17 := _t17 + ( cAliasSZ5 ) -> Z5_VTURC					  						/**/
	/**/_t18 := _t18 + ( cAliasSZ5 ) -> Z5_PE_100X					  						/**/
	/**/_t19 := _t19 + ( cAliasSZ5 ) -> Z5_TRECHO1					  						/**/
	/**/_t20 := _t20 + ( cAliasSZ5 ) -> Z5_TRECHO2					  						/**/
	/**/_t21 := _t21 + ( cAliasSZ5 ) -> Z5_TRECHO3					  						/**/
	/**/_t22 := _t22 + ( cAliasSZ5 ) -> Z5_TRECHO4					  						/**/
	/**/_g12 := _g12 + ( cAliasSZ5 ) -> Z5_PETC2					  						/**/
	/**/_t13 := _t13 + ( cAliasSZ5 ) -> Z5_QTPSG					  						/**/
	/**/_g13 := _g13 + ( cAliasSZ5 ) -> Z5_QTPSG					  						/**/
	/**/_t14 := _t14 + ( cAliasSZ5 ) -> Z5_VT_ELET					  						/**/
	/**/_g14 := _g14 + ( cAliasSZ5 ) -> Z5_VT_ELET					  						/**/
	/**/_t15 := _t15 + ( cAliasSZ5 ) -> Z5_PE_ELET					  						/**/
	/**/_g15 := _g15 + ( cAliasSZ5 ) -> Z5_PE_ELET					  						/**/
	/**/_g16 := _g16 + ( cAliasSZ5 ) -> Z5_ID_100X					  						/**/
	/**/_g17 := _g17 + ( cAliasSZ5 ) -> Z5_VTURC					  						/**/
	/**/_g18 := _g18 + ( cAliasSZ5 ) -> Z5_PE_100X					  						/**/
	/**/_g19 := _g19 + ( cAliasSZ5 ) -> Z5_TRECHO1					  						/**/
	/**/_g20 := _g20 + ( cAliasSZ5 ) -> Z5_TRECHO2					  						/**/
	/**/_g21 := _g21 + ( cAliasSZ5 ) -> Z5_TRECHO3					  						/**/
	/**/_g22 := _g22 + ( cAliasSZ5 ) -> Z5_TRECHO4					  						/**/
	/*																						  */
	/******************************************************************************************/

		
		_t01 := _t01 + ( cAliasSZ5 ) -> z5_vt
		_t02 := _t02 + ( cAliasSZ5 ) -> z5_pe
		_t03 := _t03 + ( cAliasSZ5 ) -> z5_vttc
		_t04 := _t04 + ( cAliasSZ5 ) -> z5_petc
		_t05 := _t05 + ( cAliasSZ5 ) -> z5_vtinfor
		_t06 := _t06 + _inform
		_t07 := _t07 + ( cAliasSZ5 ) -> z5_difvale
		_t08 := _t08 + ( cAliasSZ5 ) -> z5_difvlr
		_t09 := _t09 + ( cAliasSZ5 ) -> z5_isentos
		_t10 := _t10 + ( cAliasSZ5 ) -> z5_integr
		_t11 := _t11 + ( cAliasSZ5 ) -> z5_peurc

		
		_g01 := _g01 + ( cAliasSZ5 ) -> z5_vt
		_g02 := _g02 + ( cAliasSZ5 ) -> z5_pe
		_g03 := _g03 + ( cAliasSZ5 ) -> z5_vttc
		_g04 := _g04 + ( cAliasSZ5 ) -> z5_petc
		_g05 := _g05 + ( cAliasSZ5 ) -> z5_vtinfor
		_g06 := _g06 + _inform
		_g07 := _g07 + ( cAliasSZ5 ) -> z5_difvale
		_g08 := _g08 + ( cAliasSZ5 ) -> z5_difvlr
		_g09 := _g09 + ( cAliasSZ5 ) -> z5_isentos
		_g10 := _g10 + ( cAliasSZ5 ) -> z5_integr
		_g11 := _g11 + ( cAliasSZ5 ) -> z5_peurc

		
		li++
		( cAliasSZ5 )->( dbSkip() )
		If &(cWhile1)
			Loop
		Else
			_lMESMO:=.F.
		EndIf
	Enddo
	
	DbSelectArea( cAliasSZ5 )
	@ li, 010 psay "** Total ->"
/******************************************************************************************/
/* Alterado em 30/09/2013 por Dario Jr													  */
/**/If CNUMEMP $ "01010103"	// BAGÉ
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_t10)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_t01)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_t02)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_t03)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_t04)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_t17)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_t11)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 173 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 183 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 02/10/2014 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010104"	//	CAMPO BOM												/**/
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_t10)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_t18)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_t01)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_t02)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_t03)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_t04)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_t11)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 173 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 183 psay  "|" 															/**/
/******************************************************************************************/
/*
		@ li, 070 psay _t13                picture "99999"
		@ li, 077 psay _t09                picture "999999"
		@ li, 085 psay _t10                picture "999999"
		@ li, 093 psay _t01                picture "999999"
		@ li, 101 psay _t02                picture "999999"
		@ li, 109 psay _t03                picture "999999"
		@ li, 117 psay _t04                picture "999999"
		@ li, 125 psay _t11                picture "999999"
		@ li, 133 psay _t05                picture "999999"
		@ li, 141 psay _t06                picture "999999"
		@ li, 149 psay _t07                picture "999999"
		@ li, 159 psay _t08                picture "9,999,999.99"
*/
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010106"	// BOTUCATU													/**/
/**/	@ li, 070 psay _t13                picture "99999"	 	 						/**/
/**/	@ li, 078 psay _t09                picture "99999"	 	 						/**/
/**/	@ li, 088 psay _t10                picture "99999"	 	 						/**/
/**/	@ li, 095 psay _t12                picture "99999"	 	 						/**/
/**/	@ li, 104 psay _t01                picture "99999"	 	 						/**/
/**/	@ li, 112 psay _t02                picture "99999"	 	 						/**/
/**/	@ li, 118 psay _t03                picture "99999"	 	 						/**/
/**/	@ li, 128 psay _t04                picture "99999"	 	 						/**/
/**/	@ li, 140 psay _t05                picture "99999"	 	 						/**/
/**/	@ li, 150 psay _t06                picture "99999"	  							/**/
/**/	@ li, 164 psay _t11                picture "99999"	 	 						/**/
/**///	@ li, 176 psay _t07                picture "99999"	  							/**/
/**/	@ li, 176 psay _t08                picture "9,999,999.99"  						/**/
/******************************************************************************************/
/* Alterado em 30/09/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010105|01170100|"	// CACHOEIRINHA												/**/
/**/	@ li, 056 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 066 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 076 psay  "|" + PADL(Alltrim(STR(_t16)),08)								/**/
/******************************************************************************************/
/* Alterado em 09/10/2013 por Dario Jr													  */
/**/	@ li, 086 psay  "|" + PADL(Alltrim(STR(_t18)),08)								/**/
/******************************************************************************************/
/**/	@ li, 096 psay  "|" + PADL(Alltrim(STR(_t01)),08)								/**/
/**/	@ li, 106 psay  "|" + PADL(Alltrim(STR(_t02)),08)								/**/
/**/	@ li, 116 psay  "|" + PADL(Alltrim(STR(_t03)),08)								/**/
/**/	@ li, 126 psay  "|" + PADL(Alltrim(STR(_t04)),08)								/**/
/**/	@ li, 136 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 146 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 156 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 166 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 176 psay  "|" 															/**/
/******************************************************************************************/
/* Alterado em 23/01/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010100'	//	MATRIZ													/**/
/**/	@ li, 054 psay _t13							    picture "99999"					/**/
/**/	@ li, 062 psay _t09							    picture "99999"					/**/
/**/	@ li, 080 psay _t01							    picture "99999"					/**/
/**/	@ li, 089 psay _t02							    picture "99999"					/**/
/**/	@ li, 098 psay _t03							    picture "99999"					/**/
/**/	@ li, 107 psay _t04							    picture "99999"					/**/
/**/	@ li, 116 psay _t14							    picture "99999"					/**/
/**/	@ li, 125 psay _t15							    picture "99999"					/**/
/**/	@ li, 134 psay _t05							    picture "99999"					/**/
/**/	@ li, 144 psay _t06							    picture "99999"					/**/
/**/	@ li, 155 psay _t07							    picture "999,999.99"			/**/
/**/	@ li, 168 psay _t08							    picture "999,999.99"			/**/
/******************************************************************************************/
/* Alterado em 29/09/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010107'	//	ROSARIO DO SUL
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_t16)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_t01)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_t02)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_t14)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_t15)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 163 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 03/03/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010109" .And. MV_PAR05 == 3	.And. MV_PAR06 == 'R08'				  	/**/
/**/						// Luiz E. Magalhães, linha rural 							/**/
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_t19)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_t20)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_t21)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_t22)),08)								/**/
/**/	@ li, 113 psay  "|" 															/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 173 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 12/05/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010109;01010110'	//	TEUTONIA
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_t13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_t09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_t01)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_t02)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_t14)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_t15)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_t03)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_t04)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_t05)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_t06)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_t07)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_t08)),08)								/**/
/**/	@ li, 173 psay  "|" 															/**/
/******************************************************************************************/
	Else
/**/	@ li, 070 psay _t13                picture "99999"	 	 						/**/
		@ li, 081 psay _t01                picture "999999"
		@ li, 089 psay _t02                picture "999999"
		@ li, 099 psay _t03                picture "999999"
		@ li, 109 psay _t04                picture "999999"
		@ li, 123 psay _t05                picture "999999"
		@ li, 133 psay _t06                picture "999999"
		@ li, 146 psay _t07                picture "999999"
		@ li, 159 psay _t08                picture "9,999,999.99"
/**/Endif														  						/**/
/*																						  */
/******************************************************************************************/
	li         += 2
	DbSelectArea( cAliasSZ5 )
EndDo
li++


@ li, 010 psay "** Total Geral ->"
/******************************************************************************************/
/* Alterado em 30/09/2013 por Dario Jr													  */
/**/If CNUMEMP $ "01010103"	// BAGÉ
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_g10)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_g01)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_g02)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_g03)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_g04)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_g17)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_g11)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 173 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 183 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 02/10/2014 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010104"	//	CAMPO BOM												/**/
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_g10)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_g18)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_g01)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_g02)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_g03)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_g04)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_g11)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 173 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 183 psay  "|" 															/**/
/******************************************************************************************/
/*
		@ li, 070 psay _g13                picture "999999"
		@ li, 077 psay _g09                picture "999999"
		@ li, 085 psay _g10                picture "999999"
		@ li, 093 psay _g01                picture "999999"
		@ li, 102 psay _g02                picture "999999"
		@ li, 109 psay _g03                picture "999999"
		@ li, 117 psay _g04                picture "999999"
		@ li, 125 psay _g11                picture "999999"
		@ li, 133 psay _g05                picture "999999"
		@ li, 142 psay _g06                picture "999999"
		@ li, 149 psay _g07                picture "999999"
		@ li, 159 psay _g08                picture "9,999,999.99
*/
/******************************************************************************************/
/* Alterado em 21/03/2012 por Dario Jr													  */
/**/elseIf CNUMEMP $ "01010106"		  														/**/
/**/	@ li, 070 psay _g13                picture "999999"	 	 						/**/
/**/	@ li, 078 psay _g09                picture "999999"	 	 						/**/
/**/	@ li, 088 psay _g10                picture "999999"	 	 						/**/
/**/	@ li, 095 psay _g12                picture "999999"	 	 						/**/
/**/	@ li, 104 psay _g01                picture "999999"	 	 						/**/
/**/	@ li, 112 psay _g02                picture "999999"	 	 						/**/
/**/	@ li, 118 psay _g03                picture "999999"	 	 						/**/
/**/	@ li, 128 psay _g04                picture "999999"	 	 						/**/
/**/	@ li, 140 psay _g05                picture "999999"	 	 						/**/
/**/	@ li, 150 psay _g06                picture "999999"	  							/**/
/**/	@ li, 164 psay _g11                picture "999999"	 	 						/**/
/**///	@ li, 176 psay _g07                picture "99999"	  							/**/
/**/	@ li, 176 psay _g08                picture "9,99,999.99"  						/**/
/******************************************************************************************/
/* Alterado em 30/09/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010105|01170100|"	// CACHOEIRINHA
/**/	@ li, 056 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 066 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 076 psay  "|" + PADL(Alltrim(STR(_g16)),08)								/**/
/******************************************************************************************/
/* Alterado em 09/10/2013 por Dario Jr													  */
/**/	@ li, 086 psay  "|" + PADL(Alltrim(STR(_g18)),08)								/**/
/******************************************************************************************/
/**/	@ li, 096 psay  "|" + PADL(Alltrim(STR(_g01)),08)								/**/
/**/	@ li, 106 psay  "|" + PADL(Alltrim(STR(_g02)),08)								/**/
/**/	@ li, 116 psay  "|" + PADL(Alltrim(STR(_g03)),08)								/**/
/**/	@ li, 126 psay  "|" + PADL(Alltrim(STR(_g04)),08)								/**/
/**/	@ li, 136 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 146 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 156 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 166 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 176 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 23/01/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010100'	//	MATRIZ
/**/	@ li, 053 psay _g13							    picture "999999"				/**/
/**/	@ li, 062 psay _g09							    picture "99999"					/**/
/**/	@ li, 080 psay _g01							    picture "99999"					/**/
/**/	@ li, 089 psay _g02							    picture "99999"					/**/
/**/	@ li, 098 psay _g03							    picture "99999"					/**/
/**/	@ li, 107 psay _g04							    picture "99999"					/**/
/**/	@ li, 116 psay _g14							    picture "99999"					/**/
/**/	@ li, 125 psay _g15							    picture "99999"					/**/
/**/	@ li, 133 psay _g05							    picture "999999"				/**/
/**/	@ li, 143 psay _g06							    picture "999999"				/**/
/**/	@ li, 155 psay _g07							    picture "999,999.99"			/**/
/**/	@ li, 168 psay _g08							    picture "999,999.99"			/**/
/******************************************************************************************/
/* Alterado em 29/09/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010107'	//	ROSARIO DO SUL
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_g16)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_g01)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_g02)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_g14)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_g15)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 163 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 03/03/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ "01010109" .And. MV_PAR05 == 3	.And. MV_PAR06 == 'R08'				  	/**/
/**/						// Luiz E. Magalhães, linha rural 							/**/
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_g19)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_g20)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_g21)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_g22)),08)								/**/
/**/	@ li, 113 psay  "|" 															/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 173 psay  "|" 															/**/
/******************************************************************************************/
/******************************************************************************************/
/* Alterado em 29/09/2013 por Dario Jr													  */
/**/ElseIf CNUMEMP $ '01010109;01010110'	//	TEUTONIA
/**/	@ li, 053 psay  "|" + PADL(Alltrim(STR(_g13)),08)								/**/
/**/	@ li, 063 psay  "|" + PADL(Alltrim(STR(_g09)),08)								/**/
/**/	@ li, 073 psay  "|" + PADL(Alltrim(STR(_g01)),08)								/**/
/**/	@ li, 083 psay  "|" + PADL(Alltrim(STR(_g02)),08)								/**/
/**/	@ li, 093 psay  "|" + PADL(Alltrim(STR(_g14)),08)								/**/
/**/	@ li, 103 psay  "|" + PADL(Alltrim(STR(_g15)),08)								/**/
/**/	@ li, 113 psay  "|" + PADL(Alltrim(STR(_g03)),08)								/**/
/**/	@ li, 123 psay  "|" + PADL(Alltrim(STR(_g04)),08)								/**/
/**/	@ li, 133 psay  "|" + PADL(Alltrim(STR(_g05)),08)								/**/
/**/	@ li, 143 psay  "|" + PADL(Alltrim(STR(_g06)),08)								/**/
/**/	@ li, 153 psay  "|" + PADL(Alltrim(STR(_g07)),08)								/**/
/**/	@ li, 163 psay  "|" + PADL(Alltrim(STR(_g08)),08)								/**/
/**/	@ li, 173 psay  "|" 															/**/
/******************************************************************************************/
	Else
/**/	@ li, 070 psay _g13                picture "999999"	 	 						/**/
		@ li, 081 psay _g01                picture "999999"
		@ li, 089 psay _g02                picture "999999"
		@ li, 099 psay _g03                picture "999999"
		@ li, 109 psay _g04                picture "999999"
		@ li, 123 psay _g05                picture "999999"
		@ li, 133 psay _g06                picture "999999"
		@ li, 146 psay _g07                picture "999999"
		@ li, 159 psay _g08                picture "9,999,999.99
/**/Endif														  						/**/
/*																						  */
/******************************************************************************************/

li++
li++
li++
@ li, 000 psay "CONFERENTE: ____________________________________"

( cAliasSZ5 )->( dbCloseArea() )
dbSelectArea( "SZ5" )

Set Device To Screen

If aReturn[5]==1
	//Set Printer TO
	//dbcommitAll()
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
AADD(aRegs,{cPerg,"01","Data   de         	?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data  ate         	?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Colaborador de    	?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"04","Colaborador ate   	?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"05","Tipo de Linha ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Urbano","","","","","Especial","","","","","Rural","","","","","Todas","","","","","","","","","",""})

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RELGRAF    ºAutor  ³Dario Jr           º Data ³  07/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ IMPRESSÁO DE RELATORIO GRAFICO							  º±±
±±º          ³ 			                        						  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºObs:      ³ 															  º±±
±±º          ³															  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
/*
STATIC FUNCTION RELGRAF

Private nLinha	:=	0
Private nTotLin	:=	0

cAliasSZ5:= GetNextAlias()
aStruSZ5 := SZ5->( dbStruct() )
cQuery := " SELECT SZ5.*, SRA.RA_NOME "
cQuery += " FROM "+RetSqlName("SZ5")+" SZ5, "+RetSqlName("SRA")+" SRA "
cQuery += " WHERE "
cQuery += " SZ5.Z5_FILIAL ='"+xFilial("SZ5")+"' AND "
cQuery += " SRA.RA_FILIAL ='"+xFilial("SRA")+"' AND "
cQuery += " SZ5.Z5_MAT    = SRA.RA_MAT AND "
cQuery += " SZ5.Z5_MAT     between '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
If MV_PAR05 == 1 
	cQuery += " SZ5.Z5_TLINHA = '1' AND "
ElseIf MV_PAR05 == 2
	cQuery += " SZ5.Z5_TLINHA = '2' AND "
EndIf	
cQuery += " SZ5.Z5_DATA    between '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "' AND "
cQuery += " SZ5.D_E_L_E_T_ = ' ' AND "
cQuery += " SRA.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SZ5.Z5_FILIAL, SZ5.Z5_DATA, SRA.RA_NOME "

cQuery := ChangeQuery( cQuery )

dbUseArea( .t., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSZ5, .f., .t. )

For nLoop := 1 To Len( aStruSZ5 )
	If aStruSZ5[ nLoop, 2 ] <> "C"
		TcSetField(cAliasSZ5,aStruSZ5[nLoop,1],aStruSZ5[nLoop,2],aStruSZ5[nLoop,3],aStruSZ5[nLoop,4])
	EndIf
Next nLoop

// Define o Objeto para impressão do Relatório
oPrint := TMSPrinter():New("Relatório de Conferëncia de Digita;áo de Caixa")
oPrint:SetCurrentPrinterInUse()

// Define o tamanho do Papel que será adotado pela impressora
#define DMPAPER_A4 9									// A4 210 x 297 mm


// Define Fonte
oFont1 := TFont():New('Microsoft Sans Serif',,-10,,.F.)
oPrint:SetFont(oFont1)
oFont2 := TFont():New('Verdana',,-10,,.T.)
oFont3 := TFont():New('Verdana',,-8,,.F.)
oFont4 := TFont():New('Times New Roman',,-10,,.F.)
oFont5 := TFont():New('Tahoma',,-18,,.T.)
	
// Define padrão de Formato de Pagina
nPageHeight	:=	210
nPageWidth	:=	297
//	Define a Orientação do Relatório		(Paisagem)
oPrint:SetLandscape()									// Se Relatório Analítico
oPrint:GetOrientation()
nHorzRes	:=	3389	//oPrint:nHorzRes()			//	Resolução Horizontal da Impressora
nVertRes	:=	2380	//oPrint:nVertRes()			//	Resolução Vertical da Impressora
nTotLin		:=	nVertRes
TAMANHO	:=	"G"
cType	:=	"220"
aReturn	:=	{ "Zebrado", 1,"Administracao", 2, 1,"Relatório de Conferëncia de Digita;áo de Caixa",,1 }


InitPrint(,"RELGRAF",cType)

SetDefault(aReturn,cAliasSZ5)

if !oPrint:Setup() .or. !oPrint:isPrinterActive()
	return
endif

//Inicia a Página
oPrint:StartPage()
m_Pag	:=	1
nLinha	:=	10
nColuna	:=	10
nLinFim	:=	nVertRes - 10
nColFim	:=	nHorzRes - 10	

// Cabeçalho padrão
IMPCAB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantamento de Dados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasSZ5)
DbGoTop()
Do While !( cAliasSZ5 )->(Eof())
	If nlinha > (nTotlin - 150)
		IMPCAB()
	Endif
	_t01 := _t02 := _t03 := _t04 := _t05 := _t06 := _t07 := _t08 := _t09 := _t10 := _t11 := _t12:= _t13:= 0
	_g01 := _g02 := _g03 := _g04 := _g05 := _g06 := _g07 := _g08 := _g09 := _g10 := _g11 := _g12:= _g13:= 0
	_lMESMO    := .T.
	_xDATA     := (cAliasSZ5)->Z5_DATA
	cWhile1    := "Dtos(_xDATA) == Dtos((cAliasSZ5)->Z5_DATA) .And. !( cAliasSZ5 )->(Eof())"
	//@ li, 000 PSAY "Data: "+Dtoc(_xDATA)
	li         += 1
	DbSelectArea( cAliasSZ5 )
	Do While _lMESMO .And. !Eof() // mesma
		If nlinha > (nTotlin - 150)
			IMPCAB()
		Endif
		
		_inform := (cAliasSZ5)->(Z5_VT+Z5_VTTC+Z5_PE+Z5_PETC+Z5_VT_ELET+Z5_PE_ELET)

		//@ li, 000 psay ( cAliasSZ5 ) -> z5_dtconf    picture "99/99/99"
		oPrint:Say(nLinha,nColuna + 0000,DtoC((CALIASSZ5)->Z5_DTCONF),oFont3)
		//@ li, 012 psay Left( ( cAliasSZ5 ) -> ra_nome , 30 )
		oPrint:Say(nLinha,nColFim - 3200,(CALIASSZ5)->RA_NOME,oFont3)
		//@ li, 046 psay ( cAliasSZ5 ) -> z5_carro     picture "@!"
		oPrint:Say(nLinha,nColFim - 2750,(CALIASSZ5)->Z5_CARRO,oFont3)
		//@ li, 054 psay ( cAliasSZ5 ) -> z5_qtpsg     picture "99999"
		oPrint:Say(nLinha,nColFim - 2660,Transform("@E 99999",Str((CALIASSZ5)->Z5_QTPSG)),oFont3)
		//@ li, 062 psay ( cAliasSZ5 ) -> z5_isentos   picture "99999"
		oPrint:Say(nLinha,nColFim - 2450,Transform("@E 99999",Str((CALIASSZ5)->Z5_ISENTOS)),oFont3)
		//@ li, 071 psay ( cAliasSZ5 ) -> z5_INTEGR    picture "99999"
		oPrint:Say(nLinha,nColFim - 2250,Transform("@E 99999",Str((CALIASSZ5)->Z5_INTEGR)),oFont3)
		//@ li, 080 psay ( cAliasSZ5 ) -> z5_VT		 picture "99999"
		oPrint:Say(nLinha,nColFim - 2180,Transform("@E 99999",Str((CALIASSZ5)->Z5_VT)),oFont3)
		//@ li, 089 psay ( cAliasSZ5 ) -> z5_PE        picture "99999"
		oPrint:Say(nLinha,nColFim - 2100,Transform("@E 99999",Str((CALIASSZ5)->Z5_PE)),oFont3)
		//@ li, 098 psay ( cAliasSZ5 ) -> z5_VTTC      picture "99999"
		oPrint:Say(nLinha,nColFim - 1920,Transform("@E 99999",Str((CALIASSZ5)->Z5_VTTC)),oFont3)
		//@ li, 107 psay ( cAliasSZ5 ) -> z5_PETC      picture "99999"
		oPrint:Say(nLinha,nColFim - 1780,Transform("@E 99999",Str((CALIASSZ5)->Z5_PETC)),oFont3)
		//@ li, 116 psay ( cAliasSZ5 ) -> z5_VT_ELET   picture "99999"
		oPrint:Say(nLinha,nColFim - 1600,Transform("@E 99999",Str((CALIASSZ5)->Z5_VT_ELET)),oFont3)
		//@ li, 125 psay ( cAliasSZ5 ) -> z5_PE_ELET   picture "99999"
		oPrint:Say(nLinha,nColFim - 1400,Transform("@E 99999",Str((CALIASSZ5)->Z5_PE_ELET)),oFont3)
		//@ li, 134 psay ( cAliasSZ5 ) -> z5_VTINFOR   picture "99999"
		oPrint:Say(nLinha,nColFim - 1200,Transform("@E 99999",Str((CALIASSZ5)->Z5_VTINFOR)),oFont3)
		//@ li, 144 psay _inform					     picture "999,999.99"
		oPrint:Say(nLinha,nColFim - 1010,Transform("@E 999,999.99",Str(_inform)),oFont3)
		//@ li, 155 psay ( cAliasSZ5 ) -> z5_DIFVALE   picture "999,999.99"
		oPrint:Say(nLinha,nColFim - 0800,Transform("@E 999,999.99",Str((CALIASSZ5)->Z5_DIFVALE)),oFont3)
		//@ li, 168 psay ( cAliasSZ5 ) -> z5_DIFVLR    picture "999,999.99"
		oPrint:Say(nLinha,nColFim - 0600,Transform("@E 999,999.99",Str((CALIASSZ5)->Z5_DIFVLR)),oFont3)
		//@ li, 190 psay ( cAliasSZ5 ) -> z5_COD
		oPrint:Say(nLinha,nColFim - 0380,(CALIASSZ5)->Z5_COD,oFont3)

		_t12 := _t12 + ( cAliasSZ5 ) -> Z5_PETC2
		_g12 := _g12 + ( cAliasSZ5 ) -> Z5_PETC2
		_t13 := _t13 + ( cAliasSZ5 ) -> Z5_QTPSG
		_g13 := _g13 + ( cAliasSZ5 ) -> Z5_QTPSG
		//																						  //
		////////////////////////////////////////////////////////////////////////////////////////////
		
		_t01 := _t01 + ( cAliasSZ5 ) -> z5_vt
		_t02 := _t02 + ( cAliasSZ5 ) -> z5_pe
		_t03 := _t03 + ( cAliasSZ5 ) -> z5_vttc
		_t04 := _t04 + ( cAliasSZ5 ) -> z5_petc
		_t05 := _t05 + ( cAliasSZ5 ) -> z5_vtinfor
		_t06 := _t06 + _inform
		_t07 := _t07 + ( cAliasSZ5 ) -> z5_difvale
		_t08 := _t08 + ( cAliasSZ5 ) -> z5_difvlr
		_t09 := _t09 + ( cAliasSZ5 ) -> z5_isentos
		_t10 := _t10 + ( cAliasSZ5 ) -> z5_integr
		_t11 := _t11 + ( cAliasSZ5 ) -> z5_peurc
		
		_g01 := _g01 + ( cAliasSZ5 ) -> z5_vt
		_g02 := _g02 + ( cAliasSZ5 ) -> z5_pe
		_g03 := _g03 + ( cAliasSZ5 ) -> z5_vttc
		_g04 := _g04 + ( cAliasSZ5 ) -> z5_petc
		_g05 := _g05 + ( cAliasSZ5 ) -> z5_vtinfor
		_g06 := _g06 + _inform
		_g07 := _g07 + ( cAliasSZ5 ) -> z5_difvale
		_g08 := _g08 + ( cAliasSZ5 ) -> z5_difvlr
		_g09 := _g09 + ( cAliasSZ5 ) -> z5_isentos
		_g10 := _g10 + ( cAliasSZ5 ) -> z5_integr
		_g11 := _g11 + ( cAliasSZ5 ) -> z5_peurc
		
		nLinha	:=	nLinha(nLinha)
		( cAliasSZ5 )->( dbSkip() )
		If &(cWhile1)
			Loop
		Else
			_lMESMO:=.F.
		EndIf
	Enddo
	
	DbSelectArea( cAliasSZ5 )
	//@ li, 010 psay "** Total ->"
	//@ li, 070 psay _t13                picture "99999"
	//@ li, 081 psay _t01                picture "999999"
	//@ li, 089 psay _t02                picture "999999"
	//@ li, 099 psay _t03                picture "999999"
	//@ li, 109 psay _t04                picture "999999"
	//@ li, 123 psay _t05                picture "999999"
	//@ li, 133 psay _t06                picture "999999"
	//@ li, 146 psay _t07                picture "999999"
	//@ li, 159 psay _t08                picture "9,999,999.99"
	li         += 2
	DbSelectArea( cAliasSZ5 )
EndDo
li++
//@ li, 010 psay "** Total Geral ->"
//@ li, 070 psay _g13                picture "999999"
//@ li, 081 psay _g01                picture "999999"
//@ li, 089 psay _g02                picture "999999"
//@ li, 099 psay _g03                picture "999999"
//@ li, 109 psay _g04                picture "999999"
//@ li, 123 psay _g05                picture "999999"
//@ li, 133 psay _g06                picture "999999"
//@ li, 146 psay _g07                picture "999999"
//@ li, 159 psay _g08                picture "9,999,999.99
li++
li++
li++
//@ li, 000 psay "CONFERENTE: ____________________________________"

// Fecha os Arquivos temporários
( cAliasSZ5 )->( dbCloseArea() )
dbSelectArea( "SZ5" )

// Apresenta o Relatório para o usuário ou imprime
oPrint:EndPage()   
Set Filter To
Set device to Screen
If aReturn[5] == 1
	SET PRINTER TO
	oPrint:Preview()
Else
	oPrint:Print() 
Endif

MS_FLUSH()

oPrint:ResetPrinter()

Return
*/



// ***************************************************************************************************************
// ***************************************************************************************************************
// **********************************  Função para Incrementar a Linha *******************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
Static Function nLinha(_nLinha)//,cTpCb_Rd)
If _nLinha == Nil
	_nLinha	:=	nLinha
Endif
nLinha	:=	_nLinha + 50
If nLinha > (nTotlin - 150)
	m_Pag	+= 1
	oPrint:EndPage()
	oPrint:StartPage()
	nLinha	:=	10
	// Cabeçalho padrão
	IMPCAB()
Endif
return(nLinha)

// ***************************************************************************************************************
// ***************************************************************************************************************
// **********************************  Função para Imprimir o Cabeçalho*******************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
Static Function IMPCAB()

//oPrint:Line(nLinha,nColFim - 3270,nLinFim - 10,nColFim - 3250)
//oPrint:Line(nLinha,nColFim - 3050,nLinFim - 10,nColFim - 3050)
//oPrint:Line(nLinha,nColFim - 2950,nLinFim - 10,nColFim - 2950)
//oPrint:Line(nLinha,nColFim - 2850,nLinFim - 10,nColFim - 2850)
//oPrint:Line(nLinha,nColFim - 2750,nLinFim - 10,nColFim - 2750)
//oPrint:Line(nLinha,nColuna + 2650,nLinha,nColFim - 10)
oPrint:Box(nLinha,nColuna,nLinha + 100,nColFim - 10)
oPrint:Say(nLinha,nColuna + 0050,"DATA"			,oFont2)
oPrint:Line(nLinha,nColFim- 3210,nLinha + 100,nColFim - 3210)
oPrint:Say(nLinha,nColFim - 1880,"TOTAL"		,oFont2)
oPrint:Line(nLinha,nColFim- 2610,nLinha + 100,nColFim - 2610)
oPrint:Say(nLinha,nColFim - 1120,"CONTAGEM"		,oFont2)
oPrint:Line(nLinha,nColFim- 1210,nLinha + 100,nColFim - 1210)
oPrint:Say(nLinha,nColFim - 0700,"PARECER"		,oFont2)
oPrint:Line(nLinha,nColFim- 0810,nLinha + 100,nColFim - 0810)
oPrint:Line(nLinha,nColFim- 0410,nLinha + 100,nColFim - 0410)
nLinha := nLinha(nLinha)
oPrint:Line(nLinha,nColuna + 0000,nLinha,nColFim - 10)
oPrint:Say(nLinha,nColuna + 0000,"CONFER."		,oFont2)
oPrint:Say(nLinha,nColFim - 3200,"COBRADOR"		,oFont2)
oPrint:Line(nLinha,nColFim- 2760,nLinha + 50,nColFim - 2760)
oPrint:Say(nLinha,nColFim - 2750,"CARRO"		,oFont2)
oPrint:Say(nLinha,nColFim - 2600,"ROLETA"		,oFont2)
oPrint:Line(nLinha,nColFim- 2460,nLinha + 50,nColFim - 2460)
oPrint:Say(nLinha,nColFim - 2450,"ISENTOS"		,oFont2)
oPrint:Line(nLinha,nColFim- 2260,nLinha + 50,nColFim - 2260)
oPrint:Say(nLinha,nColFim - 2250,"INTEGR"		,oFont2)
oPrint:Line(nLinha,nColFim- 2090,nLinha + 50,nColFim - 2090)
oPrint:Say(nLinha,nColFim - 2080,"VT"			,oFont2)
oPrint:Line(nLinha,nColFim- 2010,nLinha + 50,nColFim - 2010)
oPrint:Say(nLinha,nColFim - 2000,"PE"			,oFont2)
oPrint:Line(nLinha,nColFim- 1910,nLinha + 50,nColFim - 1910)
oPrint:Say(nLinha,nColFim - 1900,"VT(TC)"		,oFont2)
oPrint:Line(nLinha,nColFim- 1760,nLinha + 50,nColFim - 1760)
oPrint:Say(nLinha,nColFim - 1750,"PE(TC)"		,oFont2)
oPrint:Line(nLinha,nColFim- 1620,nLinha + 50,nColFim - 1620)
oPrint:Say(nLinha,nColFim - 1600,"VT(ELET)"		,oFont2)
oPrint:Line(nLinha,nColFim- 1420,nLinha + 50,nColFim - 1420)
oPrint:Say(nLinha,nColFim - 1400,"PE(ELET)"		,oFont2)
//oPrint:Line(nLinha,nColFim- 1220,nLinha + 50,nColFim - 1220)
oPrint:Say(nLinha,nColFim - 1200,"INFORM"		,oFont2)
oPrint:Line(nLinha,nColFim- 1020,nLinha + 50,nColFim - 1020)
oPrint:Say(nLinha,nColFim - 1000,"CONFER"		,oFont2)
//oPrint:Line(nLinha,nColFim- 0810,nLinha + 50,nColFim - 0810)
oPrint:Say(nLinha,nColFim - 0800,"DIF VALES"	,oFont2)
oPrint:Line(nLinha,nColFim- 0610,nLinha + 50,nColFim - 0610)
oPrint:Say(nLinha,nColFim - 0600,"DIF VALOR"	,oFont2)
//oPrint:Line(nLinha,nColFim- 0410,nLinha + 50,nColFim - 0410)
oPrint:Say(nLinha,nColFim - 0400,"CODIGO"		,oFont2)
nLinha := nLinha(nLinha)
oPrint:Line(nLinha,nColuna + 0000,nLinha,nColFim - 10)
nLinha := nLinha(nLinha)

RETURN()

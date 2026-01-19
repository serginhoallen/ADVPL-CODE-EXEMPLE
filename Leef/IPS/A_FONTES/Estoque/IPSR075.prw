#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_IPSR075 ³ Autor ³ Joao Mattos           ³ Data ³06.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Remessas Digitadas de Produtores/Importadores ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_IPSR075()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function IPSR075()

Private Titulo    := 'Relatorio de Remessas Digitadas de Produtores/Importadores'
Private Tamanho   := "G"
Private Cdesc1    := OemToAnsi("Relatorio de Remessas Digitadas de Produtores/Importadores")
Private Cdesc2    := OemToAnsi("")
Private Cdesc3    := OemToAnsi("")
Private aReturn   := {"Zebrado",1,"SD2"  , 1 ,1, 1,"",1}
Private nLastKey  := 0
Private cString   := "SD2"
Private wnrel     := "IPSR075"
Private NomeProg  := "IPSR075"
Private aDriver   := LeDriver()
Private cCompac   := aDriver[1]
Private cNormal   := aDriver[2]
Private aPerg     := {}
Private cPerg     := PADR("IPSR75",10)
Private wnrel     := Setprint(cstring,wnrel,cPerg,Titulo ,cdesc1,cdesc2,cdesc3,.F.,,.f.,Tamanho,,.f.)

// Cria grupo de perguntas
IPSR075PERG(cPerg)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Pergunte(cPerg,.f.)

RptStatus( { || Remessas(cPerg)  },"Imprimindo Remessas Digitadas...","Aguarde")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³REMESSAS  ³ Autor ³ Joao Mattos           ³ Data ³06.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Remessas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REMESSAS()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Remessas()  

Local aArea         := GetArea()
Local aDados        := {}
Local cSelect       := "" 
Local dDataDe       := Ctod('')
Local dDataAte      := Ctod('')
Local nPerColeta    := 0
Local cEstadoDe     := ""
Local cEstadoAte    := ""
Local nDistColeta   := 0
Local cColetCod     := Padr(GetMv("IP_COLECOD"),6) // codigo do fornecedor coletor
Local cColetLoj     := Padr(GetMv("IP_COLELOJ"),2) // loja do fornecedor coletor
Local cGruposGrx    := "'" + Strtran(GetMv("IP_GRXLUBR"),"/","','") + "'" // grupos das graxas e lubrificantes
Local nVal3TRIM     := GetMv("IP_COL3TR") // Valor da média relativo ao 3o. trimestre de 2007 - pois não existem dados
Local nVal4TRIM     := GetMv("IP_COL4TR") // Valor da média relativo ao 4o. trimestre de 2007 - pois não existem dados
Local nX            := 0
Local aTrimestres   := {}
Local dDtMedIni     := Ctod('')
Local dDtMedFim     := Ctod('')
Local nValColeta    := 0
Local nMedColeta    := 0
Local cExcTES       := ""

SA2->( DbSetOrder(1) )
SA2->( DbSeek(xFilial("SA2") + cColetCod + cColetLoj ))
cNomeColetor := Trim(SA2->A2_NOME)

Private m_pag := 1

Pergunte(cPerg,.f.)
dDataAte    := Mv_Par01 // Data Base
nPerColeta  := Mv_Par02 // Percentual Coleta
cEstadoDe   := Mv_Par03 // Estado de
cEstadoAte  := Mv_Par04 // Estado Ate
//nDistColeta := Mv_Par05 // Distribuicao Coleta
cExcTES     := "'" + Strtran(Mv_Par05,"/","','") + "'" // exceto TES
dDataDe     := Stod( Strzero(Year(dDataAte),4) + Strzero(Month(dDataAte),2) + "01" )

titulo += " - De: " + Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4) + " ate " + Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4)

//                                        Relatorio de Remessas Digitadas de Produtores/Importadores - De 01/11/2007 a 30/11/2007
Cabec1   := "Mes/Ano Produtor                                 UF Vol.Produzido (L) Vol.Importado (L) Vol.Comercializado (L) Vol. Coleta (L) Vol. Disp.Coleta (L)"
//           99/9999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX   999,999,999,999   999,999,999,999        999,999,999,999     999,999,999,999
//                                                                                   Status da Remessa:  Liberada para ANP 
Cabec2   := Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4)
//           01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                     1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

// Query sem Dispensa Coleta, ou seja, todos.
cSelect := " SELECT D2_EST, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D2_TES "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD2.D2_GRUPO IN (" + cGruposGrx + ")" 
cSelect += " AND SD2.D2_EST   <> 'EX' "
cSelect += " AND SB1.B1_GRUPO IN (" + cGruposGrx + ")" 
//cSelect += " AND SB1.B1_COLETA IN ('SN') " // Somente com o campo preenchido 
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D2_EST "
cSelect += " ORDER BY SD2.D2_EST "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = Estado
//  Elemento 2 = Volume Produzido
//  Elemento 3 = Volume Importado
//  Elemento 4 = Volume Comercializado
//  Elemento 5 = Volume Coleta igual a Sim
//  Elemento 6 = Volume Coleta igual a Nao
//  Elemento 7 = Volume Coleta 
	aAdd ( aDados, { TRABA->D2_EST, TRABA->QUANTIDADE, 0, TRABA->QUANTIDADE, 0, 0, 0 } )
	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Query Coleta igual a NAO
cSelect := " SELECT D2_EST, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D2_TES "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD2.D2_GRUPO IN (" + cGruposGrx + ")" 
cSelect += " AND SB1.B1_GRUPO IN (" + cGruposGrx + ")" 
cSelect += " AND SD2.D2_TIPO IN ('N')" 
cSelect += " AND SD2.D2_EST   <> 'EX' "
cSelect += " AND SB1.B1_COLETA = 'N' " // 
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D2_EST "
cSelect += " ORDER BY SD2.D2_EST "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = Estado
//  Elemento 2 = Volume Produzido
//  Elemento 3 = Volume Importado
//  Elemento 4 = Volume Comercializado
//  Elemento 5 = Volume Coleta igual a Sim
//  Elemento 6 = Volume Coleta igual a Nao
//  Elemento 7 = Volume Coleta
	If ( nScan := Ascan ( aDados, { |X| X[1] == TRABA->D2_EST } ) ) > 0
		aDados[nScan][6] += TRABA->QUANTIDADE
	EndIf

	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Query Coleta igual a SIM
cSelect := " SELECT D2_EST, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D2_TES "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD2.D2_GRUPO IN (" + cGruposGrx + ")" 
cSelect += " AND SB1.B1_GRUPO IN (" + cGruposGrx + ")" 
cSelect += " AND SD2.D2_TIPO IN ('N')" 
cSelect += " AND SB1.B1_COLETA = 'S' " 
cSelect += " AND SD2.D2_EST   <> 'EX' "
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D2_EST "
cSelect += " ORDER BY SD2.D2_EST "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = Estado
//  Elemento 2 = Volume Produzido
//  Elemento 3 = Volume Importado
//  Elemento 4 = Volume Comercializado
//  Elemento 5 = Volume Coleta igual a Sim
//  Elemento 6 = Volume Coleta igual a Nao
//  Elemento 7 = Volume Coleta
	If ( nScan := Ascan ( aDados, { |X| X[1] == TRABA->D2_EST } ) ) > 0
		aDados[nScan][5] += TRABA->QUANTIDADE
	EndIf

	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()
                                              
/*
If dDataAte >= Ctod('01/01/2008') .And. dDataAte <= Ctod('31/03/2008')

	// a media eh do quarto trimestre de 2007
	nMedColeta :=nVal4TRIM
	
ElseIf dDataAte < Ctod("01/01/2008")

	// a media eh do terceiro trimestre de 2007
	nMedColeta :=nVal3TRIM

Else

	// Monta as datas para as médias, inicial e final
	If     Month(dDataDe) == 1 .Or. Month(dDataDe) == 2 .Or. Month(dDataDe) == 3
		dDtMedIni     := Stod( Strzero(Year(dDataAte-1),4) + "10" + "01" )
		dDtMedFim     := Stod( Strzero(Year(dDataAte-1),4) + "12" + "31" )
	ElseIf Month(dDataDe) == 4 .Or. Month(dDataDe) == 5 .Or. Month(dDataDe) == 6
		dDtMedIni     := Stod( Strzero(Year(dDataAte),4) + "01" + "01" )
		dDtMedFim     := Stod( Strzero(Year(dDataAte),4) + "03" + "31" )
	ElseIf Month(dDataDe) == 7 .Or. Month(dDataDe) == 8 .Or. Month(dDataDe) == 9
		dDtMedIni     := Stod( Strzero(Year(dDataAte),4) + "04" + "01" )
		dDtMedFim     := Stod( Strzero(Year(dDataAte),4) + "06" + "30" )
	ElseIf Month(dDataDe) == 10 .Or. Month(dDataDe) == 11 .Or. Month(dDataDe) == 12
		dDtMedIni     := Stod( Strzero(Year(dDataAte),4) + "07" + "01" )
		dDtMedFim     := Stod( Strzero(Year(dDataAte),4) + "09" + "30" )
	EndIf

	// Query para efetuar as médias SOH DOS PRODUTOS COM COLETA IGUAL A SIM
	cSelect := " SELECT D2_FILIAL, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
	cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
	cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D2_TES "
	cSelect += " WHERE "
	cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
	cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDtMedIni) + "') AND ('" + Dtos(dDtMedFim) + "') "
	cSelect += " AND SB1.B1_GRUPO IN (" + cGruposGrx + ")" 
//	cSelect += " AND SD2.D2_GRUPO IN (" + cGruposGrx + ")" 
	cSelect += " AND SD2.D2_TIPO IN ('N')" 
	cSelect += " AND SB1.B1_COLETA = 'S' "

	cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

	// Incrementado a selecao de codigo de TES
	cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

	cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
	cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
	cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
//	cSelect += " GROUP BY D2_FILIAL "
	cSelect += " GROUP BY D2_FILIAL,D2_EST "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa query do relatorio.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery(cSelect)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
	SetRegua(0)
	DbGoTop()
	nValColeta := Iif(TRABA->QUANTIDADE==Nil .Or. Empty(TRABA->QUANTIDADE),0,TRABA->QUANTIDADE)
	nMedColeta := ( nValColeta / 3 ) * ( nPerColeta / 100 )
	DbSelectArea("TRABA")
	DbCloseArea()
EndIf
  
*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aDados))
For nX := 1 to Len(aDados)
	IncRegua()

//  Array aDados
//  Elemento 1 = Estado
//  Elemento 2 = Volume Produzido
//  Elemento 3 = Volume Importado
//  Elemento 4 = Volume Comercializado
//  Elemento 5 = Volume Dispensa Coleta igual a Sim
//  Elemento 6 = Volume Dispensa Coleta igual a Nao
	If Prow() >= 60 .or. M_Pag == 1
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,18)
		@Prow()+1  , 008 PSAY Trim(SM0->M0_NOMECOM)
//		@Prow()    , 072 PSAY "Status da Remessa:  Liberada para ANP"
	EndIf

	@Prow()+1  , 049 PSAY aDados[nX][1]
	@Prow()    , 054 PSAY aDados[nX][2] Picture "@E 999,999,999,999" 
	@Prow()    , 072 PSAY aDados[nX][3] Picture "@E 999,999,999,999" 
	@Prow()    , 095 PSAY aDados[nX][4] Picture "@E 999,999,999,999" 
//	If nDistColeta == 2
		@Prow()    , 115 PSAY aDados[nX][5] Picture "@E 999,999,999,999"
		@Prow()    , 131 PSAY aDados[nX][6] Picture "@E 999,999,999,999"
//	ElseIf nDistColeta == 3
//		@Prow()    , 115 PSAY aDados[nX][6] Picture "@E 999,999,999,999"
//	Else
//		@Prow()    , 115 PSAY aDados[nX][2] Picture "@E 999,999,999,999"
//	EndIf

	@Prow()+1  , 037 PSAY "Coletor: " + cNomeColetor
	
	// Soh imprime media da coleta para o estado do RS
/* 
	If aDados[nX][1] == "RS"
		@Prow()    , 095 PSAY "Volume Coleta: " + Transform(nMedColeta, "@E 999,999,999,999" )
	Else
		@Prow()    , 095 PSAY "Volume Coleta: " + Transform(0, "@E 999,999,999,999" )
	EndIf
*/


Next nX

If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR075PERG³Autor ³ Joao Mattos           ³ Data ³06/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria grupo de perguntas do programa IPSR075                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPSR075PERG(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Petroquimica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IPSR075PERG(cPerg)

Local aPergs   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}
aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe o ultimo dia do mes")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Data Base?  "       ,"","","mv_ch1","D", 8,0,0,"G",""           ,"mv_par01",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Percentual de Coleta?  "       ,"","","mv_ch2","N", 6,2,0,"G",""           ,"mv_par02",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe Estado Inicial")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Estado De? "       ,"","","mv_ch3","C", 2,0,0,"G",""           ,"mv_par03",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe Estado Final")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Estado Ate? "       ,"","","mv_ch4","C", 2,0,0,"G",""           ,"mv_par04",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )


//aHelpPor := {} 
//aHelpEng := {} 
//aHelpSpa := {}
//aAdd(aHelpPor,"Todos, seleciona todos os produtos") 
//aAdd(aHelpPor,"Coleta, seleciona prod.para coleta") 
//aAdd(aHelpPor,"Sem Coleta, seleciona prod.sem coleta") 
//aHelpEng := aClone(aHelpPor)
//aHelpSpa := aClone(aHelpPor)
//aAdd(aPergs,{ "Produtos?","","","mv_ch5","N", 1,0,0,"C",""          ,"mv_par05","Todos"      ,"","","","","Coleta"      ,"","","","",  "Sem Coleta","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )

//aHelpPor := {} 
//aHelpEng := {} 
//aHelpSpa := {}
//aAdd(aHelpPor,"Distribuicao Coleta")
//aHelpEng := aClone(aHelpPor)
//aHelpSpa := aClone(aHelpPor)
//aAdd(aPergs,{ "Distribuicao Coleta?","","","mv_ch5","N", 1,0,0,"C",""          ,"mv_par05","Todos"      ,"","","","","Sim"      ,"","","","",  "Nao","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Exceto TES")
aAdd(aHelpPor,"Estes TES nao ")
aAdd(aHelpPor,"serao considerados.")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Exceto TES? "       ,"","","mv_ch5","C",30,0,0,"G",""           ,"mv_par05",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )


AjustaSx1(cPerg,aPergs)
Return NIL


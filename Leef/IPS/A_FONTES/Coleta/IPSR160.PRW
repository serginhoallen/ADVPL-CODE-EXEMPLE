#Include 'Protheus.Ch'

#DEFINE cEol ( chr(13)+chr(10) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR160   ³ Autor ³Joao Mattos            ³ Data ³25.06.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ào ³Relatorio de Acompanhamento On-Line de Coleta               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

User Function IPSR160()

Private cString     := "ZF8"
Private m_pag       := 1
Private aOrd        := {}
Private cDesc1      := "Este Relatorio tem como objetivo imprimir o Acompanhamento On-Line de Coleta."
Private cDesc2      := "" 
Private cDesc3      := ""
Private tamanho     := "P"
Private nomeprog    := "IPSR160"
Private aReturn     := {"Normal"  , 1, "Compras/Coleta",     2, 2, 1, "",1}
Private nLastKey    := 0
Private aPerg       := {}
Private cPerg       := Pad("IPSR160",Len(SX1->X1_GRUPO))
Private Li          := 1
Private titulo      := "Acompanhamento On-Line de Coleta"                            

/*
Layout
Placa                  Capaciadade      Volume Coletado            Saldo Fisico                        Saldo Financeiro              
Ixp 9878                    30.000               20.000                  10.000                                  ( Adianta – Vlr Coleta )

Obs.: Adiantamentos em aberto (ZF8) – Valor Coletado no período 

Parâmetros

Placa dE
Placa Ate
Data De
Data Ate.
*/

Private Cabec1      := "Veiculo  Descricao       Capacidade Qt.Coletad  Sd.Fisico Valor Coletado"
//                      XXXXXXXX XXXXXXXXXXxxxxx 99,999,999 99,999,999 99,999,999 999,999,999.99
//                      XXXXXXXX XXXXXXXXXXxxxxx 99,999,999 99,999,999 99,999,999 999,999,999.99
Private cTraco      := "------------------------------------------------------------------------"
//                      Total Geral -----------> 99,999,999 99,999,999 99,999,999 999,999,999.99
//      cTraco          ------------------------------------------------------------------------
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
Private Cabec2      := ""

Private wnrel       := "IPSR160"
Private nTipo       := 18

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

//                           1        2                                 3       4     5   6       7       8    9          10     11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 Variavel  Tipo  Tam Dec   Variavel  GSC   F3       Def01  Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Veículo de?"		           		, "mv_ch1", "C",  8 , 0 ,"MV_PAR01" ,"G" ,"DA3   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"02", "Veículo Ate?"	           		, "mv_ch2", "C",  8 , 0 ,"MV_PAR02" ,"G" ,"DA3   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"03", "Data de?"                		, "mv_ch3", "D",  8 , 0 ,"MV_PAR03" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"04", "Data ate?"                		, "mv_ch4", "D",  8 , 0 ,"MV_PAR04" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )

DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
		MsUnlock()
	End
Next

Pergunte(cPerg,.f.)  

wnrel := SetPrint(cString,WNREL,cPerg, titulo,cDesc1,cDesc2,cDesc3,.F.,"",.f.,tamanho,,.f.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| RunReport(aOrd,@lEnd,wnRel,titulo,Tamanho)},titulo)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RunReport³ Autor ³ Joao Mattos           ³ Data ³ 29/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSR160                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(aOrd,lEnd,WnRel,titulo,Tamanho)

Local aArea       := GetArea()
Local cQuery      := ""
Local cVeicDe     := ""
Local cVeicAte    := ""
Local dDataDe     := Ctod("")
Local dDataAte    := Ctod("")
Local aDados      := {}
Local nQtdeLitros := 0
Local nValColetad := 0
Local nTotCapaci  := 0
Local nTotQtLitr  := 0
Local nTotSdFisi  := 0
Local nTotValCol  := 0
Local nRegistros  := 0
Local aRr         := {}

Private cNewDtDe
Private cNewDtAte

Pergunte(cPerg,.f.)
cVeicDe  := Mv_Par01
cVeicAte := Mv_Par02
dDataDe  := Mv_Par03
dDataAte := Mv_Par04

cNewDtDe  :=  cValtochar(YEAR(dDataDe)) + "-" + StrZero(MONTH(dDataDe),2) + "-" + StrZero(DAY(dDataDe),2)
cNewDtAte :=  cValtochar(YEAR(dDataAte)) + "-" + StrZero(MONTH(dDataAte),2) + "-" + StrZero(DAY(dDataAte),2)


@ 00,000 pSay &cCompac

cQuery := " SELECT * " + cEol
cQuery += " FROM " + RetSqlName("DA3") + " DA3 " + cEol
cQuery += " WHERE DA3_FILIAL = '" + xFilial("DA3") + "' "  + cEol
cQuery += "   AND DA3_COD BETWEEN ('" + cVeicDe + "') AND ('" + cVeicAte + "')
cQuery += "   AND DA3_IDAUTR <> ' ' "  + cEol
cQuery += "   AND D_E_L_E_T_ = ' ' "  + cEol
cQuery += " ORDER BY DA3_COD " + cEol

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery( cQuery )
MEMOWRIT("D:\SQL\IPSR160.SQL", cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
Count to nRegistros
SetRegua( nRegistros )
DbGoTop()
While !Eof()

	IncRegua()
	
	If Prow() > 55 .Or. m_pag == 1
		Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )
	EndIf

	nQtdeLitros := 0
	nValColetad := 0

	// Query para veriricar tabela autotrack conforme este veiculo
	cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103) as DataCertificado " + cEol
	cQuery += " FROM ReturnMessage_IIRTN XYZ " + cEol
	cQuery += " WHERE IIRTN_MCTADDRES = '" + Trim(TRABA->DA3_IDAUTR) + "' " + cEol
	cQuery += "   And Substring(IIRTN_TEXT,1,1) = '_' " + cEol
	cQuery += "   And IIRTN_IMPSIGA Is Null " + cEol
	cQuery += "   And CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 121), 121) BETWEEN ('" + cNewDtDe + "') AND ('" + cNewDtAte + "') " + cEol //cQuery += "   And CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 121), 121 BETWEEN ('" + Dtoc(dDataDe) + "') AND ('" + Dtoc(dDataAte) + "') " + cEol
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa query                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery( cQuery )
	MEMOWRIT("D:\SQL\IPSR160A.SQL",cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRACK")
	DbGoTop()
	While !Eof()
	
		// Desmembra o texto do registro do autotrack
		aTexto := U_DesmText( TRACK->IIRTN_Text, "_" )
		aRr    := StrTokArr( TRACK->IIRTN_Text, "_" )

		// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
		//
		// 1) NRO CERTIFICADO
		// 2) CNPJ ou CPF DO FORNECEDOR
		// 3) QUANTIDADE DE LITROS (INTEIRO)
		// 4  VALOR INTEIRO
		// 5) VALOR DECIMAL
		
		// aCertifi
		// Elemento 01 = Campo 1 da Chave
		// Elemento 02 = Campo 2 da Chave
		// Elemento 03 = Campo 3 da Chave
		// Elemento 04 = Numero do Certificado
		// Elemento 05 = CNPJ ou CPF do Fornecedor
		// Elemento 06 = Quantidade de Litros (Inteiro)
		// Elemento 07 = Valor Unitário
		// Elemento 08 = Data do Certificado
		
		If Len(aRr) == 5
			nQtdeLitros += Val(aTexto[3][1]) // Quantidade de Litros (Inteiro)
			nValColetad += Val(aTexto[3][1]) * (((Val(aTexto[4][1])*100) + Val(aTexto[5][1]))/100) // Valor Coletado
		EndIf
		
		DbSelectArea("TRACK")
		DbSkip()
	EndDo	
	DbSelectArea("TRACK")
	DbCloseArea()
	
	@ Prow()+1,000 PSAY Left(TRABA->DA3_COD,8) 										// Veiculo
	@ Prow()  ,009 PSAY Left(TRABA->DA3_DESC,15) 									// Descricao Veiculo
	@ Prow()  ,025 PSAY TRABA->DA3_CAPACM Picture "@E 99,999,999" 					// Capacidade
	@ Prow()  ,036 PSAY nQtdeLitros Picture "@E 99,999,999" 						// Volume Coletado
	@ Prow()  ,047 PSAY TRABA->DA3_CAPACM - nQtdeLitros  Picture "@E 99,999,999" 	// Saldo Fisico
	@ Prow()  ,058 PSAY nValColetad Picture "@E 999,999,999.99" 					// Valor Coletado

	nTotCapaci += TRABA->DA3_CAPACM
	nTotQtLitr += nQtdeLitros
	nTotSdFisi += ( TRABA->DA3_CAPACM - nQtdeLitros )
	nTotValCol += nValColetad
	
	DbSelectArea("TRABA")
	DbSkip()
EndDo
DbSelectArea("TRABA")
DbCloseArea()

If nRegistros > 0

	@ Prow()+1,000 PSAY cTraco

	@ Prow()+1,000 PSAY "Total Geral ----------->"
	@ Prow()  ,025 PSAY nTotCapaci Picture "@E 99,999,999" 		// Total Capacidade
	@ Prow()  ,036 PSAY nTotQtLitr Picture "@E 99,999,999" 		// Total Volume Coletado
	@ Prow()  ,047 PSAY nTotSdFisi Picture "@E 99,999,999" 		// Total Saldo Fisico
	@ Prow()  ,058 PSAY nTotValCol Picture "@E 999,999,999.99" 	// Total Valor Coletado

	@ Prow()+1,000 PSAY cTraco

EndIf

Set Device to Screen

If aReturn[5]==1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea ( aArea )

Return Nil

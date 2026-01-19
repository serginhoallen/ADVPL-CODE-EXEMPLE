#Include "Protheus.Ch"

#Define  CRLF Chr(13) + Chr(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR140   ³ Autor ³Joao Mattos            ³ Data ³30.03.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ào ³Relatorio de Producao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteração ³ Inclusão da pesquisa por Motorista/Municipio               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³17/09/12  ³ Programador   ³Filipe Bertol                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function IPSR140()

Private cString     := "ZF5"
Private m_pag       := 1
Private aOrd        := {}
Private cDesc1      := "Este Relatorio tem como objetivo imprimir a producao por motorista."
Private cDesc2      := "" 
Private cDesc3      := ""
Private tamanho     := "M"
Private nomeprog    := "IPSR140"
Private aReturn     := {"Normal"  , 1, "Estoque/Custos",     2, 2, 1, "",1}
Private nLastKey    := 0
Private aPerg       := {}
Private cPerg       := Pad("IPSR140N", Len(SX1->X1_GRUPO))
Private Li          := 1
Private titulo      := "Producao por Motorista"                            
Private titulo2     := "Producao por Municipio"                            

// Tamanho pequeno para relatorio sintetico 
Private cCab1       := "  Motorista                                   Quota         Bruto       Liquido"
//
//                      Transportador
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx 
//
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx  999,999   999,999,999   999,999,999
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx  999,999   999,999,999   999,999,999
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx  999,999   999,999,999   999,999,999
Private cTraco1 :=     "-------------------------------------------------------------------------------"
//                      Total do Transportador ------------------>            999,999,999   999,999,999 
//      cTraco1         ------------------------------------------------------------------------------- 
//                      Total Geral ----------------------------->            999,999,999   999,999,999 
//      cTraco1         ------------------------------------------------------------------------------- 
//                      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                                1         2         3         4         5         6         7         8         9        10        11        12        13  

// Tamanho grande para relatorio analitico
Private cCab2a       := "Transportador                             Periodo de: " 
Private cCab2b       := " Motorista                                Quota                Janeiro   Fevereiro       Marco       Abril        Maio       Junho       Julho      Agosto    Setembro     Outubro    Novembro    Dezembro       Total"
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//
//                      Transportador
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx (XXXXXX)
//                                                                                          
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                        XXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                        XXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
Private cTraco2 :=     "-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//                      Total do Transportador ------------------>       Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//      cTraco2         -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                      Total Geral ----------------------------->       Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//      cTraco2         -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
// Tamanho grande para relatorio analitico
Private cCab3a       := " Municipio                                Periodo de: " 
Private cCab3b       := " Est/Municipio                            Quota                Janeiro   Fevereiro       Marco       Abril        Maio       Junho       Julho      Agosto    Setembro     Outubro    Novembro    Dezembro       Total"
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//
//                      Transportador
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx (XXXXXX)
//                                                                                          
//                        XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                        XXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                        XXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx 999,999 Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
Private cTraco3 :=     "-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//                      Total do Transportador ------------------>       Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//      cTraco3         -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                      Total Geral ----------------------------->       Bruto..:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//                                                                       Liquido:   999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 999,999,999 
//      cTraco3         -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

Private Cabec1   := ""
Private Cabec2   := ""
Private Cabec3   := ""
Private Cabec5   := ""
Private Cabec6   := ""
Private wnrel    := "IPSR140"
Private nTipo    := 18

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

//                           1        2                                 3         4     5   6       7       8    9          10     11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 Variavel    Tipo  Tam Dec   Variavel  GSC   F3       Def01  Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Motorista de?"           		, "mv_ch1"  , "C",  6 , 0 ,"MV_PAR01" ,"G" ,"FORIPS", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"02", "Motorista ate?"           		, "mv_ch2"  , "C",  6 , 0 ,"MV_PAR02" ,"G" ,"FORIPS", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"03", "Data de?"                		, "mv_ch3"  , "D",  8 , 0 ,"MV_PAR03" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"04", "Data ate?"                		, "mv_ch4"  , "D",  8 , 0 ,"MV_PAR04" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"05", "Transportador de?"       		, "mv_ch5"  , "C",  6 , 0 ,"MV_PAR05" ,"G" ,"SA4"   , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"06", "Transportador ate?"       		, "mv_ch6"  , "C",  6 , 0 ,"MV_PAR06" ,"G" ,"SA4"   , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"07", "Tipo de relatorio?"       		, "mv_ch7"  , "N",  1 , 0 ,"MV_PAR07" ,"C" ,"   "   , "Sintetico" ,"Analitico"," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"08", "Motorista/Transportador?"   		, "mv_ch8"  , "N",  1 , 0 ,"MV_PAR08" ,"C" ,"   "   , "Motorista","Transportador"," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"09", "Motorista/Municipio?"     		, "mv_ch9"  , "N",  1 , 0 ,"MV_PAR09" ,"C" ,"   "   , "Motorista","Municipio"    ," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"10", "Estado de  ?"     		        , "mv_ch10" , "C",  2 , 0 ,"MV_PAR10" ,"G" ,"12"    , ""         ,""             ," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"11", "Estado Até ?"     		        , "mv_ch11" , "C",  2 , 0 ,"MV_PAR11" ,"G" ,"12"    , ""         ,""," ","   ","    "  ,  ""      } )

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
±±³Fun‡…o    ³ RunReport³ Autor ³ Joao Mattos           ³ Data ³ 30/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSR140                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(aOrd,lEnd,WnRel,titulo,Tamanho)

Local aArea      := GetArea()
Local cQuery     := ""
Local cMotDe     := ""
Local cMotAte    := ""
Local dDataDe    := Ctod('')
Local dDataAt    := Ctod('')
Local cTranpDe   := ""
Local cTranpAt   := ""
Local lSintetico := .t.
Local cCodTra    := ""
Local cCodEst     := ""
Local nTotBruto  := 0
Local nTotLiqui  := 0
Local nTotGBrut  := 0
Local nTotGLiqu  := 0
Local lInicio    := .t.
Local nX         := 0
Local nZ         := 0
Local aBruto     := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
Local aLiquido   := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
Local aTotBrut   := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
Local aTotLiqui  := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
Local nColuna    := 0
Local aDados     := {}
Local aUF        := {}
Local nTotLinha  := 0

Private nOrdem := aReturn[8]

Pergunte(cPerg,.f.)
cMotDe     := Mv_Par01
cMotAte    := Mv_Par02
dDataDe    := Mv_Par03
dDataAt    := Mv_Par04
cTranpDe   := Mv_Par05
cTranpAt   := Mv_Par06
lSintetico := Mv_Par07 == 1

If Year(dDataDe) <> Year(dDataAt)
	Alert("Atenção! Nao podem ser informados anos diferentes no periodo!")
	RestArea(aArea)
	Return Nil
EndIf

@ 00,000 pSay &cCompac

If lSintetico == .t.

	Cabec1    := "Transportador           Periodo de: " + Dtoc(dDataDe) + " Ate " + Dtoc(dDataAt)
	Cabec2    := cCab1
	Cabec5    := " Estado             Municipio                               Total"
	Cabec6	  := ""
	Tamanho   := "P"
	m_pag     := 1
	cCodTra   := ""
	cCodEst   := ""
	lInicio   := .t.
	nTotBruto := 0
	nTotLiqui := 0
	nTotGBrut := 0
	nTotGLiqu := 0
	
	// Sintetico                                                  
	/* Alterração na Query - Filipe Bertol */
	//Motorista / Motorista
	If Mv_Par08 == 1 .AND. Mv_Par09 == 1
		cQuery := " SELECT ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, " + CRLF
		cQuery += " SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, MAX(A2_METALIT) AS QUOTA, SUM(ZF5_QBRUTA) AS QTDE_BRUTA, SUM(ZF5_QLIQUI) AS QTDE_LIQUIDA " + CRLF
	
	//Motorista / Municipio
	ElseIf Mv_Par08 == 1 .AND. Mv_Par09 == 2
		cQuery := " SELECT ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, MAX(A2_METALIT) AS QUOTA, SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, SUM(ZF6_QTDE) AS QTDE_BRUTA   " + CRLF 
	
	//Transportador / Motorista
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 1
		cQuery := " SELECT ZF5_CODTRA, MAX(A4_NOME) AS TRANSPORTADOR, ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, " + CRLF
		cQuery += " SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, MAX(A2_METALIT) AS QUOTA, SUM(ZF5_QBRUTA) AS QTDE_BRUTA, SUM(ZF5_QLIQUI) AS QTDE_LIQUIDA " + CRLF
	
	//Transportador / Municipio
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 2
		cQuery := " SELECT ZF5_CODTRA, MAX(A4_NOME) AS TRANSPORTADOR, MAX(A2_METALIT) AS QUOTA, SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, SUM(ZF6_QTDE) AS QTDE_BRUTA " + CRLF
	EndIf
	cQuery += " FROM " + RetSqlName("ZF5") + " ZF5 " 
	cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON  A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = ZF5_CODMOT " + CRLF
	
	//Selecionou Municipio
	//if Mv_Par09 == 2
		cQuery += " INNER JOIN " + RetSqlName("ZF6") + " ZF6 ON  ZF6_FILIAL = '" + xFilial("ZF6") + "' AND ZF6_COLETA = ZF5_COLETA " + CRLF
	//EndIf
	cQuery += " INNER JOIN " + RetSqlName("SA4") + " SA4 ON  A4_FILIAL = '" + xFilial("SA4") + "' AND A4_COD = ZF5_CODTRA " + CRLF
	cQuery += " WHERE ZF5_FILIAL = '" + xFilial("ZF5") + "' " + CRLF 
	
	//Selecionou Municipio
	if Mv_Par09 == 2
		cQuery += "   AND ZF6_FILIAL = '" + xFilial("ZF6") + "' "  + CRLF
		cQuery += "   AND ZF6_UF BETWEEN ('" + MV_PAR10      + "') AND ('" + MV_PAR11      + "') "  + CRLF
	EndIf
	cQuery += "   AND ZF5_CODMOT BETWEEN ('" + cMotDe        + "') AND ('" + cMotAte       + "') "  + CRLF
	cQuery += "   AND ZF5_DTSAID BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAt) + "') "  + CRLF
	cQuery += "   AND ZF5_CODTRA BETWEEN ('" + cTranpDe      + "') AND ('" + cTranpAt      + "') "  + CRLF
	cQuery += "   AND ZF5.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND ZF6.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND SA2.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND SA4.D_E_L_E_T_ = ' ' " + CRLF
	
	//Motorista / Motorista
	If Mv_Par08 == 1 .AND. Mv_Par09 == 1
		cQuery += " GROUP BY ZF5_CODMOT  , SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
		cQuery += " ORDER BY MAX(A2_NOME), SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
	
	//Motorista / Municipio
 	ElseIf Mv_Par08 == 1 .AND. Mv_Par09 == 2
		cQuery += " GROUP BY ZF5_CODMOT, SUBSTRING(ZF5_DTSAID,1,6), ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, ZF6_QTDE " + CRLF
		cQuery += " ORDER BY ZF6_UF" + CRLF

	//Transportador / Motorista
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 1		
		cQuery += " GROUP BY ZF5_CODTRA  , ZF5_CODMOT  , SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
		cQuery += " ORDER BY MAX(A4_NOME), MAX(A2_NOME), SUBSTRING(ZF5_DTSAID,1,6) " + CRLF	
	
	//Transportador / Municipio
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 2
		cQuery += " GROUP BY ZF5_CODTRA, SUBSTRING(ZF5_DTSAID,1,6), ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, ZF6_QTDE " + CRLF
		cQuery += " ORDER BY ZF6_UF" + CRLF
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa query sintetico.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery( cQuery )
	MEMOWRIT("IPSR140_a.SQL", cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
	
	DbGoTop()
	While !Eof()
	
		If Prow() > 50 .Or. m_pag == 1
		 
			If Mv_Par09 == 2 
				Cabec( Titulo2,Cabec5,Cabec6,NomeProg,Tamanho,nTipo )
			Else
			   	Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )
			EndIf
		
		EndIf 
		                      
        If (Mv_Par08 == 2 .AND. Mv_Par09 == 2) .And. (Mv_Par08 == 2 .AND. Mv_Par09 == 1)
        
			If TRABA->ZF5_CODTRA <> cCodTra
			
				If Mv_Par08 == 2 .AND. Mv_Par09 == 1		
				
					If !lInicio
		
						@ Prow()+1,000 PSAY cTraco1
		
						@ Prow()+1,000 PSAY "Total do Transportador ------------------>"
						@ Prow()  ,054 PSAY nTotBruto Picture "@E 999,999,999"
						@ Prow()  ,068 PSAY nTotLiqui Picture "@E 999,999,999"
		
						@ Prow()+1,000 PSAY cTraco1
						
						nTotBruto := 0
						nTotLiqui := 0
					
					EndIf
		
					@ Prow()+1,000 PSAY TRABA->TRANSPORTADOR
		
					cCodTra := TRABA->ZF5_CODTRA
					lInicio := .f.
			    
			    EndIf
			
			EndIf
		
		Else

			If (Mv_Par08 == 1 .AND. Mv_Par09 == 2) .OR. (Mv_Par08 == 2 .AND. Mv_Par09 == 2)
			
				If TRABA->ZF6_UF <> cCodEst
				
					if nTotBruto <> 0 
						
						If !lInicio
		
							@ Prow()+1,000 PSAY cTraco1
		
							@ Prow()+1,000 PSAY "Total do Municipio ------------------>"
			
							@ Prow()  ,054 PSAY nTotBruto Picture "@E 999,999,999"
			            
							@ Prow()+1,000 PSAY cTraco1
						
							nTotBruto := 0
		
						EndIf
					
					endif
					
					cCodEst := TRABA->ZF6_UF
					lInicio := .f.
				
				EndIf	
		
			EndIf    
		
		EndIf
		
		If (Mv_Par08 == 1 .AND. Mv_Par09 == 2) .OR. (Mv_Par08 == 2 .AND. Mv_Par09 == 2)
		
	 		if TRABA->QTDE_BRUTA <> 0
	  			
	  			@ Prow()+1,002 PSAY TRABA->ZF6_UF
				@ Prow()  ,020 PSAY TRABA->ZF6_NOMMUN
				
				@ Prow()  ,054 PSAY TRABA->QTDE_BRUTA    Picture "@E 999,999,999"
		        
				
				//total por transportador
				nTotBruto += TRABA->QTDE_BRUTA  
				
				//total geral
				nTotGBrut +=TRABA->QTDE_BRUTA 
			
			endif
			
			DbSelectArea("TRABA")
			DbSkip()
		
		Else
			
			@ Prow()+1,002 PSAY Left(TRABA->MOTORISTA,40)
			@ Prow()  ,044 PSAY TRABA->QUOTA        Picture "@E 999,999"
			@ Prow()  ,054 PSAY TRABA->QTDE_BRUTA   Picture "@E 999,999,999"
			@ Prow()  ,068 PSAY TRABA->QTDE_LIQUIDA Picture "@E 999,999,999"
	
			//total por transportador
			nTotBruto += TRABA->QTDE_BRUTA 
			nTotLiqui += TRABA->QTDE_LIQUIDA
			
			//total geral
			nTotGBrut +=TRABA->QTDE_BRUTA
			nTotGLiqu +=TRABA->QTDE_LIQUIDA
	
			DbSelectArea("TRABA")
			DbSkip()
		
		EndIf
	
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()

	//descarrega transportador
	
	If ( nTotBruto + nTotLiqui > 0  )  .And. ( Mv_Par08 == 2 )

		If Mv_Par08 == 2 .AND. Mv_Par09 == 1		
		
			@ Prow()+1,000 PSAY cTraco1
		
			@ Prow()+1,000 PSAY "Total do Transportador ------------------>"
		
			@ Prow()  ,054 PSAY nTotBruto Picture "@E 999,999,999"
			@ Prow()  ,068 PSAY nTotLiqui Picture "@E 999,999,999"
		
			@ Prow()+1,000 PSAY cTraco1
		
		Endif
	
	EndIf

	//descarrega total geral
	If nTotGBrut + nTotGLiqu > 0

		If (Mv_Par08 == 1 .AND. Mv_Par09 == 2) .OR. (Mv_Par08 == 2 .AND. Mv_Par09 == 2)
		
			@ Prow()+1,000 PSAY cTraco1
			
			@ Prow()+1,000 PSAY "Total Geral ----------------------------->"
		
			@ Prow()  ,054 PSAY nTotGBrut Picture "@E 999,999,999"
		
			@ Prow()+1,000 PSAY cTraco1
		
		Else
			
			@ Prow()+1,000 PSAY cTraco1
			
			@ Prow()+1,000 PSAY "Total Geral ----------------------------->"
		
			@ Prow()  ,054 PSAY nTotGBrut Picture "@E 999,999,999"
			@ Prow()  ,068 PSAY nTotGLiqu Picture "@E 999,999,999"
		
			@ Prow()+1,000 PSAY cTraco1
		
		EndIf
	
	EndIf

Else // Analitico

	Cabec1    := cCab2a + Dtoc(dDataDe) + " Ate " + Dtoc(dDataAt)
	Cabec2    := cCab2b
	Cabec3    := cCab3a + Dtoc(dDataDe) + " Ate " + Dtoc(dDataAt)
	Cabec4	  := cCab3b
	
	Tamanho   := "G"
	m_pag     := 1
	cCodTra   := ""
	cCodEst    := ""
	lInicio   := .t.
	
	/* Alterração na Query - Filipe Bertol */
	//Motorista / Motorista
	If Mv_Par08 == 1 .AND. Mv_Par09 == 1
		cQuery := " SELECT ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, " + CRLF
		cQuery += " SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, MAX(A2_METALIT) AS QUOTA, SUM(ZF5_QBRUTA) AS QTDE_BRUTA, SUM(ZF5_QLIQUI) AS QTDE_LIQUIDA " + CRLF
	
	//Motorista / Municipio
	ElseIf Mv_Par08 == 1 .AND. Mv_Par09 == 2
		cQuery := " SELECT ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, MAX(A2_METALIT) AS QUOTA, SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, SUM(ZF6_QTDE) AS QTDE_BRUTA   " + CRLF 
	
	//Transportador / Motorista
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 1
		cQuery := " SELECT ZF5_CODTRA, MAX(A4_NOME) AS TRANSPORTADOR, ZF5_CODMOT, MAX(A2_NOME) AS MOTORISTA, " + CRLF
		cQuery += " SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, MAX(A2_METALIT) AS QUOTA, SUM(ZF5_QBRUTA) AS QTDE_BRUTA, SUM(ZF5_QLIQUI) AS QTDE_LIQUIDA " + CRLF
	
	//Transportador / Municipio
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 2
		cQuery := " SELECT ZF5_CODTRA, MAX(A4_NOME) AS TRANSPORTADOR, MAX(A2_METALIT) AS QUOTA, SUBSTRING(ZF5_DTSAID,1,6) AS ANO_MES, ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN, SUM(ZF6_QTDE) AS QTDE_BRUTA " + CRLF
	EndIf
	cQuery += " FROM " + RetSqlName("ZF5") + " ZF5 " 
	cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON  A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = ZF5_CODMOT " + CRLF
	
	//Selecionou Municipio
	if Mv_Par09 == 2
		cQuery += " INNER JOIN " + RetSqlName("ZF6") + " ZF6 ON  ZF6_FILIAL = '" + xFilial("ZF6") + "' AND ZF6_COLETA = ZF5_COLETA " + CRLF
	EndIf
	
	cQuery += " INNER JOIN " + RetSqlName("SA4") + " SA4 ON  A4_FILIAL = '" + xFilial("SA4") + "' AND A4_COD = ZF5_CODTRA " + CRLF
	cQuery += " WHERE ZF5_FILIAL = '" + xFilial("ZF5") + "' " + CRLF 
	
	//Selecionou Municipio
	if Mv_Par09 == 2
		cQuery += "   AND ZF6_FILIAL = '" + xFilial("ZF6") + "' "  + CRLF
		cQuery += "   AND ZF6_UF BETWEEN ('" + MV_PAR10 + "') AND ('" + MV_PAR11 + "') "  + CRLF
	EndIf

	cQuery += "   AND ZF5_CODMOT BETWEEN ('" + cMotDe        + "') AND ('" + cMotAte       + "') "  + CRLF
	cQuery += "   AND ZF5_DTSAID BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAt) + "') "  + CRLF
	cQuery += "   AND ZF5_CODTRA BETWEEN ('" + cTranpDe      + "') AND ('" + cTranpAt      + "') "  + CRLF
	cQuery += "   AND ZF5.D_E_L_E_T_ = ' ' " + CRLF
	if Mv_Par09 == 2
		cQuery += "   AND ZF6.D_E_L_E_T_ = ' ' " + CRLF
	endif
	cQuery += "   AND SA2.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND SA4.D_E_L_E_T_ = ' ' " + CRLF
	
	//Motorista / Motorista
	If Mv_Par08 == 1 .AND. Mv_Par09 == 1
		cQuery += " GROUP BY ZF5_CODMOT  , SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
		cQuery += " ORDER BY MAX(A2_NOME), SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
	
	//Motorista / Municipio
 	ElseIf Mv_Par08 == 1 .AND. Mv_Par09 == 2
		cQuery += " GROUP BY ZF5_CODMOT, SUBSTRING(ZF5_DTSAID,1,6), ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN  " + CRLF
		cQuery += " ORDER BY MOTORISTA" + CRLF

	//Transportador / Motorista
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 1		
		cQuery += " GROUP BY ZF5_CODTRA  , ZF5_CODMOT  , SUBSTRING(ZF5_DTSAID,1,6) " + CRLF
		cQuery += " ORDER BY MAX(A4_NOME), MAX(A2_NOME), SUBSTRING(ZF5_DTSAID,1,6) " + CRLF	
	
	//Transportador / Municipio
	ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 2
		cQuery += " GROUP BY ZF5_CODTRA, SUBSTRING(ZF5_DTSAID,1,6), ZF6_UF, ZF6_CODMUN, ZF6_NOMMUN " + CRLF
		cQuery += " ORDER BY ZF6_NOMMUN " + CRLF
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa query analitico.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery( cQuery )
	MEMOWRITE("D:\SQL\IPSR140_B.SQL",cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
	DbGoTop()
	While !Eof()
    
		//Motorista
		If Mv_Par08 == 1 .AND. Mv_Par09 == 1
			
			If (nScan := Ascan( aDados, { |X| X[29] == TRABA->ZF5_CODMOT } )) == 0
	
				//                                                                     Meses (Bruto)                        Meses (Liquido) 
				//                   1                     2               3           4  5  6  7  8  9 10 11 12 13 14 15   16 17 18 19 20 21 22 23 24 25 26 27    28                 29
				//               Transportador         Motorista         Quota         1  2  3  4  5  6  7  8  9 10 11 12    1  2  3  4  5  6  7  8  9 10 11 12
				aAdd ( aDados, { "TRABA"             , TRABA->MOTORISTA, TRABA->QUOTA, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,   0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, "XYPT"       , ZF5_CODMOT  } )
	            nScan := Len(aDados)
	
			EndIf
		
		//  Motorista /Transportador
		ElseIf Mv_Par08 == 2 .AND. Mv_Par09 == 1		
				
			If (nScan := Ascan( aDados, { |X| X[28] == TRABA->ZF5_CODTRA .and. X[29] == TRABA->ZF5_CODMOT } )) == 0
	                                                '
				//                                                                     Meses (Bruto)                        Meses (Liquido) 
				//                   1                     2               3           4  5  6  7  8  9 10 11 12 13 14 15   16 17 18 19 20 21 22 23 24 25 26 27    28                 29
				//               Transportador         Motorista         Quota         1  2  3  4  5  6  7  8  9 10 11 12    1  2  3  4  5  6  7  8  9 10 11 12
				aAdd ( aDados, { TRABA->TRANSPORTADOR, TRABA->MOTORISTA, TRABA->QUOTA, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,   0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, TRABA->ZF5_CODTRA, ZF5_CODMOT  } )
	            nScan := Len(aDados)
	
			EndIf

		//Municipio
		ElseIf Mv_Par09 == 2
				
			If (nScan := Ascan( aDados, { |X| X[16] == TRABA->ZF6_CODMUN } )) == 0
		   
			    //                                                                     Meses (Bruto)
				//                   1                     2               3           4  5  6  7  8  9 10 11 12 13 14  15      16
				//                   UF                 Municpio         Quota         1  2  3  4  5  6  7  8  9 10 11  12  Cod. Muni
				aAdd ( aDados, { TRABA->ZF6_UF, TRABA->ZF6_NOMMUN, TRABA->QUOTA,       0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,  ZF6_CODMUN   } )
	            nScan := Len(aDados)
			
			EndIf	    
			
	    EndIf 

		aDados[nScan][04] += Iif(Substring(TRABA->ANO_MES,5,2)=="01",TRABA->QTDE_BRUTA,0)
		aDados[nScan][05] += Iif(Substring(TRABA->ANO_MES,5,2)=="02",TRABA->QTDE_BRUTA,0)
		aDados[nScan][06] += Iif(Substring(TRABA->ANO_MES,5,2)=="03",TRABA->QTDE_BRUTA,0)
		aDados[nScan][07] += Iif(Substring(TRABA->ANO_MES,5,2)=="04",TRABA->QTDE_BRUTA,0)
		aDados[nScan][08] += Iif(Substring(TRABA->ANO_MES,5,2)=="05",TRABA->QTDE_BRUTA,0)
		aDados[nScan][09] += Iif(Substring(TRABA->ANO_MES,5,2)=="06",TRABA->QTDE_BRUTA,0)
		aDados[nScan][10] += Iif(Substring(TRABA->ANO_MES,5,2)=="07",TRABA->QTDE_BRUTA,0)
		aDados[nScan][11] += Iif(Substring(TRABA->ANO_MES,5,2)=="08",TRABA->QTDE_BRUTA,0)
		aDados[nScan][12] += Iif(Substring(TRABA->ANO_MES,5,2)=="09",TRABA->QTDE_BRUTA,0)
		aDados[nScan][13] += Iif(Substring(TRABA->ANO_MES,5,2)=="10",TRABA->QTDE_BRUTA,0)
		aDados[nScan][14] += Iif(Substring(TRABA->ANO_MES,5,2)=="11",TRABA->QTDE_BRUTA,0)
		aDados[nScan][15] += Iif(Substring(TRABA->ANO_MES,5,2)=="12",TRABA->QTDE_BRUTA,0)
			
		If Mv_Par09 <> 2
		
			//Quantidade Liquida
			aDados[nScan][16] += Iif(Substring(TRABA->ANO_MES,5,2)=="01",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][17] += Iif(Substring(TRABA->ANO_MES,5,2)=="02",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][18] += Iif(Substring(TRABA->ANO_MES,5,2)=="03",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][19] += Iif(Substring(TRABA->ANO_MES,5,2)=="04",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][20] += Iif(Substring(TRABA->ANO_MES,5,2)=="05",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][21] += Iif(Substring(TRABA->ANO_MES,5,2)=="06",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][22] += Iif(Substring(TRABA->ANO_MES,5,2)=="07",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][23] += Iif(Substring(TRABA->ANO_MES,5,2)=="08",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][24] += Iif(Substring(TRABA->ANO_MES,5,2)=="09",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][25] += Iif(Substring(TRABA->ANO_MES,5,2)=="10",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][26] += Iif(Substring(TRABA->ANO_MES,5,2)=="11",TRABA->QTDE_LIQUIDA,0)
			aDados[nScan][27] += Iif(Substring(TRABA->ANO_MES,5,2)=="12",TRABA->QTDE_LIQUIDA,0)
	
		EndIf
		
		DbSelectArea("TRABA")
		DbSkip()
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()                                          

	aSort( aDados ,,,{ |X,Y| X[1]+X[2] < Y[1]+Y[2]} )
	
	//             Meses (1 a 12)  
	aBruto    := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total do transportador
	aLiquido  := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total do transportador
	aTotBrut  := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total geral
	aTotLiqui := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total geral

	For nX := 1 to Len(aDados)
		
		If Prow() > 60 .Or. m_pag == 1
			If Mv_Par09 == 2
				Cabec( Titulo2,Cabec3,Cabec4,NomeProg,Tamanho,nTipo )
			Else
			   	Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )
			EndIf
		EndIf

		If (Mv_Par08 == 1 .AND. Mv_Par09 == 1) .Or. (Mv_Par08 == 2 .AND. Mv_Par09 == 1) 

			If aDados[nX][28] <> cCodTra
				
				If !lInicio
					
					@ Prow()+1,000 PSAY cTraco2
					
					// quantidade bruta
					@ Prow()+1,000 PSAY "Total do Transportador ------------------>       Bruto..:"
					nTotLinha := 0
					nColuna   := 48
					
					For nZ := 1 to Len(aBruto)
						nColuna += 12
						@ Prow()  , nColuna PSAY aBruto[nZ] Picture "@E 999,999,999"
						nTotLinha += aBruto[nZ]
					Next nZ
					
					//total da linha
					nColuna += 12
					@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"
	
					If Mv_Par09 <> 2
					
						// quantidade liquida
						@ Prow()+1,000 PSAY "                                                 Liquido:"
						nTotLinha := 0
						nColuna   := 48
						
						For nZ := 1 to Len(aLiquido)
							nColuna += 12
							@ Prow()  , nColuna PSAY aLiquido[nZ] Picture "@E 999,999,999"				
							nTotLinha += aLiquido[nZ]
						Next nZ
	                
	                EndIf
					
					//total da linha
					nColuna += 12
					@ Prow(), nColuna PSAY nTotLinha Picture "@E 999,999,999"
					@ Prow()+1,000 PSAY cTraco2
					
					aBruto   := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
					aLiquido := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
				
				EndIf

				@ Prow()+1,000 PSAY Trim(aDados[nX][1]) + " (" + Trim(aDados[nX][28]) + ")"
				cCodTra := aDados[nX][28]
				lInicio := .f.
		
			EndIf
		
		Else
		
			If aDados[nX][1] <> cCodEst
			
				If !lInicio
	
					@ Prow()+1,000 PSAY cTraco2
			
					// quantidade bruta
					@ Prow()+1,000 PSAY "Total do Estado ------------------>       Bruto..:"
					nTotLinha := 0
					nColuna   := 48
					
					For nZ := 1 to Len(aBruto)
						nColuna += 12
						@ Prow()  , nColuna PSAY aBruto[nZ] Picture "@E 999,999,999"
						nTotLinha += aBruto[nZ]
					Next nZ
					
					//total da linha
					nColuna += 12
					@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"
	    			
	    			//total da linha
					nColuna += 12
					@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"
	
					@ Prow()+1,000 PSAY cTraco2
					aBruto   := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
					aLiquido := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
				
				EndIf
                
				If !Empty(Trim(aDados[nX][1])) 
					@ Prow()+1,000 PSAY Trim(aDados[nX][1]) + " - " + Posicione("SX5", 1, xFilial("SX5") + "12" + Trim(aDados[nX][1]), "X5_DESCRI")
				EndIf
								
				cCodEst := aDados[nX][1]
				lInicio := .f.
			
			EndIf

		EndIf
        
        //cEstUlt := aDados[nX][1]

		@ Prow()+1,002 PSAY Left(aDados[nX][2],38)
		
		If (Mv_Par09 <> 2)
			@ Prow(), 041 PSAY aDados[nX][3] Picture "@E 999,999" //Quota
		EndIf
		
		If !Empty(Trim(aDados[nX][1])) 
			
			@ Prow(), 049 PSAY "Bruto..:"
			
			nTotLinha := 0
			nColuna   := 48
			
			For nZ := 1 to 12
				nColuna += 12
				@ Prow()  , nColuna PSAY aDados[nX][nZ+3] Picture "@E 999,999,999" //quantidade bruta				
				nTotLinha += aDados[nX][nZ+3]
			Next nZ
			
			//total da linha
			nColuna += 12
			@ Prow(), nColuna PSAY nTotLinha Picture "@E 999,999,999"
	
			If Mv_Par09 <> 2
				
				@ Prow()+1,049 PSAY "Liquido:"
				nTotLinha := 0
				nColuna   := 48
				
				For nZ := 1 to 12
					nColuna += 12
					@ Prow(), nColuna PSAY aDados[nX][nZ+15] Picture "@E 999,999,999" //quantidade liquida
					nTotLinha += aDados[nX][nZ+15]
		    	Next nZ
	       
	        EndIf
	
			//total da linha
			nColuna += 12
			If Mv_Par09 <> 2
				@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"
	        Endif

			//total por transportador e Geral
			For nZ := 1 to 12
				// transportador
				aBruto[nZ] += aDados[nX][nZ + 03]
				
				If Mv_Par09 <> 2
					aLiquido[nZ] += aDados[nX][nZ + 15]
	            EndIf
	
				// geral
				aTotBrut [nZ] += aDados[nX][nZ + 03]
				
				If Mv_Par09 <> 2
					aTotLiqui[nZ] += aDados[nX][nZ + 15]
	            EndIf
	        
	        Next nZ
	  
	    EndIf	   

	Next nX

	//descarrega transportador
	@ Prow()+1,000 PSAY cTraco2
	
	If (Mv_Par08 == 2 .AND. Mv_Par09 == 1) .OR. (Mv_Par08 == 1 .AND. Mv_Par09 == 1)
		
		// quantidade bruta
		@ Prow()+1,000 PSAY "Total do Transportador ------------------>       Bruto..:"
		
		nTotLinha := 0
		nColuna   := 48
		
		For nZ := 1 to Len(aBruto)
			nColuna += 12
			@ Prow()  , nColuna PSAY aBruto[nZ] Picture "@E 999,999,999"				
			nTotLinha += aBruto[nZ]
		Next nZ
 
    Else
 
    	// quantidade bruta
		@ Prow()+1,000 PSAY "Total do estado ------------------>       Bruto..:"
 
		nTotLinha := 0
		nColuna   := 48
	
		For nZ := 1 to Len(aBruto)
			nColuna += 12
			@ Prow()  , nColuna PSAY aBruto[nZ] Picture "@E 999,999,999"				
			nTotLinha += aBruto[nZ]
		Next nZ
    
    EndIf
	
	//total da linha
	nColuna += 12
	@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"

	If (Mv_Par08 == 2 .AND. Mv_Par09 == 1) .OR. (Mv_Par08 == 1 .AND. Mv_Par09 == 1) //If Mv_Par09 <> 2
	
		// quantidade liquida
		@ Prow()+1,000 PSAY "                                                 Liquido:"
		nTotLinha := 0
		nColuna   := 48
	
		For nZ := 1 to Len(aLiquido)
			nColuna += 12
			@ Prow()  , nColuna PSAY aLiquido[nZ] Picture "@E 999,999,999"				
			nTotLinha += aLiquido[nZ]
		Next nZ
	
	EndIf

	//total da linha
	nColuna += 12
	If (Mv_Par08 == 2 .AND. Mv_Par09 == 1) .OR. (Mv_Par08 == 1 .AND. Mv_Par09 == 1)
		@ Prow(), nColuna PSAY nTotLinha Picture "@E 999,999,999"
	EndIf

	//descarrega total geral
	// quantidade bruta
	@ Prow()+1,000 PSAY cTraco2
	
	@ Prow()+1,000 PSAY "Total Geral ----------------------------->       Bruto..:"
	
	nTotLinha := 0
	nColuna   := 48
	
	For nZ := 1 to Len(aTotBrut)
		nColuna += 12
		@ Prow()  , nColuna PSAY aTotBrut[nZ] Picture "@E 999,999,999"				
		nTotLinha += aTotBrut[nZ]
	Next nZ

	//total da linha
	nColuna += 12
	@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"

	If (Mv_Par08 == 2 .AND. Mv_Par09 == 1) .OR. (Mv_Par08 == 1 .AND. Mv_Par09 == 1)
	
		// quantidade liquida
		@ Prow()+1,000 PSAY "                                                 Liquido:"
		
		nTotLinha := 0
		nColuna   := 48
	
		For nZ := 1 to Len(aTotLiqui)
			nColuna += 12
			@ Prow()  , nColuna PSAY aTotLiqui[nZ] Picture "@E 999,999,999"				
			nTotLinha += aTotLiqui[nZ]
		Next nZ

	EndIf

	//total da linha
	nColuna += 12
	If (Mv_Par08 == 2 .AND. Mv_Par09 == 1) .OR. (Mv_Par08 == 1 .AND. Mv_Par09 == 1) //if (Mv_Par08 <> 1 .AND. Mv_Par09 <> 2)
		@ Prow()  , nColuna PSAY nTotLinha Picture "@E 999,999,999"
	EndIf
	
	@ Prow()+1,000 PSAY cTraco2

EndIf

Set Device to Screen

If aReturn[5]==1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea(aArea)

Return Nil

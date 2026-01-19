#Include "RwMake.Ch"
#Include "topconn.ch"


User Function ADV001()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL Tamanho  := "G"
LOCAL cDesc1   := "Relatório de Analise de Faturamento com Margem "
LOCAL cDesc2   := "Por Cliente"
LOCAL cDesc3   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "ADV001"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
PRIVATE cPerg := "ADV001"
PRIVATE titulo   := "Analise Faturamento com Margem"

cString := "SD2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

totn3vorig1 := totn3vrdacm1 := totn3amplia1:= 0

PRIVATE li := 80 ,m_pag := 1
PRIVATE cPerg	:= "ADV001"

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho)

If nLastKey = 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| R440Imp(@lEnd,tamanho,wnrel,cString)},Titulo)

Return .T.

****************************************************
Static Function R440Imp(lEnd,tamanho,wnrel,cString)
LOCAL nCntImpr := 0
LOCAL cRodaTxt := ""
LOCAL nTipo    := 0
LOCAL cabec1,cabec2,cabec3
LOCAL cQUERY := cALIASTOP := ""
LOCAL _nLCCALC := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cabec1 := "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
//cabec1 := "0       1         2         3         4         5         6         7         8         9         0         1         3         4         5         6         7         8         9         0         1         3         4         "

//cabec1 := "Periodo de:  "+dtoc(mv_par03)+ " até: "+dtoc(mv_par04)+ "          Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
cabec1 := "Cod     Cliente                      Lj  Est Municipio        Prod       Descrição                         UM       Quant      MO     Custo       Custo      Preço        Valor         IPI        ICM      Margem    Margem"
cabec2 := "                                                                                                                                       Unit       Total      Venda        Total                                %        R$ "
cAliasTop1 := GetNextAlias()

cQuery1 := " SELECT DISTINCT D2_CLIENTE, A1_NOME, D2_LOJA, A1_EST, A1_MUN, D2_COD, B1_DESC, D2_UM,"
cQuery1 += " SUM(D2_QUANT) AS D2_QUANT,"
cQuery1 += " SUM(D2_QUANT) * 0.50 AS D2_PRODUCAO,"
cQuery1 += " (SUM(D2_CUSTO1) / SUM(D2_QUANT)) AS CUSTOUNIT,"
cQuery1 += " (SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50) AS D2_CUSTOT,"      
cQuery1 += " (SUM(D2_TOTAL) / SUM(D2_QUANT)) AS D2_PRCVEN,"
cQuery1 += " SUM(D2_TOTAL) AS D2_TOTAL,"
cQuery1 += " SUM(D2_VALIPI) AS D2_IPI,"
cQuery1 += " SUM(D2_VALICM) AS D2_VALICM,"
cQuery1 += " ((SUM(D2_TOTAL) - (SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50)) / Sum (D2_TOTAL))* 100 AS D1_MARGEM1,"
cQuery1 += "  (SUM(D2_TOTAL) - (SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50)) AS D1_MARGEM2 "
cQuery1 += " FROM " +retsqlname("SD2")
cQuery1 += " INNER JOIN " +retsqlname("SB1")+" ON B1_COD = D2_COD "
cQuery1 += " INNER JOIN " +retsqlname("SC5")+" ON (C5_NUM = D2_PEDIDO) AND (C5_CLIENTE = D2_CLIENTE) AND (C5_LOJACLI = D2_LOJA) "
cQuery1 += " INNER JOIN " +retsqlname("SA1")+" ON (A1_COD = D2_CLIENTE) AND (A1_LOJA = D2_LOJA) "
cQuery1 += " INNER JOIN SF4010 ON F4_CODIGO = D2_TES "
cQuery1 += " WHERE " +retsqlname("SD2")+".D_E_L_E_T_ <> '*' AND " +retsqlname("SC5")+".D_E_L_E_T_ <> '*' " 
cQuery1 += " AND D2_CLIENTE >= '"+(MV_PAR03)+"' AND D2_CLIENTE <= '"+(MV_PAR04)+"' "  
cQuery1 += " AND F4_DUPLIC = 'S' AND C5_XTPVEND = 'VD' AND D2_CUSTO1 <> ' ' "  
cQuery1 += " AND D2_COD >= '"+(MV_PAR05)+"' AND D2_COD <= '"+(MV_PAR06)+"' "  
cQuery1 += " AND D2_EMISSAO >= '"+DTOS(MV_PAR01)+"' AND D2_EMISSAO <= '"+DTOS(MV_PAR02)+"' "
cQuery1 += " GROUP BY D2_CLIENTE, A1_NOME, D2_LOJA, A1_EST, A1_MUN, D2_COD, B1_DESC, D2_UM, D2_QUANT,
cQuery1 += " D2_PRCVEN, D2_TOTAL,D2_VALIPI, D2_VALICM "
cQuery1 += " ORDER BY A1_NOME, B1_DESC, A1_EST, A1_MUN "

memowrite("c:\FatXCliente.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

dbSelectArea(cAliasTop1)

SETREGUA(RecCount())
DBGOTOP()

While !Eof()

	If lEnd
		@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IncRegua()
	
	If li > 68
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona 1 ao contador de registros impressos         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCntImpr++
	
	@ li,0000  PSAY  (cALIASTOP1)->D2_CLIENTE
	@ li,0008  PSAY  SUBSTR((cALIASTOP1)->A1_NOME,1,25)
	@ li,0037  PSAY  (cALIASTOP1)->D2_LOJA
	@ li,0041  PSAY  (cALIASTOP1)->A1_EST
	@ li,0045  PSAY  (cALIASTOP1)->A1_MUN
	@ li,0062  PSAY  (cALIASTOP1)->D2_COD
	@ li,0074  PSAY  SUBSTR((cALIASTOP1)->B1_DESC,1,35)  
	@ li,0108  PSAY  (cALIASTOP1)->D2_UM  
	@ li,0112  PSAY  (cALIASTOP1)->D2_QUANT  PICTURE "@E 999,999.99"
	@ li,0124  PSAY  (cALIASTOP1)->D2_PRODUCAO PICTURE "@E 99,999.99"
	@ li,0134  PSAY  (cALIASTOP1)->CUSTOUNIT PICTURE "@E 999.99"
	@ li,0142  PSAY  (cALIASTOP1)->D2_CUSTOT PICTURE "@E 9999,999.99"
	@ li,0156  PSAY  (cALIASTOP1)->D2_PRCVEN PICTURE "@E 999.99"
	@ li,0164  PSAY  (cALIASTOP1)->D2_TOTAL PICTURE "@E 9,999,999.99"
	@ li,0178  PSAY  (cALIASTOP1)->D2_IPI PICTURE "@E 9999,999.99"
	@ li,0189  PSAY  (cALIASTOP1)->D2_VALICM PICTURE "@E 9999,999.99"
	@ li,0202  PSAY  (cALIASTOP1)->D1_MARGEM1 PICTURE "@E 9,999.99"
	@ li,0210 PSAY   (cALIASTOP1)->D1_MARGEM2 PICTURE "@E 9,999,999.99"
	
	li++
	 	
	dbSelectArea(cALIASTOP1)
	dbSkip()
	
EndDo
li++

/*DbSelectArea(cAliasTOP1)
DbCloseArea()

If li > 70
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
EndIf
/*

@ li,00 PSAY "__________________________________________________________________________________________________________________________________________________________________________________________________________________________"
@ li,005 PSAY "Total Kg --> "// + cValToChar(_TotalKg) 
@ li,020 PSAY _TotalKg PICTURE "@E 999,999,999.99"
@ li,040 PSAY "Total Litros --> "// + cValToChar(_TotalL)
@ li,060 PSAY _TotalL PICTURE "@E 999,999,999.99"
@ li,082  PSAY "Liquido R$ --> " //+ cValToChar(_Total)
@ li,100  PSAY _Total PICTURE "@E 999,999,999.99"
@ li,0125  PSAY "Total IPI --> " //+ cValToChar(_IPI) 
@ li,0140  PSAY _IPI PICTURE "@E 999,999,999.99"
@ li,0155  PSAY "Total ICM --> " //+ cValToChar(_ICM) 
@ li,0170  PSAY _ICM PICTURE "@E 999,999,999.99"
@ li,0185  PSAY "Bruto R$ --> " //+ cValToChar(_tBruto) 
@ li,0200  PSAY _tBruto  PICTURE "@E 999,999,999.99"
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cString)
Set Filter To
Set Order To 1

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return .T.

Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Data de:    "," "," ","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","",""," ",	" "," ",{"Data Inicial"},{"Data Inicial"},{"Data Inicial"})
PutSx1(cPerg,"02","Data até:   "," "," ","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","",""," ",	" "," ",{"Data Final"},{"Data Final"},{"Data Final"})
PutSx1(cPerg,"03","Cliente de: "," "," ","mv_ch3","C",06,0,0,"G","","","","","mv_par03","","","","","","","","","","","","",""," ",	" "," ",{"Cliente Inicial"},{""},{""})
PutSx1(cPerg,"04","Cliente até:"," "," ","mv_ch4","C",06,0,0,"G","","","","","mv_par04","","","","","","","","","","","","",""," ",	" "," ",{"Cliente Final"},{""},{""})
PutSx1(cPerg,"05","Prod de:    "," "," ","mv_ch5","C",09,0,0,"G","","","","","mv_par05","","","","","","","","","","","","",""," ",	" "," ",{"Prod Inicial"},{""},{""})
PutSx1(cPerg,"06","Prod até:   "," "," ","mv_ch6","C",09,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",	" "," ",{"Prod Final"},{""},{""})
PutSx1(cPerg,"06","Tipo Venda: "," "," ","mv_ch7","C",02,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",	" "," ",{"Prod Final"},{""},{""})
PutSx1(cPerg,"06","Estado ?: "," "," ","mv_ch7","C",02,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",   " "," ",{"Informe Estado ou Vazio para Todos"},{""},{""})

RestArea(aArea)

Return

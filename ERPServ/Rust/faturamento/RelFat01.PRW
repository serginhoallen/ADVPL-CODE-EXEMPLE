#Include "RwMake.Ch"  

User Function RelFat01()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL Tamanho  := "G"
LOCAL cDesc1   := "Este relatorio imprime Faturamento por Cliente "
LOCAL cDesc2   := "Com margem "
LOCAL cDesc3   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "RLMPRIMA"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
PRIVATE cPerg := "RLMPRI"
PRIVATE titulo   := "Faturamento Por Cliente com Margem"

cString := "SD2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

totn3vorig1 := totn3vrdacm1 := totn3amplia1:= 0 

PRIVATE li := 80 ,m_pag := 1
AJUSTASX1()

IF !pergunte(cPerg)
    RETURN
ENDIF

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
cabec1 := " Periodo: "+dtoc(mv_par01)+ " a "+dtoc(mv_par02) + " - Ops de "+mv_par03 +" até "+mv_par04
cabec2 := "                                                          Empenho        Estoque         Saldo"       

cAliasTop1 := GetNextAlias()

cQuery1 := "SELECT DISTINCT A1_COD, A1_NOME, D2_LOJA, A1_EST, A1_MUN, D2_COD, B1_DESC, D2_UM,"
cQuery1 += "SUM(D2_QUANT) AS D2_QUANT,"
cQuery1 += "SUM(D2_QUANT) * 0.50 AS D2_PRODUCAO,"
cQuery1 += "(SUM(D2_CUSTO1) / SUM(D2_QUANT)) AS CUSTOUNIT,"
cQuery1 += "(SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50) AS D2_CUSTOT,"      
cQuery1 += "(SUM(D2_TOTAL) / SUM(D2_QUANT)) AS D2_PRCVEN,"
cQuery1 += "SUM(D2_TOTAL) AS D2_TOTAL,"
cQuery1 += "SUM(D2_VALIPI) AS D2_IPI,"
cQuery1 += "SUM(D2_VALICM) AS D2_VALICM,"
cQuery1 += "((SUM(D2_TOTAL) - SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50) / Sum (D2_TOTAL))* 100 AS D1_MARGEM1,"
cQuery1 += "(SUM(D2_TOTAL) - SUM(D2_CUSTO1) + SUM(D2_QUANT) * 0.50) AS D1_MARGEM2 "
cQuery1 += "FROM " +retsqlname("SD2")
cQuery1 += "INNER JOIN " +retsqlname("SB1")+" ON B1_COD = D2_COD "
cQuery1 += "INNER JOIN " +retsqlname("SC5")+" ON (C5_NUM = D2_PEDIDO) AND (C5_CLIENTE = D2_CLIENTE) AND (C5_LOJACLI = D2_LOJA) "
cQuery1 += "INNER JOIN " +retsqlname("SA1")+" ON (A1_COD = D2_CLIENTE) AND (A1_LOJA = D2_LOJA) "
cQuery1 += "INNER JOIN " +retsqlname("SF4")+" ON F4_CODIGO = D2_TES "
cQuery1 += "WHERE " +retsqlname("SD2")+".D_E_L_E_T_ <> '*' AND " +retsqlname("SC5")+".D_E_L_E_T_ <> '*' " 
cQuery1 += "AND F4_DUPLIC = 'S' AND C5_XTPVEND = 'VD' AND D2_CUSTO1 <> ' ' "  
cQuery1 += "AND D2_EMISSAO >= '20080901' AND D2_EMISSAO <= '20080930' "
cQuery1 += "GROUP BY A1_COD, A1_NOME, D2_LOJA, A1_EST, A1_MUN, D2_COD, B1_DESC, D2_UM, D2_QUANT,
cQuery1 += "D2_PRCVEN, D2_TOTAL,D2_VALIPI, D2_VALICM "
cQuery1 += "ORDER BY A1_NOME, B1_DESC, A1_EST, A1_MUN "




cQuery1 := " SELECT D4_COD,B1_COD, B1_DESC,B1_UM, SUM(D4_QUANT) AS D4_QUANT, B2_QATU - ( (SUM(D4_QUANT)*2) - B2_QEMP) AS SALDO, B2_QATU FROM "+retsqlname("SD4")
cQuery1 += " INNER JOIN "+retsqlname("SB1")+" ON B1_COD = D4_COD " 
cQuery1 += " INNER JOIN SC2020 ON C2_NUM+C2_ITEM+C2_SEQUEN = D4_OP "
cQuery1 += " INNER JOIN SB2020 ON B2_COD = D4_COD "
cQuery1 += " WHERE C2_DATPRF BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery1 += " AND   D4_OP BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' "
cQuery1 += " AND   B1_TIPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' "
cQuery1 += " AND   B1_COD BETWEEN '"+(MV_PAR07)+"' AND '"+(MV_PAR08)+"' "
cQuery1 += " AND   SD4020.D_E_L_E_T_ = ' ' "
cQuery1 += " AND   D4_QUANT <> 0 "
cQuery1 += " AND   B2_LOCAL = '01' "
cQuery1 += " GROUP BY D4_COD, B1_COD, B1_DESC,B1_UM, B2_QATU, B2_QEMP "
cQuery1 += " ORDER BY D4_COD, B1_COD, B1_DESC "
memowrite("c:\sd4.sql",cQuery1)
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
	
	If li > 55
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona 1 ao contador de registros impressos         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCntImpr++
    
	@ li,000 	  PSAY  (cALIASTOP1)->D4_COD +'  '+(cALIASTOP1)->B1_DESC + '  ' +(cALIASTOP1)->B1_UM 
	@ li,PCOL()+3 PSAY  (cALIASTOP1)->D4_QUANT PICTURE "@E 9999,999.9999"
	@ li,PCOL()+2 PSAY  (cALIASTOP1)->B2_QATU  PICTURE "@E 9999,999.9999"
	@ li,PCOL()+2 PSAY  (cALIASTOP1)->SALDO  PICTURE "@E 9999,999.9999"
	li++

	dbSelectArea(cALIASTOP1)
	dbSkip()
	
EndDo
li++

DbSelectArea(cAliasTOP1)
DbCloseArea()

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

Local aAreaAnt := GetArea() 
Local i := 0, j := 0 
Local aRegs := {} 
Local cPerg := "RLMPRI"
aAdd(aRegs,{cPerg,"01","Data de:   ","","","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data até   ","","","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"03","Cliente de:","","","MV_CH3","C",11,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"04","Cliente até","","","MV_CH4","C",11,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"05","Prod de:   ","","","MV_CH5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"06","Prod até:  ","","","MV_CH6","C",2,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"07","Tipo Venda:","","","MV_CH7","C",15,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"08","Ate Prod   ","","","MV_CH8","C",15,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
dbSelectArea("SX1") 
dbSetOrder(1) 

For i:=1 to Len(aRegs) 
    If !dbSeek(cPerg+aRegs[i,2]) 
       RecLock("SX1",.T.) 
       For j:=1 to FCount() 
           If j <= Len(aRegs[i]) 
              FieldPut(j,aRegs[i,j]) 
           Endif 
       Next 
       MsUnlock() 
    Endif 
Next 
RestArea( aAreaAnt ) 
Return( NIL ) 

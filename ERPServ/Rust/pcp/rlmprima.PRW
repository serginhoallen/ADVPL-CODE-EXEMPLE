#Include "RwMake.Ch"  

User Function Rlmprima()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL wnrel
LOCAL Tamanho  := "M"
LOCAL cDesc1   := "Este relatorio imprime a Relacao de Materias Primas Necessarias "
LOCAL cDesc2   := "Mediante os Parametros escolhidos pelo operador"
LOCAL cDesc3   := ""  
PUBLIC _cFilial := SM0->M0_CODFIL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "RLMPRIMA"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
PRIVATE cPerg := "RLMPR2"
PRIVATE titulo   := "Relacao de Materias Primas Necessarias "

cString := "SD4"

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
cabec2 := " Código          Descrição                                 UM         Empenho        Estoque         Saldo"       

cAliasTop1 := GetNextAlias()

cQuery1 := "SELECT D4_COD,B1_COD, B1_DESC,B1_UM, SUM(D4_QUANT) AS D4_QUANT, B2_QATU - (SUM(D4_QUANT)) AS SALDO, B2_QATU " 
cQuery1 += "FROM "+retsqlname("SD4")+" D4"                     							
cQuery1 += " INNER JOIN "+retsqlname("SB1")+" ON B1_COD = D4_COD AND D4_QUANT <> 0 AND D4.D_E_L_E_T_ = ' ' " 
//cQuery1 += " INNER JOIN "+retsqlname("SC2")+" ON C2_NUM+C2_ITEM+C2_SEQUEN = D4_OP "     	// george 08/11/13
cQuery1 += " INNER JOIN "+retsqlname("SB2")+" ON B2_COD = D4_COD "
cQuery1 += "WHERE D4_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery1 += " AND   D4_OP BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' "
cQuery1 += " AND   B1_TIPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' "
cQuery1 += " AND   B1_COD BETWEEN '"+(MV_PAR07)+"' AND '"+(MV_PAR08)+"' "
cQuery1 += " AND   B2_LOCAL = '01' AND D4_FILIAL = '"+ (_cFilial) +"' AND B2_FILIAL = '"+(_cFilial)+"'"
cQuery1 += "GROUP BY D4_COD, B1_COD, B1_DESC,B1_UM, B2_QATU, B2_QEMP "
cQuery1 += "ORDER BY D4_COD, B1_COD, B1_DESC "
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

Local aArea := GetArea()

PutSx1(cPerg,"01","Da  Data ","","","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Ate Data ","","","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03","Da  OP   ","","","MV_CH3","C",11,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04","Ate OP   ","","","MV_CH4","C",11,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"05","Do  TP   ","","","MV_CH5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"06","Ate TP   ","","","MV_CH6","C",2,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"07","Do  Prod ","","","MV_CH7","C",15,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"08","Ate Prod ","","","MV_CH8","C",15,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","")

RestArea(aArea) 

Return() 

#INCLUDE "rwmake.ch"
#Include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRU0001    บ Autor ณ George             บ Data ณ  20/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio Vendas por produto e Cliente, considerando o     บฑฑ
ฑฑบ          ณ tipo de venda                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Resinar                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function RU0001()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
LOCAL wnrel
LOCAL Tamanho  := "P"
LOCAL cDesc1   := "Este relatorio imprime a Venda por produto "
LOCAL cDesc2   := "Mediante Parametros escolhidos pelo operador"
LOCAL cDesc3   := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis tipo Private padrao de todos os relatorios         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE nomeprog := "RU0001"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0

cString := "SC6"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Contadores de linha e pagina                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

_nTqtdv := _nTValor := _nTqtdf:= 0

PRIVATE li := 80, m_pag := 1
PRIVATE cPerg	:= "RU0001"

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

IF  MV_PAR01 = 01
	PRIVATE titulo   := "Venda por Cliente"
ELSE
	PRIVATE titulo   := "Venda por Produto"
ENDIF               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

RptStatus({|lEnd| RU001Imp(@lEnd,tamanho,wnrel,cString)},Titulo)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRU001Imp  บ Autor ณ George             บ Data ณ  20/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Resinar                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function RU001Imp(lEnd,tamanho,wnrel,cString)
LOCAL nCntImpr := 0
LOCAL cRodaTxt := ""
LOCAL nTipo    := 0
LOCAL cabec1,cabec2,cabec3
LOCAL cQUERY  := cALIASTOP := ""
LOCAL _nQtdv  := 0
LOCAL _nQtdf  := 0
LOCAL _nValor := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa os codigos de caracter Comprimido/Normal da impressora ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTipo  := IIF(aReturn[4]==1,15,18)
cAliasTop1 := GetNextAlias()                                      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busco as informa็ใo necessแrias para o relat๓rio                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


cQuery1 := "SELECT D2_COD, B1_DESC, D2_UM, D2_SEGUM, SUM(D2_QUANT) D2_QUANT, SUM(D2_QTSEGUM) D2_QTSEGUM, SUM(D2_TOTAL) D2_TOTAL, SUM((D2_TOTAL+D2_VALIPI)) VLCIPI "
cQuery1 += "FROM " + retsqlname("SD2") 
cQuery1 += " INNER JOIN " + retsqlname("SB1")+ " ON D2_COD = B1_COD " 
cQuery1 += "WHERE " +retsqlname("SD2")+".D_E_L_E_T_ <> '*' AND "+retsqlname("SB1")+".D_E_L_E_T_ <> '*'"
cQuery1 += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery1 += " AND D2_COD BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' "
cQuery1 += " AND D2_GRUPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' "
cQuery1 += " AND D2_TES IN (SELECT F4_CODIGO FROM "+retsqlname("SF4") 
DO CASE
  CASE MV_PAR07 = 1
      cQuery1 += " WHERE F4_DUPLIC = 'S')"
  CASE MV_PAR07 = 2
      cQuery1 += " WHERE F4_ESTOQUE = 'S')"
  OTHERWISE
      cQuery1 += " WHERE F4_DUPLIC = 'S' OR F4_ESTOQUE = 'S' )"
ENDCASE  
cQuery1 += "GROUP BY D2_COD,B1_DESC, D2_UM, D2_SEGUM "
cQuery1 += "ORDER BY D2_TOTAL DESC"
     
memowrite("PROD.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

dbSelectArea(cAliasTop1)

SETREGUA(RecCount())
DBGOTOP()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta os Cabecalhos                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//cabec1:= "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
//cabec1:= "0         1         2         3         4         5         6         7         8         9         0         1         3         4         5         6         7         8         9         0         1         3         4         "
IF
	cabec1  := "Periodo de:  "+dtoc(mv_par01)+ " at้: "+dtoc(mv_par02)+ "          Produto de:  "+(mv_par03)+ "  at้:  " +(mv_par04)
	cabec2  := "Produto          Descri็ใo                            QTD Venda    1.UM         QTD FAT    2.UM        Total          %  "
ELSE            
	cabec1  := "Periodo de:  "+dtoc(mv_par01)+ " at้: "+dtoc(mv_par02)+ "          Produto de:  "+(mv_par03)+ "  at้:  " +(mv_par04)
	cabec2  := "Cliente: " +  + "% Venda: " + 
	cabec3  := "Produto          Descri็ใo                            QTD Venda    1.UM         QTD FAT    2.UM        Total          %  "
ENDIF    

While !Eof()
	
	_Total    := (cALIASTOP1)->D2_TOTAL + _Total
	_TotalIPI := (cALIASTOP1)->VLCIPI + _TotalIPI

//	_tBruto := (cALIASTOP1)->D2_QUANT + _tBruto
	
	If lEnd
		@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IncRegua()
	
	If li > 70
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Adiciona 1 ao contador de registros impressos         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nCntImpr++
    @ li,0000  PSAY  (cALIASTOP1)->D2_COD 
	@ li,0017  PSAY  (cALIASTOP1)->B1_DESC
	@ li,0049  PSAY  (cALIASTOP1)->D2_QUANT  PICTURE "@E 9999,999.99"
	@ li,0063  PSAY  (cALIASTOP1)->D2_UM
	@ li,0070  PSAY  (cALIASTOP1)->D2_QTSEGUM  PICTURE "@E 9999,999.99"
	@ li,0084  PSAY  (cALIASTOP1)->D2_SEGUM
	@ li,0091  PSAY  (cALIASTOP1)->D2_TOTAL  PICTURE "@E 9999,999.99"
	@ li,0107  PSAY  (cALIASTOP1)->VLCIPI  PICTURE "@E 9999,999.99"
	li++
	
	dbSelectArea(cALIASTOP1)
	dbSkip()

EndDo
li++

DbSelectArea(cAliasTOP1)
DbCloseArea()
If li > 70
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
EndIf


@ li,00 PSAY REPLICATE("_",132)
@ li,005 PSAY "Total --> "// + cValToChar(_TotalKg) 
@ li,089 PSAY _Total PICTURE "@E 999,999,999.99"
@ li,105 PSAY _TotaLIPI PICTURE "@E 999,999,999.99"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Devolve a condicao original do arquivo principal             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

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

PutSx1(cPerg,"01","Relat๓rio por:" ," "," ","mv_ch1","C",06,0,0,"G",""          ,"","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe Grupo Inicial"},"","","")
PutSx1(cPerg,"02","Tipo de Venda:" ," "," ","mv_ch2","C",06,0,0,"G",""          ,"","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe Grupo Final"}  ,"","","")
PutSx1(cPerg,"03","Cliente de: 	 " ," "," ","mv_ch3","C",09,0,0,"G",""          ,"SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"04","Cliente at้:  " ," "," ","mv_ch4","C",09,0,0,"G",""          ,"SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"05","Produto de:   " ," "," ","mv_ch5","C",09,0,0,"G",""          ,"SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"06","Produto at้:  " ," "," ","mv_ch6","C",09,0,0,"G",""          ,"SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"07","Periodo de:   " ," "," ","mv_ch7","D",15,0,0,"G","naovazio()",""   ,"","","mv_par07","","","","","","","","","","","","","","","","",""   ,"","","")
PutSx1(cPerg,"08","Periodo at้:  " ," "," ","mv_ch8","D",15,0,0,"G","naovazio()",""   ,"","","mv_par08","","","","","","","","","","","","","","","","",""   ,"","","")

RestArea(aArea)

Return

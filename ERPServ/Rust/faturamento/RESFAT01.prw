#INCLUDE "rwmake.ch"
#Include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRESFAT01  บ Autor ณ George             บ Data ณ  01/07/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio faturamento por produto                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Resinar                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function RESFAT01()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
LOCAL wnrel
LOCAL Tamanho  := "M"
LOCAL cDesc1   := "Este relatorio imprime o Faturamento por produto "
LOCAL cDesc2   := "Considera Devolu็ใo e Bonifica็ใo."
LOCAL cDesc3   := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis tipo Private padrao de todos os relatorios         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE nomeprog := "RESFAT01"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0

cString := "SD2"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Contadores de linha e pagina                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

totn3vorig1 := totn3vrdacm1 := totn3amplia1:= 0

PRIVATE li := 80 ,m_pag := 1
PRIVATE cPerg	:= "RESFAT"

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif
PRIVATE titulo   := "Faturamento por Produto"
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

RptStatus({|lEnd| R440Imp(@lEnd,tamanho,wnrel,cString)},Titulo)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR440Imp   บ Autor ณ George             บ Data ณ  01/07/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Resinar                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function R440Imp(lEnd,tamanho,wnrel,cString)
LOCAL nCntImpr 	:= 0
LOCAL cRodaTxt 	:= ""
LOCAL nTipo    	:= 0
LOCAL cabec1,cabec2,cabec3
LOCAL cQUERY 	:= cALIASTOP := ""
LOCAL _tBruto 	:= 0
LOCAL _TotalIPI	:= 0
LOCAL _Total 	:= 0
Local _TotQtd 	:= 0// george 10/04/14

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa os codigos de caracter Comprimido/Normal da impressora ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTipo  := IIF(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta os Cabecalhos                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//cabec1:= "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
//cabec1:= "0         1         2         3         4         5         6         7         8         9         0         1         3         4         5         6         7         8         9         0         1         3         4         "
cabec1  := "Periodo de:  "+dtoc(mv_par01)+ " at้: "+dtoc(mv_par02)+ "          Produto de:  "+(mv_par03)+ "  at้:  " +(mv_par04)
cabec2  := "Produto     Descri็ใo                                 Quant   1.UM         Quant   2.UM          Total         Tot+IPI       NCM"     
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta os QUERY DO RELATORIO                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cAliasTop1 := GetNextAlias()

cQuery1 := "SELECT D2_COD, B1_DESC, B1_POSIPI, D2_UM, D2_SEGUM, SUM(D2_QUANT) D2_QUANT, SUM(D2_QTSEGUM) D2_QTSEGUM, "
cQuery1 += "SUM(D2_TOTAL) D2_TOTAL, SUM((D2_TOTAL+D2_VALIPI)) VLCIPI "
cQuery1 += "FROM " + retsqlname("SD2") + " SD2 INNER JOIN " + retsqlname("SB1")+ " SB1 ON D2_COD = B1_COD " 
cQuery1 += "WHERE SD2.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*'" 
cQuery1 += " AND D2_FILIAL BETWEEN '"+ MV_PAR09 +"' AND '"+ MV_PAR10 +"' " 
cQuery1 += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery1 += " AND D2_COD BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' "
cQuery1 += " AND D2_GRUPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' " 
cQuery1 += " AND D2_TIPO <> 'B' AND SD2.D2_TIPO <> 'D' "
IF SM0->M0_CODIGO <> '04'
   cQuery1 += " AND D2_TES IN (SELECT F4_CODIGO FROM SF4010 " 
ELSE
   cQuery1 += " AND D2_TES IN (SELECT F4_CODIGO FROM "+retsqlname("SF4")
ENDIF
DO CASE
  CASE MV_PAR07 = 1
      cQuery1 += " WHERE F4_DUPLIC = 'S')"
  CASE MV_PAR07 = 2
      cQuery1 += " WHERE F4_ESTOQUE = 'S')"
  OTHERWISE
      cQuery1 += " WHERE F4_DUPLIC = 'S' OR F4_ESTOQUE = 'S' )"
ENDCASE  
cQuery1 += "GROUP BY D2_COD, B1_DESC, B1_POSIPI, D2_UM, D2_SEGUM "  

IF MV_PAR08 = 1
	cQuery1 += "ORDER BY D2_COD "
ELSE
	cQuery1 += "ORDER BY D2_TOTAL DESC"
ENDIF
     
memowrite("SD2R.SQL",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

dbSelectArea(cAliasTop1)

SETREGUA(RecCount())
DBGOTOP()

While !Eof()
	
	_Total    := (cALIASTOP1)->D2_TOTAL + _Total
	_TotalIPI := (cALIASTOP1)->VLCIPI + _TotalIPI
	_TotQtd   := (cALIASTOP1)->D2_QUANT + _TotQtd           // george 10/04/14

	If lEnd
		@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IncRegua()
	
	If li > 68
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Adiciona 1 ao contador de registros impressos         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nCntImpr++
    @ li,0000  PSAY  (cALIASTOP1)->D2_COD 	PICTURE "XX.XX.XXXXX"
	@ li,0013  PSAY  (cALIASTOP1)->B1_DESC 	PICTURE "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
	@ li,0049  PSAY  (cALIASTOP1)->D2_QUANT PICTURE "@E 9999,999.99"
	@ li,0063  PSAY  (cALIASTOP1)->D2_UM
	@ li,0070  PSAY  (cALIASTOP1)->D2_QTSEGUM PICTURE "@E 9999,999.99"
	@ li,0084  PSAY  (cALIASTOP1)->D2_SEGUM
	@ li,0091  PSAY  (cALIASTOP1)->D2_TOTAL   PICTURE "@E 9999,999.99"
	@ li,0107  PSAY  (cALIASTOP1)->VLCIPI  	  PICTURE "@E 9999,999.99"
	@ li,0120  PSAY  (cALIASTOP1)->B1_POSIPI  PICTURE "99999999"
	li++
	
	dbSelectArea(cALIASTOP1)
	dbSkip()

EndDo
li++

If li > 68
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
EndIf

@ li,00 PSAY REPLICATE("_",132)
@ li,005 PSAY "Total --> "// + cValToChar(_TotalKg) 
@ li,047 PSAY _TotQtd PICTURE "@E 999,999,999.99"      // george 10/04/14
@ li,089 PSAY _Total PICTURE "@E 999,999,999.99"
@ li,105 PSAY _TotaLIPI PICTURE "@E 999,999,999.99"

DbSelectArea(cAliasTOP1)
DbCloseArea(cAliasTOP1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Devolve a condicao original do arquivo principal             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea(cString)
//Set Filter To
//Set Order To 1

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return .T.

Static Function AjustaSX1()
Local aArea := GetArea()

PutSx1(cPerg,"01","Data de:    " ," "," ","mv_ch1","D",15,00,00,"G","naovazio()",""   ,"","","mv_par01","","","","","","","","","","","","","","","","",""   ,"","","")
PutSx1(cPerg,"02","Data at้:   " ," "," ","mv_ch2","D",15,00,00,"G","naovazio()",""   ,"","","mv_par02","","","","","","","","","","","","","","","","",""   ,"","","")
PutSx1(cPerg,"03","Produto de: " ," "," ","mv_ch3","C",11,00,00,"G",""          ,"SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"04","Produto at้:" ," "," ","mv_ch4","C",11,00,00,"G",""          ,"SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"05","Grupo de:   " ," "," ","mv_ch5","C",06,00,00,"G",""          ,"SBM","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe Grupo Inicial"},"","","")
PutSx1(cPerg,"06","Grupo at้:  " ," "," ","mv_ch6","C",06,00,00,"G",""          ,"SBM","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe Grupo Final"}  ,"","","")
PutSx1(cPerg,"07","TES         " ," "," ","mv_ch7","N",01,00,01,"C",""          ,""   ,"","","mv_par07","Gera Financeiro","Gera Financeiro","Gera Financeiro","","Gera Estoque","Gera Estoque","Gera Estoque","Considera Ambos","Considera Ambos","Considera Ambos","","","","","","","","","")
PutSx1(cPerg,"08","Ordenar por " ," "," ","mv_ch8","N",01,00,01,"C",""          ,""   ,"","","mv_par08","C๓digo","C๓digo","C๓digo","","Por Valor","Por Valor","Por Valor","","","","","","","","","","","","")
PutSx1(cPerg,"09","Filial     ?" ," "," ","mv_ch9","C",02,00,00,"G","" 			,""	  ,"","","mv_par09"," "	    ,""		 ,""	  ,""," "		 ," "		 ," "		 ,"","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"10","Filial     ?" ," "," ","mv_chA","C",02,00,00,"G","" 			,""	  ,"","","mv_par10"," "     ,""		 ,""	  ,""," "		 ," "		 ," "		 ,"","","","","","","","","",{""},{""},{""})

// george 28/08/11
//PutSx1(cPerg,"08","Subgrupo de:" ," "," ","mv_ch8","C",06,0,0,"G",""          ,"SBM","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe Subgrupo Inicial"},"","","")
//PutSx1(cPerg,"09","Subgrupo at้:"," "," ","mv_ch9","C",06,0,0,"G",""          ,"SBM","","","mv_par09","","","","","","","","","","","","","","","","",{"Informe Subgrupo Final"}  ,"","","")

RestArea(aArea)

Return

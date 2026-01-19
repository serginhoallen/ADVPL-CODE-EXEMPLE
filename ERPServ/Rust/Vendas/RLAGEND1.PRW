#Include "RwMake.Ch"
#Include "topconn.ch"

User Function RLAGEND1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL Tamanho  := "G"
LOCAL cDesc1   := "Relatório de Análise de Agendas Comerciais "
LOCAL cDesc2   := "Por Cliente"
LOCAL cDesc3   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "RLAGEND1"
PRIVATE aReturn  := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
PRIVATE cPerg    := "RLAGEND1"
PRIVATE titulo   := "Análise de Agendas Comerciais - Analítico"

cString := "SD2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

totn3vorig1 := totn3vrdacm1 := totn3amplia1:= 0

PRIVATE li := 80 ,m_pag := 1

//AjustaSx1()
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

//€ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cabec1 := "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
//cabec1 := "0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2"

//cabec1 := "Periodo de:  "+dtoc(mv_par03)+ " até: "+dtoc(mv_par04)+ "          Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
cabec1   := "Cod.Age  Cod.Vend.  Nome Vend.         Data    Cod.Cliente  Lj  Nome do Cliente                           Cod.Prospect Lj  Nome do Prospect                          Topico                     Status     "
//           123456    123456    123456789012345  99/99/99     123456    12  1234567890123456789012345678901234567890     123456    12  1234567890123456789012345678901234567890  1234567890123456789012345  123456789   
cabec2   := " "
cAliasTop1 := GetNextAlias()

cQuery1 := " SELECT AD7_COD,SUBSTRING(AD7_DATA,7,2)+'/'+SUBSTRING(AD7_DATA,5,2)+'/'+SUBSTRING(AD7_DATA,1,4) AS 'AD7_DATA',AD7_CODCLI,AD7_LOJA,AD7_PROSPE,AD7_LOJPRO,"
cQuery1 += " CASE AD7_TOPICO WHEN '1' THEN 'VISITA COMERCIAL CLIENTE' WHEN '2' THEN 'VISITA TECNICA CLIENTE' WHEN '3' THEN 'VISITA COMERCIAL PROSPECT' WHEN '4' THEN 'VISITA TECNICA PROSPECT' END AS 'AD7_TOPICO',"
cQuery1 += " CASE AD7_STATUS WHEN '1' THEN 'ABERTA' WHEN '2' THEN 'REALIZADA' WHEN '3' THEN 'REMARCADA' WHEN '4' THEN 'CANCELADA' END AS 'AD7_STATUS',"
cQuery1 += " AD7_VEND,A3_COD,A3_NREDUZ" //A3_NOME
cQuery1 += " FROM " +retsqlname("AD7")
cQuery1 += " INNER JOIN " +retsqlname("SA3")+" ON AD7_VEND=A3_COD "
cQuery1 += " WHERE " +retsqlname("AD7")+".D_E_L_E_T_ <> '*' AND " +retsqlname("SA3")+".D_E_L_E_T_ <> '*' "
cQuery1 += " AND AD7_DATA >= '"+DTOS(MV_PAR01)+"' AND AD7_DATA <= '"+DTOS(MV_PAR02)+"' "
cQuery1 += " AND AD7_VEND >= '"+(MV_PAR03)+"' AND AD7_VEND <= '"+(MV_PAR04)+"' "  
cQuery1 += " AND AD7_PROSPE >= '"+(MV_PAR06)+"' AND AD7_PROSPE <= '"+(MV_PAR07)+"' "  
cQuery1 += " AND AD7_CODCLI >= '"+(MV_PAR08)+"' AND AD7_CODCLI <= '"+(MV_PAR09)+"' "  
If MV_PAR05 <= 4
	cQuery1 += " AND AD7_STATUS = '"+(str(MV_PAR05,1,0))+"' "
Endif
cQuery1 += " ORDER BY AD7_FILIAL,AD7_VEND,AD7_DATA"

memowrite("c:\RLAGEND1.sql",cQuery1)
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
	
	@ li,0000  PSAY  (cALIASTOP1)->AD7_COD
	@ li,0010  PSAY  (cALIASTOP1)->AD7_VEND
	@ li,0020  PSAY  (cALIASTOP1)->A3_NREDUZ
	@ li,0037  PSAY  (cALIASTOP1)->AD7_DATA
	@ li,0050  PSAY  (cALIASTOP1)->AD7_CODCLI
	@ li,0060  PSAY  (cALIASTOP1)->AD7_LOJA
	@ li,0064  PSAY  POSICIONE("SA1",1,XFILIAL("SA1")+(cALIASTOP1)->AD7_CODCLI+(cALIASTOP1)->AD7_LOJA,"A1_NOME")
	@ li,0109  PSAY  (cALIASTOP1)->AD7_PROSPE
	@ li,0119  PSAY  (cALIASTOP1)->AD7_LOJPRO
	@ li,0123  PSAY  POSICIONE("SUS",1,XFILIAL("SUS")+(cALIASTOP1)->AD7_PROSPE+(cALIASTOP1)->AD7_LOJPRO,"US_NOME")
	@ li,0165  PSAY  (cALIASTOP1)->AD7_TOPICO  
	@ li,0192  PSAY  (cALIASTOP1)->AD7_STATUS
	
	li++
	 	
	dbSelectArea(cALIASTOP1)
	dbSkip()
	
EndDo
li++

/*
DbSelectArea(cAliasTOP1)
DbCloseArea()

If li > 70
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
EndIf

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

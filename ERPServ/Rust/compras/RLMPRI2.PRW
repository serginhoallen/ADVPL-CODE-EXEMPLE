#Include "RwMake.Ch"
#Include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RLMPRI2  º Autor ³George S Rodrigues     º Data ³ 04/05/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlerado   ³                                          º Data ³          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Analise de Compras Matéria Prima                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³     														  º±±
±±º          ³ 							                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS10 - RESINAR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function RLMPRI2()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL Tamanho  := "G"
LOCAL cDesc1   := "Este relatorio imprime Analise de Compras Matéria Prima "
LOCAL cDesc2   := "Mediante os Parametros escolhidos pelo operador"
LOCAL cDesc3   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "RLMPRI2"
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
private aOrd        := {}
PRIVATE _TotalKg 	:= _TotalKg2	:= 0
PRIVATE _TotalL 	:= _TotalL2 	:= 0
PRIVATE _Total 		:= _Total2 		:= 0
PRIVATE _IPI 		:= _IPI2 		:= 0
PRIVATE _ICM 		:= _ICM2 		:= 0
PRIVATE _tBruto 	:= _tBruto2 	:= 0
PRIVATE _cCodPro    := ''

cString := "SC7"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

totn3vorig1 := totn3vrdacm1 := totn3amplia1:= 0

PRIVATE li := 80 ,m_pag := 1
PRIVATE cPerg	:= "RLMPRI"

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

IF MV_PAR09 = 1
	PRIVATE titulo   := "Analise de Compras Matéria Prima (Analitico) "  
	IF MV_PAR10 = 1 
	   	TITULO := TITULO + "- Fornecedor"
	ELSE
		TITULO := TITULO + "- Produto"
	ENDIF
ELSE
	PRIVATE titulo   := "Analise de Compras Matéria Prima (Sintetico) "
	IF MV_PAR10 = 1 
	   	TITULO := TITULO + "- Fornecedor"
	ELSE
		TITULO := TITULO + "- Produto"
	ENDIF
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.F.,Tamanho,,.T.)
//wnrel := SetPrint(cString,NomeProg,cperg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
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
//cabec1 := "0         1         3         4         5         6         7         8         9         0         1         3         4         5         6         7         8         9         0         1         3         4         "
/*IF EMPTY(MV_PAR03) .OR. EMPTY(MV_PAR04) .OR. EMPTY(MV_PAR05) .OR. EMPTY(MV_PAR06) 
    cabec1 := "Emissão de:  "+(mv_par03)+ " até: "+(mv_par04)+ "    Entrega de:  "+(mv_par05)+ " até: "+(mv_par06)+ "      Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
elseif EMPTY(MV_PAR03) .and. EMPTY(MV_PAR04) .and. !EMPTY(MV_PAR05) .and. !EMPTY(MV_PAR06)
    cabec1 := "Emissão de:  "+(mv_par03)+ " até: "+(mv_par04)+ "    Entrega de:  "+dtoc(mv_par05)+ " até: "+dtoc(mv_par06)+ "      Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
elseif !EMPTY(MV_PAR03) .and. !EMPTY(MV_PAR04) .and. EMPTY(MV_PAR05) .and. EMPTY(MV_PAR06)
    cabec1 := "Emissão de:  "+dtoc(mv_par03)+ " até: "+dtoc(mv_par04)+ "    Entrega de:  "+(mv_par05)+ " até: "+(mv_par06)+ "      Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
elseif !EMPTY(MV_PAR03) .and. !EMPTY(MV_PAR04) .and. !EMPTY(MV_PAR05) .and. !EMPTY(MV_PAR06)
*/
	cabec1 := "Emissão de:  "+dtoc(mv_par03)+ " até: "+dtoc(mv_par04)+ "    Entrega de:  "+dtoc(mv_par05)+ " até: "+dtoc(mv_par06)+ "      Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par07)+ "  até:  " +(mv_par08)
//endif

IF MV_PAR09 = 1
	cabec2 := "Ano/Mês   Forn      Nome                                     Produto          Descrição                           UM        Quant            Preço     Tot C/ICM          IPI             ICM              Tot + IPI"
ELSE
	cabec2 := "          Forn      Nome                                     Produto          Descrição                           UM        Quant            Preço     Tot C/ICM          IPI             ICM              Tot + IPI"
ENDIF
cAliasTop1 := GetNextAlias()
IF MV_PAR09 = 1
	cQuery1 := "SELECT SUBSTRING(C7_EMISSAO,1,6) AS C7_EMISSAO,C7_FORNECE,MAX(A2_NOME) AS A2_NOME,C7_PRODUTO,MAX(C7_DESCRI) AS C7_DESCRI,C7_UM, "
ELSE
	cQuery1 := "SELECT C7_FORNECE,MAX(A2_NOME) AS A2_NOME,C7_PRODUTO,MAX(C7_DESCRI) AS C7_DESCRI,C7_UM, "
ENDIF
cQuery1 += "SUM(C7_QUANT) AS C7_QUANT,(SUM(C7_TOTAL) / SUM(C7_QUANT)) AS C7_PRECO,SUM(C7_TOTAL) AS C7_TOTAL,SUM(C7_VALIPI) AS C7_VALIPI, "
cQuery1 += "SUM(C7_VALICM) AS C7_VALICM,SUM(C7_TOTAL + C7_VALIPI) AS C7_BRUTO "
cQuery1 += "FROM " + retsqlname("SA2")
cQuery1 += " INNER JOIN "+retsqlname("SC7")+" ON A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA "
cQuery1 += "WHERE " +retsqlname("SA2")+".D_E_L_E_T_ <> '*' AND " +retsqlname("SC7")+".D_E_L_E_T_ <> '*' "

IF !EMPTY(MV_PAR03) .AND. !EMPTY(MV_PAR04) .AND. !EMPTY(MV_PAR05).AND. !EMPTY(MV_PAR06)
	cQuery1 += "AND C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"'AND '"+DTOS(MV_PAR04)+"' "
	cQuery1 += "AND C7_DATPRF BETWEEN '"+DTOS(MV_PAR05)+"'AND '"+DTOS(MV_PAR06)+"' "

ELSEIF !EMPTY(MV_PAR03) .AND. !EMPTY(MV_PAR04) .AND. EMPTY(MV_PAR05) .AND. EMPTY(MV_PAR06) 
	cQuery1 += "AND C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"'AND '"+DTOS(MV_PAR04)+"' "
	
ELSEIF EMPTY(MV_PAR03) .AND. EMPTY(MV_PAR04) .AND. !EMPTY(MV_PAR05) .AND. !EMPTY(MV_PAR06) 
	cQuery1 += "AND C7_DATPRF BETWEEN '"+DTOS(MV_PAR05)+"'AND '"+DTOS(MV_PAR06)+"' " 

ENDIF	
	
cQuery1 += "AND C7_PRODUTO >= '"+(MV_PAR01)+"' AND C7_PRODUTO <= '"+(MV_PAR02)+"' " 
// Para atender a Ananse
IF SM0->M0_CODIGO <> '04'
  cQuery1 += "AND A2_FILIAL = '01' "
ENDIF
//
cQuery1 += "AND C7_FORNECE >= '"+(MV_PAR07)+"' AND C7_FORNECE <= '"+(MV_PAR08)+"' "

IF MV_PAR09 = 1
	cQuery1 += "GROUP BY SUBSTRING(C7_EMISSAO,1,6),C7_FORNECE,C7_PRODUTO,C7_UM "
	IF MV_PAR10 = 1 // FORNECEDOR
		cQuery1 += "ORDER BY A2_NOME,C7_DESCRI "
	ELSE            // PRODUTO
		cQuery1 += "ORDER BY C7_PRODUTO,SUBSTRING(C7_EMISSAO,1,6)DESC,C7_FORNECE,C7_UM "
	ENDIF
ELSE
	cQuery1 += "GROUP BY C7_FORNECE,C7_PRODUTO,C7_UM "
	IF MV_PAR10 = 1  // FORNECEDOR
		cQuery1 += "ORDER BY A2_NOME,C7_DESCRI "
	ELSE              // PRODUTO
		cQuery1 += "ORDER BY C7_PRODUTO,C7_FORNECE,C7_UM "
	ENDIF
ENDIF
memowrite("sd4.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

dbSelectArea(cAliasTop1)

SETREGUA(RecCount())
DBGOTOP()

While !Eof()
	
	IF _cCodPro <> (cALIASTOP1)->C7_FORNECE
		_cCodPro := (cALIASTOP1)->C7_FORNECE
		_TotalKg2	:= 0
		_TotalL2 	:= 0
		_Total2 	:= 0
		_IPI2 		:= 0
		_ICM2 		:= 0
		_tBruto2 	:= 0
	ENDIF
	
	If (cALIASTOP1)->C7_UM = "L"
		_TotalL  := (cALIASTOP1)->C7_QUANT +  _TotalL  // GERAL
		_TotalL2 := (cALIASTOP1)->C7_QUANT +  _TotalL2  // POR FORNECEDOR
	Elseif	(cALIASTOP1)->C7_UM <> "L"
		_TotalKg  := (cALIASTOP1)->C7_QUANT +  _TotalKg   // GERAL
		_TotalKg2 := (cALIASTOP1)->C7_QUANT +  _TotalKg2  // POR FORNECEDOR
	EndIf
	//GERAL
	_Total 	:= (cALIASTOP1)->C7_TOTAL 	+ _Total
	_IPI 	:= (cALIASTOP1)->C7_VALIPI + _IPI
	_ICM 	:= (cALIASTOP1)->C7_VALICM 	+ _ICM
	_tBruto := (cALIASTOP1)->C7_BRUTO 	+ _tBruto
	//POR FORNECEDOR
	_Total2 := (cALIASTOP1)->C7_TOTAL 	+ _Total2
	_IPI2 	:= (cALIASTOP1)->C7_VALIPI + _IPI2
	_ICM2 	:= (cALIASTOP1)->C7_VALICM + _ICM2
	_tBruto2:= (cALIASTOP1)->C7_BRUTO 	+ _tBruto2
	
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
	IF MV_PAR09 = 1
		@ li,0000  PSAY  SUBSTR((cALIASTOP1)->C7_EMISSAO,1,4) +'/'+ SUBSTR((cALIASTOP1)->C7_EMISSAO,5,6)
	ELSE
		@ li,0000  PSAY  "XXXXXXX"
	ENDIF
	@ li,0010  PSAY  (cALIASTOP1)->C7_FORNECE
	@ li,0020  PSAY  SUBSTR((cALIASTOP1)->A2_NOME,1,35)
	@ li,0060  PSAY  (cALIASTOP1)->C7_PRODUTO
	@ li,0075  PSAY  SUBSTR((cALIASTOP1)->C7_DESCRI,1,35)
	@ li,0115  PSAY  (cALIASTOP1)->C7_UM
	@ li,0120  PSAY  (cALIASTOP1)->C7_QUANT  PICTURE "@E 9999,999.99"
	@ li,0135  PSAY  (cALIASTOP1)->C7_PRECO  PICTURE "@E 9999,999.99"
	@ li,0150  PSAY  (cALIASTOP1)->C7_TOTAL  PICTURE "@E 9999,999.99"
	@ li,0165  PSAY  (cALIASTOP1)->C7_VALIPI PICTURE "@E 9999,999.99"
	@ li,0182  PSAY  (cALIASTOP1)->C7_VALICM PICTURE "@E 9999,999.99"
	@ li,0200  PSAY  (cALIASTOP1)->C7_BRUTO  PICTURE "@E 9999,999.99"
	
	li++
	
	dbSelectArea(cALIASTOP1)
	dbSkip()
	IF MV_PAR10 = 1
		IF _cCodPro <> (cALIASTOP1)->C7_FORNECE
			
			If li > 68
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
			li++
			@ li,00 PSAY "__________________________________________________________________________________________________________________________________________________________________________________________________________________________"
			@ li,005 PSAY "Total Kg --> "// + cValToChar(_TotalKg)
			@ li,020 PSAY _TotalKg2 PICTURE "@E 999,999,999.99"
			@ li,040 PSAY "Total Litros --> "// + cValToChar(_TotalL)
			@ li,060 PSAY _TotalL2 PICTURE "@E 999,999,999.99"
			@ li,082  PSAY "Liquido R$ --> " //+ cValToChar(_Total)
			@ li,100  PSAY _Total2 PICTURE "@E 999,999,999.99"
			@ li,0125  PSAY "Total IPI --> " //+ cValToChar(_IPI)
			@ li,0140  PSAY _IPI2 PICTURE "@E 999,999,999.99"
			@ li,0155  PSAY "Total ICM --> " //+ cValToChar(_ICM)
			@ li,0170  PSAY _ICM2 PICTURE "@E 999,999,999.99"
			@ li,0185  PSAY "Bruto R$ --> " //+ cValToChar(_tBruto)
			@ li,0200  PSAY _tBruto2  PICTURE "@E 999,999,999.99"
			li := li + 2
			
		ENDIF
	ENDIF
EndDo
li++

DbSelectArea(cAliasTOP1)
DbCloseArea()
If li > 68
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
dbclosearea(cAliasTop1)
Return .T.

Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Produto de:   " ," "," ","mv_ch1","C",15,0,0,"G",""          ,"SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe Produto Inicial"}   ,"","","")
PutSx1(cPerg,"02","Produto até:  " ," "," ","mv_ch2","C",15,0,0,"G",""          ,"SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe Produto Final"}     ,"","","")
PutSx1(cPerg,"03","Emissão de:   " ," "," ","mv_ch3","D",08,0,0,"G","naovazio()",   "","","","mv_par03","","","","","","","","","","","","","","","","",                              ,"","","")
PutSx1(cPerg,"04","Emissão até:  " ," "," ","mv_ch3","D",08,0,0,"G","naovazio()",   "","","","mv_par04","","","","","","","","","","","","","","","","",                              ,"","","")
PutSx1(cPerg,"05","Entrega de:   " ," "," ","mv_ch5","D",08,0,0,"G","naovazio()",   "","","","mv_par05","","","","","","","","","","","","","","","","",                              ,"","","")
PutSx1(cPerg,"06","Entrega até:  " ," "," ","mv_ch6","D",08,0,0,"G","naovazio()",   "","","","mv_par06","","","","","","","","","","","","","","","","",                              ,"","","")
PutSx1(cPerg,"07","Forn de:      " ," "," ","mv_ch7","C",06,0,0,"G",""          ,"SA2","","","mv_par07","","","","","","","","","","","","","","","","",{"Informe Fornecedor Inicial"},"","","")
PutSx1(cPerg,"08","Forn até:     " ," "," ","mv_ch8","C",06,0,0,"G",""          ,"SA2","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe Fornecedor Final"}  ,"","","")
PutSx1(cPerg,"09","Tipo Relatorio" ," "," ","mv_ch9","N",01,0,1,"C",""          ,"","",""   ,"mv_par09","Analitico","Analitico","Analitico","","Sintetico","Sintetico","Sintetico","","","","","","","","","","","","","")
PutSx1(cPerg,"10","Agrupado por  " ," "," ","mv_ch10","N",01,0,1,"C",""          ,"","",""   ,"mv_par10","Fornecedor","Fornecedor","Fornecedor","","Produto","Produto","Produto","","","","","","","","","","","","","")


RestArea(aArea)

Return

#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED085    º Autor ³ AP6 IDE            º Data ³  07/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de gerencia de PCP                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED085


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Relatório de Gerencia de Produção"
Local cPict          := ""
Local titulo       := "Relatório de Gerencia de Produção"
Local nLin         := 80
                    //"01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                    //"0         10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210       220
                    //"dd/mm/yyyy   Xxxxxxxxxxxxxxx  XxxxxxxxxxxxxxxXxxxxxxxxxxxxxx  XX  999   999999   Xxxxxxxxxxxxxxx  Xxxx   Xxxxx  Xxxxxxxxxxxxxxx  99   99,999   999,999   999,999  999:99:99 999:99:99  999:99:99   XxxxxxxxxxxxxxxXxxxxxxxxx
                    //"1a. Entrega  Produto          Descrição                       UM  Emb.  Recurso  Descrição        Grupo  Tipo   Embalagem        OPs  Dispon.  Itens OP  Embalar  Setup Hr  Total Hr.  Pedido Hr.  Observações (25)
Local Cabec1       := "1a. Entrega  Produto          Descrição                       UM  Emb.  Recurso  Descrição        Grupo  Tipo   Embalagem        OPs  Dispon.  Itens OP  Embalar  Setup Hr  Total Hr.  Pedido Hr.  Observações              "
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220
Private tamanho          := "G"
Private nomeprog         := "VED085" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "VED085" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg 		:= "VED085"
Private cString := ""                   

ValidPerg()

dbSelectArea("SC5")
dbSetOrder(1)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg, .F.)
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  07/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local i
cQry := ""
cQry += "	SELECT "
cQry += "	G2_RECURSO 	'RECURSO', "
cQry += "	H1_DESCRI 	'NOME', "
cQry += "	C2.C2_PRODUTO 	'PRODUTO', "
cQry += "	B1.B1_DESC 	'DESCRICAO', "
cQry += "	B1.B1_UM		'UM', "
cQry += "	B1.B1_GRUPO	'GRUPO', "  
cQry += "	B1.B1_QE    'QTDEMB', "
cQry += "	G1.G1_COMP	'TIPO', "
cQry += "	BA.B1_DESC 	'EMBALAGEM', "
cQry += "   (SELECT MIN(C6B.C6_ENTREG) FROM "+RetSQLName("SC6")+" C6B "
cQry += "    WHERE C6B.D_E_L_E_T_ <> '*' AND C6B.C6_ENTREG BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "'"
cQry += "    AND C6B.C6_QTDVEN > C6B.C6_QTDENT AND C6B.C6_FILIAL = '01' AND C6B.C6_PRODUTO = C2.C2_PRODUTO "
cQry += "   ) AS 'ENTREGA', "
cQry += "	ROUND(B2.B2_QATU,2) 	 'ESTOQUE',  "
cQry += "	ROUND((B2.B2_QATU -(B2.B2_RESERVA + B2.B2_QPEDVEN)),2) AS 'DISPONIVEL',"
cQry += "   ROUND((SELECT (SUM(C6B.C6_QTDVEN)-SUM(C6B.C6_QTDENT)) "
cQry += "    FROM "+RetSQLName("SC6")+" C6B "
cQry += "    WHERE 	C6B.D_E_L_E_T_ <> '*' AND C6B.C6_ENTREG BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "'"
cQry += "    AND C6B.C6_FILIAL = '01' AND C6B.C6_PRODUTO = C2.C2_PRODUTO "
cQry += "   ),2) 'PEDIDOS', "
cQry += "	(SELECT COUNT (C2A.R_E_C_N_O_) FROM SC2010 C2A WHERE C2A.C2_FILIAL = '01' AND C2A.C2_PRODUTO = C2.C2_PRODUTO AND C2A.C2_DATRF = '' AND C2A.D_E_L_E_T_ = '') 'OPS', "
cQry += "	ROUND((CASE WHEN SUM(H6_QTDPROD)<> 0 THEN SUM(H6_QTDPROD) ELSE 0 END),4)	'PRODUZIDO', "
cQry += "	ROUND((CASE WHEN (CASE WHEN SUM(C2.C2_QUANT)<> 0 THEN SUM(C2.C2_QUANT) ELSE 0 END)-  "
cQry += "		(CASE WHEN (SUM(H6_QTDPROD))<> 0 THEN SUM(H6_QTDPROD) ELSE 0 END) >= 0 THEN  "
cQry += "		((CASE WHEN (SELECT SUM(C2C.C2_QUANT) FROM SC2010 C2C WHERE C2C.C2_FILIAL = '01' AND C2C.C2_PRODUTO = C2.C2_PRODUTO AND C2C.C2_DATRF = '' AND C2C.D_E_L_E_T_ = '') "
cQry += "		<> 0 THEN (SELECT SUM(C2C.C2_QUANT) FROM SC2010 C2C WHERE C2C.C2_FILIAL = '01' AND C2C.C2_PRODUTO = C2.C2_PRODUTO AND C2C.C2_DATRF = '' AND C2C.D_E_L_E_T_ = '') ELSE 0 END) "
cQry += "		-(CASE WHEN SUM(H6_QTDPROD)<> 0 THEN SUM(H6_QTDPROD) ELSE 0 END)) ELSE 0 END),4) 'SALDOOP', "
cQry += "	B1.B1_PRIOR 	'PRIO', "
cQry += "	(CASE WHEN (SELECT COUNT (C2A.R_E_C_N_O_) FROM SC2010 C2A WHERE C2A.C2_FILIAL = '01' AND C2A.C2_PRODUTO = C2.C2_PRODUTO AND C2A.C2_DATRF = '' AND C2A.D_E_L_E_T_ = '' AND C2A.C2_SIT = 'U') >0 THEN 'U' ELSE '' END) 'SIT', "
cQry += "	ROUND((G2_SETUP*60),4) 'SET_PAD', "
cQry += "   ROUND((G2.G2_TEMPAD / G2.G2_LOTEPAD)*60,4) 'TMP_PAD' "
cQry += " FROM 	SC2010 C2  "
cQry += "	INNER JOIN SB1010 B1 ON B1_FILIAL='"+xFilial("SB1")+"' AND C2.C2_PRODUTO = B1.B1_COD   " /// Correção Fabricio 21/11/2017
cQry += "	INNER JOIN SB2010 B2 ON B2_FILIAL='"+xFilial("SB2")+"' AND C2.C2_PRODUTO = B2_COD AND   B1.B1_LOCPAD = B2_LOCAL  " /// Correção Fabricio 21/11/2017
cQry += "	INNER JOIN SG2010 G2 ON G2_FILIAL='"+xFilial("SG2")+"' AND C2.C2_PRODUTO = G2.G2_PRODUTO  " /// Correção Fabricio 21/11/2017
cQry += "	LEFT OUTER JOIN SG1010 G1 ON G1.G1_FILIAL = '"+xFilial("SG1")+"' AND G1.G1_COD = C2.C2_PRODUTO AND G1.D_E_L_E_T_ = '' "   /// Correção Fabricio 21/11/2017
cQry += "	INNER JOIN SB1010 BA ON BA.B1_FILIAL = '"+xFilial("SB1")+"' AND BA.B1_COD = G1.G1_COMP AND (BA.B1_GRUPO = 'A.09' OR BA.B1_GRUPO = 'E.07' OR BA.B1_GRUPO = 'E.08') AND BA.B1_TIPO = 'MX' AND BA.D_E_L_E_T_ = '' " /// Correção Fabricio 21/11/2017
cQry += "	LEFT OUTER JOIN SH1010 H1 ON H1_FILIAL='"+xFilial("SH1")+"' AND G2.G2_RECURSO = H1.H1_CODIGO  " /// Correção Fabricio 21/11/2017
cQry += "	LEFT OUTER JOIN SH6010 H6 ON H6_FILIAL='"+xFilial("SH6")+"' AND H6_OP=(C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN) AND C2.C2_PRODUTO = H6_PRODUTO AND G2_OPERAC = H6_OPERAC AND H6.D_E_L_E_T_ = ''  "   /// Correção Fabricio 21/11/2017
cQry += " WHERE C2.D_E_L_E_T_ = ''  "
cQry += " AND	G2.D_E_L_E_T_ = '' "
cQry += " AND	B1.D_E_L_E_T_ = '' "
cQry += " AND	B2.D_E_L_E_T_ = ''  "
cQry += " AND	H1.D_E_L_E_T_ = '' "
cQry += " AND	C2.C2_FILIAL = '"+xFilial("SC2")+"' "
cQry += " AND	C2.C2_PRODUTO >= '" + mv_par03 + "'"
cQry += " AND	C2.C2_PRODUTO <= '" + mv_par04 + "'"
cQry += " AND	B1.B1_GRUPO >= '" + mv_par05 + "'"
cQry += " AND	B1.B1_GRUPO <= '" + mv_par06 + "'"
cQry += " AND	C2.C2_DATRF = '' "  
cQry += " AND   B1.B1_TIPO = 'PA' "
cQry += " AND	C2.C2_EMISSAO >= '" + DToS(mv_par01) + "'"
//cQry += " AND	C2.C2_EMISSAO <= '" + DToS(mv_par02) + "'"
cQry += " AND	H1.H1_LINHAPR >= '" + mv_par09 + "'"
cQry += " AND	H1.H1_LINHAPR <= '" + mv_par10 + "'"
cQry += " AND	G2.G2_RECURSO >= '" + mv_par07 + "'"
cQry += " AND	G2.G2_RECURSO <= '" + mv_par08 + "'"
cQry += " AND	G2.G2_OPERAC >= '" + mv_par11 + "'"
cQry += " AND	G2.G2_OPERAC <= '" + mv_par12 + "'"

// Avalia pedidos
If mv_par13 == 1
	cQry += " AND  ROUND((SELECT (SUM(C6B.C6_QTDVEN)-SUM(C6B.C6_QTDENT)) "
	cQry += "   		FROM "+RetSQLName("SC6")+" C6B "
	cQry += "   		WHERE 	C6B.D_E_L_E_T_ <> '*' AND C6B.C6_ENTREG BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "'"
	cQry += "   			AND C6B.C6_FILIAL = '01' AND C6B.C6_PRODUTO = C2.C2_PRODUTO "
	cQry += "   		),2) > 0 "
ElseIf mv_par13 == 2
	cQry += " AND  ROUND((SELECT (SUM(C6B.C6_QTDVEN)-SUM(C6B.C6_QTDENT)) "
	cQry += "   		FROM "+RetSQLName("SC6")+" C6B "
	cQry += "   		WHERE 	C6B.D_E_L_E_T_ <> '*' AND C6B.C6_ENTREG BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "'"
	cQry += "   			AND C6B.C6_FILIAL = '01' AND C6B.C6_PRODUTO = C2.C2_PRODUTO "
	cQry += "   		),2) <= 0 "
EndIf

cQry += " GROUP BY "
cQry += "	G2_RECURSO, "
cQry += "	H1_DESCRI, "
cQry += "	C2.C2_PRODUTO, "
cQry += "	B1.B1_DESC, "
cQry += "	B1.B1_UM, "
cQry += "	B1.B1_GRUPO, "
cQry += "	B2_QATU, "
cQry += "	B2_QEMP, " 
cQry += "   B1.B1_QE,  "
cQry += "	B2_QPEDVEN, "
cQry += "	B2_RESERVA, "
cQry += "	B1.B1_PRIOR, "
cQry += "	G2_SETUP, "
cQry += "	G2_TEMPAD, "
cQry += "	G2_LOTEPAD, "
cQry += "	G1.G1_COMP, "
cQry += "	BA.B1_DESC "
cQry += " ORDER BY  "
cQry += "	RECURSO, "
cQry += "   ENTREGA, "
cQry += "	PEDIDOS, "
cQry += "	SALDOOP, "
cQry += "	PRODUTO "

If Select("QRY")<>0
   DbSelectArea("QRY")
   DbCloseArea("QRY")
endif
TCQUERY cQry NEW ALIAS "QRY"    

dbSelectArea("QRY")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//SetRegua(RecCount())
ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTtEmb := 0
nTtHrs := 0
nTtHPd := 0

cRecurso := ""

dbGoTop()
While !QRY->(EOF())
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
//   IncRegua()
   IncProc()
   
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif

   // Avalia componentes
   cObs := ""                             
   aItens := {}
   nQtEmb := QRY->SALDOOP
   nQtAval := 0
   If mv_par14 == 1 .Or. mv_par14 == 2 .Or. mv_par15 == 1
		dbSelectArea("SG1")
		dbSetOrder(1)
		dbSeek(xFilial("SG1")+QRY->PRODUTO)

		nQtAval:= fAvalEstr(QRY->PRODUTO, @aItens, nQtEmb) 
		
		If mv_par14 == 1 .And. nQtAval < nQtEmb
			QRY->(dbSkip())
			Loop
		ElseIf mv_par14 == 2 .And. nQtAval >= nQtEmb
			QRY->(dbSkip())
			Loop
		EndIf
		
		nQtEmb := nQtAval
		
   EndIf
   
   For i := 1 To Len(aItens)
   		cObs += "/ " + AllTrim(aItens[i])
   Next                
   cObs := SubStr(cObs, 3)            
   
   // Coloque aqui a logica da impressao do seu programa...
   // Utilize PSAY para saida na impressora. Por exemplo:
//"01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"0         10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210       220
//"dd/mm/yyyy   Xxxxxxxxxxxxxxx  XxxxxxxxxxxxxxxXxxxxxxxxxxxxxx  XX  999   999999   Xxxxxxxxxxxxxxx  Xxxx   Xxxxx  Xxxxxxxxxxxxxxx  99   99,999   999,999   999,999  99:99:99   99:99:99    99:99:99  XxxxxxxxxxxxxxxXxxxxxxxxx
// 0            13               30                              62  66    72       81               98     105    112              129  134      143       153      162        173         184       195                         
//"1a. Entrega  Produto          Descrição                       UM  Emb.  Recurso  Descrição        Grupo  Tipo   Embalagem        OPs  Dispon.  Itens OP  Embalar  Setup Hr   Total Hr.   Pedido Hr. Observações (25)
//"ENTREGA      PRODUTO          DESCRICAO                       UM  QTDEMB         NOME             GRUPO                                        SALDOOP            SET_PAD    (SALDOOP * SET_PAD)    
//                                                                         RECURSO                                                       DISPONIVEL                                       (PEDIDOS * SET_PAD)    
   @nLin,000 PSAY DToC(SToD(QRY->ENTREGA))
   @nLin,013 PSAY AllTrim(QRY->PRODUTO)
   @nLin,030 PSAY Left(QRY->DESCRICAO, 30)
   @nLin,062 PSAY AllTrim(QRY->UM)
   @nLin,066 PSAY Transform(QRY->QTDEMB, "999")
   @nLin,072 PSAY AllTrim(QRY->RECURSO)
   @nLin,081 PSAY Left(QRY->NOME,15)
   @nLin,098 PSAY AllTrim(QRY->GRUPO)
   @nLin,105 PSAY AllTrim(QRY->TIPO)
   @nLin,112 PSAY Left(QRY->EMBALAGEM, 15)
   @nLin,129 PSAY Transform(QRY->OPS, "999")
   @nLin,134 PSAY Transform(QRY->DISPONIVEL, "999,999")
   @nLin,143 PSAY Transform(QRY->SALDOOP, "999,999")
   @nLin,153 PSAY Transform(nQtEmb, "999,999") 
   @nLin,162 PSAY PadL(MtoH(QRY->SET_PAD), 9)
   @nLin,173 PSAY PadL(MtoH((QRY->SALDOOP * QRY->TMP_PAD)+QRY->SET_PAD), 9)
   @nLin,184 PSAY PadL(MtoH((QRY->PEDIDOS * QRY->TMP_PAD)+QRY->SET_PAD), 9)
   
   If Empty(cObs)
   	   nLin ++ // Avanca a linha de impressao
   EndIf
   While Len(cObs) > 0
	   @nLin,195 PSAY Left(cObs, 25)
	   cObs := SubStr(cObs, 26)
	   nLin ++
   End
	
   nTtEmb += nQtEmb
   nTtHrs += ((QRY->SALDOOP * QRY->TMP_PAD)+QRY->SET_PAD)
   nTtHPd += ((QRY->PEDIDOS * QRY->TMP_PAD)+QRY->SET_PAD)
   
   cRecurso := AllTrim(QRY->RECURSO)
   
   QRY->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   
   bTot := .F.
   If QRY->(EOF()) 
   		bTot := .T.
   Else 
   		If cRecurso != AllTrim(QRY->RECURSO)
   			bTot := .T.
   		EndIf
   EndIf
   
   If bTot

   		@nLin,072 PSAY cRecurso
   		@nLin,081 PSAY "T O T A L "
   		@nLin,153 PSAY Transform(nTtEmb, "999,999")
   		@nLin,173 PSAY PadL(MtoH(nTtHrs), 9)
   		@nLin,184 PSAY PadL(MtoH(nTtHPd), 9)   		
		
		nLin ++ // Avanca a linha de impressao   		
   		
   		nTtEmb := 0
   		nTtHrs := 0
   		nTtHPd := 0
   EndIf

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

// Função de avaliação de estrutura do produto
Static Function fAvalEstr(cProd, aItens, nQtBas)

	Local nQtPrd := nQtBas
	
	dbSelectArea("SG1")
	dbSetOrder(1)
	dbSeek(xFilial("SG1")+cProd)
	While !SG1->(EOF()) .And. SG1->G1_FILIAL == xFilial("SG1") .And. SG1->G1_COD == cProd
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SB1")+SG1->G1_COMP)
			Alert("Produto "+SG1->G1_COMP+" não cadastrado!")
			SG1->(dbSkip())
			Loop
		EndIf
		
		If SB1->B1_FANTASM == "S" .Or. SB1->B1_TIPO == "MO"
			SG1->(dbSkip())
			Loop
		EndIf
				
		nQtEst := ((SG1->G1_QUANT/(100 - SG1->G1_PERDA)) * 100)
		nQtNec := nQtEst
		If SG1->G1_FIXVAR == "V"
			nQtNec *= nQtBas
		EndIf
		
		dbSelectArea("SB2")
		dbSetOrder(1)
		If !dbSeek(xFilial("SB2")+SG1->G1_COMP+SB1->B1_LOCPAD)
			Alert("Produto "+SG1->G1_COMP+" não possui registro de saldos em estoque!")
			SG1->(dbSkip())
			Loop
		EndIf
		
		nSaldo := SaldoSB2()
		
		If nSaldo < nQtNec
			aAdd(aItens, SG1->G1_COMP)
			
			If nSaldo < 0
				nQtCmp := 0
			Else
				nQtCmp := Int(nSaldo / nQtEst)
			EndIf
				
			If nQtCmp < nQtPrd
				nQtPrd := nQtCmp
			EndIf
		
			nRecG1 := SG1->(RecNo())
			dbSelectArea("SG1")
			dbSetOrder(1)
			If dbSeek(xFilial("SG1")+SG1->G1_COMP)
				fAvalEstr(SG1->G1_COMP, @aItens, nQtNec)
			EndIf
			SG1->(dbGoTo(nRecG1))
			
		EndIf
		
		SG1->(dbSkip())
		
	End               

Return nQtPrd

// Cria SX1 - Perguntas
Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

AADD(aRegs,{cPerg,"01","Periodo de    ?","","","mv_ch1","D",8 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Periodo ate  ?","","","mv_ch2","D",8 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Produto de    ?","","","mv_ch3","C",15 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
AADD(aRegs,{cPerg,"04","Produto ate  ?","","","mv_ch4","C",15 ,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1","",""})
AADD(aRegs,{cPerg,"05","Grupo de?","","","mv_ch5","C",4 ,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM","",""})
AADD(aRegs,{cPerg,"06","Grupo ate ?","","","mv_ch6","C",4 ,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SBM","",""})
AADD(aRegs,{cPerg,"07","Recurso de    ?","","","mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SH1","",""})
AADD(aRegs,{cPerg,"08","Recurso ate  ?","","","mv_ch8","C",6 ,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SH1","",""})
AADD(aRegs,{cPerg,"09","Linha de    ?","","","mv_ch9","C",3,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Linha ate  ?","","","mv_cha","C",3 ,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Operação de  ?","","","mv_chb","C",2,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SG2","",""})
AADD(aRegs,{cPerg,"12","Operação ate  ?","","","mv_chc","C",2 ,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SG2","",""})
AADD(aRegs,{cPerg,"13","Avalia pedido de venda ?","","","mv_chd","N",1 ,0,0,"C","","mv_par13","Sim","","","","","Não","","","","","Todos","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"14","Avalia estoque componentes ?","","","mv_che","N",1 ,0,0,"C","","mv_par14","Sim","","","","","Não","","","","","Todos","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"15","Lista componentes faltantes ?","","","mv_chf","N",1 ,0,0,"C","","mv_par15","Sim","","","","","Não","","","","","","","","","","","","","","","","","","","","",""})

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

dbSelectArea(_sAlias)

Return
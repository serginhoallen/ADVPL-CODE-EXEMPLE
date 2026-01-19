#INCLUDE "IPS500.CH"
#Include "protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS500  ³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Pedidos de Vendas por Vendedor/Produto          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS500(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function IPS500()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbTxt
LOCAL titulo
LOCAL cDesc1 := OemToAnsi(STR0001)	//"Este relatorio ira emitir a relacao de Pedidos por"
LOCAL cDesc2 := OemToAnsi(STR0002)	//"ordem de Vendedor/Produto."
LOCAL cDesc3 := ""
LOCAL CbCont,cabec1,cabec2,wnrel
LOCAL tamanho:="M"
LOCAL limite := 132
LOCAL cString:="SC5"
LOCAL lContinua := .T.
LOCAL aTam    := {}
LOCAL j,nTotGer,nTotQuant,nTotProd,nTotGerVl:=nTotGer1:=nTotVend:=nTotVndVl:=nTotProdQ:=nTotProdVl:=nTotProdv:=0
LOCAL nTam1,nDec1,nTam2,nDec2,nTam3,nDec3

PRIVATE cMascara :=GetMv("MV_MASCGRD")
PRIVATE nTamRef  :=Val(Substr(cMascara,1,2))
PRIVATE aReturn := { STR0003, 1,STR0004, 2, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="IPS500"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :=PADR("MTR610",10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("MTR610",.F.)

Titulo := OemToAnsi(STR0005) + " - " + GetMv("MV_MOEDA"+Str(MV_PAR11,1))		//"Pedidos de Vendas por Vendedor/Produto    "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        	// A partir da data                         ³
//³ mv_par02        	// Ate a data                               ³
//³ mv_par03        	// Vendedor de                              ³
//³ mv_par04 	    	// Vendedor ate                             ³
//³ mv_par05	     	// Produto de                               ³
//³ mv_par06        	// Produto ate                              ³
//³ mv_par07        	// Mascara de Produto                       ³
//³ mv_par08        	// Aglutina pedidos de grade                ³
//³ mv_par09        	// TES Qto Faturamento                      ³
//³ mv_par10        	// TES Qto Estoque                          ³
//³ mv_par11        	// Qual moeda                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="IPS500"            //Nome Default do relatorio em Disco

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo := OemToAnsi(STR0005) + " - "+GetMv("MV_MOEDA"+Str(mv_par11,1))		//"Pedidos de Vendas por Vendedor/Produto    "

RptStatus({|lEnd| IPS500Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS500Imp  ³ Autor ³ Reiner Trennepohl   ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPS500			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IPS500Imp(lEnd,WnRel,cString)
LOCAL CbTxt
LOCAL titulo
LOCAL cDesc1 := OemToAnsi(STR0001)	//"Este relatorio ira emitir a relacao de Pedidos por"
LOCAL cDesc2 := OemToAnsi(STR0002)	//"ordem de Vendedor/Produto."
LOCAL cDesc3 := ""
LOCAL CbCont,cabec1,cabec2
LOCAL tamanho:="M"
LOCAL limite := 132
LOCAL lContinua := .T.
LOCAL aCampos := {}
LOCAL aTam    := {}
LOCAL j,nTotGer,nTotQuant,nTotProd, nI
LOCAL nTotGer1  := 0 
LOCAL nTotGerVl := 0
LOCAL nTotVend  := 0 
LOCAL nTotVndVl := 0
LOCAL nTotProdQ := 0 
LOCAL nTotProdVl:=0
LOCAL nTotProdv := 0
LOCAL nTam1,nDec1,nTam2,nDec2,nTam3,nDec3
LOCAL bVend := { |x| "C5_VEND"+Str(x,1) }
LOCAL nCnt := 0
LOCAL cDupli := If( (MV_PAR09 == 1),"S",If( (MV_PAR09 == 2),"N","SN" ) )
LOCAL cEstoq := If( (MV_PAR10 == 1),"S",If( (MV_PAR10 == 2),"N","SN" ) )
LOCAL cQuant    := ""
LOCAL cEntregue := "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := STR0006	+ " - " + GetMv("MV_MOEDA"+Str(MV_PAR11,1)) //"PEDIDOS DE VENDAS POR VENDEDOR/PRODUTO    "
cabec1 := "CODIGO           DENOMINACAO                                       QUANTIDADE  VOLUME  QUANTIDADE    VOLUME           VALOR"
cabec2 := "PRODUTO                                                    UM  UF    ORIGINAL    ITEM    FATURADA     TOTAL           TOTAL"
//         999999999999999  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX  XX  99.999.999     999  99.999.999 9.999.999  999.999.999,99
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                   10        20        30        40        50        60        70        80        90        100       110       120
nTipo  := IIF(aReturn[4]=1,GetMV("MV_COMP"),GetMv("MV_NORM"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array para arquivo de trabalho                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("C5_VEND1")
AADD(aCampos,{ "VENDEDOR"   ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("A1_EST")
AADD(aCampos,{ "ESTADO"     ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("C6_PRODUTO")
AADD(aCampos,{ "PRODUTO"    ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("C5_EMISSAO")
AADD(aCampos,{ "EMISSAO"    ,"D",aTam[1],aTam[2] } ) 
aTam:=TamSX3("B1_VOLUME")
AADD(aCampos,{ "VOLUME"     ,"N",IIf(aTam[1] > 16,aTam[1],16),IIf(aTam[2] > 2,aTam[2],2) } )
aTam:=TamSX3("C6_VALOR")
AADD(aCampos,{ "VALOR"      ,"N",IIf(aTam[1] > 16,aTam[1],16),IIf(aTam[2] > 2,aTam[2],2) } ) 
aTam:=TamSX3("C6_QTDVEN")
AADD(aCampos,{ "VENDIDO"   ,"N",IIf(aTam[1] > 16,aTam[1],16),IIf(aTam[2] > 2,aTam[2],2) } )
aTam:=TamSX3("C6_QTDENT")
AADD(aCampos,{ "ENTREGUE"   ,"N",IIf(aTam[1] > 16,aTam[1],16),IIf(aTam[2] > 2,aTam[2],2) } )
aTam:=TamSX3("C6_GRADE")
AADD(aCampos,{ "GRADE"      ,"C",aTam[1],aTam[2] } )
AADD(aCampos,{ "MOEDA"      ,"N",1,0 } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq := CriaTrab(aCampos)
Use &cNomArq Alias TRB   NEW

IndRegua("TRB",cNomArq,"VENDEDOR+PRODUTO+ESTADO",,,STR0009)		//"Selecionando Registros..."

dbSelectArea("SC5")
dbSetOrder(2)
dbSeek(xFilial()+DTOS(mv_par01),.T.)

SetRegua(RecCount())		// Total de Elementos da regua

While !Eof() .And. lContinua .And. C5_EMISSAO >= mv_par01 .And. C5_EMISSAO <= mv_par02 .And. C5_FILIAL == xFilial("SC5")
	
	IF AT(C5_TIPO,"DB") != 0
		DbSkip()
		Loop
	EndIf
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se Vendedor devera ser impresso                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:=1 to 5
		IF SC5->&(EVAL(bVend,nI)) >= mv_par03 .And. SC5->&(EVAL(bVend,nI)) <= mv_par04 ;
			.And. !Empty(SC5->&(EVAL(bVend,nI)))
			cCodVen:=SC5->&(EVAL(bVend,nI))
			IPS500Trab(cCodVen,cEstoq,cDupli)
		EndIF
	Next nI
	dbSelectArea("SC5")
	dbSkip()
EndDO

dbSelectArea("TRB")
dbGotop()
nTotGer := 0

While !Eof() .And. lContinua
	
	IF lEnd
		@PROW()+1,001 Psay STR0010		//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	Endif
	
	cVend := VENDEDOR
	dbSelectArea("SA3")
	dbSeek(xFilial()+cVend)
	
	IF li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIF
	
	@li,  0 Psay STR0011+ cVend + "  " + SA3->A3_NOME		//"VENDEDOR : "
	li+=2
	
	dbSelectArea("TRB")
	nTotVend := 0
	nTotVndVl:= 0
	
	While !Eof() .And. lContinua .And. VENDEDOR == cVend
		
		cProduto = TRB->PRODUTO
		nTotprodq := 0
		nTotProdVl:= 0
		nTotProdv := 0
		nCnt      := 0
		While !Eof() .and. lContinua .and. cProduto == TRB->PRODUTO .And. cVend == TRB->VENDEDOR
			
			IF lEnd
				@PROW()+1,001 Psay STR0010	//"CANCELADO PELO OPERADOR"
				lContinua := .F.
				Exit
			Endif
			
			IF li > 55
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				li+=2
			EndIF
			
			dbSelectArea("SB1")
			dbSeek(xFilial()+TRB->PRODUTO)
			
			@li,  0 Psay IIF(TRB->GRADE == "S" .And. MV_PAR08 == 1,Substr(B1_COD,1,nTamRef),B1_COD)
			@li, 17 Psay Subs(B1_DESC,1,30)
			
			dbSelectArea("TRB")
			
			@li, 59 Psay SB1->B1_UM
			@li, 63 Psay ESTADO	            Picture "@!"  
			@li, 67 Psay VENDIDO            Picture "@E 99,999,999" 
			@li, 82 Psay VOLUME             Picture "@E 999"
			@li, 87 Psay ENTREGUE           Picture "@E 99,999,999"     
			@li, 98 Psay (VOLUME*ENTREGUE)  Picture "@E 9,999,999"
			@li,109 Psay VALOR		        Picture "@E 999,999,999.99"
			
			li++
			nTotProdq += ENTREGUE
			nTotProdVl+= VOLUME*ENTREGUE     // Total Volume p/Produto
			nTotProdv += VALOR
			
			nTotVend += VALOR
			nTotVndVl+= VOLUME*ENTREGUE   // total Volume p/Vendedor
			nTotGer1 += VALOR
			nTotGerVl+= VOLUME*ENTREGUE   // Total Geral Volume
			nCnt+=1
			dbSkip()
		Enddo
		IF li > 55
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIF
		If nCnt > 1
			ImpTotPROD(IIF(TRB->GRADE=="S" .And. MV_PAR08 == 1,Substr(cProduto,1,nTamRef),cProduto),nTotProdq,nTotProdVl,nTotprodv)
		Endif
	EndDO
	
	IF li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIF
	
	ImpTotVend(nTotVend,nTotVndVl)
	
EndDO

If !Empty( nTotGer1 ) 
	IF li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIF
	li++
	@li,   0 Psay STR0012	//"T O T A L  G E R A L : "
	@li,  96 Psay nTotGerVl Picture "@E 999,999,999"
	@li, 109 Psay nTotGer1  Picture "@E 999,999,999.99"
EndIF

dbSelectArea("TRB")
If Reccount() > 0
	roda(cbcont,cbtxt,"M")
Endif
dbCloseArea()
FERASE(cNomArq+GetDBExtension())		    //arquivo de trabalho
FERASE(cNomArq+OrdBagExt())    //indice gerado

dbSelectArea("SC5")
dbClearFilter()
dbSetOrder(1)

If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS500TRAB³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Novo Registro no arquivo de trabalho                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS500(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßß
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FuncTion IPS500TRAB(cCodVen,cEstoq,cDupli)

Local	cProdRef := ""
Local	nTotQtd  := 0
Local	nTotEnt  := 0
Local	nTotVal  := 0
Local	nReg     := 0

dbSelectArea("SA1")       
Dbsetorder(1)
dbSeek(xFilial()+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

dbSelectArea("SC6")
Dbsetorder(1)
dbSeek(xFilial()+SC5->C5_NUM,.F.)

While !Eof() .And. C6_FILIAL+C6_NUM == xFilial()+SC5->C5_NUM
	     
	IF C6_PRODUTO < mv_par05 .Or. C6_PRODUTO > mv_par06 .Or. C6_QTDENT = 0
		dbSkip()
		Loop
	EndIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Avalia TES a Ser Impresso                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !AvalTes(C6_TES,cEstoq,cDupli)
		dbSkip()
		Loop
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o produto conforme a mascara         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:=ValidMasc(SC6->C6_PRODUTO,MV_PAR07)
	If !lRet
		dbSkip()
		Loop
	Endif
	
	IF SC6->C6_GRADE == "S" .And. MV_PAR08 == 1
		cProdRef := Substr(SC6->C6_PRODUTO,1,nTamRef)
		nTotQtd  := 0
		nTotEnt  := 0
		nTotVal  := 0
		nReg     := 0
		While !Eof() .And. xFilial() == C6_FILIAL .And. cProdRef == Substr(SC6->C6_PRODUTO,1,nTamRef) .And.;
			SC6->C6_NUM == SC5->C5_NUM
			nReg:=Recno()
			IF C6_PRODUTO < mv_par05 .Or. C6_PRODUTO > mv_par06
				dbSkip()
				Loop
			EndIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida o produto conforme a mascara         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet:=ValidMasc(SC6->C6_PRODUTO,MV_PAR07)
			If !lRet
				dbSkip()
				Loop
			Endif
			nTotVal += xMoeda(SC6->C6_VALOR,SC5->C5_MOEDA,mv_par11,SC5->C5_EMISSAO)
			nTotQtd += SC6->C6_QTDVEN
			nTotEnt += SC6->C6_QTDENT
			dbSkip()
			loop
		End
		If nReg > 0
			dbGoto(nReg)
			nReg:=0
		Endif
	Endif
	
	dbSelectArea("SB1")
	dbSeek(xFilial()+SC6->C6_PRODUTO)
	
	dbSelectArea("TRB")
	dbSeek(cCodVen+SC6->C6_PRODUTO+SA1->A1_EST)
	
	IF !Found()
		RecLock("TRB",.t.)
		REPLACE VENDEDOR   With cCodVen
		REPLACE ESTADO     With SA1->A1_EST
		REPLACE PRODUTO    With SC6->C6_PRODUTO 
		REPLACE VOLUME     With SB1->B1_VOLUME
	Else
		RecLock("TRB",.f.)
	EndIF
	REPLACE VENDIDO    With  VENDIDO    +IIF(SC6->C6_GRADE=="S" .And. MV_PAR08 == 1,nTotQtd,SC6->C6_QTDVEN)
	REPLACE VALOR	   With  VALOR      +IIF(SC6->C6_GRADE=="S" .And. MV_PAR08 == 1,nTotVal,xMoeda(SC6->C6_VALOR,SC5->C5_MOEDA,mv_par11,SC5->C5_EMISSAO))
	REPLACE ENTREGUE   With  ENTREGUE   +IIF(SC6->C6_GRADE=="S" .And. MV_PAR08 == 1,nTotEnt,SC6->C6_QTDENT)
	REPLACE GRADE      With  SC6->C6_GRADE
	REPLACE MOEDA      With  SC5->C5_MOEDA
	MsUnlock()
	dbSelectArea("SC6")
	dbSkip()
	
EndDO
dbSelectArea("SC5")

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IMPTOTVEND³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao totalizacao do vendedor                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS500(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION IMPTOTVEND(nTotVend,nTotVndVl)
li++
@li,  0 Psay STR0013	+ cVend		//"TOTAL VENDEDOR ---> "
@li,  97 Psay nTotVndVl Picture "@E 99,999,999"
@li, 109 Psay nTotVend	Picture "@E 999,999,999.99"
li:=80
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IMPTOTPROD³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total do produto                                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION IMPTOTPROD(cProd,nQtE,nQtV,nVal)

@li,  0 Psay STR0014 + cProd		//"TOTAL PRODUTO  ---> " 
@li, 87 Psay nQtE           Picture "@E 9,999,999.99"
@li, 97 Psay nQtV           Picture "@E 99,999,999"
@li,109 Psay nVal           Picture "@E 999,999,999.99"
li+=2
dbSelectArea("TRB")
Return .T.


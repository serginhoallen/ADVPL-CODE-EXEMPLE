#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"    
#INCLUDE "LOJR210.CH"

#DEFINE NSALTO		50		// Distancia entre linhas do relatorio
#DEFINE MARGESQ		0030	// Margem esquerda do relatorio
#DEFINE MARGDIR		2300	// Margem direita do relatorio
#DEFINE CENTRO		1150	// Centro do relatorio (MARGDIR/2)

#DEFINE PITEM	70  		// Posicao do campo Item
#DEFINE PCODI	220			// Posicao do campo Codigo
#DEFINE PDESC	610			// Posicao do campo Descricao
#DEFINE PQUAN	1295 		// Posicao do campo Quantidade
#DEFINE PUNMD	1480		// Posicao do campo Unidade de Medida
#DEFINE PVUNI	1600		// Posicao do campo Valor Unitario
#DEFINE PVDSC	1850		// Posicao do campo Valor do desconto
#DEFINE PVTOT	2090		// Posicao do campo Valor total do item
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LojR210   ºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Documento Auxiliar de Venda (DAV) a partir do  º±±
±±º          ³orcamento salvo no SIGALOJA.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LojR210()

Local aArea		:= GetArea()			// Armazena o posicionamento atual
Local aAreaSA1	:= SA1->(GetArea())	// Armazena o posicionamento do SA1
Local lRet		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Não permite Reimpressao de DAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SL1->L1_COODAV)                                                                                  
	lRet := .F.
	Alert(STR0022)//"Conforme previsto no ATO COTEPE/ICMS 14, DE 16 DE MARÇO DE 2011, é vedada a reimpressão do DAV"  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Não permite DAV de conta fechada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. !Empty(SL1->L1_NUMCFIS)
	lRet := .F.
	Alert(STR0023) //"Já foi emitido Cupom Fiscal para essa conta, é vedada a impressão do DAV"
EndIf
            
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no arquivo de Clientes							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SA1" )
	DbSetOrder( 1 )
	DbSeek( xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA )
	
	If SuperGetMv("MV_LJDAVECF",,.F.) .OR. LjAnalisaLeg(55)[1]
		//Não emite DAV por ECF quando venda já finalizada, devido a atualização de COO realizada na impressão
	    If Empty(SL1->L1_NUMCFIS)
			Processa({|| ImpRelECF() },STR0001) //"Imprimindo DAV"
		EndIf
	Else 
		Processa({|| ImpRel() },STR0001) //"Imprimindo DAV"	
	EndIf
	
	RestArea(aAreaSA1)
	RestArea(aArea)
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpRel    ºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio DAV                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpRel()

Local oFontNor  	:= NIL								// Fonte normal para impressao do relatorio
Local oFontNeg  	:= NIL								// Fonte em negrito para destaque de mensagem
Local oPrint		:= Nil								// Objeto de impressao
Local nLin			:= 100000 							// Posicao da linha inicial
Local nPag			:= 0 								// Quantidade de paginas impressas
Local cPictQuant	:= PesqPict("SL2","L2_QUANT")		// Picture da quantidade
Local cPictVrTot	:= PesqPict("SL2","L2_VLRITEM")		// Picture do valor do item
Local nTotal		:= 0								// Acumulador do total
Local nDesconto		:= 0								// Acumulador de descontos sobre os itens
Local cCodProDav	:= ""								// Formata codigo
Local nDescNf		:= 0								// Desconto sobre o documento
Static NMAX			:= 0								// Numero maximo de linhas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as fontes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE Font oFontNor	Name 'Courier New'	Size 0, 10 Of oPrint
DEFINE Font oFontNeg	Name 'Courier New'	Size 0, 12 Of oPrint Bold

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint := TMSPrinter():New( STR0002 ) //"Documento Auxiliar de Venda - DAV"

oPrint:Setup()
oPrint:SetPortrait()
oPrint:SetFont( oFontNor )

//Define maximo de linhas para a impressao configurada
NMAX := oPrint:nVertRes()-50

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao dos itens orcados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO     
DbSeek(xFilial("SL2")+SL1->L1_NUM)

While !SL2->(Eof()) .AND. (SL2->(L2_FILIAL+L2_NUM) == xFilial("SL2")+SL1->L1_NUM)
	
	//Verifica se deve inserir uma quebra
	If nLin > NMAX
		Cabec(	@oPrint,@oFontNor,@oFontNeg,@nLin,;
				@nPag)
	EndIf

	cCodProDav := SubStr(SL2->L2_PRODUTO,1,15)
	
	oPrint:Say(nLin,PITEM,SL2->L2_ITEM   	   	  			   		,oFontNor)
	oPrint:Say(nLin,PCODI,cCodProDav								,oFontNor)
	oPrint:Say(nLin,PDESC,SL2->L2_DESCRI 		   					,oFontNor)
	oPrint:Say(nLin,PQUAN,Transform(SL2->L2_QUANT,cPictQuant)		,oFontNor)
	oPrint:Say(nLin,PUNMD,SL2->L2_UM				  		   		,oFontNor)
	oPrint:Say(nLin,PVUNI,Transform(SL2->L2_PRCTAB ,cPictVrTot)	,oFontNor)
	oPrint:Say(nLin,PVDSC,Transform(SL2->L2_VALDESC,cPictVrTot)	,oFontNor)
	oPrint:Say(nLin,PVTOT,Transform(SL2->L2_VLRITEM,cPictVrTot)	,oFontNor)
	
	//Incrementa acumuladores
	nTotal 		+= SL2->L2_VLRITEM
	nDesconto	+= SL2->L2_VALDESC

	nLin += NSALTO
	SL2->(DbSkip())

End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel com o desconto do documento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDescNF := SL1->L1_DESCONT
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do rodape com totalizadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RdpFim(	@oPrint	, @oFontNor , @oFontNeg	, @nLin,;
		@nPag	, nTotal	, nDesconto	, nDescNf	)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:EndPage()
oPrint:End()
oPrint:Preview()

Return Nil           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cabec     ºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o cabecalho do relatorio de DAV                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto de impressao                                 º±±
±±º          ³ExpO2 - Objeto da fonte normal                              º±±
±±º          ³ExpO3 - Objeto da fonte negrito                             º±±
±±º          ³ExpN4 - Numero da linha corrente                            º±±
±±º          ³ExpN5 - Quantidade de paginas atual                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cabec(	oPrint,oFontNor,oFontNeg,nLin,;
						nPag) 

Local nCol		:= 0
Local cTexto	:= ""

If nPag > 0
	oPrint:EndPage() 		//Encerra a pagina atual
EndIf

oPrint:StartPage()
nPag++

//Titulo
oPrint:Box(075,MARGESQ,175,MARGDIR)   
cTexto := STR0003 //"DOCUMENTO AUXILIAR DE VENDA - ORCAMENTO"
nCol := Centraliza(cTexto,.F.)
oPrint:Say(100,nCol,cTexto,oFontNor)

//Mensagem em destaque
oPrint:Box(175,MARGESQ,350,MARGDIR)
cTexto := STR0004 //"NÃO É DOCUMENTO FISCAL - NÃO É VALIDO COMO RECIBO E COMO GARANTIA DE MERCADORIA"
nCol := Centraliza(cTexto,.T.)
oPrint:Say(200,nCol,cTexto,oFontNeg)
cTexto := "-" + STR0005 //" NÃO COMPROVA PAGAMENTO"
nCol := Centraliza(cTexto,.T.)
oPrint:Say(275,nCol,cTexto,oFontNeg)

//Identificacao do Estabelecimento
oPrint:Box(350,MARGESQ,450,MARGDIR)
cTexto := STR0006 //"Identificacao do Estabelecimento Emitente"
nCol := Centraliza(cTexto,.F.)
oPrint:Say(375,nCol,cTexto,oFontNor)

//Denominacao do cliente
oPrint:Box(450,MARGESQ,550,MARGDIR)
cTexto := STR0007 + SM0->M0_NOMECOM //"Denominação: "
oPrint:Say(475,100,cTexto,oFontNor)
cTexto := "CNPJ: " + Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")
nCol := (MARGDIR - RetTam(cTexto,.T.))
oPrint:Say(475,nCol,cTexto,oFontNor)

//Identificacao do destinatario
oPrint:Box(550,MARGESQ,650,MARGDIR)   
cTexto := STR0008 //"Identificacao do Destinatário"
//nCol := Centraliza(cTexto,.F.)
oPrint:Say(575,100,cTexto,oFontNor)

//Dados do destinatario
oPrint:Box(650,MARGESQ,825,MARGDIR)
cTexto := STR0009 + SL1->L1_CLIENTE + " - " + SA1->A1_NOME //"Nome: "
oPrint:Say(675,100,cTexto,oFontNor)
cTexto := STR0010 + Transform(SA1->A1_CGC,Iif(RetPessoa(SA1->A1_CGC) == "F","@R 999.999.999-99","@R 99.999.999/9999-99")) //"CNPJ/CPF: "
//oPrint:Say(750,100,cTexto,oFontNor)
nCol := ((MARGDIR - RetTam(cTexto,.T.)) + 100)
oPrint:Say(675,nCol,cTexto,oFontNor)


//Informaão do orçamento
oPrint:Box(825,MARGESQ,925,MARGDIR)
cTexto := STR0011 + StrZero(Val(SL1->L1_NUMORC),10) //"Nº do Documento: "
oPrint:Say(850,100,cTexto,oFontNor)
cTexto := STR0012 + "___________________ " //"Nº do Documento Fiscal: 
nCol := (MARGDIR - RetTam(cTexto,.F.))
oPrint:Say(850,nCol,cTexto,oFontNor)

oPrint:Say(950,PITEM,STR0013	,oFontNor) //"Item"
oPrint:Say(950,PCODI,STR0014	,oFontNor) //"Código"
oPrint:Say(950,PDESC,STR0015	,oFontNor) //"Descrição"
oPrint:Say(950,PQUAN,STR0016	,oFontNor) //"Quant."
oPrint:Say(950,PUNMD,STR0017	,oFontNor) //"U.M."
oPrint:Say(950,PVUNI,STR0018	,oFontNor) //"Vlr.Unit."
oPrint:Say(950,PVDSC,STR0019	,oFontNor) //"Vlr.Desc."
oPrint:Say(950,PVTOT,STR0020	,oFontNor) //"Vlr.Total"

nLin := 950 + NSALTO

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RdpFim    ºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o rodape do relatorio de DAV                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto de impressao                                 º±±
±±º          ³ExpO2 - Objeto da fonte normal                              º±±
±±º          ³ExpO3 - Objeto da fonte negrito                             º±±
±±º          ³ExpN4 - Numero da linha corrente                            º±±
±±º          ³ExpN5 - Quantidade de paginas atual                         º±±
±±º          ³ExpN6 - Totalizador da venda                                º±±
±±º          ³ExpN7 - Totalizador de descontos concedidos                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RdpFim(	oPrint	, oFontNor	, oFontNeg	, nLin,;
						nPag	, nTotal	, nDesconto	, nDescNf)

Local nCol 		:= 0
Local cTexto	:= 0 
Local cPictTot	:= PesqPict("SL1","L1_VLRTOT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o rodape ira caber na pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nLin + 325) >= NMAX
	Cabec(	@oPrint,@oFontNor,@oFontNeg,@nLin,;
			@nPag	) 
EndIf

oPrint:Box(nLin,MARGESQ,nLin+225,MARGDIR)

cTexto:= "T O T A L " + Replicate(".",(88 - Len(AllTrim(Transform(nTotal,cPictTot)))))
oPrint:Say(nLin+25,100,cTexto,oFontNor)
cTexto := AllTrim(Transform(nTotal,cPictTot))
nCol := (MARGDIR - RetTam(cTexto,.T.))
oPrint:Say(nLin+25,nCol,cTexto,oFontNor)

cTexto := "D E S C O N T O " + Replicate(".",(83 - Len(AllTrim(Transform(nDescNf,cPictTot)))))
oPrint:Say(nLin+75,100,cTexto,oFontNor)
cTexto := AllTrim(Transform(nDescNf,cPictTot))
nCol := (MARGDIR - RetTam(cTexto,.T.))
oPrint:Say(nLin+75,nCol,cTexto,oFontNor)

cTexto := "L I Q U I D O " + Replicate(".",(84 - Len(AllTrim(Transform((nTotal-nDescNf),cPictTot)))))
oPrint:Say(nLin+125,100,cTexto,oFontNor)
cTexto := AllTrim(Transform((nTotal-nDescNf),cPictTot))
nCol := (MARGDIR - RetTam(cTexto,.T.))
oPrint:Say(nLin+125,nCol,cTexto,oFontNor)

oPrint:Box(nLin+225,MARGESQ,nLin+325,MARGDIR)
cTexto := STR0021 //"É vedada a autenticação deste documento"
nCol := Centraliza(cTexto,.F.)
oPrint:Say(nLin+250,nCol,cTexto,oFontNor)

nLin += 325 + NSALTO

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CentralizaºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para calculo da posicao inicial de impressao de uma  º±±
±±º          ³string, a partir de seu tamanho e fonte.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Texto a ser impresso                                º±±
±±º          ³ExpL2 - Indica se o texto sera impresso em negrito          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Centraliza(cTexto,lNegrito)
Return (CENTRO - (RetTam(cTexto,lNegrito)/2))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetTam    ºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para calculo da posicao inicial de impressao de uma  º±±
±±º          ³string, a partir de seu tamanho e fonte.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Texto a ser impresso                                º±±
±±º          ³ExpL2 - Indica se o texto sera impresso em negrito          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetTam(cTexto,lNegrito)
Local nTamCarac := Iif(lNegrito,26,22)
Return (Len(cTexto)*nTamCarac)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpRelECF ºAutor  ³Vendas CRM          º Data ³  03/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio DAV via ECF(Relatorio Gerencial)     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpRelECF()

Local cTexto 	:= ""								// Texto de impressao
Local cLinha    := ""								// Conteudo da Linha
Local cEOL      := Chr(13) + Chr(10)				// Caracter de controle para pular linha
Local cPictQuant	:= PesqPict("SL2","L2_QUANT")		// Picture da quantidade
Local cPictVrTot	:= PesqPict("SL2","L2_VLRITEM")		// Picture do valor do item
Local cPictTot		:= PesqPict("SL1","L1_VLRTOT")		// Picture do valor total
Local nTotal		:= 0								// Acumulador do total
Local nDesconto		:= 0								// Acumulador de descontos
Local nDescNf		:= 0								// Desconto sobre o documento
Local cDoc			:= Space(TamSx3("L1_DOC")[1])		// Numero do COO utilizado na impressão da DAV por ECF
Local cImpressora	:= LJGetStation("IMPFISC")
Local cPorta		:= LJGetStation("PORTIF")
Local lRet			:= .T.
Local lAbriuECF		:= .F.								// Sinaliza se abriu a comunicação com o ECF para finalizar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre comunicacao com o ECF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nHdlECF == -1
	cImpressora	:= LJGetStation("IMPFISC")
	cPorta		:= LJGetStation("PORTIF")
	
	If cImpressora == "BEMATECH MP20FI"
		cImpressora := "BEMATECH MP20FI II" 
	EndIf

	LjMsgRun( STR0024,, { || nHdlECF := IFAbrir( cImpressora,cPorta ) } )  //"Aguarde. Abrindo a Impressora Fiscal..."
		               
	//Verifica se estabeleceu conexão com o ECF
	If nHdlECF == -1
		lRet 		:= .F.
	Else
		lAbriuECF	:= .T.
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao dos itens orcados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	DbSelectArea("SL2")
	DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO     
	DbSeek(xFilial("SL2")+SL1->L1_NUM)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao do Cabecalho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//Titulo
	cLinha := STR0003 //"DOCUMENTO AUXILIAR DE VENDA - ORCAMENTO"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cTexto += " " + cEOL //Pula linha
	//Mensagem em destaque
	cLinha := STR0004  //"NÃO É DOCUMENTO FISCAL - NÃO É VALIDO COMO RECIBO E COMO GARANTIA DE MERCADORIA"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := "-" + STR0005  //" NÃO COMPROVA PAGAMENTO"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cTexto += " " + cEOL //Pula linha
	//Identificacao do Estabelecimento
	cLinha := STR0006 //"Identificacao do Estabelecimento Emitente"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	//Denominacao do cliente
	cLinha := STR0007 + SM0->M0_NOMECOM //"Denominação: "
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := "CNPJ: " + Transform(SM0->M0_CGC,"@R 99.999.999/9999-99")
	cTexto += RemoveAcento(cLinha) + cEOL
	
	/////////////////////////
	//Identificacao do destinatario
	cLinha := STR0008 //"Identificacao do Destinatário"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	//Dados do destinatario
	cLinha := STR0009 + SL1->L1_CLIENTE + " - " + SA1->A1_NOME //"Nome: "
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := STR0010 + Transform(SA1->A1_CGC,Iif(RetPessoa(SA1->A1_CGC) == "F","@R 999.999.999-99","@R 99.999.999/9999-99")) //"CNPJ/CPF: "
	cTexto += RemoveAcento(cLinha) + cEOL
	
	//Informaão do orçamento
	cLinha := STR0011 + StrZero(Val(SL1->L1_NUMORC),10) + "  " //"Nº do Documento: "
	cTexto += RemoveAcento(cLinha) + cEOL   
	
	cLinha := STR0012 //"Nº do Documento Fiscal: 
	cTexto += RemoveAcento(cLinha) + "______________" + cEOL
	          
	//Cabecalhos dos itens
	cLinha := Upper(RemoveAcento(STR0013)) + " " + Upper(RemoveAcento(STR0014)) + "      " + Upper(RemoveAcento(STR0015)) // Item Código      Descricao
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := "QTDE." + "  " + "UN." + "    " + "VL.UNIT." + "    " + "VL.DESC." + "     " + "VL.TOTAL" //QTD. UN. Vlr.Unit. Vlr.Desc.  Vlr.Total        
	cTexto += RemoveAcento(cLinha) + cEOL
	
	//cTexto += "01234567890123456789012345678901234567" 
	 
	While !SL2->(Eof()) .AND. (SL2->(L2_FILIAL+L2_NUM) == xFilial("SL2")+SL1->L1_NUM)
	    //ITEM CODIGO DECRICAO
		cLinha := SubStr(SL2->L2_ITEM + SPACE(5),1,5)
		cLinha += SubStr(SL2->L2_PRODUTO + SPACE(12),1,12)   
		cLinha += SubStr(SL2->L2_DESCRI,1,20)
		cTexto += RemoveAcento(cLinha) + cEOL
		
		cLinha := Transform(SL2->L2_QUANT,		cPictQuant)
		cLinha += " " + SL2->L2_UM + SPACE(4)
		cLinha += Transform(SL2->L2_PRCTAB,		cPictVrTot)
		cLinha += Transform(SL2->L2_VALDESC, 	cPictVrTot) + SPACE(5)
		cLinha += Transform(SL2->L2_VLRITEM	,	cPictVrTot)
	
		cTexto += RemoveAcento(cLinha) + cEOL		
		
		//Incrementa acumuladores
		nTotal 		+= SL2->L2_VLRITEM
		nDesconto	+= SL2->L2_VALDESC
	
		SL2->(DbSkip())
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Variavel com o desconto do documento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDescNf := SL1->L1_DESCONT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao do rodape com totalizadores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLinha := "Total...:" + Transform(nTotal,cPictTot)
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := "Desconto:" + Transform(nDescNf,cPictTot) 
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := "Liquido.:" + Transform((nTotal - nDescNf),cPictTot)
	cTexto += RemoveAcento(cLinha) + cEOL
	
	cLinha := STR0021 //"É vedada a autenticação deste documento"
	cTexto += RemoveAcento(cLinha) + cEOL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IFRelGer( nHdlECF, cTexto, 1 )
	               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza L1_COODAV conforme previsto na Legislação do PAF-ECF ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("LjxCooDav") 
		IfPegCupom( nHdlECF, @cDoc ) 
		                   
		//Quando PDVPAF, DAV é gerado na retaguarda, atualiza L1_COODAV também na retaguarda
		If !Empty(SL1->L1_NUMORIG) .AND. FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2] 
			FR271CMyCall( "LjxCooDav", { "SL1"}, SL1->L1_NUMORIG, cDoc )
		EndIf
		
		//Atualiza L1_COODAV para evitar reimpressão
		LjxCooDav(SL1->L1_NUM, cDoc)
	EndIf
	        
	//Se abriu comunicacao com ECF no momento da impressao da DAV, finaliza a comunicacao apos impressao
	If lAbriuECF
		LjMsgRun( STR0025,, { || IFFechar( nHdlECF, cPorta ) } )  //"Aguarde. Fechando a Impressora Fiscal..."
	EndIf
	
EndIf
	
Return Nil           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpRelECF ºAutor  ³Vendas CRM          º Data ³  03/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Remove acentos/caracteres especiais nao suportados pelo ECF º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJR210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
              

Static Function RemoveAcento(cString)
Local nX        := 0 
Local nY        := 0 
Local cSubStr   := ""
Local cRetorno  := ""

Local cStrEsp	:= "ÁÃÂÀáàâãÓÕÔóôõÇçÉÊéêº"  
Local cStrEqu   := "AAAAaaaaOOOoooCcEEeer" //char equivalente ao char especial

For nX:= 1 To Len(cString)
	cSubStr := SubStr(cString,nX,1)
	nY := At(cSubStr,cStrEsp)
	If nY > 0 
		cSubStr := SubStr(cStrEqu,nY,1)
	EndIf
    
	cRetorno += cSubStr
Next nX

Return cRetorno
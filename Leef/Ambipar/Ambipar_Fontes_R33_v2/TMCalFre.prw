#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMCALFRE  ºAutor  ³ Experfite          º Data ³  16/Mai/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE para calculo da Taxa do Dolar nos Componentes           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Getel Transportes                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TMCalFre()
Local aAreas	:= {} //-- Não inicializo antes de ser necessário, em virtude da performance do cálculo

Local aFret		:= aClone(PARAMIXB[1]) // Vetor contendo os Componentes Calculados pelo Sistema
Local aRet		:= {} 			      // Vetor contendo os Componentes Recalculados no PE

Local cTabFre	:= PARAMIXB[24]        // Tabela de Frete
Local cTipTab	:= PARAMIXB[25]        // Tipo da Tabela de Frete

Local aNfCTRC  := ParamIXB[28]        // Notas Fiscais do CT-e

Local nTxDolar := RecMoeda(dDataBase,2)

//-- Formato do vetor aFret
//-- aFret[01] = Descricao do componente
//-- aFret[02] = Valor do componente
//-- aFret[03] = Codigo do componente
//-- aFret[04] = Item SD2. Atualizado pelas funcoes que geram o SD2
//-- aFret[05] = Na cotacao eh gravado o valor do imposto do componente
//-- aFret[06] = Total do componente ( valor + imposto )
//-- aFret[07] = Codigo da regiao origem
//-- aFret[08] = Codigo da regiao destino
//-- aFret[09] = Tabela de Frete
//-- aFret[10] = Tipo da Tabela de Frete
//-- aFret[11] = Sequencia da Tabela de Frete
//-- aFret[12] = Forca a linha totalizadora para a ultima linha
//-- aFret[13] = Desconto dado ao valor do componente
//-- aFret[14] = Acrescimo dado ao valor do componente

//-- Formato do vetor aNfCTRC
//-- [01] = Numero da nota fiscal do cliente
//-- [02] = Serie da nota fiscal do cliente
//-- [03] = Cliente remetente
//-- [04] = Loja do cliente remetente
//-- [05] = Volume
//-- [06] = Valor da mercadoria
//-- [07] = Peso real
//-- [08] = Peso cubado
//-- [09] = Metro cubico
//-- [10] = Base de seguro
//-- [11] = Numero do contrato
//-- [12] = Tipo de servico
//-- [13] = Tipo de transporte
//-- [14] = Codigo da regiao de origem
//-- [15] = Codigo da regiao de destino						P/ 1o percurso
//-- [16] = Codigo do servico
//-- [17] = Cliente agrupamento
//-- [18] = Loja do cliente agrupamento
//-- [19] = Cliente destinatario
//-- [20] = Loja do cliente destinatario
//-- [21] = Cliente devedor
//-- [22] = Loja do cliente devedor
//-- [23] = Codigo do produto
//-- [24] = Numero da cotacao
//-- [25] = Qtde de notas fiscais por conhecimento			P/ 1o percurso
//-- [26] = Peso maximo por conhecimento					P/ 1o percurso
//-- [27] = Quantidade de unitizadores
//-- [28] = Valor do frete despachante
//-- [29] = Filial despachante
//-- [30] = CTRC despachante
//-- [31] = Considera ou nao as quebras por numero de notas fiscais por CTRC e peso maximo por CTRC	p/ 1o percurso
//-- [32] = Numero da solicitacao de coleta
//-- [33] = Tipo nfc
//-- [34] = Peso Informado (0=Nao; 1=Sim)
//-- [35] = Condicao de Pagamento	
//-- [36] = Sequencia de Endereco  Destinatario
//-- [37] = Sequencia de Inscricao Devedor
//-- [38] = Peso Liquido
//-- [39] = Moeda
//-- [40] = Desconsidera TDA (1-Coleta, 2-Entrega ou 3-Ambas)
//-- [41] = Devedor      Paga TDA
//-- [42] = Rementente   Paga TDA
//-- [43] = Destinatario Paga TDA
//-- [44] = Sequencia de Inscricao Destinatario
//-- [45] = Regiao de Calculo
//-- [46] = Taxa por CTRC ?
//-- [47] = Indice do array aLote
   
//-- Converte Componentes em Dólar
If DVE->(FieldPos("DVE_DOLAR")) > 0 

	//-- Salva areas 
	aAreas	:= {DTC->(GetArea()),DVE->(GetArea()),GetArea()}
	                                                  
	//-- Busca taxa nas Nf's do Cliente
	If ValType(aNfCTRC) == "A" .And. !Empty(aNfCTRC)
		DTC->(DbSetOrder(5)) //-- DTC_FILIAL+DTC_CLIREM+DTC_LOJREM+DTC_NUMNFC+DTC_SERNFC
		aEval(aNfCTRC, {|x| IIf( DTC->(MsSeek(xFilial("DTC")+x[3]+x[4]+x[1]+x[2])),;
											nTxDolar := IIf(!Empty(DTC->DTC_TXMOED),DTC->DTC_TXMOED,nTxDolar),;
											Nil ) })
	EndIf
	
	//-- Aplica taxa encontrada nos componentes indicados como Dólar
	DVE->(DbSetOrder(2)) //-- DVE_FILIAL+DVE_CODPAS+DVE_TABFRE+DVE_TIPTAB
	aEval(aFret,{ |x| Iif( DVE->(MsSeek(xFilial("DVE")+x[03]+cTabFre+cTipTab)) .And. DVE->DVE_DOLAR == "1",;
									aAdd( aRet,{x[03],x[02] * nTxDolar}),;
									Nil)})
	

	//-- Restaura areas	
	aEval(aAreas, {|xArea| RestArea( xArea ) } )
EndIf

Return aRet
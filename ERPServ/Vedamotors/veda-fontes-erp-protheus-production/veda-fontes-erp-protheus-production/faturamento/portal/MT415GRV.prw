#INCLUDE "PROTHEUS.CH"

User Function M415GRV()
  
	if inclui .OR. altera
  		
		U_FSUBTO(SCK->CK_NUM)
	endif

Return

User Function FSUBTO(nOrcam)
    
	nVSub := TESIMP(nOrcam)  
	
	grvICM(nVSub)
	
Return  

User Function TESTEXX()

rpcsetenv("01","01","","","","",{"SCJ","SCK"})

ALERT(TESIMP("037090"))

Return()

Static Function grvICM(nVlLoc)

	Reclock("SCJ", .F.)
	SCJ->CJ_ICMRET := nVlLoc
	MsUnlock()
	
Return  

User Function OBSTSTO()
       
	RPCSetEnv("01","01","","","","",{"SCJ","SCK"})  
	
	U_FSUBTO("053741")

Return  

Static Function TESIMP(nOrcam)

aArea		:= GetArea()
aAreaSA1	:= SA1->(GetArea())         
nRecOri   	:= 0
nItem     	:= 0 

dbSelectArea("SCJ")
dbSetOrder(1)
dbSeek(xFilial("SCJ")+nOrcam)
                             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a funcao fiscal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisSave()
MaFisEnd()
MaFisIni(Iif(Empty(SCJ->CJ_CLIENT),SCJ->CJ_CLIENTE,SCJ->CJ_CLIENT),;// 1-Codigo Cliente/Fornecedor
	SCJ->CJ_LOJA,;		// 2-Loja do Cliente/Fornecedor
	"C",;				// C:Cliente
	"N",;				// 4-Tipo da NF - Normal
	Posicione ("SA1", 1,xFilial("SA1") + Iif(Empty(SCJ->CJ_CLIENT),SCJ->CJ_CLIENTE,SCJ->CJ_CLIENT)+ SCJ->CJ_LOJA, "A1_TIPO"),;	// 5-Tipo do Cliente/Fornecedor
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	"MATA461")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrega os itens para a funcao fiscal         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SCK")
dbSetOrder(1)
dbSeek(xFilial("SCK")+nOrcam)

While SCK->(!EOF()) .AND. SCK->CK_NUM = nOrcam
	nQtdPeso := 0
	nItem++
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona Registros                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cProduto  := SCK->CK_PRODUTO 
	nPQtdVen  := SCK->CK_QTDVEN 
	nPIdentB6 := ""  
	nPNfOri   := ""
	nPSerOri  := ""
	nPItemOri := ""
	nPLocal   := SCK->CK_LOCAL
	nPTES     := SCK->CK_TES              
	nPTotal   := SCK->CK_VALOR
	nPPrUnit  := SCK->CK_PRUNIT
	nPValDesc := SCK->CK_VALDESC
	nPDtEntr  := SCK->CK_ENTREG 
	nPPrcVen  := SCK->CK_PRCVEN
	
	MatGrdPrRf(@cProduto)
	
    if !Empty(nPIdentB6)
		SD1->(dbSetOrder(4))
		If SD1->(MSSeek(xFilial("SD1")+nPIdentB6))
			nRecOri := SD1->(Recno())
		EndIf
  	ElseIf !Empty(nPNfOri) .And. !Empty(nPItemOri)
		SD1->(dbSetOrder(1))
		If SD1->(MSSeek(xFilial("SD1")+nPNfOri+nPSerOri+SCK->CK_CLIENTE+SCK->CK_LOJACLI+cProduto+nPItemOri))
			nRecOri := SD1->(Recno())
		EndIf
	EndIf
	SB2->(dbSetOrder(1))
    SB2->(MsSeek(xFilial("SB2")+SB1->B1_COD+nPLocal))
    SF4->(dbSetOrder(1))
    SF4->(MsSeek(xFilial("SF4")+nPTES))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o preco de lista                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValMerc  := nPTotal
	nPrcLista := nPPrUnit
	If ( nPrcLista == 0 )
		nPrcLista := NoRound(nValMerc/nPQtdVen,TamSX3("CK_PRUNIT")[2])
	EndIf
	nAcresFin := 0 // A410Arred(nPPrcVen*SCK->CK_ACRSFIN/100,"D2_PRCVEN")
	nValMerc  += A410Arred(nPQtdVen*nAcresFin,"D2_TOTAL")
	nDesconto := a410Arred(nPrcLista*nPQtdVen,"D2_DESCON")-nValMerc
	nDesconto := IIf(nDesconto==0,nPValDesc,nDesconto)
	nDesconto := Max(0,nDesconto)
	nPrcLista += nAcresFin
	nValMerc  += nDesconto
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a data de entrega para as duplicatas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataCnd  := SCJ->CJ_EMISSAO
	If ( dDataCnd > nPDtEntr .And. !Empty(nPDtEntr) )
		dDataCnd := nPDtEntr
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Agrega os itens para a funcao fiscal         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisAdd(cProduto,;   	// 1-Codigo do Produto ( Obrigatorio )
		nPTES,;	   	// 2-Codigo do TES ( Opcional )
		nPQtdVen,;  	// 3-Quantidade ( Obrigatorio )
		nPrcLista,;		  	// 4-Preco Unitario ( Obrigatorio )
		nDesconto,; 	// 5-Valor do Desconto ( Opcional )
		"",;	   			// 6-Numero da NF Original ( Devolucao/Benef )
		"",;				// 7-Serie da NF Original ( Devolucao/Benef )
		nRecOri,;					// 8-RecNo da NF Original no arq SD1/SD2
		0,;					// 9-Valor do Frete do Item ( Opcional )
		0,;					// 10-Valor da Despesa do item ( Opcional )
		0,;					// 11-Valor do Seguro do item ( Opcional )
		0,;					// 12-Valor do Frete Autonomo ( Opcional )
		nValMerc,;			// 13-Valor da Mercadoria ( Obrigatorio )
		0)					// 14-Valor da Embalagem ( Opiconal )	
			
	SCK->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tela de exibicao dos valores fiscais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValSol:=MaFisRet(,"NF_VALSOL")
MaFisEnd()
MaFisRestore()

RestArea(aAreaSA1)
RestArea(aArea)

Return(nValSol)  


#Include 'Protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB901COM ³ Autor ³ Felipe S. Raota             ³ Data ³ 11/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cálculo de ICMS-ST para PMC - Entradas.                           ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

// Atualizações Feitas:
// Nícolas Chinellato - 15/06/2016 - Problemas com as converções dos valores (B1_EDICONV) 

User Function FB901COM()

Local aArea 	:= GetArea()

Local cCalculo 	:= ParamIXB[1]
Local nItem    	:= ParamIXB[2]
Local aInfo    	:= ParamIXB[3]

Local xRet 		:= 0
Local cZFranca 	:= ""
Local nAliqIcms := 0

Local nRedST 	:= 0
Local nValST 	:= 0

Local nPosPrd   := 0
Local nPosQuant := 0
Local nPosPUnit := 0
Local nPosTot   := 0
Local nPosPIcm  := 0
Local nPosTes   := 0

Local cTes 		:= ""
Local nQtd 		:= 0
Local cProduto 	:= 0
Local nTotal 	:= 0
Local nVIcmProp := 0
Local nVlrBase	:= 0
Local nMBase 	:= 0

nQtd      	:= MafisRet(nItem,"IT_QUANT")
cProduto  	:= MafisRet(nItem,"IT_PRODUTO")
nVIcmProp 	:= MafisRet(nItem,"IT_VALICM")
cTes 		:= MafisRet(nItem,"IT_TES")

nAliqIcms 	:= _GetICMS()

If MaFisRet(,"NF_OPERNF") == "E"
	cZFranca := "N" // Entradas não precisa tratar Zona Franca
Else
	cZFranca := IIF(Empty(SA1->A1_SUFRAMA),"N","S")
Endif

DbSelectArea("SB1")
SB1->(dbSetOrder(1))

If SB1->(MsSeek(xFilial("SB1") + cProduto))
	
	dbSelectArea("SZA")
	SZA->(dbSetOrder(1)) // ZA_FILIAL+ZA_EAN+ZA_ZFRANCA+ZA_PERCENT
	
	dbSelectArea("SF4")
	SF4->(dbSetOrder(1))
	dbSeek(xFilial("SF4") + cTes)
	
	// Caso exista Perc de Redução em Impostos variaveis SFC, utiliza o campo FC_BASE senão B1_MBASE
	dbSelectArea("SFC")
	SFC->(dbSetOrder(2)) // FC_TES + FC_IMPOSTO
	If SFC->(dbSeek(xFilial("SF4") + cTes + "ST ")) .And. SFC->FC_BASE > 0
		nMBase := SFC->FC_BASE		
	Else
		nMBase := SB1->B1_MBASE		
	EndIf	
			
	If SZA->(MsSeek( xFilial("SZA") + SB1->B1_CODBAR + cZFranca + Alltrim(Str(nAliqIcms)) ))
		// Alterado por Nícolas Vartha Chinellato
		nVlrBase := SZA->ZA_VALOR / SB1->B1_EDICONV
		
		Do Case
			//*************************
			// 1 - Aliquota do Imposto
			//*************************
			Case cCalculo == "A"
				
				//Alterado 22/10/2015 - Bruno Silva - TRS
				if nVlrBase > 0
					xRet := nAliqIcms
				Else
					xRet := 0
				EndIf
				
			//*********************
			// 2 - Base do imposto
			//*********************
			Case cCalculo == "B"
				nRedST := nVlrBase * (nMBase / 100)
				xRet := (nVlrBase - nRedST)* nQtd
				
			//**********************
			// 3 - Valor do Imposto
			//**********************
			Case cCalculo == "V"				
				nRedST 	:= nVlrBase * (nMBase / 100)
				xRet 	:= Round(((((nVlrBase - nRedST) * (nAliqIcms / 100)) * nQtd) - nVIcmProp),2)  //
				
				//Alterado 23/10/2015 - Bruno Silva - TRS
				if nVlrBase == 0
					xRet := 0									
				EndIf
				
		EndCase
	
	Endif

Endif

restArea(aArea)

Return xRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _GetICMS   ³ Autor ³ Felipe S. Raota            ³ Data ³ 12/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Busca % de ICMS de acordo com o estado.                           ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB901COM                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _GetICMS()

Local cEst	 	:= MafisRet(,"NF_UFDEST")
Local nIcms 	:= 0
Local cParIcm	:= GetMV("MV_ESTICM")
Local nLen		:= 2

IF MaFisRet(,"NF_OPERNF") == "E"
	nIcms := Val(SubStr(cParIcm,AT(cEst,cParIcm)+2,2))
else
   	//if AllTrim(cEst) $ "RS-RO" // machado ch 58929 - 24/01/22
	if AllTrim(cEst) $ "RO"
      nLen := 4 
   	endif
	nIcms := Val(SubStr(cParIcm, At(cEst,cParIcm)+2, nLen))	  
endif

Return nIcms

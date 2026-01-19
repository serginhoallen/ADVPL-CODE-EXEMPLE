#INCLUDE "PROTHEUS.CH"

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT103RTE    ºAutor  ³ Diego Bueno       º Data ³  14/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ O ponto de Entrada MT103RTE permite tratar o Rateio por    º±±
±±º          ³ Centro de Custo na gravação do Documento de Entrada. 	  º±±
±±º          ³ Importante: Este Ponto de Entrada pode ser customizado no  º±±
±±º          ³ Cabeçalho e nos Ítens do Rateio, sendo necessário retornar º±±
±±º          ³ um array contendo o Cabeçalho e os Ítens do Rateio.        º±±
±±º          ³			      			                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA103                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT103RTE    
Local aArea	 := GetArea()
Local aParHeader:= aClone(PARAMIXB[ 1 ])
Local aParCols  := aClone(PARAMIXB[ 2 ])
Local nItem  	:= PARAMIXB[ 3 ]
Local aRet:={aParHeader,aParCols}  
Local nX := 0                                                    
Local lMt103Rte	:= GetMV('MV_XMT103R',,.T.)
Local nPosItNF  :=  0
Local nPosItem  :=  0
Local nPosCC    :=  0
Local nPosConta :=  0   

Private nGwX 	  := 0
Private nGwY 	  := 0

Private	aHeaderDE := aClone(aParHeader)
Private	aColsDE   := aClone(aParCols)	

if lMt103Rte .And. Len(aHeaderDE) > 0 .And. Len(aColsDE) > 0	

	For nGwX := 1 to Len(aColsDE) 
		For nGwY := 1 to Len(aColsDE[nGwX,2])					     
	      u_CCOMG002()	// Preenche aCols[nGwX,2,nGwY,nPosConta] com a conta correta
		Next                                        
	Next
	
endif      
//MemoWrite("C:\temp\mt103rte_item_"+AllTrim(STR(nItem))+".htm",varinfo('',aColsDE))
aRet := { } 
aAdd(aRet,aHeaderDE)
aAdd(aRet,aColsDE) 
RestArea(aArea)
Return(aRet) 
#include 'totvs.ch'

/*/{Protheus.doc} F440COM
O ponto de entrada F440COM efetua o cálculo da comissão para títulos de adiantamento (RA), quando a comissão for pela emissão.
@type function
@author Bruno Silva
@since 20/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function F440COM()
/*
	Local nI
	Local cVend
	Local nComisAtu
	
	// Cria os registros de comissoes para RA do Vend1 ao Vend5
	For nI := 1 To 5
		cVendAtu  := &("SE1->E1_VEND"+ cValToChar(nI))
		nComisAtu := &("SE1->E1_COMIS"+ cValToChar(nI))
		If ! Empty(cVendAtu) 
			SE3->(dbSetOrder(1)) //E3_FILIAL+E3_PREFIXO+E3_NUM+E3_PARCELA+E3_SEQ+E3_VEND
		//	If ! SE3->(dbSeek(xFilial("SE3") + SE1->(E1_PREFIXO + E1_NUM + E1_PARCELA) + "01" + cVendAtu))
				RecLock("SE3", .T.)
				SE3->E3_FILIAL  := xFilial("SE3")
				SE3->E3_BASE    := SE1->E1_VALOR
				SE3->E3_PORC    := nComisAtu
				SE3->E3_COMIS   := (nComisAtu * SE1->E1_VALOR/100)	          
				SE3->E3_VEND    := cVendAtu
				SE3->E3_NUM     := SE1->E1_NUM
				SE3->E3_SERIE   := SE1->E1_SERIE		
				SE3->E3_CODCLI  := SE1->E1_CLIENTE 
				SE3->E3_LOJA    := SE1->E1_LOJA       
			    SE3->E3_EMISSAO := SE1->E1_EMISSAO    
			    SE3->E3_PREFIXO := SE1->E1_PREFIXO    
			    SE3->E3_PARCELA := SE1->E1_PARCELA 
			    SE3->E3_TIPO    := SE1->E1_TIPO       
			    SE3->E3_ORIGEM  := "E"
			    SE3->E3_VENCTO  := SE1->E1_VENCTO
			    SE3->E3_MOEDA   := "01"			    
			    			    
			    MsUnlock()			    
		//    EndIf 
	    EndIf
    Next nI 
 */ 
Return
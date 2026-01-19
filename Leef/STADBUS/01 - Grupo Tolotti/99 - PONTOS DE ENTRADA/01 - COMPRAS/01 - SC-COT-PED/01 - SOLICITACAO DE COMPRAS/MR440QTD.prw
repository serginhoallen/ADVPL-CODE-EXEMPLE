#include 'totvs.ch'

/*/{Protheus.doc} MR440QTD
LOCALIZAÇÃO   : Localizado na função de impressão dos dados
EM QUE PONTO : É chamado após o cálculo da quantidade que será utilizada nos cálculos do relatório e 
impressa na coluna de 'Quantidade' ; Este Ponto de Entrada pode ser utilizado para manipular esta quantidade.
@type function
@author totvs
@since 17/03/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

// **** Qualquer alterção nas regras desse fonte devem ser replicadas ao fonte MS170QTD
User Function MR440QTD( )
	
	Local _aArea     := GetArea()
	Local nQuant     := PARAMIXB		
	Local nQtdPonPed := 0
	Local nQtdEstSeg := 0
	Local nQtdPrdFam := 0
	Local nSaldoFam  := 0
	Local nPedsFam   := 0
	Local nQntOri    := nQuant
	Local nSCsFam    := 0
	Local cCodFam    := Posicione ("SB1",1,xFilial("SB1")+B1_COD,"B1_ZCODFAM")
	
	// Indicador do produto
	dbSelectArea("SBZ") 
	SBZ->(dbSetOrder(1))
	
	// Posiciona na familia do produto
	dbSelectArea("ZB0")
	ZB0->(dbSetOrder(1))
	ZB0->(dbSeek(xFilial("ZB0") + cCodFam ))
		
	//msgalert(SB1->B1_COD, "Produto")
			
	// Quantidade de produtos na familia
	nQtdPrdFam := U_QtdProds(ZB0->ZB0_CODIGO)	
	
	// Busca quantidade informada no indicador do produto SBZ, busca do produto Seq 001
	If SBZ->(dbSeek(xFilial("SBZ") + SubStr(SB1->B1_COD,1,9)))
		nQtdPonPed := SBZ->BZ_EMIN   // Quantidade Ponto de pedido		
		nQtdEstSeg := SBZ->BZ_ESTSEG // Saldo do estoque de seguranca	
	Else
		Return 0		
	EndIf
	
	// Saldo da Familia para a filial
	// Função que retorno o saldo disponível para todos os produtos da familia de todas as filiais
	nSaldoFam := U_GeraTot(ZB0->ZB0_CODIGO,"","Fam", .F.)	
	
	// Saldo de PC em aberto da familia
	nPedsFam := U_QntPedOP(ZB0->ZB0_CODIGO)	
	
	// Saldo de SC em aberto da familia
	nSCsFam := 0//U_QntSCFam(ZB0->ZB0_CODIGO)			
	
	nQuant := (nQtdPonPed + nQtdEstSeg) - ( nSCsFam + nPedsFam + nSaldoFam )				
	
	If nQuant < 0
		nQuant := 0
	Else
		nQuant += 1
	EndIf	
			
	RestArea(_aArea)

Return (nQuant)
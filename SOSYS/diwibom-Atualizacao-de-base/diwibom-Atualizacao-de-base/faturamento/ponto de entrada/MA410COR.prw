#INCLUDE "RWMAKE.CH"                                    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.ch"
 
//20181017 - Pontos de entrada que devem ser usado em conjunto para adição de cores / descrição nas legendas
User Function MA410COR()
	Local aCores := {} // PARAMIXB traz a estrutura do array padrão
	
	If FwCodEmp() == '03' //somente para empresa 03 - WB Congelados
		//aAdd(aCores, {"Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ).And.!EMPTY(C5_WMWID)", "BR_MARRON_OCEAN", "Pedidos Importados WMW"})
	EndIf
	If FwCodEmp() == '01' //somente para empresa 01 - Diwibom
		aAdd(aCores,{ 'C5_BLOQFIN=="B"'	, 'BR_CANCEL'	, 'Pedido de Venda com Corte Financeiro' })
	//	aAdd(aCores,{ 'Empty(C5_LIBEROK) .And. Empty(C5_NOTA) .And. Empty(C5_BLQ) .And. !EMPTY(C5_B2BPDID)', 'BR_PINK'	, 'Pedidos de Venda Importado via B2B-Unilever'}) //20200821 - Marchi - Integração B2B - Unilever
	//	aAdd(aCores,{ 'C5_TPINTEG = "EDINEO" '	, 'BR_PRETO'	, 'Pedido de Venda Importado via Neogrid'})

	endIf
	
	
	aAdd(aCores,{ 'C5_BLOQFIN=="P"'	, 'BR_VIOLETA'	, 'Pedido de Venda Aguardando Financeiro'})
	aAdd(aCores,{ PARAMIXB[1][1] 	, PARAMIXB[1][2], PARAMIXB[1][3]   })
	aAdd(aCores,{ PARAMIXB[2][1] 	, PARAMIXB[2][2], PARAMIXB[2][3]   }) 
	aAdd(aCores,{ PARAMIXB[3][1] 	, PARAMIXB[3][2], PARAMIXB[3][3]   }) 
	aAdd(aCores,{ PARAMIXB[4][1] 	, PARAMIXB[4][2], PARAMIXB[4][3]   })
	aAdd(aCores,{ PARAMIXB[5][1] 	, PARAMIXB[5][2], PARAMIXB[5][3]   })	  
	
	

Return aCores

User Function MA410LEG()
	Local aLegenda := {} // PARAMIXB traz a estrutura do array padrão
	
	aAdd(aLegenda,{ PARAMIXB[1][1] 	, PARAMIXB[1][2]		 })
	aAdd(aLegenda,{ PARAMIXB[2][1]	, PARAMIXB[2][2]		 }) 
	aAdd(aLegenda,{ PARAMIXB[3][1]	, PARAMIXB[3][2]		 }) 
	aAdd(aLegenda,{ PARAMIXB[4][1]	, PARAMIXB[4][2]		 })
	aAdd(aLegenda,{ PARAMIXB[5][1]	, PARAMIXB[5][2]		 })
	aAdd(aLegenda,{ 'BR_VIOLETA'	, 'Pedido de Venda Aguardando Financeiro'})
	
	If FwCodEmp() == '03' //somente para empresa 03 - WB Congelados
		//aAdd(aLegenda,{ 'BR_MARRON_OCEAN', 'Pedido de Venda Importado via WMW'})
	EndIf
	If FwCodEmp() == '01' //somente para empresa 01 - Diwibom
		aAdd(aLegenda,{ 'BR_CANCEL' 	, 'Pedido de Venda com Corte Financeiro' })
		//aAdd(aLegenda,{ 'BR_PINK'    , 'Pedido de Venda Importado via B2B-Unilever'}) //20200821 - Marchi - Integração B2B - Unilever
		//	aAdd(aLegenda,{ 'BR_PRETO'    	, 'Pedido de Venda Importado via Neogrid' })		
	endIf
	
Return aLegenda 

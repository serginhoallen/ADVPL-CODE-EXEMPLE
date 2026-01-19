#Include 'Protheus.ch'

/*------------------------------------------------------------------------------------------------------*
| P.E.:  MT410CPY                                                                                      |
| Desc:  Na cópia do Pedido de Venda, zera os campos especificos                                       |
| Links: http://tdn.totvs.com/pages/releaseview.actionçpageId=6784349                                  |
*------------------------------------------------------------------------------------------------------*/

User Function MT410CPY()

	lRet := .T.
	
	//Zerando dados customizados no cabeçalho (WAY)
	M->C5_WAYCARG := ''
	M->C5_WAYSITU := ''
	M->C5_NOMEROT := ''
	M->C5_WAYORDE := ''

Return lRet

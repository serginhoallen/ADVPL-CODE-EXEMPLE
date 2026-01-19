#INCLUDE "RWMAKE.CH"                                    '
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.ch"

/*------------------------------------------------------------------------------------------------------*
 | P.E.:  MA410MNU                                                                                      |
 | Desc:  Adição de opção no menu de ações relacionadas do Pedido de Vendas                             |
 | Links: http://tdn.totvs.com/display/public/mp/MA410MNU                                               |
 *------------------------------------------------------------------------------------------------------*/
  
User Function MA410MNU()
	Local aArea := GetArea()
	//aadd(aRotina,	{ "Aprovação financeira", "U_DWPFAT08()"				,0,6,0 ,NIL} ) 	
	//aadd(aRotina,	{ "Resumo Pedidos	   ", "U_DWRFAT06()"				,0,6,0 ,NIL} )//20200505 - Marchi - Comentado este programa pois não era exibido no Menu de Pedidos de Venda
	//aadd(aRotina,	{ "Importação Pedidos  ", "U_DWPOMS02()"				,0,6,0 ,NIL} ) 
	//20200505 - Marchi - Criação de Botão para importação de pedidos da WMW somente para empresa 03 - WB Congelados
	If FwCodEmp() == '03' 
		aadd(aRotina,	{ "Importar Pedidos WMW", "U_DWPFAT09()"				,0,6,0 ,NIL} ) 
	EndIf	
	//20201213 - Marchi - Criação de Botão para Cancelamento Pedido no WMW somente para empresa 01 - Diwibom
	If FwCodEmp() == '01' 
		aadd(aRotina,	{ "Cancelar Pedido B2B", "U_DWPB2B09()"				,0,6,0 ,NIL} ) 
	EndIf	
	If FwCodEmp() == '01' 
		aadd(aRotina,	{ "Limpa dados WAY", "U_DWLIMWAY()"				,0,6,0 ,NIL} ) 
	EndIf		
	RestArea(aArea)
Return


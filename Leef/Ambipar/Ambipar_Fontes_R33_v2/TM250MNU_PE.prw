#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} TM250MNU
Ponto de Entrada para adicionar função a Rotina de Contrato Carreteiro TMSA250
@author Fabio S. Assarice	
@since 20/02/2018
@version P12.1.17
@return N/A
@description - Adiciona botões para transmissão do contrato para a Repom
/*/

user function TM250MNU()
	Local	aRepomX		:=	{}
	Local	aPamcardX		:=	{}
	
	aAdd( aRepomX, { 'Enviar' 		,'U_REPOM(,,3)'   ,0,4} )
//	aAdd( aRepomX, { 'Quitar' 		,'U_REPOM(,,4)'   ,0,4} )
	aAdd( aRepomX, { 'Cancelar' 	,'U_REPOM(,,5)'   ,0,5} )

	aAdd( aPamcardX, { 'Enviar' 		,'U_aPamcard(,,3)'   ,0,4} )
//	aAdd( aPamcardX, { 'Quitar' 		,'U_Pamcard(,,4)'   ,0,4} )
	aAdd( aPamcardX, { 'Cancelar' 	,'U_Pamcard(,,5)'   ,0,5} )
	
	aadd(aRotina,{'*REPOM' 		,aRepomX  ,0,4,0,NIL})
	aadd(aRotina,{'*PamCard'	,aPamcardX  ,0,4,0,NIL})
Return(  )
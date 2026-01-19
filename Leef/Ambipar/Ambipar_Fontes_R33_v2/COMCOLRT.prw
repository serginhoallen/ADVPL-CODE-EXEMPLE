#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBTKTCR
PE para inclui rotina personalizada no menu do Monitor TOTVS colaboração
@author wanderson.torrezan
@since 25/02/2019
@version 12
@return no return
@description - Integração de notas fiscais da TicketCar
/*/

user function COMCOLRT()

	Local aRotina := ParamIxb[1]

	AAdd( aRotina, { 'Imp.Ticket Manut.', "u_AMBTKTCR",0,3,0,NIL} )

Return aRotina
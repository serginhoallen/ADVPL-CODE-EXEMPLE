#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} F280CAN
Ponto de Entrada executado no Cancelamento da FATURA Receber

@author Marcelo Ferreira
@since 23/05/2017
*/
//-------------------------------------------------------------------
User Function F280CAN()
Local aArea	:= GetArea()

ExcMotBx() //Função para limpar motivo de baixa (E1_ZENMTBX) dos títulos

RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*{Protheus.doc} ExcMotBx
Função para limpar motivo de baixa (E1_ZENMTBX) dos títulos que estão com sua baixa sendo excluída/cancelada

@author Marcelo Ferreira
@since 23/05/2017
*/
//-------------------------------------------------------------------
Static Function ExcMotBx()
Local aAreaSE1	:= SE1->( GetArea() ) 
Local cMotBx	:= "" 

SE1->( RecLock( "SE1", .F. ) )
	If SE1->E1_VALOR <> SE1->E1_SALDO
		cMotBx	:= "NOR" 
	EndIf
	SE1->E1_ZENMTBX := cMotBx
SE1->( MsUnLock() )

RestArea(aAreaSE1)

Return Nil
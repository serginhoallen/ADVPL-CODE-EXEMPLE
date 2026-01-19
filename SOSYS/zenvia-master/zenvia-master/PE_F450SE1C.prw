#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} F450SE1C
Ponto de Entrada executado na Cancelamento / Estorno da compensação entre carteiras Pagar/Receber

@author Marcelo Ferreira
@since 17/05/2017
*/
//-------------------------------------------------------------------
User Function F450SE1C()
Local aArea	:= GetArea()

ExcMotBx() //Função para limpar motivo de baixa (E1_ZENMTBX) dos títulos

RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*{Protheus.doc} ExcMotBx
Função para limpar motivo de baixa (E1_ZENMTBX) dos títulos que estão com sua compensacao sendo cancelada/estornada

@author Marcelo Ferreira
@since 17/05/2017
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
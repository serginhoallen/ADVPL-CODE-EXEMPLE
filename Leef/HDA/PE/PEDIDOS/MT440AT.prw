#Include 'Protheus.ch'

/*/{Protheus.doc} MT440AT
Este ponto de entrada é executado antes da visualização da liberação do pedido de venda e 
permite ao desenvolvedor impedir a utilização da rotina.
@type function
@author Everson da Costa Almeida
@since 02/09/2016
@version 1.0
@return lRet, Indica se será permitida a liberação do pedido de venda.
/*/
User Function MT440AT()
	Local lRet := .T.
	If SC5->C5_TIPO == "N"
		If SC5->C5_XSTATU == "2" .OR. SC5->C5_XSTATU == "3"		
			MsgAlert( "Pedido de venda encontra-se bloqueado/recusado pelas politicas de comissionamento.", "Atenção!" )		
			lRet := .F.
		Else
			If SC5->C5_HCTRPED != U_FB106FAT(.T.) // Retorna Status de pedidos liberados para produção
				MsgAlert( "Pedido de Venda não pode ser faturado pois não está liberado pelas regras da HDA.", "Atenção!" )		
				lRet := .F.
			EndIf
		EndIf
	EndIf	
	
Return lRet


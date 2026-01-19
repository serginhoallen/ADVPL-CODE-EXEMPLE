#Include 'Protheus.ch'

/*/{Protheus.doc} MT440VLD
Ponto de entrada para validação da execução da rotina de processamento da liberação automatica de pedido de venda.
O ponto de entrada inibe a execução da rotina.
@type function
@author Everson da Costa Almeida
@since 14/09/2016
@version 1.0
@return lRet, Lógico .T. para permitir a liberação do pedido.F. para não permitir a liberação do pedido
@see MT440AT.prw
/*/

User Function MT440VLD()
	Local lRet := .T.
	If SC5->C5_TIPO == "N"
		If SC5->C5_XSTATU == "2" .OR. SC5->C5_XSTATU == "3"		
			MsgAlert( "Pedido de Venda encontra-se bloqueado/reprovado pelas politicas de comissionamento.", "Atenção!" )		
			lRet := .F.
		Else
     		If SC5->C5_HCTRPED != U_FB106FAT(.T.) // Retorna Status de pedidos liberados para produção
				MsgAlert( "Pedido de Venda não pode ser faturado, pois não está liberado pelas regras da HDA.", "Atenção!" )		
				lRet := .F.
			Endif	
		Endif
	EndIf	
Return lRet

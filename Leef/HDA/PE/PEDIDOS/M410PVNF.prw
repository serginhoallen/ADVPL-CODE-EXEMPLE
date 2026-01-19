#Include 'Protheus.ch'

/*/{Protheus.doc} M410PVNF
Ponto de entrada para validação.
Executado antes da rotina de geração de NF's 
@type function
@author Everson da Costa Almeida
@since 14/09/2016
@version 1.0
@return lRet, Lógico .T. para permitir a liberação do pedido.F. para não permitir a liberação do pedido
@see MT440AT.prw
/*/
User Function M410PVNF()		
	Local cNumero := SC5->C5_NUM
	Local aArea := GetArea()
	Local lRet := .T.

	If SC5->C5_TIPO == "N"
		If SC5->C5_XSTATU == "2" .OR. SC5->C5_XSTATU == "3" 
			MsgAlert( "Pedido de venda encontra-se bloqueado/recusado pelas politicas de comissionamento.", "Atenção!" )		
			lRet := .F.
		Else
			If SC5->C5_HCTRPED != U_FB106FAT(.T.) // Retorna Status de pedidos liberados para produção
				MsgAlert( "Pedido de Venda não pode ser faturado, pois não está liberado pelas regras.", "Atenção!" )		
				lRet := .F.
			Endif
		EndIf	
	EndIf	

	// Atualiza campos de desconto do pedido para que o desconto não saia na Danfe.
	If lRet
		If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )
			While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cNumero				
				RecLock("SC6", .F.)			
				SC6->C6_VALDESC := 0								
				SC6->C6_DESCONT := 0
				SC6->C6_PRUNIT := SC6->C6_PRCVEN
				SC6->(MsUnlock())
				SC6->(dbSkip())	
			EndDo			
		Endif
	EndIf

Return lRet


#INCLUDE "PROTHEUS.CH"

/*/-----------------------------------------------------------------/
{Protheus.doc} KLLG001
Função para ser utilizada no gatilho do campo C2_PEDIDO com domínio
no campo de observação da OP (C2_OBS)

@type  User Function
@author Jean Rehermann - Solutio IT
@since 16/07/2020

@return cTexto - Caractere - Texto para a observação
/-----------------------------------------------------------------/*/
User Function KLLG001()

	Local cTexto := ""
	Local aArea  := GetArea()

	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek( xFilial("SC6") + M->C2_PEDIDO + M->C2_ITEMPV )

	cTexto += SC6->C6_NUM +" - "
	cTexto += AllTrim( Posicione("SA1", 1, xFilial("SA1") + SC6->C6_CLI + SC6->C6_LOJA, "A1_NREDUZ") ) +" - "
	cTexto += DtoC( SC6->C6_ENTREG )

	RestArea( aArea )

Return( cTexto )

#Include 'Protheus.ch'

/*/{Protheus.doc} A415LIOK
Ponto de entrada para informar ao usuário/vendedor que está estrapolando as politicas de desconto.
@type function
@author Everson da Costa Almeida
@since 26/08/2016
@version 1.0
@return true, Retorno lógico para validar linha
/*/
User Function A415LIOK()

	If TMP1->CK_XSTATUS == "2"

		MsgInfo( "O percentual de desconto informado é superior ao permitido pelas políticas de desconto da HDA. Contate seu Gestor.", "Atenção!" )	
	
	Endif

Return .T.


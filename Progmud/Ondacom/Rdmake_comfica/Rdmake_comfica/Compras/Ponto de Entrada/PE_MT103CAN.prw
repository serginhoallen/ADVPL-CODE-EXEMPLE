#include 'protheus.ch'

/*/ MT103CAN
Ponto de Entrada tem por objetivo verificar se o usuario clicou no botao Cancelar no Documento de Entrada
@author Elias
@since 25/11/2024
@type function
/*/
user function MT103CAN

	if type('__LMT103CAN') <> 'U'
		__LMT103CAN := .T. /* Serve para abortar o processamento dos documentos no Carga de XML */
	endif

return

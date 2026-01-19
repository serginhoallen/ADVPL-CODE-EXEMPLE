#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT120BRW
Adiciona botões à rotina

@description - Incluir o Botão de Eliminação por resíduo automático por usuário 
@author 	Fabio S. Assarice	
@since 		17/07/2017

@obs		Atualização 2021.05.28. Eurai Rapelli - #64150 - EXCLUSAO DE CAMPO (No 20201202548638
/*/
user function MT120BRW()

	aAdd( aRotina, { '*LOG'				, 'StaticCall(MT120BRW,LogItem)', 0, 4 } )
	aAdd( aRotina, { 'Eliminar Pedido'	, 'U_AMBA003()'	, 0, 4 } )
	aAdd( aRotina, { 'Imprimir Pedido'	, 'U_XMATR110()', 0, 4 } )
	
Return( Nil )

/*/{Protheus.doc} LogItem
Descricao

@type		function
@author		Eurai Rapelli
@since 		2021.01.12

/*/
Static Function LogItem()
Local cLog := ''

cLog += 'Inclusão Nome: ' + FWLeUserlg("SC7->C7_USERLGI",1) + CRLF
cLog += 'Inclusão Data: ' + FWLeUserlg("SC7->C7_USERLGI",2) + CRLF
cLog += 'Alteração Nome: ' + FWLeUserlg("SC7->C7_USERLGA",1) + CRLF
cLog += 'Alteração Data: ' + FWLeUserlg("SC7->C7_USERLGA",2) + CRLF


MsgInfo(cLog,'MT120BRW/LogItem')

Return( Nil )

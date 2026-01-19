#Include 'Protheus.ch'

/*/{Protheus.doc} MA103BUT
Ponto de entrda pra inserir itens no outras ações replicar tes
@type function
@version 1.0
@author Henrique Martins - HdThink
@since 10/01/2025
/*/
User Function MA103BUT()
	Local aButtons := {}
//Alert("Ponto de entrada executado")
	aadd(aButtons, {'Replicar TES', {||U_GATTES()}, 'Replicar TES'})
Return (aButtons)

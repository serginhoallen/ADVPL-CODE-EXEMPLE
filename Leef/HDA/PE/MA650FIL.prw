#include 'totvs.ch'

/*/{Protheus.doc} MA650FIL
LOCALIZAÇÃO : Function A650Automa() - Responsável pela escolha de pedidos a gerar OP.
EM QUE PONTO : Ponto de entrada localizado antes da IndRegua que irá selecionar pedidos a serem transformados
 em OP's. Seu retorno devera ser uma condição, que será utilizada na montagem da IndRegua. 
 No momento da condição o sistema vai estar posicionado no arquivo SC6, Ordem 1.
@type function
@author bruno.silva
@since 03/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MA650FIL()

	Local _cFil
	Local aSit := U_FB106FAT() // Retorna Status de pedidos liberados para produção
	Local cSit := ""
	Local nI
	
	For nI := 1 To Len(aSit)		
			cSit += aSit[nI] + ";"
	Next nI

	// filtra Pedidos Aprovados para OP
	_cFil := " SC6->C6_HCTRPED $ '"+ cSit +"' "	
	
Return _cFil
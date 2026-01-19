#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} M103FILB
Ponto de Entrada para filtrar as Pré-Notas no browser 
@author Fabio S. Assarice	
@since 15/05/2017
@version P11.8
@return Caracter, Expressão de Filtro - Se retornar NIL não faz o filtro
@description - Criar a variável _cChamado para utilizar em outros pontos de entrada e obrigar a digitação do chamado quando classificar ou incluir um documento de entrada. 
/*/


user function M103FILB()
	Local	aArea		:=	GetArea()
	Local	cRet		:=	NIL
	
	Public 	_cChamado	:= ""

	
	RestArea(aArea)
return(cRet)
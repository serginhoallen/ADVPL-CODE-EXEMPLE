#include 'totvs.ch'
#include 'restful.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} AMCADSZF

Amarração Produto Externo x Produto Protheus

@author	Joaquim Novaes Junior
@since	26/07/2021
@version P12

/*/
//--------------------------------------------------------------------

User Function AMCADSZF()

	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

	SZF->(dbSetOrder(1))

	AxCadastro("SZF","Produto Externo x Produto Protheus",cVldExc,cVldAlt)

Return

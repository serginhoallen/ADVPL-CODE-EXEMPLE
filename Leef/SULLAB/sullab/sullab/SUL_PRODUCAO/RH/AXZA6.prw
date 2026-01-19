#Include 'Protheus.ch'

/*/{Protheus.doc} AXZA6
#21651
Tabela personalizada para cadastro de contas bancárias para o RH.
@type function
@author Mauro Silva
@since 26/11/2018
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function AXZA6()

	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

	Private cString := "ZA6"

	dbSelectArea("ZA6")
	dbSetOrder(1)

	AxCadastro(cString,"CAD. DE BANCOS RH",cVldExc,cVldAlt)


Return()


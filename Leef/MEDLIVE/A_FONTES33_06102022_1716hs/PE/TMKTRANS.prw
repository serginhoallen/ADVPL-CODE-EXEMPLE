// Estrutura aParam
// 1 - Código da transportadora
// 2 - Código da cond. de pagto.
// 3 - Endereço
// 4 - Bairro
// 5 - Cidade
// 6 - CEP
// 7 - UF

User Function TMKTRANS(aParam)

	GetGlbVars("UA_TRANSP", @aParam[1])
	// aParam[1] := M->UA_TRANSP

Return aParam
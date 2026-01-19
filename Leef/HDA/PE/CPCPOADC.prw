#Include 'Protheus.ch'

User Function CPCPOADC()

	Local xAlias  := PARAMIXB[1]   //Alias da tabela SE2
	// (cAlias)->E2_NREDUZ := FbuscaCpo("SA2",1,xFilial("SA2")+(cAlias)->E2_FORNECE+(cAlias)->E2_LOJA, "A2_NOME") //E2_DEPTO - Campo criado pelo usuário
	(xAlias)->E2_HRAZAOS := FbuscaCpo("SA2",1,xFilial("SA2")+(xAlias)->E2_FORNECE+(xAlias)->E2_LOJA, "A2_NOME")

Return .T. 
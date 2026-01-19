#INCLUDE "PROTHEUS.CH"
//nOpc 1 = Codigo Fornecedor (A2_CODIGO)
//nOpc 2 = Loja Fornecedor   (A2_LOJA)
//nOpc 3 = Razao Social 	 (A2_NOME)
user function ColSC7(nOpc)

	local gwForFilial := ""
	local gwCodFor := ""
	local gwLoja := ""

	local gwNome := ""
	default nOpc := 1

	if !Empty(SCR->CR_NUM) 
		if alltrim(SCR->CR_TIPO) == 'PC'
			gwForFilial := xFilial("SA2")
			//C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
			gwCodFor := POSICIONE("SC7",1,alltrim(SCR->(CR_FILIAL+CR_NUM)),"C7_FORNECE")
			//C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_ 
			gwLoja := POSICIONE("SC7",1,alltrim(SCR->(CR_FILIAL+CR_NUM)),"C7_LOJA")
			//Retorna Codigo
			if	 nOpc == 1
				gwCodigo := alltrim(POSICIONE("SA2",1,gwForFilial+gwCodFor+gwLoja,"A2_COD"))
				return gwCodigo
			endif
			//Retorna Loja
			if nOpc == 2
				gwLoja := alltrim(POSICIONE("SA2",1,gwForFilial+gwCodFor+gwLoja ,"A2_LOJA"))
				return gwLoja
			endif
			//Retorna Nome
			if nOpc == 3
				//A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
				gwNome := alltrim(POSICIONE("SA2",1,gwForFilial+gwCodFor+gwLoja,"A2_NOME"))
				return gwNome
			endif
		endif
		if alltrim(SCR->CR_TIPO) == 'IC'
		endif
	endif
return gwNome
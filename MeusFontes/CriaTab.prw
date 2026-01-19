#include "PROTHEUS.CH"
//
// para executar U_CRIATB()   por em menu como função de usuario CRIATB 
User function CriaTB()

	RpcSetEnv("99","01")

	local cTabela := "CVX"

	DbSelectArea(cTabela)
	DbGotop()
	CHKFILE(cTabela)


Return





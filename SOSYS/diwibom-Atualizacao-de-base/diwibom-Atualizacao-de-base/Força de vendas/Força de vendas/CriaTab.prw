#include "PROTHEUS.CH"
//
// para executar U_CRIATB()   por em menu como função de usuario CRIATB 
User function CriaTB()
	local aTabC := {"ZRU"}  // Exemplo de como usar {"ZZQ","ZZR","ZA1"}
	local ll := 1
    
	For ll:=1 to len(aTabC)
		CHKFILE(aTabC[ll])
		DbSelectarea(aTabC[ll])
		DbGotop()
		Alert("Tabela " + aTabC[ll] + ' OK !')
	Next local
Return

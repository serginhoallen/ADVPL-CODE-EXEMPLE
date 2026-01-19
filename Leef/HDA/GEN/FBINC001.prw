#Include 'Protheus.ch'

User Function FBINC001()

Local nX := 0
Local nY := 0

Local nValor := 3

Local cMsg := ""

	For nX := 1 to nValor
	
		nY++
		cMsg += cValToChar(nY) + " - " + cValToChar(nX) + " / "
	
	Next nX 


	Alert(cMsg)


Return


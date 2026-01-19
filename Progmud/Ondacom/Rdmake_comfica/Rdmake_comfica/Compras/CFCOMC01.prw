//Bibliotecas
#Include "Protheus.ch"
User Function CFCOMC01()
	Local aArea    := GetArea()
	Local aAreaZZA  := ZZA->(GetArea())
	Local cDelOk   := ".T."
	Local cFunTOk  := ".F." //Pode ser colocado como "u_zVldTst()"

	//Chamando a tela de cadastros
	AxCadastro('ZZA', 'Ocorrencias Erro UNIC', cDelOk, cFunTOk)

	RestArea(aAreaZZA)
	RestArea(aArea)
Return()

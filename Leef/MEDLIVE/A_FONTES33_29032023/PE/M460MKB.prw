#include 'protheus.ch'

// MACHADO 27/05/21

User Function M460MKB()

	Local cFil := ""//"(U__vldPedC9(C9_PEDIDO,C9_ITEM))"

Return cFil


User Function _vldPedC9(_cPed, _cItem)
	Local aArea := GetArea()
	Local lRet 	:= .F.
	Local cPilha:= MyPCham()

	//Alert(cPilha)
	
	IF "MA461ESTOR" $ cPilha // Indica se é o Estorno da Liberação do item.
		lRet := .T.
	else

		SF4->(DbSetOrder(1))
		SC6->(DbSetOrder(1))

		IF SC6->(MsSeek(xFilial("SC6") + _cPed + _cItem ))
			IF SF4->(MsSeek(xFilial("SF4") + SC6->C6_TES))
				If SF4->F4_ESTOQUE == "N" .or. SC6->C6_LOCAL != '01'
					lRet := .T.
				Endif
			Endif
		Endif
	Endif

	RestArea(aArea)
Return lRet


// Programa...: MyPCham
// Descricao..: Retorna pilha de chamadas de funcoes (formato string)
Static Function MyPCham()

	local _i      := 0
	local _sPilha := ""
	do while procname (_i) != ""
		_sPilha += chr (13) + chr (10) + procname (_i)
		_i++
	enddo

return UPPER(_sPilha)

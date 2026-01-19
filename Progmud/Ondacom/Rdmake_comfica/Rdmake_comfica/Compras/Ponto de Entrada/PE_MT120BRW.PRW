#INCLUDE 'Protheus.ch'
#INCLUDE 'rwmake.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} MT120BRW
    Ponto de entrada para adicionar botao na tela de pedido de compra
@type function
@version  1.0
@author Henrique Martins
@since 16/02/2025
/*/
User Function MT120BRW()
	aAdd(aRotina, {"Reenvia WF","U_LMBRNVWF()", 0, 4, 0, .F. }) 
	aAdd(aRotina, {"Tela Erro UNIC","U_CFCOMC01()", 0, 4, 0, .F. }) 

    //ATTSC7() // ATUALIZAR OS DADOS DOS USUARIOS NA SC7

Return Nil

/*
STATIC Function ATTSC7()

	Local _cquery := ""
	Local _nCount := 0

	_cquery := "SELECT * FROM SC7010 WHERE D_E_L_E_T_ <> '*' and C7_XNOMEUS = ' '"

	TCQuery _cquery New Alias "QRYSN3"

	While QRYSN3->(!EOF())

		DbSelectArea("SC7")
		DbSetOrder(1)
		If(DbSeek(QRYSN3->C7_FILIAL+QRYSN3->C7_NUM+QRYSN3->C7_ITEM))

			While !RecLock("SC7",.F.)
			Enddo
			SC7->C7_XNOMEUS :=  USRRETNAME(QRYSN3->C7_USER)

			MsUnLock()

		EndIf

		_nCount++

		QRYSN3->(Dbskip())

	EndDo

	MsgAlert("Registros Alterados: " + cValToChar(_nCount))

	SC7->(DbCloseArea())
    QRYSN3->(DbCloseArea())

Return()

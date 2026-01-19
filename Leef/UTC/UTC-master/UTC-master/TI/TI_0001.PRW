#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

User Function LerNome()
	Local nx
	Local aAllusers
		 if ChkFile("ZA2",.F.)
	
		 EndIf
	

	aAllusers := FWSFALLUSERS()
	For nx := 1 To Len(aAllusers)
		DbSelectArea("ZA2") 
		DbSetOrder(1) //--filial + cCod 
		IF DbSeek( xFilial("ZA2") + aAllusers[nx][2] )  // Filial: 01 / Código: 000001 / Loja: 02

			DbSelectArea("ZA2")
			RecLock("ZA2", .F.)
			ZA2->ZA2_LOGIN := aAllusers[nx][3]
			ZA2->ZA2_NOME := aAllusers[nx][4]
			ZA2->ZA2_EMAIL := aAllusers[nx][5]
			MSUnLock()

		ELSE

			RecLock("ZA2",.T.)
			ZA2->ZA2_FILIAL := xFilial("ZA2")
			ZA2->ZA2_ID := aAllusers[nx][2]
			ZA2->ZA2_LOGIN := aAllusers[nx][3]
			ZA2->ZA2_NOME := aAllusers[nx][4]
			ZA2->ZA2_EMAIL := aAllusers[nx][5]
			//outros campos
			MsUnlock()

		ENDIF    

		//[n][1] //Id da tabela de usuários
		//[n][2] //10
		//[n][3] //Login do Usuário
		//[n][4] //Nome do usuário
		//[n][5] //email do usuário
		//[n][6] //departamento do usuário
		//[n][7] //cargo do usuário

	Next
RESET ENVIRONMENT
Return


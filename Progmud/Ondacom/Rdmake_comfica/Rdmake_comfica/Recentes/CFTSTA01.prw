#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

User Function CFTSTA01()

	Local nErro := 0
	Local cQryUpd := ""

	Default aParam := {'01','01'}

	//RPCSetType(3)  // Nao utilizar licenca

	PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] FUNNAME FunName() TABLES 'SC7','SM0'

	cQryUpd := "UPDATE SC7010 SET C7_XUSERO = C7_USER WHERE C7_XUSERO = '' AND SC7010.D_E_L_E_T_ <> '*'"

	Begin Transaction

		//Tenta executar o update
		nErro := TcSqlExec(cQryUpd)

		//Se houve erro, mostra a mensagem e cancela a transa?
		If nErro != 0
			DisarmTransaction()
		EndIf
	End Transaction

	RESET ENVIRONMENT

Return

#INCLUDE "TOTVS.CH"

User Function fUTC_UPD(cSQL,aRet)
	Default aRet  := .F.
	If !TCIsConnected()
		aRet 	:= .F.
	Endif
	If !"MSSQL" $ TCGetDB()
		aRet 	:= .F.
	Endif
	BEGIN TRANSACTION
		If TCSQLExec(cSQL) < 0
			conout("TCSQLError() " + TCSQLError())
			aRet 	:= .F.
		Else
			aRet 	:= .T.
		Endif
	END TRANSACTION
Return( aRet )
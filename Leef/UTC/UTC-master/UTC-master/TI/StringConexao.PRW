#Include 'Protheus.ch'


User function BD_SERVCOM_NET()

Local cBD_SERVCOM_NET:="MSSQL/SERVCOM_NET"
nRet:=cBD_SERVCOM_NET

RETURN nRet

User function DBPOSTGRE()

Local cBD_SERVCOM_NET:="POSTGRES/UTC_VIRTUALLIS"
nRet:=cBD_SERVCOM_NET

RETURN nRet

User function SPostgre()

Local cIp:="192.168.1.150"

RETURN cIp


User function Server_DB()

Local cServer:="SERVER4"

nRet:="SERVER4"

RETURN nRet


User function dbIntegracao()
Local nRet:=""

If GetMV("MV_BASEINT") == "P"
		nRet := "MSSQL/IntegracaoServer"
	Else
		nRet := "MSSQL/IntegracaoServer_Prototipo"
	EndIf
RETURN nRet



#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED445    บAutor  Willian Wamser    บ Data ณ  29/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fonte para copiar as identifica็๕es do campo Z17_IDENTI e  บฑฑ
ฑฑบDesc.     ณ copiar para a tabela Z47 para manter o hist๓rico.		  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
	OBSERVAวรO: Fonte para ser utilizado somente via VSCODE, para chamar ele 
	conectar no ambiente que esta conectado a base de produ็ใo e depois clicar 
	no F5 e colocar o U_VED445.
*/

User Function VED445()

	RPCSETENV("01","01")

	fExecuta()

	RpcClearEnv()

Return


Static Function fExecuta()

	Local cQuery:=""

	cQuery+= " SELECT "
	cQuery+= "  DISTINCT Z17_IDENTI "
	cQuery+= " FROM "
	cQuery+= "  Z17010 "
	cQuery+= " WHERE "
	cQuery+= "  Z17_IDENTI<>'' "
	cQuery+= "  AND Z17_IDENTI IS NOT NULL "
	cQuery+= "  AND Z17_IDENTI<>'0' "
	cQuery+= " ORDER BY "
	cQuery+= "  Z17_IDENTI "

	If Select("QRYZ47") <> 0
		QRYZ47->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYZ47"

	While (QRYZ47->(!Eof()))

		U_InsZ47(QRYZ47->Z17_IDENTI)

		QRYZ47->(DBSkip())
	EndDo

Return

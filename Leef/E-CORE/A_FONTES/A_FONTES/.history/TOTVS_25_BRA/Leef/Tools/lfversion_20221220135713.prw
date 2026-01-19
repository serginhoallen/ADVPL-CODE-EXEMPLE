#include "protheus.ch"
#include "TOTVS.CH"
#include "fileio.ch"

user function lfversao
	Local cInfoSrvRmt:=''
	Local cSrvVrs1    := GETSRVVERSION()
	Local cRmtVrs1   := GetRmtVersion()
	Local cSrvVrs2    := GetBuild()
	Local cRmtVrs2   := GetBuild(.T.)

	cInfoSrvRmt+='GETSRVVERSION(versão) server  : '+ cSrvVrs1 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetRmtVersion(versão) Cliente : '+ cRmtVrs1 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetBuild()(versão)    server  : '+ cSrvVrs2 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	cInfoSrvRmt+='GetBuild(.T.)(versão) Cliente : '+ cRmtVrs2 + CRLF       // Resultado: "7.00.080806P-20080911" ou "7.00.131227A-20160120 NG"
	MsgInfo(cInfoSrvRmt)
    return

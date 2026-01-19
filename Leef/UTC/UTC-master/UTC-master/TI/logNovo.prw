#Include "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'FILEIO.CH'

User Function CriarPasta (pDir)

	Local cDir    := UPPER(pDir)
	Local cPath:="\LOGINTG\"

	Local lRet
	Local lCase := .F.
	cPath := cPath + cDir + dToS(Date())

	lRet  := ExistDir(cPath,nil,lCase)
	If (lRet==.F.)
		MakeDir(cPath )

	EndIf
Return cPath



User Function LOGNOVO (cDir,cName,cMsg)



	Memowrite(cDir + "\"  + AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + cName + ".txt", UPPER(cMsg))


Return

USER FUNCTION CAB_LOG()
LOCAL strMsg:=""
/*	Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
	Local cNamUser := UsrRetName( cCodUser )//Retorna o nome do usuario
	LOCAL strMsg:=""
	LOCAL _cCRLF 	   := Chr(13) + Chr(10)
	Local str :=""
	strMsg+="***********************************************************" + _cCRLF
	strMsg+="*                      INICIO                              *" + _cCRLF
	strMsg+="***********************************************************" + _cCRLF
	strMsg+="ROTINA :" +    cvaltochar(ProcName(1))  + _cCRLF
	strMsg+="NOME USUARIO :" +    cNamUser  + _cCRLF
	strMsg+="COD :" +     cvaltochar(cCodUser) + _cCRLF
//	strMsg+="Schedule :" +    cvaltochar(GetEnvServer())  + _cCRLF
	strMsg+="DATA :" +    cvaltochar(DATE())  + _cCRLF
	strMsg+="FILIAL :" +  cvaltochar(cFilial) + _cCRLF

	strMsg+="***********************************************************" + _cCRLF + _cCRLF*/

Return strMsg

User Function MyError( oError )
Local cErr := oError:Description
Local cStack := oError:ERRORSTACK

cErro := cErr + chr(10) + chr(13) + cStack
BREAK
Return ( NIL )



User Function LOGTXT (cDir,cName,aMsg)

For nAux := 1 To Len(aLogAuto)
cLogTxt += aLogAuto[nAux] + CRLF
Next

	Memowrite(cDir + "\"  + AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + cName + ".txt", UPPER(aMsg))


Return


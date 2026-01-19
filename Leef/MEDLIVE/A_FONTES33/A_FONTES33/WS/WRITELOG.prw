#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"


User Function writeLog(cFile, cTexto)
	Local nHandle := -1
	 
	nHandle := FOpen(cFile, FO_READWRITE + FO_SHARED)
	if nHandle == -1
		nHandle := FCreate(cFile)
 		If nHandle == -1
    		SetRestFault(400, 'Não foi possível criar o arquivo de log')	
		EndIf
   	EndIf
   	If nHandle != -1
   		FSeek(nHandle, 0, FS_END)
    	FWrite(nHandle, cValToChar(Date()) + ' ' + Time() + ' ==> ' + cTexto)
    	Fwrite(nHandle, Chr(13) + Chr(10))
    	FClose(nHandle)
   	endIf
Return

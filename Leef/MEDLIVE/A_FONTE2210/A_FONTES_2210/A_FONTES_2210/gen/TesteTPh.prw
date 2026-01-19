#Include 'Protheus.ch'

User Function TesteTPh(aParam)
	Local cTempPath	:= ""
	Local cArq		:= "TesteTPh.txt"
	Local cDirRoot	:= GetSrvProfString( 'RootPath', '' ) + GetSrvProfString( 'StartPath', '' )
	Local cArqOK	:= "D:\temp\TRS\TesteTPh.txt"
	Local nHdl		:= 0
	Local cString	:= ""

	//ConOut("Iniciando TesteTPh...")

	RpcSetType(2)
	RpcSetEnv(aParam[1],aParam[2],,,"COM")

	nHdl := fCreate(cARq)
		
	If nHdl == -1
		//ConOut("ERRO AO CRIAR O ARQUIVO, ERRO: " + STR(fError()))
	Else
		//ConOut("Handler: "+cValtoChar(nHdl))
		For nLinha := 1 To ((5*8*3*7)/8)
			cString := "0"
			cString += "1"
			fWrite(nHdl, cString + CHR(13)+CHR(10))
			If fError() <> 0
				ConOut ("ERRO GRAVANDO ARQUIVO, ERRO: " + STR(fError()))
			Endif
		Next
	EndIf
	fClose(nHdl)

	//ConOut("Copiando de: " + cDirRoot+cArq)
	//ConOut("Copiando para: " + cArqOK)
	
	__CopyFile(cDirRoot+cArq,cArqOK,1)

	RpcClearEnv()
	

	//ConOut("Finalizando TesteTPh...")

Return



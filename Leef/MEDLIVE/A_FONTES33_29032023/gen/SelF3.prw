#Include 'Protheus.ch'

User Function SelF3()
	Local lRet,cFile,cTipo
	Local cDirIni:=&(ReadVar())

	Public __cGetArquivo

	If substr( cDirIni,1,1) = '\'
		cDirIni:= '\\SERVIDOR'+cDirIni
	Endif

	cTipo :="Todos Arquivos        | *.* | "
	cFile :=cGetFile(cTipo,"Selecionando arquivo",0,cDirIni,.T.,nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_NETWORKDRIVE),,.T.)

	__cGetArquivo := cFile

Return !Empty(AllTrim(cFile))


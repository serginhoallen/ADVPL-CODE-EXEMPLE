#include "protheus.ch"
#include "parmtype.ch"
#include "tbiconn.ch"
#DEFINE ENTER CHR(13)+CHR(10) 

User function DWPOMS02()

	/*
	1 - Baixa arquivos da pasta retorno_tst 
	2 - Descompacta arquivos na sua respectiva pasta do Importa.
	3 - Processa importação por vendedor/rota
	4 - SE não conseguir importar, envia alerta e move arquivo para pasta de erro. 
	5 - Fazer Workflow com relação de pedidos em aberto por rota, enviar após 
	cada processamento de importação ou a cada hora. Grava situação/mensagens 
	da importação (bloqueio de crédito por exemplo)
	*/
	Local cFileOrg    := ""
	Local _sComand    :=  ""
	Public _xCONF := 0
	
	
	//RPCSetType(3) 
	//PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" 
	
	Copia()
	Extrai()
	U_DV_IPALM(.T.)
	Exclui()
	Renomeia()
	Limpa()
	
	//RESET ENVIRONMENT	
Return

Static Function Copia()

	Local cComand	:= ""
	Local _nHdl		:= 0
	Local _sArqBat	:= ""
	Local cVendedor	:= ""

	For i:= 2 to 23
		cVendedor := StrZero(i,3)
		
		_sArqBat:= "\importa_aut\copia.bat"
		cComand := "@echo off" + ENTER
		cComand += "set filename=%%~nA" + ENTER
		cComand += "for %%F in (X:\ERP\Protheus12_Teste\Protheus_data\retorno_tst\"+cVendedor+"*.zip) do (" + ENTER
		cComand += "	for %%A in (%%F) do ( " + ENTER
		cComand += "		xcopy /s X:\ERP\Protheus12_Teste\Protheus_data\retorno_tst\%filename%.zip /Y /R /Z X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\"+cVendedor+"\" + ENTER			
		cComand += "	)" + ENTER
		cComand += ")" + ENTER

		If file (_sArqBat)
			_nHdl := fErase(_sArqBat)
			_nHdl := fCreate(_sArqBat, 0)
		Else
			_nHdl := fCreate(_sArqBat, 0)
		Endif

		fWrite(_nHdl, cComand)
		fClose(_nHdl)

		WinExec("X:\ERP\Protheus12_Teste\Protheus_data"+_sArqBat)
		sleep(500)		
	Next i 

Return	

Static Function Extrai()

	Local cComand	:= ""
	Local _nHdl		:= 0
	Local _sArqBat	:= ""
	Local cVendedor	:= ""
	Local path := "C:\Program Files (x86)\7-Zip\7z.exe"
	
	For i:= 2 to 23
		cVendedor := StrZero(i,3)
		If File(path)
			_sArqBat:= "\importa_aut\extrai.bat"

			cComand := '@echo off' + ENTER
			cComand += 'set filename=%%~nA' + ENTER
			cComand += 'for %%F in (X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\'+cVendedor+'\'+cVendedor+'*.zip) do (' + ENTER
			cComand += '	for %%A in (%%F) do ( ' + ENTER
			cComand += '		"' + path + '" -y x X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\'+cVendedor+'\%filename%.zip -oX:\ERP\Protheus12_Teste\Protheus_data\importa_aut\'+cVendedor+'\' + ENTER	
			cComand += '	)' + ENTER
			cComand += ')' + ENTER

			If file (_sArqBat)
				_nHdl := fErase(_sArqBat)
				_nHdl := fCreate(_sArqBat, 0)
			Else
				_nHdl := fCreate(_sArqBat, 0)
			Endif

			fWrite(_nHdl, cComand)
			fClose(_nHdl)

			WinExec("X:\ERP\Protheus12_Teste\Protheus_data"+_sArqBat)	
			sleep(500)	
		EndIf
	Next i 

Return	

Static Function Exclui()

	Local cComand	:= ""
	Local _nHdl		:= 0
	Local _sArqBat	:= ""
	Local cVendedor	:= ""

	For i:= 2 to 23
		cVendedor := StrZero(i,3)
		
		_sArqBat:= '\importa_aut\exclui.bat'
		cComand := '@echo off' + ENTER
		cComand += 'set filename=%%~nA' + ENTER
		cComand += 'set extension=%%~xA' + ENTER
		cComand += 'for %%F in (X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\'+cVendedor+'\*'+cVendedor+'*.*) do (' + ENTER
		cComand += '	for %%A in (%%F) do ( ' + ENTER
		cComand += '		if not "%extension%" == ".zip" if not "%extension%" == ".ZIP" ( 
		cComand += '		del  X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\'+cVendedor+'\%filename%%extension% ' + ENTER
		cComand += '		) ' + ENTER			
		cComand += '	)' + ENTER
		cComand += ')' + ENTER

		If file (_sArqBat)
			_nHdl := fErase(_sArqBat)
			_nHdl := fCreate(_sArqBat, 0)
		Else
			_nHdl := fCreate(_sArqBat, 0)
		Endif

		fWrite(_nHdl, cComand)
		fClose(_nHdl)

		WinExec("X:\ERP\Protheus12_Teste\Protheus_data"+_sArqBat)
		sleep(500)		
	Next i 

Return	

Static Function Renomeia()

	Local cComand	:= ""
	Local _nHdl		:= 0
	Local _sArqBat	:= ""
	Local cVendedor	:= ""

	For i:= 2 to 23
		cVendedor := StrZero(i,3)
		
		_sArqBat:= "\importa_aut\renomeia.bat"
		cComand := "@echo off" + ENTER
		cComand += "set filename=%%~nA" + ENTER
		cComand += "for %%F in (X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\"+cVendedor+"\*.zip) do (" + ENTER
		cComand += "	for %%A in (%%F) do ( " + ENTER
		cComand += "		ren X:\ERP\Protheus12_Teste\Protheus_data\importa_aut\"+cVendedor+"\%filename%.zip %filename%_ok "	
		cComand += "	)" + ENTER
		cComand += ")" + ENTER

		If file (_sArqBat)
			_nHdl := fErase(_sArqBat)
			_nHdl := fCreate(_sArqBat, 0)
		Else
			_nHdl := fCreate(_sArqBat, 0)
		Endif

		fWrite(_nHdl, cComand)
		fClose(_nHdl)

		WinExec("X:\ERP\Protheus12_Teste\Protheus_data"+_sArqBat)
		sleep(500)		
	Next i 


Return

Static Function Limpa()

	Local cComand	:= ""
	Local _nHdl		:= 0
	Local _sArqBat	:= ""

	_sArqBat:= "\importa_aut\limpa.bat"
	cComand := "@echo off" + ENTER
	cComand += "set filename=%%~nA" + ENTER
	cComand += "for %%F in (X:\ERP\Protheus12_Teste\Protheus_data\retorno_tst\*.*) do ( " + ENTER
	cComand += "	for %%A in (%%F) do ( " + ENTER
	cComand += "		del  X:\ERP\Protheus12_Teste\Protheus_data\retorno_tst\%filename%.zip "	
	cComand += "	)" + ENTER
	cComand += ")" + ENTER

	If file (_sArqBat)
		_nHdl := fErase(_sArqBat)
		_nHdl := fCreate(_sArqBat, 0)
	Else
		_nHdl := fCreate(_sArqBat, 0)
	Endif

	fWrite(_nHdl, cComand)
	fClose(_nHdl)

	WinExec("X:\ERP\Protheus12_Teste\Protheus_data"+_sArqBat)

Return

/*
oDwFtp := DW_FTP():New("FS") //FS = Full Soft

aPastas := oDwFtp:ListaArq("retorno_tst")

For nx:= 1 to len(aPastas)
cRota := Left(aPastas[nx][1],3)
cArquivo := aPastas[nx][1]
cFileOrg := "\importa\"+cRota+"\"+Alltrim(aPastas[nx][1])
cFileDest := "\importa_ok\"+cRota+"\"+Alltrim(aPastas[nx][1])

if File(cFileOrg)

//Move o arquivo para apasta importa ERRO, pois está duplicado
nRename := frename(cFileOrg  , ;
"\importa_erro\"+cRota+"\"+DTOS(Date())+"_"+Strtran(Time(),":","_")+"_"+Alltrim(cArquivo) )
Endif

_lRet := oDwFtp:Recebe("retorno_tst","\importa\"+cRota+"\", Alltrim(cArquivo))



if _lRet // OK , baixou o arquivo

//envia para a pasta retorno\baixados

_lRet := oDwFtp:Envia(cFileOrg, "retorno_tst\baixados", Alltrim(cArquivo))
If _lRet 

//deleta arquivos
// deleta arquivo no FTP para não ser mais processado	
_lRet := oDwFtp:Deleta("retorno_tst", Alltrim(cArquivo))
If !_lRet
loop // aborta este arquivo
Endif
Endif


//Descompacta arquivo
_sCommand := path7Zip+Space(1)+ "e -y"+Space(1)+ cCaminho+cFileOrg +Space(1)+"-o"+ cCaminho+"\importa\"+cRota
//EXECUTA COMPACTACAO MINIMIZADO
WaitRun(_sCommand,1)
//winexec ("cmd /c start " + _sCommand)



Endif

Next

//Chama a importação dos pedidos, pois todos já estão descompactados nas pastas de rotas




//Depois que importar... remove os arquivos .zip para p importa _ok
//move arquivo para pasta importa_ok
if File(cFileDest)

//Renomeia o arquivo na pasta importa oK, pois está duplicado
nRename := frename(cFileDest  , ;
"\importa_ok\"+cRota+"\"+DTOS(Date())+"_"+Strtran(Time(),":","_")+"_"+Alltrim(cArquivo) )
Endif

nRename := frename(cFileOrg  , cFileDest)

RESET ENVIRONMENT	
Return*/
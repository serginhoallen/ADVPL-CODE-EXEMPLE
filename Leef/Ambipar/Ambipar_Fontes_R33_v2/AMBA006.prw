#include 'protheus.ch'
#include 'parmtype.ch'

user function AMBA006()
	Local cCompName := ""
	Local cCompAutorizados := SuperGetMV('ZZ_TSSRST',,'') 
	Local nOpcao := 0
	Local 	cEmailPara	:= ""
	Local 	cFrom 		:= ""
	Local cCompIP		:= GetClientIP()
	Local 	cUsuST9		:= ""
	Private cHtmlEmail	:= ""


    cEmailPara	:= SuperGetMV("ZZ_TSSREM",,'wanderson.torrezan@ambipar.com;juliano.bariceli@ambipar.com')
    cFrom 		:= fGetInfoU(RetCodUsr(),14)
    cUsuST9		:= AllTrim(UsrRetName(RetCodUsr()))
		 
	cCompName := GetComputerName()
	 
	cHtmlEmail := '<html>'
	cHtmlEmail += '<head>'
	cHtmlEmail += '<meta http-equiv="Content-Language" content="en-us">'
	cHtmlEmail += '<meta http-equiv="Content-Type"'
	cHtmlEmail += 'content="text/html; charset=iso-8859-1">'
	cHtmlEmail += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cHtmlEmail += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
	cHtmlEmail += '<title>Status Aprovação de Pedido</title>'
	cHtmlEmail	+=	'<style type="text/css">' 																																		 
	cHtmlEmail +=  '.auto-style1 {'
	cHtmlEmail +=  '	font-family: Arial;'
	cHtmlEmail +=  '	font-size: xx-small;'
	cHtmlEmail +=  '}'
	cHtmlEmail	+=	'.TarjaTopoCor {' 																															 
	cHtmlEmail	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.texto-layer {' 																																 
	cHtmlEmail	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.titulo {' 																																	 
	cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.texto {' 																																		 
	cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'</style>' 	
	cHtmlEmail += '</head>'
	cHtmlEmail += '<!--<body '
	cHtmlEmail += 'bgcolor="#FFFFFF" bgproperties="fixed"> -->'
	 
	if cCompName $ cCompAutorizados
	
		Define MsDialog oDlg1 Title OemToAnsi( "Reinicialização dos serviços do TSS") From 15 , 30 To 25,75 Of oMainwnd 
	
		Activate MsDialog oDlg1 On Init EnchoiceBar( oDlg1 , ;
													{ | | nOpcao := 1 , oDlg1:End()  } , ; //Confirmar
													{ | | oDlg1:End() } )//Cancelar
	
		If nOpcao == 1
			Processa( { || fReiniciaTSS( ) } )
			cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, reinicialização de TSS Realizada.</font><br><br>'
			MsgAlert( 'Rotina finalizada.', 'AMBA006 - Reinicialização do TSS' )
		else
			cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, reinicialização de TSS por computador autorizado Cancelada pelo usuário antes da execução.</font><br><br>'
			MsgAlert( 'Rotina cancelada.', 'AMBA006 - Reinicialização do TSS' )
		Endif
	
	else
		cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, Tentativa de reinicialização de TSS por computador não autorizado.</font><br><br>'
		MsgAlert( 'Estação de trabalho não autorizada a executar esta rotina.', 'AMBA006 - Reinicialização do TSS' )
	endif
	
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Computador  : ' + AllTrim(cCompName) + '</font><br><br>'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">IP : ' + AllTrim(cCompIP) + '</font><br><br>'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Usuário Protheus : ' + cUsuST9 + '</font><br><br>'
	cHtmlEmail	+=	'</body>' 																																		 
	cHtmlEmail	+=	'</html>'
	
	U_AmbEmail(cFrom,cEmailPara,"",'',cHtmlEmail,"*** Reinicialização do TSS ***  [AMBA006]",Nil)
	
return

Static function fReiniciaTSS()
	Local cCommand := SuperGetMV('ZZ_TSSCMD',,"")  
	Local lWait := .F. 
	Local cPath := SuperGetMV('ZZ_TSSPAT',,"") //"E:\Protheus12_prd\Protheus_Data\Ambipar\"
	local nI := 1
	WaitRunSrv( @cCommand , @lWait , @cPath )
	
	// exibe regua de processamento de 67 segundos para aguardar queda do serviço do TSS
	// sendo pausa de 60 segundos para o net stop e 5 segundos para o taskkill
	// alem de 2 segundos extras para entrada das rotinas em processamento
	ProcRegua(67)
	for nI := 1 to 67
	 	IncProc("Parando serviço do TSS...")
		Sleep( 1000 ) // Para o processamento por 1 segundo
    next nI
    
	// exibe regua de processamento de 10 segundos para aguardar subida do serviço do TSS
	ProcRegua(10)
	for nI := 1 to 10
	 	IncProc("Iniciando serviço do TSS...")
		Sleep( 1000 ) // Para o processamento por 1 segundo
    next nI
    
return

STATIC FUNCTION fGetInfoU(cCodUser,nOP)   
	Local aInfo 	:= {}
	Local cRet		:= ""

	PswOrder(1)
	If PswSeek( cCodUser, .T. )  
		aInfo := PswRet(1)
	EndIf

	If Len(aInfo) > 0
		cRet := aInfo[01,nOP]
	EndIf

Return(cRet)


#INCLUDE "TOTVS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'parmtype.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FILEIO.CH'
#INCLUDE 'SHELL.CH'


/*/{Protheus.doc} WebEng
Exemplo de abertura de página WEB ou estática com TWebEngine()
@type function
@version 12.1.25
@author Jorge Alberto
@since 30/06/2021
@obs Pequenas alterações e adaptações feitas por Daniel Atilio
/*/

User Function LfMaps()
	Local aArea := GetArea()
	HTML()
	RestArea(aArea)
Return

/*/{Protheus.doc} HTML
Página HTML local
@type function
@version 12.1.25
@author Jorge Alberto
@since 30/06/2021
@obs Pequenas alterações e adaptações feitas por Daniel Atilio
/*/

Static Function HTML()
	Local aSize       := MsAdvSize()
	Local nPort       := 0
    Local cPastaTmp   := GetTempPath(.T., .F.)
	Local cHtml       := ''
	Local cArqHtml       := ''
	Local oModal
	Local oWebEngine
	//Local cBaseUrl := "https://www.w3schools.com/html/"
	// Local cConteudo:= ''
	// Local cNomeHtm := ''
	// Local oWriter := Nil
	Private oWebChannel := Nil
	cConteudo   :=LFGGMPS1()
	cNomeHtm    := "TWB"+fWTIMESTAMP(1)+".html"
	cHtml       := LFGGMPS1() // cConteudo cPasta + cNomeHtm
	cArqHtml :=  cPastaTmp + cNomeHtm
	oWriter := FWFileWriter():New( cArqHtml, .T.)
	If oWriter:Exists()
		oWriter:Erase()
	EndIf
	If !oWriter:Create()
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "WorkLog com medição estornada")
		Return
	Endif
	If !oWriter:Write(cConteudo)
		MsgAlert('Erro ao criar o arquivo, problema de escrita', "WorkLog com medição estornada")
		Return
	Endif
	oWriter:Close()
	//Se o arquivo não existir, cria um vazio
	If ! File(cArqHtml)
		MemoWrite(cArqHtml, "<h1>Arquivo não encontrado!</h1>")
	EndIf
    ShellExecute('open',cArqHtml,"","",SW_NORMAL)

	//Cria a dialog
	oModal := MSDialog():New(aSize[7],0,aSize[6],aSize[5], "Lendo "+cArqHtml,,,,,,,,,.T./*lPixel*/)
	oWebChannel := TWebChannel():New()
	//Prepara o conector
	nPort := oWebChannel:connect()

	//Cria o componente que irá carregar o arquivo local
	oWebEngine := TWebEngine():New(oModal, 0, 0, 100, 100,/*cUrl*/, nPort)
    oWebEngine:ClearCache()
	oWebEngine:bJsConMsg := {|self, cLevel, cMessage, cLine, cSource| conout("Level: " + cLevel + " Message: " + cMessage + " Line: " + cLine + " Source: " + cSource), FWAlertWarning("Level: " + cLevel + CRLF + " Message: " + cMessage + CRLF + " Line: " + cLine + CRLF + " Source: " + cSource, "Bugou JS  ") }
	oWebEngine:bLoadFinished := {|self, url| FWAlertWarning("Fim do carregamento da pagina " + url,"Msg retorno Tweb JS  ") }
	//	if lLeHTm
	//		oWebEngine:setHtml(cHtml)
	//	else
		oWebEngine:navigate(cArqHtml)
	//	endif
	oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT
	oModal:Activate()
	oWebChannel:disconnect()
	FreeObj(oWebEngine)
	FreeObj(oWebChannel)
Return

Static Function LFGGMPS()
	Local cVarHtml:='<!DOCTYPE html> '
	cVarHtml+='<html> '
	cVarHtml+='  <head> '
	cVarHtml+='    <title>Markers By Leef</title> '
	cVarHtml+='    <script async src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCcvK8SEKG768SKBMMYYReLl_XgtB3wkTU&callback=console.debug&libraries=maps,marker&v=beta">'
	cVarHtml+='    </script> '
	cVarHtml+='    <style> '
	cVarHtml+='      /* Always set the map height explicitly to define the size of the div '
	cVarHtml+='       * element that contains the map. */ '
	cVarHtml+='      gmp-map { '
	cVarHtml+='        height: 100%; '
	cVarHtml+='      } '
	cVarHtml+='      /* Optional: Makes the sample page fill the window. */ '
	cVarHtml+='      html, '
	cVarHtml+='      body { '
	cVarHtml+='        height: 100%; '
	cVarHtml+='        margin: 0; '
	cVarHtml+='        padding: 0; '
	cVarHtml+='      } '
	cVarHtml+='    </style> '
	cVarHtml+='  </head> '
	cVarHtml+='  <body> '
	cVarHtml+='   <gmp-map center="-30.007884979248047,-51.18727111816406" zoom="4" map-id="AXMAP_ID"> '
	cVarHtml+='    <gmp-advanced-marker position="-30.007884979248047,-51.18727111816406" title="Assis"> '
	cVarHtml+='    </gmp-advanced-marker> '
	cVarHtml+='    <gmp-advanced-marker position="-30.009575061554532, -51.19243475745652" title="MidPath"> '
	cVarHtml+='    </gmp-advanced-marker> '
	cVarHtml+='    <gmp-advanced-marker position="-30.017672403054462, -51.19714484696808" title="Leef"> '
	cVarHtml+='    </gmp-advanced-marker> '
	cVarHtml+='   </gmp-map> '
	cVarHtml+='  </body> '
	cVarHtml+='</html> '
return(cVarHtml)

Static Function LFGGMPS1()
	Local cVarHtml:='<!DOCTYPE html>'
	cVarHtml+='<html><head>
	cVarHtml+='<title>Leef Maps by Google</title>'
	cVarHtml+='<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyCcvK8SEKG768SKBMMYYReLl_XgtB3wkTU&callback=console.debug&libraries=maps,marker&v=beta"></script>'
	cVarHtml+='<style>'
	cVarHtml+='gmp-map {'
	cVarHtml+='height: 100%;}'
	cVarHtml+='html,'
	cVarHtml+='body {'
	cVarHtml+='height: 100%;'
	cVarHtml+='margin: 1;'
	cVarHtml+='padding: 1;}'
	cVarHtml+='</style>'
	cVarHtml+='</head>'
	cVarHtml+='<body>'
	cVarHtml+='<gmp-map center="-30.007884979248047,-51.18727111816406" zoom="14" map-id="DEMO_MAP_ID" style="height: 400px">'
	cVarHtml+='<gmp-advanced-marker position="-30.007884979248047, -51.18727111816406" title="Assis <br>Home" ></gmp-advanced-marker>'
	cVarHtml+='<gmp-advanced-marker position="-30.009575061554532, -51.19243475745652" title="MidPath" ></gmp-advanced-marker>'
	cVarHtml+='<gmp-advanced-marker position="-30.017672403054462, -51.19714484696808" title="Leef" ></gmp-advanced-marker>'
	cVarHtml+='</gmp-map>'
	cVarHtml+='</body>'
	cVarHtml+='</html>'
Return(cVarHtml)
//	cVarHtml+='<gmp-advanced-marker position="-30.007884979248047,-51.18727111816406" title="My location"></gmp-advanced-marker>'


/// 	FWAlertError("Mensagem de erro", "Título FWAlertError")
/// 	FWAlertExitPage("Mensagem de navegação de página", "Título FWAlertExitPage")
/// 	FWAlertHelp("Mensagem do problema", "Mensagem da solução - FWAlertHelp")
/// 	FWAlertInfo("Mensagem informativa", "Título FWAlertInfo")
/// 	FWAlertNoYes("Mensagem de pergunta Não / Sim", "Título FWAlertNoYes")
/// 	FWAlertSuccess("Mensagem de sucesso", "Título FWAlertSuccess")
/// 	FWAlertWarning("Mensagem de aviso", "Título FWAlertWarning")
/// 	FWAlertYesNo("Mensagem de pergunta Sim / Não", "Título FWAlertYesNo")




// Method Install( aApp, aCompany ) Class BCInstaller
// 	Local cMsg      := ""
// 
// 	Private oProcess:=nil
// 	Default aApp := {}
// 
// 	If Len( aApp ) > 0
// 		
// 		conout(STR0008 + Time()) //"Inicio do processo do BCInstaller as"
// 	
// 		oProcess := MsNewProcess():New({|| (::lExecution := ::Init( aApp, aCompany ),  cMsg := ::ClientInfo(), Iif( ::lExecution, MsgInfo(cMsg, STR0039), MsgAlert(cMsg, STR0039)))}, STR0004, "Preparando dados",.F. ) // Instalação concluida com sucesso.## Totvs Carol ## Instalação Totvs Carol ## Gerando views, aguarde.....
// 		oProcess:Activate()
// 		conout(STR0009 + Time())	//"Fim do processo do BCInstaller as"	
// 	
// 	EndIf
// Return Nil
// 


Static Function WebTracK(cIdEntrega,cUrlTrack,aREtCnd)
	Local aSize       := MsAdvSize()
	Local nPort       := 0
	Local oModal
	Local oWebEngine
	Local oFWLayer

	Local oPBROWSE
	Local oPINFORM
	Default aRetCnd := {}

	Private oWebChannel := Nil
	oModal := MSDialog():New(aSize[7],0,aSize[6],aSize[5], "Tracking Entrega "+cIdEntrega ,,,,,,,,,.T./*lPixel*/)
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oModal,.T. )
	oFWLayer:addCollumn( "Coluni", 100, .F. )
	oFWLayer:addWindow( 'Coluni' , "ESQBRWO","Tranking" , 100, .T., .F.) 
	oFWLayer:addWindow( 'Coluni' , "DIRINFO","Informação" , 100, .T., .F.)
	oPBROWSE   := oFWLayer:getWinPanel('Coluni',"ESQBRWO")
	oPINFORM   := oFWLayer:getWinPanel('Coluni',"DIRINFO")
	oWebChannel := TWebChannel():New()
	nPort := oWebChannel:connect()
	oWebEngine := TWebEngine():New(oPBROWSE, 0, 0,  oPBROWSE:nWidth, oPBROWSE:nHeight,/*cUrl*/, nPort)
  //  TWebEngine():New(oPnlAux,0, 0, oPnlAux:nWidth, oPnlAux:nHeight, aControl[6, nX])

	oWebEngine:ClearCache()
	oWebEngine:bJsConMsg := {|self, cLevel, cMessage, cLine, cSource| conout("Level: " + cLevel + " Message: " + cMessage + " Line: " + cLine + " Source: " + cSource) }
	//oWebEngine:bLoadFinished := {|self, url| FWAlertWarning("Fim do carregamento da pagina " + url,"Msg retorno Tweb JS  ") }
	oWebEngine:navigate(cUrlTrack)
	oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT
	oModal:Activate()
	oWebChannel:disconnect()
	FreeObj(oWebEngine)
	FreeObj(oWebChannel)
	FreeObj(oModal)
Return

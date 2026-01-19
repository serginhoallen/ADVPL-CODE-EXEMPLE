#include "protheus.ch"
#include "totvs.ch"
#include "tbiconn.ch"

user Function WEB()
	Local aSize       := MsAdvSize()
	Local nPort       := 0
	//Local cUrl        := "https://restrito.waydatasolution.com.br/waydsui/senchamvc/Cliente/RoadWay/Index.aspx?vs=4.38.27"
	Local cUrl        := "https://rastreamento.correios.com.br/app/index.php"
	Local oModal
	Local oWebEngine
	Private oWebChannel := TWebChannel():New()

	//Cria a dialog
	oModal := MSDialog():New(aSize[7],0,aSize[6],aSize[5], "WayData",,,,,,,,,.T./*lPixel*/)

	//Prepara o conector
	nPort := oWebChannel::connect()

	//Cria o componente que irá carregar a url
	oWebEngine := TWebEngine():New(oModal, 0, 0, 100, 100,/*cUrl*/, nPort)
	oWebEngine:bLoadFinished := {|self, url|  jsToAdvpl(self,codeType,codeContent) /*conout("Fim do carregamento da pagina " + url)*/ }
	oWebEngine:navigate(cUrl)
	oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT
	oModal:Activate()

Return


static function jsToAdvpl(self,codeType,codeContent)
	if codeType == "page_started"
		msgAlert(codeContent)
	endif
return

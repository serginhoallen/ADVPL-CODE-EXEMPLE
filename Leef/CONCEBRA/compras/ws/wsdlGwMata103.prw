#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://200.174.238.199:80/ws/WSGWMATA103.apw?WSDL
Gerado em        10/05/17 16:44:55
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _UZZLJLD ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSGWMATA103
------------------------------------------------------------------------------- */

WSCLIENT WSWSGWMATA103

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GWMATA103

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSGWDADOS                AS WSGWMATA103_GWNOTA
	WSDATA   cGWMATA103RESULT          AS string

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSGWNOTA                 AS WSGWMATA103_GWNOTA

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSGWMATA103
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20170624 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSGWMATA103
	::oWSGWDADOS         := WSGWMATA103_GWNOTA():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSGWNOTA          := ::oWSGWDADOS
Return

WSMETHOD RESET WSCLIENT WSWSGWMATA103
	::oWSGWDADOS         := NIL 
	::cGWMATA103RESULT   := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSGWNOTA          := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSGWMATA103
Local oClone := WSWSGWMATA103():New()
	oClone:_URL          := ::_URL 
	oClone:oWSGWDADOS    :=  IIF(::oWSGWDADOS = NIL , NIL ,::oWSGWDADOS:Clone() )
	oClone:cGWMATA103RESULT := ::cGWMATA103RESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSGWNOTA     := oClone:oWSGWDADOS
Return oClone

// WSDL Method GWMATA103 of Service WSWSGWMATA103

WSMETHOD GWMATA103 WSSEND oWSGWDADOS WSRECEIVE cGWMATA103RESULT WSCLIENT WSWSGWMATA103
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GWMATA103 xmlns="http://172.25.1.23:8081/ws/">'
cSoap += WSSoapValue("GWDADOS", ::oWSGWDADOS, oWSGWDADOS , "GWNOTA", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</GWMATA103>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.25.1.23:8081/ws/GWMATA103",; 
	"DOCUMENT","http://172.25.1.23:8081/ws/",,"1.031217",; 
	"http://172.25.1.23:8081/ws/WSGWMATA103.apw")

::Init()
::cGWMATA103RESULT   :=  WSAdvValue( oXmlRet,"_GWMATA103RESPONSE:_GWMATA103RESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure GWNOTA

WSSTRUCT WSGWMATA103_GWNOTA
	WSDATA   oWSAGWITENS               AS WSGWMATA103_ARRAYOFGWITEM
	WSDATA   cF1_CHVNFE                AS string
	WSDATA   cF1_COND                  AS string
	WSDATA   cF1_DOC                   AS string
	WSDATA   dF1_EMISSAO               AS date
	WSDATA   cF1_ESPECIE               AS string
	WSDATA   cF1_FILIAL                AS string
	WSDATA   cF1_FORMUL                AS string
	WSDATA   cF1_FORNECE               AS string
	WSDATA   cF1_LOJA                  AS string
	WSDATA   cF1_SERIE                 AS string
	WSDATA   cF1_TIPO                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSGWMATA103_GWNOTA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSGWMATA103_GWNOTA
Return

WSMETHOD CLONE WSCLIENT WSGWMATA103_GWNOTA
	Local oClone := WSGWMATA103_GWNOTA():NEW()
	oClone:oWSAGWITENS          := IIF(::oWSAGWITENS = NIL , NIL , ::oWSAGWITENS:Clone() )
	oClone:cF1_CHVNFE           := ::cF1_CHVNFE
	oClone:cF1_COND             := ::cF1_COND
	oClone:cF1_DOC              := ::cF1_DOC
	oClone:dF1_EMISSAO          := ::dF1_EMISSAO
	oClone:cF1_ESPECIE          := ::cF1_ESPECIE
	oClone:cF1_FILIAL           := ::cF1_FILIAL
	oClone:cF1_FORMUL           := ::cF1_FORMUL
	oClone:cF1_FORNECE          := ::cF1_FORNECE
	oClone:cF1_LOJA             := ::cF1_LOJA
	oClone:cF1_SERIE            := ::cF1_SERIE
	oClone:cF1_TIPO             := ::cF1_TIPO
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSGWMATA103_GWNOTA
	Local cSoap := ""
	cSoap += WSSoapValue("AGWITENS", ::oWSAGWITENS, ::oWSAGWITENS , "ARRAYOFGWITEM", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_CHVNFE", ::cF1_CHVNFE, ::cF1_CHVNFE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_COND", ::cF1_COND, ::cF1_COND , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_DOC", ::cF1_DOC, ::cF1_DOC , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_EMISSAO", ::dF1_EMISSAO, ::dF1_EMISSAO , "date", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_ESPECIE", ::cF1_ESPECIE, ::cF1_ESPECIE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_FILIAL", ::cF1_FILIAL, ::cF1_FILIAL , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_FORMUL", ::cF1_FORMUL, ::cF1_FORMUL , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_FORNECE", ::cF1_FORNECE, ::cF1_FORNECE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_LOJA", ::cF1_LOJA, ::cF1_LOJA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_SERIE", ::cF1_SERIE, ::cF1_SERIE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("F1_TIPO", ::cF1_TIPO, ::cF1_TIPO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure ARRAYOFGWITEM

WSSTRUCT WSGWMATA103_ARRAYOFGWITEM
	WSDATA   oWSGWITEM                 AS WSGWMATA103_GWITEM OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSGWMATA103_ARRAYOFGWITEM
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSGWMATA103_ARRAYOFGWITEM
	::oWSGWITEM            := {} // Array Of  WSGWMATA103_GWITEM():New()
Return

WSMETHOD CLONE WSCLIENT WSGWMATA103_ARRAYOFGWITEM
	Local oClone := WSGWMATA103_ARRAYOFGWITEM():NEW()
	oClone:oWSGWITEM := NIL
	If ::oWSGWITEM <> NIL 
		oClone:oWSGWITEM := {}
		aEval( ::oWSGWITEM , { |x| aadd( oClone:oWSGWITEM , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSGWMATA103_ARRAYOFGWITEM
	Local cSoap := ""
	aEval( ::oWSGWITEM , {|x| cSoap := cSoap  +  WSSoapValue("GWITEM", x , x , "GWITEM", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

// WSDL Data Structure GWITEM

WSSTRUCT WSGWMATA103_GWITEM
	WSDATA   cD1_CC                    AS string
	WSDATA   cD1_CLVL                  AS string
	WSDATA   cD1_COD                   AS string
	WSDATA   cD1_CONTA                 AS string
	WSDATA   cD1_ITEM                  AS string
	WSDATA   cD1_ITEMCTA               AS string
	WSDATA   cD1_LOCAL                 AS string
	WSDATA   cD1_OBS                   AS string
	WSDATA   nD1_QUANT                 AS float
	WSDATA   cD1_TES                   AS string
	WSDATA   nD1_TOTAL                 AS float
	WSDATA   cD1_UM                    AS string
	WSDATA   nD1_VUNIT                 AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSGWMATA103_GWITEM
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSGWMATA103_GWITEM
Return

WSMETHOD CLONE WSCLIENT WSGWMATA103_GWITEM
	Local oClone := WSGWMATA103_GWITEM():NEW()
	oClone:cD1_CC               := ::cD1_CC
	oClone:cD1_CLVL             := ::cD1_CLVL
	oClone:cD1_COD              := ::cD1_COD
	oClone:cD1_CONTA            := ::cD1_CONTA
	oClone:cD1_ITEM             := ::cD1_ITEM
	oClone:cD1_ITEMCTA          := ::cD1_ITEMCTA
	oClone:cD1_LOCAL            := ::cD1_LOCAL
	oClone:cD1_OBS              := ::cD1_OBS
	oClone:nD1_QUANT            := ::nD1_QUANT
	oClone:cD1_TES              := ::cD1_TES
	oClone:nD1_TOTAL            := ::nD1_TOTAL
	oClone:cD1_UM               := ::cD1_UM
	oClone:nD1_VUNIT            := ::nD1_VUNIT
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSGWMATA103_GWITEM
	Local cSoap := ""
	cSoap += WSSoapValue("D1_CC", ::cD1_CC, ::cD1_CC , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_CLVL", ::cD1_CLVL, ::cD1_CLVL , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_COD", ::cD1_COD, ::cD1_COD , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_CONTA", ::cD1_CONTA, ::cD1_CONTA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_ITEM", ::cD1_ITEM, ::cD1_ITEM , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_ITEMCTA", ::cD1_ITEMCTA, ::cD1_ITEMCTA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_LOCAL", ::cD1_LOCAL, ::cD1_LOCAL , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_OBS", ::cD1_OBS, ::cD1_OBS , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_QUANT", ::nD1_QUANT, ::nD1_QUANT , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_TES", ::cD1_TES, ::cD1_TES , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_TOTAL", ::nD1_TOTAL, ::nD1_TOTAL , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_UM", ::cD1_UM, ::cD1_UM , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("D1_VUNIT", ::nD1_VUNIT, ::nD1_VUNIT , "float", .T. , .F., 0 , NIL, .F.,.F.) 
Return cSoap



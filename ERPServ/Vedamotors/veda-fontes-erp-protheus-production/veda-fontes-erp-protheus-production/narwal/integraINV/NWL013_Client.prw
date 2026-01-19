#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"

/* ===============================================================================
WSDL Location    http://172.50.37.221:99/wsbenassi/NWL_INTEGRAINV.apw?WSDL
Gerado em        09/06/18 14:04:38
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _PBNTPKX ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRAINV
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRAINV

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DELBXA_INV
	WSMETHOD DEL_INV
	WSMETHOD PUTBXA_INV
	WSMETHOD PUT_INV

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSITENS                  AS NWL_INTEGRAINV_NWLINVOICE
	WSDATA   oWSDELBXA_INVRESULT       AS NWL_INTEGRAINV_RETINV
	WSDATA   oWSDEL_INVRESULT          AS NWL_INTEGRAINV_RETINV
	WSDATA   oWSPUTBXA_INVRESULT       AS NWL_INTEGRAINV_RETINV
	WSDATA   oWSPUT_INVRESULT          AS NWL_INTEGRAINV_RETINV

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSNWLINVOICE             AS NWL_INTEGRAINV_NWLINVOICE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRAINV
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20180425 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRAINV
	::oWSITENS           := NWL_INTEGRAINV_NWLINVOICE():New()
	::oWSDELBXA_INVRESULT := NWL_INTEGRAINV_RETINV():New()
	::oWSDEL_INVRESULT   := NWL_INTEGRAINV_RETINV():New()
	::oWSPUTBXA_INVRESULT := NWL_INTEGRAINV_RETINV():New()
	::oWSPUT_INVRESULT   := NWL_INTEGRAINV_RETINV():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNWLINVOICE      := ::oWSITENS
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRAINV
	::oWSITENS           := NIL 
	::oWSDELBXA_INVRESULT := NIL 
	::oWSDEL_INVRESULT   := NIL 
	::oWSPUTBXA_INVRESULT := NIL 
	::oWSPUT_INVRESULT   := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNWLINVOICE      := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRAINV
Local oClone := WSNWL_INTEGRAINV():New()
	oClone:_URL          := ::_URL 
	oClone:oWSITENS      :=  IIF(::oWSITENS = NIL , NIL ,::oWSITENS:Clone() )
	oClone:oWSDELBXA_INVRESULT :=  IIF(::oWSDELBXA_INVRESULT = NIL , NIL ,::oWSDELBXA_INVRESULT:Clone() )
	oClone:oWSDEL_INVRESULT :=  IIF(::oWSDEL_INVRESULT = NIL , NIL ,::oWSDEL_INVRESULT:Clone() )
	oClone:oWSPUTBXA_INVRESULT :=  IIF(::oWSPUTBXA_INVRESULT = NIL , NIL ,::oWSPUTBXA_INVRESULT:Clone() )
	oClone:oWSPUT_INVRESULT :=  IIF(::oWSPUT_INVRESULT = NIL , NIL ,::oWSPUT_INVRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSNWLINVOICE := oClone:oWSITENS
Return oClone

// WSDL Method DELBXA_INV of Service WSNWL_INTEGRAINV

WSMETHOD DELBXA_INV WSSEND oWSITENS WSRECEIVE oWSDELBXA_INVRESULT WSCLIENT WSNWL_INTEGRAINV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DELBXA_INV xmlns="http://integracao.totvs.com.br/NWL_INTEGRAINV">'
cSoap += WSSoapValue("ITENS", ::oWSITENS, oWSITENS , "NWLINVOICE", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</DELBXA_INV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAINV/DELBXA_INV",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAINV",,"1.031217",; 
	"http://172.50.37.221:99/wsbenassi/NWL_INTEGRAINV.apw")

::Init()
::oWSDELBXA_INVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DELBXA_INVRESPONSE:_DELBXA_INVRESULT","RETINV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method DEL_INV of Service WSNWL_INTEGRAINV

WSMETHOD DEL_INV WSSEND oWSITENS WSRECEIVE oWSDEL_INVRESULT WSCLIENT WSNWL_INTEGRAINV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_INV xmlns="http://integracao.totvs.com.br/NWL_INTEGRAINV">'
cSoap += WSSoapValue("ITENS", ::oWSITENS, oWSITENS , "NWLINVOICE", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</DEL_INV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAINV/DEL_INV",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAINV",,"1.031217",; 
	"http://172.50.37.221:99/wsbenassi/NWL_INTEGRAINV.apw")

::Init()
::oWSDEL_INVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_INVRESPONSE:_DEL_INVRESULT","RETINV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUTBXA_INV of Service WSNWL_INTEGRAINV

WSMETHOD PUTBXA_INV WSSEND oWSITENS WSRECEIVE oWSPUTBXA_INVRESULT WSCLIENT WSNWL_INTEGRAINV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUTBXA_INV xmlns="http://integracao.totvs.com.br/NWL_INTEGRAINV">'
cSoap += WSSoapValue("ITENS", ::oWSITENS, oWSITENS , "NWLINVOICE", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</PUTBXA_INV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAINV/PUTBXA_INV",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAINV",,"1.031217",; 
	"http://172.50.37.221:99/wsbenassi/NWL_INTEGRAINV.apw")

::Init()
::oWSPUTBXA_INVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUTBXA_INVRESPONSE:_PUTBXA_INVRESULT","RETINV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_INV of Service WSNWL_INTEGRAINV

WSMETHOD PUT_INV WSSEND oWSITENS WSRECEIVE oWSPUT_INVRESULT WSCLIENT WSNWL_INTEGRAINV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_INV xmlns="http://integracao.totvs.com.br/NWL_INTEGRAINV">'
cSoap += WSSoapValue("ITENS", ::oWSITENS, oWSITENS , "NWLINVOICE", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</PUT_INV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAINV/PUT_INV",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAINV",,"1.031217",; 
	"http://172.50.37.221:99/wsbenassi/NWL_INTEGRAINV.apw")

::Init()
::oWSPUT_INVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_INVRESPONSE:_PUT_INVRESULT","RETINV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure NWLINVOICE

WSSTRUCT NWL_INTEGRAINV_NWLINVOICE
	WSDATA   oWSITEM                   AS NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	WSDATA   cPROCESSO                 AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_NWLINVOICE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_NWLINVOICE
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_NWLINVOICE
	Local oClone := NWL_INTEGRAINV_NWLINVOICE():NEW()
	oClone:oWSITEM              := IIF(::oWSITEM = NIL , NIL , ::oWSITEM:Clone() )
	oClone:cPROCESSO            := ::cPROCESSO
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_INTEGRAINV_NWLINVOICE
	Local cSoap := ""
	cSoap += WSSoapValue("ITEM", ::oWSITEM, ::oWSITEM , "ARRAYOFITEMINVOICE", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, ::cPROCESSO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure RETINV

WSSTRUCT NWL_INTEGRAINV_RETINV
	WSDATA   oWSITEMRET                AS NWL_INTEGRAINV_ARRAYOFITENSRETINV
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_RETINV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_RETINV
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_RETINV
	Local oClone := NWL_INTEGRAINV_RETINV():NEW()
	oClone:oWSITEMRET           := IIF(::oWSITEMRET = NIL , NIL , ::oWSITEMRET:Clone() )
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAINV_RETINV
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ITEMRET","ARRAYOFITENSRETINV",NIL,"Property oWSITEMRET as s0:ARRAYOFITENSRETINV on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSITEMRET := NWL_INTEGRAINV_ARRAYOFITENSRETINV():New()
		::oWSITEMRET:SoapRecv(oNode1)
	EndIf
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFITEMINVOICE

WSSTRUCT NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	WSDATA   oWSITEMINVOICE            AS NWL_INTEGRAINV_ITEMINVOICE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	::oWSITEMINVOICE       := {} // Array Of  NWL_INTEGRAINV_ITEMINVOICE():New()
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	Local oClone := NWL_INTEGRAINV_ARRAYOFITEMINVOICE():NEW()
	oClone:oWSITEMINVOICE := NIL
	If ::oWSITEMINVOICE <> NIL 
		oClone:oWSITEMINVOICE := {}
		aEval( ::oWSITEMINVOICE , { |x| aadd( oClone:oWSITEMINVOICE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_INTEGRAINV_ARRAYOFITEMINVOICE
	Local cSoap := ""
	aEval( ::oWSITEMINVOICE , {|x| cSoap := cSoap  +  WSSoapValue("ITEMINVOICE", x , x , "ITEMINVOICE", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFITENSRETINV

WSSTRUCT NWL_INTEGRAINV_ARRAYOFITENSRETINV
	WSDATA   oWSITENSRETINV            AS NWL_INTEGRAINV_ITENSRETINV OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_ARRAYOFITENSRETINV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_ARRAYOFITENSRETINV
	::oWSITENSRETINV       := {} // Array Of  NWL_INTEGRAINV_ITENSRETINV():New()
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_ARRAYOFITENSRETINV
	Local oClone := NWL_INTEGRAINV_ARRAYOFITENSRETINV():NEW()
	oClone:oWSITENSRETINV := NIL
	If ::oWSITENSRETINV <> NIL 
		oClone:oWSITENSRETINV := {}
		aEval( ::oWSITENSRETINV , { |x| aadd( oClone:oWSITENSRETINV , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAINV_ARRAYOFITENSRETINV
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITENSRETINV","ITENSRETINV",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSITENSRETINV , NWL_INTEGRAINV_ITENSRETINV():New() )
			::oWSITENSRETINV[len(::oWSITENSRETINV)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ITEMINVOICE

WSSTRUCT NWL_INTEGRAINV_ITEMINVOICE
	WSDATA   cAGENCIA                  AS string OPTIONAL
	WSDATA   cBANCO                    AS string OPTIONAL
	WSDATA   cCHAVE                    AS string OPTIONAL
	WSDATA   cCONTA                    AS string OPTIONAL
	WSDATA   cDATABAIXA                AS string OPTIONAL
	WSDATA   cDATAVENCIMENTO           AS string OPTIONAL
	WSDATA   cEMISSAO                  AS string OPTIONAL
	WSDATA   cFORNECEDOR               AS string OPTIONAL
	WSDATA   cHISTORICO                AS string OPTIONAL
	WSDATA   cMOEDA                    AS string OPTIONAL
	WSDATA   cMOTIVOBAIXA              AS string OPTIONAL
	WSDATA   cNUMEROCONTRATO           AS string OPTIONAL
	WSDATA   cNUMEROTITULO             AS string OPTIONAL
	WSDATA   cORDEM                    AS string OPTIONAL
	WSDATA   cPARCELA                  AS string OPTIONAL
	WSDATA   nTAXAMOEDA                AS float OPTIONAL
	WSDATA   nVALOR                    AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_ITEMINVOICE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_ITEMINVOICE
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_ITEMINVOICE
	Local oClone := NWL_INTEGRAINV_ITEMINVOICE():NEW()
	oClone:cAGENCIA             := ::cAGENCIA
	oClone:cBANCO               := ::cBANCO
	oClone:cCHAVE               := ::cCHAVE
	oClone:cCONTA               := ::cCONTA
	oClone:cDATABAIXA           := ::cDATABAIXA
	oClone:cDATAVENCIMENTO      := ::cDATAVENCIMENTO
	oClone:cEMISSAO             := ::cEMISSAO
	oClone:cFORNECEDOR          := ::cFORNECEDOR
	oClone:cHISTORICO           := ::cHISTORICO
	oClone:cMOEDA               := ::cMOEDA
	oClone:cMOTIVOBAIXA         := ::cMOTIVOBAIXA
	oClone:cNUMEROCONTRATO      := ::cNUMEROCONTRATO
	oClone:cNUMEROTITULO        := ::cNUMEROTITULO
	oClone:cORDEM               := ::cORDEM
	oClone:cPARCELA             := ::cPARCELA
	oClone:nTAXAMOEDA           := ::nTAXAMOEDA
	oClone:nVALOR               := ::nVALOR
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_INTEGRAINV_ITEMINVOICE
	Local cSoap := ""
	cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, ::cAGENCIA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BANCO", ::cBANCO, ::cBANCO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CHAVE", ::cCHAVE, ::cCHAVE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CONTA", ::cCONTA, ::cCONTA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATABAIXA", ::cDATABAIXA, ::cDATABAIXA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATAVENCIMENTO", ::cDATAVENCIMENTO, ::cDATAVENCIMENTO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("EMISSAO", ::cEMISSAO, ::cEMISSAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, ::cFORNECEDOR , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HISTORICO", ::cHISTORICO, ::cHISTORICO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("MOEDA", ::cMOEDA, ::cMOEDA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("MOTIVOBAIXA", ::cMOTIVOBAIXA, ::cMOTIVOBAIXA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMEROCONTRATO", ::cNUMEROCONTRATO, ::cNUMEROCONTRATO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMEROTITULO", ::cNUMEROTITULO, ::cNUMEROTITULO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ORDEM", ::cORDEM, ::cORDEM , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PARCELA", ::cPARCELA, ::cPARCELA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TAXAMOEDA", ::nTAXAMOEDA, ::nTAXAMOEDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VALOR", ::nVALOR, ::nVALOR , "float", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure ITENSRETINV

WSSTRUCT NWL_INTEGRAINV_ITENSRETINV
	WSDATA   cCHAVE                    AS string
	WSDATA   cORDEM                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAINV_ITENSRETINV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAINV_ITENSRETINV
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAINV_ITENSRETINV
	Local oClone := NWL_INTEGRAINV_ITENSRETINV():NEW()
	oClone:cCHAVE               := ::cCHAVE
	oClone:cORDEM               := ::cORDEM
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAINV_ITENSRETINV
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCHAVE             :=  WSAdvValue( oResponse,"_CHAVE","string",NIL,"Property cCHAVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cORDEM             :=  WSAdvValue( oResponse,"_ORDEM","string",NIL,"Property cORDEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return



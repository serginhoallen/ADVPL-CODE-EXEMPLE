#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://10.0.0.245:93/ws/WANW002.apw?WSDL
Gerado em        01/19/17 23:56:40
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _UDONQLM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWANW002
------------------------------------------------------------------------------- */

WSCLIENT WSWANW002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ADDCLIENTE

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String

	WSDATA   cCNPJ             	 AS string
	WSDATA   cRAZAOSOCIAL        AS string
	WSDATA   cNOMEFANTASIA       AS string
	WSDATA   cINSESTADUAL        AS string
	WSDATA   cINSMUNICIPAL       AS string
	WSDATA   cINSRURAL           AS string
	WSDATA   dDATANASC			 AS date
	WSDATA   cHOMEPAGE           AS string
	WSDATA   cTIPO             	 AS string
	WSDATA   cDDD                AS string
	WSDATA   cTELEFONE           AS string
	WSDATA   cTELFAX             AS string
	WSDATA   cEMAIL              AS string
	WSDATA   cCEP             	 AS string
	WSDATA   cENDERECO           AS string
	WSDATA   cNUMERO             AS string
	WSDATA   cBAIRRO             AS string
	WSDATA   cCOMPLEMENTO        AS string
	WSDATA   cOBSERVACAO         AS string
	WSDATA   cVENDEDOR           AS string
	WSDATA   dDATACADASTRO		 AS date
	WSDATA   cHORACADASTRO       AS string
	WSDATA   cSUFRAMA            AS string
	WSDATA   cRGFISICA           AS string
	WSDATA   cESTADO             AS string
	WSDATA   cCODMUNICIPIO       AS string
	WSDATA   cCEPENTREGA         AS string
	WSDATA   cESTENTREGA         AS string
	WSDATA   cMUNENTREGA         AS string
	WSDATA   cBAIRROENTREGA      AS string
	WSDATA   cENDENTREGA         AS string
	WSDATA   cNUMENTREGA         AS string
	WSDATA   cCOMPLENTREGA       AS string
	WSDATA   cFISICAJURIDICA     AS string
	WSDATA   cCNAE	             AS string
	WSDATA   cNUMERODW	         AS string
	WSDATA   cADDCLIENTERESULT   AS string
	WSDATA   oWSTADCONTATO       AS WANW002_TADCONTATOCAB	
	
	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSTADCONTATOCAB          AS WANW002_TADCONTATOCAB

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWANW002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20160707 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWANW002
	::oWSTADCONTATO      := WANW002_TADCONTATOCAB():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTADCONTATOCAB   := ::oWSTADCONTATO
Return

WSMETHOD RESET WSCLIENT WSWANW002
	::cCNPJ               := NIL
	::cRAZAOSOCIAL        := NIL
	::cNOMEFANTASIA       := NIL
	::cINSESTADUAL        := NIL
	::cINSMUNICIPAL       := NIL
	::cINSRURAL           := NIL
	::dDATANASC			  := NIL
	::cHOMEPAGE           := NIL
	::cTIPO               := NIL
	::cDDD                := NIL
	::cTELEFONE           := NIL
	::cTELFAX             := NIL
	::cEMAIL              := NIL
	::cCEP             	  := NIL
	::cENDERECO           := NIL
	::cNUMERO             := NIL
	::cBAIRRO             := NIL
	::cCOMPLEMENTO        := NIL
	::cOBSERVACAO         := NIL
	::cVENDEDOR           := NIL
	::dDATACADASTRO		  := NIL
	::cHORACADASTRO       := NIL
	::cSUFRAMA            := NIL
	::cRGFISICA           := NIL
	::cESTADO             := NIL
	::cCODMUNICIPIO       := NIL
	::cCEPENTREGA         := NIL
	::cESTENTREGA         := NIL
	::cMUNENTREGA         := NIL
	::cBAIRROENTREGA      := NIL
	::cENDENTREGA         := NIL
	::cNUMENTREGA         := NIL
	::cCOMPLENTREGA       := NIL
	::cFISICAJURIDICA     := NIL
	::cCNAE	              := NIL
	::cNUMERODW		     := NIL 
	::cADDCLIENTERESULT  := NIL 
	::oWSTADCONTATO      := NIL  

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTADCONTATOCAB   := NIL	

	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWANW002
Local oClone := WSWANW002():New()

	oClone:_URL          	:= ::_URL 
	oClone:cCNPJ         	:= ::cCNPJ
	oClone:cRAZAOSOCIAL  	:= ::cRAZAOSOCIAL
	oClone:cNOMEFANTASIA    := ::cNOMEFANTASIA
	oClone:cINSESTADUAL     := ::cINSESTADUAL
	oClone:cINSMUNICIPAL    := ::cINSMUNICIPAL
	oClone:cINSRURAL        := ::cINSRURAL
	oClone:dDATANASC        := ::dDATANASC
	oClone:cHOMEPAGE        := ::cHOMEPAGE
	oClone:cTIPO         	:= ::cTIPO
	oClone:cDDD         	:= ::cDDD
	oClone:cTELEFONE        := ::cTELEFONE
	oClone:cTELFAX          := ::cTELFAX
	oClone:cEMAIL           := ::cEMAIL
	oClone:cCEP             := ::cCEP
	oClone:cENDERECO        := ::cENDERECO
	oClone:cNUMERO          := ::cNUMERO
	oClone:cBAIRRO          := ::cBAIRRO
	oClone:cCOMPLEMENTO     := ::cCOMPLEMENTO
	oClone:cOBSERVACAO      := ::cOBSERVACAO
	oClone:cVENDEDOR        := ::cVENDEDOR
	oClone:dDATACADASTRO    := ::dDATACADASTRO
	oClone:cHORACADASTRO    := ::cHORACADASTRO
	oClone:cSUFRAMA         := ::cSUFRAMA
	oClone:cRGFISICA        := ::cRGFISICA
	oClone:cESTADO          := ::cESTADO
	oClone:cCODMUNICIPIO    := ::cCODMUNICIPIO
	oClone:cCEPENTREGA      := ::cCEPENTREGA
	oClone:cESTENTREGA      := ::cESTENTREGA
	oClone:cMUNENTREGA      := ::cMUNENTREGA
	oClone:cBAIRROENTREGA   := ::cBAIRROENTREGA
	oClone:cENDENTREGA      := ::cENDENTREGA
	oClone:cNUMENTREGA      := ::cNUMENTREGA
	oClone:cCOMPLENTREGA    := ::cCOMPLENTREGA
	oClone:cFISICAJURIDICA  := ::cFISICAJURIDICA
	oClone:cCNAE         	:= ::cCNAE
	oClone:cNUMERODW        := ::cNUMERODW 
	oClone:cADDCLIENTERESULT := ::cADDCLIENTERESULT
	oClone:oWSTADCONTATO :=  IIF(::oWSTADCONTATO = NIL , NIL ,::oWSTADCONTATO:Clone() )
	
	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSTADCONTATOCAB := oClone:oWSTADCONTATO
	
Return oClone

// WSDL Method ADDCLIENTE of Service WSWANW002

WSMETHOD ADDCLIENTE WSSEND cCNPJ,cRAZAOSOCIAL,cNOMEFANTASIA,cINSESTADUAL,cINSMUNICIPAL,cINSRURAL,dDATANASC,cHOMEPAGE,cTIPO,cDDD,cTELEFONE,cTELFAX,cEMAIL,;
cCEP,cENDERECO,cNUMERO,cBAIRRO,cCOMPLEMENTO,cOBSERVACAO,cVENDEDOR,dDATACADASTRO,cHORACADASTRO,cSUFRAMA,cRGFISICA,cESTADO,cCODMUNICIPIO,;
cCEPENTREGA,cESTENTREGA,cMUNENTREGA,cBAIRROENTREGA,cENDENTREGA,cNUMENTREGA,cCOMPLENTREGA,cFISICAJURIDICA,cCNAE,cNUMERODW, oWSTADCONTATO WSRECEIVE cADDCLIENTERESULT WSCLIENT WSWANW002
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADDCLIENTE xmlns="http://10.0.0.245:93/">'

cSoap += WSSoapValue("CNPJ"			, ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("RAZAOSOCIAL"	, ::cRAZAOSOCIAL, cRAZAOSOCIAL , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("NOMEFANTASIA"	, ::cNOMEFANTASIA, cNOMEFANTASIA , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("INSESTADUAL"	, ::cINSESTADUAL, cINSESTADUAL , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("INSMUNICIPAL"	, ::cINSMUNICIPAL, cINSMUNICIPAL , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("INSRURAL"		, ::cINSRURAL, cINSRURAL , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("DATANASC"		, ::dDATANASC, dDATANASC , "date", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("HOMEPAGE"		, ::cHOMEPAGE, cHOMEPAGE , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("TIPO"			, ::cTIPO, cTIPO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("DDD"			, ::cDDD, cDDD , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("TELEFONE"		, ::cTELEFONE, cTELEFONE , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("TELFAX"		, ::cTELFAX, cTELFAX , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("EMAIL"		, ::cEMAIL, cEMAIL , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("CEP"			, ::cCEP, cCEP , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("ENDERECO"		, ::cENDERECO, cENDERECO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("NUMERO"		, ::cNUMERO, cNUMERO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("BAIRRO"		, ::cBAIRRO, cBAIRRO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("COMPLEMENTO"	, ::cCOMPLEMENTO, cCOMPLEMENTO , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("OBSERVACAO"	, ::cOBSERVACAO, cOBSERVACAO , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("VENDEDOR"		, ::cVENDEDOR, cVENDEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("DATACADASTRO"	, ::dDATACADASTRO, dDATACADASTRO , "date", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("HORACADASTRO"	, ::cHORACADASTRO, cHORACADASTRO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("SUFRAMA"		, ::cSUFRAMA, cSUFRAMA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("RGFISICA"		, ::cRGFISICA, cRGFISICA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("ESTADO"		, ::cESTADO, cESTADO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("CODMUNICIPIO"	, ::cCODMUNICIPIO, cCODMUNICIPIO , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("CEPENTREGA"	, ::cCEPENTREGA, cCEPENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("ESTENTREGA"	, ::cESTENTREGA, cESTENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("MUNENTREGA"	, ::cMUNENTREGA, cMUNENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("BAIRROENTREGA", ::cBAIRROENTREGA, cBAIRROENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("ENDENTREGA"	, ::cENDENTREGA, cENDENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("NUMENTREGA"	, ::cNUMENTREGA, cNUMENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("COMPLENTREGA"	, ::cCOMPLENTREGA, cCOMPLENTREGA , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("FISICAJURIDICA", ::cFISICAJURIDICA, cFISICAJURIDICA , "string", .T. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("CNAE"			, ::cCNAE, cCNAE , "string", .F. , .F., 0 , NIL, .F.,.F.)
cSoap += WSSoapValue("NUMERODW"		, ::cNUMERODW, cNUMERODW , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("TADCONTATO"	, ::oWSTADCONTATO, oWSTADCONTATO , "TADCONTATOCAB", .F. , .F., 0 , NIL, .F.) 

cSoap += "</ADDCLIENTE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://10.0.0.245:93/ADDCLIENTE",; 
	"DOCUMENT","http://10.0.0.245:93/",,"1.031217",; 
	"http://10.0.0.245:93/ws/WANW002.apw")

::Init()
::cADDCLIENTERESULT  :=  WSAdvValue( oXmlRet,"_ADDCLIENTERESPONSE:_ADDCLIENTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Data Structure TADCONTATOCAB

WSSTRUCT WANW002_TADCONTATOCAB
	WSDATA   oWSTZITENSDOCONTATO        AS WANW002_ARRAYOFTADCONTATODET
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WANW002_TADCONTATOCAB
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WANW002_TADCONTATOCAB
Return

WSMETHOD CLONE WSCLIENT WANW002_TADCONTATOCAB
	Local oClone := WANW002_TADCONTATOCAB():NEW()
	oClone:oWSTZITENSDOCONTATO   := IIF(::oWSTZITENSDOCONTATO = NIL , NIL , ::oWSTZITENSDOCONTATO:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT WANW002_TADCONTATOCAB
	Local cSoap := ""
	cSoap += WSSoapValue("TZITENSDOCONTATO", ::oWSTZITENSDOCONTATO, ::oWSTZITENSDOCONTATO , "ARRAYOFTADCONTATODET", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ARRAYOFTADCONTATODET

WSSTRUCT WANW002_ARRAYOFTADCONTATODET
	WSDATA   oWSTADCONTATODET          AS WANW002_TADCONTATODET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WANW002_ARRAYOFTADCONTATODET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WANW002_ARRAYOFTADCONTATODET
	::oWSTADCONTATODET  := WANW002_TADCONTATODET():New() //{} // Array Of  WANW002_TADCONTATODET():New()
Return

WSMETHOD CLONE WSCLIENT WANW002_ARRAYOFTADCONTATODET
	Local oClone := WANW002_ARRAYOFTADCONTATODET():NEW()
	oClone:oWSTADCONTATODET := NIL
	If ::oWSTADCONTATODET <> NIL 
		oClone:oWSTADCONTATODET := {}
		aEval( ::oWSTADCONTATODET , { |x| aadd( oClone:oWSTADCONTATODET , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WANW002_ARRAYOFTADCONTATODET
	Local cSoap := ""
	aEval( ::oWSTADCONTATODET , {|x| cSoap := cSoap  +  WSSoapValue("TADCONTATODET", x , x , "TADCONTATODET", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure TADCONTATODET

WSSTRUCT WANW002_TADCONTATODET

	WSDATA   cCONTATODW			AS string
	WSDATA   cCONTATOPRT		AS string
	WSDATA   cCONTATONOME		AS string
	WSDATA   cCONTATODDD		AS string
	WSDATA   cCONTATOCELULAR	AS string
	WSDATA   cCONTATOFONE		AS string
	WSDATA   cCONTATOEMAIL		AS string
	WSDATA   cCONTATOFUNCAO		AS string
	WSDATA   cCONTATOSTATUS		AS string

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WANW002_TADCONTATODET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WANW002_TADCONTATODET
Return

WSMETHOD CLONE WSCLIENT WANW002_TADCONTATODET
	
	Local oClone := WANW002_TADCONTATODET():NEW()
	
	oClone:cCONTATODW		:= ::cCONTATODW
	oClone:cCONTATOPRT		:= ::cCONTATOPRT
	oClone:cCONTATONOME		:= ::cCONTATONOME
	oClone:cCONTATODDD		:= ::cCONTATODDD
	oClone:cCONTATOCELULAR	:= ::cCONTATOCELULAR
	oClone:cCONTATOFONE		:= ::cCONTATOFONE
	oClone:cCONTATOEMAIL	:= ::cCONTATOEMAIL
	oClone:cCONTATOFUNCAO	:= ::cCONTATOFUNCAO
	oClone:cCONTATOSTATUS	:= ::cCONTATOSTATUS
	
Return oClone

WSMETHOD SOAPSEND WSCLIENT WANW002_TADCONTATODET
	
	Local cSoap := ""

	cSoap += WSSoapValue("CONTATODW"		, ::cCONTATODW		, ::cCONTATODW 		, "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOPRT"		, ::cCONTATOPRT		, ::cCONTATOPRT		, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATONOME"		, ::cCONTATONOME	, ::cCONTATONOME 	, "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATODDD"		, ::cCONTATODDD		, ::cCONTATODDD 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOCELULAR"	, ::cCONTATOCELULAR	, ::cCONTATOCELULAR , "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOFONE"		, ::cCONTATOFONE	, ::cCONTATOFONE 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOEMAIL"		, ::cCONTATOEMAIL	, ::cCONTATOEMAIL 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOFUNCAO"	, ::cCONTATOFUNCAO	, ::cCONTATOFUNCAO 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATOSTATUS"	, ::cCONTATOSTATUS	, ::cCONTATOSTATUS 	, "string", .T. , .F., 0 , NIL, .F.)

Return cSoap

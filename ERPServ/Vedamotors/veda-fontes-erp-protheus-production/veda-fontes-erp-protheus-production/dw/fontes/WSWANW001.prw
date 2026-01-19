#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.0.231:8081/ws/WANW001.apw?WSDL
Gerado em        04/06/16 09:42:49
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente .
=============================================================================== */

User Function _PSAPRWQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWANW001
------------------------------------------------------------------------------- */

WSCLIENT WSWANW001

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ADDPEDIDO
		
	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCNPJ                     AS string
	WSDATA   oWSTADDPEDIDO             AS WANW001_TADDPEDIDOCAB
	WSDATA   cADDPEDIDORESULT          AS string


	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSTADDPEDIDOCAB          AS WANW001_TADDPEDIDOCAB

ENDWSCLIENT

//===========================================================================================================================
//

WSMETHOD NEW WSCLIENT WSWANW001
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20151103] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

//===========================================================================================================================
//

WSMETHOD INIT WSCLIENT WSWANW001
	::oWSTADDPEDIDO      := WANW001_TADDPEDIDOCAB():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTADDPEDIDOCAB   := ::oWSTADDPEDIDO
Return

//===========================================================================================================================
//

WSMETHOD RESET WSCLIENT WSWANW001
	::cCNPJ              := NIL 
	::oWSTADDPEDIDO      := NIL 
	::cADDPEDIDORESULT   := NIL 
	
	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTADDPEDIDOCAB   := NIL
	::Init()
Return

//===========================================================================================================================
//

WSMETHOD CLONE WSCLIENT WSWANW001
Local oClone := WSWANW001():New()
	oClone:_URL          	 := ::_URL 
	oClone:cCNPJ         	 := ::cCNPJ
	oClone:oWSTADDPEDIDO 	 :=  IIF(::oWSTADDPEDIDO = NIL , NIL ,::oWSTADDPEDIDO:Clone() )
	oClone:cADDPEDIDORESULT  := ::cADDPEDIDORESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSTADDPEDIDOCAB := oClone:oWSTADDPEDIDO
Return oClone

//===========================================================================================================================
// WSDL Method ADDPEDIDO of Service WSWANW001

WSMETHOD ADDPEDIDO WSSEND cCNPJ,oWSTADDPEDIDO WSRECEIVE cADDPEDIDORESULT WSCLIENT WSWANW001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADDPEDIDO xmlns="http://192.168.0.231:8081/">'
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TADDPEDIDO", ::oWSTADDPEDIDO, oWSTADDPEDIDO , "TADDPEDIDOCAB", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ADDPEDIDO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.0.231:8081/ADDPEDIDO",; 
	"DOCUMENT","http://192.168.0.231:8081/",,"1.031217",; 
	"http://192.168.0.231:8081/ws/WANW001.apw")

::Init()
::cADDPEDIDORESULT   :=  WSAdvValue( oXmlRet,"_ADDPEDIDORESPONSE:_ADDPEDIDORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

//===========================================================================================================================
// WSDL Data Structure TADDPEDIDOCAB - cabeçalho da SC5

WSSTRUCT WANW001_TADDPEDIDOCAB
	WSDATA	cC5NUMDW	AS string // codigo do pedido DW
	WSDATA	cC5TABELA	AS string // tabela de preços
	WSDATA	cC5COND		AS string // cond. pagamento
	WSDATA	cC5TRANSP	AS string // transportadora
	WSDATA	cC5VEND1	AS string // vendedor
	WSDATA	cC5TPFRETE	AS string // frete_codigo
	WSDATA	dC5FECENT	AS date   // data_entrega
	WSDATA	dC5EMISSAO	AS date	  // data_emissao
	WSDATA	nC5FRETE	AS float  // valor_total_frete
	WSDATA	nC5COMIS1	AS float  // porcentagem_total_comissao
	WSDATA	cC5MENNOTA	AS string // mensagem_nota_fiscal 
	WSDATA	cC5MENPED	AS string // observacao_comercial
	WSDATA	nC5DESC1	AS float  // percentual_total_descontos
	WSDATA	cSTATUS		AS string // status
	WSDATA	cOPERACAO	as string // operacao_codigo

	// campos a serem criados, conforme necessidade
	WSDATA	 cORDCMP		as string // ordem_compra text
	WSDATA	 nVALTOTCIMP	as float // valor_total_com_impostos
	WSDATA	 nVALTOTSIMP	as float // valor_total_sem_impostos
	WSDATA	 nVALDESC		as float // valor_total_descontos
	WSDATA 	 nTOTIPI 		as float // valor_total_ipi
	WSDATA 	 nVALICMS		as float // valor_total_icms
	WSDATA	 nVALICMSST		as float // valor_total_st
	WSDATA 	 nVALTOTSDESC	as float // valor_total_sem_descontos
	WSDATA	 nVALIMP		as float // valor_total_impostos
	WSDATA	 nPESOTOTAL		as float // peso_total
	WSDATA	 cMOTREPROV		as string // motivo_reprovacao_codigo
	WSDATA 	 nQTDTOTFAT		as float // total_quantidade_un_1_faturada
	WSDATA	 nQTDTOTPED		as float // total_quantidade_un_1
	WSDATA 	 cHORAEMISSAO	as string // hora_emissao
	WSDATA 	 cALCADAPED		as string // alcada
	WSDATA	 cORIGEM		as string // origem
	WSDATA	 nVALTOTCOMIS	as float // valor_total_comissao
	WSDATA 	 cREPRESENT		as string // pedido_representante
	WSDATA	 dDTFATURAM		as date  // data_faturamento
	WSDATA	 nTOTCUBAGEM 	as float // total_metragem_cubica
	WSDATA	 cPEDORIGEM	 	as string // pedido_origem
	WSDATA	 cEDICOES		as string // edicoes
	WSDATA	 cCONTATOPED	as string // contato_codigo
	WSDATA	 cUSUARIOPED	as string // usuario_codigo
	WSDATA	 cPENDENCIA		as string // aceita_pendencia
	WSDATA 	 nVALDESONER	as float  // valor_total_desoneracao_icms
	WSDATA	 cPEDBONIFICA	as string // pedido_bonificado_codigo
	
	WSDATA   oWSZZITENSDOPEDIDO   AS WANW001_ARRAYOFTADDPEDIDODET
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

//===========================================================================================================================
//

WSMETHOD NEW WSCLIENT WANW001_TADDPEDIDOCAB
	::Init()
Return Self

//===========================================================================================================================
//

WSMETHOD INIT WSCLIENT WANW001_TADDPEDIDOCAB
Return

//===========================================================================================================================
//

WSMETHOD CLONE WSCLIENT WANW001_TADDPEDIDOCAB
	Local oClone := WANW001_TADDPEDIDOCAB():NEW()
	oClone:cC5NUMDW		:= ::cC5NUMDW
	oClone:cC5TABELA	:= ::cC5TABELA
	oClone:cC5COND		:= ::cC5COND
	oClone:cC5TRANSP	:= ::cC5TRANSP
	oClone:cC5VEND1		:= ::cC5VEND1
	oClone:cC5TPFRETE	:= ::cC5TPFRETE
	oClone:dC5FECENT	:= ::dC5FECENT
	oClone:dC5EMISSAO	:= ::dC5EMISSAO
	oClone:nC5FRETE		:= ::nC5FRETE
	oClone:nC5COMIS1	:= ::nC5COMIS1
	oClone:cC5MENNOTA	:= ::cC5MENNOTA
	oClone:cC5MENPED	:= ::cC5MENPED
	oClone:nC5DESC1		:= ::nC5DESC1
	oClone:cSTATUS		:= ::cSTATUS
	oClone:cOPERACAO	:= ::cOPERACAO
		
	oClone:cORDCMP		:= ::cORDCMP
	oClone:nVALTOTCIMP	:= ::nVALTOTCIMP
	oClone:nVALTOTSIMP	:= ::nVALTOTSIMP
	oClone:nVALDESC		:= ::nVALDESC
	oClone:nTOTIPI 		:= ::nTOTIPI 
	oClone:nVALICMS		:= ::nVALICMS
	oClone:nVALICMSST	:= ::nVALICMSST
	oClone:nVALTOTSDESC	:= ::nVALTOTSDESC
	oClone:nVALIMP		:= ::nVALIMP
	oClone:nPESOTOTAL	:= ::nPESOTOTAL
	oClone:cMOTREPROV	:= ::cMOTREPROV
	oClone:nQTDTOTFAT	:= ::nQTDTOTFAT
	oClone:nQTDTOTPED	:= ::nQTDTOTPED
	oClone:cHORAEMISSAO	:= ::cHORAEMISSAO
	oClone:cALCADAPED	:= ::cALCADAPED
	oClone:cORIGEM		:= ::cORIGEM
	oClone:nVALTOTCOMIS	:= ::nVALTOTCOMIS
	oClone:cREPRESENT	:= ::cREPRESENT
	oClone:dDTFATURAM	:= ::dDTFATURAM
	oClone:nTOTCUBAGEM 	:= ::nTOTCUBAGEM 
	oClone:cPEDORIGEM	:= ::cPEDORIGEM
	oClone:cEDICOES		:= ::cEDICOES
	oClone:cCONTATOPED	:= ::cCONTATOPED
	oClone:cUSUARIOPED	:= ::cUSUARIOPED
	oClone:cPENDENCIA	:= ::cPENDENCIA
	oClone:nVALDESONER	:= ::nVALDESONER
	oClone:cPEDBONIFICA	:= ::cPEDBONIFICA

	oClone:oWSZZITENSDOPEDIDO   := IIF(::oWSZZITENSDOPEDIDO = NIL , NIL , ::oWSZZITENSDOPEDIDO:Clone() )
Return oClone

//===========================================================================================================================
//

WSMETHOD SOAPSEND WSCLIENT WANW001_TADDPEDIDOCAB
	Local cSoap := ""
	cSoap += WSSoapValue("PEDIDODW"		, ::cC5NUMDW	, ::cC5NUMDW	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TABELAPRECO"	, ::cC5TABELA	, ::cC5TABELA	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("COND_PGTO"	, ::cC5COND		, ::cC5COND	 	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TRANSPORT"	, ::cC5TRANSP	, ::cC5TRANSP	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("VENDEDOR"		, ::cC5VEND1	, ::cC5VEND1	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TIPO_FRETE"	, ::cC5TPFRETE	, ::cC5TPFRETE	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("DATA_ENTREGA"	, ::dC5FECENT	, ::dC5FECENT	 , "date", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("DATA_EMISSAO"	, ::dC5EMISSAO	, ::dC5EMISSAO	 , "date", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("VALOR_FRETE"	, ::nC5FRETE	, ::nC5FRETE	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("COMISSAO"		, ::nC5COMIS1	, ::nC5COMIS1	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("MENS_NOTA"	, ::cC5MENNOTA	, ::cC5MENNOTA	 , "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("MENS_PEDIDO"	, ::cC5MENPED	, ::cC5MENPED	 , "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("DESCONTO"		, ::nC5DESC1	, ::nC5DESC1	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("STATUS"		, ::cSTATUS		, ::cSTATUS	 	 , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("OPERACAO"		, ::cOPERACAO	, ::cOPERACAO 	 , "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ORDEM_COMPRA"	, ::cORDCMP		, ::cORDCMP	 	 , "string", .F. , .F., 0 , NIL, .F.)

	cSoap += WSSoapValue("TOT_C_IMPOST"	, ::nVALTOTCIMP	, ::nVALTOTCIMP	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOT_S_IMPOST"	, ::nVALTOTSIMP	, ::nVALTOTSIMP	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("VALOR_DESC"	, ::nVALDESC	, ::nVALDESC	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_IPI"	, ::nTOTIPI 	, ::nTOTIPI 	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_ICMS"	, ::nVALICMS	, ::nVALICMS	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_ICMS_ST", ::nVALICMSST	, ::nVALICMSST	 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_DESCONT", ::nVALTOTSDESC	, ::nVALTOTSDESC	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_IMPOSTOS", ::nVALIMP		, ::nVALIMP	 		, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("PESO_TOTAL"	, ::nPESOTOTAL		, ::nPESOTOTAL	 	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("MOTIV_REPROV"	, ::cMOTREPROV		, ::cMOTREPROV	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("QTDE_FATURADA", ::nQTDTOTFAT		, ::nQTDTOTFAT	 	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("QTDE_PEDIDO"	, ::nQTDTOTPED		, ::nQTDTOTPED	 	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("HORA_EMISSAO"	, ::cHORAEMISSAO	, ::cHORAEMISSAO	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ALCADA"		, ::cALCADAPED		, ::cALCADAPED	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ORIGEM_PEDIDO", ::cORIGEM			, ::cORIGEM	 		, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("TOTAL_COMISSAO", ::nVALTOTCOMIS	, ::nVALTOTCOMIS	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("REPRESENTANTE", ::cREPRESENT		, ::cREPRESENT	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("DATA_FATURAM"	, ::dDTFATURAM		, ::dDTFATURAM	 	, "date", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CUBAGEM" 		, ::nTOTCUBAGEM 	, ::nTOTCUBAGEM 	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("PEDIDO_ORIGEM", ::cPEDORIGEM		, ::cPEDORIGEM	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("NRO_EDICOES"	, ::cEDICOES		, ::cEDICOES	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("CONTATO_PED"	, ::cCONTATOPED		, ::cCONTATOPED	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("USUARIO"		, ::cUSUARIOPED		, ::cUSUARIOPED	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("PENDENCIA"	, ::cPENDENCIA		, ::cPENDENCIA	 	, "string", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("VAL_DEONERADO", ::nVALDESONER		, ::nVALDESONER	 	, "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("PV_BONIFIC"	, ::cPEDBONIFICA	, ::cPEDBONIFICA	, "string", .F. , .F., 0 , NIL, .F.)
	
	cSoap += WSSoapValue("ZZITENSDOPEDIDO"	, ::oWSZZITENSDOPEDIDO, ::oWSZZITENSDOPEDIDO , "ARRAYOFTADDPEDIDODET", .T. , .F., 0 , NIL, .F.) 
Return cSoap

//===========================================================================================================================
// WSDL Data Structure ARRAYOFTADDPEDIDODET

WSSTRUCT WANW001_ARRAYOFTADDPEDIDODET
	WSDATA   oWSTADDPEDIDODET          AS WANW001_TADDPEDIDODET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

//===========================================================================================================================
//

WSMETHOD NEW WSCLIENT WANW001_ARRAYOFTADDPEDIDODET
	::Init()
Return Self

//===========================================================================================================================
//

WSMETHOD INIT WSCLIENT WANW001_ARRAYOFTADDPEDIDODET
	::oWSTADDPEDIDODET     := WANW001_TADDPEDIDODET():New() // Array Of  WANW001_TADDPEDIDODET():New()
Return

//===========================================================================================================================
//

WSMETHOD CLONE WSCLIENT WANW001_ARRAYOFTADDPEDIDODET
	Local oClone := WANW001_ARRAYOFTADDPEDIDODET():NEW()
	oClone:oWSTADDPEDIDODET := NIL
	If ::oWSTADDPEDIDODET <> NIL 
		oClone:oWSTADDPEDIDODET := {}
		aEval( ::oWSTADDPEDIDODET , { |x| aadd( oClone:oWSTADDPEDIDODET , x:Clone() ) } )
	Endif 
Return oClone

//===========================================================================================================================
//

WSMETHOD SOAPSEND WSCLIENT WANW001_ARRAYOFTADDPEDIDODET
	Local cSoap := ""
	aEval( ::oWSTADDPEDIDODET , {|x| cSoap := cSoap  +  WSSoapValue("TADDPEDIDODET", x , x , "TADDPEDIDODET", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

//===========================================================================================================================
// WSDL Data Structure TADDPEDIDODET

WSSTRUCT WANW001_TADDPEDIDODET

	WSDATA	cITEMDW		as string // numero
	WSDATA	cC6PRODUTO	as string // produto_codigo
	WSDATA	nC6QTDVEN	as float // quantidade_un_1
	WSDATA	nC6UNSVEN 	as float // quantidade_un_2
	WSDATA	nC6PRUNIT	as float // valor_unitario_tabela_preco
	WSDATA	nC6VALDESC	as float // valor_total_descontos
	WSDATA	nC6DESCONT	as float // percentual_total_descontos
	WSDATA	nC6PRCVEN	as float // valor_unitario_venda
	WSDATA	nC6COMIS1	as float // comissao_porcentagem
	WSDATA	cC6NUMPCOM	as string // ordem_compra

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

//===========================================================================================================================
//

WSMETHOD NEW WSCLIENT WANW001_TADDPEDIDODET
	::Init()
Return Self

//===========================================================================================================================
//

WSMETHOD INIT WSCLIENT WANW001_TADDPEDIDODET
Return

//===========================================================================================================================
//

WSMETHOD CLONE WSCLIENT WANW001_TADDPEDIDODET
	Local oClone := WANW001_TADDPEDIDODET():NEW()

	oClone:cITEMDW		:= ::cITEMDW
	oClone:cC6PRODUTO	:= ::cC6PRODUTO
	oClone:nC6QTDVEN	:= ::nC6QTDVEN
	oClone:nC6UNSVEN	:= ::nC6UNSVEN
	oClone:nC6PRUNIT	:= ::nC6PRUNIT
	oClone:nC6VALDESC	:= ::nC6VALDESC
	oClone:nC6DESCONT	:= ::nC6DESCONT
	oClone:nC6PRCVEN	:= ::nC6PRCVEN
	oClone:nC6COMIS1	:= ::nC6COMIS1
	oClone:cC6NUMPCOM	:= ::cC6NUMPCOM

Return oClone

//===========================================================================================================================
//

WSMETHOD SOAPSEND WSCLIENT WANW001_TADDPEDIDODET
	Local cSoap := ""

	cSoap += WSSoapValue("ITEMDW", ::cITEMDW, ::cITEMDW , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMPRODUTO", ::cC6PRODUTO, ::cC6PRODUTO , "string", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMQTDE", ::nC6QTDVEN, ::nC6QTDVEN , "float", .T. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMQTDE2UM", ::nC6UNSVEN, ::nC6UNSVEN , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMPRCTAB", ::nC6PRUNIT, ::nC6PRUNIT , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMVALDESC", ::nC6VALDESC, ::nC6VALDESC , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMPERDESC", ::nC6DESCONT, ::nC6DESCONT , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMPRCVEN", ::nC6PRCVEN, ::nC6PRCVEN , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMPERCOMS", ::nC6COMIS1, ::nC6COMIS1 , "float", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("ITEMNUMPCOM", ::cC6NUMPCOM, ::cC6NUMPCOM , "string", .F. , .F., 0 , NIL, .F.)
	
Return cSoap

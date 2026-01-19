#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#Include 'FWMVCDEF.ch'
#INCLUDE "tbiconn.ch"


Class EcoNfePdv
/* VAriaveis de retorno  
         	::cCNFISCAL    
            ::dDDEMISSAO   
	        ::cCA100FOR    
	        ::cCLOJA       
	        ::cCESPECIE    
		    ::aOItems     
			{"D1_COD",cProdu},
			{"D1_DESCRI",oOrderItems[nLk]['productName']},
			{"D1_QUANT",1},
			{"D1_VUNIT",oOrderItems[nLk]['total'] * nMoeda }    
*/
	Data cJson
	Data oJson        AS Object
	Data oBillingC    AS Object
	Data oTechnical   AS Object
	Data oOrderItems  AS Object
	Data oBaseOrder   AS Object
	Data aOItems 	  as Array
	Data cCNFISCAL
	Data dDDEMISSAO
	Data cCA100FOR
	Data cCLOJA
	Data cCESPECIE
	Data cMsgNota
	Data cTXTJson
	Data nRetErr 	  as Numeric
	Data lRetErr as Logical
	Data cMsgErr

	Method New() CONSTRUCTOR
	Method ImpJson()     // Importa Arquivo Json e analisa a Estrutura
End Class

Method New(cArqTxt) Class EcoNfePdv
	Local oFile
	Local cJson := ''
	Local cError   := ''
	Local nLk := 1
	Local TpVenda 	:= ''
	Local Plataf  	:= ''
	Local cChave  	:= ''
	Local nPos    	:= 0
	Local cProdu	:= ''
	Local nMoeda 	:= 1
	Local nDS		:= 0
	default cArqTxt := ''
	Private  aDCode := {}
	::cCNFISCAL    := ''
	::dDDEMISSAO   := CTOD('//')
	::cCA100FOR    := ''
	::cCLOJA       := ''
	::cCESPECIE    := ''
	::cMsgErr		:=''
	::cMsgNota		:= ''
	::nRetErr		:=0
	::lRetErr		:=.F.
	::cTXTJson	    := ''
	// Chama função que está no IMPNF_E.PRW
	aDCode := U_IndCode()
	// Fim. Assis em 30/08/23

	if len(alltrim(cArqTxt)) = 0
		::lRetErr:=.T.
		::cMsgErr:="Arquivo não é um Json Válido."
	else
		// Carrega o conteudo do arquivo para a mémória
        /*
        nH := Fopen(cArqTxt)
        nTam := fSeek(nh,0,2)
        fSeek(nH,0)
        fRead(nH,@cJson,nTam)
        fClose(nH)
        */
		// Carrega o conteudo do arquivo para a mémória
		oFile := FWFileReader():New(cArqTxt)
		if (oFile:Open())
			while (oFile:hasLine())
				cJson+=oFile:GetLine()
			end
			oFile:Close()
		endif

/* Arquivo Json 
cloudSiteHostname
supportEntitlementNumber
entitlementNumber
licensedTo
startDate + endDate
*/
		::cTXTJson	    :=cJson
		//EncodeUTF8("Retorno 1", "cp1252")
		oJson     := JsonObject():New()
		cError  := oJson:FromJson(cJson)
		IF !(Empty(cError))
			::nRetErr:=-1
			::lRetErr:=.T.
			::cMsgErr+=cError + CRLF
		else
			oBaseOrder   := oJson
			oBillingC    := iif(Valtype(oJson['billingContact'])<>'U'   ,oJson['billingContact'],Nil)   ; IIF(oBillingC == Nil,     {|| ::cMsgErr+='Json Objeto bilingContact Inválido',::lRetErr:=.T.},conout("OK bilingContact") )
			oTechnical   := iif(Valtype(oJson['technicalContact'])<>'U' ,oJson['technicalContact'],Nil) ; IIF(oTechnical == Nil,    {||  ::cMsgErr+='Json Objeto technicalContact Inválido',::lRetErr:=.T.},conout("OK technicalContact") )
			oOrderItems  := iif(Valtype(oJson['orderItems'])<>'U'       ,oJson['orderItems'],Nil)       ; IIF(oOrderItems == Nil,   {||  ::cMsgErr+='Json Objeto orderitems Inválido',::lRetErr:=.T.},conout("OK orderitems") )
		endif
		FreeObj(oJson)
		if !(::lRetErr)
			// Converte a data em formato ISO 8601 para o Tipo Date
			// cDt8601 := "2022-04-04"
			// dDataHj := Fw8601ToDate(cDt8601) // Resultado: 04/04/22
			// cDt8601 := FWDateTo8601(dDataHj) //Resultado: "2022-04-04"  
			::cCNFISCAL		:= PadR( Stuff(oBaseOrder['orderNumber'], 1, 3, ""),TamSX3("F1_DOC")[1] ) // Stuf Usado para retirra o o "AT-" da String ("orderNumber" : "AT-168445523")
			::dDDEMISSAO   	:= Fw8601ToDate(left(oBaseOrder['dueDate'/*'createdDate'*/],10))
			::cCA100FOR    	:= iif(cEmpAnt == '02','000001',iif(cEmpAnt =='01','000005','000002'))
			::cCLOJA       	:= '01'
			::cCESPECIE    	:= 'NF'
			::aOItems	   	:= {}
			::cMsgNota	 	:= ''
			// busca moeda
			if cEmpAnt <> '02'
				SM2->(dbSetOrder(1))
				if SM2->(dbSeek( (::dDDEMISSAO) ))
					nMoeda:= SM2->M2_MOEDA2
				endif
			endif
			// Criando função para as validações gerais
			// Assis 29/07/22
			aERet:=	VldInvJ(::cCA100FOR,::cCLOJA,::cCNFISCAL,::dDDEMISSAO,::cCESPECIE,oOrderItems)
			if aERet[1]
				::nRetErr:=-2
				::lRetErr:=.T.
				::cMsgErr+="Validação :  " + CRLF + aERet[2]
			endif
			if !(::lRetErr)
				For nLk:=1 to len(oOrderItems)
					oItem:=oOrderItems[nLk]
					oDscnt:= Nil
					lDesconto:=.F.
					if (oItem:HasProperty("discounts"))
						oDscnt 	:= oItem['discounts']
						if valtype(oDscnt) == 'A'
							if len(oDscnt) > 0
								lDesconto:=.T.
							endif
						endif
					endif
					TpVenda := upper(alltrim(oItem['saleType']))
					Plataf  := Upper(alltrim(oItem['platform']))
					cChave  := (TpVenda+Plataf)
					nPos    := aScan(aDCode,{|x| x[1] == cChave })
					if (nPos <> 0)
						cProdu:= PadR( aDCode[nPos,2],TamSX3("B1_COD")[1] )
						SB1->(dbSetOrder(1))
						if SB1->(dbSeek(xFilial("SB1")+cProdu))
							cLocal:=SB1->B1_LOCPAD
							SB2->(dbSetOrder(1))
							If !(SB2->(dbSeek(xFilial("SB2")+cProdu+cLocal)))
								RecLock("SB2",.T.)
								SB2->B2_FILIAL 	:= xFilial("SB2")
								SB2->B2_COD 	:= cProdu
								SB2->B2_LOCAL	:= cLocal
								msunlock()
							endif
						endif
					endif
					if (nPos <> 0)
						if (oItem['total'] > 0.00)
							cProdu:= PadR( aDCode[nPos,2],TamSX3("B1_COD")[1] )
							nDscnt:=0.00
							if lDesconto
								For nDS:=1 to len(oDscnt)
								  nDescU:= oDscnt[nDS]['amount']
								  nDscnt += iif(cEmpAnt <> '02', (nDescU * nMoeda),nDescU ) 
									
									
								Next
							endif
							cDescItem	:= alltrim(oItem['productName'] )
							// ################ Assis em 26/09/2023 - 10:50  ################
							cDescItem:= LimEsp(cDescItem) // Chamado  68246
							// ################# FIM ########################################
							nQtd 		:= val(alltrim(cvaltochar(oItem['unitCount'])))
							cQtd		:= alltrim(cValtoChar(nQtd))
							nPrcUnit	:= val(cvaltochar(oItem['unitPrice'])) // - nDscnt
							// Ainda nesta condição porque temos que alinhar esse processo com o numero rteal de licenças
							// Assis - 280823 - 1048
							nQtd 		:= 1
							// Tratamento da MSg na Nota de Saida (Obs pv)
							nPrcUnit := iif(cEmpAnt <> '02', (nPrcUnit * nMoeda),nPrcUnit )
							if	nQtd >  999999
								cQtd		:= ' Unlimited'
								nQtd 		:= 1
							else
								nPrcUnit 	:= ( nPrcUnit / nQtd )
							endif
							cC6Json:= oItem:toJson()
							cDescItem  += ' ' + cQtd + ' Users '
							::cMsgNota += '#' + alltrim(str(nLK))+'('+cDescItem+') - Support Entitlement Number_: ' + alltrim(oItem['supportEntitlementNumber'] ) + ' - Entitlement Number : ' + alltrim(oItem['entitlementNumber']) + CRLF
							aInvoice:={}
							AADD(aInvoice,{"D1_COD",cProdu})
							AADD(aInvoice,{"D1_DESCRI", cDescItem})
							AADD(aInvoice,{"D1_QUANT" , nQtd})
							AADD(aInvoice,{"D1_VUNIT" , nPrcUnit})
//							if lDesconto
							AADD(aInvoice,{"D1_VALDESC" , nDscnt})
//							endif
							AADD(aInvoice,{"C6_JSON"  , cC6Json})
							AADD(::aOItems,aInvoice)
						endif
					else
						::nRetErr:=-2
						::lRetErr:=.T.
						::cMsgErr+="Produto não encontrado "+cChave + CRLF
					endif

					if ::lRetErr
						exit
					endif
/*
 "orderItems" : [ {
    "productName" : "Power BI Connector Pro for Jira Cloud",
    "startDate" : "2022-02-24T00:00:00.000-0600",
    "endDate" : "2023-02-24T00:00:00.000-0600",
    "licensedTo" : "marcelo.oliveira@odontoprev.com.br",
    "description" : "Power BI Connector Pro for Jira Cloud for Jira Work Management (Cloud) 200 Users (Annual Payments) Renewal",
    "edition" : null,
    "cloudSiteHostname" : "odontolabs.atlassian.net",
    "supportEntitlementNumber" : "SEN-20497026",
    "entitlementNumber" : "E-3WH-ZCK-CKS-VBU",
    "saleType" : "RENEWAL",
    "unitPrice" : 2250.00,
    "platform" : "CLOUD",
    "taxExempt" : false,
    "licenseType" : "COMMERCIAL",
    "unitCount" : 200,
    "isTrialPeriod" : false,
    "isUnlimitedUsers" : false,
    "maintenanceMonths" : null,
    "priceAdjustment" : 225.00,
    "upgradeCredit" : 0.00,
    "partnerDiscountTotal" : 225.00,
    "loyaltyDiscountTotal" : 0,
    "discounts" : [ {
      "amount" : 225.00,
      "percentage" : 10.00,
      "reason" : "MPAC_PARTNER_DISCOUNT",
      "type" : "EXPERT"
    } ],
    "total" : 2025.00
  }
*/
				next nLk
			endif
		endif
	endif
Return Self



static function VldInvJ(_cCA100FOR,_cCLOJA,_cCNFISCAL,_dDDEMISSAO,_cCESPECIE,_oOrdIt)
	Local nFnV
	Local cMsgVl :=''
	Local cNomFor := ''
	Local lSaiErr := .F.
// testar fornecedor 
	SA2->(dbsetorder(1))
	SA2->(dbseek(xFilial("SA2")+ _cCA100FOR + _cCLOJA))
	cNomFor:=iif(!(SA2->(eof())),alltrim(SA2->A2_NOME),"Fornecedor não encontrado Cod/Loja : " + _cCA100FOR + "/" + _cCLOJA )
	if "não encontrado:"$cNomFor
		lSaiErr := .T.
		cMsgVl+=cNomFor + CRLF
	endif
	if !lSaiErr
		For nFnV:=1 to len(_oOrdIt)
			TpVenda := upper(alltrim(_oOrdIt[nFnV]['saleType']))
			Plataf  := Upper(alltrim(_oOrdIt[nFnV]['platform']))
			cChave  := (TpVenda+Plataf)
			nPos    := aScan(aDCode,{|x| x[1] == cChave })
			if (nPos <> 0)
				cProdu:= PadR( aDCode[nPos,2],TamSX3("B1_COD")[1] )
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+cProdu))
				if (SB1->(eof()))
					cMsgVl+="Item " + alltrim(cValtoChar(nFnV)) +" - Produto não encontrado - " + cProdu + " Chave na invoice  'SalesType+plataform'  "+cChave + CRLF
					lSaiErr := .T.
				else
					if EMPTY(SB1->B1_TE)
						lSaiErr := .T.
						cMsgVl+="Item " + alltrim(cValtoChar(nFnV)) +" - " + cProdu + " SEM TES(B1_TE)"
					endif
				endif
				// RETIRAR // #RETIRAR TESTE MATA101N#
				//if _oOrdIt[nFnV]['total']  == 0.00   // #RETIRAR TESTE MATA101N#
				//	_oOrdIt[nFnV]['total']:=1      // #RETIRAR TESTE MATA101N#
				//endif    // #RETIRAR TESTE MATA101N#
				// RETIRAR
				if (_oOrdIt[nFnV]['total'] =  0.00)
					// 27/09/22 - 1057 - ajuste feito para não mais validar o TOTAL =0 , somente não importar o item.Assis
					// cMsgVl+="Item " + alltrim(cValtoChar(nFnV)) + " da invoice(json) com total zero (0.00) - 'SalesType+plataform'  "+cChave + CRLF
					// lSaiErr := .T.
				endif
			else
				cMsgVl+="Montagem codigo 'SalesType+plataform' não está na lista-> "+cChave + CRLF
			endif
		next nFnV
	Endif
return({lSaiErr,cMsgVl})







static function LimEsp(cXnom)
	cXnom := OemToAnsi(AllTrim(cXnom))
	cXnom := FwNoAccent(cXnom)
	cXnom := FwCutOff(cXnom,.T.)
	cXnom:=strtran(cXnom,"&","E")
	cXnom:=strtran(cXnom,"Ç","C")
	cXnom:=strtran(cXnom,"Õ","O")
	cXnom:=strtran(cXnom,"Ã","A")
	cXnom:=strtran(cXnom,"ç","c")
	cXnom:=strtran(cXnom,"õ","o")
	cXnom:=strtran(cXnom,"ã","a")
	cXnom:=strtran(cXnom,"º","o")
	cXnom:=strtran(cXnom,"ª","a")
return(cXnom)



static function ArItJSON
	Local aItemJs:= {}
	aadd(aItemJs,{"productName",''})
	aadd(aItemJs,{"startDate",''})
	aadd(aItemJs,{"endDate",''})
	aadd(aItemJs,{"licensedTo",''})
	aadd(aItemJs,{"description",''})
	aadd(aItemJs,{"edition",''})
	aadd(aItemJs,{"cloudSiteHostname",''})
	aadd(aItemJs,{"supportEntitlementNumber",''})
	aadd(aItemJs,{"entitlementNumber",''})
	aadd(aItemJs,{"saleType",''})
	aadd(aItemJs,{"unitPrice",''})
	aadd(aItemJs,{"platform",''})
	aadd(aItemJs,{"taxExempt",''})
	aadd(aItemJs,{"licenseType",''})
	aadd(aItemJs,{"unitCount",''})
	aadd(aItemJs,{"isTrialPeriod",''})
	aadd(aItemJs,{"isUnlimitedUsers",''})
	aadd(aItemJs,{"maintenanceMonths",''})
	aadd(aItemJs,{"priceAdjustment",''})
	aadd(aItemJs,{"upgradeCredit",''})
	aadd(aItemJs,{"partnerDiscountTotal",''})
	aadd(aItemJs,{"loyaltyDiscountTotal",''})
	aadd(aItemJs,{"total",''})
	aadd(aItemDisc,{"discounts",{{"amount",''},{"percentage",''},{"reason",''},{"type",''}}})
	aadd(aItemJs,aItemDisc/*"discounts"*/)
return(aItemJs)


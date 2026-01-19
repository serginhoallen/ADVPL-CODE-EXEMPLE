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
	default cArqTxt := ''
	Private  aDCode := {}
	::cCNFISCAL    := ''
	::dDDEMISSAO   := CTOD('//')
	::cCA100FOR    := ''
	::cCLOJA       := ''
	::cCESPECIE    := ''
	::cMsgErr		:=''
	::nRetErr		:=0
	::lRetErr		:=.F.
	aadd(aDCode,{"NEWSERVER"        ,"700000001"})
	aadd(aDCode,{"UPGRADESERVER"	,"700000001"})
	aadd(aDCode,{"DOWNGRADESERVER"  ,"700000001"})

	aadd(aDCode,{"RENEWALSERVER"    ,"700000002"})

	aadd(aDCode,{"NEWCLOUD"         ,"700000003"})
	aadd(aDCode,{"UPGRADECLOUD"		,"700000003"})
	aadd(aDCode,{"DOWNGRADECLOUD"   ,"700000003"})

	aadd(aDCode,{"RENEWALCLOUD"  	,"700000004"})
	aadd(aDCode,{"NEWDATACENTER" 	,"700000005"})
	aadd(aDCode,{"UPGRADEDATACENTER","700000005"})
	aadd(aDCode,{"DOWNGRADEDATACENTER","700000005"})
	
	aadd(aDCode,{"RENEWALDATACENTER","700000006"})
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
			// dDataHj := Fw8601ToDate(cDt8601) // Resultado: 04/04/22
			::cCNFISCAL    := PadR( Stuff(oBaseOrder['orderNumber'], 1, 3, ""),TamSX3("F1_DOC")[1] ) // Stuf Usado para retirra o o "AT-" da String ("orderNumber" : "AT-168445523")
			::dDDEMISSAO   := Fw8601ToDate(left(oBaseOrder['dueDate'/*'createdDate'*/],10))
			::cCA100FOR    := iif(cEmpAnt = '02','000001',iif(cEmpAnt ='01','000005','000002'))
			::cCLOJA       := '01'
			::cCESPECIE    := 'NF'
			::aOItems	   := {}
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
					TpVenda := upper(alltrim(oOrderItems[nLk]['saleType']))
					Plataf  := Upper(alltrim(oOrderItems[nLk]['platform']))
					cChave  := (TpVenda+Plataf)
					nPos    := aScan(aDCode,{|x| x[1] == cChave })
					if (nPos <> 0)
						cProdu:= PadR( aDCode[nPos,2],TamSX3("B1_COD")[1] )
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial("SB1")+cProdu))
						if !(SB1->(eof()))
							cLocal:=SB1->B1_LOCPAD
							dbSelectArea("SB2")
							dbSetOrder(1)
							If !dbSeek(xFilial("SB2")+cProdu+cLocal)
								RecLock("SB2",.T.)
								SB2->B2_FILIAL 	:= xFilial("SB2")
								SB2->B2_COD 	:= cProdu
								SB2->B2_LOCAL	:= cLocal
								msunlock()
							endif
						else
							::nRetErr:=-2
							::lRetErr:=.T.
							::cMsgErr+="Produto não encontrado "+cChave + CRLF
						endif
//						if oOrderItems[nLk]['total']  == 0.00  // #RETIRAR TESTE MATA101N#
//							oOrderItems[nLk]['total']:=1    // #RETIRAR TESTE MATA101N#
//						endif   // #RETIRAR TESTE MATA101N#
						if (oOrderItems[nLk]['total'] > 0.00)
							AADD(::aOItems,{;
								{"D1_COD",cProdu},;
								{"D1_DESCRI",oOrderItems[nLk]['productName']},;
								{"D1_QUANT",1},;
								{"D1_VUNIT",oOrderItems[nLk]['total'] * nMoeda };
								})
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

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'fwlibversion.ch'
#include "rwmake.ch"
#INCLUDE "RESTFUL.CH"


// USO 
//  
//  oXBoLeef := xBolLeef():New(cArqBol,aBMP,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrCodePix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,aImgCode)
//  oXBoLeef:APIXBOL()
//  cJson    := oXBoLeef:jRet

Class xBolLeef
	Data cEnvJson
	Data oData
	Data jRet
	Data cRestSrv
	Data PDFE64
	Method New()
	Method APIXBOL()
	Method PDF()
	//Method APILOCAL()
End Class

Method New(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrCodePix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,aImgCode) Class xBolLeef
	::jRet  := Nil
	::cRestSrv	:= "http://localhost:8066/rest"
	::PDFE64    := Nil
	::oData := JsonObject():New()
	::oData['cArqBol']      := cArqBol
	::oData['aBitmap']      := aBitmap
	::oData['aDadosEmp']    := aDadosEmp
	::oData['aDadosTit']    := aDadosTit
	::oData['aDadosBanco']  := aDadosBanco
	::oData['aDatSacado']   := aDatSacado
	::oData['aBolText']     := aBolText
	::oData['CB_RN_NN']     := CB_RN_NN
	::oData['aDesc']        := aDesc
	::oData['cQrPix']       := cQrCodePix
	::oData['cPassword']    := cPassword
	::oData['nTxPer']       := nTxPer
	::oData['nTotAbat']     := nTotAbat
	::oData['nValorSld']    := nValorSld
	::oData['aSEEMSG']      := aSEEMSG
	::oData['aImgCode']     := aImgCode
	::oData['cPathTemp']	  := '\SPOOL\'
	::cEnvJson:= ::oData:toJson()
	FreeObj(::oData)
Return Self

Method APIXBOL() Class xBolLeef
	local oRestClient   := FwRest():New(::cRestSrv)
	Local aHeader       := {}
	Local cJson         := ''
	Local cError        := ""
    Local nStatus
	AAdd(aHeader, "Content-Type: application/json")
	AAdd(aHeader, "Accept: application/json")
	AAdd(aHeader, "User-Agent: Chrome/65.0 (compatible; Protheus " + GetBuild() + ")")
	cJson       :=EncodeUtf8(::cEnvJson)
	oRestClient:setPath("/xboleef")
	oRestClient:SetPostParams( cJson )
	::jRet:=Nil
	If oRestClient:POST( aHeader)
		nStatus := HTTPGetStatus(@cError)
		::jRet:=oRestClient:getResult()
        ::PDF()
	Else
		::jRet:=oRestClient:getResult()
        ::PDFE64 := Nil
	EndIf
	FreeObj(oRestClient)
return Self

Method PDF()  Class xBolLeef
	Local oJsonPDF := Nil
	Local cTxt := Nil
	//if ::PDFE64 <> Nil
		if  ::jRet <> Nil
			oJsonPDF  	:= JsonObject():New()
			cError 	    := oJsonPDF:FromJson(::jRet)
			cTxt        := Decode64(oJsonPDF[1])
			::PDFE64    := cTxt
            FreeObj(oJsonPDF)
		endif
	//endif
Return Self

User Function APILOCAL(_cEnvJson)
	Local lOK			:= .T.
	Local oJson     	:= Nil
	Local cJson := ''
	Local  cArqBol     	:= ''      // STRING
	Local  aBitmap     	:= {}      // STRING
	Local  aDadosEmp   	:= {}      // STRING
	Local  aDadosTit   	:= {}      // STRING
	Local  aDadosBanco 	:= {}      // STRING
	Local  aDatSacado  	:= {}      // STRING
	Local  aBolText    	:= {}      // STRING
	Local  CB_RN_NN    	:= ''      // STRING
	Local  aDesc     	:= {}      //
	Local  cQrPix      	:= ''      // STRING
	Local  cPassword   	:= ''      // STRING
	Local  nTxPer      	:= 0      // FLOAT
	Local  nTotAbat    	:= 0      // FLOAT
	Local  nValorSld   	:= 0      // FLOAT
	Local  aSEEMSG   	:= {}      //
	Local  cPathTemp   	:= ''      // STRING
	Local  aImgCode		:= {}
	local  nKK
	Local  JDADOS := _cEnvJson
	oJson  	:= JsonObject():New()
	cError 	:= oJson:FromJson(JDADOS)
	If !(Empty(cError))
		FreeObj( oJson)
		lOK		:= .F.
	else
		cArqBol    :=iif(oJson:HasProperty('cArqBol')     ,oJson['cArqBol']		,Nil)
		aBitmap    :=iif(oJson:HasProperty('aBitmap')     ,oJson['aBitmap']		,aBitmap)
		aDadosEmp  :=iif(oJson:HasProperty('aDadosEmp')   ,oJson['aDadosEmp']	,aDadosEmp)
		aDadosTit  :=iif(oJson:HasProperty('aDadosTit')   ,oJson['aDadosTit']	,aDadosTit)
		aDadosBanco:=iif(oJson:HasProperty('aDadosBanco') ,oJson['aDadosBanco']	,aDadosBanco)
		aDatSacado :=iif(oJson:HasProperty('aDatSacado')  ,oJson['aDatSacado']	,aDatSacado)
		aBolText   :=iif(oJson:HasProperty('aBolText')    ,oJson['aBolText']	,aBolText)
		CB_RN_NN   :=iif(oJson:HasProperty('CB_RN_NN')    ,oJson['CB_RN_NN']	,CB_RN_NN)
		aDesc      :=iif(oJson:HasProperty('aDesc')       ,oJson['aDesc']		,aDesc)
		cQrPix     :=iif(oJson:HasProperty('cQrPix')      ,oJson['cQrPix']		,cQrPix)
		cPassword  :=iif(oJson:HasProperty('cPassword')   ,oJson['cPassword']	,cPassword)
		nTxPer     :=iif(oJson:HasProperty('nTxPer')      ,oJson['nTxPer']		,nTxPer)
		nTotAbat   :=iif(oJson:HasProperty('nTotAbat')    ,oJson['nTotAbat']	,nTotAbat)
		nValorSld  :=iif(oJson:HasProperty('nValorSld')   ,oJson['nValorSld']	,nValorSld)
		aSEEMSG    :=iif(oJson:HasProperty('aSEEMSG')     ,oJson['aSEEMSG']		,aSEEMSG)
		cPathTemp  :=iif(oJson:HasProperty('cPathTemp')   ,oJson['cPathTemp']	,'\SPOOL\')
		aImgCode   :=iif(oJson:HasProperty('aImgCode')    ,oJson['aImgCode']	,aImgCode)
		FreeObj( oJson)
		if len(aImgCode) > 0
			CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," Len do aImgCode > 0")
			lImgCode:= (len(aImgCode[1]) >1)
			if lImgCode
				aBitmap:={}
			endif
			For nKK:=1 to len(aImgCode)
				CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," ForNExt do aImgCode["+cvaltochar(nKK)+"]")
				aItemBMP:= aImgCode[nKK]
				CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," aItemBMP com rn = "+cvaltochar(len(aItemBMP)))
				if len(aItemBMP)>1
					if lImgCode
						cNomBmp:= lower(GetSrvProfString("Startpath","") + aItemBMP[1])
						cBuffer:= Decode64(aItemBMP[2])
						CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," aItemBMP com rn = "+cvaltochar(nKK)+" "+cNomBmp)
						if !(file(cNomBmp))
							MEMOWRITE(cNomBmp,cBuffer)
							sleep(1000)
						endif
						aAdd(aBitmap, cNomBmp)
					endif
				endif
			next
		endif
		aRetXbo:=U_BoLeef(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrPix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,cPathTemp)
		lOk:=aRetXbo[1]
		if lOk
			if len(aRetXbo[2]) > 0
				oBjRet:= aRetXbo[2]
				CONOUT('[REST_XBOLEEF-RETORNO_U_XBOLLEEF]',VarINfo("oBjRet",oBjRet))
				if Valtype(oBjRet) == "A"
					if Len(oBjRet) > 0
						cJson := FWJsonSerialize(oBjRet)
					endif
				endif
			endif
		endif
	endif
Return({lOk,cJson})



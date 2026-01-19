#include "totvs.ch"

User Function FISTRFNFE()

	aadd(aRotina,{'Situação NFe no TMS','U_sitimportnf' , 0 , 3,0,NIL})

Return Nil


user function sitimportnf()

	Local cJson     := ""
	Local cF2Doc    := ALLTRIM(SF2->F2_DOC)
	Local cUrl      := "https://deployment-tms.lincros.com/api" As Character
	Local cUri      := "/v2/nota/situacao/importacao" As Character
	Local cPass     := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth     := " Bearer " + cPass
	Local aHeader   := {}
	Local nX        := 0

	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object


	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	DbSelectArea("SF2")
	DbSetOrder(1)
	if DbSeek(FWxFilial("SF2")+cF2Doc)

		IF !Empty(SF2->F2_TMSPROT)
			
			cProtoc := Alltrim(SF2->F2_TMSPROT)

			cJson := '{'
			cJson += '"protocolo":'+cProtoc+''
			cJson += '}'

    		oJson:FromJson(cJson)

			oRest:SetPath(cUri)
			oRest:SetPostParam(oJson:ToJson())
			If oRest:Post(aHeader)

				oJson:= JsonObject():New()
				cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
				oJson:FromJson(cRes)

				if oJson['situacao'] == 0
					FWAlertError('Nota Fiscal não importada ao TMS', "Nota no TMS" )
				endif
				if oJson['situacao'] == 1
					FWAlertWarning('Nota Fiscal em processo importação', "Nota no TMS" )
				endif
				if oJson['situacao'] == 2
					FWAlertSuccess('Nota Fiscal Importada no TMS', "Nota no TMS" )
				endif
				if oJson['situacao'] == 3
					FWAlertWarning('Nota Fiscal importada com erros', "Nota no TMS" )
				endif
				if oJson['situacao'] == 4
					FWAlertError('Encerrado Timeout', "Nota no TMS" )
				endif
				if oJson['situacao'] == 5
					FWAlertError(oJson['mensagemErro'], "Nota no TMS" )
					FWAlertError(oJson['causaErro'], "Nota no TMS" )
				endif
				if oJson['situacao'] == 6
					FWAlertWarning('Duplicado', "Nota no TMS" )
				endif

			endIf

		else
			FWAlertWarning('NF não possui protocolo TMS', "Nota no TMS" )
		endif

	endIf

Return .F.

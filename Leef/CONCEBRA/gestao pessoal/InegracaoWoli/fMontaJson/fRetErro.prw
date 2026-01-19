#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fRetErro  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para retornar o erro na integracao para gravar no log¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fRetErro(cJsonRet)
	local cMsgErro := ""
	Local   cEoL         := chr(13)+chr(10)

	Local cURLBase := GetMV("MV_XWLERR",,"")
	local cSJson := ""
	Local aHttpPost     := {}	
	local cRJson := ""
	Local cCodHttp      := ""
	local cError := ""

	local oResponse
	local oRetError

	local xCount := 1

	local lRet := .F.

	if cJsonRet == 'ERRO'
		return ""
	endif

	FWJsonDeserialize(cJsonRet,@oResponse)

	if AttIsMemberOf( oResponse, "IDLOTE"  )
		cSJson := cValtoChar(oResponse:IDLOTE)
		cMsgErro := "IdLote: "+cValtoChar(oResponse:IDLOTE)+cEoL
	else
		cMsgErro := "Nao foi possivel requisitar o erro. Segue Json de erro solicitacao: "+cEoL
		cMsgErro += cRJson
		return cMsgErro
	endif

	if AttIsMemberOf( oResponse, "QTDEINSERIDOS"  )
		cMsgErro += "Quantidade Incluida: " + cValtoChar(oResponse:QTDEINSERIDOS) + cEoL
	endif
	if AttIsMemberOf( oResponse, "QTDEALTERADOS"  )
		cMsgErro += "Quantidade Alterada: " + cValtoChar(oResponse:QTDEALTERADOS) + cEoL
	endif
	if AttIsMemberOf( oResponse, "QTDEDESATIVADOS"  )
		cMsgErro += "Quantidade Desativada: " + cValtoChar(oResponse:QTDEDESATIVADOS) + cEoL
	endif
	if AttIsMemberOf( oResponse, "QTDEERRO"  )
		cMsgErro += "Quantidade com Erro: " + cValtoChar(oResponse:QTDEERRO) + cEoL + cEoL
	endif

	aHttpPost	:= u_PostJson(cURLBase,cSJson)
	cCodHttp    := aHttpPost[1]
	cRJson		:= aHttpPost[2]
	cError 		:= aHttpPost[3] 

	lRet := FWJsonDeserialize(cRJson,@oRetError)

	If "200" $ cCodHttp .AND. "OK" $ cError
		IF(valType(oRetError) == 'A')
			for xCount := 1 to  len(oRetError)
				cMsgErro += "Erro " +cValtoChar(xCount)+ ": "+ cEoL
				cMsgErro += "Codigo: " + cValtoChar(oRetError[xCount]:CODIGO) + cEoL
				cMsgErro += "Mensagem: " + oRetError[xCount]:MENSAGEM + cEoL
				cMsgErro += "Registro: " + oRetError[xCount]:REGISTRO + cEoL + cEoL
			next xCount
			else
				cMsgErro += "Erro " +cValtoChar(xCount)+ ": "+ cEoL
				cMsgErro += "Codigo: " + cValtoChar(oRetError:CODIGO) + cEoL
				cMsgErro += "Mensagem: " + oRetError:MENSAGEM + cEoL
				cMsgErro += "Registro: " + oRetError:REGISTRO + cEoL + cEoL
		ENDIF
	else
		cMsgErro := "Nao foi possivel requisitar o erro. Segue Json de erro solicitacao: "+cEoL
		cMsgErro += cRJson
	endif

return cMsgErro
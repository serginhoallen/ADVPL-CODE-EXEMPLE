#include "totvs.ch"
#include "topconn.ch"

User Function gerimpressao()
	FwCallApp("gerenciamento_etiqueta")
Return

/*/{Protheus.doc} JsToAdvpl
	Envia os comandos para o frontend de acordo com o tipo da chamada enviada pelo
	mesmo.
	@type		function
	@author		TOTVS
	@since		18/06/2024
	@version	12.1.2310

	@param oWebChannel object, objeto com o socket aberto para comunicaÃ§Ã£o
	@param cType character, tipo/identificador para a chamada
	@param cContent character, conteÃºdo da chamada
/*/
//------------------------------------------------------------------------------
Static Function JsToAdvpl(oWebChannel,cType,cContent)
	local jDados
	local cJson := ""
    local cError
    If cType == 'printEtiqueta'
        jDados  := JsonObject():New()
    	cError  := jDados:FromJson(cContent)
		
		IF ! Empty(cError)
        	FWAlertError("Houve um erro na conversão do texto para objeto: " + cErro, "Falha no 'parse' do JSON")
    	else 
			if jDados["tipoEtiqueta"] =="EMBALAGEM"
				
				U_embalagem(jDados)
			elseIf jDados["tipoEtiqueta"] =="ENTRADA"
				
				u_entradaDeMaterial(jDados)
			elseIf jDados["tipoEtiqueta"] =="JATOTINTA"
				u_etTambor(jDados)
			elseIf jDados["tipoEtiqueta"] =="PRODUTOESPECIAL"
				
				u_produtoEspecial(jDados)
			elseIf jDados["tipoEtiqueta"] =="PRODUTOESPECIALB"
				
				u_prodEspB(jDados)	
			elseIf jDados["tipoEtiqueta"] =="PRODUTOESPECIALG"
				u_prodEspG(jDados)
			elseIf jDados["tipoEtiqueta"] =="TAMBORTINTA"
				u_etTbTinta(jDados)
			elseIf jDados["tipoEtiqueta"] =="TAMBORSOLVENTE"
				u_etTabSolvente(jDados)
			elseIf jDados["tipoEtiqueta"] =="BULA"
				u_bula(jDados)
			endIf
		EndIf

        //oWebChannel:AdvPLToJS('printEtiqueta', cValToChar(MostrarSaldo(cContent)))
	ElseIf cType == 'sendCodigo'
		cJson := u_getProduto(cContent)
		oWebChannel:AdvPLToJS('getProduto', cJson)
	ElseIf cType == 'sendLote'
		cJson := getLote(cContent)
		oWebChannel:AdvPLToJS('getLote', cJson)
	ElseIf cType == 'sendPrint'
		cJson := getImp()
		oWebChannel:AdvPLToJS('getPrint', cJson)
    ElseIf cType == 'balanca'
		nPesoRet := u_zLeBalanca("TOLEDO")
		oWebChannel:AdvPLToJS('getPesoBalanca', cValToChar(nPesoRet))
	EndIf
Return


user function getProduto(cProduto)
	 local jDados  := JsonObject():New()
	 local cTipoEmbalagem := ""
	 default  cProduto := ""

	
	dbSelectArea("SB1")
	SB1->(DbSetOrder(1))
	if SB1->(DbSeek(xFilial("SB1")+PadR(cProduto,tamSx3("B1_COD")[1])))
		jDados["B1_COD"] := SB1->B1_COD
		jDados["B1_DESC"] := SB1->B1_DESC
		jDados["B1_CODGTIN"] := SB1->B1_CODGTIN
		jDados["B1_CODBAR"] := SB1->B1_CODBAR
		jDados["B1_XDILUEN"]   := IIF(SB1->(fieldPos("B1_XDILUEN")>0), SB1->B1_XDILUEN, " ")
		jDados["B1_XCATALI"]   := IIF(SB1->(fieldPos("B1_XCATALI")>0), SB1->B1_XCATALI, " ")
		jDados["B1_GRUPO"]      := SB1->B1_GRUPO

		If SB1->B1_TIPO =="PA"
            cTipoEmbalagem := Right( allTrim(SB1->B1_COD), 2 )
			if cTipoEmbalagem == "GL"
				jDados["EMBALAGEM"] := "1/1 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "BD"
				jDados["EMBALAGEM"] := "1/51 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "LA"
				jDados["EMBALAGEM"] := "1/50 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "QT"
				jDados["EMBALAGEM"] := "1/4 - "+cTipoEmbalagem		
			elseIf cTipoEmbalagem == "LR"
				jDados["EMBALAGEM"] := "1/16 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "TB"
				jDados["EMBALAGEM"] := "1/55 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "LV"
				jDados["EMBALAGEM"] := "1/8 - "+cTipoEmbalagem
			elseIf cTipoEmbalagem == "SO"
				jDados["EMBALAGEM"] := "1/9 - "+cTipoEmbalagem
		    endIf
		
		else 
			jDados["EMBALAGEM"] := "nda"	
		endIf	
		dbSelectArea("SB5")
		SB5->(DbSetOrder(1))
		if SB5->(DbSeek(xFilial("SB5")+SB1->B1_COD))
			jDados["B5_ONU"]   := IIF(SB5->(fieldPos("B5_DESCNFE")>0), SB5->B5_DESCNFE, " ")
		else 
			jDados["B5_ONU"]   := ""
		endIF
		jDados["DADOS_GHS"] := U_buscaDadosGHS(u_codApi(alltrim(SB1->B1_COD)))//U_buscaDadosGHS("123%20Solventex")
	endIf


return jDados:toJson()



static function getLote(cProduto)

	local cQuery := ""
	local cAlias := getNextAlias()
	local jDados := JsonObject():New()
	local jOp 	 := JsonObject():New()
	local aJson := {}
	local cJson  := ""
	default cProduto := ""


	cQuery := "SELECT distinct  C2_NUM  FROM "+retSqlName("SC2")+" WHERE D_E_L_E_T_='' AND C2_PRODUTO='"+u_trataProdPI(allTrim(cProduto))+"'  AND C2_FILIAL = '" + xFilial("SC2") +"'"
	
	tcQuery cQuery New Alias (cAlias)

	if (cAlias)->(!EOF())
		while (cAlias)->(!EOF())
			jOp 	       := JsonObject():New()
			jOp["value"]   := allTrim((cAlias)->C2_NUM )
			jOp["label"]   := allTrim((cAlias)->C2_NUM )
			aadd(aJson,jOp)
			(cAlias)->(DbSkip())
		endDo
	else
		jOp 	       := JsonObject():New()	
		jOp["value"]   := "  "
		jOp["label"]   := "Lote não encontrado"
		aadd(aJson,jOp)

    endIf
	(cAlias)->(DbCloseArea())
	jDados:set(aJson)
	cJson := jDados:toJson()

return cJson


static function getImp()

	local cQuery := ""
	local cAlias := getNextAlias()
	local jDados := JsonObject():New()
	local jFila 	 := JsonObject():New()
	local aJson := {}
	local cJson  := ""
	


	cQuery := "SELECT  CB5_CODIGO,CB5_DESCRI  FROM "+retSqlName("CB5")+" WHERE D_E_L_E_T_='' AND CB5_FILIAL = '" + xFilial("CB5") +"'"
	
	tcQuery cQuery New Alias (cAlias)

	if (cAlias)->(!EOF())
		while (cAlias)->(!EOF())
			jFila 	       := JsonObject():New()
			jFila["value"]   := allTrim((cAlias)->CB5_CODIGO )
			jFila["label"]   := allTrim((cAlias)->CB5_DESCRI )
			aadd(aJson,jFila)
			(cAlias)->(DbSkip())
		endDo
	else
		jFila 	       := JsonObject():New()	
		jFila["value"]   := "  "
		jFila["label"]   := "Dispositivo não encontrado"
		aadd(aJson,jFila)

    endIf
	(cAlias)->(DbCloseArea())
	jDados:set(aJson)
	cJson := jDados:toJson()

return cJson





user function tstRot()
  RpcClearEnv()
  RpcSetType(3)
  RpcSetEnv("01","0102")

  getLote()
return

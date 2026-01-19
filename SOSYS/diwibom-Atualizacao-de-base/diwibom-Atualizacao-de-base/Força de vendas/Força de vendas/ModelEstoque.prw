#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ModelRest 1.PRW                                                                 ##
// Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
// Data......: 12/04/2024                                                                 ##
// Objetivo..: API Busca de inforamções do Estoque                                        ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL MESTOQUE DESCRIPTION 'ESTOQUE'
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATATEST AS STRING
	WSMETHOD GET DESCRIPTION "Consulta do Estoque" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/MESTOQUE?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE MESTOQUE
	Local oJson      := JsonObject():new() // Inicia o objeto json
	Local cQuery     := ""
	Local cEmissao   := DTOS(Date())
	Local aObj       := {}
	Local aResp       := {"Sem estoque"}
	Local _nParti    := 0
	Local _cVendedor := self:CODVENDEDOR
	Local cDataTEST  := self:DATATEST
	Local cTmpAlias  := GetNextAlias()
	Local lRet       := .F.
	Local lTemEst    := .F.
	
	Static cId     := ""
	Static cRotina := "MESTOQUE"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta do Estoque"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(_cVendedor) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(_cVendedor)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(_cVendedor)

		cQuery := "SELECT  B1_COD, B1_GRUPO, SUM(C7.C7_QUANT) AS TOTAL_QUANTIDADE, SUM(C7.C7_TOTAL) AS TOTAL_VALOR, C7.C7_EMISSAO "
		cQuery += " FROM "+RetSQLName("SC7")+" C7 WITH (NOLOCK) "
		cQuery += " INNER JOIN "+RetSQLName("SB1")+" B1 WITH (NOLOCK) ON B1_COD = C7.C7_PRODUTO "
		If Empty(cDataTEST)
			cQuery += " WHERE C7_EMISSAO = '"+cEmissao+"'"
		else
			cQuery += " WHERE C7_EMISSAO = '"+cDataTEST+"'"
		endif
		cQuery += " GROUP BY B1_COD, B1_GRUPO, C7.C7_EMISSAO "
		cQuery += " ORDER BY 1 "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmpAlias,.T.,.T.)
		Do While (cTmpAlias)->(!EOF())

			_cPerMeta :=  ""
			_cB1COD   :=  AllTrim((cTmpAlias)->B1_COD)
			_nSld     :=  (cTmpAlias)->TOTAL_VALOR
			_cMes     :=  SubStr(cEmissao,5,2)
			_cAno     :=  SubStr(cEmissao,1,4)

			_sQuery := ""
			_sQuery += " select TOP 1 * FROM "
			_sQuery += " (Select DISTINCT SUBSTRING(ZN_MESANO,3,4)+SUBSTRING(ZN_MESANO,1,2) AS ANOMES, ZN_MESANO "
			_sQuery += " from "+RetSqlName("SZN010")+" DAT "
			_sQuery += " where DAT.D_E_L_E_T_ =' ' "
			_sQuery += " AND  ZN_MESANO = '"+_cMes+_cAno+" ' "
			_sQuery += " ) TOP1  "
			_sQuery += " Order by 1 DESC "
			_aRetQry = U_Qry2Array (_sQuery)

			If Len(_aRetQry) > 0
				_cPerMeta := _aRetQry[1][2] //ZN_MESANO


				_aArea3 := GetArea()
				cTmpAlias3 := GetNextAlias()
				_sQuery := ""
				_sQuery := " select * , Round(META/TOTAL,4) As PARTI "
				_sQuery += " from (select ZN_VENDE, ZN_GRUPO, ZN_TOTAL AS META, "
				_sQuery += " (select SUM(ZN_TOTAL) "
				_sQuery += " from "+RetSqlName("SZN010")+" TOT "
				_sQuery += " where TOT.D_E_L_E_T_ =' ' "
				_sQuery += " and TOT.ZN_MESANO = '"+_cPerMeta+"' "
				_sQuery += " and TOT.ZN_GRUPO = SZN.ZN_GRUPO) AS TOTAL "
				_sQuery += " from "+RetSqlName("SZN010")+" SZN "
				_sQuery += " where SZN.D_E_L_E_T_ =' ' "
				_sQuery += " and SZN.ZN_VENDE = '"+_cVendedor+"' "
				_sQuery += " and SZN.ZN_GRUPO = '"+(cTmpAlias)->B1_GRUPO+"' "
				_sQuery += " and SZN.ZN_MESANO = '"+_cPerMeta+"') PERC "

				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
				If !(cTmpAlias3)->(EOF())
					_nParti := (cTmpAlias3)->PARTI
				End If
				(cTmpAlias3)->(DbCloseArea())
				RestArea(_aArea3)

			Else

				_nParti := 0

			Endif

			//20171005 - zera o valor de participação para mandar no formato antigo... Solicitação do Rudi


			if _nParti > 0
				_cQtdDisp := round(_nSld * _nParti,2)
			Else
				//_cQtdDisp := strzero (round(_nSld/22,2), 12) + "00" - 20190214 - Ajuste nova regra
				_cQtdDisp := PercPart(AllTrim((cTmpAlias)->B1_GRUPO),AllTrim(_cVendedor),_nSld)

				if _cQtdDisp <= 0 //20200824 klaus
					_cQtdDisp := 0
				else
					_cQtdDisp := _cQtdDisp
				endIf
			Endif


			if _cQtdDisp > 0
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['CodProduto'] :=  ALLTRIM((cTmpAlias)->B1_COD)
				aObj[Len(aObj)]['Estoque']    :=  _cQtdDisp
				lRet := .T.
				lTemEst := .T.
			endif

			(cTmpAlias)->(dbskip())

		enddo

		if !lTemEst
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['Retorno'] :=  aResp[1]
		endif

		(cTmpAlias)->(DbCloseArea())

		oJson:set(aObj)

		oJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := _cVendedor
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := _cVendedor
			cObs:= "Json vazio"
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif

		self:SetResponse(oJson)
	Endif

Return .T.



Static Function PercPart(cGrpProd,cRota,nSald)
//20190214 - Função para calcular o estoque por rota, com base em nova regra definida com base no percentual de participação

	Local nPerc		:= 0
	Local nQtdDisp	:= 0

	//20190905 - Criado cadastro de percentuais, se encontrou não faz manual.
	_aAreaAtual := GetArea()

	DbSelectArea("ZZU")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZU")+cGrpProd+cRota)
		nPerc := ZZU->ZZU_PERC
	EndIf

	RestArea(_aAreaAtual)

	If nPerc > 0

		//20221208 - Saldo menos o disponibilizado para o b2b
		_nPEnvEstq  := 100 - SuperGetMV("DW_B2BPSLD", .F., 0)
		If cGrpProd <> '0004'
			nSald := NoRound(nSald * (_nPEnvEstq / 100),0)
		Endif

		nQtdDisp := Round(((nPerc * nSald)/100),2)
	EndIf

Return nQtdDisp

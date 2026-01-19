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
// Objetivo..: API Busca de inforamções dos clientes prospectados                         ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CLIPROS DESCRIPTION 'CLIENTES PROSPECTADOS'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Clientes Prospectados" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CLIPROS?CODVENDEDOR=012""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CLIPROS
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local _sQuery     := ""
	Local aObj        := {}
	Local cVend       := self:CODVENDEDOR
	Local cTmpAlias  := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CLIPROS"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Clientes Prospectados"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cVend) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cVend)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	_sQuery := ""
	_sQuery += " SELECT SUS.US_COD,"
	_sQuery += "        SUS.US_NOME,"
	_sQuery += "        SUS.US_NREDUZ,"
	_sQuery += "        SUS.US_END,"
	_sQuery += "        SUS.US_CONTATO,"
	_sQuery += "        SUS.US_BAIRRO,"
	_sQuery += "        SUS.US_MUN,"
	_sQuery += "        SUS.US_EST,"
	_sQuery += "        SUS.US_TEL,"
	_sQuery += "        SUS.US_INSCR,"
	_sQuery += "        SUS.US_CGC,"
	_sQuery += "        SUS.US_COND,"
	_sQuery += "        SUS.US_LC,"
	_sQuery += "        SUS.US_EMAIL,"
	_sQuery += "        SUS.US_DATA,"
	_sQuery += "        SUS.US_CEP,"
	_sQuery += "        SUS.US_CANAL,"
	_sQuery += "        SUS.US_TEL1,"
	_sQuery += "        SUS.US_TEL2,"
	_sQuery += "        SUS.US_INSCRM,"
	_sQuery += "        SUS.US_SOCIO1,"
	_sQuery += "        SUS.US_CPF1,"
	_sQuery += "        SUS.US_SOCIO2,"
	_sQuery += "        SUS.US_CPF2,"
	_sQuery += "        SUS.US_BANCO,"
	_sQuery += "        SUS.US_AGENCIA,"
	_sQuery += "        SUS.US_CONTA,"
	_sQuery += "        SUS.US_FREQUEN,"
	_sQuery += "        SUS.US_PRAZO,"
	_sQuery += "        SUS.US_DTLIMPR"
	_sQuery += "   FROM "+RetSQLName("SUS")+" SUS "
	_sQuery += "  WHERE SUS.D_E_L_E_T_ = '' "
	_sQuery += "    AND SUS.US_FILIAL  = '"+xFilial("SUS")+"' "
	_sQuery += "    AND SUS.US_VEND    = '"+cVend+"'"
	_sQuery += "    AND SUS.US_STATUS  IN ('1','2','3','4') "
	_sQuery += " ORDER BY SUS.US_COD "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmpAlias,.T.,.T.)
	//oExec := FWExecStatement():New(_sQuery)
	//oExec:SetString(1,cVend)
	//cTmpAlias:=oExec:OpenAlias()

	Do While !(cTmpAlias)->(EOF())

		aadd(aObj,JsonObject():new())

		aObj[Len(aObj)]['Codigo']   := StrZero(VAL((cTmpAlias)->US_COD),08)
		aObj[Len(aObj)]['Nome']     := AllTrim(LEFT((cTmpAlias)->US_NOME,40))
		aObj[Len(aObj)]['Fantasia'] := AllTrim(LEFT((cTmpAlias)->US_NREDUZ,40))
		aObj[Len(aObj)]['Ender']    := AllTrim(LEFT((cTmpAlias)->US_END,40))
		aObj[Len(aObj)]['Contato']  := AllTrim(LEFT((cTmpAlias)->US_CONTATO,15))
		aObj[Len(aObj)]['Bairro']   := AllTrim(LEFT((cTmpAlias)->US_BAIRRO,20))
		aObj[Len(aObj)]['Cidade']   := AllTrim(LEFT((cTmpAlias)->US_MUN,20))
		aObj[Len(aObj)]['UF']       := AllTrim((cTmpAlias)->US_EST)
		aObj[Len(aObj)]['Fone1']    := AllTrim((cTmpAlias)->US_TEL)
		aObj[Len(aObj)]['Num_Insc'] := AllTrim(LEFT((cTmpAlias)->US_INSCR,14))
		aObj[Len(aObj)]['Num_CNPJ'] := Alltrim((cTmpAlias)->US_CGC)
		aObj[Len(aObj)]['Id_Tab']   := Alltrim((cTmpAlias)->US_COND)
		aObj[Len(aObj)]['Lim_Vlr']  := STRZERO(((cTmpAlias)->US_LC*100),08)
		aObj[Len(aObj)]['Bloqueio'] := "2"
		aObj[Len(aObj)]['CodLP']    := "000"
		aObj[Len(aObj)]['CodOper']  := "000"
		aObj[Len(aObj)]['DtUltCom'] := "00000000"
		aObj[Len(aObj)]['Mail']     := Alltrim((cTmpAlias)->US_EMAIL)
		aObj[Len(aObj)]['AtvIntv']  := "01"
		aObj[Len(aObj)]['DtCadast'] := Alltrim((cTmpAlias)->US_DATA)
		aObj[Len(aObj)]['Potencial']:= "D"
		aObj[Len(aObj)]['Matraso']  := "000000"
		aObj[Len(aObj)]['CEP']      := Alltrim((cTmpAlias)->US_CEP)
		aObj[Len(aObj)]['Canal']    := STRZERO(VAL(ALLTRIM((cTmpAlias)->US_CANAL)),04)
		aObj[Len(aObj)]['Fone2']    := Alltrim((cTmpAlias)->US_TEL1)
		aObj[Len(aObj)]['Fone3']    := Alltrim((cTmpAlias)->US_TEL2)
		aObj[Len(aObj)]['ConAnive'] := "00000000"
		aObj[Len(aObj)]['InscMun']  := Alltrim((cTmpAlias)->US_INSCRM)
		aObj[Len(aObj)]['Socio1']   := Alltrim(LEFT((cTmpAlias)->US_SOCIO1,30))
		aObj[Len(aObj)]['CPFsocio1']:= Alltrim((cTmpAlias)->US_CPF1)
		aObj[Len(aObj)]['Socio2']   := Alltrim(LEFT((cTmpAlias)->US_SOCIO2,30))
		aObj[Len(aObj)]['CPFSocio2']:= Alltrim((cTmpAlias)->US_CPF2)
		aObj[Len(aObj)]['Banco']    := Alltrim((cTmpAlias)->US_BANCO)
		aObj[Len(aObj)]['Agencia']  := STRZERO(VAL((cTmpAlias)->US_AGENCIA),07)
		aObj[Len(aObj)]['Conta']    := STRZERO(VAL((cTmpAlias)->US_CONTA),15)
		aObj[Len(aObj)]['Frequenc'] := STRZERO(VAL((cTmpAlias)->US_FREQUEN),03)
		aObj[Len(aObj)]['Praz_ent'] := Alltrim(LEFT((cTmpAlias)->US_PRAZO,3))
		aObj[Len(aObj)]['LibBoni']  := "B"
		aObj[Len(aObj)]['Libvlped'] := "N"
		aObj[Len(aObj)]['LibInven'] := "N"
		aObj[Len(aObj)]['DtLimV']   := Alltrim((cTmpAlias)->US_DTLIMPR)

		lRet := .T.

		(cTmpAlias)->(dbskip())

	enddo

	(cTmpAlias)->(DbCloseArea())

	oJson:set(aObj)

	oJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := cVend
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	else
		cStatus :=  "1"
		cId := cVend
		cObs:= "Json vazio"
		cJson := oJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

	self:SetResponse(oJson)

Return .T.

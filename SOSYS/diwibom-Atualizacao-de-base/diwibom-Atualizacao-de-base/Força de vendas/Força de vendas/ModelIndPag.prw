#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

//#########################################################################################
//-------------------------------------------------------------------------------------- ##
//Fonte: ModelRest 1.PRW                                                                 ##
//Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
//-------------------------------------------------------------------------------------- ##
//Autor.....: Sérgio Simões - Sosys Business Insight                                     ##
//Data......: 12/04/2024                                                                 ##
//Objetivo..: API Busca de inforamções Indenizações PAGAS                                ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL INDPAGAS DESCRIPTION 'Indenizações PAGAS'
	WSDATA CODVENDEDOR AS STRINGS
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "INDENIZACAO PAGAS" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/INDPAGAS?CODVENDEDOR=0123456789"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE INDPAGAS
	Local jGetJson   := JsonObject():new() // Inicia o objeto json
	Local _sQuery    := ""
	Local _cDescri   := ""
	Local aObj       := {}
	Local _cVendedor := self:CODVENDEDOR
	Local cDataIni   := self:DATAINI
	Local cDataFim   := self:DATAFIM
	Local cTmpAlias  := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "INDPAGAS"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "INDENIZACAO PAGAS"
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

	if ValType(self:DATAINI) == 'U'
		cDataIni := ""
	endif

	if ValType(self:DATAFIM) == 'U'
		cDataFim := ""
	endif

	If !Empty(cDataIni)
		cDataIni := CTOD(cDataIni)
		cDataIni := DTOS(cDataIni)
	endif
	If !Empty(cDataFim)
		cDataFim := CTOD(cDataFim)
		cDataFim := DTOS(cDataFim)
	endif

	If !Empty(_cVendedor)
		_sQuery := ""
		_sQuery := "SELECT SZD.ZD_CLIENTE, "
		_sQuery += "       SZD.ZD_LOJA, "
		_sQuery += "       SZD.ZD_NUMNF, "
		_sQuery += "       SZD.ZD_EMINF, "
		_sQuery += "       SZD.ZD_DTPGIND, "
		_sQuery += "       SA1.A1_VEND, "
		_sQuery += "       SZD.ZD_CODIGO, "
		_sQuery += "       SZD.ZD_TIPOPES, "
		_sQuery += "       SZD.ZD_TIPO, "
		_sQuery += "       SZD.ZD_CPF, "
		_sQuery += "       SZD.ZD_AGENCIA, "
		_sQuery += "       SZD.ZD_CONTA, "
		_sQuery += "       SZD.ZD_BCO, "  // 20140912 - adicionado o campo de banco
		_sQuery += "       SZD.ZD_VALOR AS VALOR "
		_sQuery += "  FROM "+RetSqlName("SZD")+" SZD, "
		_sQuery += "       "+RetSqlName("SA1")+" SA1 "
		_sQuery += " WHERE SZD.ZD_CLIENTE = SA1.A1_COD "
		_sQuery += "   AND SZD.ZD_LOJA    = SA1.A1_LOJA "
		_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"'"
		_sQuery += "   AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
		_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
		_sQuery += "   AND SZD.D_E_L_E_T_ = '' "
		_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
		If Empty(cDataIni) .AND. Empty(cDataFim)
			_sQuery+= "     AND SZD.ZD_DATA >= '20130101'"
		endif
		If !Empty(cDataIni)
			_sQuery+= " AND SZD.ZD_DATA >= '"+cDataIni+"'"
		endif
		If !Empty(cDataFim)
			_sQuery+= " AND SZD.ZD_DATA <= '"+cDataFim+"'"
		endif
		_sQuery += " ORDER BY SZD.ZD_CODIGO "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

		//oExec := FWExecStatement():New(_sQuery)
		//oExec:SetString(1,_cVendedor)
		//if !Empty(cDataIni) .AND. Empty(cDataFim)
		//	oExec:SetString(2,cDataIni)
		//endif
		//if !Empty(cDataFim) .AND. Empty(cDataIni)
		//	oExec:SetString(2,cDataFim)
		//endif
		//if !Empty(cDataIni).AND. !Empty(cDataFim)
		//	oExec:SetString(2,cDataIni)
		//	oExec:SetString(3,cDataFim)
		//endif
		//cTmpAlias:=oExec:OpenAlias()

		Do While !(cTmpAlias)->(EOF())

			incproc("Indenizacoes Pagas ..."+(cTmpAlias)->zd_codigo)

			_cDescri := ""


			If !Empty((cTmpAlias)->ZD_NUMNF)
				_cDescri += "Nota fiscal: "+alltrim((cTmpAlias)->ZD_NUMNF)+" |"
			Endif

			If !Empty((cTmpAlias)->ZD_EMINF)
				_cDescri += "Emissao NF: "+DTOC(STOD((cTmpAlias)->ZD_EMINF))+" |"
			Endif

			If !Empty((cTmpAlias)->ZD_TIPO)
				_cDescri += Alltrim(FBuscaCpo("SX5",1,xFilial("SX5")+"Z1"+(cTmpAlias)->ZD_TIPO,"X5_DESCRI")) +" |"
			Endif

			If !Empty((cTmpAlias)->ZD_TIPOPES) .and. !Empty((cTmpAlias)->ZD_CPF)
				_cDescri += "Pessoa: "+alltrim((cTmpAlias)->ZD_TIPOPES) + " " + alltrim((cTmpAlias)->ZD_CPF) + " |"
			Endif

			If !Empty((cTmpAlias)->ZD_AGENCIA)
				_cDescri += "Banco: "+Alltrim((cTmpAlias)->ZD_BCO) + " Agencia: "+Alltrim((cTmpAlias)->ZD_AGENCIA) + " Conta: "+Alltrim((cTmpAlias)->ZD_CONTA) + "|"
			Endif

			//20180125 - Inclusão do valor no campo livre
			If (cTmpAlias)->VALOR > 0
				_cDescri += "Valor: "+Alltrim(CValtoChar((cTmpAlias)->VALOR)) + " |"
			Endif

			_cDescri := PADR(Left(_cDescri,400),400) // tamanho do campo


			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['CodInd']   := Alltrim((cTmpAlias)->ZD_CODIGO)
			aObj[Len(aObj)]['DataPagamento']   := (cTmpAlias)->ZD_DTPGIND
			aObj[Len(aObj)]['DescricaoPag'] := _cDescri

			lRet := .T.
			
			(cTmpAlias)->(dbskip())

		enddo

		(cTmpAlias)->(DbCloseArea())

		jGetJson:set(aObj)

		jGetJson:toJson()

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

		self:SetResponse(jGetJson)

	Endif

Return .T.

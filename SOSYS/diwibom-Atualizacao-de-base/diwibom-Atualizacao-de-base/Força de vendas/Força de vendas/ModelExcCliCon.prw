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
// Objetivo..: API Busca de inforamções dos Clientes exclusivos concorrentes              ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CLIEXCON DESCRIPTION 'CLIENTES EXCLUSIVOS CONCORRENTES'
	WSDATA CODVENDEDOR AS STRING
	WSMETHOD GET DESCRIPTION "Clientes exclusivos concorrentes" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CLIEXCON?CODVENDEDOR=012345"// Devolver se um modelo de vinho já existe na tabela SA1

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CLIEXCON
	Local oJson := JsonObject():new() // Inicia o objeto json
	Local _cVendedor := self:CODVENDEDOR
	Local _sQuery  := ""
	Local cTmpAlias:= GetNextAlias()
	Local aObj     := {}
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CLIEXCON"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Clientes exclusivos concorrentes"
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

	If !Empty(_cVendedor)   //Se o vendedor não tiver vazio

		_sQuery := ""
		_sQuery := "SELECT SZH.ZH_CODIGO, "
		_sQuery += "       SZH.ZH_NOME, "
		_sQuery += "       SZH.ZH_NREDUZ, "
		_sQuery += "       SZH.ZH_END, "
		_sQuery += "       SZH.ZH_CONTATO, "
		_sQuery += "       SZH.ZH_BAIRRO, "
		_sQuery += "       SZH.ZH_MUN, "
		_sQuery += "       SZH.ZH_VEND, "
		_sQuery += "       SZH.ZH_UF, "
		_sQuery += "       SZH.ZH_TEL, "
		_sQuery += "       SZH.ZH_TEL1, "
		_sQuery += "       SZH.ZH_TEL2, "
		_sQuery += "       SZH.ZH_CGC, "
		_sQuery += "       SZH.ZH_COND, "
		_sQuery += "       SZH.ZH_LC, "
		_sQuery += "       SZH.ZH_TABELA, "
		_sQuery += "       SZH.ZH_EMAIL, "
		_sQuery += "       SZH.ZH_DTCAD, "
		_sQuery += "       SZH.ZH_CEP, "
		_sQuery += "       SZH.ZH_POTENCI, "
		_sQuery += "       SZH.ZH_CANAL, "
		_sQuery += "       SZH.ZH_ANIVER, "
		_sQuery += "       SZH.ZH_INSCR, "
		_sQuery += "       SZH.ZH_INSCRM, "
		_sQuery += "       SZH.ZH_SOCIO1, "
		_sQuery += "       SZH.ZH_CPFSOC1, "
		_sQuery += "       SZH.ZH_SOCIO2, "
		_sQuery += "       SZH.ZH_CPFSOC2, "
		_sQuery += "       SZH.ZH_NOMBCO, "
		_sQuery += "       SZH.ZH_NUMAGE, "
		_sQuery += "       SZH.ZH_NUMCTA, "
		_sQuery += "       SZH.ZH_FREQUEN, "
		_sQuery += "       SZH.ZH_PRAZO, "
		_sQuery += "       SZH.ZH_ACTVEND,"
		_sQuery += "       SZH.ZH_VLCTRCQ,"
		_sQuery += "       SZH.ZH_FAIXAVL,"
		_sQuery += "       SZH.ZH_POSSCNQ"
		_sQuery += "  FROM "+RetSqlName("SZH")+" SZH "
		_sQuery += " WHERE SZH.ZH_FILIAL  = '"+xFilial("SZH")+"' "
		_sQuery += "   AND SZH.D_E_L_E_T_ = '' "
		_sQuery += "   AND SZH.ZH_VEND    = '"+_cVendedor+"'"
		_sQuery += "   AND SZH.ZH_CODIGO  > '000999' "
		_sQuery += " ORDER BY SZH.ZH_CODIGO "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

		//oExec := FWExecStatement():New(_sQuery)
		//oExec:SetString(1,_cVendedor)
		//cTmpAlias:=oExec:OpenAlias()

		Do While (cTmpAlias)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']          := StrZero(VAL((cTmpAlias)->ZH_CODIGO),8)                                          //Codigo do cliente
			aObj[Len(aObj)]['Nome']            := Alltrim((cTmpAlias)->ZH_NOME)                                                   //Nome do cliente
			aObj[Len(aObj)]['Fantasia']        := Alltrim((cTmpAlias)->ZH_NREDUZ)                                                 //Nome fantasia
			aObj[Len(aObj)]['Ender']           := Alltrim((cTmpAlias)->ZH_END)                                                    //Endereco
			aObj[Len(aObj)]['Contato']         := Alltrim((cTmpAlias)->ZH_CONTATO)                                                //Nome do contato
			aObj[Len(aObj)]['Bairro']          := Alltrim((cTmpAlias)->ZH_BAIRRO)                                                 //Bairro
			aObj[Len(aObj)]['Cidade']          := Alltrim((cTmpAlias)->ZH_MUN)                                                    //Cidade
			aObj[Len(aObj)]['UF']              := Alltrim((cTmpAlias)->ZH_UF)                                                     //Estado ou UF
			aObj[Len(aObj)]['Fone1']           := Alltrim((cTmpAlias)->ZH_TEL)                                                    //Telefone
			aObj[Len(aObj)]['Insc']            := Alltrim((cTmpAlias)->ZH_INSCR)                                                  //Inscricao Estadual
			aObj[Len(aObj)]['CNPJ']            := Alltrim((cTmpAlias)->ZH_CGC)                                                    //CGC
			aObj[Len(aObj)]['Tab']             := Alltrim((cTmpAlias)->ZH_COND)                                                   //Condicao de pagamento
			aObj[Len(aObj)]['LimValor']        := IIf((cTmpAlias)->ZH_LC>99999999,"99999999",StrZero((cTmpAlias)->ZH_LC * 100,8)) //Limite de credito
			aObj[Len(aObj)]['Bloqueio']        := "1"                                                                             //Bloqueio
			aObj[Len(aObj)]['CodLP']           := Alltrim((cTmpAlias)->ZH_TABELA)                                                 //Codigo da lista de precos
			aObj[Len(aObj)]['CodOper']         := "000"                                                                           //Codigo da operacao
			aObj[Len(aObj)]['DataUltComp']     := "00000000"                                                                      //Data da ultima compra
			aObj[Len(aObj)]['eMail']           := Alltrim((cTmpAlias)->ZH_EMAIL)                                                  //E-mail - versao nova alterar para 60
			aObj[Len(aObj)]['AtivoInativo']    := "01"                                                                            //Cliente 1=Ativo/2=Inativo
			aObj[Len(aObj)]['DatadeCadas']     := Alltrim((cTmpAlias)->ZH_DTCAD)                                                  //Data de cadastro
			aObj[Len(aObj)]['Potencial']       := Alltrim((cTmpAlias)->ZH_POTENCI)                                                //Potencial do cliente - 20131114 - ver para atualizar com Elano
			aObj[Len(aObj)]['MediaDeAtraso']   := "000000"                                                                        //Media de atraso
			aObj[Len(aObj)]['CEP']             := Alltrim((cTmpAlias)->ZH_CEP)                                                    //CEP
			aObj[Len(aObj)]['Canal']           := Alltrim((cTmpAlias)->ZH_CANAL)                                                  //Codigo do canal
			aObj[Len(aObj)]['Fone2']           := Alltrim((cTmpAlias)->ZH_TEL1)                                                   //Telefone 1
			aObj[Len(aObj)]['Fone3']           := Alltrim((cTmpAlias)->ZH_TEL2)                                                   //Telefone 2
			aObj[Len(aObj)]['ConAniver']       := Alltrim((cTmpAlias)->ZH_ANIVER )                                                //Data de aniversario do contato
			aObj[Len(aObj)]['InscMun']         := Alltrim((cTmpAlias)->zh_inscrm)                                                 //Inscricao municipal
			aObj[Len(aObj)]['Socio1']          := Alltrim((cTmpAlias)->zh_socio1)                                                 //Nome do socio 1
			aObj[Len(aObj)]['CPFsocio1']       := Alltrim((cTmpAlias)->zh_cpfsoc1)                                                //CPF do socio 1
			aObj[Len(aObj)]['Socio2']          := Alltrim((cTmpAlias)->zh_socio2)                                                 //Nome do socio 2
			aObj[Len(aObj)]['CPFSocio2']       := Alltrim((cTmpAlias)->zh_cpfsoc2)                                                //CPF do socio 2
			aObj[Len(aObj)]['Banco']           := Alltrim((cTmpAlias)->zh_nombco)                                                 //Nome do banco
			aObj[Len(aObj)]['Agencia']         := Alltrim((cTmpAlias)->zh_numage)                                                 //Numero da agencia
			aObj[Len(aObj)]['Conta']           := Alltrim((cTmpAlias)->zh_numcta)                                                 //Numero da conta
			aObj[Len(aObj)]['Frequencia']      := strzero(val((cTmpAlias)->zh_frequen),3)                                         //Frequencia de visita
			aObj[Len(aObj)]['PrazoDeEntrega']  := strzero(val((cTmpAlias)->zh_prazo),3)                                           //Prazo de entrega
			aObj[Len(aObj)]['Poss']            := Alltrim((cTmpAlias)->ZH_POSSCNQ )                                               //Possibilidade de conquista
			aObj[Len(aObj)]['Acao']            := Alltrim((cTmpAlias)->ZH_ACTVEND)                                                //Acao de vendas
			aObj[Len(aObj)]['Conquista']       := IIf((cTmpAlias)->ZH_VLCTRCQ > 999, STRZERO(((cTmpAlias)->ZH_VLCTRCQ),08), STRZERO(((cTmpAlias)->ZH_VLCTRCQ*100),08) ) //Valor do contrato para conquista
			aObj[Len(aObj)]['Faixa']           := IIf((cTmpAlias)->ZH_FAIXAVL > 999, STRZERO(((cTmpAlias)->ZH_FAIXAVL),05) , STRZERO(((cTmpAlias)->ZH_FAIXAVL*100),05) ) //Faixa de volume
		
			lRet := .T.

			(cTmpAlias)->(dbskip())

		Enddo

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

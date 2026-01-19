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
// Objetivo..: API Busca de inforamções dos clientes                                      ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NCLIENTES DESCRIPTION 'CLIENTES'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Consulta das Litragens" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NCLIENTES?CODVENDEDOR=01234567"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE NCLIENTES
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local nTotal   := 0
	Local nRecno   := 0
	Local cCodVen  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NCLIENTES"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta das Litragens"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""


	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	if ValType(cCodVen) == 'U'
		cId := 'Nil'
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR nulo')
		Return .F.
	elseif  Empty(cCodVen)
		cId := 'XXXXXX' // Vendedor Vazio
		u_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(cCodVen)
		cQuery   := ""
		cQuery   += " SELECT SA1.A1_COD, "
		cQuery   += "        SA1.A1_LOJA, "
		cQuery   += "        SA1.A1_NOME, "
		cQuery   += "        SA1.A1_NREDUZ, "
		cQuery   += "        SA1.A1_END, "
		cQuery   += "        SA1.A1_CONTATO, "
		cQuery   += "        SA1.A1_BAIRRO, "
		cQuery   += "        SA1.A1_MUN, "
		cQuery   += "        SA1.A1_EST, "
		cQuery   += "        SA1.A1_TEL, "
		cQuery   += "        SA1.A1_TEL1, "
        //cQuery   += "        SA1.A1_TEL2, "
		cQuery   += "        SA1.A1_CELULAR, "
		cQuery   += "        SA1.A1_INSCR, "
		cQuery   += "        SA1.A1_CGC, "
		cQuery   += "        SA1.A1_COND, "
		cQuery   += "        SA1.A1_LC, "
		cQuery   += "        SA1.A1_RISCO, "
		cQuery   += "        SA1.A1_TABELA, "
		cQuery   += "        SA1.A1_ULTCOM, "
		cQuery   += "        SA1.A1_DTCAD, "
		cQuery   += "        SA1.A1_DTCANC, "
        //cQuery   += "        SA1.A1_POTENCI, "
		cQuery   += "        SA1.A1_EMAIL, "
		cQuery   += "        SA1.A1_EXCLUSI, "
		cQuery   += "        SA1.A1_POSFREG, "
		cQuery   += "        SA1.A1_METR, "
		cQuery   += "        SA1.A1_CEP, "
		cQuery   += "        SA1.A1_CODCAN, "
		cQuery   += "        SA1.A1_INSCRM, "
		//cQuery   += "        SA1.A1_SOCIO1, "
		//cQuery   += "        SA1.A1_CPFSOC1, "
		//cQuery   += "        SA1.A1_SOCIO2, "
		//cQuery   += "        SA1.A1_CPFSOC2, "
		cQuery   += "        SA1.A1_NOMBCO, "
		cQuery   += "        SA1.A1_NUMAGE, "
		cQuery   += "        SA1.A1_NUMCTA, "
		cQuery   += "        SA1.A1_FREQUEN, "
		cQuery   += "        SA1.A1_PRAZO, "
		cQuery   += "        SA1.A1_LIBMIN, "
		cQuery   += "        SA1.A1_OBRINVE, "
		cQuery   += "        SA1.A1_DTANCNT, "
		cQuery   += "        SA1.A1_GRPVEN, "
//ALTERADO PARA CONTRATO DE EXCLUSIVIDADE 05/03/12   
		cQuery   += "        SA1.A1_CTREXC, "
		cQuery   += "        SA1.A1_DURACAO, "
		cQuery   += "        SA1.A1_VALDE, "
		cQuery   += "        SA1.A1_VALATE, "
		cQuery   += "        SA1.A1_BONIFIC "
		cQuery   += "   FROM "+RetSqlName("SA1")+" SA1 "
		cQuery   += "  WHERE SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
		cQuery   += "    AND SA1.A1_VEND    = '"+cVend+"'"
		cQuery   += "    AND SA1.A1_MSBLQL  <> '1' "
		cQuery   += "    AND SA1.A1_POSFREG <> 'N' "
		cQuery   += "    AND SA1.D_E_L_E_T_ = '' "
		cQuery   += " ORDER BY SA1.A1_COD "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,cCodVen)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Codigo']                :=      Alltrim((cAliasnew)->A1_COD    )                                                                             //Codigo do cliente
			aObj[Len(aObj)]['Nome']                  :=      Alltrim((cAliasnew)->A1_NOME   )                                                                              //Nome do Cliente
			aObj[Len(aObj)]['Fantasia']              :=      Alltrim((cAliasnew)->A1_NREDUZ )                                                                              //Nome Fantasia
			aObj[Len(aObj)]['Endereco']              :=      Alltrim((cAliasnew)->A1_END    )                                                                              //Endereco
			aObj[Len(aObj)]['Contato']               :=      Alltrim((cAliasnew)->A1_CONTATO)                                                                              //Nome do Contato
			aObj[Len(aObj)]['Bairro']                :=      Alltrim((cAliasnew)->A1_BAIRRO )                                                                              //Bairro
			aObj[Len(aObj)]['Cidade']                :=      Alltrim((cAliasnew)->A1_MUN    )                                                                              //Cidade
			aObj[Len(aObj)]['UF']                    :=      Alltrim((cAliasnew)->A1_EST    )                                                                              //Estado
			aObj[Len(aObj)]['Fone1']                 :=      Alltrim((cAliasnew)->A1_TEL 	)										          		                      //Telefone
			aObj[Len(aObj)]['NumInsc']               :=      Alltrim((cAliasnew)->A1_INSCR 	)							           					                      //Inscricao Estadual
			aObj[Len(aObj)]['NumCNPJ']               :=      Alltrim((cAliasnew)->A1_CGC 	)			                							                      //CNPJ
			aObj[Len(aObj)]['IdTab']                 :=      Alltrim((cAliasnew)->A1_COND   )              											                      //Codigo da condicao de pagamento
			aObj[Len(aObj)]['LimValor']              :=      IIf((cAliasnew)->A1_LC > 99999999,"99999999",StrZero((cAliasnew)->A1_LC * 100,8)) 			                      //Valor limite de credito
			aObj[Len(aObj)]['Bloqueio']              :=      IIf((cAliasnew)->A1_RISCO=="A","0",IIf((cAliasnew)->A1_RISCO=="E","2","1"))                            //Bloqueio (0=Nulo,1=Parcial(aviso),2=Total)
			aObj[Len(aObj)]['CodLP']                 :=      Alltrim((cAliasnew)->A1_TABELA )													                      //Codigo da lista de precos
			aObj[Len(aObj)]['CodOper']               :=      "000" 																			                      //Codigo da Operacao
			aObj[Len(aObj)]['DataUltComp']           :=      Alltrim((cAliasnew)->A1_ULTCOM) 															                      //Data da Ultima Compra
			aObj[Len(aObj)]['Mail']                  :=      Alltrim((cAliasnew)->A1_EMAIL)          													                      //Endereco de e-mail - trocar para 60
			aObj[Len(aObj)]['DataDeCadas']           :=      Alltrim((cAliasnew)->A1_DTCAD) 															                      //Data de cadastro
			aObj[Len(aObj)]['Potencial']             :=      "A"                                                                                                    //Cliete Potencial
			aObj[Len(aObj)]['MediaDeAtraso']         :=      StrZero(ROUND((cAliasnew)->A1_METR,0)*100, 6) 									                      //Media de atraso
			aObj[Len(aObj)]['CEP']                   :=      Alltrim((cAliasnew)->A1_CEP) 															                          //CEP
			aObj[Len(aObj)]['Canal']                 :=      Alltrim((cAliasnew)->A1_CODCAN)                   										                      //Codigo do canal
			aObj[Len(aObj)]['Fone2']                 :=      Alltrim((cAliasnew)->A1_TEL1)				             									                      //Telefone 2
			aObj[Len(aObj)]['Fone3']                 :=      Alltrim((cAliasnew)->A1_CELULAR)              												                      //Telefone 3
			aObj[Len(aObj)]['ConAniver']             :=      IIF(Empty((cAliasnew)->A1_DTANCNT),"00000000",(cAliasnew)->A1_DTANCNT) 		                          //Data de aniversario do contato
			aObj[Len(aObj)]['InscMun']               :=      Alltrim((cAliasnew)->a1_inscrm )          												                          //Inscricao Municipal
			aObj[Len(aObj)]['Banco']                 :=      Alltrim((cAliasnew)->a1_nombco )          												                          //Nome do banco
			aObj[Len(aObj)]['Agencia']               :=      Alltrim((cAliasnew)->a1_numage )          												                          //Numero da agencia
			aObj[Len(aObj)]['Conta']                 :=      Alltrim((cAliasnew)->a1_numcta )          												                          //Numero da conta
			aObj[Len(aObj)]['LibVlrPedido']          :=      Alltrim((cAliasnew)->a1_libmin )															                      //Libera Valor minimo do pedido (S=Sim, N=Nao)
			aObj[Len(aObj)]['ContratoExclu']         :=      Alltrim((cAliasnew)->a1_ctrexc )                                                                        //Contrato exclusivo (S=Sim, N=Nao
			aObj[Len(aObj)]['ContratoExcluDuracao']  :=      Alltrim((cAliasnew)->a1_duracao)                                                                       //Duração do contrato
			aObj[Len(aObj)]['ContratoExcluValidIni'] :=      Alltrim((cAliasnew)->a1_valde  )                                                                        //Data inicial
			aObj[Len(aObj)]['ContratoExcluValidFim'] :=      Alltrim((cAliasnew)->a1_valate )                                                                        //data Final
			aObj[Len(aObj)]['ContratoExcluValor']    :=      Alltrim(PADL(StrTran(StrTran(TRANSFORM((cAliasnew)->a1_bonific, "@e 999,999.99"), ",", ""), ".", ""), 10, "0")) //valor do Contrato

			lRet := .T.
			
			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

		oJson:set(aObj)

		oJson:toJson()

		if lRet
			cStatus :=  "1"
			cId := cCodVen
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		else
			cStatus :=  "1"
			cId := cCodVen
			cObs:= "Json vazio"
			cJson := oJson:toJson()
			U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		endif
		
		self:SetResponse(oJson)
	Endif

Return .T.




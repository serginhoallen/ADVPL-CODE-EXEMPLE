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
// Objetivo..: API Busca de inforamções do Roteiro                                        ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL NROTEIRO DESCRIPTION 'ROTEIRO'
	WSDATA CODVENDEDOR AS STRING
//	WSDATA DATAEMISSAO AS STRING
	WSMETHOD GET DESCRIPTION "Roteiro" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/NROTEIRO?CODVENDEDOR=004"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE NROTEIRO
	Local oJson    := JsonObject():new() // Inicia o objeto json
	Local cQuery   := ""
	Local aObj     := {}
	Local _Visita    := ""
	Local _Semana    := ""
	Local _DiaSemana := ""
	Local _Dia       := ""
	Local  nSem      := 0
	Local _lGera     := .F.
	Local _cVendedor  := self:CODVENDEDOR
	//Local cDataEmi := self:DATAEMISSAO
	Local cAliasNew:= GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "NROTEIRO"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Roteiro"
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
		SetRestFault(500, 'CODVENDEDOR vazio')
		Return .F.
	endif

	If !Empty(_cVendedor)

		_sQuery := ""
		_sQuery := " SELECT DA7.DA7_PERCUR, "
		_sQuery += "        DA7.DA7_ROTA, "
		_sQuery += "        DA7.DA7_SEQUEN, "
		_sQuery += "        DA7.DA7_CLIENT, "
		_sQuery += "        DA7.DA7_SEMANA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+AllTrim(_cVendedor)+"0"+"' AND '"+AllTrim(_cVendedor)+"9"+"' "
		_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
		_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
		_sQuery += " ORDER BY DA7_PERCUR, "
		_sQuery += "          DA7_SEQUEN, "
		_sQuery += "          DA7_CLIENT "

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cAliasnew,.T.,.T.)

		//oExec := FWExecStatement():New(cQuery)
		//oExec:SetString(1,_cVendedor)
		//oExec:SetString(2,_cVendedor)
		//oExec:SetString(3,_cVendedor)
		//oExec:SetString(4,_cVendedor)
		//cAliasnew:=oExec:OpenAlias()

		Do While (cAliasnew)->(!EOF())

			//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
			_Visita := substr((cAliasnew)->DA7_PERCUR,4,1)

			If _Visita $ "01234"
				_Semana := "0"
			elseIf _Visita $ "56789"
				_Semana := "1"
			elseIf _Visita $ "ABCDE"
				_Semana := "2"
			elseIf _Visita $ "FGHIJ"
				_Semana := "3"
			EndIf

			_DiaSemana := substr((cAliasnew)->DA7_PERCUR,4,1)

			do case
			case _DiaSemana $ "05AF"
				_Dia := "2"    // Seg
			case _DiaSemana $ "16BG"
				_Dia := "3"    // Ter
			case _DiaSemana $ "27CH"
				_Dia := "4"    // Qua
			case _DiaSemana $ "38DI"
				_Dia := "5"    // Qui
			case _DiaSemana $ "49EJ"
				_Dia := "6"    // Sex
			endcase

			_lGera := .F.

			//20170330 - Verifica campo DA7_SEMANA - Que determina em qual semana especifica será enviado o cliente no roteiro.
			If !Empty((cAliasnew)->DA7_SEMANA) .and. (cAliasnew)->DA7_SEMANA <> '5' //todas

				nSem := _nSemMes //(Val(Left(retSem(dDataBase),2)))%4

				If (cAliasnew)->DA7_SEMANA = '1' .and. nSem == 1 //0A
					_lGera := .T.
				Elseif (cAliasnew)->DA7_SEMANA = '2'  .and. nSem == 2 //0B
					_lGera := .T.
				Elseif (cAliasnew)->DA7_SEMANA = '3' .and. nSem == 3 //1A
					_lGera := .T.
				Elseif (cAliasnew)->DA7_SEMANA = '4' .and. nSem == 4 //1B
					_lGera := .T.
				Endif

			Else
				_lGera := .T.
			Endif

			aadd(aObj,JsonObject():new())
			If _lGera

				aObj[Len(aObj)]['Codigo']       :=  StrZero(Val( _Semana ),1)               //Codigo do Roteiro
				aObj[Len(aObj)]['DiaDaSemana']  :=  _Dia                                    //Dia da semana(1=Segunda,2=Terca,3=Quarta,4=Quinta,5=Sexta)
				aObj[Len(aObj)]['CodCliente']   :=  (cAliasnew)->DA7_CLIENT                 //Codigo do cliente
				aObj[Len(aObj)]['SeqVisita']    :=  StrZero(Val((cAliasnew)->DA7_SEQUEN),3) //Sequencia de visita no dia
				lRet := .T.
			endif

			dbskip()

		enddo

		(cAliasNew)->(DbCloseArea())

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




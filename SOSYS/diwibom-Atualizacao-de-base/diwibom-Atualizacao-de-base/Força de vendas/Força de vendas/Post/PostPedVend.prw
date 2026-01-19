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
// Objetivo..: API Envia de Pedido de Venda                                  ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CPEDVEND DESCRIPTION 'PEDIDO DE VENDA'
	WSMETHOD POST DESCRIPTION "Pedido de Venda" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/CPEDVEND"
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD POST WSSERVICE CPEDVEND

	Local cQuery      := ""
	Local _sLogTxt    := ""
	Local _x          := 1
	Local nX          := 1
	Local _nAux       := 1
	Local aObj        := {}
	Local _aLogAuto   := {}
	Local cAliasNew   := GetNextAlias()
	Local lRet        := .F.
	Local tNumC5      := .F.
	Local _nContr     := 0
	Local aObj        := {}
	Local aResp       := {"False"}
	Local oJson       := JsonObject():new()


	Static cId        := ""
	Static cRotina    := "CPEDVEND"
	Static dData      :=  date()
	Static cHora      :=  Time()
	Static cDesc      :=  "PEDIDO DE VENDA"
	Static cObs       :=  ""
	Static cTipo      :=  "POST"
	Static cStatus    :=  "2"
	Static cJson      :=  ""
	Static cRet       :=  ""


	Private _aSC6Bon       := {}
	Private _aInfBon       := {}
	Private lMsErroAuto    := .T.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private _cCondPgt      :=  ""
	Private jPostJson   := JsonObject():new() // Inicia o objeto json
	Private cBody       := FwNoAccent(DecodeUTF8(self:GetContent()))
	Private cCP1  := GetMv("DW_CPRET15")
	Private cCP2  := GetMv("DW_CPRET30")


	cArqTrb00 := GetNextAlias()
	cArqTrb15 := GetNextAlias()
	cArqTrb16 := GetNextAlias()

	::SetContentType("application/json") // Seta o conteúdo de retorno Json

	cRet := jPostJson:FromJson(cBody)

	if ValType(cRet) == 'C'
		SetRestFault( 4, "Nao foi possivel processar a estrutura JSON." )
		lOk := .F.
		cObs := "Nao foi possivel processar a estrutura JSON."
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Endif

	If (jPostJson:hasProperty('CodCli')) .AND. (ValType(jPostJson['CodCli']) == 'C' )

		_cCliente := jPostJson['CodCli']
		_cHorVisi := jPostJson['HorTerm']
		_cObsNota := jPostJson['Obs']
		_dDiaSem  := jPostJson['DiaDaSemana']
		_cCodRot  := jPostJson['CodRot']
		_cPCCli   := jPostJson['NpeCli']
		_nDescont := jPostJson['ItpDesc']
		_cVend    := jPostJson['CodVend']
		_nContr   := jPostJson['ContratoBonif']
		_cIDGuid  := jPostJson['IDGuid']
		_cCondPag := jPostJson['CondPag']

		DbSelectArea("SC5")
		DbSetOrder(13)
		If DbSeek(xFilial("SC5")+_cIDGuid)
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)
			Return .F.
		endif

		if Empty(_cCliente)
			aadd(aObj,JsonObject():new())

			aObj[Len(aObj)]['Erro ']   :=  400
			aObj[Len(aObj)]['retorno'] :=  .F.

			oJson:set(aObj)
			oJson:toJson()

			self:SetResponse(oJson)
			Return .F.
		endif

		_aAreaTmp := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+_cCliente)
			_cLojaCli := SA1->A1_LOJA
			_cNomeCli := SA1->A1_NOME
			_cTipoCli := SA1->A1_TIPO
			_cGrpCli  := SA1->A1_GRPVEN
			_cTabela  := SA1->A1_TABELA
			_cBanco   := SA1->A1_BCO1
			//_cCondPgt := RETCONPAG(jPostJson,_cTabela)
			_cCondPgt := SA1->A1_COND
			_cFazCob  := SA1->A1_FAZCOB
			_nDescon  := SA1->A1_DESC
			_cStatus  := SA1->A1_MSBLQL
			_dEmissao := dDataBase
		Else
			AADD(_aFatInfo,{_cCliente,_cNumSC5,"O cliente nao esta cadastrado."+CHR(10)+CHR(13)+" PEDIDO NAO IMPORTADO."})
		EndIf
		RestArea(_aAreaTmp)

		//CASO O CLIENTE ESTEJA COM STATUS BLOQUEADO IGNORA O PEDIDO DO CLIENTE
		If _cStatus == "1"
			AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O cliente esta bloqueado."+CHR(10)+CHR(13)+" PEDIDO NAO IMPORTADO."})

		EndIf

		//VERIFICA DADOS DA COMISSAO DO VENDEDOR
		_nComiss  := 0
		DbSelectArea("SA3")
		DbSetOrder(1)
		If (DbSeek(xFilial("SA3")+_cVEnd))
			_nComiss  := SA3->A3_COMIS
		EndIf

		//VERIFICA ACRESCIMO FINANCEIRO
		_nAcresc  := 0.00
		DbSelectArea("SE4")
		DbSetOrder(1)
		If (DbSeek(xFilial("SE4")+_cCondPgt))
			_nAcresc  := SE4->E4_ACRSFIN
		EndIf

		_nQtdLT   := 0.00
		_nQtdDig  := 0.00
		_nQtdSeg  := 0.00
		_nIndeniz := 0.00
		_cItens   := '00'

		//VERIFICA SE O CLIENTE POSSUI INDENIZACOES
		//ACUMULA OS VALORES
		_cRet := ""
		_aAreaQry := GetArea()
		cAliasQ1  := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT SUM(SZB.ZB_SALDO) AS VALOR, "
		_sQuery += "        SZB.ZB_CODIGO AS CODIGO "
		_sQuery += "   FROM "+RetSqlName("SZB")+" SZB"
		_sQuery += "  WHERE SZB.D_E_L_E_T_ = '' "
		_sQuery += "    AND SZB.ZB_CLIENTE = '"+_cCliente+"' "
		_sQuery += "    AND SZB.ZB_SALDO   > 0 "
		//_sQuery += "    AND SZB.ZB_STATUS  = '2' "      // INDENIZACAO LIBERADA
		_sQuery += "    AND SZB.ZB_SITUA  IN ('6','7') "  // INDENIZACAO LIBERADA
		_sQuery += "    AND SZB.ZB_TIPO    = '01' "       // INDENIZACAO MODALIDADE: NA NOTA FISCAL
		_sQuery += "    AND SZB.ZB_RESERV  = ' ' "        // INDENIZACAO RESERVADA = ' '
		_sQuery += " GROUP BY SZB.ZB_CODIGO "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasQ1,.F.,.F.)
		If !(cAliasQ1)->(EOF())
			Do While !(cAliasQ1)->(EOF())
				_cRet += (cAliasQ1)->CODIGO + "/"
				_nIndeniz += (cAliasQ1)-> VALOR
				//PRE-RESERVA A INDENIZACAO PARA NAO SELECIONAR A MESMA
				_aAreaTmp4 := GetArea()
				DbSelectArea("SZE")
				DbSetOrder(1)
				If DbSeek(xFilial("SZE")+(cAliasQ1)->codigo)
					RecLock("SZE",.F.)
					SZE->ZE_RESERV := "S"
					MsUnlock("SZE")
				EndIf
				RestArea(_aAreaTmp4)

				(cAliasQ1)->(dbskip())
			End Do
		End If
		(cAliasQ1)->(DbCloseArea())
		RestArea(_aAreaQry)


		//IMPORTACAO
		_aAutoSC5 := {}
		_aAutoSC6 := {}

		_cNumSC5 := GETSXENUM("SC5", "C5_NUM")

		DbSelectArea("SC5")
		DbSetOrder(1)
		while dbseek(xFilial("SC5")+_cNumSC5)
			_cNumSC5 := GETSXENUM("SC5", "C5_NUM")
		EndDo

		if !dbseek(xFilial("SC5")+_cNumSC5)
			tNumC5 := .T.
		endif

		if tNumC5

			aAdd(_aAutoSC5, {'C5_NUM' 	    , _cNumSC5                      , 	NIL})
			aAdd(_aAutoSC5, {'C5_TIPO' 		, "N"				            , 	NIL})
			aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_TABELA' 	, _cTabela			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVEnd		   	            , 	NIL})
			aAdd(_aAutoSC5, {'C5_COMIS1' 	, _nComiss			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_DESC1' 	, _nDescon			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _dEmissao			            , 	NIL})
			aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "R"				            , 	NIL})
			If _cFazCob == "S".And. Empty(_nContr)
				aAdd(_aAutoSC5, {'C5_DESPESA'   , GetMv("MV_TAXABOL")       , 	NIL})
			Else
				aAdd(_aAutoSC5, {'C5_DESPESA'   , 0.00                      ,   NIL})
			EndIf
			aAdd(_aAutoSC5, {'C5_MOEDA' 	   , 1					        , 	NIL})
			aAdd(_aAutoSC5, {'C5_PESOL'  	   , 0					        ,	NIL})
			aAdd(_aAutoSC5, {'C5_PBRUTO' 	   , 0					        ,	NIL})
			aAdd(_aAutoSC5, {'C5_ACRSFIN'	   , _nAcresc                   ,   NIL})
			aAdd(_aAutoSC5, {'C5_MENNOTA'      , ALLTRIM(_cObsNota)	        , 	NIL})
			aAdd(_aAutoSC5, {'C5_TIPLIB' 	   , "1"				        , 	NIL})
			aAdd(_aAutoSC5, {'C5_TPCARGA'	   , "1"		   		        , 	NIL})
			aAdd(_aAutoSC5, {'C5_DESCONT'	   , _nIndeniz      	        , 	NIL})
			aAdd(_aAutoSC5, {'C5_NUMINDE'	   , _cRet          	        , 	NIL})
			aAdd(_aAutoSC5, {'C5_TRANSP '	   , "000001"          	        , 	NIL})
			aAdd(_aAutoSC5, {'C5_DHORVIS'	   , _cHorVisi                  , 	NIL})
			aAdd(_aAutoSC5, {'C5_IDGUID'	   , _cIDGuid                  , 	NIL})

			_aAutoSC5 := aClone(U_OrdAuto(_aAutoSC5))
		else
			conout("pedido ja existe")
			return .F.
		endif
		//IMPORTACAO DOS ITENS DOS PEDIDOS DE VENDA
		_dpromoc := .F.
		_nItens  := 0
		_nTotIte := 0
		_nTotVol := 0

		//Do While !(cArqTrb16)->(EOF()) .And. (cArqTrb16)->ITEM01 == (cArqTrb15)->PED02
		For  nX := 1 to len(jPostJson['Item'])

			if jPostJson['Item'][nX]['ItpNrPed'] == jPostJson['NumPed']

				_aQuant     := Val(jPostJson['Item'][nX]['ItpQuant'])   /100 ///Val(jPostJson['Item'][nX]['ItpQuant'])/100   //_aQuant     := Val((cArqTrb16)->ITEM03)/100
				_aQtBonIf   := Val(jPostJson['Item'][nX]['ItpQuantBon'])/100 ///Val(jPostJson['Item'][nX]['ItpQuantBon'])/100//_aQtBonIf   := Val(jPostJson['Item'][nX]['ItpQuantBon')/100

				//SE O PRODUTO ESTIVER BLOQUEADO, PULA O REGISTRO E CONTINUA A EXECUCAO
				DbSelectArea("SB1")
				DbSetOrder(1)
				If(DbSeek(xFilial("SB1")+(jPostJson['Item'][nX]['ItpCodProd']+SPACE(15-Len(jPostJson['Item'][nX]['ItpCodProd'])))))
					If SB1->B1_MSBLQL == "1"
						AADD(_aFatInfo,{_cCliente+"-"+_cNomeCli,_cNumSC5,"O produto: "+jPostJson['Item'][nX]['ItpCodProd']+" esta bloqueado. Nao foi importado."})
					EndIf
				EndIf

				//PEDIDO DE VENDA NORMAL SEM BONIFICACAO
				If _aQuant > 0  .and. _aQtBonIf == 0

					_cItens   := Soma1(_cItens)
					_cProduto := jPostJson['Item'][nX]['ItpCodProd']
					_nQuant   := Val(jPostJson['Item'][nX]['ItpQuant'])//Val(jPostJson['Item'][nX]['ItpQuant'])/100
					_cClasFis := jPostJson['Item'][nX]['ItpSubst']
					_nPrUnit  := 0.00
					_nDescont := val(jPostJson['Item'][nX]['ItpDesc'])
					_nQtdDig  += _nQuant
					_nQtdDisp := 0.00
					_nPesoL   := 0.00
					_nPesoB   := 0.00
					_nQtdLib  := 0.00
					_cCodAlm  := "01"
					_cCf      := ""
					//RECOLHE INFORMACOES DO PRODUTO
					_aAreaTmp:= GetArea()
					DbSelectArea("SB1")
					DbSetOrder(1)
					If DbSeek(xFilial("SB1")+_cProduto)
						_cCodProd := SB1->B1_COD
						_cNomProd := SB1->B1_DESC
						_cTES     := SB1->B1_TS
						_cUm      := SB1->B1_UM
						_cSegUnM  := SB1->B1_SEGUM
						_cGrupo   := SB1->B1_GRUPO
						_cSubGpo  := SB1->B1_SUBGPO
						If SB1->B1_TIPCONV == "M"
							_nQtdSeg := ( _nQuant * SB1->B1_CONV )
						ElseIf SB1->B1_TIPCONV == "D"
							_nQtdSeg := ( _nQuant / SB1->B1_CONV )
						else
							_nQtdSeg := 0
						EndIf
						_nQtdLT   := _nQtdLT + _nQtdSeg
						_nPesoL   := SB1->B1_PESO
						_nPesoB   := SB1->B1_PESBRU
					EndIf
					RestArea(_aAreaTmp)

					//VERIFICA DADOS DO TES
					DbSelectArea("SF4")
					DbSetOrder(1)
					If (DbSeek(xFilial('SF4')+_cTES))
						_cCf := SF4->F4_CF
					EndIf

					//VERIFICA PRECO UNITARIO NA TABELA DE PRECO ENVIADA
					DbSelectArea("DA1")
					DbSetOrder(1)
					If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
						_nPrUnit := DA1->DA1_PRCVEN
					EndIf

					//VERIFICA SE EXISTE DESCONTO CADASTRADO
					if !Empty(jPostJson['Item'][nX]['ItpDesc'])
						_nDescont := val(jPostJson['Item'][nX]['ItpDesc'])
					else
						_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
					endif

					If _nDescont > 0
						_dpromoc := .T.
						_aProm := Clc_Vlr(_cCodProd, ;
							_nQuant, ;
							_nPrUnit, ;
							_cGrupo, ;
							_cSubGpo, ;
							_cCliente, ;
							_cLojaCli,;
							_cGrpCli)
						If Len(_aProm) > 0
							_nPartK := _aProm[1,1]
							_nPartD := _aProm[1,2]
						EndIf
					EndIf

					//Busca salDo disponivel Do item
					DbSelectArea("SB2")
					DbSetOrder(1)
					If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
						_nQtdDisp := SB2->B2_QATU
					EndIf

					If _nQtdDisp > 0
						If _nQuant > _nQtdDisp
							_nQtdLib := _nQtdDisp
						Else
							_nQtdLib := _nQuant
						EndIf
					Else
						_nQtdLib := 0
					EndIf

					//ALIMENTA O ARRAY DOS ITENS DOS PEDIDOS
					_aLinha := {}
					aAdd(_aLinha, {'C6_ITEM' 	, _cItens	  		     , NIL})
					aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		  , NIL})
					aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			  , NIL})
					aAdd(_aLinha, {'C6_UM'      , _cUm				     , NIL})
					aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			     , NIL})
					aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib 		     , NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			     , NIL})
					EndIf
					aAdd(_aLinha, {'C6_TES'     , _cTES				     , NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			     , NIL})
					EndIf
					aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm 		     , NIL})
					aAdd(_aLinha, {'C6_CF'      , _cCf				     , NIL})
					aAdd(_aLinha, {'C6_CLI'     , _cCliente			  , NIL})
					aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  , NIL})
					aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  , NIL})
					aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			  , NIL})
					aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			  , NIL})
					aAdd(_aLinha, {'C6_CLASFIS' , _cClasFis		      , NIL})
					if !empty(_cPCCli)
						aAdd(_aLinha, {'C6_NUMPCOM'  , _cPCCli			     , NIL})
					endif
					_aLinha := aClone(U_OrdAuto(_aLinha))

					aAdd(_aAutoSC6, aClone(_aLinha))

					_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
					_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})
					//_nContr  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_CTRBONI"})

					_aAutoSC5[_nPBruto,2] += (_nQuant*_nPesoB)
					_aAutoSC5[_nPLiqui,2] += (_nQuant*_nPesoL)

					_nItens  := _nItens  + 1
					_nTotIte := _nTotIte + (_nQuant*_nPrUnit)
					_nTotVol := _nTotVol + _nQuant

					// Existe quantidade bonIficada apenas
				ElseIf _aQuant == 0 .and. _aQtBonIf > 0

					_cItens := Soma1(_cItens)
					_cProduto := jPostJson['Item'][nX]['ItpCodProd']
					_nQtBonIf := Val(jPostJson['Item'][nX]['ItpQuantBon'])/100
					_nQuant   := _nQtBonIf
					_nPrUnit  := 0.00
					_nQtdDig  := _nQtdDig + _nQuant
					_nQtdDisp := 0
					_nQtdLib  := 0
					_cCodAlm  := "01"
					_cCf      := ""

					//VerIfica daDos Do produto
					_aAreaTmp := GetArea()
					DbSelectArea("SB1")
					DbSetOrder(1)
					If DbSeek(xFilial("SB1")+_cProduto)
						_cCodProd := SB1->B1_COD
						_cNomProd := SB1->B1_DESC
						_cTES     := "508"
						_cUm      := SB1->B1_UM
						_cSegUnM  := SB1->B1_SEGUM
						_cGrupo   := SB1->B1_GRUPO
						_cSubGpo  := SB1->B1_SUBGPO
						If SB1->B1_TIPCONV == "M"
							_nQtdSeg := ( _nQuant * SB1->B1_CONV )
						ElseIf SB1->B1_TIPCONV == "D"
							_nQtdSeg := ( _nQuant / SB1->B1_CONV )
						else
							_nQtdSeg := 0
						EndIf
						_nPesoL   := SB1->B1_PESO
						_nPesoB   := SB1->B1_PESBRU
						_nQtdLT   := _nQtdLT + _nQtdSeg
					EndIf
					RestArea(_aAreaTmp)

					//Verifica dados do tes
					DbSelectArea("SF4")
					DbSetOrder(1)
					If (DbSeek(xFilial('SF4')+_cTES))
						_cCf := SF4->F4_CF
					EndIf

					//VerIfica preco unitario na tabela preco
					DbSelectArea("DA1")
					DbSetOrder(1)
					If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
						_nPrUnit := DA1->DA1_PRCVEN
					EndIf

					//Verifica se existe desconto
					if !Empty(jPostJson['Item'][nX]['ItpDesc'])
						_nDescont := val(jPostJson['Item'][nX]['ItpDesc'])
					else
						_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
					endif

					If _nDescont > 0
						_dpromoc := .T.
						_aProm := Clc_Vlr(_cCodProd, ;
							_nQuant, ;
							_nPrUnit, ;
							_cGrupo, ;
							_cSubGpo, ;
							_cCliente, ;
							_cLojaCli,;
							_cGrpCli)
						If Len(_aProm) > 0
							_nPartK := _aProm[1,1]
							_nPartD := _aProm[1,2]
						EndIf
					EndIf

					//Busca salDo disponivel Do item
					DbSelectArea("SB2")
					DbSetOrder(1)
					If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
						_nQtdDisp := SB2->B2_QATU
					EndIf

					If _nQtdDisp > 0
						If _nQuant > _nQtdDisp
							_nQtdLib := _nQtdDisp
						Else
							_nQtdLib := _nQuant
						EndIf
					Else
						_nQtdLib := 0
					EndIf

					_aLinha := {}
					aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		      , NIL})
					aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
					aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
					aAdd(_aLinha, {'C6_UM'      , _cUm				      , NIL})
					aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			      , NIL})
					aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib			   	, NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			   	, NIL})
					EndIf
					aAdd(_aLinha, {'C6_TES'     , _cTES				   	, NIL})
					If _nQtdSeg <> 0
						aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			   	, NIL})
					EndIf
					aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			   	, NIL})
					aAdd(_aLinha, {'C6_CF'      , _cCf				   	, NIL})
					aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
					aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
					aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
					aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			  	, NIL})
					aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			   	, NIL})

					_aLinha := aClone(U_OrdAuto(_aLinha))

					aAdd(_aAutoSC6, aClone(_aLinha))

					_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
					_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})
					//	_nContr  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_CTRBONI"})

					_aAutoSC5[_nPBruto,2] += ( _nQuant * _nPesoB )
					_aAutoSC5[_nPLiqui,2] += ( _nQuant * _nPesoL )

					_nItens  := _nItens + 1
					_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
					_nTotVol := _nTotVol + _nQuant

					If !Empty(ALLTRIM(jPostJson['Item'][nX]['ItpBonId']))
						aAdd(_aLinha, {'C6_CODBONI'  , Right(ALLTRIM(jPostJson['Item'][nX]['ItpBonId']),6)   , NIL}) // Açõs promocional
					Endif

					AADD(_aInfBon, {_nQuant,;
						_cCodProd,;
						_cNomProd,;
						(_nQuant * _nPrUnit),jPostJson['Item'][nX]['ItpBonId'];
						})

					If !Empty(ALLTRIM(jPostJson['ContratoBonif']))
						_contra := ""
						U_montabon(_contra)
					ENDIF

				ElseIf _aQuant > 0  .And. _aQtBonIf > 0


					conout(" PediDo com quantidade bonificada !"+chr(13)+chr(13)+;
						" Pedido numero: "+_cNumSC5+chr(13)+chr(13)+;
						" Cliente: "+_cCliente+" - "+_cNomeCli,"Bonificao + Venda Normal" )

					For _x:=1 To 2
						_contra := jPostJson['ContratoBonif']
						_cItens := Soma1(_cItens)
						_cProduto := jPostJson['Item'][nX]['ItpCodProd']
						_cCodAlm  := "01"
						If _x==1
							//vEnda normal
							_nQuant   := Val(jPostJson['Item'][nX]['ItpQuant'])//Val(jPostJson['Item'][nX]['ItpQuant'])/100
						Else
							//vEnda com bonIficacao
							_nQtBonIf := Val(jPostJson['Item'][nX]['ItpQuant'])//Val(jPostJson['Item'][nX]['ItpQuant'])/100
							_nQuant   := _nQtBonIf
						EndIf
						_nPrUnit  := 0.00
						_nQtdDig  := _nQtdDig + _nQuant

						//VerIfica daDos Do produto
						DbSelectArea("SB1")
						DbSetOrder(1)
						If DbSeek(xFilial("SB1")+_cProduto)
							_cCodProd := SB1->B1_COD
							_cNomProd := SB1->B1_DESC
							If _x == 1
								// vEnda normal
								_cTES := SB1->B1_TS
							Else
								// vEnda com bonIficacao
								_cTES := "504"
								If SB1->B1_SUBGPO = "66" .or. SB1->B1_SUBGPO = "67"
									_cTES     := "636"
								EndIf
							EndIf
							_cUm      := SB1->B1_UM
							_cSegUnM  := SB1->B1_SEGUM
							_cGrupo   := SB1->B1_GRUPO
							_cSubGpo  := SB1->B1_SUBGPO
							If SB1->B1_TIPCONV == "M"
								_nQtdSeg := ( _nQuant * SB1->B1_CONV )
							ElseIf SB1->B1_TIPCONV == "D"
								_nQtdSeg := ( _nQuant / SB1->B1_CONV )
							else
								_nQtdSeg := 0
							EndIf
							_nPesoL   := SB1->B1_PESO
							_nPesoB   := SB1->B1_PESBRU
							_nQtdLT   := _nQtdLT + _nQtdSeg
						EndIf

						//Verifica dados do tes
						DbSelectArea("SF4")
						DbSetOrder(1)
						If (DbSeek(xFilial('SF4')+_cTES))
							_cCf := SF4->F4_CF
						EndIf

						//VerIfica preco unitario na tabela preco
						DbSelectArea("DA1")
						DbSetOrder(1)
						If (DbSeek(xFilial("DA1")+_cTabela+_cProduto))
							_nPrUnit := DA1->DA1_PRCVEN
						EndIf

						//Verifica se existe desconto
						if !Empty(jPostJson['Item'][nX]['ItpDesc'])
							_nDescont := val(jPostJson['Item'][nX]['ItpDesc'])
						else
							_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})
						endif

						If _nDescont > 0
							_dpromoc := .T.
							_aProm := Clc_Vlr(_cCodProd, ;
								_nQuant, ;
								_nPrUnit, ;
								_cGrupo, ;
								_cSubGpo, ;
								_cCliente, ;
								_cLojaCli,;
								_cGrpCli)
							If Len(_aProm) > 0
								_nPartK := _aProm[1,1]
								_nPartD := _aProm[1,2]
							EndIf
						EndIf

						//Busca salDo disponivel Do item
						DbSelectArea("SB2")
						DbSetOrder(1)
						If (DbSeek(xFilial("SB2")+_cCodProd+_cCodAlm))
							_nQtdDisp := SB2->B2_QATU
						EndIf

						If _nQtdDisp > 0
							If _nQuant > _nQtdDisp
								_nQtdLib := _nQtdDisp
							Else
								_nQtdLib := _nQuant
							EndIf
						Else
							_nQtdLib := 0
						EndIf

						_aLinha := {}
						aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  	    , NIL})
						aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		, NIL})
						aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			, NIL})
						aAdd(_aLinha, {'C6_UM'      , _cUm				, NIL})
						aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			, NIL})
						aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLIb			, NIL})
						If _nQtdSeg <> 0
							aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM		, NIL})
						EndIf
						aAdd(_aLinha, {'C6_TES'     , _cTES				, NIL})
						If _nQtdSeg <> 0
							aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg		, NIL})
						Endif
						aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			, NIL})
						aAdd(_aLinha, {'C6_CF'      , _cCf				, NIL})
						aAdd(_aLinha, {'C6_CLI'     , _cCliente			, NIL})
						aAdd(_aLinha, {'C6_DESCONT' , _nDescont			, NIL})
						aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			, NIL})
						aAdd(_aLinha, {'C6_ENTREG'  , _dEmissao			, NIL})
						aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			, NIL})

						_aLinha := aClone(U_OrdAuto(_aLinha))

						aAdd(_aAutoSC6, aClone(_aLinha))
						aAdd(_aSC6Bon, aClone(_aAutoSC6))

						_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
						_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})

						if _x == 2 //linha da bonificação
							//20160225
							If !Empty(ALLTRIM(jPostJson['Item'][nX]['ItpBonId']))
								aAdd(_aLinha, {'C6_CODBONI'  , Right(ALLTRIM(jPostJson['Item'][nX]['ItpBonId']),6)   , NIL}) // Açõs promocional
							Endif
						Endif

						//ALIMENTA ARRAY DE CONTROLE DE PRODUTOS BONIFICADOS
						If _x == 2
							AADD(_aInfBon, {_nQuant,;
								_cCodProd,;
								_cNomProd,;
								(_nQuant * _nPrUnit),jPostJson['Item'][nX]['ItpBonId'];
								})

							If Empty(ALLTRIM(jPostJson['ContratoBonif']))
								U_montabon(_contra)
							endif

						EndIf



						_aAutoSC5[_nPBruto,2] += ( _nQuant * _nPesoB )
						_aAutoSC5[_nPLiqui,2] += ( _nQuant * _nPesoL )

						_nItens  := _nItens + 1
						_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
						_nTotVol := _nTotVol + _nQuant

					Next _x

					//APLICA AS PROMOCOES
					If _dpromoc
						aAdd(_aAutoSC5, {'C5_PARTBKB' , _nPartK , 	NIL})
						aAdd(_aAutoSC5, {'C5_PARTBDT' , _nPartD , 	NIL})
					EndIf

				EndIf
			endif

		Next nX

		if Empty(_cCondPgt)
			RETCONPAG(_cCondPgt,_aAutoSC6)
		endif

		lMsHelpAuto := .T.
		lMsErroAuto := .F.
		IF !Empty(_aAutoSC5) .AND. !Empty(_aAutoSC6)
			MsExecAuto({|x,y,z|MATA410(x,y,z)}, _aAutoSC5, _aAutoSC6, 3)
			If !lMsErroAuto
				lRet:= .T.
			Else
				//ConOut("Erro na inclusao!")
				//self:SetResponse("Erro na inclusao!")

				_aLogAuto := GetAutoGRLog()



				For _nAux := 1 To Len(_aLogAuto)
					_sLogTxt += _aLogAuto[_nAux] + CRLF
					If "< -- INVALIDO" $ upper(_aLogAuto[_nAux])
						_sCampo := Alltrim(Substr(_aLogAuto[_nAux],1,At("-",_aLogAuto[_nAux])-1))
					EndIf
				Next
				aadd(aObj,JsonObject():new())

				aObj[Len(aObj)]['Erro ']   :=  400
				aObj[Len(aObj)]['retorno'] :=  .F.

				oJson:set(aObj)
				oJson:toJson()

				self:SetResponse(oJson)

				DisarmTransaction()

				return .F.

			EndIf

		Endif
	Endif

	//jPostJson:set(5aObj)

	jPostJson:toJson()

	if lRet
		cStatus :=  "1"
		cId := _cCliente
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
		aResp := {"True"}

		aadd(aObj,JsonObject():new())
		aObj[Len(aObj)]['sucesso'] :=  200
		aObj[Len(aObj)]['retorno']   :=  .T.

		oJson:set(aObj)
		oJson:toJson()
		self:SetResponse(oJson)
	else
		cStatus :=  "1"
		cId := _cCliente
		cObs:= "Json vazio"
		cJson := jPostJson:toJson()
		U_FELZRS( cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	endif

Return .T.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Clc_Vlr   ºAutor  ³Jose Vergani        º Data ³  06/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que realiza a pesquisa e o calculo das promocoes e   º±±
±±º          ³retorna um array com as informacoes.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para a empresa Diwibom                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Clc_Vlr(_cCodProd, _nQuant, _nPrUnit, _cGrupo, _cSubGpo, _cCliente, _cLoja, _cGrpCli)

Local _aAlias   := GetArea()
Local _aAreaTmp := {}
Local _aVals    := {}

Local _nRet    := 0
Local _cValPer := ""
Local _nPartK := ""
Local _nPartD := ""

_aAreaTmp := GetArea()
DbSelectArea("SZ3")
DbSetOrder(2)
If DbSeek(xFilial("SZ3")+_cCliente+_cLoja,.f.)
	Do While !eof() .And. _cCliente+_cLoja == SZ3->Z3_CLIENTE+SZ3->Z3_LOJA .And. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .And. SZ3->Z3_FIM >= dDataBase
			If empty(SZ3->Z3_PRODUTO) .And. (SZ3->Z3_GRUPO == _cGrupo .Or. SZ3->Z3_SUBGPO == _cSubGpo)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			ElseIf alltrim(_cCodProd) == alltrim(SZ3->Z3_PRODUTO) .And. Empty(SZ3->Z3_GRUPO+SZ3->Z3_SUBGPO)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			EndIf
		EndIf
		DbSkip()
	EndDo
EndIf
RestArea(_aAreaTmp)

_aAreaTmp2 := GetArea()
DbSelectArea("SZ3")
DbSetOrder(3)
If _nRet == 0 .And. DbSeek(xFilial("SZ3")+_cGrpCli, .F.) .and. !empty(_cGrpCli)
	Do While !eof() .And. _cGrpCli == SZ3->Z3_GRPCLI .And. _nRet == 0
		If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase
			If alltrim(_cCodProd) == alltrim(SZ3->Z3_PRODUTO) .and. Empty(SZ3->Z3_GRUPO+SZ3->Z3_SUBGPO)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			ElseIf Empty(SZ3->Z3_PRODUTO) .And. (SZ3->Z3_GRUPO == _cGrupo .Or. SZ3->Z3_SUBGPO == _cSubGpo)
				_nPartK  := SZ3->Z3_PARTKB
				_nPartD  := SZ3->Z3_PARTDT
				Exit
			EndIf
		EndIf
		DbSkip()
	EndDo
EndIf
RestArea(_aAreaTmp2)

AADD(_aVals,{_nPartK,_nPartD})

RestArea(_aAlias)

Return(_aVals)


User Function montabon(_contra)
Local nAux := 0
lretorno := .T.

If empty(_contra)

	dbselectarea("SA1")
	dbsetorder(1)
	if dbseek(xFilial("SA1")+_cCliente)
		_cLojClie := SA1->A1_LOJA
		_cNomClie := SA1->A1_NOME
	endif
		     
 	//INCLUI O CONTRATO DE BONIFICACAO
	DbSelectArea("SZZ")
	DbSetOrder(2)
	If !(DbSeek(xFilial("SZZ")+_cCliente+_cLojaCli+DTOS(date())))
	    _cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
		RecLock("SZZ", .T.)
		
		nSC6B_QTD := 0
		nSC6B_VLR := 0 
		for nAux := 1 to len(_aSC6Bon)
			nSC6B_QTD += _aSC6Bon[nAux][1][5][2]

			If _aSC6Bon[nAux][1][7][1]= 'C6_TES'
				nW := 11
			else
				nW := 14
			EndIf

			nSC6B_VLR += _aSC6Bon[nAux][1][nW][2] * _aSC6Bon[nAux][1][5][2] //_aSC6Bon[nAux][15][2] * _aSC6Bon[nAux][5][2]
		next nAux
		
		SZZ->ZZ_FILIAL  := xfilial("SZZ")
		SZZ->ZZ_CODIGO  := _cPrxSZZ
		SZZ->ZZ_CLIENTE := _cCliente
		SZZ->ZZ_LOJA    := _cLojClie
		SZZ->ZZ_NOMCLI  := _cNomClie
		SZZ->ZZ_DTBONIF := date()
		SZZ->ZZ_PEDIDO  := _cNumSC5
		SZZ->ZZ_QTBONIF := nSC6B_QTD //_aSC6Bon[1][5][2]
		SZZ->ZZ_PRODUTO := _aSC6Bon[1][1][2][2]
		SZZ->ZZ_NOMPRO  := _aSC6Bon[1][1][3][2]
		SZZ->ZZ_VALOR   := nSC6B_VLR //_aSC6Bon[1][15][2] * _aSC6Bon[1][5][2]

		If _aSC6Bon[1][1][7][1] == 'C6_TES'
			nTes := 7
		else
			nTes := 8
		EndIf

		SZZ->ZZ_TES     := _aSC6Bon[1][1][nTes][2]
		MsUnlock("SZZ")
		ConfirmSX8()
	EndIf
 

    //GRAVA A INFORMACAO NO CADASTRO DE PLANOS DE PERMANENCIA
    _cPrxSZR := GETSXENUM("SZR", "ZR_CODIGO")
    DbSelectArea("SZR")
    DbSetOrder(2)
    If !(DbSeek(xFilial("SZR")+_cCliente+_cLojaCli+_cPrxSZR))
   
        _cMotivo := ""           
   		_sQuery  := ""
   		_nContrat:= "" //20190606 - Contrato unilever

		_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO, SZI.ZI_CONTRAT "
		_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
		_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
		_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
		_sQuery += "   AND SZI.ZI_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
		_sQuery += " UNION ALL "
		_sQuery += "SELECT SZP.ZP_DESCRI AS MOTIVO, '' ZIh_CONTRAT "
		_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
		_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
		_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
		_sQuery += "   AND SZP.ZP_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"DSCR",.F.,.T.)
		Do While !DSCR->(EOF())
			_cMotivo := DSCR->MOTIVO
			_nContrat:= DSCR->ZI_CONTRAT
			DSCR->(DbSkip())
		Enddo 
		DSCR->(DbCloseArea())
   	
		nSC6B_VLR := 0 
		for nAux := 1 to len(_aSC6Bon)
		
			If _aSC6Bon[nAux][1][7][1] == 'C6_TES'
				nW := 11
			else
				nW := 14
			EndIf

			nSC6B_VLR += _aSC6Bon[nAux][1][nW][2] * _aSC6Bon[nAux][1][5][2] //_aSC6Bon[nAux][15][2] * _aSC6Bon[nAux][5][2]
		next nAux
   	
	    RecLock("SZR", .T.)
	    SZR->ZR_FILIAL  := xFilial("SZR")
	    SZR->ZR_CODIGO  := _cPrxSZR
	    SZR->ZR_CLIENTE := _cCliente
	    SZR->ZR_LOJA    := "01"
	    SZR->ZR_NOMCLI  := _cNomClie
	    SZR->ZR_DTINI   := DDATABASE
	    SZR->ZR_DTFIN   := DDATABASE + 7 //20201202 - Solicitado pelo Diogo somar 7 dias
	    SZR->ZR_TOTAL   := nSC6B_VLR //_aSC6Bon[1][15][2] * _aSC6Bon[1][5][2] 
	    SZR->ZR_SALDO   := nSC6B_VLR // _aSC6Bon[1][15][2] * _aSC6Bon[1][5][2]
	    SZR->ZR_SITUA   := "1"       
	    If Empty(_cMotivo)
	    	SZR->ZR_MOTIVO  := "CONTRATO PARA CONTROLE DE PLANO DE PERMANENCIA"//+ALLTRIM(_cPrxSZZ)
	    Else
	    	SZR->ZR_MOTIVO  := _cMotivo				   
	    Endif
	    SZR->ZR_EXCLUS  := "N"
	    SZR->ZR_COMPR   := "N"
	    SZR->ZR_ADESAO  := "N"
	    SZR->ZR_OUTROS  := "N"
	    SZR->ZR_IMPORTA := "S"
	    SZR->ZR_CONTRAT := _nContrat //20190606
	    MsUnlock("SZR")
	    CONFIRMSX8()
	 
	EndIf
	
	//AJUSTA O ARRAY DE PEDIDO PARA CONSTAR O CONTRATO
	aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cPrxSZR       ,  NIL})

EndIf

return lretorno


static function RETCONPAG(_cCondPgt,_aAutoSC6) 

    Local nT    := 0
    Local nSoma := 0
    Local nRandom := 0
    Local aCP1  := {}   
    Local aCP2  := {} 
    Local cPara  := ";"

    aCP1  := StrToKArr(cCP1, cPara)
    aCP2  := StrToKArr(cCP2, cPara)
    
    For  nT := 1 to len(jPostJson['Item'])
    
        cProd := jPostJson['Item'][nT]['ItpCodProd'] 
        nQtd  := jPostJson['Item'][nT]['ItpQuant'] 
    
        DbSelectArea("DA1")
        DbSetOrder(1)
        If (DbSeek(xFilial("DA1")+_cTabela+cProd))
        	_nPrUnit := DA1->DA1_PRCVEN
        EndIf
    
        nSoma +=  _nPrUnit * val(nQtd)
    
    Next 

    if nSoma >= 1500 .AND. nSoma <= 3000
        nRandom := Random(0, 5)
        _cCondPgt := aCP1[nRandom]
    Endif 

    if  nSoma >= 3000
        nRandom := Random(0, 7)
        _cCondPgt := aCP2[nRandom]
    Endif 

return

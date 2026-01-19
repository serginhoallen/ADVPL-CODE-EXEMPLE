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
// Objetivo..: API Busca de inforamções da Bonificacao por valor                          ##
//                                                                                        ##
// ---------------------------------------------------------------------------------------##
// Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//                https://jsonformatter.curiousconcept.com/#                              ##
//      https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                        ##
// #########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL BONFVLR DESCRIPTION 'BONIFICAÇÃO POR VALOR'
	WSDATA CODVENDEDOR AS STRING
	WSDATA DATAINI AS STRING
	WSDATA DATAFIM AS STRING
	WSMETHOD GET DESCRIPTION "Mix Gold Prod" WSSYNTAX "https://diwibom.cloud.ezex.com.br:1365/app/BONFVLR?CODVENDEDOR=012&DATAINI=01/06/2024&DATAFIM=30/06/2024"

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR,DATAINI,DATAFIM WSSERVICE BONFVLR
	Local oJson       := JsonObject():new() // Inicia o objeto json
	Local _sQuery     := ""
	Local aObj        := {}
	Local aBonPagas   := {}
	Local nx          := 0
	Local _lCLiente   := .T.
	Local cVend       := self:CODVENDEDOR
	Local cDataIni    := self:DATAINI
	Local cDataFim    := self:DATAFIM
	Local cTmpAlias   := GetNextAlias()
	Local cAliasTop   := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "BONFVLR"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Mix Gold Prod"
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
		SetRestFault(400, 'CODVENDEDOR vazio')
		Return .F.
	endif


	if !empty(cDataIni)
		cDataIni := CTOD(cDataIni)
	endif
	if !empty(cDataFim)
		cDataFim := CTOD(cDataFim)
	endif


	_sQuery := " "
	_sQuery += "	SELECT "
	_sQuery += "	SZP.ZP_GRUPO,"
	_sQuery += "	SZP.ZP_VALOR,"
	_sQuery += "	SZP.ZP_QTDBONI,"
	_sQuery += "	SZP.ZP_CODPRO,"
	_sQuery += "	SZP.ZP_SUBGRP,"
	_sQuery += "	SZP.ZP_DTINI ,"
	_sQuery += "	SZP.ZP_DTFIN,"
	_sQuery += "	SZP.ZP_SEGUIM,"
	_sQuery += "	SZP.ZP_TPNEGOC,"
	_sQuery += "	SZP.ZP_GRPVEN,"
	_sQuery += "	SZP.ZP_POTENCI,"
	_sQuery += "	SZP.ZP_GRPECO,"
	_sQuery += "	SZP.ZP_CANAL,"
	_sQuery += "	SZP.ZP_CODCLI,"
	_sQuery += "	SZP.ZP_LJCLI,"
	_sQuery += "	SZP.ZP_PROVEN,"
	_sQuery += "	SZP.ZP_QTDBONI,"
	_sQuery += "	SZP.ZP_GRPBON,"
	_sQuery += "	SZP.ZP_PVENESP,"
	_sQuery += "	SZP.ZP_PBONESP, "
	_sQuery += "	SZP.ZP_SGRPBON,ZP_OBRIGA, SZP.ZP_WCLASVI, ZP_CLIESP, "
	_sQuery += "	SZP.R_E_C_N_O_ , SZP.ZP_MULTIPL, SZP.ZP_CODIGO "
	_sQuery += "	FROM "+RetSqlName("SZP")+" SZP "
	_sQuery += "	WHERE SZP.ZP_FILIAL  = '" +xFilial("SZP")+ "'"
	_sQuery += "	AND SZP.D_E_L_E_T_ = ''"
	//If Empty(cDataIni) .AND. Empty(cDataFim)
	//	_sQuery += " AND SZP.ZP_DTINI >= '20240101'"
	//elseIf !Empty(cDataIni)
	//	_sQuery += " AND SZP.ZP_DTINI >= '" +DTOS(cDataIni)+ "'"
	//elseIf !Empty(cDataFim)
	//	_sQuery += " AND SZP.ZP_DTFIM <= '" +DTOS(cDataFim)+ "'"
	//endif
	_sQuery += "	ORDER BY SZP.ZP_GRUPO "

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,_sQuery),cTmpAlias,.T.,.T.)


	Do While (cTmpAlias)->(!EOF())

		_lCLiente := .T.
		If Empty((cTmpAlias)->ZP_GRPVEN) .and. Empty((cTmpAlias)->ZP_CODCLI) .and. Empty((cTmpAlias)->ZP_SEGUIM) .and.  ;
				Empty((cTmpAlias)->ZP_TPNEGOC) .and. Empty((cTmpAlias)->ZP_POTENCI) .and. Empty((cTmpAlias)->ZP_GRPECO) .and. ;
				Empty( (cTmpAlias)->ZP_CANAL) .and.  Empty((cTmpAlias)->ZP_WCLASVI) .and. Empty((cTmpAlias)->ZP_CLIESP)

			_lCliente:= .F.
			_sQuery := ""
			_sQuery += "	SELECT  ZP_CODIGO , "
			_sQuery += "	SZP.ZP_GRUPO,"
			_sQuery += "	SZP.ZP_SUBGRP,"
			_sQuery += "	SZP.ZP_VALOR,"
			_sQuery += "	SZP.ZP_QTDBONI,"
			_sQuery += "	SZP.ZP_CODPRO,"
			_sQuery += "	SZP.ZP_GRPBON,"
			_sQuery += "	SZP.ZP_SGRPBON,"
			_sQuery += "	SZP.ZP_DTINI ,"
			_sQuery += "	SZP.ZP_DTFIN,"
			_sQuery += "	SZP.ZP_SEGUIM,"
			_sQuery += "	SZP.ZP_TPNEGOC,"
			_sQuery += "	SZP.ZP_GRPVEN,"
			_sQuery += "	SZP.ZP_POTENCI,"
			_sQuery += "	SZP.ZP_GRPECO,"
			_sQuery += "	SZP.ZP_CANAL,"
			_sQuery += "	SZP.ZP_CODCLI,"
			_sQuery += "	SZP.ZP_LJCLI,"
			_sQuery += "	SZP.ZP_PROVEN,"
			_sQuery += "	SZP.ZP_QTDBONI,"
			_sQuery += "	SZP.ZP_PVENESP,"
			_sQuery += "	SZP.ZP_PBONESP, ZP_CLIESP ,"
			_sQuery += "	SZP.ZP_OBRIGA, ZP_MULTIPL,  "
			_sQuery += " 	SZP.ZP_PEDATU,  "
			_sQuery += " 	SZP.ZP_VLRMIX,SZP.ZP_VLRLAN,SZP.ZP_VLRFLEX,  "
			_sQuery += "	SZP.R_E_C_N_O_, B1_COD, B1_DESC "
			_sQuery += "	FROM "+ RETSQLNAME("SZP") + " SZP, " +RETSQLNAME("SB1")+ " SB1 "
			_sQuery += "	WHERE SZP.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' "
			_sQuery += "	AND SB1.B1_MSBLQL != '1'"
//			If Empty(cDataIni) .AND. Empty(cDataFim)
//				_sQuery += " AND SZP.ZP_DTINI >= '20240101'"
//			elseIf !Empty(cDataIni)
//				_sQuery += " AND SZP.ZP_DTINI >= '" +DTOS(cDataIni)+ "'"
//			elseIf !Empty(cDataFim)
//				_sQuery += " AND SZP.ZP_DTFIM <= '" +DTOS(cDataFim)+ "'"
//			endif

			IF ALLTRIM( (cTmpAlias)->ZP_SGRPBON ) != ""
				_sQuery += " AND SB1.B1_SUBGPO = '"+(cTmpAlias)->ZP_SGRPBON+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_CODPRO ) != ""
				_sQuery += " AND SB1.B1_COD = '"+(cTmpAlias)->ZP_CODPRO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_GRPBON ) != ""
				_sQuery += " AND SB1.B1_GRUPO = '"+(cTmpAlias)->ZP_GRPBON+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_PBONESP ) != ""
				_sQuery += " AND SB1.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_PBONESP),";")+" "
			ENDIF

			_sQuery += "	AND SZP.R_E_C_N_O_ =  '"+CVALTOCHAR( (cTmpAlias)->R_E_C_N_O_  )+"' "
			_sQuery += "	ORDER BY ZP_CODIGO

		Else

			_sQuery := ""
			_sQuery += "	SELECT ZP_CODIGO, "
			_sQuery += "	SZP.ZP_GRUPO,"
			_sQuery += "	SZP.ZP_SUBGRP ,"
			_sQuery += "	SZP.ZP_VALOR,"
			_sQuery += "	SZP.ZP_QTDBONI,"
			_sQuery += "	SZP.ZP_CODPRO,"
			_sQuery += "	SZP.ZP_GRPBON,"
			_sQuery += "	SZP.ZP_SGRPBON,"
			_sQuery += "	SZP.ZP_DTINI ,"
			_sQuery += "	SZP.ZP_DTFIN,"
			_sQuery += "	SZP.ZP_SEGUIM,"
			_sQuery += "	SZP.ZP_TPNEGOC,"
			_sQuery += "	SZP.ZP_GRPVEN,"
			_sQuery += "	SZP.ZP_POTENCI,"
			_sQuery += "	SZP.ZP_GRPECO,"
			_sQuery += "	SZP.ZP_CANAL,"
			_sQuery += "	SZP.ZP_CODCLI,"
			_sQuery += "	SZP.ZP_LJCLI,"
			_sQuery += "	SZP.ZP_PROVEN,"
			_sQuery += "	SZP.ZP_QTDBONI,"
			_sQuery += "	SZP.ZP_PVENESP,"
			_sQuery += "	SZP.ZP_PBONESP, ZP_CLIESP ,"
			_sQuery += "	SZP.ZP_OBRIGA, ZP_MULTIPL, "
			_sQuery += " 	SZP.ZP_PEDATU, "
			_sQuery += " 	SZP.ZP_VLRMIX,SZP.ZP_VLRLAN,SZP.ZP_VLRFLEX,  "
			_sQuery += "	SZP.R_E_C_N_O_, B1_COD, B1_DESC, A1_COD, A1_LOJA, A1_NOME "
			_sQuery += "	FROM "+ RETSQLNAME("SZP") + " SZP, " +RETSQLNAME("SA1")+" SA1, " +RETSQLNAME("SB1")+ " SB1 "
			_sQuery += "	WHERE SZP.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = ''	"
			_sQuery += "	AND SB1.B1_MSBLQL != '1'"
			_sQuery += "	AND SA1.A1_MSBLQL != '1'"
			_sQuery += "    AND A1_VEND = '"+Alltrim(cVend)+"'"
//			If Empty(cDataIni) .AND. Empty(cDataFim)
//				_sQuery += " AND SZP.ZP_DTINI >= '20240101'"
//			elseIf !Empty(cDataIni)
//				_sQuery += " AND SZP.ZP_DTINI >= '" +DTOS(cDataIni)+ "'"
//			elseIf !Empty(cDataFim)
//				_sQuery += " AND SZP.ZP_DTFIM <= '" +DTOS(cDataFim)+ "'"
//			endif

			IF ALLTRIM( (cTmpAlias)->ZP_GRPVEN ) != ""
				_sQuery += " and SA1.A1_GRPVEN = '"+(cTmpAlias)->ZP_GRPVEN +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_CODCLI ) != ""
				_sQuery += " and SA1.A1_COD = '"+(cTmpAlias)->ZP_CODCLI+"'"
				_sQuery += " and SA1.A1_LOJA = '"+(cTmpAlias)->ZP_LJCLI+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_SEGUIM ) != ""
				_sQuery += " AND SA1.A1_WTIPNEG = '"+(cTmpAlias)->ZP_SEGUIM+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_TPNEGOC ) != ""
				_sQuery += " and SA1.A1_CANAL = '"+(cTmpAlias)->ZP_TPNEGOC+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_POTENCI ) != ""
				//_sQuery += " and SA1.A1_KNVPOTE = '"+(cTmpAlias)->ZP_POTENCI+"'"
				_sQuery += " and SA1.A1_KNVPOTE IN "+formatIN(alltrim((cTmpAlias)->ZP_POTENCI),";")+" "
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_GRPECO ) != ""
				_sQuery += " and SA1.A1_CODECO = '"+(cTmpAlias)->ZP_GRPECO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_CANAL ) != ""
				_sQuery += " and SA1.A1_CODCAN = '"+(cTmpAlias)->ZP_CANAL +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_WCLASVI ) != ""
				_sQuery += " and SA1.A1_WCLASVI = '"+(cTmpAlias)->ZP_WCLASVI +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_CLIESP ) != ""
				_sQuery += " and SA1.A1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_CLIESP),";")+" "
			ENDIF

			//20160721 -- verificar se o cliente já possue uma bonificaçao paga neste periodo. Não manda mais neste caso
			If Len(aBonPagas) > 0
				cBonPagas := ""
				For nx:=1 to len(aBonPagas)
					IF aBonPagas[nx][2] == (cTmpAlias)->ZP_CODIGO  //se for o mesmo código, desconsidera
						cBonPagas += aBonPagas[nx][1] + IIF(nx == Len(aBonPagas),"",";")

					Endif
				Next

				_sQuery += " and SA1.A1_COD  NOT IN "+formatIN(cBonPagas,";")+" "
			Endif

			IF ALLTRIM( (cTmpAlias)->ZP_SGRPBON ) != ""
				_sQuery += " AND SB1.B1_SUBGPO = '"+(cTmpAlias)->ZP_SGRPBON+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_CODPRO ) != ""
				_sQuery += " AND SB1.B1_COD = '"+(cTmpAlias)->ZP_CODPRO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_GRPBON ) != ""
				_sQuery += " AND SB1.B1_GRUPO = '"+(cTmpAlias)->ZP_GRPBON+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZP_PBONESP ) != ""
				_sQuery += " AND SB1.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_PBONESP),";")+" "
			ENDIF



			_sQuery += "	AND SZP.R_E_C_N_O_ =  "+CVALTOCHAR( (cTmpAlias)->R_E_C_N_O_  )
			_sQuery += "	ORDER BY A1_COD



		Endif
		cAliasTop   := GetNextAlias()
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAliasTop,.F.,.T.)
		DBSELECTAREA((cAliasTop))
		Do While ! (cAliasTop)->(EOF())

			//se o produto vendido especifico estiver selecionado, tenho que repetir a linha para cada um
			If !Empty((cTmpAlias)->ZP_PVENESP) .and. (Empty((cAliasTop)->ZP_GRUPO) .or. Empty((cAliasTop)->ZP_SUBGRP) ) // apenas se tiver produto especifico
				aProdVen := StrTokArr2( (cTmpAlias)->ZP_PVENESP, ";" )
			Else
				aProdVen := {(cTmpAlias)->ZP_PROVEN}
			Endif

			For nx:=1 to Len(aProdVen)

				aadd(aObj,JsonObject():new())

				If Empty(aProdVen[nx]) .and. !Empty((cAliasTop)->ZP_GRUPO)
					aObj[Len(aObj)]['Bon_Grupo']        :=  StrZero(VAL((cAliasTop)->ZP_GRUPO),4)           //Codigo do grupo VENDA
				Else
					aObj[Len(aObj)]['Bon_Grupo']        := ""                                       //Codigo do grupo
				Endif
				aObj[Len(aObj)]['Bon_ValorVenda']   :=  StrZero((cAliasTop)->ZP_VALOR * 100,014)             //Valor de venda
				aObj[Len(aObj)]['Bon_QtdaBonif']    :=  StrZero((cAliasTop)->ZP_QTDBONI * 100,14)           //Quantidade bonificada
				//TODO criar (cAliasTop)uivo XXXTIGRP.TXT

				if (cAliasTop)->ZP_VLRMIX > 0
					if aScan( aTIGRP, { |x| x[1]+x[4] == "M"+StrZero(VAL((cAliasTop)->ZP_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"M" , StrZero(0* 100,14) , StrZero((cAliasTop)->ZP_VLRMIX * 100,014),StrZero(VAL((cAliasTop)->ZP_CODIGO),8) })
					Endif
				Endif

				if (cAliasTop)->ZP_VLRLAN > 0
					if aScan( aTIGRP, { |x| x[1]+x[4] == "L"+StrZero(VAL((cAliasTop)->ZP_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"L" , StrZero(0* 100,14) , StrZero((cAliasTop)->ZP_VLRLAN * 100,014),StrZero(VAL((cAliasTop)->ZP_CODIGO),8)	})
					Endif
				Endif

				if (cAliasTop)->ZP_VLRFLEX > 0
					if aScan( aTIGRP, { |x| x[1]+x[4] == "O"+StrZero(VAL((cAliasTop)->ZP_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"O" , StrZero(0* 100,14) , StrZero((cAliasTop)->ZP_VLRFLEX * 100,014),StrZero(VAL((cAliasTop)->ZP_CODIGO),8)	})
					Endif
				Endif
				// produtos a serem bonificadosadmin

				aObj[Len(aObj)]['Bon_CodBonificado']:=  LEFT(ProdToPalm((cAliasTop)->B1_COD),08)             //Codigo do item para bonificacao

				If Empty(aProdVen[nx]) .and. !Empty((cAliasTop)->ZP_SUBGRP)
					aObj[Len(aObj)]['Bon_SubGrupo']     := StrZero(VAL(ALLTRIM((cAliasTop)->ZP_SUBGRP )),2)  //Subgrupo do produto
				Else
					aObj[Len(aObj)]['Bon_SubGrupo']     := ""                                        //Codigo do grupo
				Endif

				aObj[Len(aObj)]['Bon_Obrigatoria']  := (cTmpAlias)->ZP_OBRIGA  						 //OBRIGATORIA
				aObj[Len(aObj)]['Bon_Multiplo']     := StrZero((cAliasTop)->ZP_MULTIPL * 100,4)				 //MULTIPLO

				If _lCliente
					aObj[Len(aObj)]['Bon_CodCli']       := StrZero(VAL((cAliasTop)->A1_COD),8)               //Código do Cliente
				Else
					aObj[Len(aObj)]['Bon_CodCli']       := ""
				Endif

				aObj[Len(aObj)]['Bon_ValIni']       := (cTmpAlias)->ZP_DTINI			             //Data Inicial
				aObj[Len(aObj)]['Bon_ValFim']       := (cTmpAlias)->ZP_DTFIN			             //Data Final

				If !Empty(aProdVen[nx])
					aObj[Len(aObj)]['Bon_CodProd']      := LEFT(ProdToPalm(aProdVen[nx]), 08)
				Else
					aObj[Len(aObj)]['Bon_CodProd']      := ""                                        //Codigo do grupo
				Endif

				aObj[Len(aObj)]['Bon_Id']           := StrZero(VAL((cAliasTop)->ZP_CODIGO),8)	             //Codigo

				//20160804 - incluido novo campo para considerar só pedido atual para bonificação
				aObj[Len(aObj)]['Bon_SoPedido']     := IIF(Empty((cAliasTop)->ZP_PEDATU),"N",(cAliasTop)->ZP_PEDATU) //Pedido atual

				lRet := .T.
				
				(cAliasTop)->(dbskip())


			Next

			(cAliasTop)->(DBSKIP())

		End Do

		(cTmpAlias)->(DbSkip())

	END DO

	(cAliasTop)->(DbCloseArea())

	(cTmpAlias)->(dbclosearea())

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

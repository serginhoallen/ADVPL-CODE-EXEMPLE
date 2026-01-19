#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "Report.ch"
#Include "Rwmake.ch"
#Include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "Ap5Mail.ch"


/*
| Projeto | ONDACOM
|---------|--------------------------------------------------------------------
| Funcao  | CFAPI003  | Autor | Henrique Martins         | Data | 11/02/2025
|---------|--------------------------------------------------------------------
| Descr.  | IntegraÁ„o SolicitaÁıes de compras e Pedido de compras 
|         | UNIC X PROTHEUS
|---------|--------------------------------------------------------------------
| Param.  | NIL
|---------|--------------------------------------------------------------------
| Retorna | NIL
-------------------------------------------------------------------------------
*/

User Function CFAPI003(cEmp,cFil)

	Public cTel     := "999999999"
	Public cEmail   := ""
	Public cEndEnt  := ""

	//RpcSetEnv(cEmp, cFilEmp)

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' //Apenas para setar o ambiente.

	CFAPISCP()

	RESET ENVIRONMENT

Return

Static Function CFAPISCP()

	local cUrl := "https://unic.comfica.com.br/services/Api/Compras/getSolicitations.php"
	local cGetParms := ""
	local nTimeOut   := 200
	local aHeadStr   := {"Content-Type: application/json"}
	local cHeaderGet := ""
	local cRetorno   := ""
	Local cMessage   := ""
	Local _lVldPC    := .T.
	Local lRet       := .T.
	Local nX         := 0
	Local nXi        := 0
	Local aArea      := {} // ARMAZENA √ùREA CORRENTE
	Local aHeader    := {} // INFORMA√á√ïES DO CABE√áALHO
	Local aCab	    := {}
	Local aItem		:= {}
	Local aItens	:= {}
	Local aAux      := {}
	Local aLogAuto  := {}
	Local nLog      := 0
	Local oModel := Nil

	Local cRet      := ""
	Local cCod      := ""

	Private lMsErroAuto     := .F.
	Private lAutoErrNoFile	:= .T.
	Private oObjJson    := Nil
	Private aErro       := {}
	Private cDescFil := ""
	Private cCgcFor  := ""
	Private cScUnic  := ""
	Private cItScUnic := ""
	Private cCC       := ""
	Private cLocal    := ""
	Private cCodPro   := ""
	Private cCodComp  := ""
	Private lStatApr  := .T.
	Private lTudoOk   := .T.
	private CXVENC1 := DDATABASE
	private cXEmail := cEmail
	private cXEndEnt := cEndEnt
	private cXVenc2
	private cXVenc3

	cRetorno := HttpGet( cUrl , cGetParms, nTimeOut, aHeadStr, @cHeaderGet )

	If !FWJsonDeserialize(cRetorno,@oObjJson)

		MsgStop("Ocorreu erro no processamento do Json")

		Return nil

	endif

	If oObjJson:data == nil
		Return nil
	EndIf

	For nX := 1 to Len(oObjJson:data)

		RESET ENVIRONMENT

		lTudoOk    := .T.
		_Filial    := oObjJson:data[nX]:filial
		cScUnic    := oObjJson:data[nX]:sol
		lStatApr   := IIF('FINALIZADO'$upper(oObjJson:data[nX]:STATUS_COMPR),.T.,.F.)

		PREPARE ENVIRONMENT EMPRESA '01' FILIAL _Filial //Apenas para setar o ambiente.

		cCgcFor   := oObjJson:data[nX]:cnpj
		cCgcFor   := Strtran(Alltrim(cCgcFor),'.','')
		cCgcFor   := Strtran(Alltrim(cCgcFor),'/','')
		cCgcFor   := Strtran(Alltrim(cCgcFor),'-','')

		If !Empty(cCgcFor)
			DbSelectArea("SA2")
			SA2->(DbSetOrder(3))
			SA2->(DbGotop())
			If(DbSeek(xFilial("SA2")+PadR(cCgcFor, tamsx3('A2_CGC') [1])))
				If SA2->A2_MSBLQL == '2'
					cCodFor := SA2->A2_COD
					cCodLoj := SA2->A2_LOJA
					cCnpj   := SA2->A2_CGC
				Else
					AAdd(aErro,{"002 - Fornecedor bloqueado no Protheus.",cCgcFor,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
				EndIf
			Else
				//SetRestFault(400, "CNPJ informado nao encontrado na base de dados (C1_CGCFOR)")
				AAdd(aErro,{"001 - CNPJ informado nao encontrado na base de dados.",cCgcFor,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
				lTudoOk := .F.
			EndIf
		Else
			//SetRestFault(400, "CNPJ nao pode ser vazio (C1_CGCFOR)")
			//return .F.
			AAdd(aErro,{"003 - CNPJ informado em Branco.","cnpj",cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
			lTudoOk := .F.
			cCodFor := ""
			cCodLoj := ""
		EndIf

		//cCC    := oObjJson:data[nX]:centro_custo
		//cCC    := Strtran(Alltrim(cCC),'.','')

		If lStatApr .and. lTudoOk

			_cItemCta  := oObjJson:data[nX]:item_contabil
			_CodPgto   := oObjJson:data[nX]:cond_pagamento
			_IdComp    := oObjJson:data[nX]:id_totvs
			_Obs       := ENCODEUTF8(NOACENTO(oObjJson:data[nX]:Observacao))

			cEmail    := oObjJson:data[nX]:solicitante
			cTel      := oObjJson:data[nX]:telefone
			cEndEnt   := oObjJson:data[nX]:endereco
			cCodComp  := IIF(oObjJson:data[nX]:cod_comprador==NIL,"000112",oObjJson:data[nX]:cod_comprador)

			aItens := {}
			aCab   := {}

			If Empty(_CodPgto)
				AAdd(aErro,{"007 - Condicao de Pagamento vazio!.","E4_CODIGO",cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
				lTudoOk := .F.
			Else
				DbSelectArea("SE4")
				SE4->(DbSetOrder(1))
				SE4->(DbGotop())
				If !(SE4->(DbSeek(xFilial("SE4")+PadR(_CodPgto, tamsx3('E4_CODIGO') [1]))))
					//SetRestFault(400, "Codigo centro de custo "+cCC+" nao encontrado na base de dados! (C1_CC)")
					AAdd(aErro,{"008 - Condicao de Pagamento nao encontrado na base de dados.",cCC,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
					lTudoOk := .F.
				Else
					If SE4->E4_MSBLQL == "1"
						AAdd(aErro,{"009 - Condicao de Pagamento bloqueado no Protheus.",_CodPgto,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
						lTudoOk := .F.
					Else
						_CodPgto := SE4->E4_CODIGO
					EndIf
				EndIf
			EndIf

			If lTudoOk

				cCod := U_CCOMG03()//VLDNUMSC7() // pega a numeraÁ„o pelo Recno

				AAdd(aCab, {"C7_NUM", cCod, Nil})
				AAdd(aCab, {"C7_EMISSAO", DDATABASE, Nil})
				AAdd(aCab, {"C7_FORNECE", cCodFor, Nil})
				AAdd(aCab, {"C7_LOJA", cCodLoj, Nil})
				AAdd(aCab, {"C7_CONTATO", "", Nil})
				AAdd(aCab, {"C7_COND", _CodPgto, Nil})
				AAdd(aCab, {"C7_XTEL", cTel, Nil})
				AAdd(aCab, {"C7_XEMAIL", cEmail, Nil})
				AAdd(aCab, {"C7_XENDENT", cEndEnt, Nil})
				AAdd(aCab, {"C7_FILENT", _Filial, Nil})
				AAdd(aCab, {"C7_XVENC01", DDATABASE, Nil})
				AAdd(aCab, {"C7_USER", cCodComp, Nil})

				For nXi := 1 to Len(oObjJson:data[nX]:itens)

					cCodPro  := oObjJson:data[nX]:itens[nXi]:Item

					If Empty(cCodPro)
						AAdd(aErro,{"010 - Codigo do Produto nao pode ser vazio.","C7_PRODUTO",cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
					Else
						DbSelectArea("SB1")
						SB1->(DbSetOrder(1))
						SB1->(DbGotop())
						If !(SB1->(DbSeek(xFilial("SB1")+PadR(cCodPro, tamsx3('B1_COD') [1]))))
							//SetRestFault(400, "Codigo do Produto "+cCodPro+" nao encontrado na base de dados! (C1_PRODUTO)")
							AAdd(aErro,{"011 - Codigo do Produto nao encontrado na base de dados.",cCodPro,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
							lTudoOk := .F.
						Else
							If SB1->B1_MSBLQL == '1'
								AAdd(aErro,{"011 - Codigo do Produto nao encontrado na base de dados.",cCodPro,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
								lTudoOk := .F.
							Else
								cCodPro := SB1->B1_COD
							EndIf
						EndIf
					EndIf

					_lVldPC := VldPC(cScUnic,_Filial,cCodFor,cCodLoj,cCodPro)

					If _lVldPC .and. lTudoOk

						_Total     := oObjJson:data[nX]:itens[nXi]:preco
						_Qtd       := Val(oObjJson:data[nX]:itens[nXi]:quantidade)
						_cItemCta  := oObjJson:data[nX]:itens[nXi]:item_contabil

						cCC        := oObjJson:data[nX]:itens[nXi]:conta
						cCC        := Strtran(Alltrim(cCC),'.','')

						If Empty(cCC)
							AAdd(aErro,{"004 - Codigo do Centro de Custo vazio.","C7_CC",cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
							lTudoOk := .F.
						Else
							DbSelectArea("CTT")
							CTT->(DbSetOrder(1))
							CTT->(DbGotop())
							If !(CTT->(DbSeek(xFilial("CTT")+PadR(cCC, tamsx3('C7_CC') [1]))))
								//SetRestFault(400, "Codigo centro de custo "+cCC+" nao encontrado na base de dados! (C1_CC)")
								AAdd(aErro,{"005 - Codigo centro de custo nao encontrado na base de dados.",cCC,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
								lTudoOk := .F.
							Else
								If CTT->CTT_BLOQ == "1"
									AAdd(aErro,{"006 - Codigo centro de custo bloqueado no Protheus.",cCC,cScUnic,DDATABASE,SUBSTR(time(), 1, 3) + SUBSTR(time(), 4, 2)})
									lTudoOk := .F.
								Else
									cCC := CTT->CTT_CUSTO
								EndIf
							EndIf
						EndIf

						If lTudoOk

							aItem:={}
							AAdd(aItem, {"C7_ITEM", StrZero(nXi,TamSx3("C7_ITEM")[1]), NIL})
							AAdd(aItem, {"C7_PRODUTO", cCodPro, NIL})
							AAdd(aItem, {"C7_QUANT", _Qtd, NIL})
							AAdd(aItem, {"C7_PRECO", _Total, NIL})
							AAdd(aItem, {"C7_XCODCLA", "000001", NIL})
							AAdd(aItem, {"C7_DATPRF", DDATABASE, NIL})
							AAdd(aItem, {"C7_CC", cCC, NIL})
							AAdd(aItem, {"C7_XCCRATE", cCC, NIL})
							AAdd(aItem, {"C7_ITEMCTA", _cItemCta, NIL})
							AAdd(aItem, {"C7_LOCAL", "01", NIL})
							AAdd(aItem, {"C7_IPI", 0, NIL})
							AAdd(aItem, {"C7_OBS", _Obs, NIL})
							AAdd(aItem, {"C7_USER", cCodComp, Nil})
							AAdd(aItem, {"C7_XNOMEUS", USRRETNAME(cCodComp), NIL})
							AAdd(aItem, {"C7_XUSERO", cCodComp, NIL})
							AAdd(aItem, {"C7_XSCUNIC", cScUnic, NIL})

							AAdd(aItens, aItem)

						EndIf

					EndIf

				Next nXi

			EndIf

			If Len(aItens) > 0

				lMsErroAuto     := .F.

				MSExecAuto({|a,b,c,d,e,f,g,h| MATA120(a,b,c,d,e,f,g,h)},1,aCab,aItens,3,.F.)

				If !lMsErroAuto
					ConOut("Incluido PC: "+cCod)

					SC7->(RecLock("SC7"))
					SC7->C7_USER := cCodComp
					SC7->C7_XNOMEUS := USRRETNAME(cCodComp)
					SC7->(MsUnlock())
				Else
					ConOut("Erro na inclusao!")
					//MostraErro()
				EndIf

			EndIf

			RESET ENVIRONMENT

		EndIf

	Next nX

	// Grava as ocorrÍncias se tiver //
	If Len(aErro) > 0
		GravaErro(aErro)
	EndIf

	//SA2->(DbCloseArea())
	//SB1->(DbCloseArea())
	//NNR->(DbCloseArea())
	//CTT->(DbCloseArea())
	//RestArea(aArea) // RESTAURA√á√ÉO DA √ùREA ANTERIOR
Return lRet

// Valida o fornecedor existe na base de dados //

Static Function VldPC(cScUnic,_Filial,cCodFor,cCodLoj,cCodPro)
	Local cQry := ""
	Local lRet := .T.

	cQry := "SELECT SC7.C7_XSCUNIC "
	cQry += "FROM "+RetSqlName("SC7")+" SC7 WHERE SC7.D_E_L_E_T_ <> '*' "
	cQry += "AND SC7.C7_FILIAL  = '"+_Filial+"' "
	cQry += "AND SC7.C7_XSCUNIC = '"+cScUnic+"'"
	cQry += "AND SC7.C7_FORNECE = '"+cCodFor+"'"
	cQry += "AND SC7.C7_LOJA    = '"+cCodLoj+"'"
	cQry += "AND SC7.C7_PRODUTO = '"+cCodPro+"'"


	Iif(Select("WRKSC1")>0,WRKSC1->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"WRKSC1",.F.,.T.)
	WRKSC1->(dbGoTop())

	If WRKSC1->(!EoF())

		lRet := .F.

	Else

		lRet := .T.

	EndIf

	Iif(Select("WRKSC1")>0,WRKSC1->(dbCloseArea()),Nil)

Return(lRet)


// Rotina para gravaÁ„o dos erros //

Static Function GravaErro(aErro)

	Local nIx := 0
	Local cQuery := ""
	Local cQry   := ""

	cQry := "DELETE FROM " + RetSqlName("ZZA")
	If TcSQLExec( cQry ) < 0
		If __lBlind
			conout( "Erro: " + TCSQLError() )
		Else
			MsgStop("Erro: " + TCSQLError() )
		EndIf

	EndIf

	For nIx := 1 to Len(aErro)

		cQuery := "SELECT * FROM "+RetSqlName("ZZA")+" ZZA WHERE ZZA.D_E_L_E_T_ <> '*' "
		cQuery += "AND ZZA_CDUNIC = '"+aErro[nIx][3]+"'"
		cQuery += "AND ZZA_CAMPOE = '"+aErro[nIx][2]+"'"

		Iif(Select("WRKZZA")>0,WRKZZA->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"WRKZZA",.F.,.T.)
		WRKZZA->(dbGoTop())

		If WRKZZA->(EoF())

			DbSelectArea('ZZA')
			RecLock("ZZA", .T.)
			ZZA->ZZA_FILIAL := FWxFilial('ZZA')
			ZZA->ZZA_CDUNIC := aErro[nIx][3]
			ZZA->ZZA_OCORRE := aErro[nIx][1]
			ZZA->ZZA_CAMPOE := aErro[nIx][2]
			ZZA->ZZA_DATA   := aErro[nIx][4]
			ZZA->ZZA_HORA   := aErro[nIx][5]
			ZZA->(MsUnlock())

			//ZZA->(DbCloseArea())

		EndIf

		Iif(Select("WRKZZA")>0,WRKZZA->(dbCloseArea()),Nil)

	Next nIx++


Return()

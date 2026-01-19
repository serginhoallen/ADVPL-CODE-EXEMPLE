#include "protheus.ch"
#include "totvs.ch"
#include "restful.ch"
#include "fileio.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


WSRESTFUL WSSOLCOM DESCRIPTION "Solicitação de Compras"


	WSDATA empresa  	    AS STRING
	WSDATA filial           AS STRING

	WSDATA token	        AS STRING


	WSMETHOD POST solicitacao DESCRIPTION "Insere solicitação de compras"  WSSYNTAX "solicitacao" PATH "solicitacao/"

END WSRESTFUL


WSMETHOD POST solicitacao WSRECEIVE token, empresa, filial WSSERVICE WSSOLCOM

	Local lRet      := .T.
	Local cBody     := ::GetContent()
	Local jBody     := JsonObject():New()
	Local jData     := JsonObject():New()
	Local xRet      := nil
	Local aCampos   := {}
	Local aCab	    := {}
	Local aItem		:= {}
	Local aItens	:= {}
	Local aAux      := {}
	Local aLogAuto  := {}
	Local nLog      := 0
	Local nX        := 0
	Local nY		:= 0

	Local cRet      := ""
	Local cCod      := ""
	Private lMsErroAuto     := .F.
	Private lAutoErrNoFile	:= .T.
	Private cTel     := ""
	Private cEmail   := ""
	Private cEndEnt  := ""
	Private cDescFil := ""
	Private cCgcFor  := ""
	Private cScUnic  := ""
	Private cItScUnic := ""
	Private cCC       := ""
	Private cLocal    := ""
	Private cCodPro   := ""

// Garantindo o ambiente aberto

	If !RpcSetEnv(self:empresa, self:filial)
		jData["error"]   := "Nao foi possivel conectar no servidor, tente novamente mais tarde."
		jData["code"]     := "500"

		SetRestFault(500, "Nao foi possivel conectar no servidor, tente novamente mais tarde.")
		return .F.
	ENDIF

	xRet :=  jBody:FromJson(cBody)

	if !ValType(xRet) == "U"
		SetRestFault(400, "Json body mal formado")
		return .F.
	endif


	If !jBody:HasProperty("cabecalho")
		SetRestFault(400, "Propriedade cabecalho nao informada")
		return .F.
	Endif

	If !jBody:HasProperty("itens")
		SetRestFault(400, "Propriedade cabecalho nao informada")
		return .F.
	Endif

	If jBody["cabecalho"]:HasProperty("C1_NUM")
		SetRestFault(400, "Em inclusao nao enviar C1_NUM esse campo sera automaticamente preenchido")
		return .F.
	Endif

	If !jBody["cabecalho"]:HasProperty("C1_XTEL")
		SetRestFault(400, "Obrigatorio campo telefone (C1_XTEL)")
		return .F.
	else
		cTel := jBody["cabecalho"]["C1_XTEL"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C1_XEMAIL")
		SetRestFault(400, "Obrigatorio campo e-mail (C1_XEMAIL)")
		return .F.
	else
		cEmail := jBody["cabecalho"]["C1_XEMAIL"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C1_XENDENT")
		SetRestFault(400, "Obrigatorio campo endereço de entrega (C1_XENDENT)")
		return .F.
	else
		cEndEnt := jBody["cabecalho"]["C1_XENDENT"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C1_FILENT")
		SetRestFault(400, "Obrigatorio campo filial de entrega (C1_FILENT)")
		return .F.
	else
		cDescFil := jBody["cabecalho"]["C1_FILENT"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C1_CGCFOR")
		SetRestFault(400, "Obrigatorio campo CNPJ Fornecedor (C1_CGCFOR)")
		return .F.
	else
		cCgcFor := jBody["cabecalho"]["C1_CGCFOR"]
		cCgcFor := Strtran(cCgcFor,'.','')
		cCgcFor := Strtran(cCgcFor,'-','')
		cCgcFor := Strtran(cCgcFor,'/','')
		If !Empty(cCgcFor)
			DbSelectArea("SA2")
			SA2->(DbSetOrder(3))
			SA2->(DbGotop())
			If(DbSeek(xFilial("SA2")+PadR(cCgcFor, tamsx3('A2_CGC') [1])))
				cCodFor := SA2->A2_COD
				cCodLoj := SA2->A2_LOJA
			Else
				SetRestFault(400, "CNPJ informado nao encontrado na base de dados (C1_CGCFOR)")
				return .F.
			EndIf
		Else
			//SetRestFault(400, "CNPJ nao pode ser vazio (C1_CGCFOR)")
			//return .F.
			cCodFor := ""
			cCodLoj := ""
		EndIf
	Endif

	aCampos := jBody["cabecalho"]:GetNames()

	If Len(aCampos) <= 0
		SetRestFault(400, "Objeto cabecalho vazio")
		return .F.
	Endif

	If Len(jBody["itens"]) <= 0
		SetRestFault(400, "Array de itens vazio")
		return .F.
	Endif

	cCod := GetNumSC1()

	For nX := 1 To Len(aCampos)
		cCampo := aCampos[nX]
		If !ValidaCampo(cCampo, jBody["cabecalho"][cCampo])
			SetRestFault(400, "Campo '" + cCampo + "' enviado com tipo de valor errado.")
			return .F.
		Endif
	Next nX

	AAdd(aCab, {"C1_NUM", cCod, Nil})
	AAdd(aCab, {"C1_USER", "000364", Nil})
	AAdd(aCab, {"C1_XDTINTU", DDATABASE, Nil})

	For nX := 1 To Len(aCampos)
		If aCampos[nX] == "C1_CGCFOR"
			Loop
		EndIf
		aAux := {aCampos[nx], Formata(aCampos[nx], jBody["cabecalho"][aCampos[nx]]), Nil}
		AAdd(aCab, aAux)
	Next nX

	For nX := 1 To Len(jBody["itens"])

		// Validações dos Itens //

		If !jBody["itens"][nX]:HasProperty("C1_XSCUNIC")
			SetRestFault(400, "Obrigatorio campo Solicitação de compra UNIC (C1_XSCUNIC)")
			return .F.
		Else
			cScUnic := jBody["itens"][nX]["C1_XSCUNIC"]
			If Empty(cScUnic)
				SetRestFault(400, "Solicitação de compra UNIC nao pode ser vazio! (C1_XSCUNIC)")
				return .F.
			EndIf
		Endif

		If !jBody["itens"][nX]:HasProperty("C1_XITUNIC")
			SetRestFault(400, "Obrigatorio campo item da solicitação de compra (C1_XITUNIC)")
			return .F.
		Else
			cItScUnic := jBody["itens"][nX]["C1_XITUNIC"]
			If Empty(cItScUnic)
				SetRestFault(400, "Item Solicitação de compra UNIC nao pode ser vazio! (C1_XITUNIC)")
				return .F.
			EndIf
		Endif

		// Produto //

		If !jBody["itens"][nX]:HasProperty("C1_PRODUTO")
			SetRestFault(400, "Obrigatorio campo item da solicitação de compra (C1_PRODUTO)")
			return .F.
		Else
			cCodProd := Alltrim(jBody["itens"][nX]["C1_PRODUTO"])

			If Empty(cCodProd)
				SetRestFault(400, "Codigo do Produto nao pode ser vazio! (C1_PRODUTO)")
				return .F.
			Else
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				SB1->(DbGotop())
				If !(SB1->(DbSeek(xFilial("SB1")+PadR(cCodProd, tamsx3('B1_COD') [1]))))
					SetRestFault(400, "Codigo do Produto "+cCodProd+" nao encontrado na base de dados! (C1_PRODUTO)")
					return .F.
				EndIf
			EndIf
		Endif

		// Local //

		If !jBody["itens"][nX]:HasProperty("C1_LOCAL")
			SetRestFault(400, "Obrigatorio campo local (C1_LOCAL)")
			return .F.
		Else
			cLocal := Alltrim(jBody["itens"][nX]["C1_LOCAL"])

			If Empty(cLocal)
				SetRestFault(400, "Codigo do Local nao pode ser vazio! (C1_LOCAL)")
				return .F.
			Else
				DbSelectArea("NNR")
				NNR->(DbSetOrder(1))
				NNR->(DbGotop())
				If !(NNR->(DbSeek(xFilial("NNR")+PadR(cLocal, tamsx3('C1_LOCAL') [1]))))
					SetRestFault(400, "Local de estoque "+cLocal+" nao encontrado na base de dados! (C1_LOCAL)")
					return .F.
				EndIf
			EndIf
		Endif

		// Centro de Custo //

		If !jBody["itens"][nX]:HasProperty("C1_CC")
			SetRestFault(400, "Obrigatorio campo Centro de Custo (C1_CC)")
			return .F.
		Else
			cCC := Alltrim(jBody["itens"][nX]["C1_CC"])

			If Empty(cCC)
				SetRestFault(400, "Codigo do Centro de Custo nao pode ser vazio! (C1_CC)")
				return .F.
			Else
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				CTT->(DbGotop())
				If !(CTT->(DbSeek(xFilial("CTT")+PadR(cCC, tamsx3('C1_CC') [1]))))
					SetRestFault(400, "Codigo centro de custo "+cCC+" nao encontrado na base de dados! (C1_CC)")
					return .F.
				EndIf
			EndIf
		Endif

		// Fim Validações //

		aItem:={}
		AAdd(aItem, {"C1_ITEM", StrZero(nX,TamSx3("C1_ITEM")[1]), NIL})
		aCampos := jBody["itens"][nX]:GetNames()
		For nY := 1 To Len(aCampos)
			If aCampos[nY] == "C1_ITEM"
				Loop
			Endif
			If aCampos[nY] == "C1_FORNECE"
				AAdd(aItem,{aCampos[ny], Formata(aCampos[nY], cCodFor), NIL})
			ElseIf aCampos[nY] == "C1_LOJA"
				AAdd(aItem,{aCampos[ny], Formata(aCampos[nY], cCodLoj), NIL})
			Else
				AAdd(aItem,{aCampos[ny], Formata(aCampos[nY], jBody["itens"][nX][aCampos[nY]]), NIL})
			EndIf
		Next nY
		AAdd(aItens, aItem)
	Next nX

	MSExecAuto({|x,y,z| Mata110(x,y,z)},aCab,aItens, 3)

	If lMsErroAuto
		cRet := ""
		aLogAuto := GetAutoGRLog()
		For nLog := 1 To Len(aLogAuto)
			cRet += aLogAuto[nLog] + CRLF
		Next
		SetRestFault(400, ENCODEUTF8(cRet))
		Return .F.
	Else
		jData["numero"] := cCod
		ConfirmSX8()
		Self:SetContentType("application/json")
		Self:SetResponse(FwJsonSerialize(jData))
	EndIf

	SA2->(DbCloseArea())
	SB1->(DbCloseArea())
	NNR->(DbCloseArea())
	CTT->(DbCloseArea())

Return lRet

Static Function ValidaCampo(cCampo, xValor)
	Local lRet := .T.
	Local cTipo := FWSX3Util():GetFieldType(cCampo)

	If cTipo == "N"
		If  !ValType(xValor) == "N"
			lRet := .F.
		Endif
	Elseif cTipo == "C" .or. cTipo == "M"
		If !ValType(xValor) == "C"
			lRet := .F.
		endif
	Elseif cTipo == "D"
		If !ValType(xValor) == "C"
			lRet := .F.
		endif
	elseif cTipo == "L"
		if ValType(xValor) == "L"
			lRet := .F.
		endif
	Endif

Return lRet

Static Function Formata(cCampo, xValor)
	Local xRet
	Local cTipo := FWSX3Util():GetFieldType(cCampo)

	If cTipo == "N"
		If  ValType(xValor) == "N"
			xRet := xValor
		Elseif ValType(xValor) == "C"
			xRet := Val(xValor)
		else
			xRet := 0
		Endif
	Elseif cTipo == "C" .or. cTipo == "M"
		If ValType(xValor) == "C"
			xRet := xValor
		else
			xRet := ""
		endif
	Elseif cTipo == "D"
		If ValType(xValor) == "C"
			xRet := cTod(xValor)
		Else
			xRet  := CTOD("//")
		endif
	elseif cTipo == "L"
		if ValType(xValor) == "L"
			xRet := xValor
		else
			xRet := .F.
		endif
	Endif

Return xRet

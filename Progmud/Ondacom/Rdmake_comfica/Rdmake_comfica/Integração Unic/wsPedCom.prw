#include "protheus.ch"
#include "totvs.ch"
#include "restful.ch"
#include "fileio.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


WSRESTFUL WSPEDCOM DESCRIPTION "Pedido de Compra"


	WSDATA empresa  	    AS STRING
	WSDATA filial           AS STRING

	WSDATA token	        AS STRING


	WSMETHOD POST pedidos DESCRIPTION "Insere pedido de compras"  WSSYNTAX "Pedidos" PATH "Pedidos/"

END WSRESTFUL


WSMETHOD POST pedidos WSRECEIVE token, empresa, filial WSSERVICE WSPEDCOM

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
	Private cXTel    := ""
	Private cXEmail  := ""
	Private cXEndEnt := ""
	Private cDescFil := ""
	Private cXVenc1  := CTOD('  /  /   ')
	Private cXVenc2  := CTOD('  /  /   ')
	Private cXVenc3  := CTOD('  /  /   ')
	Private cCgcFor  := ""
	Private cCond    := ""
	Private cNumSc   := ""
	Private cItemSc  := ""
	Private cCodFor  := ""
	Private cCodLoj  := ""
	Private cCodComp := ""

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

	If jBody["cabecalho"]:HasProperty("C7_NUM")
		SetRestFault(400, "Em inclusao nao enviar C7_NUM esse campo sera automaticamente preenchido")
		return .F.
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_COND")
		SetRestFault(400, "Obrigatorio campo condicao de pagamento (C7_COND)")
		return .F.
	Else
		cCond := jBody["cabecalho"]["C7_COND"]
		If Empty(cCond)
			SetRestFault(400, "Condicao de pagamento nao pode ser vazio (C7_COND)")
			return .F.
		EndIf
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_XVENC01")
		SetRestFault(400, "Obrigatorio campo vencimento 1 (C7_XVENC01)")
		return .F.
	Else
		cXVenc1 := jBody["cabecalho"]["C7_XVENC01"]
		If Empty(cXVenc1)
			SetRestFault(400, "Vencimento 1 nao pode ser vazio (C7_XVENC01)")
			return .F.
		EndIf

		cXVenc1 := CTOD(cXVenc1)
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_XTEL")
		SetRestFault(400, "Obrigatorio campo telefone (C7_XTEL)")
		return .F.
	else
		cXTel := jBody["cabecalho"]["C7_XTEL"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_XEMAIL")
		SetRestFault(400, "Obrigatorio campo e-mail (C1_XEMAIL)")
		return .F.
	else
		cXEmail := jBody["cabecalho"]["C7_XEMAIL"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_XENDENT")
		SetRestFault(400, "Obrigatorio campo endereço de entrega (C7_XENDENT)")
		return .F.
	else
		cXEndEnt := jBody["cabecalho"]["C7_XENDENT"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_FILENT")
		SetRestFault(400, "Obrigatorio campo filial de entrega (C7_FILENT)")
		return .F.
	else
		cDescFil := jBody["cabecalho"]["C7_FILENT"]
	Endif

	If !jBody["cabecalho"]:HasProperty("C7_CGCFOR")
		SetRestFault(400, "Obrigatorio campo CNPJ Fornecedor (C7_CGCFOR)")
		return .F.
	else
		cCgcFor := jBody["cabecalho"]["C7_CGCFOR"]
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
				SetRestFault(400, "CNPJ informado nao encontrado na base de dados (C7_CGCFOR)")
				return .F.
			EndIf
		Else
			SetRestFault(400, "CNPJ nao pode ser vazio (C7_CGCFOR)")
			return .F.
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

	//cCod := GetNumSC7()

	cCod := U_CCOMG03()//VLDNUMSC7() // pega a numeração pelo Recno

	For nX := 1 To Len(aCampos)
		cCampo := aCampos[nX]
		If !ValidaCampo(cCampo, jBody["cabecalho"][cCampo])
			SetRestFault(400, "Campo '" + cCampo + "' enviado com tipo de valor errado.")
			return .F.
		Endif
	Next nX

	AAdd(aCab, {"C7_NUM", cCod, Nil})
	//AAdd(aCab,{"C7_USER", "000156", Nil})

	For nX := 1 To Len(aCampos)
		If aCampos[nX] == "C7_CGCFOR"
			Loop
		EndIf

		If aCampos[nX] == "C7_FORNECE"
			aAux := {aCampos[nx], Formata(aCampos[nx], cCodFor), Nil}
		ElseIf aCampos[nX] == "C7_LOJA"
			aAux := {aCampos[nx], Formata(aCampos[nx], cCodLoj), Nil}
		ElseIf aCampos[nX] == "C7_XVENC01"
			aAux := {aCampos[nx], cXVenc1, Nil}
		ElseIf aCampos[nX] == "C7_EMISSAO"
			aAux := {aCampos[nx], dDataBase, Nil}
		Else
			aAux := {aCampos[nx], Formata(aCampos[nx], jBody["cabecalho"][aCampos[nx]]), Nil}
		EndIf
		AAdd(aCab, aAux)
	Next nX


	For nX := 1 To Len(jBody["itens"])

		// Validações dos itens //

		If !jBody["itens"][nX]:HasProperty("C7_PRODUTO")
			SetRestFault(400, "Obrigatorio campo codigo produto (C7_PRODUTO)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_QUANT")
			SetRestFault(400, "Obrigatorio campo quantidade (C7_QUANT)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_PRECO")
			SetRestFault(400, "Obrigatorio campo preco (C7_PRECO)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_XCODCLA")
			SetRestFault(400, "Obrigatorio campo codigo classe (C7_XCODCLA)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_CC")
			SetRestFault(400, "Obrigatorio campo codigo centro de custo (C7_CC)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_XCCRATE")
			SetRestFault(400, "Obrigatorio campo codigo centro de custo (C7_XCCRATE)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_ITEMCTA")
			SetRestFault(400, "Obrigatorio campo codigo item contabil (C7_ITEMCTA)")
			return .F.
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_NUMSC")
			SetRestFault(400, "Obrigatorio campo numero da solicitacao de compra (C7_NUMSC)")
			return .F.
		Else
			cNumSc := jBody["itens"][nX]["C7_NUMSC"]
		Endif

		If !jBody["itens"][nX]:HasProperty("C7_ITEMSC")
			SetRestFault(400, "Obrigatorio campo item da solicitacao de compra (C7_ITEMSC)")
			return .F.
		Else
			cItemSc := jBody["itens"][nX]["C7_ITEMSC"]
		Endif

		If !Empty(cNumSc) .and. !Empty(cItemSc)
			DbSelectArea("SC1")
			SC1->(DbSetOrder(1))
			If!(SC1->(DbSeek(xFilial("SC1")+PadR(cNumSc, tamsx3('C7_NUMSC') [1])+PadR(cItemSc, tamsx3('C7_ITEMSC') [1]))))
				SetRestFault(400, "Solicitacao de compra ou item nao encontrada no sistema: " + cNumSc +" - "+ cItemSc + "(C7_NUMSC)")
				return .F.
			Else
				If (SC1->C1_QUJE >= SC1->C1_QUANT)
					SetRestFault(400, "Solicitacao de compra ja atendida: " + cNumSc +" - "+ cItemSc + "(C7_NUMSC)")
					return .F.
				EndIf
			EndIf
		EndIf

		// Fim das validações //

		aItem:={}
		AAdd(aItem, {"C7_ITEM", StrZero(nX,TamSx3("C7_ITEM")[1]), NIL})
		aCampos := jBody["itens"][nX]:GetNames()
		For nY := 1 To Len(aCampos)
			If aCampos[nY] == "C7_ITEM"
				Loop
			Endif
			AAdd(aItem,{aCampos[ny], Formata(aCampos[nY], jBody["itens"][nX][aCampos[nY]]), NIL})
		Next nY
		AAdd(aItens, aItem)
	Next nX

	MSExecAuto({|a,b,c,d,e,f,g,h| MATA120(a,b,c,d,e,f,g,h)},1,aCab,aItens,3,.F.)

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


Static Function VLDNUMSC7()

	Local _cAlias  := GetNextAlias()
	Local _cAliasB := GetNextAlias()
	Local cCodigo := GetNumSC7()
	Local _Qrya := ""
	Local nx := 0
	Local Nxa := 1

	_Qrya := "SELECT TOP 1 C7_NUM "
	_Qrya += "FROM "+RetSqlName("SC7")+" SC7 WHERE SC7.D_E_L_E_T_ <> '*' ORDER BY SC7.R_E_C_N_O_ DESC "

	Iif(Select(_cAlias)>0,(_cAlias)->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_Qrya),_cAlias,.F.,.T.)
	(_cAlias)->(dbGoTop())

	If (_cAlias)->(!EoF())

		cCodigo := StrZero((Val((_cAlias)->C7_NUM) + 1), 6)

		_Qryb := "SELECT TOP 1 C7_NUM "
		_Qryb += "FROM "+RetSqlName("SC7")+" SC7 WHERE SC7.D_E_L_E_T_ <> '*' AND C7_NUM = '"+cCodigo+"' ORDER BY SC7.R_E_C_N_O_ DESC "

		Iif(Select(_cAliasB)>0,(_cAliasB)->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,_Qryb),_cAliasB,.F.,.T.)
		(_cAliasB)->(dbGoTop())

		If (_cAliasB)->(!EoF())

			cCodigo := StrZero((Val((_cAliasB)->C7_NUM) + 1), 6)

		EndIf

	EndIf

Return(cCodigo)

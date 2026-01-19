#Include "Protheus.ch"
#Include "Parmtype.ch"
#Include "FWMVCDEF.CH"
#Include 'RestFul.CH'
#include "Fileio.ch"
#INCLUDE "AP5MAIL.CH"



WSRESTFUL GREEN DESCRIPTION "Serviço REST Green Card"

	WSDATA codigo as string
	WSDATA prefixo as string

	WSMETHOD GET PREPAGO 	DESCRIPTION "Consulta Saldo Titulo PrePago" WSSYNTAX "/prepago" PATH "/prepago"
	WSMETHOD GET POSPAGO 	DESCRIPTION "Consulta Saldo Titulo PosPago" WSSYNTAX "/pospago" PATH "/pospago"
	WSMETHOD GET NOTAFISCAL DESCRIPTION "Consulta Dados Nota Fiscal"    WSSYNTAX "/notafiscal" PATH "/notafiscal"
	WSMETHOD POST VINCULARA DESCRIPTION "Vincula RA ao Pedido Venda"    WSSYNTAX "/vinculara" PATH "/vinculara"
	WSMETHOD GET DATAHORA 	DESCRIPTION "Consulta Data Hora Servidor" WSSYNTAX "/datahora" PATH "/datahora"

	WSMETHOD GET COBSEMCNAB 	DESCRIPTION "Monitor Titulos Cobrança não enviados ao Banco" WSSYNTAX "/cobsemcnab" PATH "/cobsemcnab"

END WSRESTFUL

WSMETHOD GET COBSEMCNAB WSRECEIVE WSSERVICE GREEN
	Local cRetorno := ""
	Local lRetorno := .T.
	Local cErro
	Local aAreaAtu  := GetArea()
	Local cAliasQry := GetNextAlias()
	Local oRetorno  := JsonObject():New()

	//GREENSetDate()
	ddataatual := dtos(msdate())

	BeginSql Alias cAliasQry
        Select *
        From %Table:SE1% SE1
		WHERE D_E_L_E_T_ = ''
		AND E1_SALDO > 0
		AND E1_BAIXA = ''
		AND E1_EMISSAO < %Exp:ddataatual%
		AND E1_PREFIXO IN ('BRD', 'ITA')
		AND E1_NUMBOR = ''
		AND E1_XBOLFTP = ''
		AND E1_XARCNAB = ''
		AND E1_NFELETR <> ''
		ORDER BY E1_FILIAL, E1_VENCREA
	EndSql

		oRetorno["prefixo"]     := ""
		oRetorno["titulo"]      := ""
		oRetorno["emissao"]     := " / / "
		oRetorno["vencicmento"] := " / / "
		oRetorno["codCliente"]  := ""
		oRetorno["codLoja"]     := ""
		oRetorno["valor"]       := 0
		oRetorno["saldo"]       := 0
		oRetorno["baixa"] 		:= " / / "
		oRetorno['filial']  	:= ""
		oRetorno['data']  		:= " / / "

		Do While (cAliasQry)->(!EOF())
			oRetorno["prefixo"]     := TransfDado((cAliasQry)->E1_PREFIXO)
			oRetorno["titulo"]      := TransfDado((cAliasQry)->E1_NUM)
			oRetorno["vencicmento"] := TransfDado((cAliasQry)->E1_VENCTO)
			oRetorno["emissao"]     := TransfDado((cAliasQry)->E1_EMISSAO)
			oRetorno["codCliente"]  := TransfDado((cAliasQry)->E1_CLIENTE)
			oRetorno["codLoja"]     := TransfDado((cAliasQry)->E1_LOJA)
			oRetorno["saldo"]       := TransfDado((cAliasQry)->E1_SALDO)
			oRetorno["valor"]       := TransfDado((cAliasQry)->E1_VALOR)
			oRetorno["baixa"] 		:= TransfDado((cAliasQry)->E1_BAIXA)
			oRetorno['filial']  	:= TransfDado((cAliasQry)->E1_FILIAL)
			oRetorno['data']  		:= MsDate()

			cRetorno+=oRetorno:toJSON()

			(cAliasQry)->(DbSkip())
		EndDo

		//cRetorno:=oRetorno:toJSON()

		cErro:=""
		lRetorno:=.T.

		(cAliasQry)->(DbCloseArea())
		RestArea(aAreaAtu)

	Self:SetContentType("application/json")
	Self:SetResponse(cRetorno)

	FreeObj( oRetorno )

Return(lRetorno)

WSMETHOD GET DATAHORA WSRECEIVE WSSERVICE GREEN
	Local lRetorno := .T.
	Local oJson    := JsonObject():New()


	GREENSetDate()
	oJson["data"]:=MsDate()
	oJson["hora"]:=Time()



	Self:SetContentType("application/json")
	Self:SetResponse(oJson:toJSON())
Return(lRetorno)


WSMETHOD GET PREPAGO WSRECEIVE codigo,prefixo WSSERVICE GREEN
	Local cRetorno
	Local lRetorno
	Local cErro
	Default Self:codigo  := ""
	Default Self:prefixo := ""

	GREENSetDate()
	GetSE1(@cRetorno,@lRetorno,@cErro,Self:codigo,Self:prefixo,"PRE")

	If !lRetorno
		SetRestFault(400,cErro)
	EndIf

	Self:SetContentType("application/json")
	Self:SetResponse(cRetorno)
Return(lRetorno)


WSMETHOD GET POSPAGO WSRECEIVE codigo WSSERVICE GREEN
	Local cRetorno
	Local lRetorno
	Local cErro
	Default Self:codigo := ""

	GREENSetDate()
	GetSE1(@cRetorno,@lRetorno,@cErro,AllTrim(Self:codigo),,"POS" )

	If !lRetorno
		SetRestFault(400,cErro)
	EndIf
	Self:SetContentType("application/json")
	Self:SetResponse(cRetorno)
Return(lRetorno)

WSMETHOD GET NOTAFISCAL WSRECEIVE codigo WSSERVICE GREEN
	Local cRetorno
	Local lRetorno
	Local cErro
	Default Self:codigo := ""

	GREENSetDate()
	GetSF2(@cRetorno,@lRetorno,@cErro,AllTrim(Self:codigo))

	If !lRetorno
		SetRestFault(400,cErro)
	EndIf
	Self:SetContentType("application/json")
	Self:SetResponse(cRetorno)
Return(lRetorno)


WSMETHOD POST VINCULARA WSSERVICE GREEN
	Local oJson     := JsonObject():New()
	Local cReceived := Self:GetContent()
	Local cRetorno
	Local lRetorno
	Local cErro

	GREENSetDate()

	oJson:fromJson(cReceived)
	VinculaRA(@cRetorno,@lRetorno,@cErro,oJson)

	If !lRetorno
		SetRestFault(400,cErro)
	EndIf
	Self:SetContentType("application/json")
	Self:SetResponse(cRetorno)
Return(lRetorno)


Static Function GetSE1(cRetorno,lRetorno,cErro,codigo,cPrefixo,cParam)
	Local aAreaAtu  := GetArea()
	Local cAliasQry := GetNextAlias()
	Local oRetorno  := JsonObject():New()
	Local cFiltro

	If cParam=="POS"
		cFiltro:=" And SE1.E1_PEDIDO='"+codigo+"'"
	Else
		cFiltro:=" And SE1.E1_NUMBCO='"+codigo+"'" //ALTERADO CAMPO E1_XBCPRE POR EMERSON DIA 20/10/22
		cFiltro+=" And SE1.E1_PREFIXO='"+cPrefixo+"'"
	EndIf


	cFiltro:="%"+cFiltro+"%"
	BeginSql Alias cAliasQry
        Select SE1.R_E_C_N_O_ RECSE1
        From %Table:SE1% SE1
        Where SE1.E1_PREFIXO Between ' ' And 'zzzz'
        And SE1.E1_NUM Between ' ' And 'zzzz'
        And SE1.E1_PARCELA Between ' ' And 'zzzz'
        And SE1.E1_CLIENTE Between ' ' And 'zzzz'
        And SE1.E1_LOJA Between ' ' And 'zzzz'
        And SE1.E1_TIPO Between ' ' And 'zzzz'
        And SE1.D_E_L_E_T_=' '
        %Exp:cFiltro%
	EndSql

	oRetorno["prefixo"]     := ""
	oRetorno["titulo"]      := ""
	oRetorno["emissao"]     := " / / "
	oRetorno["vencicmento"] := " / / "
	oRetorno["codCliente"]  := ""
	oRetorno["codLoja"]     := ""
	oRetorno["valor"]       := 0
	oRetorno["saldo"]       := 0
	oRetorno["baixa"] 		:= " / / "

	If (cAliasQry)->RECSE1>0
		Do While (cAliasQry)->(!EOF())
			SE1->(DbGoTo((cAliasQry)->RECSE1))
			oRetorno["prefixo"]     := TransfDado(SE1->E1_PREFIXO)
			oRetorno["titulo"]      := TransfDado(SE1->E1_NUM)
			oRetorno["vencicmento"] := TransfDado(SE1->E1_VENCTO)
			oRetorno["emissao"]     := TransfDado(SE1->E1_EMISSAO)
			oRetorno["codCliente"]  := TransfDado(SE1->E1_CLIENTE)
			oRetorno["codLoja"]     := TransfDado(SE1->E1_LOJA)
			oRetorno["saldo"]       += TransfDado(SE1->E1_SALDO)
			oRetorno["valor"]       += TransfDado(SE1->E1_VALOR)
			if !Empty(SE1->E1_BAIXA)
				oRetorno["baixa"] 		:= TransfDado(SE1->E1_BAIXA)
			EndIf
			(cAliasQry)->(DbSkip())
		EndDo
	EndIf

	oRetorno['empresa'] := cEmpAnt
	oRetorno['filial']  := cFilAnt

	cRetorno:=oRetorno:toJSON()

	cErro:=""
	lRetorno:=.T.

	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAtu)
Return lRetorno



Static Function GetSF2(cRetorno,lRetorno,cErro,codigo)
	Local aAreaAtu  := GetArea()
	Local aAreaSD2  := SD2->(GetArea())
	Local aAreaSF2  := SF2->(GetArea())
	Local oRetorno  := JsonObject():New()
	Local cPedido	:= Padr(codigo,Getsx3Cache("D2_PEDIDO","X3_TAMANHO"))
	Local cAliasQry := GetNextAlias()

	SF2->(DbSetOrder(1))//F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	SD2->(DbSetOrder(8))//D2_FILIAL+D2_PEDIDO+D2_ITEMPV

	oRetorno["pedido"]   := ""
	oRetorno["rps"]      := ""
	oRetorno["dtEmisRps"]  := ""
	oRetorno["hrEmisRps"]  := ""

	oRetorno["nfsEletr"] := ""
	oRetorno["codigo"]   := ""
	oRetorno["dteminfe"]   := ""
	oRetorno["hreminfe"]   := ""

	oRetorno['empresa']  := cEmpAnt
	oRetorno['empresa']  := cFilAnt


	BeginSql Alias cAliasQry
		SELECT SD2.D2_PEDIDO, SF2.F2_DOC, SF2.F2_NFELETR, SF2.F2_CODNFE, SF2.F2_FILIAL,
				SF2.F2_EMISSAO, SF2.F2_HORA, SF2.F2_HORNFE, SF2.F2_EMINFE
		FROM %Table:SD2% SD2
			INNER JOIN %Table:SF2% SF2 	ON 	SF2.F2_DOC = SD2.D2_DOC 
									AND SF2.F2_SERIE = SD2.D2_SERIE
									AND SF2.F2_CLIENT = SD2.D2_CLIENTE
									AND SF2.F2_LOJA = D2_LOJA
									AND SF2.D_E_L_E_T_ = ''
		WHERE SD2.D2_PEDIDO = %Exp:cPedido%
		AND SD2.D_E_L_E_T_ = ''
	EndSql

	If !Empty((cAliasQry)->D2_PEDIDO)
		oRetorno["pedido"]   	:= TransfDado((cAliasQry)->D2_PEDIDO)
		oRetorno["rps"]      	:= TransfDado((cAliasQry)->F2_DOC)
		oRetorno["nfsEletr"] 	:= TransfDado((cAliasQry)->F2_NFELETR)
		oRetorno["codigo"]   	:= TransfDado((cAliasQry)->F2_CODNFE)
		oRetorno["dtEmisRps"]  	:= TransfDado((cAliasQry)->F2_EMISSAO)
		oRetorno["hrEmisRps"]  	:= TransfDado((cAliasQry)->F2_HORA)
		oRetorno["dteminfe"]   	:= TransfDado((cAliasQry)->F2_EMINFE)
		oRetorno["hreminfe"]   	:= TransfDado((cAliasQry)->F2_HORNFE)
		oRetorno['empresa']  	:= cEmpAnt
		oRetorno['filial']   	:= TransfDado((cAliasQry)->F2_FILIAL) //cFilAnt

	EndIf

	cRetorno:=oRetorno:toJSON()

	cErro:=""
	lRetorno:=.T.


	RestArea(aAreaSD2)
	RestArea(aAreaSF2)
	RestArea(aAreaAtu)
Return lRetorno



Static Function TransfDado(xDado,cTipo,lEncode)
	Local xRetorno:=xDado
	Default cTipo:=ValType(xDado)
	Default lEncode:=.F.

	If cTipo=="D" .And.ValType(xDado)<>"D"
		xRetorno:=Ctod(xDado)
	ElseIf cTipo=="C"
		If lEncode
			xRetorno:=EncodeUtf8(AllTrim(xDado))
			// xRetorno:=FwNoAccent(AllTrim(xDado))
		Else
			xRetorno:=DecodeUtf8(AllTrim((xDado)), "cp1252")
		EndIf
	ElseIf 	cTipo=="Date"
		xRetorno:=DToC(xDado)
		// xRetorno:=Stuff(xDado,5,0,"-")
		// xRetorno:=Stuff(xRetorno,8,0,"-")

	EndIf
Return xRetorno


Static Function GREENSetDate()
	SET DATE BRITISH
	SET CENTURY ON
	SET EPOCH TO 1950
Return


Static Function xCharEsp(cTexto)

	Local cNovoTxt := ""

	Local nI   := 0

	Local aChrs  := {;
		{"á", "a"}	, {"é", "e"}	, {"í", "i"}	, {"ó", "o"}	, {"ú", "u"},;
		{"â", "a"}	, {"ê", "e"}	, {"î", "i"}	, {"ô", "o"}	, {"û", "u"},;
		{"Á", "A'"}	, {"É", "E'"}	, {"Í", "I'"}	, {"Ó", "O'"}	, {"Ú", "U"},;
		{"Â", "A"}	, {"Ê", "E"}	, {"Î", "I"}	, {"Ô", "O"}	, {"Û", "U"},;
		{"à", "a"}	, {"è", "e"}	, {"ì", "i"}	, {"ò", "o"}	, {"ù", "u"},;
		{"À", "A"}	, {"È", "E"}	, {"Ì", "I"}	, {"Ò", "O"}	, {"Ù", "U"},;
		{"ã", "a"}	, {"Ã", "A"}	, {"õ", "o"}	, {"Õ", "O"}	, {"ñ", "n"} ,;
		{"Ñ", "N"}	, {"ç", "c'"}	, {"Ç", "C'"} }

	Default cTexto	:= ""

	cNovoTxt := Upper(FwCutOff(cTexto,.T.))

	For nI := 1 To Len(cTexto)
		nPosChar := aGREENn(aChrs, {|x| x[1] == Substr(cTexto, nI, 1)})
		If nPosChar > 0
			cNovoTxt := StrTran(cNovoTxt, aChrs[nPosChar][1], aChrs[nPosChar][2])
		EndIf
	Next

	If cNovoTxt <> cTexto
		cTexto := cNovoTxt
	EndIf
	cTexto:=W001ESP((cTexto))
Return cTexto

Static Function W001ESP(cTexto)
	cTexto:=Upper(cTexto)
	cTexto:=StrTran(cTexto,'A~£','A')
	cTexto:=StrTran(cTexto,'A£','A')
	cTexto:=StrTran(cTexto,'Ã','A')
	cTexto:=StrTran(cTexto,'A~¡','A')
	cTexto:=StrTran(cTexto,'A~§','C')
	cTexto:=StrTran(cTexto,'A~ª','E')
	cTexto:=StrTran(cTexto,'A~©','E')
	cTexto:=StrTran(cTexto,'Aº','U')
	cTexto:=StrTran(cTexto,'Aµ','O')
	cTexto:=StrTran(cTexto,'A´','O')
	cTexto:=StrTran(cTexto,'oÌ‚','O')
Return cTexto


Static Function AdicionarItem( oJson )
	AAdd(oJson,JsonObject():New())
Return Len(oJson)


// User Function xTest()
// 	Local cRetorno
// 	Local lRetorno
// 	Local cErro
// 	RpcSetEnv("01","01")
// 	VinculaRA(@cRetorno,@lRetorno,@cErro)
// Return

Static Function VinculaRA(cRetorno,lRetorno,cErro,oJson)
	Local aAreaAtu   := GetArea()
	Local aAreaSC5   := SC5->(GetArea())
	Local aAreaSC6   := SC6->(GetArea())
	Local aAreaSE1   := SE1->(GetArea())
	Local nOpcAuto   := 4
	Local xAutoCab   := {}
	Local xAutoItens := {}
	Local aAdtPC     := {}
	Local cFilSC5    := xFilial("SC5")
	Local cFilSC6    := xFilial("SC6")
	Local oRetorno   := JsonObject():New()
	Local aLinha
	Local cChave

	cPedido  := oJson["pedido"]
	cErro    := ""
	cRetorno := ""


	Default cPedido:=""

	SC5->(DbSetOrder(01))
	SC6->(DbSetOrder(01))
	SE1->(DbSetOrder(16))

	If !Empty(cPedido) .And. SC5->(DbSeek( cFilSC5+cPedido ))
		If !Empty(SC5->C5_XBCPRE) .And. BuscaSE1(SC5->C5_XBCPRE)

			aadd(xAutoCab, {"C5_NUM"    , SC5->C5_NUM    , Nil})
			aadd(xAutoCab, {"C5_TIPO"   , SC5->C5_TIPO   , Nil})
			aadd(xAutoCab, {"C5_CLIENTE", SC5->C5_CLIENTE, Nil})
			aadd(xAutoCab, {"C5_LOJACLI", SC5->C5_LOJACLI, Nil})
			aadd(xAutoCab, {"C5_LOJAENT", SC5->C5_LOJAENT, Nil})
			aadd(xAutoCab, {"C5_CONDPAG", SC5->C5_CONDPAG, Nil})

			cChave:=cFilSC6+SC5->C5_NUM
			SC6->(DbSeek(cChave ))
			Do While SC6->(!Eof() ) .And. SC6->(C6_FILIAL+C6_NUM)==cChave
				aLinha := {}
				aadd(aLinha, {"LINPOS"    , "C6_ITEM"      , SC6->C6_ITEM})
				aadd(aLinha, {"AUTDELETA" , "N"            , Nil})
				aadd(aLinha, {"C6_PRODUTO", SC6->C6_PRODUTO, Nil})
				aadd(aLinha, {"C6_QTDVEN" , SC6->C6_QTDVEN , Nil})
				aadd(aLinha, {"C6_PRCVEN" , SC6->C6_PRCVEN , Nil})
				aadd(aLinha, {"C6_PRUNIT" , SC6->C6_PRUNIT , Nil})
				aadd(aLinha, {"C6_VALOR"  , SC6->C6_VALOR  , Nil})
				aadd(aLinha, {"C6_TES"    , SC6->C6_TES    , Nil})
				aadd(aLinha, {"C6_QTDLIB" , SC6->C6_QTDLIB , Nil})
				aAdd(xAutoItens,aLinha)
				SC6->(DbSkip())
			EndDo


			aLinha := {}
			aadd(aLinha, {"FIE_FILIAL", SE1->E1_FILIAL , Nil})
			aadd(aLinha, {"FIE_CART"  , "R"            , Nil})
			aadd(aLinha, {"FIE_VALOR" , SE1->E1_VALOR  , Nil})
			aadd(aLinha, {"FIE_PREFIX", SE1->E1_PREFIXO, Nil})
			aadd(aLinha, {"FIE_NUM"   , SE1->E1_NUM    , Nil})
			aadd(aLinha, {"FIE_PARCEL", SE1->E1_PARCELA, Nil})
			aadd(aLinha, {"FIE_TIPO"  , SE1->E1_TIPO   , Nil})
			aadd(aLinha, {"FIE_CLIENT", SE1->E1_CLIENTE, Nil})
			aadd(aLinha, {"FIE_LOJA"  , SE1->E1_LOJA   , Nil})
			aadd(aLinha, {"FIE_SALDO" , SE1->E1_SALDO  , Nil})
			aAdd(aAdtPC,aLinha)

			cErro:=""
			lMsErroAuto := .F.
			MATA410(xAutoCab,xAutoItens,nOpcAuto,/*lSimulacao*/,/*cRotina*/,/*cCodCli*/,/*cLoja*/,/*xRatCTBPC*/,aAdtPC,/*xParamAuto*/,/*lSigaDPR*/,/*cFilDef*/,/*aAddFil*/,/*cVDefault*/,/*XAposEsp*/)
			oRetorno["vinculado"]:=!lMsErroAuto

			If lMsErroAuto
				oRetorno["mensagem"]:="Erro ao vincular RA."
				cErro:=MemoRead(NomeAutoLog())
			Else
				oRetorno["mensagem"]:="RA vinculado com sucesso."
			EndIf
		Else
			oRetorno["vinculado"]:=.F.
			oRetorno["mensagem"]:="Titulo RA nao encontrado."
		EndIf
	Else
		oRetorno["vinculado"]:=.F.
		oRetorno["mensagem"]:="Pedido nao encontrado."
	EndIf

	cRetorno:=oRetorno:toJSON()
	lRetorno:=.T.

	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaSE1)
	RestArea(aAreaAtu)
Return


Static Function BuscaSE1(cId)
	Local aAreaAtu  := GetArea()
	Local cAliasQry := GetNextAlias()
	Local lFound:=.F.

	BeginSql Alias cAliasQry
        Select SE1.R_E_C_N_O_ RECSE1
        From %Table:SE1% SE1
        Where SE1.E1_FILIAL=%xFilial:SE1%
        And SE1.E1_PREFIXO Between ' ' And 'zzzz'
        And SE1.E1_NUM Between ' ' And 'zzzz'
        And SE1.E1_PARCELA Between ' ' And 'zzzz'
        And SE1.E1_CLIENTE =%Exp:SC5->C5_CLIENTE%
        And SE1.E1_LOJA=%Exp:SC5->C5_LOJACLI%
        And SE1.E1_TIPO Between ' ' And 'zzzz'
		And SE1.E1_XBCPRE=%Exp:cId%
        And SE1.D_E_L_E_T_=' '
	EndSql

	lFound:=(cAliasQry)->RECSE1>0

	If lFound
		SE1->(DbGoTo((cAliasQry)->RECSE1 ))
	Endif




	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAtu)
Return lFound

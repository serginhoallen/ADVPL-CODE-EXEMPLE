#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include 'TbiConn.ch'

User Function GRPDF()

	Local oPrinter
	Local oFont1, oFont2
	Local cQuery    := ""
	Local cXfilial    := ""
	Local cPedido    := ""
	Local cAliasPC  := GetNextAlias()
	Local nLinha    := 0
	Local nTotalPed := 0
	Local cPathRet  := ""
	Local aTable    := {"SC7",""}

	RpcSetEnv("99","01",,,,,)

	cXfilial := "01"

	cPedido := "000001"

	static cPcFile     := "PC_" + AllTrim(cPedido) + "_" + StrTran(Time(), ":", "") + ".pdf"

	cQuery := "SELECT C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_QUANT, C7_PRECO, C7_TOTAL, A2_NOME, A2_CGC "
	cQuery += "FROM " + RetSqlName("SC7") + " SC7 "
	cQuery += "INNER JOIN " + RetSqlName("SA2") + " SA2 ON "
	cQuery += "       A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA AND SA2.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE C7_FILIAL = '" + cXfilial + "' AND C7_NUM = '" + cPedido + "' AND SC7.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY C7_ITEM "

	MPSysOpenQuery(cQuery, cAliasPC)
	If (cAliasPC)->(EoF())
		(cAliasPC)->(DbCloseArea())
		Return ""
	EndIf

	oPrinter := FWMsPrinter():New(cPCFile, 6, .F., "", .T., , , , , , .F.)
	oPrinter:SetResolution(72)
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize(9)

	oFont1 := TFont():New("Arial",, -12, .T.)
	oFont2 := TFont():New("Arial",, -10, .F.)

	oPrinter:StartPage()

	oPrinter:Say(050, 050, "PEDIDO DE COMPRAS: " + cPedido, oFont1)
	oPrinter:Say(070, 050, "FORNECEDOR: " + alltrim((cAliasPC)->A2_NOME) + " (" + (cAliasPC)->A2_CGC + ")", oFont1)
	oPrinter:Say(090, 050, Replicate("-", 120), oFont2)
	oPrinter:Say(110, 050, "ITEM", oFont2)
	oPrinter:Say(110, 100, "PRODUTO", oFont2)
	oPrinter:Say(110, 100, "VALOR", oFont2)

	nLinha := 120
	While !(cAliasPC)->(EoF())
		oPrinter:Say(nLinha, 050, (cAliasPC)->C7_ITEM, oFont2)
		oPrinter:Say(nLinha, 100, alltrim(SubStr((cAliasPC)->C7_PRODUTO,1,10)) + " - " + SubStr((cAliasPC)->C7_DESCRI,1,30), oFont2)
		oPrinter:Say(nLinha, 400, Transform((cAliasPC)->C7_TOTAL, "@E 9,999,999.99"), oFont2)
		nTotalPed += (cAliasPC)->C7_TOTAL
		nLinha += 15

		If nLinha > 750
			oPrinter:EndPage()
			oPrinter:StartPage()
			nLinha := 50
		EndIf
		(cAliasPC)->(DbSkip())
	EndDo

	nLinha += 20
	oPrinter:Say(nLinha, 050, Replicate("-", 120), oFont2)
	oPrinter:Say(nLinha+20, 300, "TOTAL DO PEDIDO: " + Transform(nTotalPed, "@E 9,999,999.99"), oFont1)

	oPrinter:EndPage()
	oPrinter:lViewPDF := .T.
	oPrinter:Print()

	cPathRet := oPrinter:cPathPDF+cPCFile
	(cAliasPC)->(DbCloseArea())

Return cPathRet

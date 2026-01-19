#include 'protheus.ch'
#include 'parmtype.ch'

//20181018 - WorkFlow que será enviado para o Faturamento com a relação de produtos com bloqueio de estoque na importação
user function DWWFAT01(_aBlqEst)
	
	Private aBloqEst := aClone(_aBlqEst)
	
	If !Empty(aBloqEst)
		EnvMail()
	EndIf

return

Static Function EnvMail()

	/*
	SELECT C5_NUM, C5_CLIENTE, C5_NOMCLI, C5_VEND1, C6_PRODUTO, C6_DESCRI, C6_QTDVEN
	FROM SC5010 SC5 LEFT JOIN SC6010 SC6 ON C6_FILIAL = C5_FILIAL
										AND C6_NUM = C5_NUM
					LEFT JOIN SC9010 SC9 ON C9_FILIAL = C5_FILIAL 
										AND C9_PEDIDO = C5_NUM
										AND C9_CLIENTE = C5_CLIENTE
										AND C9_LOJA = C5_LOJACLI
										AND C9_PRODUTO = C6_PRODUTO
	WHERE SC5.D_E_L_E_T_ = '' AND SC9.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = ''
	  AND C5_NUM IN ('99ACYQ')
	  AND C9_BLEST <> '' 
	ORDER BY C5_NUM  */

	cAliasTMP := GetNextAlias() 
	
	cQuery := " SELECT C5_NUM, C5_CLIENTE, C5_NOMCLI,  C5_VEND1, C6_PRODUTO, C6_DESCRI, C6_QTDVEN "
	cQuery += " FROM " + RetSQLTab("SC5") + " LEFT JOIN " + RetSQLTab("SC6") + " ON C6_FILIAL = C5_FILIAL "
	cQuery += " 									AND C6_NUM = C5_NUM "	
	cQuery += " 							   LEFT JOIN " + RetSQLTab("SC9") + " ON C9_FILIAL = C5_FILIAL " 
	cQuery += " 									AND C9_PEDIDO = C5_NUM "
	cQuery += " 									AND C9_CLIENTE = C5_CLIENTE "
	cQuery += " 									AND C9_LOJA = C5_LOJACLI "
	cQuery += " 									AND C9_PRODUTO = C6_PRODUTO "
	cQuery += " WHERE SC5.D_E_L_E_T_ = '' AND SC9.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = '' "
	cQuery += "   AND C5_NUM IN ("
	For i:=1 to len(aBloqEst)		
		cQuery	+= "'"+ AllTrim(aBloqEst[i]) + "'"
		If i < len(aBloqEst)
			cQuery	+= ", "
		EndIf
	Next i	
	cQuery += ") "	
	cQuery += "   AND C9_BLEST <> '' "
	cQuery += " ORDER BY C5_NUM "
	
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .F., .T.)
	Dbselectarea(cAliasTMP)
	DbGoTop()

	oProcess := Nil
	oProcess := TWFProcess():New( "PEDIDOS", "PEDIDOS COM BLOQUEIO DE ESTOQUE" )
	oProcess:NewTask("Pedidos", "\workflow\fontes\PedBloqEstDiwi.html")
	oProcess:cSubject := "Pedidos com Bloqueio de Estoque"
	
	oHtml :=oProcess:oHTML
	
	oHtml:ValByName( "xrota", Alltrim((cAliasTMP)->C5_VEND1))

	//Loop para mandar para o setor financeiro com um extrato de títulos a vencer
	Do While (cAliasTMP)->(!Eof())

		AAdd( (oHtml:ValByName( "p.codcli"    )), Alltrim((cAliasTMP)->C5_CLIENTE) )
		AAdd( (oHtml:ValByName( "p.nomecli"   )), Alltrim((cAliasTMP)->C5_NOMCLI) )
		AAdd( (oHtml:ValByName( "p.pedido"    )), Alltrim((cAliasTMP)->C5_NUM)  )
		AAdd( (oHtml:ValByName( "p.codprod"   )), Alltrim((cAliasTMP)->C6_PRODUTO) )
		AAdd( (oHtml:ValByName( "p.descricao" )), Alltrim((cAliasTMP)->C6_DESCRI) )
		AAdd( (oHtml:ValByName( "p.qtde"	  )), Transform((cAliasTMP)->(C6_QTDVEN),PesqPict("SC6","C6_QTDVEN")))

		(cAliasTMP)->(DbSkip())
	End Do

	//Envia para o financeiro o extrato
	oProcess:cFromName:= "Diwibom - Pedidos"
	//oProcess:cFromAddr:= Alltrim(mv_par07)

	oProcess:cTo      := "faturamento@diwibom.com.br;analista.comercial@diwibom.com.br;ti@diwibom.com.br"


	oProcess:Start()
	oProcess:Free()
	
	DbCloseArea(cAliasTMP)

return
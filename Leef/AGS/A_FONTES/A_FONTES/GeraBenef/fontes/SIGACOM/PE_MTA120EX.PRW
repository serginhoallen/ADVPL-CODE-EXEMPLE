#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE_MTA120EX ºAutor  ³JP Leef Tech      º Data ³  15/07/21   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de Entrada valida EXCLUSAO PEDIDO DE COMPRAS          º±±
±±º          ³Usado para BENEFICIAMENTO                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTA120EX()
	Local aArea     :=GetArea()
	//Local cQuery	:=""
	//Local nParc
	Local lRet   := .T.

	ZC7->(DbSetOrder(3)) //ZC7_FILIAL+ZC7_FORNEC+ZC7_LOJA+ZC7_PEDIDO
	IF ZC7->(dbSeek(xFilial('ZC7')+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM))
		if !Empty(ZC7->ZC7_PEDIDO)
			//executa o update após rodar o GERAPCBN
			cQery := " UPDATE "+RetSqlName('ZC7')+"  "
			cQery += " SET ZC7_PEDIDO = '', "
            cQery += " ZC7_ITEMPC = '', "
			cQery += " ZC7_DATA = '' "
			cQery += "WHERE D_E_L_E_T_ = ' '"
			cQery += "AND ZC7_PEDIDO = '"+SC7->C7_NUM+"' "
			cQery += " AND ZC7_FILIAL = '" + xFilial( 'SC7' ) + "'"
			nStatus:= TCSQLExec(cQery)
			if (nStatus < 0)
				MEMOWRITE("C:\temp\errorzc7upd.txt","TCSQLError() " + TCSQLError())
			endif
			TCSQLExec(cQery)

			Alert("Campo Pedido de Beneficiamento Limpo ZC7, pedido: "+SC7->C7_NUM)

		endif

	endif

RestArea(aArea)

Return(lRet)

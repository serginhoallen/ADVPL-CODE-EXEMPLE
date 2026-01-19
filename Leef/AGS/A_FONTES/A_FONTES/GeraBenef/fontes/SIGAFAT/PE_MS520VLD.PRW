#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE_MS520VLD ºAutor  ³JP Leef Tech      º Data ³  15/07/21   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de Entrada valida EXCLUSAO de Nota de SAIDA           º±±
±±º          ³Usado para atualizar campos da NF con dados do PV           º±±
±±º          ³Usado para atualizar o contas a receber com dados do PV     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MS520VLD()
	Local aArea     :=GetArea()
	//Local cQuery	:=""
	//Local nParc
	Local lValido   := .T.

	//   alert("PE MTAGRSD4 Forn("+cFornG2+") Prd-> "+cProdEmp)
	ZC7->(DbSetOrder(2)) //ZC7_FILIAL+ZC7_FORNEC+ZC7_LOJA+ZC7_SERIE+ZC7_NFS
	IF ZC7->(dbSeek(xFilial('ZC7')+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC))
		SC7->(DbSetOrder(1)) //PEDIDO
		IF SC7->(dbSeek(xFilial('SC7')+ZC7->ZC7_PEDIDO))
			Alert("Existem pedidos de compras para essa nota, pedido: "+ZC7->ZC7_PEDIDO)
			lValido   := .F.

		else

			//if !Empty(ZC7->ZC7_PEDIDO)
			//executa o update após rodar o GERAPCBN
			cQery := " UPDATE "+RetSqlName('ZC7')+"  "
			cQery += " SET ZC7_PEDIDO = '', "
			cQery += " ZC7_ITEMPC = '', "
			cQery += " ZC7_SERIE = '', "
			cQery += " ZC7_NFS = '', "
			cQery += " ZC7_DATA = '' "
			cQery += "WHERE D_E_L_E_T_ = ' '"
			cQery += "AND ZC7_PEDIDO = '"+ZC7->ZC7_PEDIDO+"' "
			cQery += " AND ZC7_FILIAL = '" + xFilial( 'ZC7' ) + "'"
			nStatus:= TCSQLExec(cQery)
			if (nStatus < 0)
				MEMOWRITE("C:\temp\errorzc7upd.txt","TCSQLError() " + TCSQLError())
			endif
			TCSQLExec(cQery)

			Alert("Campos Pedido BN, ItemPC, Nota e serie Limpos na ZC7 referente ao pedido: "+ZC7->ZC7_PEDIDO)
            lValido   := .T.
		endif

	ENDIF

	RestArea(aArea)

Return(lValido)

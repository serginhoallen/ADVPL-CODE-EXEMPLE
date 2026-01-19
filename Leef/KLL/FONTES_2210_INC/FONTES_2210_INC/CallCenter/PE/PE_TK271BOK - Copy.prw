#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TK271BOK
Chamada do Botão Gravar da Toolbar da tela de atendimento do Call Center.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/12/2020
@return logical, .T. permite que seja incluído/alterado o atendimento, .F. não grava nada.
/*/
User Function TK271BOK()

	Local lGrava     := .T.
	Local nReg       := 0
	Local nPItem     := 0
	Local nPOper     := 0
	Local nPProd     := 0
	Local nPPrUnit   := 0
	Local nPPrcTab   := 0
	Local nTotReg    := Len(aCols)
	Local cUsrGrava  := ""
	Local cPrdGen    := SuperGETMV("ES_PRDGETV",,"100")
    Local cConteudo  := M->UA_DTENT
	Local lPergunta  := .T.
	Local lAtualiza  := .T.

	Begin Sequence

		If( INCLUI .Or. ALTERA )

			If( ALTERA .And. !Empty( SUA->UA_APROV ) .And. SUA->UA_APROV <> SUA->UA_OPERADO )

				MsgAlert( "Esse atendimento já foi Aprovado por outro usuário e não pode ser alterado !", "TK271BOK" )
				lGrava := .F.
				Break // Vai para depois do End Sequence
			EndIf

			nPItem     := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_ITEM" })
			nPProd     := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_PRODUTO" })
			nPOper     := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_OPER" })
			nPPrUnit   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_VRUNIT" })
			nPPrcTab   := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_PRCTAB" })
			nPosEntreg := Ascan(aHeader,{|x| x[2] == "UB_DTENTRE"})

			For nReg := 1 To nTotReg
				If !Empty( aCols[ nReg, nPosEntreg ] )
					If lPergunta
						lAtualiza := MsgYesNo( "O campo da Data de Entrega dos itens já estão preenchidos, deseja substituir o conteúdo pelo digitado ?", "Preenchimento Automático" )
						lPergunta := .F.
					EndIf
				EndIf

				If lAtualiza
					aCols[ nReg, nPosEntreg ] := cConteudo
					GdFieldPut( "UB_DTENTRE", cConteudo, nReg )
				Else
					Exit
				EndIf

				// Faturamento não pode ter Produto Genérico
				If ( M->UA_OPER == "1" .And. cPrdGen == AllTrim(aCols[ nReg, nPProd ]) .And. !aCols[nReg, Len(aCols[nReg])] )

					MsgAlert( "O item " + aCols[ nReg, nPItem ] + " é um Produto Genérico e por isso não poderá gravar o atendimento !" )
					lGrava := .F.
					Break // Vai para depois do End Sequence
				EndIF

				// Jorge Alberto - Solutio - 02/06/2021 - Incluída validação sobre o preço ser igual ao valor da Tabela de Preço.
				If( aCols[ nReg, nPPrUnit ] == aCols[ nReg, nPPrcTab ] .And. !Empty( M->UA_TABELA ) )

					M->UB_OPERAC := ""
					aCols[ nReg, nPOper ] := ""

					MsgAlert( "O item " + aCols[ nReg, nPItem ] + " está com erro no cálculo do Preço de Venda." + CRLF+CRLF + "Informe uma Operação válida !" )
					lGrava := .F.
					Break // Vai para depois do End Sequence
				EndIf
			Next

			If M->UA_OPER == "1" // Operação 1 é Faturamento e por isso valida se o usuário tem autorização.

				// Busca os usuários que poderão Gravar Atendimento
				cUsrGrava := Upper( SuperGETMV("ES_TMKGRAT",,"ADMIN/ADMINISTRADOR/SOLUTIO.JORGE/SOLUTIO.RENATO") )
				If ! ( Upper( PswChave(RetCodUsr()) ) $ cUsrGrava )

					MsgAlert( "Operador não tem permissão para Aprovar o Atendimento" , "Operador não é Supervisor" )
					lGrava := .F.
					Break // Vai para depois do End Sequence
				EndIf
			EndIf


			// Só tem uma linha e não tem Produto
			If nTotReg == 1 .And. Empty( aCols[ nTotReg, nPProd ] )

				// Atendimento é do Tipo Orçamento e não está deletada
				If M->UA_OPER == "3" .And. !aCols[ nTotReg, Len(aHeader)+1 ]

					// Vamos deletar a linha para não dar problema nas validações padrões
					aCols[ nTotReg, Len(aHeader)+1 ] := .T.

					// Faturamento ou Orçamento e não está deletada
				ElseIf M->UA_OPER <> "3" .And. aCols[ nTotReg, Len(aHeader)+1 ]

					// Vamos habilitar a linha para digitação pelo usuário
					aCols[ nTotReg, Len(aHeader)+1 ] := .F.

				EndIf
				Eval(bListRefresh)
			EndIf
		EndIf

	End Sequence

Return( lGrava )


/*/{Protheus.doc} ValPrdGen
Função que é chamada pela validação do campo UA_OPER, sendo que valida se o Atendimento é Faturamento e se existe alum 
Produto Genérico, sendo que nesse caso não permite a alteração.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 07/01/2021
@return logical, Permite ou não a alteração da opção do campo de Operação.
/*/
User Function ValPrdGen()

	Local lOk := .T.
	Local nReg := 0
	Local nPItem := 0
	Local nPProd := 0
	Local nTotReg := Len(aCols)
	Local cPrdGen := SuperGETMV("ES_PRDGETV",,"100")

	If M->UA_OPER == "1"

		nPItem := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_ITEM" })
		nPProd := Ascan(aHeader,{|x| AllTrim(x[2]) == "UB_PRODUTO" })

		For nReg := 1 To nTotReg

			If cPrdGen == AllTrim(aCols[ nReg, nPProd ]) .And. !aCols[nReg, Len(aCols[nReg])]
				MsgAlert( "O item " + aCols[ nReg, nPItem ] + " é um Produto Genérico e por isso não poderá gravar o atendimento !" )
				lOk := .F.
			EndIF
		Next

	EndIf

Return( lOk )

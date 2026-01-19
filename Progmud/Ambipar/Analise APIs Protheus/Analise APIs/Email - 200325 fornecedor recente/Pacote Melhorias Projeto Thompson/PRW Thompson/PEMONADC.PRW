#Include "Protheus.ch"
#Include "Topconn.ch"

/*
* Funcao			: PEMONADC 
* Autor				: Marcos Bortoluci
* Data				: 04/12/2019
* Descrição			: Ponto de Entrada que permite adição de campos no grid da Importação da NF-e na tela de geração da pré-nota no Monitor de NF. 
* Observacoes		: 
*/
user function PEMONADC(lDados,cTpEnt,oEmitente,oDestino,oIdent,oDet,oChNFe,nI)
	Local aCampos	:= {}
	Local aAreaSB1 := {}
	Local cD1_CONTA := CriaVar("D1_CONTA",.F.)
		
	Default lDados := .F.

	If lDados
		
		aAreaSB1 := SB1->(GetArea())

		If !Empty(aCols[Len(aCols),GdFieldPos("A5_PRODUTO")])
			SB1->(dbSetOrder(1))
			If SB1->(dbSeek(xFilial("SB1")+aCols[Len(aCols),GdFieldPos("A5_PRODUTO")])) .AND. !Empty(SB1->B1_CONTA)
				cD1_CONTA := SB1->B1_CONTA
			EndIf
		EndIf

		RestArea(aAreaSB1)

	EndIf

	If Len(aCampos) == 0
		If cTpEnt $ "C"
			aAdd(aCampos, { "D1_CONTA", cD1_CONTA } )
			aAdd(aCampos, { "D1_CC", "" } )
			aAdd(aCampos, { "D1_ITEMCTA", "" } )
			aAdd(aCampos, { "D1_CLVL", "" } )

			aAdd(aCampos, { "D1_NFORI", "" } )
			aAdd(aCampos, { "D1_SERIORI", "" } )
			aAdd(aCampos, { "D1_ITEMORI", "" } )
			aAdd(aCampos, { "D1_IDENTB6", "" } )
		EndIf
	EndIf

Return(aCampos)

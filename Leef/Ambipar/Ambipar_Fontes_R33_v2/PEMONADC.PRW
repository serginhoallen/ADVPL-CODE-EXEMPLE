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

	Default lDados := .F.

	If Len(aCampos) == 0
		If cTpEnt $ "C"
			aAdd(aCampos, { "D1_NFORI", "" } )
			aAdd(aCampos, { "D1_SERIORI", "" } )
			aAdd(aCampos, { "D1_ITEMORI", "" } )
			aAdd(aCampos, { "D1_IDENTB6", "" } )
		EndIf
	EndIf
Return(aCampos)
#Include "Rwmake.ch"
#Include "Protheus.ch"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : CCOMG04 - ValidaÁ„o bloqueio de campo
<Data>		 : 23/01/2025
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : ONDACOM
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function CCOMG04()

	Local _lValid := .T.

	If FwisInCallStack("FINA666")

		If Empty(RD0->RD0_APROPC) .or. Empty(RD0->RD0_FORNEC)
			MsgAlert("CÛdigo do Fornecedor ou CÛdigo Aprovador em branco! Favor solicitar ajuste ao financeiro.")
			_lValid := .F.
		EndIf

		If cFilAnt <> "01"
			MsgAlert("Favor inserir a solicitaÁ„o de viagem na Filial 01 - Matriz")
			_lValid := .F.
		EndIf

	ElseIf FwisInCallStack("FINA677")

        RD0->(DbSeek(xFilial("RD0")+M->FLF_PARTIC))

        If Empty(RD0->RD0_APROPC) .or. Empty(RD0->RD0_FORNEC)
			MsgAlert("CÛdigo do Fornecedor ou CÛdigo Aprovador em branco! Favor solicitar ajuste ao financeiro.")
			_lValid := .F.
		EndIf

		If cFilAnt <> "01"
			MsgAlert("Favor inserir a solicitaÁ„o de viagem na Filial 01 - Matriz")
			_lValid := .F.
		EndIf

	EndIf

Return(_lValid)

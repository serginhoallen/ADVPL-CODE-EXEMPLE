#include 'totvs.ch'

/*/{Protheus.doc} FB001ATF
Tela modelo2 para cadastro da tabela SZE - Inclusao dos itens medição de KM e Pesagem.
@author Bruno Silva - TRS
@since 22/08/2016
@version 1.0
@Table SZE, SZF 
/*/
User Function FB001ATF()
	Local cTitulo := "Amarração Rota / Contrato"
	Local cFunExc := "U_001ATFVLD(3)"
	Local cFunAlt := "U_001ATFVLD(2)"	
	dbSelectArea("SZE")	
	AxCadastro("SZE", cTitulo, cFunExc, cFunAlt)
Return

// Funcao de valida a exclusao alteração
User Function 001ATFVLD(nOpc)
	Local lValid := .T.
	Local cTit := "Validação Alteração/Exclusão"
		
	dbSelectArea("SZF")
	SZF->(dbSetOrder(1))
	
	// Alteração
	If nOpc == 2 .And. SZF->(dbSeek(xFilial("SZF") + M->ZE_CODROTA ))
		If SZE->ZE_MSBLQL == M->ZE_MSBLQL // .Or. !(SZE->ZE_MSBLQL == "1" .And. M->ZE_MSBLQL == "2") // Realizou bloqueio ou desbloqueio
			MsgAlert("Não é possível alterar esta rota pois ela já foi movimentada. Será possível apenas realizar o bloqueio.",cTit)
			lValid := .F.		
		EndIf						
	EndIf
	
	// Exclusão
	If nOpc == 3 .And.  SZF->(dbSeek(xFilial("SZF") + SZE->ZE_CODROTA ))
		MsgAlert("Não é possível excluir esta rota pois ela já foi movimentada. Será possível apenas realizar o bloqueio.",cTit)
		lValid := .F.
	EndIf		
		
Return lValid
#include 'totvs.ch'

User Function MT100TOK()

	Local lValid := .F.
	//	Alterado por Dario Jr em 18/06/2019
	lMT100TOK := .F.	//	Executa o P.E. apenas uma vez
	
	If	Empty(M->F1_CODNFE)	.AND.	(cEspecie = "RPS"	.OR.	cEspecie = "NFS")
		MsgInfo("ESTA NF É DE SERVIÇO (ESPECIE: " + cEspecie +"), INFORME O CÓDIGO DE VERIFICAÇÃO", "FALTA DADOS DA NOTA FISCAL DE SERVICOS")
		Return .F.
	EndIf
	//	Fim da alteração de 18/06/2019
	// Controla quando a classificação é feita pelo processo padrão (botão "Classificar")
	If IsInCallStack("U_FB104COM") // Fonte de classificação pela rotina de "Recebimento"	
		lValid := .T.
	Else				
		// No processo padrão, preciso confirmar para continuar
		If cCadastro	<>	"Notas Fiscais de Saida"
			lValid := MsgYesNo("Deseja confirmar a Classificação da NF dispensando os processos de Pré-Classificação e Recebimento?")
		Else
			lValid	=	.T.
		EndIf
		/*
		If Empty(SF1->F1_SAGUARD) .Or. SF1->F1_SAGUARD == "0"  // Aguard. Pre-Classificaçao
			MsgAlert("A Classificação deve ser feita através da rotina 'Informar Recebimento'. Clique no botão 'Fechar'.")
		ElseIf SF1->F1_SAGUARD == "1" // Aguard. Recebimento
			MsgAlert("A Classificação deve ser feita através da rotina 'Informar Recebimento'. Clique no botão 'Fechar'.")
		EndIf
		*/
	EndIf

Return lValid
#INCLUDE "protheus.ch"

/* ===============================================================================
Ponto de Entrada:http://tdn.totvs.com/pages/releaseview.action?pageId=6079098
Gerado em        17/04/18 09:31:15
Observações      O ponto de entrada será chamado após o término da gravação de todos os dados e execução de todas as integrações.

=============================================================================== */

User Function GP010FIMPE
	Local aArea := GetArea()
	local lWLAtivo := getmv("MV_XWLATI",,.F.)
	
	if lWLAtivo //Nova integracao WOLI
		if MsgYesNo("Deseja atualizar informações no sistema WOLI?","Integrações WOLI")

			Processa( {|| u_fWLAlunos(2) }, 'Aguarde', "Enviando informações do Funcionario " + AllTrim(SRA->RA_NOME),.T.)

		endif
	endif
	
	if !lWLAtivo //Antiga integracao WOLI
		if MsgYesNo("Deseja atualizar informações no sistema WOLI?","Integrações WOLI")

			Processa( {|| u_WsGpe01C("GPEA010") }, 'Aguarde', "Enviando informações do Funcionario " + AllTrim(SRA->RA_NOME),.T.)

		endif
	endif
	
	RestArea(aArea)
Return NIL
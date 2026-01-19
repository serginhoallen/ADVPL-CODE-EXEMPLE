#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#include "TOTVS.CH"

/*| Descrição : Ponto de entrada que ocorre durante a leitura do arquivo de  |
|           : retorno.                                                     |
|           : O Array passado como parâmetro permitirá que qualquer exceção|
|           : ou necessidade seja tratada através do ponto de entrada.     |
|           : No momento da chamada do ponto de entrada, as tabelas SEE e  |
|           : SA6 estão posicionadas.                                      |*/

//PARAMIXB:
//[01] - Número do Título
//[02] - Data da Baixa
//[03] - Tipo do Título
//[04] - Nosso Número
//[05] - Valor da Despesa
//[06] - Valor do Desconto
//[07] - Valor do Abatimento
//[08] - Valor Recebido
//[09] - Juros
//[10] - Multa
//[11] - Outras Despesas
//[12] - Valor do Crédito
//[13] - Data Crédito
//[14] - Ocorrência
//[15] - Motivo da Baixa
//[16] - Linha Inteira
//[17] - Data de Vencto

User Function F200AVL
	
	lRetorno    := .T.   // não é necessario a validação
	_idCnab := ParamIxb[1][1]
	_codMovRet  := ParamIxb[1][14]
	// verifica se existe linha
	
	If Alltrim(_codMovRet) == "23"
		
		DbSelectArea("SE1")
		DbSetOrder(16) //E1_FILIAL+E1_IDCNAB
		If DbSeek(xFilial("SE1")+_idCnab)// Busca o titulo / IDCNAB: Identificador do arquivo CNAB
			Reclock("SE1",.F.)
			SE1->E1_PROTEST := "S"
			MsUnlock()
		EndIf
		
	EndIf


return lRetorno



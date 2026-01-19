#include 'protheus.ch'
#include 'parmtype.ch'
#include 'totvs.ch'

User Function A460UNIT()
	Local cCod     := ParamIXB[1] //-- Codigo do Produto
	Local cLocOrig := ParamIXB[2] //-- Armazem do Saldo / Movimento
	Local dDataFech := ParamIXB[3] //-- Data de Fechamento
	Local cArqTemp := ParamIXB[4] //-- Nome do Arquivo de Trabalho utilizado no Relatorio
	Local nTotal   := 0
	Local nVlrUnit := 0
	Local nQuant   := 0
	//Comentado em 07.04.2020 -> Claudio Henrique Ferreira
	//-- Ajustes realizados pelo cliente para os campos TOTAL, VALOR_UNIT e QUANTIDADE, que serão utilizado na composição do relatorio.
	//TOTAL := nTotal
	//VALOR_UNIT  :=  nVlrUnit 
	//QUANTIDADE  := nQuant
Return Nil
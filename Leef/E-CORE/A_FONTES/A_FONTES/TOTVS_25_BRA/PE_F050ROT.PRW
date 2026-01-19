#INCLUDE "TOTVS.CH"

// ##################################################################################
// LEEF TECNOLOGIA              		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: F050ROT.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Array                                                               ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 18/05/2020                                                          ##
// Objetivo..: Contas a pagar: Adiciona, em outras Açãos a opção Importar CSV      ##
//           :                                                                     ##
// ##################################################################################

User Function F050ROT()
	Local aBotao := ParamIxb

	aAdd(aBotao, { "Importar CSV", "U_IMPCPG", 0, 3 })

Return aBotao
//{IX} ================================================================================
//{IX} 000018 = User Function MA410MNU()
//{IX} ================================================================================
#INCLUDE "TOTVS.CH"
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: MA410MNU.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Array                                                               ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 10/12/2019                                                          ##
// Objetivo..: Tela Pedido de Venda (MATA410): Adiciona, em outras Açãos a opção   ##
//           : "Imprimir Boleto"                                                   ##
// ##################################################################################
User Function MA410MNU()
   Aadd(aRotina, { "Imprimir Boleto ", "U_SPEEDPV",   0 , 4, 0, NIL } )
Return

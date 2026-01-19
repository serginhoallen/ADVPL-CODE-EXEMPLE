#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'

// ##################################################################################
// LEEF TECNOLOGIA                 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: PE_A093ACOD.PRW                                                     ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 20/05/2020                                                          ##
// Objetivo..: Atribui valor para a verievel publica. Utilizada no PE              ##
//           : MT093G1 (Atualização SG1)                                           ##
// ##################################################################################

User function A093ACOD()
	Public _SG1DEL := .T.
Return PARAMIXB[1]


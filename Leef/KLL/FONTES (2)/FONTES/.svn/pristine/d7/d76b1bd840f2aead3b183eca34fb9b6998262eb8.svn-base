#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE "RWMAKE.CH"

// ####################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS LTDA                                             ##
// --------------------------------------------------------------------------------- ##
// Referência: SOLTIMPDAN.PRW                                                        ##
// Parâmetros: Nenhum                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                       ##
// --------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                               ##
// Data......: 13/03/2020                                                            ##
// Objetivo..: Programa que imprime a Danfe Normal ou Dande Sem Valor Fiscal.        ##
// ####################################################################################

User Function SOLTIMPDAN()

	Local   cFil     := cFilAnt
	Private aFilBrw  := {"SF2","F2_FILIAL == '" + cFil + "'.And. F2_SERIE == '1 '"}
	Private _lWaterM := .T.

	SPEDDANFE() // Chama o programa padrão de impressão de DANFE

Return(.T.)

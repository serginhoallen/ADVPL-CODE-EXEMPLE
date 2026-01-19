#INCLUDE "TOTVS.CH"          
#Include 'Protheus.ch'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: FA050GRV.PRW                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 05/08/2021                                                           ##
// Objetivo..: Filtra títulos criados no Contas a Pagar para retirar aprovação      ##
//			   por alçada, deixando somente os títulos E2_TIPO == 'PA'              ##
// 																					##
// ###################################################################################

User Function FA050GRV()

    If AllTrim(SE2->E2_TIPO) <> 'PA'
        RecLock("SE2",.F.)
            SE2->E2_CODAPRO := ''
            SE2->E2_STATLIB := ''
        MsUnlock()
    EndIf 

Return

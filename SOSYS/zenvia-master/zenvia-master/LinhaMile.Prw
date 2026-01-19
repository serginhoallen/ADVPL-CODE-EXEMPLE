#INCLUDE 'PROTHEUS.CH'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: LinhaMile.PRW                                                             ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada  	                    ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   		       	        ##
// Data......: 26/08/2021                                                           ##
// Objetivo..: Ajuste de alinha do arquivo de importação CT2                        ##
// 																					##
// ###################################################################################

User Function LinhaMile(xA)

    If xA == '1'
        xA := '001'
    Else 
        xA := Soma1(GETMV("MV_LINCT2"))
    EndIf 
    
    PUTMV("MV_LINCT2",xA) // Atualiza o MV com a linha atual

Return(xA)

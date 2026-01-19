#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: WS_ReguaCob.PRW                                                           ##
// Tipo......: (X) WS  ( ) Gatilho  ( ) Ponto de Entrada  	                        ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                           ##
// Data......: 09/12/2021                                                           ##
// Objetivo..: Avalia e dispara o processo de bloqueio de clientes devedores.       ##
//             Faz um POST para bloquear contratos baseado em regras Zenvia.        ##
// -------------------------------------------------------------------------------- ## 
// Regras....: # 2 days before bill expires                                         ##
//             # 5 days after bill expired                                          ##
//             # 7 days after bill expired                                          ##
//             # 12 to 18 days after bill expired                                   ##
//             # 3 Meses com duas faturas uma em cada mês - Aviso                   ##
//             # 3 Meses com 3 faturas uma em cada mês - Rescisão                   ##
// -------------------------------------------------------------------------------- ##
// ###################################################################################

WSRESTFUL REGUACOBRANCA DESCRIPTION "Avalia e dispara o processo de bloqueio de clientes devedores."

    WSMETHOD POST DESCRIPTION "Responde um Json com os contratos e faturas de aviso ou rescisão."  WSSYNTAX "/"

END WSRESTFUL

WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE REGUACOBRANCA




Return (lOk)

#INCLUDE 'protheus.ch'
#INCLUDE "TOPCONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: CobrancaCC.PRW                                                            ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                      ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						##
// Data......: 06/01/2022                                                           ##
// Objetivo..: Faz a cobrança em massa de títulos CC em caso de erro no faturamento ##
// 																				    ##
// ###################################################################################

User Function CobrancaCC()

    Local cQuery := '' // Coloque uma query com os títulos do Cartão de Crédito para fazer a cobrança em massa 

    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    IIF( Select('T_CC')  !=0, T_CC->(DbCLoseArea()  ), )
    cQuery := "select * from SE1010 where (	"
    cQuery += "E1_PEDIDO = '456872' or "
    cQuery += "E1_PEDIDO = '456873' or "
    cQuery += "E1_PEDIDO = '456864' or "
    cQuery += "E1_PEDIDO = '456865' or "
    cQuery += "E1_PEDIDO = '456874' or "
    cQuery += "E1_PEDIDO = '456867' or "
    cQuery += "E1_PEDIDO = '456879' or "
    cQuery += "E1_PEDIDO = '456881' or "
    cQuery += "E1_PEDIDO = '456887' or "
    cQuery += "E1_PEDIDO = '456888' or "
    cQuery += "E1_PEDIDO = '456889' or "
    cQuery += "E1_PEDIDO = '456890' or "
    cQuery += "E1_PEDIDO = '456891' or "
    cQuery += "E1_PEDIDO = '456892' or "
    cQuery += "E1_PEDIDO = '456893' or "
    cQuery += "E1_PEDIDO = '456894' or "
    cQuery += "E1_PEDIDO = '456897' or "
    cQuery += "E1_PEDIDO = '456898' or "
    cQuery += "E1_PEDIDO = '456899' or "
    cQuery += "E1_PEDIDO = '456900' or "
    cQuery += "E1_PEDIDO = '456903' or "
    cQuery += "E1_PEDIDO = '456905')"
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_CC", .T., .T. )

    While T_CC->(!eof())
        U_PaypalCC(T_CC->E1_NUM, T_CC->E1_PARCELA, T_CC->E1_PREFIXO, T_CC->E1_TIPO,.T.)
        T_CC->(DbSkip())
    EndDo 
    RpcClearEnv()
Return

#Include 'Protheus.ch'
#include 'parmtype.ch'
#Include "TopConn.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RetApp20.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                   		##
// Data......: 15/10/2020                                                           ##
// Objetivo..: Buscar as despesas que devem ser enviadas e montar um                ##
//             array com as informações necessárias                                 ##
// 																					##
// ###################################################################################

Class RetApp20

    Data aDespesas as Array // Recebe as despesas a serem enviadas 

    METHOD New() CONSTRUCTOR
    Method Buscar()

EndClass

Method New() Class RetApp20
    
    ::aDespesas := {}

Return Self

Method Buscar() Class RetApp20

    Local cBusca := '' // Recebe a query

    IIF( Select('T_RET')  !=0, T_RET->(DbCLoseArea()  ), ) 
	cBusca := "SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_BAIXA, "
    cBusca += "CAST(CAST(E2_IDDESPE    AS VARBINARY(100)) AS VARCHAR(100)) AS E2_IDDESPE "
    cBusca += "FROM " + RetSqlName("SE2") + " SE2 WHERE D_E_L_E_T_ <> '*' AND E2_FILIAL = '" + xFilial("SE2") + "' AND E2_EMISSAO > '20201015' AND "
    cBusca += "E2_TIPO = 'RD' AND E2_BAIXA <> '' AND E2_SALDO = '0' AND E2_ENVAPP = '0'"
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cBusca), "T_RET", .T., .T. )		

    While T_RET->(!eof())
        aadd(::aDespesas,{T_RET->E2_PREFIXO, T_RET->E2_NUM, T_RET->E2_PARCELA, T_RET->E2_TIPO, T_RET->E2_FORNECE, T_RET->E2_LOJA, T_RET->E2_BAIXA, AllTrim(T_RET->E2_IDDESPE)})
        ConOut("1 - RetApp20: Despesa " + AllTrim(T_RET->E2_NUM) + " adicionada")
        T_RET->(dbskip())
    EndDo

    T_RET->(dbCloseArea())
Return(::aDespesas)

#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} KLLNS05
USADO NO NFESEFAZ.PRW PARA BUSCAR OS NUMEROS DE SÉRIE PARA A NOTA FISCAL

@author Rafael Scheibler
@since 22/09/2021
@version P12.1.25
/*/
//-------------------------------------------------------------------
User Function KLLNS05(cPedido,cItem)

Local cRet      := ""
Local cQuery    := ""
Local cAliasZZS := GetNextAlias()

cQuery += "SELECT DISTINCT ZZS_NUM,ZZS_PEDIDO,ZZS_ITEMPV "
cQuery += "FROM "+RetSqlName("ZZS")+" "
cQuery += "WHERE D_E_L_E_T_ <> '*' AND ZZS_FILIAL = '"+xFilial("ZZS")+"' "
cQuery += "AND ZZS_PEDIDO = '"+cPedido+"' "
cQuery += "AND ZZS_ITEMPV = '"+cItem+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasZZS,.F.,.T. )

While (cAliasZZS)->(!eof())
    cRet := ALLTRIM((cAliasZZS)->ZZS_NUM) + ","
    (cAliasZZS)->(dbskip())
EndDo

cRet := SubStr(alltrim(cRet), 1 , len(cRet) -1 )

(cAliasZZS)->(DbCloseArea())

Return cRet

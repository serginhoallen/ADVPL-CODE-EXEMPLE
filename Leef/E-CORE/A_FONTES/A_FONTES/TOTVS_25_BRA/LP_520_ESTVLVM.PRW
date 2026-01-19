#include "protheus.ch"

User Function lp520estvm(cPrefixo,cNumero,cParcela,cTipo,cCliente,cLoja)

Local cQuery    as String
Local cAliasQry as String

Local nValor    as Numeric

cAliasQry := GetNextAlias()
cQuery    := " SELECT SUM(E5_VALOR) VLRTOT FROM " + RetSQLName("SE5")
cQuery    += " WHERE E5_FILIAL = '" + xFilial("SE5")+ "' "
cQuery    += "   AND E5_PREFIXO = '" + cPrefixo + "' "
cQuery    += "   AND E5_NUMERO = '" + cNumero + "' "
cQuery    += "   AND E5_PARCELA = '" + cParcela + "' "
cQuery    += "   AND E5_TIPO = '" + cTipo + "' "
cQuery    += "   AND E5_CLIENTE = '" + cCliente + "' "
cQuery    += "   AND E5_LOJA = '" + cLoja + "' "
cQuery    += "   AND E5_TIPODOC IN ('VM','CM') "
cQuery    += "   AND D_E_L_E_T_ = ' ' "

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

TCSetField(cAliasQry,"VLRTOT","N",18,2)
nValor  := (cAliasQry)->VLRTOT

(cAliasQry)->(DBCloseArea())

Return nValor

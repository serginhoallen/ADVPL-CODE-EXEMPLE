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


User Function lp520es2vm(cPrefixo,cNumero,cParcela,cTipo,cCliente,cLoja)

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
cQuery    += "   AND E5_TIPODOC IN ('VM') "
cQuery    += "   AND D_E_L_E_T_ = ' ' "

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

TCSetField(cAliasQry,"VLRTOT","N",18,2)
nValor  := (cAliasQry)->VLRTOT 

(cAliasQry)->(DBCloseArea())

Return nValor

//Conta Credito de estorno
User Function LP520ECRVM
Local nVlComp := U_lp520es2vm(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA) as Numeric
Local cConta  as String

cConta := Posicione("SA1",1,xFilial("SA1")+ SE1->E1_CLIENTE+SE1->E1_LOJA,"A1_CONTA")

Return if( nVlComp <0 ,if(nVlComp < 0, "30101050101020010","30101050101010007"), cConta)

//Conta Debito de estorno
User Function LP520EDBVM
Local nVlComp := U_lp520es2vm(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA) as Numeric
Local cConta  as String

cConta := Posicione("SA1",1,xFilial("SA1")+ SE1->E1_CLIENTE+SE1->E1_LOJA,"A1_CONTA")

Return if( nVlComp <0,SA1->A1_CONTA, if(nVlComp < 0,"30101050101010007","30101050101020010"))

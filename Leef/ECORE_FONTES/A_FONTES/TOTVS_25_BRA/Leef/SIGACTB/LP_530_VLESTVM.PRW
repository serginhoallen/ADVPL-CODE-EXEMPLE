#include "protheus.ch"

User Function lp530estvm(cPrefixo,cNumero,cParcela,cTipo,cFornece,cLoja)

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
cQuery    += "   AND E5_FORNECE = '" + cFornece + "' "
cQuery    += "   AND E5_LOJA = '" + cLoja + "' "
cQuery    += "   AND E5_TIPODOC IN ('VM','CM') "
cQuery    += "   AND D_E_L_E_T_ = ' ' "
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

TCSetField(cAliasQry,"VLRTOT","N",18,2)
nValor  := (cAliasQry)->VLRTOT 

(cAliasQry)->(DBCloseArea())

Return nValor

//calcula o valor de estorno da VM de competencia 
User Function lp530es2vm(cPrefixo,cNumero,cParcela,cTipo,cFornece,cLoja)

Local cQuery    as String
Local cAliasQry as String

Local nValor    as Numeric
Local aArea     as array 

aArea     := GetArea()
cAliasQry := GetNextAlias()
cQuery    := " SELECT SUM(E5_VALOR) VLRTOT FROM " + RetSQLName("SE5") + " SE5 INNER JOIN " +RetSQLName("SE2") + " SE2 ON (E5_FILIAL=E2_FILIAL AND E5_PREFIXO = E2_PREFIXO "
cQuery    += " AND E5_NUMERO = E2_NUM AND E5_PARCELA = E2_PARCELA AND E5_TIPO = E2_TIPO AND E5_FORNECE = E2_FORNECE AND E5_LOJA = E2_LOJA) "
cQuery    += " WHERE E5_FILIAL = '" + xFilial("SE5")+ "' "
cQuery    += "   AND E5_PREFIXO = '" + cPrefixo + "' "
cQuery    += "   AND E5_NUMERO = '" + cNumero + "' "
cQuery    += "   AND E5_PARCELA = '" + cParcela + "' "
cQuery    += "   AND E5_TIPO = '" + cTipo + "' "
cQuery    += "   AND E5_FORNECE = '" + cFornece + "' "
cQuery    += "   AND E5_LOJA = '" + cLoja + "' "
cQuery    += "   AND E5_TIPODOC IN ('VM') "
cQuery    += "   AND E5_DATA <= E2_DTVARIA "
//cQuery    += "   AND E5_LA =  ' ' "
cQuery    += "   AND SE5.D_E_L_E_T_ = ' ' "
cQuery    += "   AND SE2.D_E_L_E_T_ = ' ' "
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

TCSetField(cAliasQry,"VLRTOT","N",18,2)
nValor  := (cAliasQry)->VLRTOT 

//cSufix := GetNextAlias()
//cArq := "LP530_"+SE5->E5_PREFIXO +SE5->E5_NUMERO+cSufix+".txt"
//MemoWrite(cArq,cQuery)

(cAliasQry)->(DBCloseArea())

RestArea( aArea )
Return nValor

//Conta Credito de estorno
User Function LP530ECRVM
Local nVlComp := U_LP530ES2VM(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA) as Numeric
Return IIF( nVlComp <0, "20101010101010002", iif( nVlComp < 0,"30101050101010007","30101050101020010"))

User Function LP530EDBVM

Local nVlComp := U_LP530ES2VM(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA) AS Numeric
Return IIF(nVlComp<0,iif( nVlComp < 0,"30101050101010007","30101050101020010"), "20101010101010002")

//calcula o valor de estorno da VM de competencia 
User Function l530es2pp(cPrefixo,cNumero,cParcela,cTipo,cFornece,cLoja)

Local cQuery    as String
Local cAliasQry as String

Local nValor    as Numeric
Local aArea     as array 

aArea     := GetArea()
cAliasQry := GetNextAlias()
cQuery    := " SELECT SUM(E5_VLMOED2) VLM2,SUM(E5_VALOR) VLRTOT FROM " + RetSQLName("SE5") + " SE5 INNER JOIN " +RetSQLName("SE2") + " SE2 ON (E5_FILIAL=E2_FILIAL AND E5_PREFIXO = E2_PREFIXO "
cQuery    += " AND E5_NUMERO = E2_NUM AND E5_PARCELA = E2_PARCELA AND E5_TIPO = E2_TIPO AND E5_FORNECE = E2_FORNECE AND E5_LOJA = E2_LOJA) "
cQuery    += " WHERE E5_FILIAL = '" + xFilial("SE5")+ "' "
cQuery    += "   AND E5_PREFIXO = '" + cPrefixo + "' "
cQuery    += "   AND E5_NUMERO = '" + cNumero + "' "
cQuery    += "   AND E5_PARCELA = '" + cParcela + "' "
cQuery    += "   AND E5_TIPO = '" + cTipo + "' "
cQuery    += "   AND E5_FORNECE = '" + cFornece + "' "
cQuery    += "   AND E5_LOJA = '" + cLoja + "' "
cQuery    += "   AND E5_TIPODOC IN ('VM') "
cQuery    += "   AND E5_DATA <= E2_DTVARIA "
//cQuery    += "   AND E5_LA =  ' ' "
cQuery    += "   AND SE5.D_E_L_E_T_ = ' ' "
cQuery    += "   AND SE2.D_E_L_E_T_ = ' ' "
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

TCSetField(cAliasQry,"VLRTOT","N",18,2)
TCSetField(cAliasQry,"VLM2","N",18,2)


nValor  := (SE5->E5_VLMOED2 /SE2->E2_VALOR ) * (cAliasQry)->VLRTOT 

//cSufix := GetNextAlias()
//cArq := "LP530_"+SE5->E5_PREFIXO +SE5->E5_NUMERO+cSufix+".txt"
//MemoWrite(cArq,cQuery)

(cAliasQry)->(DBCloseArea())

RestArea( aArea )
Return nValor

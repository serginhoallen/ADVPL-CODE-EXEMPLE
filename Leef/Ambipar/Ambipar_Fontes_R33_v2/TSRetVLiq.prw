#include "protheus.ch"
#include "topconn.ch" 

// Soma o valor do campo informado em cCpoSoma e retorna o total.      

User Function TSRetVLiq(cCpoSoma, cNumNF, cSerie, cFornecedor, cLoja)
	Local cAliasOld := Alias()
	Local nTotal    := 0
	Local cQuery    := ""
	                              
	Default cCpoSoma    := "E2_VALOR"
	Default cNumNF      := SF1->F1_DOC
	Default cSerie      := SF1->F1_SERIE
	Default cFornecedor := SF1->F1_FORNECE
	Default cLoja       := SF1->F1_LOJA
	
	cQuery := "SELECT SUM(" + cCpoSoma + ") nCpoSoma " + ;
			  "FROM " + RetSqlName("SE2") + " SE2 " + ;                                                                                                               
			  "WHERE SE2.D_E_L_E_T_ <> '*' AND SE2.E2_FILIAL = '" + xFilial("SE2") + "' AND SE2.E2_TIPO = 'NF' AND SE2.E2_NUM = '" + cNumNF + "' AND SE2.E2_PREFIXO = '" + cSerie + "' AND " + ;
					"SE2.E2_FORNECE = '" + cFornecedor + "' AND SE2.E2_LOJA = '" + cLoja + "'"
	
	TCQuery cQuery New Alias "TMPSE2"
	
	nTotal := TMPSE2->nCpoSoma
	
	TMPSE2->(DBCloseArea())
    
	DBSelectArea(cAliasOld)
Return(nTotal)
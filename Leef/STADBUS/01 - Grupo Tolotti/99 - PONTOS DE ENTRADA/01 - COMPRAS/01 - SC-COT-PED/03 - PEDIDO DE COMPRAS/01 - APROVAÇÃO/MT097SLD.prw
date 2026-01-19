#include 'totvs.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT097SLD     º Autor ³ Bruno Silva        º Data ³  01/06/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³// P.E. para manipular o Saldo, a Moeda e a Data pelo Usuario±± 
±±?       	                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ ±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


/*aArray == {nSaldo,nMoeda,dDtSaldo} 
			onde :nSaldo = Valor do Saldo do Aprovador calculado pela função MaSalAlc
			nMoeda = Moeda utilizada no calculo
			dDtSaldo = Data de Referencia utilizada*/

User Function MT097SLD()
					
	Local nSaldoNew   := PARAMIXB[1]
	Local nMoedaNew   := PARAMIXB[2]
	Local dDtSaldoNew := PARAMIXB[3]
	
	Local _aArea  := GetArea()
	
	// Altera o limite do aprovador para o valor documeto, caso ele NAO seja o ultimo aprovador
	// Customizacao de alçadas
	If ! U_LastAprov(SCR->CR_FILIAL,SCR->CR_NUM,SCR->CR_NIVEL ) .And. IsInCallStack("A097Libera")
		nSaldoNew := SCR->CR_TOTAL //999999999
	EndIf
    u_avisaSCS(scr->cr_filial, scr->cr_aprov, date(), nSAldoNew)   // machado 49559 16/12/20
	RestArea(_aArea)
					
Return ( {nSaldoNew,nMoedaNew,dDtSaldoNew } ) 


// -- Retorna se o aprovador e o ultimo
User Function LastAprov(_CRFil, _CRNum, _CRNivel )
	Local lLast := .T.
	Local aRet	
	Local cQry	
	
	cQry := " SELECT CR_NIVEL, CR_APROV, CR_USER "
	cQry += " FROM "+ RetSQLName("SCR") +" SCR "
	cQry += " WHERE D_E_L_E_T_ = '' "
	cQry += " AND CR_FILIAL = '" + _CRFil +"' "
	cQry += " AND CR_TIPO = 'PC' "
	cQry += " AND CR_NUM = '"+ _CRNum +"' "
	cQry += " AND CR_NIVEL > '"+ _CRNivel +"' "
	
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0
		lLast := .F.  
	ENdIf
	
Return lLast 

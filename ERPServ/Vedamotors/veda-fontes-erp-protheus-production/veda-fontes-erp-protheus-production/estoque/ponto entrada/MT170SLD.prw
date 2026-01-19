#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |MT170SLD  º Autor ³ AP6 IDE            º Data ³  17/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT170SLD()
************************
Local nQSaldo:= PARAMIXB[1]
Local cProd := PARAMIXB[2]
Local cLocal:= PARAMIXB[3]
Local nNewSaldo
Local nQtSlPed 	:= 0
Local nQtdBlq	:= 0
Local nSalPed	:= 0
Local nSalNClas	:= 0   /// Saldo de pre-notas não classificadas da filial

Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integração entre filiais está ou não ligada
//Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")

If Funname()$"/MATR440/MATA760/VEDR440/VEDR440A"  /// Relatório Pto de Pedido ou Geração de OP por ponto de pedido
	
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial("SB2")+cProd+cLocal))
		nSalPed:=SB2->B2_QPEDVEN
	    nSalNClas:=SB2->B2_NAOCLAS
	Endif
		
	If mv_par14==1 /// quando parâmetro está como 1 Subtraiu do saldo pedidos de vendas (B2_QPEDVEN)
		nSalPed:=SB2->B2_QPEDVEN
	
		cQuery := "SELECT SUM(C9_QTDLIB) QTDBLQ "
		cQuery += " FROM " + RetSqlName("SC9")
		cQuery += " WHERE C9_FILIAL = '" +xFilial("SC9") + "' "
		cQuery += " AND C9_PRODUTO = '"+cProd+"' "
		cQuery += " AND C9_LOCAL = '"+cLocal+"' "
		cQuery += " AND C9_BLCRED = ' ' "    /// Subtrai apenas pedidosfabricio liberados no credito
		cQuery += " AND C9_BLEST <> ' ' "    /// e bloqueados no estoque
		cQuery += " AND C9_NFISCAL = ' ' "   /// e não faturados
		cQuery += " AND D_E_L_E_T_ <> '*' "
		
		If !Empty(Select("VED"))
			dbSelectArea("VED")
			dbCloseArea()
		endif
	
		TCQuery cQuery NEW ALIAS "VED"
		
		nNewSaldo := nQSaldo + nSalPed - VED->QTDBLQ+nSalNClas
	
		dbSelectArea("VED")
		dbCloseArea()
	
	Endif

Endif

If lIntFil.and.cFilsFabr<>cFilant .and.Funname()$"/VEDR440//VEDR440A/" 

	cQuery:=" SELECT (B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO FROM "+RetSqlTab("SB2")
	cQuery+=" WHERE B2_FILIAL='"+cFilsFabr+"'  AND B2_COD = '"+cProd+"' AND B2_LOCAL='"+cLocal+"' AND "+RetSqlDel("SB2")
	
	If Select("TSB2") <> 0
		TSB2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
	
	If ValType( nNewSaldo ) == "U"
		nNewSaldo	:=nQSaldo+TSB2->TR_SALDO
	Else
		nNewSaldo	+=TSB2->TR_SALDO
	Endif

	TSB2->(dbCloseArea())


Endif

Return nNewSaldo     /// Quando Nil rotina desconsidera customização

 
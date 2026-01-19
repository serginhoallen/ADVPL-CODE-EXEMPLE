#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |M760SLDP  º Autor ³ AP6 IDE            º Data ³  17/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function M760SLDP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cProd := PARAMIXB[1]
Local nQSaldo:= PARAMIXB[2]
Local nNewSaldo := PARAMIXB[2]
Local nQtSlPed := 0
Local nQtdBlq := 0
Local nEmin
Local cFilsFabr:=If(cFilant=="01","03","01")

Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integração entre filiais está ou não ligada
Local cFilsComp	:= SuperGetMV("VD_FILPCPF",.F.,"/01/")

Local lIntEmp	:= SuperGetMV("VD_INTPCPE",.F.,.T.)  /// Define se a integração entre empresas está ou não ligada
Local cEmpsComp	:= SuperGetMV("VD_FILPCPE",.F.,"/01/") /// Empresas origem de integração entre empresas
Local cGrupoSERV:= SuperGetMV("VD_GRPSERV",.F.,"/B.21/") /// Grupos de produtos com influencia na integração entre empresas

SB2->(DBSetOrder(1))

If SB2->(DBSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD))

	If mv_par14==1 /// quando parâmetro está como 1 Subtraiu do saldo pedidos de vendas (B2_QPEDVEN)
		nSalPed:=SB2->B2_QPEDVEN
	
		cQuery := "SELECT SUM(C9_QTDLIB) QTDBLQ "
		cQuery += " FROM " + RetSqlName("SC9")
		cQuery += " WHERE C9_FILIAL = '" +xFilial("SC9") + "' "
		cQuery += " AND C9_PRODUTO = '"+cProd+"' "
		cQuery += " AND C9_LOCAL = '"+SB1->B1_LOCPAD+"' "
		cQuery += " AND C9_BLCRED = ' ' "    /// Subtrai apenas pedidos liberados no credito
		cQuery += " AND C9_BLEST <> ' ' "    /// e bloqueados no estoque
		cQuery += " AND C9_NFISCAL = ' ' "   /// e não faturados
		cQuery += " AND D_E_L_E_T_ <> '*' "
		
		If !Empty(Select("VED"))
			dbSelectArea("VED")
			dbCloseArea()
		endif
	
		TCQuery cQuery NEW ALIAS "VED"
		
		nNewSaldo := nQSaldo + nSalPed - VED->QTDBLQ
	
		dbSelectArea("VED")
		dbCloseArea()
	
	Endif

	nNewSaldo+=SB2->B2_NAOCLAS /// Saldo de pre-notas não classificadas da filial

Endif

If lIntFil .and. U_fVerOPUn(cProd)=="C"  /// Produto fabricado em filial diferente da corrente
	
	nEmin := RetFldProd(SB1->B1_COD,"B1_EMIN")

	If QtdComp(nNewSaldo) < QtdComp(0)
		nNeces := Abs(nNewSaldo) + nEmin
	ElseIf ( QtdComp(nNewSaldo) == QtdComp(nEmin) ) .And. ( QtdComp(nEmin) > QtdComp(0) )
		nNeces := 1
	Else
		nNeces := nEmin - nNewSaldo
	End

	nNeces += CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") )
/*
	/// Verifica saldo na filial de fabricação do produto  /// Implementado - 04/12/2018
	
	cQuery:=" SELECT (B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO FROM "+RetSqlTab("SB2")
	cQuery+=" WHERE B2_FILIAL='"+cFilsFabr+"'  AND B2_COD = '"+SB1->B1_COD+"' AND "+RetSqlDel("SB2")
	
	If Select("TSB2") <> 0
		TSB2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
	
	nNeces-=TSB2->TR_SALDO

	TSB2->(dbCloseArea())
	
	//// Fim verificação filial
	If (nNeces ) > 0
*/

		U_fVerZ08(cProd, nNeces ,.F.,,,.T.)  /// Produto, Quantidade, Não Recalcula saldo da Origem, Verifica Saldo da Filial
		nNewSaldo+=nNeces+1  /// Não gera OP pois o saldo será maior que a necessidade

//	Endif

ElseIf cEmpAnt$cEmpsComp .and. lIntEmp  /// Integração de produção entre empresas do grupo vedamotors

	If SB1->B1_GRUPO$cGrupoSERV

		nEmin := RetFldProd(SB1->B1_COD,"B1_EMIN")
	
		If QtdComp(nNewSaldo) < QtdComp(0)
			nNeces := Abs(nNewSaldo) + nEmin
		ElseIf ( QtdComp(nNewSaldo) == QtdComp(nEmin) ) .And. ( QtdComp(nEmin) > QtdComp(0) )
			nNeces := 1
		Else
			nNeces := nEmin - nNewSaldo
		End
	
		nNeces += CalcEstSeg( RetFldProd(SB1->B1_COD,"B1_ESTFOR") )

		u_fEmpZ08(SB1->B1_COD,nNeces,.F.,.T.)
	    
		nNewSaldo+=nNeces+1 
		
	Endif


Endif


Return nNewSaldo

#Include "rwmake.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A650SALDO ºAutor  ³Fabricio Cargnin    º Data ³  08/24/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desconsidera saldo em estoque de produtos de OPs geradas a  º±±
±±º          ³partir da rotina de vendas (OP do produto do PV)            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function A650SALDO
***********************
Local nSaldEst	:=PARAMIXB
Local nSaldEstEmp:=PARAMIXB   /// Quando integração entre empresas usa o saldo para composição da quantidade a produzir
Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integração entre filiais está ou não ligada
Local cFilsComp	:= SuperGetMV("VD_FILPCPF",.F.,"/01/")
///Local cFilsFabr	:= Alltrim(SuperGetMV("VD_FILPCP2",.F.,"03"))
Local cFilsFabr	:= If(cFilAnt=="01","03","01")
Local lConsEst:=.T.
Local nQuantEmp:=SC6->(C6_QTDVEN-C6_QTDENT)
Local nSalNClas	:= 0/// Saldo de pre-notas não classificadas da filial

Local lIntEmp	:= SuperGetMV("VD_INTPCPE",.F.,.T.)  /// Define se a integração entre empresas está ou não ligada
Local cEmpsComp	:= SuperGetMV("VD_FILPCPE",.F.,"/01/") /// Empresas origem de integração entre empresas
Local cGrupoSERV:= SuperGetMV("VD_GRPSERV",.F.,"/B.21/") /// Grupos de produtos com influencia na integração entre empresas

Local lNecesOP:=.T.

If Funname()=="VED170"
	
	Pergunte("MT650OPP",.F.)
	If MV_PAR04==2   .and. SB1->B1_COD==SC6->C6_PRODUTO     /// Adicionado em 22/10/2018
///	If MV_PAR04==2     
		nSaldEst	:=0
		lConsEst	:=.F.
	Else

/* Desabilitado por Fabricio em   12/07/2019
		cQuery:=" SELECT (B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO FROM "+RetSqlTab("SB2")
		cQuery+=" WHERE B2_FILIAL='"+xFilial("SB2")+"'  AND "
		cQuery+=" 	B2_COD = '"+SB1->B1_COD+"' AND "+RetSqlDel("SB2")
		
		If Select("TSB2") <> 0
			TSB2->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
		
		nSaldEst	:=TSB2->TR_SALDO
		
		TSB2->(dbCloseArea())
*/		
		If nSalDest<0  /// Gera no máximo a quantidade do pedido 
		   nSaldest:=0
		Endif
	Endif

	Pergunte("MTA650",.F.)
	
Endif

SB2->(DBSetOrder(1))
If SB2->(DBSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
	nSaldEst+=SB2->B2_NAOCLAS /// Saldo de pre-notas não classificadas da filial
	nSaldEstEmp+=SB2->B2_NAOCLAS /// Saldo de pre-notas não classificadas da filial
Endif

If cFilAnt$cFilsComp .and. lIntFil    /// Integração de produção entre filiais
	
	If lConsEst
		
		cQuery:=" SELECT B2_COD, SUM(B2_QATU-B2_QEMP+B2_SALPEDI) TR_SALDO, "
		cQuery+=" ISNULL(( SELECT SUM(Z08_QUANT-C6_QTDENT) FROM "+RetSqlTab("Z08")+",  "+RetSqlTab("SC6")+" WHERE Z08_FILIAL='"+xFilial("Z08")+"' AND Z08_PVGERA=C6_NUM AND Z08_ITEMPV=C6_ITEM AND "
 		cQuery+="	 	C6_FILIAL=Z08_FILORI AND C6_PRODUTO=Z08_COD AND Z08_COD=B2_COD AND 	SC6.D_E_L_E_T_<>'*' AND Z08.D_E_L_E_T_<>'*'),0) TR_SALDOCOMP,  "  
	
	/// Verifica saldo ja programado na filial de fabricação -- Implementando 04/12/2018	
	
		cQuery+=" ISNULL(( SELECT SUM(Z08_QUANT) FROM "+RetSqlTab("Z08")+" WHERE Z08_FILIAL='"+xFilial("Z08")+"' AND Z08_COD=B2_COD  AND Z08_FILDES='"+cFilant+"' AND  "
 		cQuery+="	 	  Z08_PVGERA=' ' AND Z08_OPDEST=' ' AND Z08_STATUS=' ' AND Z08.D_E_L_E_T_<>'*'),0) TR_SLDPROG  "  
	
	/// Fim ajuste 04/12/2018
	
				cQuery+=" 		FROM "+RetSqlTab("SB2")
		cQuery+=" WHERE B2_FILIAL='"+cFilsFabr+"'  AND "
		cQuery+=" 	B2_COD = '"+SB1->B1_COD+"' AND "+RetSqlDel("SB2")
		cQuery+="  GROUP BY B2_COD "
		If Select("TSB2") <> 0
			TSB2->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TSB2",.T.,.F.)
		
		nSaldEst	+=( TSB2->TR_SALDO - TSB2->TR_SALDOCOMP + TSB2->TR_SLDPROG )
		
		TSB2->(dbCloseArea())
		
	Endif
	
	If SB1->B1_COD==SC6->C6_PRODUTO .and. Funname()=="VED170"  /// Apenas chama quando chamada da tela de programação de vendas
		If U_fVerOPUn(SB1->B1_COD)=="C"
			U_fVerZ08(SB1->B1_COD,If(lConsEst,(nQuantEmp-nSaldEst),nQuantEmp),.F.,.T.,lNecesOP)
			nSaldEst	+=If(lConsEst,(nQuantEmp-nSaldEst),nQuantEmp)
		Endif
	Endif
	
Endif

If cEmpAnt$cEmpsComp .and. lIntEmp  /// Integração de produção entre empresas do grupo vedamotors

	If SB1->B1_COD==SC6->C6_PRODUTO .and. Funname()=="VED170"  /// Apenas chama quando chamada da tela de programação de vendas
		If SB1->B1_GRUPO$cGrupoSERV
			nSaldEst:=nSaldEstEmp
			u_fEmpZ08(SB1->B1_COD,If(lConsEst,(nQuantEmp-nSaldEst),nQuantEmp),.F.,.T.,lNecesOP)
			nSaldEst	+=If(lConsEst,(nQuantEmp-nSaldEst),nQuantEmp)
		Endif
	Endif

Endif

Return nSaldEst

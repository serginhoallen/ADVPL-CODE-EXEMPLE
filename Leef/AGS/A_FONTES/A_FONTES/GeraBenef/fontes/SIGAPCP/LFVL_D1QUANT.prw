#include "protheus.ch"
#include "rwmake.ch"
User Function LFD1QTD
    //  iif(Findfunction("U_LFD1QTD"),U_LFD1QTD(),.t.)   
	// ponto de entrada valida usar na validação de usuario do campo D1_QUANT
	Local lRet := .T.
	if FUNNAME()="MATA103"   // VERIFICA SE E CHAMADO DA MATA103
		if READVAR()="M->D1_QUANT"
			if alltrim(aCols[n,9]) <> '' .and. alltrim(aCols[n,31]) <> ''
    			nQtdD1:=M->D1_QUANT
				nQtdSld:=LFDPC(aCols[n,9], aCols[n,31], CA100FOR, CLOJA)
    			if nQtdD1 > nQtdSld            // VERIFICA SE HA DIVERVENCIA NO ACOLS
					Alert("Quantidade Digitada, maior que o Saldo do Pedido de Compras")
					Lret := .T.
				endif
			endif
		endif
	endif
REturn lRet

Static Function LFDPC( cPCNum,cPCItem,cForneced, cLojaForn)
	Local nSldPC:=0
	Local xGetArea := getarea()
	cQry := " SELECT R_E_C_N_O_ as RECNO"
	cQry += " ,      C7_NUM"
	cQry += " ,      C7_ITEM"
	cQry += " ,      C7_LOTPLS"
	cQry += " ,      C7_CODRDA"
	cQry += " ,      C7_PLOPELT"
	cQry += " ,      C7_PRODUTO"
	cQry += " ,      C7_TPFRETE"
	cQry += " ,      C7_MOEDA"
	cQry += " ,      C7_QUANT - C7_QUJE - C7_QTDACLA AS SLDPC"
	cQry += " FROM " + RetSqlName("SC7")
	cQry += " WHERE D_E_L_E_T_ = ''"
	cQry += " AND C7_NUM = '" + cPCNum + "'"
	cQry += " AND C7_ITEM = '" + cPCItem + "'"
//            cQry += " AND C7_PRODUTO = '" + cPCProduto + "'"
	cQry += " AND C7_FORNECE = '" + cForneced + "'"
	cQry += " AND C7_LOJA = '" + cLojaForn + "'"
	cQry += " AND C7_CONAPRO <> 'B' AND C7_CONAPRO <> 'R'"
	cQry += " AND C7_QUANT - C7_QUJE - C7_QTDACLA > 0"
	cQry += " AND C7_RESIDUO = ''"
	cQry += " ORDER BY C7_NUM"
	cQry += " ,        C7_ITEM"
	cQry := ChangeQuery(cQry)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITPC",.T.,.T.)
    ITPC->(DbGoTop())
	if !(ITPC->(eof()))
		nSldPC:=ITPC->(SLDPC)
	endif
	ITPC->(DbCloseArea())
	REstarea(xGetArea)
    Return(nSldPC)

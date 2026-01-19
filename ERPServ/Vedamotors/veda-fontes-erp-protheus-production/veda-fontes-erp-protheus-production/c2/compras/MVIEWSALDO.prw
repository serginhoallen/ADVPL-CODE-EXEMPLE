#Include 'Protheus.ch'

User Function MVIEWSALDO()

/*
If ValType(aNewSaldo:=ExecBlock("MVIEWSALDO",.F.,.F.,{(cCursor)->B2_COD,(cCursor)->B2_LOCAL,aNewSaldo}))=="A" .And. Len(aNewSaldo) > 0
	nSaldoSB2   := aNewSaldo[1,1]
	nB2_QATU    := aNewSaldo[1,2]
	nB2_QPEDVEN := aNewSaldo[1,3]
	nB2_QEMP    := aNewSaldo[1,4]
	nB2_SALPEDI := aNewSaldo[1,5]
	nB2_QEMPSA  := aNewSaldo[1,6]
	nB2_RESERVA := aNewSaldo[1,7]
	nB2_QTNP    := aNewSaldo[1,8]
	nB2_QNPT    := aNewSaldo[1,9]
	nB2_QTER    := aNewSaldo[1,10]
	nB2_QEMPN   := aNewSaldo[1,11]
	nB2_QACLASS := aNewSaldo[1,12]
	nB2_QPRJ    := aNewSaldo[1,13]
	nB2_QPRE    := aNewSaldo[1,14]
Endif
*/

local _aArea		:= getArea()
local _cCod		:= paramixb[1]
local _cLocal		:= paramixb[2]
local _aSaldoSB2	:= paramixb[3]
local _cQueryC7	:= ""
local _cQueryC2	:= ""
local _cQueryW1	:= ""
local _cAliasC7		:= "SC77"
local _cAliasC2		:= "SC72"
local _cAliasW1		:= "SW11"
local _nSaldoC7	:= 0
local _nSaldoC2	:= 0
local _nSaldoW1	:= 0

// query para a contagem de itens do pedido de compras
_cQueryC7 := "select SUM(C7_QUANT-C7_QUJE) as SALDOSC7 " 
_cQueryC7 += "from " +RetSqlName("SC7")+" SC7 "
_cQueryC7 += " where SC7.D_E_L_E_T_ <> '*'"
_cQueryC7 += " and SC7.C7_PRODUTO = '"+_cCod +"' "
_cQueryC7 += " and SC7.C7_LOCAL = '" + _cLocal + "' "
_cQueryC7 += " and SC7.C7_FILIAL = '"+xFilial("SC7")+"'
_cQueryC7 += " and SC7.C7_RESIDUO = ' ' "
_cQueryC7 += " and SC7.C7_ENCER <> 'E' "
_cQueryC7 += " and SC7.C7_ENCER <> 'S' "
_cQueryC7 += " and (( SC7.C7_PO_EIC = '' and SC7.C7_CONAPRO = 'L') OR (SC7.C7_PO_EIC <> ''))"

_cQueryC7 := ChangeQuery(_cQueryC7)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQueryC7),_cAliasC7,.T.,.T.)

_nSaldoC7 := (_cAliasC7)->SALDOSC7		
(_cAliasC7)->(dbCloseArea())

/*
// query para a contagem de itens do pedido de compras que geraram EIC
_cQueryW1 := "select SUM(C7_QUANT-C7_QUJE) as SALDOSW1 " 
_cQueryW1 += "from " +RetSqlName("SC7")+" SC7 "
_cQueryW1 += " where SC7.D_E_L_E_T_ <> '*'"
_cQueryW1 += " and SC7.C7_PRODUTO = '"+_cCod +"' "
_cQueryW1 += " and SC7.C7_LOCAL = '" + _cLocal + "' "
_cQueryW1 += " and SC7.C7_PO_EIC <> '' "
_cQueryW1 += " and SC7.C7_FILIAL = '"+xFilial("SC7")+"'
_cQueryW1 += " and SC7.C7_RESIDUO = ' ' "
_cQueryW1 += " and SC7.C7_ENCER <> 'E' "
_cQueryW1 += " and SC7.C7_ENCER <> 'S' "
_cQueryW1 := ChangeQuery(_cQueryW1)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQueryW1),_cAliasW1,.T.,.T.)

_nSaldoW1 := (_cAliasW1)->SALDOSW1		
(_cAliasW1)->(dbCloseArea())
*/

// query para a contagem de itens das OP abertas e firmes
_cQueryC2 := "select SUM(C2_QUANT-C2_QUJE) as SALDOSC2 
_cQueryC2 += " from " +RetSqlName("SC2")+" SC2 "
_cQueryC2 += " where SC2.D_E_L_E_T_ <> '*'"
_cQueryC2 += " and SC2.C2_PRODUTO = '"+_cCod +"' " 
_cQueryC2 += " and SC2.C2_LOCAL = '" + _cLocal + "' " 
_cQueryC2 += " and SC2.C2_FILIAL = '"+xFilial("SC2")+"'
_cQueryC2 += " and C2_TPOP = 'F' "
_cQueryC2 += " and C2_DATRF = ' ' "


_cQueryC2 := ChangeQuery(_cQueryC2)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQueryC2),_cAliasC2,.T.,.T.)

_nSaldoC2 := (_cAliasC2)->SALDOSC2		
(_cAliasC2)->(dbCloseArea())



///_aSaldoSB2[1][5] := _nSaldoC7 + _nSaldoW1 + _nSaldoC2
If FunName()=="VEDR440"
	_aSaldoSB2[1][5] := _nSaldoC7 
Else
	_aSaldoSB2[1][5] := _nSaldoC7 +  _nSaldoC2
Endif
restarea(_aArea)

Return(_aSaldoSB2)

//--------------------------------------------------------------------------------------------------------------------------------

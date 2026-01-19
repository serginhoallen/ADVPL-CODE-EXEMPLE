#INCLUDE 'PROTHEUS.CH'


User Function A410EXC()


cQuery := "UPDATE "+ RetSqlName( 'AO4' )+ " SET "
cQuery += " D_E_L_E_T_='*', "
cQuery += " R_E_C_D_E_L_=R_E_C_N_O_ "
cQuery += " WHERE D_E_L_E_T_='' "

nRet:=TcSqlExec(cQuery)
If nRet<>0
	Alert(TCSQLERROR())
End

return .t.

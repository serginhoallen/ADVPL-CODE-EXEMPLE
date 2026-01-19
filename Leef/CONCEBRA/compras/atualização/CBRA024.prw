#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CBRA024  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/25 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para inlcuir lançamento do pedido de compra na ZZ5	  ¦¦¦
¦¦¦para construçao do fluxo de caixa pedido de compras.																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function CBRA024
	local lEscZZ5 := GetMv("MV_XESCZZ5",,.F.)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local cFilialDe
	local cFilialAte
	local cEmiDe
	local cEmiAte
	local cNumDe
	local cNumAte


	cPerg := "CBRA024"
	ValPer01(cPerg)
	
	if !lEscZZ5
		MsgStop("Rotina desabilitada! Parametro MV_XESCZZ5 esta desabilitado.","(CBRA024)")
		return
	endif

	if!(Pergunte(cPerg,.T.))
		return
	endif
	
	cFilialDe     := mv_par01
	cFilialAte    := mv_par02
	cEmiDe     := DtoS(mv_par03)
	cEmiAte    := DtoS(mv_par04)
	cNumDe := mv_par05
	cNumAte:= mv_par06


	cQuery := "SELECT SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_FORNECE,SC7.C7_LOJA " + cEoL
	cQuery += "FROM "+RetSqlName("SC7") + " SC7 " + cEoL
	cQuery += "WHERE SC7.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND SC7.C7_QUANT > SC7.C7_QUJE" + cEoL
	cQuery += "AND SC7.C7_FILIAL >= '"+cFilialDe+"' AND SC7.C7_FILIAL <= '"+cFilialAte+"'"+ cEoL
	cQuery += "AND SC7.C7_EMISSAO >= '"+cEmiDe+"' AND SC7.C7_EMISSAO <= '"+cEmiAte+"'"+ cEoL
	cQuery += "AND SC7.C7_NUM >= '"+cNumDe+"' AND SC7.C7_NUM <= '"+cNumAte+"'" + cEoL
	cQuery += "AND SC7.C7_RESIDUO = ' '"  + cEoL
	cQuery += "GROUP BY SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_FORNECE,SC7.C7_LOJA "+ cEoL

	MemoWrite("C:\temp\CBRA024.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSC7") > 0                       
		XSC7->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSC7" 



	While !XSC7->(EoF())
		u_fGrvCond(XSC7->C7_FILIAL, XSC7->C7_NUM, XSC7->C7_FORNECE, XSC7->C7_LOJA,1)
		XSC7->(DbSkip())
	enddo

return

Static Function ValPer01()
	cPerg 	:=	PADR(cPerg,10)

	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)


	u_xputSx1(     cPerg,"01","Filial De          ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"02","Filial Ate         ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"03","Data Emissao De    ?","."     ,"."       ,"mv_CH3","D",08,0,0,"G","","   ","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"04","Data Emissao Ate   ?","."     ,"."       ,"mv_CH4","D",08,0,0,"G","","   ","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"05","Numero De          ?","."     ,"."       ,"mv_CH5","C",06,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"06","Numero Ate         ?","."     ,"."       ,"mv_CH6","C",06,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	dbSelectArea(_sAlias)


return
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CBRA023  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/23 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para recalcular o rateio na SD1 dos itens para fluxo de ¦¦¦
¦¦¦caixa																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function CBRA023
	local lRecRat := GetMv("MV_XRECRAT",,.F.)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local cFilialDe
	local cFilialAte
	local cEmiDe
	local cEmiAte
	local cDocDe
	local cDocAte

	if !lRecRat
		MsgStop("Rotina desabilitada por favor verifique parametro MV_XESCRAT","Rotina desabilitada (CBRA023)")
		return
	endif

	cPerg := "CBRA023"
	ValPer01(cPerg)

	if!(Pergunte(cPerg,.T.))
		return
	endif

	cFilialDe     := mv_par01
	cFilialAte    := mv_par02
	cEmiDe     := DtoS(mv_par03)
	cEmiAte    := DtoS(mv_par04)
	cDocDe := mv_par05
	cDocAte := mv_par06


	cQuery := "SELECT SF1.F1_FILIAL,SF1.F1_SERIE,SF1.F1_DOC,SF1.F1_FORNECE,SF1.F1_LOJA " + cEoL
	cQuery += "FROM "+RetSqlName("SF1") + " SF1 " + cEoL
	cQuery += "WHERE SF1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND SF1.F1_FILIAL >= '"+cFilialDe+"' AND SF1.F1_FILIAL <= '"+cFilialAte+"'"+ cEoL
	cQuery += "AND SF1.F1_EMISSAO >= '"+cEmiDe+"' AND SF1.F1_EMISSAO <= '"+cEmiAte+"'"+ cEoL
	cQuery += "AND SF1.F1_DOC >= '"+cDocDe+"' AND SF1.F1_DOC <= '"+cDocAte+"'"+ cEoL


	MemoWrite("C:\temp\CBRA023.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSF1") > 0                       
		XSF1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSF1" 



	While !XSF1->(EoF())
		U_fRatSD1(XSF1->F1_FILIAL,XSF1->F1_SERIE,XSF1->F1_DOC,XSF1->F1_FORNECE,XSF1->F1_LOJA)
		XSF1->(DbSkip())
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
	u_xputSx1(     cPerg,"05","Documento De          ?","."     ,"."       ,"mv_CH5","C",09,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"06","Documento Ate         ?","."     ,"."       ,"mv_CH6","C",09,0,0,"G","","   ","","","MV_PAR06","","","","","","","","","","","","","","","","")


	dbSelectArea(_sAlias)

Return

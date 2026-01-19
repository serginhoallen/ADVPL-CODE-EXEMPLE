
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ SIREFR01  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17       ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio com os balancetes mensais	  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function SIREFR01(gdAlias,gdRecno)
	Local aArea := getArea()
	Local oReport

	dbSelectArea(gdAlias)
	dbGoTo(gdRecno)

	private cPeriodo := alltrim(ZZJ->ZZJ_PERIOD)

	oReport := TReport():New("SIREFR01","Relatorio Balancetes","",{|oReport| fDefReport(oReport)},"Relatorio com as informacoes dos balancetes por mes")
    oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)
	oReport:PrintDialog()

	restArea(aArea)
return

static function fDefReport(oReport)
	Local aArea := getArea()

	oSection1 := TRSection():New(oReport,"")
	TRCell():New(oSection1,"ZZK_FILIAL")
	TRCell():New(oSection1,"ZZK_PERIOD")
	TRCell():New(oSection1,"ZZK_CONTA")
	TRCell():New(oSection1,"ZZK_VERSAO")
	TRCell():New(oSection1,"ZZK_DESC")
	TRCell():New(oSection1,"ZZK_SLDANT")
	TRCell():New(oSection1,"ZZK_DEBITO")
	TRCell():New(oSection1,"ZZK_CREDIT")
	TRCell():New(oSection1,"ZZK_NATOP")
	TRCell():New(oSection1,"ZZK_TIPO")
	TRCell():New(oSection1,"STATUS",,"Status",,20)

	oSection1:SetPageBreak(.T.)

	fPrintSection(oReport,oSection1)

	restArea(aArea)
return


static function fPrintSection(oReport,oSection1)
	Local aArea := getArea()
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA,ZZK.ZZK_VERSAO,ZZK.ZZK_DESC,ZZK.ZZK_SLDANT,ZZK.ZZK_DEBITO,ZZK.ZZK_CREDIT,ZZK.ZZK_NATOP, ZZK.ZZK_TIPO,ZZK.ZZK_STATUS "+ cEoL
	cQuery += "FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
	cQuery += "INNER JOIN ("+ cEoL
	cQuery += "     SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA, MAX(ZZK.ZZK_VERSAO) ZZK_VERSAO"+ cEoL
	cQuery += "     FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
	cQuery += "     WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "     AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
	cQuery += "     AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
	cQuery += "     GROUP BY ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA"+ cEoL
	cQuery += "     ) MAX ON ZZK.ZZK_FILIAL = MAX.ZZK_FILIAL AND ZZK.ZZK_PERIOD = MAX.ZZK_PERIOD AND ZZK.ZZK_CONTA = MAX.ZZK_CONTA AND ZZK.ZZK_VERSAO = MAX.ZZK_VERSAO"+ cEoL
	cQuery += "WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
	cQuery += "AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
    cQuery += "ORDER BY ZZK.ZZK_CONTA"+ cEoL

	MemoWrite("C:\temp\fPrintSection.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZK") > 0
		XZZK->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZK"

	XZZK->(DbGoTop())

    oSection1:Init()

	WHILE !XZZK->(EoF())
        do case
            case XZZK->ZZK_STATUS == '1' 
                cStatus := 'Gerado'
            case XZZK->ZZK_STATUS == '0' 
                cStatus := 'Enviado'
        endcase

		oSection1:Cell("ZZK_FILIAL"):SetValue(XZZK->ZZK_FILIAL)
		oSection1:Cell("ZZK_PERIOD"):SetValue(XZZK->ZZK_PERIOD)
		oSection1:Cell("ZZK_CONTA"):SetValue(XZZK->ZZK_CONTA)
		oSection1:Cell("ZZK_VERSAO"):SetValue(XZZK->ZZK_VERSAO)
		oSection1:Cell("ZZK_DESC"):SetValue(XZZK->ZZK_DESC)
		oSection1:Cell("ZZK_SLDANT"):SetValue(XZZK->ZZK_SLDANT)
		oSection1:Cell("ZZK_DEBITO"):SetValue(XZZK->ZZK_DEBITO)
		oSection1:Cell("ZZK_CREDIT"):SetValue(XZZK->ZZK_CREDIT)
		oSection1:Cell("ZZK_NATOP"):SetValue(XZZK->ZZK_NATOP)
		oSection1:Cell("ZZK_TIPO"):SetValue(iif(XZZK->ZZK_TIPO=='1','D','C'))
		oSection1:Cell("STATUS"):SetValue(cStatus)

        oSection1:Printline()

		XZZK->(DbSkip())
	enddo
	
    oSection1:Finish()
	
    oReport:ThinLine()
	
    restArea(aArea)
return

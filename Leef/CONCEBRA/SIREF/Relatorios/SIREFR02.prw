
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ SIREFR01  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17       ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Relatorio com os balancetes anuais	  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function SIREFR02(gdAlias,gdRecno)
	Local aArea := getArea()
	Local oReport

	dbSelectArea(gdAlias)
	dbGoTo(gdRecno)

	private cAno := alltrim(ZZM->ZZM_ANO)

	oReport := TReport():New("SIREFR02","Relatorio Balancetes Finais","",{|oReport| fDefReport(oReport)},"Relatorio com as informacoes dos balancetes finais")
    oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)
	oReport:PrintDialog()

	restArea(aArea)
return

static function fDefReport(oReport)
	Local aArea := getArea()

	oSection1 := TRSection():New(oReport,"")
	TRCell():New(oSection1,"ZZN_FILIAL")
	TRCell():New(oSection1,"ZZN_ANO")
	TRCell():New(oSection1,"ZZN_CONTA")
	TRCell():New(oSection1,"ZZN_VERSAO")
	TRCell():New(oSection1,"ZZN_DESC")
	TRCell():New(oSection1,"ZZN_SLDANT")
	TRCell():New(oSection1,"ZZN_DEBITO")
	TRCell():New(oSection1,"ZZN_CREDIT")
	TRCell():New(oSection1,"ZZN_NATOP")
	TRCell():New(oSection1,"ZZN_TIPO")
	TRCell():New(oSection1,"STATUS",,"Status",,20)

	oSection1:SetPageBreak(.T.)

	fPrintSection(oReport,oSection1)

	restArea(aArea)
return


static function fPrintSection(oReport,oSection1)
	Local aArea := getArea()
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA,ZZN.ZZN_VERSAO,ZZN.ZZN_DESC,ZZN.ZZN_SLDANT,ZZN.ZZN_DEBITO,ZZN.ZZN_CREDIT,ZZN.ZZN_NATOP, ZZN.ZZN_TIPO,ZZN.ZZN_STATUS "+ cEoL
	cQuery += "FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
	cQuery += "INNER JOIN ("+ cEoL
	cQuery += "     SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA, MAX(ZZN.ZZN_VERSAO) ZZN_VERSAO"+ cEoL
	cQuery += "     FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
	cQuery += "     WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "     AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
	cQuery += "     AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL
	cQuery += "     GROUP BY ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA"+ cEoL
	cQuery += "     ) MAX ON ZZN.ZZN_FILIAL = MAX.ZZN_FILIAL AND ZZN.ZZN_ANO = MAX.ZZN_ANO AND ZZN.ZZN_CONTA = MAX.ZZN_CONTA AND ZZN.ZZN_VERSAO = MAX.ZZN_VERSAO"+ cEoL
	cQuery += "WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
	cQuery += "AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL
    cQuery += "ORDER BY ZZN.ZZN_CONTA"+ cEoL

	MemoWrite("C:\temp\fPrintSection.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZN") > 0
		XZZN->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZN"

	XZZN->(DbGoTop())

    oSection1:Init()

	WHILE !XZZN->(EoF())
        do case
            case XZZN->ZZN_STATUS == '1' 
                cStatus := 'Gerado'
            case XZZN->ZZN_STATUS == '0' 
                cStatus := 'Enviado'
        endcase

		oSection1:Cell("ZZN_FILIAL"):SetValue(XZZN->ZZN_FILIAL)
		oSection1:Cell("ZZN_ANO"):SetValue(XZZN->ZZN_ANO)
		oSection1:Cell("ZZN_CONTA"):SetValue(XZZN->ZZN_CONTA)
		oSection1:Cell("ZZN_VERSAO"):SetValue(XZZN->ZZN_VERSAO)
		oSection1:Cell("ZZN_DESC"):SetValue(XZZN->ZZN_DESC)
		oSection1:Cell("ZZN_SLDANT"):SetValue(XZZN->ZZN_SLDANT)
		oSection1:Cell("ZZN_DEBITO"):SetValue(XZZN->ZZN_DEBITO)
		oSection1:Cell("ZZN_CREDIT"):SetValue(XZZN->ZZN_CREDIT)
		oSection1:Cell("ZZN_NATOP"):SetValue(XZZN->ZZN_NATOP)
		oSection1:Cell("ZZN_TIPO"):SetValue(iif(XZZN->ZZN_TIPO=='1','D','C'))
		oSection1:Cell("STATUS"):SetValue(cStatus)

        oSection1:Printline()

		XZZN->(DbSkip())
	enddo
	
    oSection1:Finish()
	
    oReport:ThinLine()
	
    restArea(aArea)
return

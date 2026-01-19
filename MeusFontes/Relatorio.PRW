#include "PROTHEUS.CH"
#include "RWMAKE.CH"
#Include "TBIConn.ch"
#Include "Colors.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"


User Function c()
	Private cPerg := PadR( "ECOA105", 10 )
	Private cCRLF:=chr(13)+chr(10)

	Pergunte(cPerg, .F.)
	cRota := MV_PAR01
	dData := date()
	oReport := ReportDef()
	oReport :PrintDialog()
Return
///*{Protheus.doc} ReportDef
//()
//@author Tiago Spadetto dos Santos
//@since 05/07/2016
//@version 1.0
//@return ${oReport}, ${objeto da classe Treport}
//@example
//(examples)
//@see (links_or_references)
//*/
Static Function ReportDef()
	Local oReport 
	Local oSection1 := NIL

	oReport := TReport():New("FB004TMK","Relatorio de Faturamento",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira efetuar a impressão conforme os parametros solicitados.")
	oReport:nFontBody := 7
	oReport:HideParamPage()
	oSection1 := TRSection():New(oReport,"PROMO",)
	oSection1:SetTotalInLine(.T.)
	oSection1:SetHeaderPage()
	oSection1:lAutoSize := .T.
	TRCell():New( oSection1, "ROTA"        ,'SC5', "Rota"      , ,06,.F.,{|| })
	TRCell():New( oSection1, "PEDIDOS"     ,'SC5', "Pedidos"   , ,08,.F.,{|| })
	TRCell():New( oSection1, "NOTAS"       ,'SC5', "Notas"     , ,09,.F.,{|| })
	TRCell():New( oSection1, "VOLUME"      ,'SC6', "Volumes"   , ,06,.F.,{|| })
	TRCell():New( oSection1, "NOME"        ,'SA3', "Nome"      , ,16,.F.,{|| })
	TRCell():New( oSection1, "VEICULO"     ,'SC5', "Veiculo"   , ,10,.F.,{|| })
	TRCell():New( oSection1, "PLACA"       ,'DA3', "Placa"     , ,08,.F.,{|| })
	TRCell():New( oSection1, "MOTORISTA"   ,'DA4', "Motorista" , ,20,.F.,{|| })
	TRCell():New( oSection1, "AJUDANTE"    ,'DAU', "Ajudante"  , ,20,.F.,{|| })
	TRCell():New( oSection1, "C5_WAYCARG"  ,'SC5', "CargaWay"  , ,09,.F.,{|| })

Return(oReport)
///*{Protheus.doc} PrintReport
//(Função responsável por fazer o tratamento das informações que vão ser impressas)
//@author Tiago Spadetto
//@since 12/07/2016
//@version 1.0
//@param oReport, objeto, (Descrição do parâmetro)
//@return ${nilo}, ${nulo}
//*/
Static Function PrintReport(oReport)
	Local cQuery := ""
	Local cAliasnew := GetNextAlias()
	Local oSection1 := oReport:Section(1)

	cQuery += " SELECT C5_VEND1 AS ROTA"        + cCRLF
	cQuery += "       ,COUNT(C5.C5_NUM) AS PEDIDOS" + cCRLF
	cQuery += "       ,COUNT(C5.C5_NOTA) AS NOTAS" + cCRLF
	cQuery += "       ,SUM(C6_QTDVEN) AS VOLUME" + cCRLF
	cQuery += "       ,A3_NOME AS NOME" + cCRLF
	cQuery += "       ,SUBSTRING(C5_VEICULO,06,08) AS VEICULO" + cCRLF
	cQuery += "       ,DA3_PLACA AS PLACA" + cCRLF
	cQuery += "       ,DA4_NOME AS MOTORISTA" + cCRLF
	cQuery += "       ,DAU_NOME AS AJUDANTE" + cCRLF
	cQuery += "       ,C5_WAYCARG" + cCRLF
	cQuery += " FROM "+RetSQLName("SC5")+" C5" + cCRLF
	cQuery += " INNER JOIN "+RetSQLName("SC6")+" C6  ON (C5_NUM   = C6_NUM)" + cCRLF
	cQuery += " INNER JOIN "+RetSQLName("SA3")+" A3  ON (C5_VEND1 = A3_COD)" + cCRLF
	cQuery += " INNER JOIN "+RetSQLName("DA3")+" DA3 ON (C5_VEICULO = DA3_COD)" + cCRLF
	cQuery += " INNER JOIN "+RetSQLName("DA4")+" DA4 ON (DA3_MOTORI = DA4_COD AND DA3_CODFOR = DA4_FORNEC)" + cCRLF
	cQuery += " INNER JOIN "+RetSQLName("DAU")+" DAU ON (DA4_AJUDA1 = DAU_COD)" + cCRLF
	cQuery += " WHERE C5_VEND1   = '"+cRota+" ' " + cCRLF
//	cQuery += "   AND C5_EMISSAO = '"+DTOS(dData)+" '" + cCRLF
	cQuery += "   AND C5_EMISSAO = '20241126' " + cCRLF
	cQuery += "   AND C5_NOTA <> ''" + cCRLF
	cQuery += "   AND C5_WAYCARG <> ''" + cCRLF
	cQuery += "   AND C5.D_E_L_E_T_ <> '*'" + cCRLF
	cQuery += " GROUP BY C5.C5_VEND1" + cCRLF
	cQuery += "         ,A3_NOME" + cCRLF
	cQuery += "         ,A3_CELULAR" + cCRLF
	cQuery += "         ,A3_TEL" + cCRLF
	cQuery += "         ,DA3_PLACA" + cCRLF
	cQuery += "         ,DA4_NOME" + cCRLF
	cQuery += "         ,DAU_NOME" + cCRLF
	cQuery += "         ,C5_WAYCARG" + cCRLF
	cQuery += "         ,C5_VEICULO" + cCRLF
	//MemoWrite( "C:\Temp\qrypromo.TXT", cQuery )
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query
	TCSetField( (cAliasnew) , "D2_EMISSAO", "D" )
	oSection1:Init()
	(cAliasnew)->( dbGoTop() )
	While !oReport:Cancel() .AND. !(cAliasnew)->( EOF() )
		oSection1:Cell("ROTA")      :SetValue(Alltrim((cAliasnew)->ROTA))
		oSection1:Cell("PEDIDOS")   :SetValue(Alltrim(str((cAliasnew)->PEDIDOS)))
		oSection1:Cell("NOTAS")     :SetValue(alltrim(str((cAliasnew)->NOTAS)))
		oSection1:Cell("VOLUME")    :SetValue(alltrim(str((cAliasnew)->VOLUME)))
		oSection1:Cell("NOME")      :SetValue(alltrim((cAliasnew)->NOME))
		oSection1:Cell("VEICULO")   :SetValue(Alltrim((cAliasnew)->VEICULO))
		oSection1:Cell("PLACA")     :SetValue(Alltrim((cAliasnew)->PLACA))
		oSection1:Cell("MOTORISTA") :SetValue(Alltrim((cAliasnew)->MOTORISTA))
		oSection1:Cell("AJUDANTE")  :SetValue(ALltrim((cAliasnew)->AJUDANTE))
		oSection1:Cell("C5_WAYCARG"):SetValue(Alltrim((cAliasnew)->C5_WAYCARG))
		oSection1:PrintLine()
		(cAliasnew)->( dbSkip() )
	End
	oSection1:Finish()
Return

#include "protheus.ch"

User Function CBRR013()
Local oReport

If TRepInUse()
	Pergunte("CBRR13",.T.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf
Return

Static Function ReportDef()
Local oReport
Local oSection
Local oBreak

oReport := TReport():New("CBRR13","Relatorio de Itens por aprovador","CBRR13",{|oReport| PrintReport(oReport)},"Itens por Aprovador")

oSection := TRSection():New(oReport,"Itens por Aprovador",{"SC7"})


TRCell():New(oSection,"AK_COD","SAK","COD.APROV")
TRCell():New(oSection,"AK_NOME","SAK","NOME.APROV")
TRCell():New(oSection,"C7_NUM","SC7","N.TITULO")
TRCell():New(oSection,"C7_DESCRI","SC7","DESCRICAO")
TRCell():New(oSection,"C7_OBS","SC7","OBS")
TRCell():New(oSection,"C7_TOTAL","SC7","VALOR")
TRCell():New(oSection,"C7_EMISSAO","SC7","DT.EMISSAO")
TRCell():New(oSection,"C7_DATPRF","SC7","DT.ENTREGA")




oBreak := TRBreak():New(oSection,oSection:Cell("AK_NOME"),)



TRFunction():New(oSection:Cell("C7_NUM"),NIL,"COUNT",oBreak)
TRFunction():New(oSection:Cell("C7_TOTAL"),NIL,"SUM",oBreak)

Return oReport

Static Function PrintReport(oReport)
Local oSection := oReport:Section(1)
Local cPart
Local cFiltro   := ""


//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
MakeSqlExpr(oReport:uParam)

oSection:BeginQuery()


BeginSql alias "QRYRR13"
	
	SELECT SAK.AK_COD,SAK.AK_NOME,SC7.C7_NUM,SC7.C7_DESCRI,SC7.C7_OBS,SC7.C7_TOTAL,SC7.C7_EMISSAO,SC7.C7_DATPRF
	FROM %table:SC7% SC7 ,%table:SCR% SCR,%table:SAK% SAK
	WHERE   C7_FILIAL = CR_FILIAL
	AND CR_USER = AK_USER
	AND C7_NUM = CR_NUM
	AND SC7.%notdel%
	AND C7_CONAPRO <> 'L'
	AND SCR.%notdel%
	AND CR_STATUS = '02'
	AND SC7.C7_EMISSAO  >= %exp:mv_par03%  AND SC7.C7_EMISSAO  <= %exp:mv_par04%
	AND SAK.AK_COD      >= %exp:mv_par05%  AND SAK.AK_COD      <= %exp:mv_par06%
	AND SC7.C7_NUM      >= %exp:mv_par07%  AND SC7.C7_NUM      <= %exp:mv_par08%
	
	
	GROUP BY SAK.AK_COD,SAK.AK_NOME,SC7.C7_NUM,SC7.C7_DESCRI,SC7.C7_OBS,SC7.C7_TOTAL,SC7.C7_EMISSAO,SC7.C7_DATPRF
	
	ORDER BY AK_COD
EndSql


/*
Prepara relatorio para executar a query gerada pelo Embedded SQL passando como
parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados
pela funcao MakeSqlExpr para serem adicionados a query
*/

oSection:EndQuery()


oSection:Print()
QRYRR13->( DBCloseArea() )
Return



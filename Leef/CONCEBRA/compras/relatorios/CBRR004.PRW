#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CBRR004   ºAutor  ³Rafael Barbosa      º Data ³  24/03/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio ue lista a retençao de impostos a Pagar          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CBRR04()
Local oReport

If TRepInUse()
	Pergunte("CBRR004",.T.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf
Return

Static Function ReportDef()
Local oReport
Local oSection
Local oBreak

oReport := TReport():New("CBRR04","Relatório de Duplicados","CBRR004",{|oReport| PrintReport(oReport)},"Permite gerar relatório de Titulos Duplicados")

oSection := TRSection():New(oReport,"Contas apagar",{"SE2"})

TRCell():New(oSection,"E2_NUM","SE2","N.TITULO")
TRCell():New(oSection,"E2_NATUREZ","SE2","NATUREZA")
TRCell():New(oSection,"E2_FORNECE","SE2","FORNECEDOR")
TRCell():New(oSection,"E2_PARCELA","SE2","PARCELA")
TRCell():New(oSection,"E2_LOJA","SE2","LOJA")
TRCell():New(oSection,"E2_EMISSAO","SE2","DT.EMISSAO")
TRCell():New(oSection,"E2_VENCREA","SE2","DT.VENC")
TRCell():New(oSection,"E2_VALOR","SE2","VALOR")


oBreak := TRBreak():New(oSection,oSection:Cell("E2_NUM"),"Total Titulos duplicados")

TRFunction():New(oSection:Cell("E2_FORNECE"),NIL,"COUNT",oBreak)
TRFunction():New(oSection:Cell("E2_VALOR"),NIL,"SUM",oBreak)

Return oReport

Static Function PrintReport(oReport)
Local oSection := oReport:Section(1)
Local cPart
Local cFiltro   := ""


//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
MakeSqlExpr(oReport:uParam)

oSection:BeginQuery()


BeginSql alias "QRYDULP"
	
	
SELECT  SE2.E2_MSFIL, E2_NUM,E2_PARCELA,E2_TIPO,SE2.E2_FORNECE,E2_LOJA, SE2.E2_VENCTO,SE2.E2_VALOR, COUNT(*)
	FROM SE2010 SE2  WHERE D_E_L_E_T_ = ' '
	AND SE2.E2_EMISSAO  >= %exp:mv_par01%  AND SE2.E2_EMISSAO <= %exp:mv_par02%
	GROUP BY  SE2.E2_MSFIL, E2_NUM,E2_PARCELA,E2_TIPO,SE2.E2_FORNECE,E2_LOJA,SE2.E2_VENCTO,SE2.E2_VALOR
	HAVING COUNT(*) > 1 
	
EndSql

/*
Prepara relatorio para executar a query gerada pelo Embedded SQL passando como
parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados
pela funcao MakeSqlExpr para serem adicionados a query
*/
oSection:EndQuery()


oSection:Print()

Return


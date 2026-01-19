#include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER050 ³ Autor ³ Rafael Barbosa     ³ Data ³ 10/10/16    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Concebra            ³Contato ³                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão da Relação de Dependentes                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±³Retorno   ³ NIL                                                        ³±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±³Menu      ³ Relatorios / Especificos / Relatorio Dependentes           ³±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function RGPER050()
Local oReport

If TRepInUse()
	Pergunte("RGPER050",.T.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf
Return

Static Function ReportDef()
Local oReport
Local oSection
Local oBreak

oReport := TReport():New("RGPER050","Relatório de Dependentes","RGPER050",{|oReport| PrintReport(oReport)},"Permite gerar Relatório de Dependentes")

oSection := TRSection():New(oReport,"Gestão de Pessoal",{"SRB"})

TRCell():New(oSection,"RB_FILIAL","SRB","FILIAL")
TRCell():New(oSection,"RB_MAT","SRB","MATRICULA")
TRCell():New(oSection,"RA_NOME","SRA","NOME TITULAR")
TRCell():New(oSection,"RB_COD","SRB","COD.DEP")
TRCell():New(oSection,"RB_NOME","SRB","NOME DEPENDENTE")
TRCell():New(oSection,"RB_GRAUPAR","SRB","G.PARENTESCO")
TRCell():New(oSection,"RB_SEXO","SRB","SEXO")
TRCell():New(oSection,"RB_DTNASC","SRB","DATA NASCIMENTO")
TRCell():New(oSection,"RB_LOCNASC","SRB","LOCAL NASCIS")


//oBreak := TRBreak():New(oSection,oSection:Cell("E2_NUM"),"Total Titulos duplicados")

//TRFunction():New(oSection:Cell("E2_FORNECE"),NIL,"COUNT",oBreak)
//TRFunction():New(oSection:Cell("E2_VALOR"),NIL,"SUM",oBreak)

Return oReport

Static Function PrintReport(oReport)
Local oSection := oReport:Section(1)
Local cPart
Local cFiltro   := ""


//Transforma parametros do tipo Range em expressao SQL para ser utilizada na query
MakeSqlExpr(oReport:uParam)

oSection:BeginQuery()

BeginSql alias "QRY"

SELECT  SRB.RB_FILIAL,RA_NOME,RB_MAT,RB_COD,RB_NOME,RB_GRAUPAR,RB_DTNASC,RB_SEXO,RB_LOCNASC
	FROM SRB010 SRB  
	INNER JOIN SRA010 SRA
	ON SRB.RB_FILIAL = SRA.RA_FILIAL 
	AND SRB.RB_MAT = SRA.RA_MAT
	AND SRB.D_E_L_E_T_ = SRA.D_E_L_E_T_
	WHERE SRA.RA_SITFOLH <> "D"
	AND SRB.RB_FILIAL  >= %exp:mv_par01%  AND SRB.RB_FILIAL <= %exp:mv_par02%
	AND SRB.RB_MAT >= %exp:mv_par03%  AND SRB.RB_MAT <= %exp:mv_par04% 
	ORDER BY SRB.RB_MAT, SRB.RB_FILIAL
	
EndSql 

/*
Prepara relatorio para executar a query gerada pelo Embedded SQL passando como
parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados
pela funcao MakeSqlExpr para serem adicionados a query
*/
oSection:EndQuery()


oSection:Print()

Return
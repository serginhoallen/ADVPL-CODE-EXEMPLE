//{IX} ================================================================================
//{IX} 000023 = User Function SPEED07(aBaixas)
//{IX} 000032 = Static Function ReportDef()
//{IX} 000057 = Static Function PrintReport(oReport)
//{IX} ================================================================================
#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                  ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED07.PRW                                                         ##
// Parâmetros: aBaixas                                                             ##
// ..........: > aBaixas: Array[][12] de títulos baixados no Protheus              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 10/01/2020                                                          ##
// Objetivo..: Programa responsavel por gerar relatório com relação dos títulos    ##
//           : baixados no Protheus .Chamada no Fonte SPEED06.                     ##
//           :                                                                     ##
// ##################################################################################
User Function SPEED07(aBaixas)
   Local oReport
   Private aListRel := Nil
   If ValType(aBaixas) == "A" .And. Len(aBaixas) > 0
      aListRel := aBaixas
      oReport := ReportDef()
      oReport:PrintDialog()
   EndIf
Return
Static Function ReportDef()
   Local oReport
   Local oSection1
   oReport   := TReport():New("SPEED07","Relação dos Títulos Baixados SPEED LEEF","RFAT040",{|oReport| PrintReport(oReport)},"Esta rotina tem por objetivo imprimir a relação dos Títulos Baixados")
   oSection1 := TRSection():New(oReport, "NFs - Títulos Baixados SPEED LEEF",{},{})
   oReport:SetLandscape()
   oReport:HideParamPage()
   oSection1:SetPageBreak(.F.)
   TRCell():New( oSection1, "_E1_FILIAL",  "   ", "Filial"    , PesqPict("SE1", "E1_FILIAL")  , TamSX3("E1_FILIAL")[01])
   TRCell():New( oSection1, "_E1_PREFIXO", "   ", "Prefixo"   , PesqPict("SE1", "E1_PREFIXO") , TamSX3("E1_PREFIXO")[01])
   TRCell():New( oSection1, "_E1_NUM",     "   ", "Numero"    , PesqPict("SE1", "E1_NUM")     , TamSX3("E1_NUM")[01])
   TRCell():New( oSection1, "_E1_PARCELA", "   ", "Parcela"   , PesqPict("SE1", "E1_PARCELA") , TamSX3("E1_PARCELA")[01])
   TRCell():New( oSection1, "_E1_TIPO",    "   ", "Tipo"      , PesqPict("SE1", "E1_TIPO")    , TamSX3("E1_TIPO")[01])
   TRCell():New( oSection1, "_E1_VALOR",   "   ", "Valor"     , PesqPict("SE1", "E1_VALOR")   , TamSX3("E1_VALOR")[01])
   TRCell():New( oSection1, "_E1_EMISSAO", "   ", "Emissão"   , PesqPict("SE1", "E1_EMISSAO") , TamSX3("E1_EMISSAO")[01])
   TRCell():New( oSection1, "_E1_VENCTO",  "   ", "Vencimento", PesqPict("SE1", "E1_VENCTO")  , TamSX3("E1_VENCTO")[01])
   TRCell():New( oSection1, "_E1_NUMBOR",  "   ", "Borderô"   , PesqPict("SE1", "E1_NUMBOR")  , TamSX3("E1_NUMBOR")[01])
   TRCell():New( oSection1, "_E1_CLIENTE", "   ", "Cliente"   , PesqPict("SE1", "E1_CLIENTE") , TamSX3("E1_CLIENTE")[01])
   TRCell():New( oSection1, "_A1_LOJA",    "   ", "Loja"      , PesqPict("SA1", "A1_LOJA")    , TamSX3("A1_LOJA")[01])
   TRCell():New( oSection1, "_A1_NOME",    "   ", "Nome"      , PesqPict("SA1", "A1_NOME")    , TamSX3("A1_NOME")[01])
   oSection1:Cell("_E1_VALOR"):SetHeaderAlign("RIGHT")
   oSection1:Cell("_E1_VALOR"):SetAlign("RIGHT")
   oReport:SetTotalText({|| "---> TOTAL :"  })
   TRFunction():New(oSection1:Cell("_E1_VALOR"),NIL,"SUM")
Return oReport
Static Function PrintReport(oReport)
   Local oSection1 := oReport:Section(1)
   Local nI        := 0
   oReport:SetMeter(Len(aListRel))
   oSection1:Init()
   For nI := 1 to Len(aListRel)
      If oReport:Cancel()
         Exit
      EndIf
      oReport:IncMeter()
      oSection1:Cell("_E1_FILIAL"):SetValue(aListRel[nI][1])
      oSection1:Cell("_E1_PREFIXO"):SetValue(aListRel[nI][2])
      oSection1:Cell("_E1_NUM"):SetValue(aListRel[nI][3])
      oSection1:Cell("_E1_PARCELA"):SetValue(aListRel[nI][4])
      oSection1:Cell("_E1_TIPO"):SetValue(aListRel[nI][5])
      oSection1:Cell("_E1_VALOR"):SetValue(aListRel[nI][6])
      oSection1:Cell("_E1_EMISSAO"):SetValue(aListRel[nI][7])
      oSection1:Cell("_E1_VENCTO"):SetValue(aListRel[nI][8])
      oSection1:Cell("_E1_NUMBOR"):SetValue(aListRel[nI][9])
      oSection1:Cell("_E1_CLIENTE"):SetValue(aListRel[nI][10])
      oSection1:Cell("_A1_LOJA"):SetValue(aListRel[nI][11])
      oSection1:Cell("_A1_NOME"):SetValue(aListRel[nI][12])
      oSection1:PrintLine()
   Next nI
   oSection1:Finish()
Return

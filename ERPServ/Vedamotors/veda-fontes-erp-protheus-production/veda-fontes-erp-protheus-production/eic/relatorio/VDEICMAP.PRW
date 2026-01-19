#Include "Average.ch"
#Include "EICRMAPA.ch"

/*
Programa   : EICRMAPA
Objetivo   : Relatório - Mapa de Importação
Autor      : Saimon Vinicius Gava
Data/Hora  : 18/11/2009 17:25:07
*/

/*
Funcao     : EICRMAPA()
Parametros : Nenhum
Retorno    :
Objetivos  : Chamada do Menu para a Criação do Relatório Mapa de Importação
Autor      : Saimon Vinicius Gava
Data/Hora  : 18/11/2009 17:25:07
*/
*-----------------------------*
User Function VDEICMAP()
*-----------------------------*
Local oReport

#IFDEF TOP
	If FindFunction("TRepInUse") .And. TRepInUse()
		oReport := ReportDef()
		oReport:PrintDialog()
	Else
		Aviso(STR0009,STR0002,{STR0003}) //"Nao disponivel"###"Esta funcionalidade so esta disponivel para os relatorios personalizaveis"###"Fechar"
	Endif
#ELSE
	Aviso(STR0009,STR0004,{STR0003}) //"Nao disponivel"###"Esta funcionalidade so esta disponivel para uso com bancos de dados relacionais"###"Fechar"
#ENDIF

Return .F.

Static Function ReportDef()
Local oReport
Local oSection1, oSection2, oBreak1
Local cAliasQry1 := GetNextAlias()
Local nTamanho:=AvSx3("W3_COD_I",3)
oReport := TReport():New("VDEICMAP",STR0001,"EICRMAPA",;  //"Relacao de faturas"
{|oReport| ReportPrint(oReport,cAliasQry1)},STR0006) //"Este programa ira emitir a Relacao das faturas a pagar, e o detalhe dos titulos que compoem cada fatura. "

oReport:SetPortrait(.T.)

Pergunte(oReport:uParam,.T.)

oSection1 := TRSection():New(oReport,/*STR0007*/,{"SW2","SW3","SW4","SW5","SW6","SW7","SW8","SW9","SWN","SF1","SWP"}, )

TRCell():New(oSection1,"W2_PO_NUM" ,"SW2",STR0010,,AvSx3("W2_PO_NUM",AV_TAMANHO),.T.,{|| (cAliasQry1)->W2_PO_NUM})
TRCell():New(oSection1,"W2_PO_DT"  ,"SW2","Data P.O",,AvSx3("W2_PO_DT",AV_TAMANHO),.T.,{|| (cAliasQry1)->W2_PO_DT})
TRCell():New(oSection1,"W2_MOEDA"  ,"SW2",STR0011,,AvSx3("W2_MOEDA",AV_TAMANHO),.F.,{|| (cAliasQry1)->W2_MOEDA})
TRCell():New(oSection1,"W3_COD_I"  ,"SW3",,,AvSx3("W3_COD_I",AV_TAMANHO),.F.,{|| (cAliasQry1)->W3_COD_I})
TRCell():New(oSection1,"W3_PART_N" ,"SW3","Part-Number",,,.F.,{|| (cAliasQry1)->W3_PART_N})
TRCell():New(oSection1,"W3_QTDE"   ,"SE2","Qtde P.O.",,,.F.,{|| (cAliasQry1)->W3_QTDE})
TRCell():New(oSection1,"W3_PRECO"  ,"SE2","Preco Unit. P.O.",,,.F.,{|| (cAliasQry1)->W3_PRECO})
TRCell():New(oSection1,"W3_DT_EMB"  ,"SW3","Dt Emb. Prevista",,,.F.,{|| (cAliasQry1)->W3_DT_EMB})
TRCell():New(oSection1,"W3_DT_ENTR" ,"SW3","Dt Entr. Prevista",,,.F.,{|| (cAliasQry1)->W3_DT_ENTR})
TRCell():New(oSection1,"W8_INVOICE" ,"SW8","Nro Invoice",,,.F.,{|| (cAliasQry1)->W8_INVOICE})
TRCell():New(oSection1,"W8_QTDE"    ,"SW5","Qtde Invoice",,,.F.,{|| (cAliasQry1)->W8_QTDE})
TRCell():New(oSection1,"W8_PRECO"   ,"SW5","Preco Invoice",,,.F.,{|| (cAliasQry1)->W8_PRECO})
TRCell():New(oSection1,"W6_DT_EMB"  ,"SW6","Dt. Emb. Realizada",,AvSx3("W6_DT_EMB",AV_TAMANHO),.F.,{|| (cAliasQry1)->W6_DT_EMB})  // GFP - 29/03/2012 - Ajuste no tamanho de datas
TRCell():New(oSection1,"W6_CHEG"    ,"SW6","Dt Atracacao",,AvSx3("W6_CHEG",AV_TAMANHO),.F.,{|| (cAliasQry1)->W6_CHEG})  // GFP - 29/03/2012 - Ajuste no tamanho de datas
TRCell():New(oSection1,"WN_DOC"     ,"SWN","Doc. Entrada",,AvSx3("WN_DOC",AV_TAMANHO)+AvSx3("WN_SERIE",AV_TAMANHO)+1,.F.,{|| (cAliasQry1)->WN_DOC+"-"+(cAliasQry1)->WN_SERIE})
TRCell():New(oSection1,"WN_QUANT"   ,"SWN","Qtde Doc. Entrada",,,.F.,{|| (cAliasQry1)->WN_QUANT})
TRCell():New(oSection1,"B1_GRUPO"   ,"SB1","Grupo",,AvSx3("B1_GRUPO",AV_TAMANHO),.F.,{|| (cAliasQry1)->B1_GRUPO})
TRCell():New(oSection1,"nQtdRec"    ,"SC7","Quant.Receber",,AvSx3("C7_QUANT",AV_TAMANHO),.F.,{|| If(Empty((cAliasQry1)->C7_RESIDUO),IIF((cAliasQry1)->C7_QUANT-(cAliasQry1)->C7_QUJE<0,0,(cAliasQry1)->C7_QUANT-(cAliasQry1)->C7_QUJE),0)})

/*
TRCell():New(oSection1,"W6_HAWB"   ,"SW6",STR0013,,,.F.,{|| (cAliasQry1)->W6_HAWB})
TRCell():New(oSection1,"W6_VIA_TRA","SW6",STR0014,,AvSx3("W6_VIA_TRA",AV_TAMANHO),.F.,{|| (cAliasQry1)->W6_VIA_TRA})
TRCell():New(oSection1,"W6_ORIGEM" ,"SW6",STR0015,,AvSx3("W6_ORIGEM",AV_TAMANHO),.F.,{|| (cAliasQry1)->W6_ORIGEM})
TRCell():New(oSection1,"W6_DEST"   ,"SW6",STR0016,,,.F.,{|| (cAliasQry1)->W6_DEST})
TRCell():New(oSection1,"W6_DTREG_D","SW6",STR0018 ,,14,.F.,{|| (cAliasQry1)->W6_DTREG_D})  // GFP - 29/03/2012 - Ajuste no tamanho de data
TRCell():New(oSection1,"W6_DI_NUM" ,"SW6",STR0019	,,Len(Transform(Space(AvSx3("W6_DI_NUM",AV_TAMANHO)),AvSx3("W6_DI_NUM",AV_PICTURE))),.F.,{|| (cAliasQry1)->W6_DI_NUM})
TRCell():New(oSection1,"F1_EMISSAO","SF1",STR0022,,,.F.,{|| (cAliasQry1)->F1_EMISSAO})
TRCell():New(oSection1,"WN_QUANT"  ,"SWN",,,,.F.,{|| (cAliasQry1)->WN_QUANT})
*/
oSection1:SetTotalInLine(.T.)

Return oReport


/*
Funcao     : ReportPrint()
Parametros : Nenhum
Retorno    :
Objetivos  :
Autor      : Saimon Vinicius Gava
Data/Hora  : 18/11/2009 17:25:07
*/
Static Function ReportPrint(oReport,cAliasQry1)
Private oSection1 := oReport:Section(1)
Private oSection2 := oReport:Section(2)
Private cParam:=""
Private lParam:=.F. //LGS-23/05/2014
Private cBreak := "" //LRS
Private _nLin := 0

If !Empty(MV_PAR01)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_IMPORT = '"+mv_par01+"'"
EndIf
If !Empty(MV_PAR02)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_FORN = '"+mv_par02 + "'"
EndIf
If !Empty(MV_PAR03)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_MOEDA = '"+mv_par03+"'"
EndIf
If !Empty(MV_PAR04)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_PO_NUM ='"+mv_par04+"'"
EndIf
If !Empty(MV_PAR05)
   cParam += If(!Empty(cParam)," AND ","")+" SW3.W3_COD_I = '"+mv_par05+"'"
EndIf
If !Empty(MV_PAR06)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_PO_DT > '"+dToS(mv_par06)+"'"
EndIf
If !Empty(MV_PAR07)
   cParam += If(!Empty(cParam)," AND ","")+" SW2.W2_PO_DT < '"+DToS(mv_par07)+"'"
EndIf

If !Empty(cParam)
   cParam := "%WHERE" + cParam //+ " ORDER BY SW2.W2_IMPORT%"
EndIf

If(ExistBlock("EICRMAPA"),ExecBlock("EICRMAPA",.F.,.F.,"PE_SUMARIZA"),)  //LGS-03/12/2013 - P.E. PARA SUMARIZAR RELATORIO.

//LGS-23/05/2014
If !lParam
   If !Empty(cParam)
      cParam += " ORDER BY SW2.W2_IMPORT%"
   Else
      cParam := "%ORDER BY SW2.W2_IMPORT%"
   EndIf
EndIf

// SW0 e SW1 - referente à solicitação de importação- cabeçalho e item
// SW2 e SW3 - referente ao PO - cabeçalho e item
// SW4 e SW5 - referente à licensa de importação - cabeçalho e itens
// SW6 e SW7 - referente a declaração e importação - cabeçalho e item
// SW8 e SW9 - referente às invoices - cabeçalho e item

oSection1:BeginQuery()

	BeginSql Alias cAliasQry1

		SELECT	SW2.W2_PO_NUM,SW2.W2_PO_DT,SW2.W2_FORN,SW2.W2_MOEDA,SW3.W3_COD_I,SW3.W3_PART_N,
				SW3.W3_QTDE,SW3.W3_PRECO,SW2.W2_IMPORT,SW8.W8_INVOICE,SW6.W6_DT_EMB,SW6.W6_CHEG,W3_DT_ENTR,
				SWN.WN_DOC, SWN.WN_SERIE, SWN.WN_QUANT,SW8.W8_QTDE, SB1.B1_GRUPO,SW8.W8_PRECO,W3_DT_EMB,
				SC7.C7_RESIDUO, SC7.C7_QUANT, SC7.C7_QUJE
		FROM  %table:SW2% SW2 
			 INNER JOIN %table:SW3% SW3 ON SW3.W3_PO_NUM = SW2.W2_PO_NUM 
					AND SW3.%NotDel% 
					AND SW2.%NotDel%
					AND SW3.W3_SEQ = 0 
					AND SW2.W2_FILIAL = %xFilial:SW2% 
					AND SW3.W3_FILIAL = %xFilial:SW3%
		     LEFT OUTER JOIN %table:SB1% SB1 ON SW3.W3_COD_I  = SB1.B1_COD 
					AND SB1.B1_FILIAL = %xFilial:SB1%
		     LEFT OUTER JOIN %table:SW8% SW8 on SW8.W8_COD_I  = SW3.W3_COD_I 
					AND SW8.W8_POSICAO = SW3.W3_POSICAO 
					AND SW8.W8_PO_NUM = SW3.W3_PO_NUM 
					AND SW8.W8_FORN = SW2.W2_FORN 
					AND SW8.%NotDel%
					AND SW8.W8_FILIAL = %xFilial:SW8%
		     LEFT OUTER JOIN %table:SW6% SW6 ON SW6.W6_HAWB   = SW8.W8_HAWB 
					AND SW6.%NotDel%
					AND SW6.W6_FILIAL = %xFilial:SW6%
		     LEFT OUTER JOIN %table:SWN% SWN ON SWN.WN_HAWB   = SW8.W8_HAWB  
					AND SWN.WN_PO_EIC = SW3.W3_PO_NUM 
					AND SWN.WN_PRODUTO = SW3.W3_COD_I 
					AND SWN.WN_HAWB = SW8.W8_HAWB 
					AND SWN.WN_INVOICE = SW8.W8_INVOICE 
					AND SWN.WN_FORNECE = SW2.W2_FORN 
					AND SWN.WN_TIPO_NF IN ('1','3','5') 
					AND SWN.%NotDel% 
					AND SWN.WN_FILIAL = %xFilial:SWN%
			 LEFT OUTER JOIN %table:SC7% SC7 ON SWN.WN_PO_EIC = SC7.C7_PO_EIC
					AND SWN.%NotDel%
					AND SC7.%NotDel%
					AND SWN.WN_PRODUTO = SC7.C7_PRODUTO
					AND SC7.C7_FILIAL = %xFilial:SC7%
					
					%Exp:cParam%
	EndSql

oSection1:EndQuery()

oBreak1   := TRBreak():New( oSection1, {|| (cAliasQry1)->(W2_IMPORT + W2_FORN)},,.F.) // "Importador"

WHILE (cAliasQry1)->(!EOF())
oSection1:Init()
oReport:IncMeter((cAliasQry1)->(LastRec()))

		IF (cAliasQry1)->(W2_IMPORT + W2_FORN) <> cBreak
			cBreak:= (cAliasQry1)->(W2_IMPORT + W2_FORN)
			oReport:SkipLine(1)
			oReport:PrintText(STR0005+(cAliasQry1)->(W2_IMPORT)+STR0007 + STR0008 +(cAliasQry1)->(W2_FORN))
		    oReport:SetMeter((cAliasQry1)->(LastRec()))
		EndIF

oSection1:PRINTLINE()
(cAliasQry1)->(DBSKIP())
_nLin := _nLin + 1
ENDDO
alert("Registros lidos: " + str(_nLin))

/*
oBreak1   := TRBreak():New( oSection1, {|| (cAliasQry1)->(W2_IMPORT + W2_FORN)},,.F.) // "Importador"
oBreak1:bOnBreak:={||oReport:SkipLine(2),oReport:PrintText(if((cAliasQry1)->(!EOF()),STR0005+(cAliasQry1)->(W2_IMPORT)+STR0007 + STR0008 +(cAliasQry1)->(W2_FORN),""),,)}
oReport:SetMeter((cAliasQry1)->(LastRec()))

WHILE (cAliasQry1)->(!EOF())
	oSection1:Init()
    oReport:IncMeter((cAliasQry1)->(LastRec()))
	oSection1:PRINTLINE()
    (cAliasQry1)->(DBSKIP())
ENDDO
*/
oSection1:Finish()
Return

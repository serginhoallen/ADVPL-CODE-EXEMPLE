#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "MATR650.CH" 
#Include "FIVEWIN.Ch"

User Function MINU003()
Local oReport
If  TRepInUse()
	Pergunte("MIN002",.F.)
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	U_XRDESP()
EndIf
Return

Static Function ReportDef()
Local oReport
Local cAliasQry := GetNextAlias()

//³Criacao do componente de impressao                                      ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³

oReport := TReport():New("MINU003","RELATORIO DE MINUTAS","MIN002", {|oReport| ReportPrint(oReport,cAliasQry)},"Impressao Relacao das Notas Fiscais para as Transportadoras")	
oReport:SetPortrait() 
oReport:SetTotalInLine(.F.)
Pergunte("MIN002",.F.)
oNFTransp := TRSection():New(oReport,"Notas Fiscais",{"SZC","SZD","SA4"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Relacao das Notas Fiscais para as Transportadoras"	
oNFTransp:SetTotalInLine(.F.)
TRCell():New(oNFTransp,"ZC_NUMERO"						,"SZC"		,"Minuta"				,PesqPict("SZC","ZC_NUMERO")	,TamSx3("ZC_NUMERO"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZC_NUMERO										})	// "Minuta"
TRCell():New(oNFTransp,"ZC_EMISSAO"						,"SZC"		,"Emissao"				,PesqPict("SZC","ZC_EMISSAO")	,TamSx3("ZC_EMISSAO"	)[1]	,/*lPixel*/,{|| (cAliasQry)->ZC_EMISSAO										})	// "Data Emissao"
TRCell():New(oNFTransp,"ZD_DOC"							,"SZD"		,RetTitle("ZD_DOC")		,PesqPict("SZD","ZD_DOC")		,TamSx3("ZD_DOC"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_DOC 										})	// Numero da Nota Fiscal
TRCell():New(oNFTransp,"ZD_SERIE"						,"SZD"		,RetTitle("ZD_SERIE")	,PesqPict("SZD","ZD_SERIE")		,TamSx3("ZD_SERIE"		)[1]	,/*lPixel*/,{|| Alltrim((cAliasQry)->ZD_SERIE)								})	// Serie
TRCell():New(oNFTransp,"ZD_VOLUME"						,"SZD"		,STR0023				,PesqPict("SZD","ZD_VOLUME")	,TamSx3("ZD_VOLUME"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_VOLUME 										})	// "Volume"
TRCell():New(oNFTransp,"ZD_CODCLI"						,cAliasQry	,"Cod.Cli"				,PesqPict("SZD","ZD_CODCLI")	,TamSx3("ZD_CODCLI"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_CODCLI 										})	// "Cod.Cliente "
TRCell():New(oNFTransp,"ZD_NOMCLI"						,cAliasQry	,"Cliente"				,PesqPict("SA1","A1_NOME")		,TamSx3("A1_NOME"		)[1]	,/*lPixel*/,{|| alltrim((cAliasQry)->ZD_NOMCLI)								})	// "N o m e  do  C l i e n t e"
TRCell():New(oNFTransp,"ZD_VALBRUT"						,"SZD"		,RetTitle("ZD_VALBRUT")	,PesqPict("SZD","ZD_VALBRUT")	,TamSx3("ZD_VALBRUT"	)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_VALBRUT										})	// Valor Bruto
TRCell():New(oNFTransp,"MUNICIPIO"						,cAliasQry	,"Municipio"			,PesqPict("SA1","A1_MUN")		,TamSx3("A1_MUN"		)[1]	,/*lPixel*/,{|| alltrim((cAliasQry)->MUNICIPIO)							 	})	// "Municipio"
TRCell():New(oNFTransp,"ESTADO"							,cAliasQry	,"UF"					,PesqPict("SA1","A1_EST")		,TamSx3("A1_EST"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ESTADO											})	// Estado
TRCell():New(oNFTransp,"ZD_PBRUTO"						,"SZD"		,RetTitle("ZD_PBRUTO")	,PesqPict("SZD","ZD_PBRUTO")	,TamSx3("ZD_PBRUTO"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_PBRUTO 										})	// Peso Bruto
TRCell():New(oNFTransp,"A4_NREDUZ"						,cAliasQry	,"Transportadora"		,PesqPict("SA4","A4_NREDUZ")	,TamSx3("A4_NREDUZ"		)[1]	,/*lPixel*/,{|| alltrim((cAliasQry)->A4_NREDUZ)								})	// Nome Reduzido Transportadora


TRFunction():New(oNFTransp:Cell("ZD_DOC"		),/* cID */,"COUNT"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_VOLUME"	    ),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_VALBRUT"	),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_PBRUTO"		),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho no top da pagina                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):SetHeaderPage()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta Pagina na Quebra da Secao                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oNFTransp:SetPageBreak(.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Trsnsportadora                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRPosition():New(oReport:Section(1),"SA4",1,{|| xFilial("SA4")+SZC->ZC_TRANSP})
Return(oReport)

Static Function ReportPrint(oReport,cAliasQry)
Local cTransp 	:= ""
Local cQuery    := ""
Pergunte("MIN002",.F.)
cQuery += " SELECT SZC.ZC_TRANSP, SZC.ZC_NUMERO, CONVERT(varchar(10),CAST( SZC.ZC_EMISSAO AS date),103) ZC_EMISSAO,SZD.ZD_TIPO,SZD.ZD_DOC,SZD.ZD_SERIE,"
cQuery += " SZD.ZD_CODCLI,SZD.ZD_VOLUME,SZD.ZD_VALBRUT,SZD.ZD_PBRUTO, "
/* Busca nome  verificando se é devolucao para fornecedor */
cQuery += " CASE SZD.ZD_TIPO WHEN 'D' THEN "
cQuery += "   (SELECT A2_NOME FROM " +RetSqlName("SA2") + " AS SA2 WHERE (SA2.D_E_L_E_T_ = ' ') AND (SA2.A2_COD = SZD.ZD_CODCLI))"
cQuery += " ELSE "
cQuery += "   (SELECT A1_NOME FROM " +RetSqlName("SA1") + " AS SA1 WHERE (SA1.D_E_L_E_T_ = ' ') AND (SA1.A1_COD = SZD.ZD_CODCLI)) "
cQuery += " END AS ZD_NOMCLI, "
/* Busca Municipio  verificando se é devolucao para fornecedor */
cQuery += " CASE SZD.ZD_TIPO WHEN 'D' THEN "
cQuery += "   (SELECT A2_MUN FROM " +RetSqlName("SA2") + " AS SA2 WHERE (SA2.D_E_L_E_T_ = ' ') AND (SA2.A2_COD = SZD.ZD_CODCLI))"
cQuery += " ELSE "
cQuery += "   (SELECT A1_MUN FROM " +RetSqlName("SA1") + " AS SA1 WHERE (SA1.D_E_L_E_T_ = ' ') AND (SA1.A1_COD = SZD.ZD_CODCLI)) "
cQuery += " END AS MUNICIPIO, "
/* Busca Estado  verificando se é devolucao para fornecedor */
cQuery += " CASE SZD.ZD_TIPO WHEN 'D' THEN "
cQuery += "   (SELECT A2_EST FROM " +RetSqlName("SA2") + " AS SA2 WHERE (SA2.D_E_L_E_T_ = ' ') AND (SA2.A2_COD = SZD.ZD_CODCLI))"
cQuery += " ELSE "
cQuery += "   (SELECT A1_EST FROM " +RetSqlName("SA1") + " AS SA1 WHERE (SA1.D_E_L_E_T_ = ' ') AND (SA1.A1_COD = SZD.ZD_CODCLI)) "
cQuery += " END AS ESTADO, "
cQuery += " SA4.A4_NOME, "
cQuery += " SA4.A4_NREDUZ "
cQuery += " FROM " + RetSqlName("SZC") + " SZC  "
cQuery += " LEFT JOIN " + RetSqlName("SZD") + " SZD ON SZD.ZD_NUMERO = SZC.ZC_NUMERO "
cQuery += " LEFT JOIN " + RetSqlName("SA4") + " SA4 ON SA4.A4_COD = SZC.ZC_TRANSP "
cQuery += " WHERE SZC.ZC_EMISSAO >='" + DTOS(mv_par06) + "' AND SZC.ZC_EMISSAO<='" + DTOS(mv_par07)+ "' "
cQuery += " AND SZC.ZC_TRANSP >= '" + mv_par01 + "'  AND SZC.ZC_TRANSP <='" + mv_par02 + "' "
cQuery += " AND SZD.ZD_DOC >= '"+mv_par03+"' AND SZD.ZD_DOC <= '"+mv_par04+"' "
cQuery += " AND SZC.D_E_L_E_T_ = ' ' AND SZD.D_E_L_E_T_ = ' ' AND SA4.D_E_L_E_T_ = ' ' " 
cQuery += " ORDER BY SZC.ZC_TRANSP,SZC.ZC_NUMERO,SZD.ZD_DOC,SZD.ZD_SERIE "
cQuery := ChangeQuery(cQuery)
oReport:Section(1):BeginQuery() 
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
// TcQuery cQuery New Alias &cAliasQry
oReport:Section(1):EndQuery()
oReport:SetMeter((cAliasQry)->(LastRec()))
dbSelectArea(cAliasQry)
oReport:Section(1):Init()
While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) 
	cTransp := (cAliasQry)->ZC_TRANSP
	cNTrnasp := (cAliasQry)->A4_NOME
	oReport:PrintText("Transportadora: " + (cAliasQry)->ZC_TRANSP + " - " + (cAliasQry)->A4_NOME)	// "Transportadora"
	oReport:SkipLine()
	dbSelectArea(cAliasQry)	
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())  .And. (cAliasQry)->ZC_TRANSP = cTransp 
		/*		
		If !(cAliasQry)->ZD_TIPO $ "DB"
			TRPosition():New(oReport:Section(1),"SA1",1,{|| xFilial("SA1")+(cAliasQry)->ZD_CODCLI })
		Else
			TRPosition():New(oReport:Section(1),"SA2",1,{|| xFilial("SA2")+(cAliasQry)->ZD_CODCLI })
		Endif	
		*/	
		oReport:Section(1):PrintLine()
		dbSelectArea(cAliasQry)
		dbSkip()
		oReport:IncMeter()
	End

	oReport:Section(1):SetTotalText("Total Transportadora: " + cTransp + " - " + cNTrnasp )	// "Total da Transportadora"
	oReport:Section(1):Finish()
	// Forca salto de pagina no fim da secao
	oReport:nrow := 5000			
	oReport:skipLine()
	oReport:Section(1):Init()
End
oReport:Section(1):SetPageBreak(.T.)
(cAliasQry)->(dbCloseArea())
Return

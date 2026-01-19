#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "MATR650.CH" 
#Include "FIVEWIN.Ch"

/*
		#define STR0001 If( cPaisLoc $ "ANG|PTG", "Este programa irá emitir a relação de facturas por", "Este programa ira emitir a relacao de notas fiscais por" )
		#define STR0002 If( cPaisLoc $ "ANG|PTG", "Ordem De Transportadora.", "ordem de Transportadora." )
		#define STR0003 If( cPaisLoc $ "ANG|PTG", "Código de barras", "Zebrado" )
		#define STR0004 If( cPaisLoc $ "ANG|PTG", "Administração", "Administracao" )
		#define STR0005 If( cPaisLoc $ "ANG|PTG", "Relação Das Facturas Para As Transportadoras", "Relacao das Notas Fiscais para as Transportadoras" )
		#define STR0006 If( cPaisLoc $ "ANG|PTG", "Relação Das Facturas Para As Transportadoras", "RELACAO DAS NOTAS FISCAIS PARA AS TRANSPORTADORAS" )
		#define STR0007 If( cPaisLoc $ "ANG|PTG", "REC.DEP  |EMPRESA FACTURA          VOLUME  N O M E  D O  C L I E N T E QUANTIDADE           VALOR  CONCELHO        DT  PESO BRUTO ", "REC.DEP  |EMPRESA N.FISCAL          VOLUME  N O M E  D O  C L I E N T E QUANTIDADE           VALOR  MUNICIPIO        UF  PESO BRUTO " )
		#define STR0008 If( cPaisLoc $ "ANG|PTG", "Data Hora|", "DATA HORA|" )
		#define STR0009 If( cPaisLoc $ "ANG|PTG", "A Seleccionar Registos...", "Selecionando Registros..." )
		#define STR0010 If( cPaisLoc $ "ANG|PTG", "Cancelado Pelo Operador", "CANCELADO PELO OPERADOR" )
		#define STR0011 If( cPaisLoc $ "ANG|PTG", "Total ------->", "TOTAL ------->" )
		#define STR0012 If( cPaisLoc $ "ANG|PTG", "REC.DEP  |EMPRESA FACTURA           VOLUME NOME DO CLIENTE/FORNECEDOR  QUANTIDADE           VALOR  CONCELHO        DT  PESO BRUTO", "REC.DEP  |EMPRESA N.FISCAL           VOLUME NOME DO CLIENTE/FORNECEDOR  QUANTIDADE           VALOR  MUNICIPIO        UF  PESO BRUTO" )
		#define STR0013 If( cPaisLoc $ "ANG|PTG", "Relação das facturas para as transportadoras", "Relacao das Notas Fiscais para as Transportadoras" )
		#define STR0014 If( cPaisLoc $ "ANG|PTG", "Este programa irá emitir a relação de facturas por", "Este programa ira emitir a relacao de notas fiscais por" )
		#define STR0015 If( cPaisLoc $ "ANG|PTG", "Ordem De Transportadora.", "ordem de Transportadora." )
		#define STR0016 "Data Hora"
		#define STR0017 "    |    | "
		#define STR0018 If( cPaisLoc $ "ANG|PTG", "N o m e  do  c l i e n t e", "N o m e  do  C l i e n t e" )
		#define STR0019 "Quantidade"
		#define STR0020 If( cPaisLoc $ "ANG|PTG", "Concelho", "Municipio" )
		#define STR0021 If( cPaisLoc $ "ANG|PTG", "Total Da Transportadora", "Total da Transportadora" )
		#define STR0022 "Transportadora"
		#define STR0023 "Volume"
		#define STR0024 "Notas Fiscais"
*/

User Function MINU002()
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("MINU002","RELATORIO MINUTAS","MIN002", {|oReport| ReportPrint(oReport,cAliasQry)},"Impressao Relacao das Notas Fiscais para as Transportadoras")	
oReport:SetPortrait() 
oReport:SetTotalInLine(.F.)
Pergunte("MIN002",.F.)
oNFTransp := TRSection():New(oReport,"Notas Fiscais",{cAliasQry} )	// "Relacao das Notas Fiscais para as Transportadoras"	
oNFTransp:SetTotalInLine(.F.)
TRCell():New(oNFTransp,"CTEXTO"							,/*Tabela*/ ,STR0016				,/*Picture*/					,11								,/*lPixel*/,{|| STR0017															})	// "Data Hora"
TRCell():New(oNFTransp,"ZD_DOC"							,cAliasQry	,RetTitle("ZD_DOC")		,PesqPict("SZD","ZD_DOC")		,TamSx3("ZD_DOC"		)[1]+5	,/*lPixel*/,{|| (cAliasQry)->ZD_DOC 											})	// Numero da Nota Fiscal
TRCell():New(oNFTransp,"ZD_SERIE"						,cAliasQry	,RetTitle("ZD_SERIE")	,PesqPict("SZD","ZD_SERIE")		,TamSx3("ZD_SERIE"		)[1]	,/*lPixel*/,{|| Alltrim((cAliasQry)->ZD_SERIE)									})	// Serie
TRCell():New(oNFTransp,"ZD_VOLUME"						,cAliasQry	,STR0023				,PesqPict("SZD","ZD_VOLUME")	,TamSx3("ZD_VOLUME"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_VOLUME 											})	// "Volume"
TRCell():New(oNFTransp,"CNOME"							,/*Tabela*/	,STR0018				,PesqPict("SA1","A1_NOME")		,TamSx3("A1_NOME"		)[1]	,/*lPixel*/,{|| IIF((cAliasQry)->ZD_TIPO $ "NCIP",SA1->A1_NOME,SA2->A2_NOME) 	})	// "N o m e  do  C l i e n t e"
TRCell():New(oNFTransp,"ZD_VALBRUT"						,cAliasQry	,RetTitle("ZD_VALBRUT")	,PesqPict("SZD","ZD_VALBRUT")	,TamSx3("ZD_VALBRUT"	)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_VALBRUT											})	// Valor Bruto
TRCell():New(oNFTransp,"CMUN"							,/*Tabela*/ ,STR0020				,PesqPict("SA1","A1_MUN")		,TamSx3("A1_MUN"		)[1]	,/*lPixel*/,{|| IIF((cAliasQry)->ZD_TIPO $ "NCIP",SA1->A1_MUN,SA2->A2_MUN) 		})	// "Municipio"
TRCell():New(oNFTransp,"CEST"							,/*Tabela*/	,RetTitle("A1_EST")		,PesqPict("SA1","A1_EST")		,TamSx3("A1_EST"		)[1]	,/*lPixel*/,{|| IIF((cAliasQry)->ZD_TIPO $ "NCIP",SA1->A1_EST,SA2->A2_EST) 		})	// Estado
TRCell():New(oNFTransp,"ZD_PBRUTO"						,cAliasQry	,RetTitle("ZD_PBRUTO")	,PesqPict("SZD","ZD_PBRUTO")	,TamSx3("ZD_PBRUTO"		)[1]	,/*lPixel*/,{|| (cAliasQry)->ZD_PBRUTO 											})	// Peso Bruto

TRFunction():New(oNFTransp:Cell("ZD_DOC"		),/* cID */,"COUNT"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_VOLUME"	    ),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_VALBRUT"	),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oNFTransp:Cell("ZD_PBRUTO"		),/* cID */,"SUM"	,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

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
cQuery += " SELECT SZC.ZC_TRANSP, SZC.ZC_NUMERO, SZC.ZC_EMISSAO,ZC_NOMTRA ,SZD.ZD_TIPO,SZD.ZD_DOC,ZD_SERIE,"
cQuery += " SZD.ZD_CODCLI,SZD.ZD_VOLUME,SZD.ZD_VALBRUT,SZD.ZD_PBRUTO "
cQuery += " FROM " + RetSqlName("SZC") + " SZC LEFT JOIN "
cQuery += " " + RetSqlName("SZD") + " SZD 	ON SZD.ZD_NUMERO = SZC.ZC_NUMERO "
cQuery += " WHERE SZC.ZC_EMISSAO >='" + DTOS(mv_par06) + "' AND SZC.ZC_EMISSAO<='" + DTOS(mv_par07)+ "' "
cQuery += " AND SZC.ZC_TRANSP >= '" + mv_par01 + "'  AND SZC.ZC_TRANSP <='" + mv_par02 + "' "
cQuery += " AND SZD.ZD_DOC >= '"+mv_par03+"' AND SZD.ZD_DOC <= '"+mv_par04+"' "
cQuery += " AND SZC.D_E_L_E_T_ = ' ' AND SZD.D_E_L_E_T_ = ' ' " 
cQuery += " ORDER BY SZC.ZC_TRANSP,SZD.ZD_DOC,SZD.ZD_SERIE "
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
	dbSelectArea("SA4") 
	dbSetOrder(1)
	dbSeek(xFilial("SA4")+cTransp)
	oReport:PrintText("Transportadora: " + (cAliasQry)->ZC_TRANSP + " - " + SA4->A4_NOME)	// "Transportadora"
	oReport:SkipLine()
	dbSelectArea(cAliasQry)	
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())  .And. ZC_TRANSP = cTransp 
		nQuant:=0
		If !(cAliasQry)->ZD_TIPO $ "DB"
			TRPosition():New(oReport:Section(1),"SA1",1,{|| xFilial("SA1")+(cAliasQry)->ZD_CODCLI })
		Else
			TRPosition():New(oReport:Section(1),"SA2",1,{|| xFilial("SA2")+(cAliasQry)->ZD_CODCLI })
		Endif	
		oReport:Section(1):PrintLine()
		dbSelectArea(cAliasQry)
		dbSkip()
		oReport:IncMeter()
	End
	oReport:Section(1):SetTotalText("Total da Transportadora: " + cTransp)	// "Total da Transportadora"
	oReport:Section(1):Finish()
	// Forca salto de pagina no fim da secao
	oReport:nrow := 5000			
	oReport:skipLine()
	oReport:Section(1):Init()
End
oReport:Section(1):SetPageBreak(.T.)
(cAliasQry)->(dbCloseArea())
Return

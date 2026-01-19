#Include "Protheus.ch"
#Include "REPORT.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR060   ºAutor  ³ Experfite          º Data ³  13/06/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rel.Auxiliar Contabilização Faturamento                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR060()

Local   oReport
Local   aArea    := GetArea()
Local   cPerg    := "AMBR060"
Private _cTit    := ''
Private _cTitDoc := ''
Private _xValAnt := ''
Private _lImpVal := .F.

AjustaSX1(cPerg)

If Pergunte(cPerg,.T.)
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Experfite             ³ Data ³ 12/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local   oReport
Local   cAliasQry  := GetNextAlias()
Local   cAliasQry2 := GetNextAlias()
Local   aOrdem     := {}
Local   oBreak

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
oReport:= TReport():New("AMBR060","Rel.Auxiliar Ctb.Faturamento",, {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},"Emite relatório auxiliar para verificar contabilização do faturamento") 
oReport:SetTotalInLine(.F.)
oReport:SetLandScape(.T.)  
//-- Tipo de impressão selecionado. Opções: 1-Arquivo,2-Impressora,3-
//-- email,4-Planilha e 5-Html
oReport:SetDevice(4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                            
Aadd( aOrdem, "Data"   )
Aadd( aOrdem, "CFOP"   )
Aadd( aOrdem, "Filial" )

oMovtoC:= TRSection():New(oReport,"Rel.Auxiliar Ctb.Faturamento",{"SD2"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oMovtoC:SetTotalInLine(.F.)
oMovtoC:SetTotalText("Total Geral -->") 
TRCell():New(oMovtoC,"D2_FILIAL" ,"SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"D2_EMISSAO","SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"D2_CF"     ,"SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"D2_VALBRUT","SD2","Vlr.Total NF"        ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 5) } )
TRCell():New(oMovtoC,"D2_XVLCRUZ","SD2","Vlr.Total R$"        ,"@E 99,999,999,999.99",/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,16) } )
TRCell():New(oMovtoC,"D2_BASEICM","SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 6) } )
TRCell():New(oMovtoC,"D2_VALICM" ,"SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 7) } )
TRCell():New(oMovtoC,"D2_BRICMS" ,"SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 8) } )
TRCell():New(oMovtoC,"D2_ICMSRET","SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 9) } )
TRCell():New(oMovtoC,"D2_BASEISS","SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,10) } )
TRCell():New(oMovtoC,"D2_VALISS" ,"SD2",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,11) } )
TRCell():New(oMovtoC,"D2_BASIMP5","SD2","Base Cofins"         ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,12) } )
TRCell():New(oMovtoC,"D2_VALIMP5","SD2","Vlr. Cofins"         ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,13) } )
TRCell():New(oMovtoC,"D2_BASIMP6","SD2","Base PIS"            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,14) } )
TRCell():New(oMovtoC,"D2_VALIMP6","SD2","Vlr. PIS"            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry,15) } )

If mv_par15 == 1 .Or. mv_par15 == 3 //-- Contabil ou Faturamento Analítico
	TRCell():New(oMovtoC,"D2_DOC"    ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D2_SERIE"  ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	If mv_par15 == 1
		TRCell():New(oMovtoC,"D2_ITEM","SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
		TRCell():New(oMovtoC,"D2_COD" ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	EndIf
	TRCell():New(oMovtoC,"D2_CLIENTE","SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D2_LOJA"   ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"A1_NOME"   ,"SA2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D2_EST"    ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D2_TES"    ,"SD2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"F2_MOEDA"  ,"SF2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D2_XLA"    ,"SD2","Contab.?"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 4) } )
EndIf

If mv_par15 == 1 //-- Contabil
	TRCell():New(oMovtoC,"D2_XVALDB" ,"SD2","Vlr.Debito"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 1) } )
	TRCell():New(oMovtoC,"D2_XVALCR" ,"SD2","Vlr.Credito"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 2) } )
	TRCell():New(oMovtoC,"CT2_DC"    ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR60Ctb(cAliasQry, 3) } )
	TRCell():New(oMovtoC,"CT2_DEBITO","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_CREDIT","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_HIST"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_LOTE"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_SBLOTE","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_DOC"   ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"CT2_LINHA" ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	
	//---------------------------------------------------------------------------------------
	//-- Define a quebra por Documento           
	//---------------------------------------------------------------------------------------
	DEFINE BREAK oBrkDoc OF oMovtoC ;       
	       WHEN  {|| (cAliasQry)->(D2_FILIAL+D2_DOC+D2_SERIE) } ;
	  	 	 TITLE ""                                                  
	
	oBrkDoc:OnBreak({|x,y| _cTitDoc := "Total Docto: " + Transform(x,"@R XXXXX XXXXXXXXX/XXX") + " --> " }) 
	oBrkDoc:SetTotalText( {|| _cTitDoc } )
	
	TRFunction():New(oMovtoC:Cell("D2_XVLCRUZ"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,"@E 99,999,999,999.99",/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_BASEICM"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_VALICM" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_BRICMS" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_ICMSRET"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_BASEISS"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_VALISS" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_BASIMP5"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_VALIMP5"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_BASIMP6"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_VALIMP6"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_XVALDB" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_XVALCR" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
EndIf

//---------------------------------------------------------------------------------------
//-- Define a quebra por Data, CFOP ou Filial          
//---------------------------------------------------------------------------------------
DEFINE BREAK oBreak OF oMovtoC ;       
   	    WHEN  {|| Iif(oReport:Section(1):GetOrder() == 1,Dtoc((cAliasQry)->D2_EMISSAO),Iif(oReport:Section(1):GetOrder() == 2,(cAliasQry)->D2_CF,(cAliasQry)->D2_FILIAL)) } ;
  	 		 TITLE ""

oBreak:OnBreak({|x,y| _cTit := Iif(oReport:Section(1):GetOrder() == 1,"Total dia " + x + " --> ",Iif(oReport:Section(1):GetOrder() == 2,"Total CFOP " + AllTrim(x) + " --->","Total filial " + x + " --->")) }) 
oBreak:SetTotalText( {|| _cTit } )

TRFunction():New(oMovtoC:Cell("D2_XVLCRUZ"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_BASEICM"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_VALICM" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_BRICMS" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_ICMSRET"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_BASEISS"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_VALISS" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_BASIMP5"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_VALIMP5"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_BASIMP6"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D2_VALIMP6"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

If mv_par15 == 1 //-- Contabil
	TRFunction():New(oMovtoC:Cell("D2_XVALDB" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/   ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D2_XVALCR" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/   ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
EndIf
	
Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR60Ctb ³ Autor ³ Experfite             ³ Data ³28/05/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna informacoes contabeis referentes a compras         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR60Ctb(cAliasQry,nRet)

Local   xRet    := ''
Local   cChave  := ''
Default nRet    := 1 

If nRet == 1 //-- Valor a Debito
//	xRet := Iif((cAliasQry)->CT2_DC $ '1;3',(cAliasQry)->CT2_VALOR,0)
	xRet := Iif((cAliasQry)->CT2_DC $ '1;3',(cAliasQry)->CT2_VALOR,0)
ElseIf nRet == 2 //-- Valor a Credito
	xRet := Iif((cAliasQry)->CT2_DC $ '2;3',(cAliasQry)->CT2_VALOR,0)
ElseIf nRet == 3 //-- DC
	If (cAliasQry)->CT2_DC == '1'
		xRet := 'D'
	ElseIf (cAliasQry)->CT2_DC == '2'
		xRet := 'C'
	ElseIf (cAliasQry)->CT2_DC == '3'
		xRet := 'X'
	EndIf
ElseIf nRet == 4 //-- Contabilizado?
	If !Empty((cAliasQry)->F2_DTLANC)  
		xRet := 'SIM'                                                                
	Else
		xRet := 'NAO'
	EndIf				
ElseIf nRet == 5 //-- Valor Bruto
	If mv_par15 == 1 //-- Contábil 
		cChave   := (cAliasQry)->(D2_FILIAL+D2_DOC+D2_SERIE+D2_ITEM) 
		_lImpVal := .F.
		If _xValAnt != cChave
			_xValAnt := cChave
			_lImpVal := .T.
			xRet := (cAliasQry)->D2_VALBRUT
		Else
			xRet := 0
		EndIf				 
	Else 
		_lImpVal := .T.
		xRet     := (cAliasQry)->D2_VALBRUT
	EndIf
ElseIf nRet == 6 //-- Base do ICMS
	If _lImpVal 
		xRet := (cAliasQry)->D2_BASEICM
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 7 //-- Valor do ICM
	If _lImpVal 
		xRet := (cAliasQry)->D2_VALICM 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 8 //-- Base ICMS Retido
	If _lImpVal
		xRet := (cAliasQry)->D2_BRICMS 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 9 //-- ICMS Retido
	If _lImpVal
		xRet := (cAliasQry)->D2_ICMSRET
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 10 //-- Base do ISS
	If _lImpVal 
		xRet := (cAliasQry)->D2_BASEISS
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 11 //-- Valor do ISS
	If _lImpVal 
		xRet := (cAliasQry)->D2_VALISS  
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 12 //-- Base COFINS  
	If _lImpVal
		xRet := (cAliasQry)->D2_BASIMP5 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 13 //-- Valor COFINS 
	If _lImpVal
		xRet := (cAliasQry)->D2_VALIMP5 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 14 //-- Base PIS     
	If _lImpVal
		xRet := (cAliasQry)->D2_BASIMP6 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 15 //-- Valor PIS    
	If _lImpVal
		xRet := (cAliasQry)->D2_VALIMP6 
	Else
		xRet := 0
	EndIf
ElseIf nRet == 16 //-- Valor em R$  
	If _lImpVal
		xRet := (cAliasQry)->D2_XVLCRUZ
	Else
		xRet := 0
	EndIf
EndIf	  

Return xRet  
                                                                          			
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³ Experfite             ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local nCnt     := 0   
Local cWhere   := ''
Local cOrder   := '' 
Local nOrder   := oReport:Section(1):GetOrder()
Local cKey     := ';'
Local aAux     := {}
Local cNaoCF   := ''

cWhere := "%"
If mv_par13 == 1
	cWhere += "F4_DUPLIC = 'S' AND "
ElseIf mv_par13 == 2
	cWhere += "F4_DUPLIC IN ( ' ', 'N' ) AND "
EndIf
If mv_par14 == 1 //-- Já contabilizado
	cWhere += "F2_DTLANC <> ' ' AND "
ElseIf mv_par14 == 2 //-- Não contabilizado
	cWhere += "F2_DTLANC  = ' ' AND "
EndIf
If mv_par16 == 2 //-- Nao considera devolução		
	cWhere += "F2_TIPO  NOT IN ( 'D', 'B' ) AND "
EndIf
If !Empty(mv_par17)
	//-- Transforma parametros Range em expressao SQL
	// MakeSqlExpr(oReport:uParam) // retirado pois não consegue resolver range no lugar correto na query..
	If ";" $ mv_par17
		cKey := ";"
	ElseIf "/" $ mv_par17
		cKey := "/"
	ElseIf "," $ mv_par17
		cKey := ","
	EndIf	
	aAux   := StrTokArr(mv_par17,cKey)
	cNaoCF := "D2_CF NOT IN("
	aEval(aAux, {| cElem | cNaoCF += Iif(Empty(cElem),"","'"+Left(cElem,Len(SD2->D2_CF))+"',") } )
	cNaoCF := Substr(cNaoCF,1,Len(cNaoCF)-1)+ ") AND "
	cWhere += cNaoCF
EndIf

// By Tunning - 20141215
           // Filtrar para nao aparecer as CFOPs 5949, 6949, 5915, 6915
           // ------ Utilizar parametro 17 do relatorio ---------
			  // AND SD2.D2_CF      not in ('5949', '6949', '5915', '6915') 
			  // Filtrar para nao aparecer documentos emitidos com a serie RO
			  cWhere += " SD2.D2_SERIE   <> 'RO ' AND " 
// EndBy

cWhere += "SD2.D_E_L_E_T_ = ' '" 
cWhere += "%" 

cOrder := "%" 
If mv_par15 == 1 //-- Contabil
	If nOrder == 1
		cOrder += "D2_EMISSAO,D2_FILIAL,D2_DOC,D2_SERIE,D2_ITEM"
	ElseIf nOrder == 2
		cOrder += "D2_CF,D2_FILIAL,D2_DOC,D2_SERIE,D2_ITEM"
	Else
		cOrder += "D2_FILIAL,D2_DOC,D2_SERIE,D2_ITEM,D2_EMISSAO"		
	EndIf
Else
	If nOrder == 1
		cOrder += "D2_EMISSAO,D2_CF,D2_FILIAL"
	ElseIf nOrder == 2
		cOrder += "D2_CF,D2_EMISSAO,D2_FILIAL"
	Else
	   cOrder += "D2_FILIAL,D2_EMISSAO,D2_CF"
	EndIf   
EndIf	
cOrder += "%"     

// By Tunning - 20141215
// Idenfica os registros para posicionar na SF2 e SD2

cSelect := "%" 
cSelect += " , SF2.R_E_C_N_O_ F2_RECNO, SD2.R_E_C_N_O_ D2_RECNO "   
cSelect += "%" 
// EndBy
oReport:Section(1):BeginQuery()

If mv_par15 == 1 //-- Contábil	
	BeginSql Alias cAliasQry
	 
	     Column D2_EMISSAO as Date

		  SELECT D2_FILIAL , D2_DOC    ,D2_SERIE  , D2_VALBRUT, D2_EMISSAO, D2_CLIENTE, D2_LOJA   , A1_NOME   ,;         
		         F2_DTLANC , D2_EST    ,D2_TES    , D2_CF     , ;        
					CASE WHEN F2_MOEDA <> 1 AND DT6_TXMOED <> 0 THEN DT6_TXMOED * D2_VALBRUT ELSE D2_VALBRUT END D2_XVLCRUZ,;		         
		         CASE WHEN F4_ICM = 'S' THEN D2_BASEICM ELSE 0 END D2_BASEICM, ;
		         CASE WHEN F4_ICM = 'S' THEN D2_VALICM  ELSE 0 END D2_VALICM , ;
		         CASE WHEN F4_ISS = 'S' THEN D2_BASEISS ELSE 0 END D2_BASEISS, ;
		         CASE WHEN F4_ISS = 'S' THEN D2_VALISS  ELSE 0 END D2_VALISS , ;
		         D2_BRICMS , D2_ICMSRET,D2_BASIMP5, D2_VALIMP5, D2_BASIMP6, D2_VALIMP6, CT2_DC    , CT2_DEBITO,;
		         CT2_CREDIT, CT2_HIST  ,CT2_LOTE  , CT2_SBLOTE, CT2_DOC   , CT2_LINHA , CT2_VALOR , F2_MOEDA  ,;
		         D2_ITEM   , D2_COD    ,F2_ESPECIE
					// By Tuning - 20141215
	            %Exp:cSelect%
					// EndBy 
		    FROM %table:SD2% SD2 
		    JOIN %table:SF2% SF2
		      ON SF2.F2_FILIAL   = D2_FILIAL
		     AND SF2.F2_DOC      = D2_DOC
		     AND SF2.F2_SERIE    = D2_SERIE
		     AND SF2.F2_CLIENTE  = D2_CLIENTE
		     AND SF2.F2_LOJA     = D2_LOJA  
	        AND SF2.D_E_L_E_T_  = ' '
	                
		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D2_TES
		     AND SF4.D_E_L_E_T_  = ' '
		       
		    JOIN %table:SA1% SA1
            ON SA1.A1_FILIAL   = SUBSTRING(D2_FILIAL,1,2)
	        AND SA1.A1_COD      = D2_CLIENTE                  
	        AND SA1.A1_LOJA     = D2_LOJA    
	        AND SA1.D_E_L_E_T_  = ' '        
	               
		    LEFT JOIN %table:CT2% CT2 
		      ON CT2.CT2_FILIAL  = D2_FILIAL
	        AND CT2.CT2_KEY     = D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	        AND CT2.CT2_DC     <> '4'
	        AND CT2.D_E_L_E_T_  = ' '
	        
		    LEFT JOIN %table:DT6% DT6
            ON DT6.DT6_FILIAL  = SUBSTRING(D2_FILIAL,1,2)
	        AND DT6.DT6_FILDOC  = D2_FILIAL                   
	        AND DT6.DT6_DOC     = D2_DOC     
	        AND DT6.DT6_SERIE   = D2_SERIE   
	        AND DT6.D_E_L_E_T_  = ' '        
	
		   WHERE SD2.D2_FILIAL  >= %Exp:mv_par01%
		     AND SD2.D2_FILIAL  <= %Exp:mv_par02%
		     AND SD2.D2_EMISSAO >= %Exp:Dtos(mv_par03)%
		     AND SD2.D2_EMISSAO <= %Exp:Dtos(mv_par04)%
		     AND SD2.D2_SERIE   >= %Exp:mv_par05%
		     AND SD2.D2_SERIE   <= %Exp:mv_par06%
		     AND SD2.D2_CF      >= %Exp:mv_par07%
		     AND SD2.D2_CF      <= %Exp:mv_par08%
		     AND SD2.D2_CLIENTE >= %Exp:mv_par09%
		     AND SD2.D2_CLIENTE <= %Exp:mv_par11%
		     AND SD2.D2_LOJA    >= %Exp:mv_par10%
		     AND SD2.D2_LOJA    <= %Exp:mv_par12%
		     AND SD2.D2_DOC     >= %Exp:mv_par18%
		     AND SD2.D2_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
		   ORDER BY %Exp:cOrder%
	
	EndSql
ElseIf mv_par15 == 2 //-- Faturamento
	BeginSql Alias cAliasQry
	 
	     Column D2_EMISSAO as Date
	
		  SELECT D2_FILIAL                 ,D2_EMISSAO                 ,D2_CF     ,;         
               SUM(CASE WHEN F2_MOEDA <> 1 AND DT6_TXMOED <> 0 THEN DT6_TXMOED * D2_VALBRUT ELSE D2_VALBRUT END) D2_XVLCRUZ,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D2_BASEICM ELSE 0 END) D2_BASEICM,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D2_VALICM  ELSE 0 END) D2_VALICM ,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D2_BASEISS ELSE 0 END) D2_BASEISS,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D2_VALISS  ELSE 0 END) D2_VALISS ,;
					SUM(D2_VALBRUT) D2_VALBRUT,;                           		         
		         SUM(D2_BRICMS)  D2_BRICMS ,SUM(D2_ICMSRET) D2_ICMSRET,;
		         SUM(D2_BASIMP5) D2_BASIMP5,SUM(D2_VALIMP5) D2_VALIMP5,;
		         SUM(D2_BASIMP6) D2_BASIMP6,SUM(D2_VALIMP6) D2_VALIMP6
	
		    FROM %table:SD2% SD2 
		    JOIN %table:SF2% SF2
		      ON SF2.F2_FILIAL   = D2_FILIAL
		     AND SF2.F2_DOC      = D2_DOC
		     AND SF2.F2_SERIE    = D2_SERIE
		     AND SF2.F2_CLIENTE  = D2_CLIENTE
		     AND SF2.F2_LOJA     = D2_LOJA  
	        AND SF2.D_E_L_E_T_  = ' '        
		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D2_TES
		     AND SF4.D_E_L_E_T_  = ' '  
		    JOIN %table:SA1% SA1
            ON SA1.A1_FILIAL   = SUBSTRING(D2_FILIAL,1,2)
	        AND SA1.A1_COD      = D2_CLIENTE                  
	        AND SA1.A1_LOJA     = D2_LOJA    
	        AND SA1.D_E_L_E_T_  = ' '        
		    LEFT JOIN %table:DT6% DT6
            ON DT6.DT6_FILIAL  = SUBSTRING(D2_FILIAL,1,2)
	        AND DT6.DT6_FILDOC  = D2_FILIAL                   
	        AND DT6.DT6_DOC     = D2_DOC     
	        AND DT6.DT6_SERIE   = D2_SERIE   
	        AND DT6.D_E_L_E_T_  = ' '        
	
		   WHERE SD2.D2_FILIAL  >= %Exp:mv_par01%
		     AND SD2.D2_FILIAL  <= %Exp:mv_par02%
		     AND SD2.D2_EMISSAO >= %Exp:Dtos(mv_par03)%
		     AND SD2.D2_EMISSAO <= %Exp:Dtos(mv_par04)%
		     AND SD2.D2_SERIE   >= %Exp:mv_par05%
		     AND SD2.D2_SERIE   <= %Exp:mv_par06%
		     AND SD2.D2_CF      >= %Exp:mv_par07%
		     AND SD2.D2_CF      <= %Exp:mv_par08%
		     AND SD2.D2_CLIENTE >= %Exp:mv_par09%
		     AND SD2.D2_CLIENTE <= %Exp:mv_par11%
		     AND SD2.D2_LOJA    >= %Exp:mv_par10%
		     AND SD2.D2_LOJA    <= %Exp:mv_par12%
		     AND SD2.D2_DOC     >= %Exp:mv_par18%
		     AND SD2.D2_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
			GROUP BY D2_FILIAL,D2_EMISSAO,D2_CF
		   ORDER BY %Exp:cOrder%
	
	EndSql
ElseIf mv_par15 == 3 //-- Faturamento Analítico
	BeginSql Alias cAliasQry
	 
	     Column D2_EMISSAO as Date

		  SELECT D2_FILIAL                 , D2_DOC                    ,D2_SERIE                 , SUM(D2_VALBRUT) D2_VALBRUT ,;
		         MIN(D2_EMISSAO) D2_EMISSAO, MIN(D2_CLIENTE) D2_CLIENTE,;
		         MIN(D2_LOJA)    D2_LOJA   , MIN(A1_NOME) A1_NOME      ,;         
		         MIN(F2_DTLANC)  F2_DTLANC , MIN(D2_EST)  D2_EST       ,MIN(D2_TES) D2_TES        , MIN(D2_CF) D2_CF          ,;        
					SUM(CASE WHEN F2_MOEDA = 2 AND DT6_TXMOED <> 0 THEN DT6_TXMOED * D2_VALBRUT ELSE D2_VALBRUT END) D2_XVLCRUZ  ,;		         
		         SUM(CASE WHEN F4_ICM = 'S' THEN D2_BASEICM ELSE 0 END) D2_BASEICM,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D2_VALICM  ELSE 0 END) D2_VALICM ,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D2_BASEISS ELSE 0 END) D2_BASEISS,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D2_VALISS  ELSE 0 END) D2_VALISS ,;
		         SUM(D2_BRICMS)  D2_BRICMS , SUM(D2_ICMSRET) D2_ICMSRET,SUM(D2_BASIMP5) D2_BASIMP5, SUM(D2_VALIMP5) D2_VALIMP5,;
		         SUM(D2_BASIMP6) D2_BASIMP6, SUM(D2_VALIMP6) D2_VALIMP6,MIN(F2_MOEDA)   F2_MOEDA  ,;
		         ' ' D2_ITEM               , ' ' D2_COD                ,MIN(F2_ESPECIE) F2_ESPECIE
	
		    FROM %table:SD2% SD2 
		    JOIN %table:SF2% SF2
		      ON SF2.F2_FILIAL   = D2_FILIAL
		     AND SF2.F2_DOC      = D2_DOC
		     AND SF2.F2_SERIE    = D2_SERIE
		     AND SF2.F2_CLIENTE  = D2_CLIENTE
		     AND SF2.F2_LOJA     = D2_LOJA  
	        AND SF2.D_E_L_E_T_  = ' '
	                
		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D2_TES
		     AND SF4.D_E_L_E_T_  = ' '
		       
		    JOIN %table:SA1% SA1
            ON SA1.A1_FILIAL   = SUBSTRING(D2_FILIAL,1,2)
	        AND SA1.A1_COD      = D2_CLIENTE                  
	        AND SA1.A1_LOJA     = D2_LOJA    
	        AND SA1.D_E_L_E_T_  = ' '        
	               
		    LEFT JOIN %table:DT6% DT6
            ON DT6.DT6_FILIAL  = SUBSTRING(D2_FILIAL,1,2)
	        AND DT6.DT6_FILDOC  = D2_FILIAL                   
	        AND DT6.DT6_DOC     = D2_DOC     
	        AND DT6.DT6_SERIE   = D2_SERIE   
	        AND DT6.D_E_L_E_T_  = ' '        
	
		   WHERE SD2.D2_FILIAL  >= %Exp:mv_par01%
		     AND SD2.D2_FILIAL  <= %Exp:mv_par02%
		     AND SD2.D2_EMISSAO >= %Exp:Dtos(mv_par03)%
		     AND SD2.D2_EMISSAO <= %Exp:Dtos(mv_par04)%
		     AND SD2.D2_SERIE   >= %Exp:mv_par05%
		     AND SD2.D2_SERIE   <= %Exp:mv_par06%
		     AND SD2.D2_CF      >= %Exp:mv_par07%
		     AND SD2.D2_CF      <= %Exp:mv_par08%
		     AND SD2.D2_CLIENTE >= %Exp:mv_par09%
		     AND SD2.D2_CLIENTE <= %Exp:mv_par11%
		     AND SD2.D2_LOJA    >= %Exp:mv_par10%
		     AND SD2.D2_LOJA    <= %Exp:mv_par12%
		     AND SD2.D2_DOC     >= %Exp:mv_par18%
		     AND SD2.D2_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
			GROUP BY D2_FILIAL,D2_DOC,D2_SERIE
		   ORDER BY %Exp:cOrder%
	
	EndSql
EndIf

oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do relatório
oReport:SetMeter(SD2->(LastRec()))

oReport:Section(1):Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aArea := GetArea()

PutSx1( cPerg, "01","Filial de?          " ,"Filial de?          " ,"Filial de?          " ,"mv_ch1","C",TamSX3('D2_FILIAL')[1] ,0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")
PutSx1( cPerg, "02","Filial Até?         " ,"Filial Até?         " ,"Filial Até?         " ,"mv_ch2","C",TamSX3('D2_FILIAL')[1] ,0,0,"G","","DLB"   ,"033"   ,"N","mv_par02")
PutSx1( cPerg, "03","Data de?            " ,"Data de?            " ,"Data de?            " ,"mv_ch3","D",08                     ,0,0,"G","",""      ,""      ,"N","mv_par03")
PutSx1( cPerg, "04","Data Até?           " ,"Data Até?           " ,"Data Até?           " ,"mv_ch4","D",08                     ,0,0,"G","",""      ,""      ,"N","mv_par04")
PutSx1( cPerg, "05","Serie de?           " ,"Serie de?           " ,"Serie de?           " ,"mv_ch5","C",03                     ,0,0,"G","",""      ,""      ,"N","mv_par05")
PutSx1( cPerg, "06","Serie Até?          " ,"Serie Até?          " ,"Serie Até?          " ,"mv_ch6","C",03                     ,0,0,"G","",""      ,""      ,"N","mv_par06")
PutSx1( cPerg, "07","CFOP de?            " ,"CFOP de?            " ,"CFOP de?            " ,"mv_ch7","C",05                     ,0,0,"G","","13"    ,""      ,"N","mv_par07")
PutSx1( cPerg, "08","CFOP Até?           " ,"CFOP Até?           " ,"CFOP Até?           " ,"mv_ch8","C",05                     ,0,0,"G","","13"    ,""      ,"N","mv_par08")
PutSx1( cPerg, "09","Cliente de?         " ,"Cliente de?         " ,"Cliente de?         " ,"mv_ch9","C",TamSX3('D2_CLIENTE')[1],0,0,"G","","SA1"   ,"001"   ,"N","mv_par09")
PutSx1( cPerg, "10","Loja de?            " ,"Loja de?            " ,"Loja de?            " ,"mv_cha","C",TamSX3('D2_LOJA'   )[1],0,0,"G","",""      ,"002"   ,"N","mv_par10")
PutSx1( cPerg, "11","Cliente Até?        " ,"Cliente Até?        " ,"Cliente Até?        " ,"mv_chb","C",TamSX3('D2_CLIENTE')[1],0,0,"G","","SA1"   ,"001"   ,"N","mv_par11")
PutSx1( cPerg, "12","Loja Até?           " ,"Loja Até?           " ,"Loja Até?           " ,"mv_chc","C",TamSX3('D2_LOJA'   )[1],0,0,"G","",""      ,"002"   ,"N","mv_par12")
PutSx1( cPerg, "13","Gera Duplicata?     " ,"Gera Duplicata?     " ,"Gera Duplicata?     " ,"mv_chd","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par13","Sim"      ,,,,"Não",,,"Ambos")
PutSx1( cPerg, "14","Já Contabilizado?   " ,"Já Contabilizado?   " ,"Já Contabilizado?   " ,"mv_che","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par14","Sim"      ,,,,"Não",,,"Ambos")
PutSx1( cPerg, "15","Tipo Relatório?     " ,"Tipo Relatório?     " ,"Tipo Relatório?     " ,"mv_chf","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par15","Contábil" ,,,,"Faturamento",,,"Fat.Analítico" )
PutSx1( cPerg, "16","Considera Devolução?" ,"Considera Devolução?" ,"Considera Devolução?" ,"mv_chg","N",01                     ,0,2,"C","",""      ,""      ,"N","mv_par16","Sim"      ,,,,"Não"          )
PutSx1( cPerg, "17","Não considera CFOPs?" ,"Não considera CFOPs?" ,"Não considera CFOPs?" ,"mv_chh","C",TamSX3('D2_DOC'    )[1],0,1,"R","","13"    ,""      ,"N","mv_par17",""         ,"","","D2_CF")
PutSx1( cPerg, "18","No.Docto de?       ?" ,"No.Docto de?        " ,"No.Docto de?       ?" ,"mv_chi","C",TamSX3('D2_DOC'    )[1],0,1,"G","","SF2"   ,"018"   ,"N","mv_par18")
PutSx1( cPerg, "19","No.Docto Até?      ?" ,"No.Docto Até?       " ,"No.Docto Até?      ?" ,"mv_chj","C",TamSX3('D2_DOC'    )[1],0,1,"G","","SF2"   ,"018"   ,"N","mv_par19")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil                                       

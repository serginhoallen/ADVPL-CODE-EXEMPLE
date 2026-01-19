#Include "Protheus.ch"
#Include "REPORT.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR065   ºAutor  ³ Experfite          º Data ³  01/07/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rel.Auxiliar Contabilização Compras                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR065()

Local   oReport
Local   aArea    := GetArea()
Local   cPerg    := "AMBR065"
Private _cTit    := ''
Private _cTitDoc := ''
Private _xValAnt := ''
Private _lImpVal := .F.
Private _nFator  := 1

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
±±³Programa  ³ReportDef ³ Autor ³ Experfite             ³ Data ³ 01/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBR065                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local   oReport
Local   cAliasQry  := GetNextAlias()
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
oReport:= TReport():New("AMBR065","Rel.Auxiliar Ctb.Compras",, {|oReport| ReportPrint(oReport,cAliasQry)},"Emite relatório auxiliar para verificar contabilização de compras") 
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

oMovtoC:= TRSection():New(oReport,"Rel.Auxiliar Ctb.Compras",{"SD1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oMovtoC:SetTotalInLine(.F.)
oMovtoC:SetTotalText("Total Geral -->") 
TRCell():New(oMovtoC,"D1_FILIAL" ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oMovtoC,"D1_EMISSAO","SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_DTDIGIT","SF1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"D1_CF"     ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"D1_TOTAL"  ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 5) } )
TRCell():New(oMovtoC,"E2_VALOR"  ,"SD1","Valor Liquido"       ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 16) } )
TRCell():New(oMovtoC,"D1_BASEICM","SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 6) } )
TRCell():New(oMovtoC,"D1_VALICM" ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 7) } )
TRCell():New(oMovtoC,"D1_BRICMS" ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 8) } )
TRCell():New(oMovtoC,"D1_ICMSRET","SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 9) } )
TRCell():New(oMovtoC,"D1_BASEISS","SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,10) } )
TRCell():New(oMovtoC,"D1_VALISS" ,"SD1",/*Titulo*/            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,11) } )
TRCell():New(oMovtoC,"D1_BASIMP5","SD1","Base Cofins"         ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,12) } )
TRCell():New(oMovtoC,"D1_VALIMP5","SD1","Vlr. Cofins"         ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,13) } )
TRCell():New(oMovtoC,"D1_BASIMP6","SD1","Base PIS"            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,14) } )
TRCell():New(oMovtoC,"D1_VALIMP6","SD1","Vlr. PIS"            ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry,15) } )

If mv_par15 == 1 .Or. mv_par15 == 3 //-- Contabil ou Compras Analítico
	TRCell():New(oMovtoC,"D1_DOC"    ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D1_SERIE"  ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	If mv_par15 == 1
		TRCell():New(oMovtoC,"D1_ITEM","SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
		TRCell():New(oMovtoC,"D1_COD" ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	EndIf
	TRCell():New(oMovtoC,"D1_FORNECE","SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D1_LOJA"   ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"A2_NOME"   ,"SA2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"F1_EST"    ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D1_TES"    ,"SD1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"F1_MOEDA"  ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oMovtoC,"D1_XLA"    ,"SD1","Contab.?"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 4) } )
EndIf

If mv_par15 == 1 //-- Contabil
	TRCell():New(oMovtoC,"D1_XVALDB" ,"SD1","Vlr.Debito"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 1) } )
	TRCell():New(oMovtoC,"D1_XVALCR" ,"SD1","Vlr.Credito"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 2) } )
	TRCell():New(oMovtoC,"CT2_DC"    ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR65Ctb(cAliasQry, 3) } )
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
	       WHEN  {|| (cAliasQry)->(D1_FILIAL+D1_DOC+D1_SERIE) } ;
	  	 	 TITLE ""                                                  
	
	oBrkDoc:OnBreak({|x,y| _cTitDoc := "Total Docto: " + Transform(x,"@R XXXXX XXXXXXXXX/XXX") + " --> " }) 
	oBrkDoc:SetTotalText( {|| _cTitDoc } )
	
	TRFunction():New(oMovtoC:Cell("D1_TOTAL"  ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("E2_VALOR"  ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_BASEICM"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_VALICM" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_BRICMS" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_ICMSRET"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_BASEISS"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_VALISS" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_BASIMP5"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_VALIMP5"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_BASIMP6"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_VALIMP6"),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_XVALDB" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_XVALCR" ),/*cId*/,"SUM",oBrkDoc,/*cTitle*/,/*cPicture*/          ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
EndIf

//---------------------------------------------------------------------------------------
//-- Define a quebra por Data, CFOP ou Filial          
//---------------------------------------------------------------------------------------
DEFINE BREAK oBreak OF oMovtoC ;       
   	    WHEN  {|| Iif(oReport:Section(1):GetOrder() == 1,Dtoc((cAliasQry)->F1_DTDIGIT),Iif(oReport:Section(1):GetOrder() == 2,(cAliasQry)->D1_CF,(cAliasQry)->D1_FILIAL)) } ;
  	 		 TITLE ""

oBreak:OnBreak({|x,y| _cTit := Iif(oReport:Section(1):GetOrder() == 1,"Total dia " + x + " --> ",Iif(oReport:Section(1):GetOrder() == 2,"Total CFOP " + AllTrim(x) + " --->","Total filial " + x + " --->")) }) 
oBreak:SetTotalText( {|| _cTit } )

TRFunction():New(oMovtoC:Cell("D1_TOTAL"  ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("E2_VALOR"  ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_BASEICM"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_VALICM" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_BRICMS" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_ICMSRET"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_BASEISS"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_VALISS" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_BASIMP5"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_VALIMP5"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_BASIMP6"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("D1_VALIMP6"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

If mv_par15 == 1 //-- Contabil
	TRFunction():New(oMovtoC:Cell("D1_XVALDB" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/   ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oMovtoC:Cell("D1_XVALCR" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/   ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
EndIf
	
Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR65Ctb ³ Autor ³ Experfite             ³ Data ³01/07/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna informacoes contabeis referentes a compras         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR65Ctb(cAliasQry,nRet)

Local   xRet    := ''
Local   cChave  := ''
Default nRet    := 1 

If nRet == 1 //-- Valor a Debito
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
	If !Empty((cAliasQry)->F1_DTLANC)  
		xRet := 'SIM'                                                                
	Else
		xRet := 'NAO'
	EndIf				
ElseIf nRet == 5 //-- Valor Bruto
	If mv_par15 == 1 //-- Contábil 
		cChave   := (cAliasQry)->(D1_FILIAL+D1_DOC+D1_SERIE+D1_ITEM) 
		_lImpVal := .F.
		_nFator  := 1
		If _xValAnt != cChave
			_xValAnt := cChave
			_lImpVal := .T.
			xRet     := (cAliasQry)->D1_TOTAL
			_nFator  := (cAliasQry)->D1_TOTAL/(cAliasQry)->F1_VALBRUT
		Else
			xRet := 0
		EndIf				 
	Else 
		_lImpVal := .T.
		xRet     := (cAliasQry)->D1_TOTAL
	EndIf
ElseIf nRet == 6 //-- Base do ICMS
	If _lImpVal 
		xRet := (cAliasQry)->D1_BASEICM
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 7 //-- Valor do ICM
	If _lImpVal 
		xRet := (cAliasQry)->D1_VALICM 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 8 //-- Base ICMS Retido
	If _lImpVal
		xRet := (cAliasQry)->D1_BRICMS 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 9 //-- ICMS Retido
	If _lImpVal
		xRet := (cAliasQry)->D1_ICMSRET
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 10 //-- Base do ISS
	If _lImpVal 
		xRet := (cAliasQry)->D1_BASEISS
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 11 //-- Valor do ISS
	If _lImpVal 
		xRet := (cAliasQry)->D1_VALISS  
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 12 //-- Base COFINS  
	If _lImpVal
		xRet := (cAliasQry)->D1_BASIMP5 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 13 //-- Valor COFINS 
	If _lImpVal
		xRet := (cAliasQry)->D1_VALIMP5 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 14 //-- Base PIS     
	If _lImpVal
		xRet := (cAliasQry)->D1_BASIMP6 
	Else
		xRet := 0
	EndIf				
ElseIf nRet == 15 //-- Valor PIS    
	If _lImpVal
		xRet := (cAliasQry)->D1_VALIMP6 
	Else
		xRet := 0
	EndIf
ElseIf nRet == 16 //-- Valor Liquido
	If _lImpVal
		xRet := (cAliasQry)->E2_VALOR * _nFator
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
	cWhere += "F1_DTLANC <> ' ' AND "
ElseIf mv_par14 == 2 //-- Não contabilizado
	cWhere += "F1_DTLANC  = ' ' AND "
EndIf
If mv_par16 == 2 //-- Nao considera devolução		
	cWhere += "F1_TIPO  NOT IN ( 'D', 'B' ) AND "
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
	cNaoCF := "D1_CF NOT IN("
	aEval(aAux, {| cElem | cNaoCF += Iif(Empty(cElem),"","'"+Left(cElem,Len(SD1->D1_CF))+"',") } )
	cNaoCF := Substr(cNaoCF,1,Len(cNaoCF)-1)+ ") AND "
	cWhere += cNaoCF
EndIf
cWhere += "SD1.D_E_L_E_T_ = ' '" 
cWhere += "%" 

cOrder := "%" 
If mv_par15 == 1 //-- Contabil
	If nOrder == 1
//		cOrder += "D1_EMISSAO,D1_FILIAL,D1_DOC,D1_SERIE,D1_ITEM"
		cOrder += "F1_DTDIGIT,D1_FILIAL,D1_DOC,D1_SERIE,D1_ITEM"
	ElseIf nOrder == 2
		cOrder += "D1_CF,D1_FILIAL,D1_DOC,D1_SERIE,D1_ITEM"
	Else
//		cOrder += "D1_FILIAL,D1_DOC,D1_SERIE,D1_ITEM,D1_EMISSAO"		
		cOrder += "D1_FILIAL,D1_DOC,D1_SERIE,D1_ITEM,F1_DTDIGIT"				
	EndIf
Else
	If nOrder == 1
//		cOrder += "D1_EMISSAO,D1_CF,D1_FILIAL"
		cOrder += "F1_DTDIGIT,D1_CF,D1_FILIAL"		
	ElseIf nOrder == 2
//		cOrder += "D1_CF,D1_EMISSAO,D1_FILIAL"
		cOrder += "D1_CF,F1_DTDIGIT,D1_FILIAL"		
	Else
//	   cOrder += "D1_FILIAL,D1_EMISSAO,D1_CF"
	   cOrder += "D1_FILIAL,F1_DTDIGIT,D1_CF"
	EndIf   
EndIf	
cOrder += "%"     

oReport:Section(1):BeginQuery()

If mv_par15 == 1 //-- Contábil	
	BeginSql Alias cAliasQry
	 
	     Column F1_DTDIGIT as Date

		  SELECT D1_FILIAL , D1_DOC    ,D1_SERIE  , D1_TOTAL, F1_DTDIGIT, D1_FORNECE, D1_LOJA   , A2_NOME   ,;         
		         F1_DTLANC , F1_EST    ,D1_TES    , D1_CF   , F1_VALBRUT,;        
		         CASE WHEN F4_ICM = 'S' THEN D1_BASEICM ELSE 0 END D1_BASEICM, ;
		         CASE WHEN F4_ICM = 'S' THEN D1_VALICM  ELSE 0 END D1_VALICM , ;
		         CASE WHEN F4_ISS = 'S' THEN D1_BASEISS ELSE 0 END D1_BASEISS, ;
		         CASE WHEN F4_ISS = 'S' THEN D1_VALISS  ELSE 0 END D1_VALISS , ;
		         D1_BRICMS , D1_ICMSRET,D1_BASIMP5, D1_VALIMP5, D1_BASIMP6, D1_VALIMP6, CT2_DC    , CT2_DEBITO,;
		         CT2_CREDIT, CT2_HIST  ,CT2_LOTE  , CT2_SBLOTE, CT2_DOC   , CT2_LINHA , CT2_VALOR , F1_MOEDA  ,;
					E2_VALOR,
		         D1_ITEM   , D1_COD    ,F1_ESPECIE
	
		    FROM %table:SD1% SD1 
		    JOIN %table:SF1% SF1
		      ON SF1.F1_FILIAL   = D1_FILIAL
		     AND SF1.F1_DOC      = D1_DOC
		     AND SF1.F1_SERIE    = D1_SERIE
		     AND SF1.F1_FORNECE  = D1_FORNECE
		     AND SF1.F1_LOJA     = D1_LOJA  
	        AND SF1.%NotDel%
	                
		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D1_TES
		     AND SF4.%NotDel%
		       
		    JOIN %table:SA2% SA2
            ON SA2.A2_FILIAL   = SUBSTRING(D1_FILIAL,1,2)
	        AND SA2.A2_COD      = D1_FORNECE                  
	        AND SA2.A2_LOJA     = D1_LOJA    
	        AND SA2.%NotDel%        
	               
			 JOIN (
			      select SE2.E2_FILIAL, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_TIPO, E2_FORNECE, E2_LOJA, sum(SE2.E2_VALOR) E2_VALOR
			        from %table:SE2% SE2
			       where SE2.%NotDel%
			         and SE2.E2_TIPO = 'NF ' 
			    group by E2_FILIAL, E2_PREFIXO, E2_NUM, E2_TIPO, E2_FORNECE, E2_LOJA
			      ) SE2
			   ON SE2.E2_FILIAL  = SD1.D1_FILIAL
			  AND SE2.E2_PREFIXO = SD1.D1_SERIE
			  AND SE2.E2_NUM     = SD1.D1_DOC
			  AND SE2.E2_FORNECE = SD1.D1_FORNECE
			  AND SE2.E2_LOJA    = SD1.D1_LOJA
			  
			 
		    LEFT JOIN %table:CT2% CT2 
		      ON CT2.CT2_FILIAL = D1_FILIAL
	        AND CT2.CT2_KEY    = D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	        AND CT2.CT2_DC     <> '4'
	        AND CT2.%NotDel%
	        
		   WHERE SD1.D1_FILIAL  >= %Exp:mv_par01%
		     AND SD1.D1_FILIAL  <= %Exp:mv_par02%
		     AND SF1.F1_DTDIGIT >= %Exp:Dtos(mv_par03)%
		     AND SF1.F1_DTDIGIT <= %Exp:Dtos(mv_par04)%
		     AND SD1.D1_SERIE   >= %Exp:mv_par05%
		     AND SD1.D1_SERIE   <= %Exp:mv_par06%
		     AND SD1.D1_CF      >= %Exp:mv_par07%
		     AND SD1.D1_CF      <= %Exp:mv_par08%
		     AND SD1.D1_FORNECE >= %Exp:mv_par09%
		     AND SD1.D1_FORNECE <= %Exp:mv_par11%
		     AND SD1.D1_LOJA    >= %Exp:mv_par10%
		     AND SD1.D1_LOJA    <= %Exp:mv_par12%
		     AND SD1.D1_DOC     >= %Exp:mv_par18%
		     AND SD1.D1_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
		   ORDER BY %Exp:cOrder%
	
	EndSql
ElseIf mv_par15 == 2 //-- Compras
	BeginSql Alias cAliasQry
	 
	     Column F1_DTDIGIT as Date
	
		  SELECT D1_FILIAL                 ,F1_DTDIGIT                 ,D1_CF     ,;         
		         SUM(CASE WHEN F4_ICM = 'S' THEN D1_BASEICM ELSE 0 END) D1_BASEICM,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D1_VALICM  ELSE 0 END) D1_VALICM ,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D1_BASEISS ELSE 0 END) D1_BASEISS,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D1_VALISS  ELSE 0 END) D1_VALISS ,;
					E2_VALOR,;
					SUM(D1_TOTAL) D1_TOTAL, F1_VALBRUT,;                           		         
		         SUM(D1_BRICMS)  D1_BRICMS ,SUM(D1_ICMSRET) D1_ICMSRET,;
		         SUM(D1_BASIMP5) D1_BASIMP5,SUM(D1_VALIMP5) D1_VALIMP5,;
		         SUM(D1_BASIMP6) D1_BASIMP6,SUM(D1_VALIMP6) D1_VALIMP6
	
		    FROM %table:SD1% SD1 
		    JOIN %table:SF1% SF1
		      ON SF1.F1_FILIAL   = D1_FILIAL
		     AND SF1.F1_DOC      = D1_DOC
		     AND SF1.F1_SERIE    = D1_SERIE
		     AND SF1.F1_FORNECE  = D1_FORNECE
		     AND SF1.F1_LOJA     = D1_LOJA  
	        AND SF1.%NotDel%        

		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D1_TES
		     AND SF4.%NotDel%  

		    JOIN %table:SA2% SA2
            ON SA2.A2_FILIAL   = SUBSTRING(D1_FILIAL,1,2)
	        AND SA2.A2_COD      = D1_FORNECE                  
	        AND SA2.A2_LOJA     = D1_LOJA    
	        AND SA2.%NotDel%        

			 JOIN (
			      select SE2.E2_FILIAL, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_TIPO, E2_FORNECE, E2_LOJA, sum(SE2.E2_VALOR) E2_VALOR
			        from %table:SE2% SE2
			       where SE2.%NotDel%
			         and SE2.E2_TIPO = 'NF ' 
			    group by E2_FILIAL, E2_PREFIXO, E2_NUM, E2_TIPO, E2_FORNECE, E2_LOJA
			      ) SE2
			   ON SE2.E2_FILIAL  = SD1.D1_FILIAL
			  AND SE2.E2_PREFIXO = SD1.D1_SERIE
			  AND SE2.E2_NUM     = SD1.D1_DOC
			  AND SE2.E2_FORNECE = SD1.D1_FORNECE
			  AND SE2.E2_LOJA    = SD1.D1_LOJA
	
		   WHERE SD1.D1_FILIAL  >= %Exp:mv_par01%
		     AND SD1.D1_FILIAL  <= %Exp:mv_par02%
		     AND SF1.F1_DTDIGIT >= %Exp:Dtos(mv_par03)%
		     AND SF1.F1_DTDIGIT <= %Exp:Dtos(mv_par04)%
		     AND SD1.D1_SERIE   >= %Exp:mv_par05%
		     AND SD1.D1_SERIE   <= %Exp:mv_par06%
		     AND SD1.D1_CF      >= %Exp:mv_par07%
		     AND SD1.D1_CF      <= %Exp:mv_par08%
		     AND SD1.D1_FORNECE >= %Exp:mv_par09%
		     AND SD1.D1_FORNECE <= %Exp:mv_par11%
		     AND SD1.D1_LOJA    >= %Exp:mv_par10%
		     AND SD1.D1_LOJA    <= %Exp:mv_par12%
		     AND SD1.D1_DOC     >= %Exp:mv_par18%
		     AND SD1.D1_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
			GROUP BY D1_FILIAL,F1_DTDIGIT,D1_CF,F1_VALBRUT,E2_VALOR 
		   ORDER BY %Exp:cOrder%
	
	EndSql
ElseIf mv_par15 == 3 //-- Compras Analítico
	BeginSql Alias cAliasQry
	 
	     Column F1_DTDIGIT as Date

		  SELECT D1_FILIAL                 , D1_DOC                    ,D1_SERIE                 , SUM(D1_TOTAL) D1_TOTAL ,;
		         MIN(F1_DTDIGIT) F1_DTDIGIT, MIN(D1_FORNECE) D1_FORNECE,;
		         MIN(D1_LOJA)    D1_LOJA   , MIN(A2_NOME) A2_NOME      ,;         
		         MIN(F1_DTLANC)  F1_DTLANC , MIN(F1_EST)  F1_EST       ,MIN(D1_TES) D1_TES       , MIN(D1_CF) D1_CF       ,;        
					E2_VALOR,       F1_VALBRUT  ,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D1_BASEICM ELSE 0 END) D1_BASEICM,;
		         SUM(CASE WHEN F4_ICM = 'S' THEN D1_VALICM  ELSE 0 END) D1_VALICM ,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D1_BASEISS ELSE 0 END) D1_BASEISS,;
		         SUM(CASE WHEN F4_ISS = 'S' THEN D1_VALISS  ELSE 0 END) D1_VALISS ,;
		         SUM(D1_BRICMS)  D1_BRICMS , SUM(D1_ICMSRET) D1_ICMSRET,SUM(D1_BASIMP5) D1_BASIMP5, SUM(D1_VALIMP5) D1_VALIMP5,;
		         SUM(D1_BASIMP6) D1_BASIMP6, SUM(D1_VALIMP6) D1_VALIMP6,MIN(F1_MOEDA)   F1_MOEDA  ,;
		         ' ' D1_ITEM               , ' ' D1_COD                ,MIN(F1_ESPECIE) F1_ESPECIE
	
		    FROM %table:SD1% SD1 
		    JOIN %table:SF1% SF1
		      ON SF1.F1_FILIAL   = D1_FILIAL
		     AND SF1.F1_DOC      = D1_DOC
		     AND SF1.F1_SERIE    = D1_SERIE
		     AND SF1.F1_FORNECE  = D1_FORNECE
		     AND SF1.F1_LOJA     = D1_LOJA  
	        AND SF1.%NotDel%
	                
		    JOIN %table:SF4% SF4
		      ON SF4.F4_FILIAL   = %Exp:xFilial('SF4')%
		     AND SF4.F4_CODIGO   = D1_TES
		     AND SF4.%NotDel%
		       
		    JOIN %table:SA2% SA2
            ON SA2.A2_FILIAL   = SUBSTRING(D1_FILIAL,1,2)
	        AND SA2.A2_COD      = D1_FORNECE                  
	        AND SA2.A2_LOJA     = D1_LOJA    
	        AND SA2.%NotDel%        
	               
			 JOIN (
			      select SE2.E2_FILIAL, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_TIPO, E2_FORNECE, E2_LOJA, sum(SE2.E2_VALOR) E2_VALOR
			        from %table:SE2% SE2
			       where SE2.%NotDel%
			         and SE2.E2_TIPO = 'NF ' 
			    group by E2_FILIAL, E2_PREFIXO, E2_NUM, E2_TIPO, E2_FORNECE, E2_LOJA
			      ) SE2
			   ON SE2.E2_FILIAL  = SD1.D1_FILIAL
			  AND SE2.E2_PREFIXO = SD1.D1_SERIE
			  AND SE2.E2_NUM     = SD1.D1_DOC
			  AND SE2.E2_FORNECE = SD1.D1_FORNECE
			  AND SE2.E2_LOJA    = SD1.D1_LOJA

		   WHERE SD1.D1_FILIAL  >= %Exp:mv_par01%
		     AND SD1.D1_FILIAL  <= %Exp:mv_par02%
		     AND SF1.F1_DTDIGIT >= %Exp:Dtos(mv_par03)%
		     AND SF1.F1_DTDIGIT <= %Exp:Dtos(mv_par04)%
		     AND SD1.D1_SERIE   >= %Exp:mv_par05%
		     AND SD1.D1_SERIE   <= %Exp:mv_par06%
		     AND SD1.D1_CF      >= %Exp:mv_par07%
		     AND SD1.D1_CF      <= %Exp:mv_par08%
		     AND SD1.D1_FORNECE >= %Exp:mv_par09%
		     AND SD1.D1_FORNECE <= %Exp:mv_par11%
		     AND SD1.D1_LOJA    >= %Exp:mv_par10%
		     AND SD1.D1_LOJA    <= %Exp:mv_par12%
		     AND SD1.D1_DOC     >= %Exp:mv_par18%
		     AND SD1.D1_DOC     <= %Exp:mv_par19%
		     AND %Exp:cWhere%
			GROUP BY D1_FILIAL,D1_DOC,D1_SERIE,E2_VALOR,F1_VALBRUT
		   ORDER BY %Exp:cOrder%
	
	EndSql
EndIf

oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do relatório
oReport:SetMeter(SD1->(LastRec()))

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

PutSx1( cPerg, "01","Filial de?          " ,"Filial de?          " ,"Filial de?          " ,"mv_ch1","C",TamSX3('D1_FILIAL')[1] ,0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")
PutSx1( cPerg, "02","Filial Até?         " ,"Filial Até?         " ,"Filial Até?         " ,"mv_ch2","C",TamSX3('D1_FILIAL')[1] ,0,0,"G","","DLB"   ,"033"   ,"N","mv_par02")
PutSx1( cPerg, "03","Data de?            " ,"Data de?            " ,"Data de?            " ,"mv_ch3","D",08                     ,0,0,"G","",""      ,""      ,"N","mv_par03")
PutSx1( cPerg, "04","Data Até?           " ,"Data Até?           " ,"Data Até?           " ,"mv_ch4","D",08                     ,0,0,"G","",""      ,""      ,"N","mv_par04")
PutSx1( cPerg, "05","Serie de?           " ,"Serie de?           " ,"Serie de?           " ,"mv_ch5","C",03                     ,0,0,"G","",""      ,""      ,"N","mv_par05")
PutSx1( cPerg, "06","Serie Até?          " ,"Serie Até?          " ,"Serie Até?          " ,"mv_ch6","C",03                     ,0,0,"G","",""      ,""      ,"N","mv_par06")
PutSx1( cPerg, "07","CFOP de?            " ,"CFOP de?            " ,"CFOP de?            " ,"mv_ch7","C",05                     ,0,0,"G","","13"    ,""      ,"N","mv_par07")
PutSx1( cPerg, "08","CFOP Até?           " ,"CFOP Até?           " ,"CFOP Até?           " ,"mv_ch8","C",05                     ,0,0,"G","","13"    ,""      ,"N","mv_par08")
PutSx1( cPerg, "09","Fornecedor de?      " ,"Fornecedor de?      " ,"Fornecedor de?      " ,"mv_ch9","C",TamSX3('D1_FORNECE')[1],0,0,"G","","SA2"   ,"001"   ,"N","mv_par09")
PutSx1( cPerg, "10","Loja de?            " ,"Loja de?            " ,"Loja de?            " ,"mv_cha","C",TamSX3('D1_LOJA'   )[1],0,0,"G","",""      ,"002"   ,"N","mv_par10")
PutSx1( cPerg, "11","Fornecedor Até?     " ,"Fornecedor Até?     " ,"Fornecedor Até?     " ,"mv_chb","C",TamSX3('D1_FORNECE')[1],0,0,"G","","SA1"   ,"001"   ,"N","mv_par11")
PutSx1( cPerg, "12","Loja Até?           " ,"Loja Até?           " ,"Loja Até?           " ,"mv_chc","C",TamSX3('D1_LOJA'   )[1],0,0,"G","",""      ,"002"   ,"N","mv_par12")
PutSx1( cPerg, "13","Gera Duplicata?     " ,"Gera Duplicata?     " ,"Gera Duplicata?     " ,"mv_chd","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par13","Sim"      ,,,,"Não",,,"Ambos")
PutSx1( cPerg, "14","Já Contabilizado?   " ,"Já Contabilizado?   " ,"Já Contabilizado?   " ,"mv_che","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par14","Sim"      ,,,,"Não",,,"Ambos")
PutSx1( cPerg, "15","Tipo Relatório?     " ,"Tipo Relatório?     " ,"Tipo Relatório?     " ,"mv_chf","N",01                     ,0,1,"C","",""      ,""      ,"N","mv_par15","Contábil" ,,,,"Compras",,,"Cpras.Analítico")
PutSx1( cPerg, "16","Considera Devolução?" ,"Considera Devolução?" ,"Considera Devolução?" ,"mv_chg","N",01                     ,0,2,"C","",""      ,""      ,"N","mv_par16","Sim"      ,,,,"Não"          )
PutSx1( cPerg, "17","Não considera CFOPs?" ,"Não considera CFOPs?" ,"Não considera CFOPs?" ,"mv_chh","C",TamSX3('D1_DOC'    )[1],0,1,"R","","13"    ,""      ,"N","mv_par17",""         ,"","","D1_CF")
PutSx1( cPerg, "18","No.Docto de?       ?" ,"No.Docto de?        " ,"No.Docto de?       ?" ,"mv_chi","C",TamSX3('D1_DOC'    )[1],0,1,"G","","SF1"   ,"018"   ,"N","mv_par18")
PutSx1( cPerg, "19","No.Docto Até?      ?" ,"No.Docto Até?       " ,"No.Docto Até?      ?" ,"mv_chj","C",TamSX3('D1_DOC'    )[1],0,1,"G","","SF1"   ,"018"   ,"N","mv_par19")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil                                       

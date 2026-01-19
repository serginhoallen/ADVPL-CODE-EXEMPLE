#Include "Protheus.ch"
#Include "REPORT.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR055   ºAutor  ³ Experfite          º Data ³  28/05/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rel.Auxiliar Contabilização Compras                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR055()

Local   oReport
Local   aArea    := GetArea()
Private _cTitDat := ''
Private _cTitBco := ''
Private _xValAnt := ''
Private _lImpVal := .F.

//-- Interface de impressao
oReport := ReportDef()
oReport:PrintDialog()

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
±±³Uso       ³ AMBR055                                                    ³±±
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
oReport:= TReport():New("AMBR055","Rel.Auxiliar Ctb.Compras","AMBR055", {|oReport| ReportPrint(oReport,cAliasQry)},"Emite relatório auxiliar para verificar contabilização de compras") 
oReport:SetTotalInLine(.F.)
oReport:SetLandScape(.T.)  
//-- Tipo de impressão selecionado. Opções: 1-Arquivo,2-Impressora,3-
//-- email,4-Planilha e 5-Html
oReport:SetDevice(4)

AjustaSX1(oReport:uParam)

Pergunte(oReport:uParam,.F.)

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
Aadd( aOrdem, "Data" )

oMovtoC:= TRSection():New(oReport,"Rel.Auxiliar Ctb.Compras",{"SF1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oMovtoC:SetTotalInLine(.F.)
oMovtoC:SetTotalText("Total Geral -->") 
TRCell():New(oMovtoC,"F1_FILIAL" ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_DOC"    ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_SERIE"  ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_FORNECE","SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_LOJA"   ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"A2_NOME"   ,"SA2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_EST"    ,"SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_EMISSAO","SF1",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_VALBRUT","SF1","Vlr.Total NF"        ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_XVALDB" ,"SE5","Vlr.Debito"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR55Ctb(cAliasQry,1) } )
TRCell():New(oMovtoC,"F1_XVALCR" ,"SE5","Vlr.Credito"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR55Ctb(cAliasQry,2) } )
TRCell():New(oMovtoC,"CT2_DC"    ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR55Ctb(cAliasQry,3) } )
TRCell():New(oMovtoC,"CT2_DEBITO","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_CREDIT","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_HIST"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_LOTE"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_SBLOTE","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_DOC"   ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"CT2_LINHA" ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoC,"F1_XLA"    ,"SF1","Contab.?"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR55Ctb(cAliasQry,4) } )

//---------------------------------------------------------------------------------------
//-- Define a quebra por Data           
//---------------------------------------------------------------------------------------
DEFINE BREAK oBrkDat OF oMovtoC ;       
       WHEN  {|| (cAliasQry)->F1_EMISSAO } ;
  	 	 TITLE ""

oBrkDat:OnBreak({|x,y| _cTitDat := "Total dia " + Dtoc(Stod(x)) + " --> " }) 
oBrkDat:SetTotalText( {|| _cTitDat } )

TRFunction():New(oMovtoC:Cell("F1_VALBRUT"),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("F1_XVALDB" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoC:Cell("F1_XVALCR" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR55Ctb ³ Autor ³ Experfite             ³ Data ³28/05/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna informacoes contabeis referentes a compras         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR55Ctb(cAliasQry,nRet)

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
	If !Empty((cAliasQry)->F1_VALBRUT) 
		xRet := 'SIM'                                                                
	Else
		xRet := 'NAO'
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

cWhere := "%"
If !Empty(mv_par05)
	cWhere += "E5_BANCO = '"+mv_par05+"' AND "
EndIf
If !Empty(mv_par06)
	cWhere += "E5_AGENCIA = '"+mv_par06+"' AND "
EndIf
If !Empty(mv_par07)
	cWhere += "E5_CONTA   = '"+mv_par07+"' AND "
EndIf
If mv_par08 == 1 //-- Já contabilizado
	cWhere += "E5_LA = 'S' AND "
ElseIf mv_par08 == 2 //-- Não contabilizado
	cWhere += "E5_LA IN ( ' ', 'N' ) AND "
EndIf		
cWhere += "SE5.D_E_L_E_T_ = ' '" 
cWhere += "%"

cOrder := "%" 
cOrder += "E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA"
cOrder += "%"     

oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
 
     Column F1_EMISSAO as Date

	  SELECT F1_FILIAL , F1_DOC    , F1_SERIE  , F1_VALBRUT, F1_EMISSAO, F1_FORNECE, F1_LOJA   , A2_NOME   ,;         
	         F1_DTLANC , CT2_DC    , CT2_DEBITO, CT2_CREDIT, CT2_HIST  , CT2_LOTE  , CT2_SBLOTE, CT2_DOC   ,;
	         CT2_LINHA , CT2_VALOR 

	    FROM %table:SF1% SF1 
	    JOIN %table:SD1% SD1
	      ON SD1.D1_FILIAL   = F1_FILIAL
	     AND SD1.D1_DOC      = F1_DOC
	     AND SD1.D1_SERIE    = F1_SERIE
	    JOIN %table:CT2% CT2
         ON CT2.CT2_FILIAL  = F1_FILIAL
        AND CT2.CT2_KEY     = F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+E5_TIPO+E5_DATA+E5_CLIFOR+E5_LOJA+E5_SEQ
        AND CT2.CT2_DC     <> '4'
        AND CT2.D_E_L_E_T_  = ' '

	   WHERE SE5.E5_FILIAL  >= %Exp:mv_par01%
	     AND SE5.E5_FILIAL  <= %Exp:mv_par02%
	     AND SE5.E5_DATA    >= %Exp:Dtos(mv_par03)%
	     AND SE5.E5_DATA    <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere%

	   UNION ALL

	  SELECT E5_FILIAL , E5_BANCO  , E5_AGENCIA, E5_CONTA  , E5_VALOR , E5_DATA   , E5_TIPODOC, E5_MOTBX   ,;         
	         E5_PREFIXO, E5_NUMERO , E5_PARCELA, E5_TIPO   , E5_LA    , E5_CLIFOR , E5_LOJA   , E5_SEQ     ,;
	         CT2_DC    , CT2_DEBITO, CT2_CREDIT, CT2_HIST  , CT2_LOTE , CT2_SBLOTE, CT2_DOC   , CT2_LINHA  ,;
	         CT2_VALOR , E5_RECPAG , E5_DOCUMEN

	    FROM %table:SE5% SE5 
	    JOIN %table:CT2% CT2
         ON CT2.CT2_FILIAL  = E5_FILIAL
        AND CT2.CT2_KEY     = E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+'                 '+E5_DATA
        AND CT2.CT2_DC     <> '4'
        AND CT2.D_E_L_E_T_  = ' '


	   WHERE SE5.E5_FILIAL  >= %Exp:mv_par01%
	     AND SE5.E5_FILIAL  <= %Exp:mv_par02%
	     AND SE5.E5_DATA    >= %Exp:Dtos(mv_par03)%
	     AND SE5.E5_DATA    <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere%

	   UNION ALL

	  SELECT E5_FILIAL , E5_BANCO  , E5_AGENCIA, E5_CONTA  , E5_VALOR , E5_DATA   , E5_TIPODOC, E5_MOTBX   ,;         
	         E5_PREFIXO, E5_NUMERO , E5_PARCELA, E5_TIPO   , E5_LA    , E5_CLIFOR , E5_LOJA   , E5_SEQ     ,;
	         CT2_DC    , CT2_DEBITO, CT2_CREDIT, CT2_HIST  , CT2_LOTE , CT2_SBLOTE, CT2_DOC   , CT2_LINHA  ,;
	         CT2_VALOR , E5_RECPAG , E5_DOCUMEN

	    FROM %table:SE5% SE5 
	    JOIN %table:CT2% CT2
         ON CT2.CT2_FILIAL  = E5_FILIAL
        AND CT2.CT2_KEY     = E5_FILIAL
        AND CT2.CT2_DATA    = E5_DATA
        AND CT2.CT2_VALOR   = E5_VALOR
        AND CT2.CT2_DC     <> '4'
        AND CT2.D_E_L_E_T_  = ' '

	   WHERE SE5.E5_FILIAL  >= %Exp:mv_par01%
	     AND SE5.E5_FILIAL  <= %Exp:mv_par02%
	     AND SE5.E5_DATA    >= %Exp:Dtos(mv_par03)%
	     AND SE5.E5_DATA    <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere%

	   UNION ALL

	  SELECT E5_FILIAL , E5_BANCO  , E5_AGENCIA, E5_CONTA  , E5_VALOR , E5_DATA   , E5_TIPODOC, E5_MOTBX   ,;         
	         E5_PREFIXO, E5_NUMERO , E5_PARCELA, E5_TIPO   , E5_LA    , E5_CLIFOR , E5_LOJA   , E5_SEQ     ,;
	         CT2_DC    , CT2_DEBITO, CT2_CREDIT, CT2_HIST  , CT2_LOTE , CT2_SBLOTE, CT2_DOC   , CT2_LINHA  ,;
	         CT2_VALOR , E5_RECPAG , E5_DOCUMEN

	    FROM %table:SE5% SE5 
	    JOIN %table:CT2% CT2
         ON CT2.CT2_FILIAL  = E5_FILIAL
        AND CT2.CT2_KEY     = ' '
        AND CT2.CT2_DATA    = E5_DATA
        AND CT2.CT2_VALOR   = E5_VALOR
        AND CT2.CT2_DC     <> '4'
        AND CT2.D_E_L_E_T_  = ' '

	   WHERE SE5.E5_FILIAL  >= %Exp:mv_par01%
	     AND SE5.E5_FILIAL  <= %Exp:mv_par02%
	     AND SE5.E5_DATA    >= %Exp:Dtos(mv_par03)%
	     AND SE5.E5_DATA    <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere%

	   UNION ALL

	  SELECT E5_FILIAL    , E5_BANCO      , E5_AGENCIA    , E5_CONTA     , E5_VALOR    , E5_DATA       , E5_TIPODOC , E5_MOTBX     ,;         
	         E5_PREFIXO   , E5_NUMERO     , E5_PARCELA    , E5_TIPO      , E5_LA       , E5_CLIFOR     , E5_LOJA    , E5_SEQ       ,;
	         ' ' CT2_DC   , ' ' CT2_DEBITO, ' ' CT2_CREDIT, ' ' CT2_HIST , ' ' CT2_LOTE, ' ' CT2_SBLOTE, ' ' CT2_DOC, ' ' CT2_LINHA,;
	           0 CT2_VALOR, E5_RECPAG     , E5_DOCUMEN

	    FROM %table:SE5% SE5 
	
	   WHERE SE5.E5_FILIAL  >= %Exp:mv_par01%
	     AND SE5.E5_FILIAL  <= %Exp:mv_par02%
	     AND SE5.E5_DATA    >= %Exp:Dtos(mv_par03)%
	     AND SE5.E5_DATA    <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere%
        AND NOT EXISTS ( SELECT  1 FROM %table:CT2% CT2
                          WHERE  CT2.CT2_FILIAL = E5_FILIAL
                            AND  CT2.CT2_DATA   = E5_DATA 
                            AND  CT2.CT2_VALOR  = E5_VALOR
                            AND  CT2.CT2_DC    <> '4' 
                            AND  CT2.D_E_L_E_T_ = ' '
                            AND (CT2.CT2_KEY    = E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_DATA+E5_CLIFOR+E5_LOJA+E5_SEQ
                             OR  CT2.CT2_KEY    = E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+'                 '+E5_DATA 
                             OR  CT2.CT2_KEY    = E5_FILIAL
                             OR  CT2.CT2_KEY    = ' ') )

  	   ORDER BY %Exp:cOrder% 

EndSql

oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do relatório
oReport:SetMeter(SE5->(LastRec()))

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

PutSx1( cPerg, "01","Filial de?          " ,"Filial de?          " ,"Filial de?          " ,"mv_ch1","C",TamSX3('E5_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")
PutSx1( cPerg, "02","Filial Até?         " ,"Filial Até?         " ,"Filial Até?         " ,"mv_ch2","C",TamSX3('E5_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par02")
PutSx1( cPerg, "03","Data de?            " ,"Data de?            " ,"Data de?            " ,"mv_ch3","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par03")
PutSx1( cPerg, "04","Data Até?           " ,"Data Até?           " ,"Data Até?           " ,"mv_ch4","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par04")
PutSx1( cPerg, "05","Banco?              " ,"Banco?              " ,"Banco?              " ,"mv_ch5","C",03                    ,0,1,"G","","SA6"   ,""      ,"N","mv_par05")
PutSx1( cPerg, "06","Agência?            " ,"Agência?            " ,"Agência?            " ,"mv_ch6","C",05                    ,0,1,"G","",""      ,""      ,"N","mv_par06")
PutSx1( cPerg, "07","Conta?              " ,"Conta?              " ,"Conta?              " ,"mv_ch7","C",10                    ,0,1,"G","",""      ,""      ,"N","mv_par07")
PutSx1( cPerg, "08","Já Contabilizado?   " ,"Já Contabilizado?   " ,"Já Contabilizado?   " ,"mv_ch8","N",01                    ,0,1,"C","",""      ,""      ,"N","mv_par08","Sim",,,,"Não",,,"Ambos")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil                                       

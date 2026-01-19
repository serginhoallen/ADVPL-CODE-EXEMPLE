#Include "Protheus.ch"
#Include "REPORT.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR050   ºAutor  ³ Experfite          º Data ³  19/05/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rel.Auxiliar Contabilização Bancos                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR050()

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
±±³Uso       ³ AMBR050                                                    ³±±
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
oReport:= TReport():New("AMBR050","Rel.Auxiliar Ctb.Bancos","AMBR050", {|oReport| ReportPrint(oReport,cAliasQry)},"Emite relatório auxiliar para verificar contabilização dos bancos") 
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
Aadd( aOrdem, "Banco" )

oMovtoB:= TRSection():New(oReport,"Rel.Auxiliar Ctb.Bancos",{"SE5"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oMovtoB:SetTotalInLine(.F.)
oMovtoB:SetTotalText("Total Geral -->") 
TRCell():New(oMovtoB,"E5_FILIAL" ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_BANCO"  ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_AGENCIA","SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_CONTA"  ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_VALOR"  ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,5) } )
TRCell():New(oMovtoB,"E5_RECPAG" ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_XVLREC" ,"SE5","Vlr.Recebido"        ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,6) } )
TRCell():New(oMovtoB,"E5_XVLPAG" ,"SE5","Vlr.Pago"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,7) } )
TRCell():New(oMovtoB,"E5_XVALDB" ,"SE5","Vlr.Debito"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,1) } )
TRCell():New(oMovtoB,"E5_XVALCR" ,"SE5","Vlr.Credito"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,2) } )
TRCell():New(oMovtoB,"E5_DATA"   ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_TIPODOC","SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_MOTBX"  ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_DC"    ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,3) } )
TRCell():New(oMovtoB,"CT2_DEBITO","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_CREDIT","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_HIST"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_LOTE"  ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_SBLOTE","CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_DOC"   ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"CT2_LINHA" ,"CT2",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_PREFIXO","SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_NUMERO" ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_PARCELA","SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_TIPO"   ,"SE5",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oMovtoB,"E5_LA"     ,"SE5","Contab.?"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR50Ctb(cAliasQry,4) } )

//---------------------------------------------------------------------------------------
//-- Define a quebra por Banco e Data           
//---------------------------------------------------------------------------------------
DEFINE BREAK oBrkDat OF oMovtoB ;       
       WHEN  {|| (cAliasQry)->E5_BANCO+(cAliasQry)->E5_AGENCIA+(cAliasQry)->E5_CONTA+Dtos((cAliasQry)->E5_DATA) } ;
  	 	 TITLE ""

oBrkDat:OnBreak({|x,y| _cTitDat := "Total dia " + Dtoc(Stod(Substr(x,19))) + " --> " }) 
oBrkDat:SetTotalText( {|| _cTitDat } )

TRFunction():New(oMovtoB:Cell("E5_VALOR"  ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVLREC" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVLPAG" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVALDB" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVALCR" ),/*cId*/,"SUM",oBrkDat,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//---------------------------------------------------------------------------------------
//-- Define a quebra por Banco           
//---------------------------------------------------------------------------------------
DEFINE BREAK oBrkBco OF oMovtoB ;       
       WHEN  {|| (cAliasQry)->E5_BANCO+(cAliasQry)->E5_AGENCIA+(cAliasQry)->E5_CONTA } ;
  	 	 TITLE ""

oBrkBco:OnBreak({|x,y| _cTitBco := "Total do Banco --> " + Transform(x,'@R XXX XXXXX XXXXXXXXXX') }) 
oBrkBco:SetTotalText( {|| _cTitBco } )

TRFunction():New(oMovtoB:Cell("E5_VALOR"  ),/*cId*/,"SUM",oBrkBco,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVLREC" ),/*cId*/,"SUM",oBrkBco,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVLPAG" ),/*cId*/,"SUM",oBrkBco,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVALDB" ),/*cId*/,"SUM",oBrkBco,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oMovtoB:Cell("E5_XVALCR" ),/*cId*/,"SUM",oBrkBco,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR50Ctb ³ Autor ³ Experfite             ³ Data ³20/05/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna informacoes contabeis referentes ao movto bancario ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR50Ctb(cAliasQry,nRet)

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
	If AllTrim((cAliasQry)->E5_LA) == 'S'
		xRet := 'SIM'                                                                
	Else
		xRet := 'NAO'
	EndIf				
ElseIf nRet == 5 //-- Valor do Movto
	cChave   := Str((cAliasQry)->E5_VALOR)+(cAliasQry)->(E5_RECPAG+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_TIPODOC+CT2_DOC) 
	_lImpVal := .F.
	If _xValAnt != cChave
		_xValAnt := cChave
		_lImpVal := .T.
		xRet := (cAliasQry)->E5_VALOR   
	Else
		xRet := 0
	EndIf				 
ElseIf nRet == 6 //-- Valor Recebido
	If (cAliasQry)->E5_RECPAG = 'R' .And. _lImpVal
		xRet := (cAliasQry)->E5_VALOR
	Else
		xRet := 0
	EndIf
ElseIf nRet == 7 //-- Valor Pago
	If (cAliasQry)->E5_RECPAG = 'P' .And. _lImpVal
		xRet := (cAliasQry)->E5_VALOR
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
 
     Column E5_DATA as Date

	  SELECT E5_FILIAL , E5_BANCO  , E5_AGENCIA, E5_CONTA  , E5_VALOR , E5_DATA   , E5_TIPODOC, E5_MOTBX   ,;         
	         E5_PREFIXO, E5_NUMERO , E5_PARCELA, E5_TIPO   , E5_LA    , E5_CLIFOR , E5_LOJA   , E5_SEQ     ,;
	         CT2_DC    , CT2_DEBITO, CT2_CREDIT, CT2_HIST  , CT2_LOTE , CT2_SBLOTE, CT2_DOC   , CT2_LINHA  ,;
	         CT2_VALOR , E5_RECPAG , E5_DOCUMEN

	    FROM %table:SE5% SE5 
	    JOIN %table:CT2% CT2
         ON CT2.CT2_FILIAL  = E5_FILIAL
        AND CT2.CT2_KEY     = E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_DATA+E5_CLIFOR+E5_LOJA+E5_SEQ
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

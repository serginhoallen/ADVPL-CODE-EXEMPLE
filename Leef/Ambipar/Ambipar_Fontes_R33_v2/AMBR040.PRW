#Include "Protheus.ch"
#Include "REPORT.CH" 

Static _aTesItem := {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR040   ºAutor  ³ Experfite          º Data ³  26/03/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ EFD Contribuicoes - Relatorio Auxiliar                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR040()

Local   oReport
Local   aArea    := GetArea()
Private _cTit    := ''
Private _cNomArq := ''
Private _aDoctos := {}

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
±±³Uso       ³ AMBR040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local   oReport
Local   cAliasQry  := GetNextAlias()
Local   cAliasQry2 := GetNextAlias()
Local   cAliasQry3 := GetNextAlias()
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
oReport:= TReport():New("AMBR040","Rel.Auxiliar EFD Contribuições","AMBR040", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3)},"Emite as contribuições de cada CST do PIS/COFINS.") 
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
Aadd( aOrdem, "CST"  ) 
Aadd( aOrdem, "CFOP" ) 

oDoctoS:= TRSection():New(oReport,"Rel.Auxiliar EFD Contribuições",{"SFT"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoS:SetTotalInLine(.F.)
oDoctoS:SetTotalText("Total Geral -->") 
TRCell():New(oDoctoS,"FT_FILIAL" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_SERIE"  ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_NFISCAL","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_NFELETR","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ENTRADA","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ESPECIE","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_XMODELO","SFT","Modelo"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| AModNot((cAliasQry)->FT_ESPECIE) } )
TRCell():New(oDoctoS,"FT_PRODUTO","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XTES"   ,"SFT","TES"                 ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Tes((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV)})

TRCell():New(oDoctoS,"FT_CFOP"   ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XBLOCO" ,"SFT","Bloco SPED"          ,/*Picture*/    ,20         ,/*lPixel*/,{|| U_AMR40Blc((cAliasQry)->FT_FILIAL , ;
                                                                                                                     Iif(!Empty((cAliasQry)->FT_NFELETR),AllTrim((cAliasQry)->FT_NFELETR),(cAliasQry)->FT_NFISCAL), ;
                                                                                                                     (cAliasQry)->FT_SERIE  )})
                                
TRCell():New(oDoctoS,"FT_VALCONT","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_CSTPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_BASEPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ALIQPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_VALPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_CSTCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_BASECOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ALIQCOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_VALCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XBASICM","SFT","Base ICM"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     1,1)})

TRCell():New(oDoctoS,"FT_XALQICM","SFT","Aliq.ICM"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     1,2)})

TRCell():New(oDoctoS,"FT_XVALICM","SFT","Valor ICM"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     1,3)})

TRCell():New(oDoctoS,"FT_CODISS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 

TRCell():New(oDoctoS,"FT_XBASISS","SFT","Base ISS"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     2,1)})

TRCell():New(oDoctoS,"FT_XALQISS","SFT","Aliq.ISS"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     2,2)})

TRCell():New(oDoctoS,"FT_XVALISS","SFT","Valor ISS"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR40Imp((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     (cAliasQry)->FT_BASEICM, ;
                                                                                                                     (cAliasQry)->FT_ALIQICM, ;
                                                                                                                     (cAliasQry)->FT_VALICM , ;
                                                                                                                     2,3)})

TRCell():New(oDoctoS,"FT_DTCANC" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

//---------------------------------------------------------------------------------------
//-- Define a quebra por CST ou CFOP
//---------------------------------------------------------------------------------------
DEFINE BREAK oBreak OF oDoctoS ;
       WHEN  {|| Iif(oReport:Section(1):GetOrder() == 1,(cAliasQry)->FT_TIPOMOV+(cAliasQry)->FT_CSTPIS,(cAliasQry)->FT_TIPOMOV+(cAliasQry)->FT_CFOP) } ;
  	 	 TITLE ""

oBreak:OnBreak({|x,y| _cTit := Iif(Len(x) <= 3,"Total CST --> ","Total CFOP --> ") + Substr(x,2) }) 
oBreak:SetTotalText( {|| _cTit } )
TRFunction():New(oDoctoS:Cell("FT_VALCONT"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_BASEPIS"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_VALPIS" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_BASECOF"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_VALCOF" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_XBASICM"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_XVALICM"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_XBASISS"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoS:Cell("FT_XVALISS"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oDoctoC:= TRSection():New(oReport,"Documentos Cancelados",{"SFT"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoC:SetPageBreak(.T.)
oDoctoC:SetTotalInLine(.F.)
oDoctoC:SetTotalText("Total Cancelado --> ") 
TRCell():New(oDoctoC,"FT_FILIAL" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_SERIE"  ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_NFISCAL","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_ENTRADA","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_ESPECIE","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_XMODELO","SFT","Modelo"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| AModNot((cAliasQry)->FT_ESPECIE) } )
TRCell():New(oDoctoC,"FT_PRODUTO","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_CFOP"   ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_VALCONT","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_CSTPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_BASEPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_ALIQPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_VALPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_CSTCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_BASECOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_ALIQCOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_VALCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"FT_DTCANC" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRFunction():New(oDoctoC:Cell("FT_VALCONT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oDoctoF:= TRSection():New(oReport,"Títulos F100",{"SE1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoF:SetPageBreak(.T.)
oDoctoF:SetTotalInLine(.F.)
oDoctoF:SetTotalText("Total Titulos --> ") 
TRCell():New(oDoctoF,"F100_FILIAL" ,"SE1","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_PREFIXO","SE1","Prefixo"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_NUM"    ,"SE1","Numero"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_PARCELA","SE1","Parcela"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_TIPO"   ,"SE1","Tipo"                ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_EMISSAO","SE1","DT Emissao"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_NATUREZ","SE1","Natureza"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoF,"F100_XBLOCO" ,"SE1","Bloco SPED"          ,/*Picture*/    ,20         ,/*lPixel*/,{|| U_AMR40Tit((cAliasQry3)->F100_FILIAL ,;
                                                                                                                       (cAliasQry3)->F100_PAGREC ,; 
                                                                                                                       (cAliasQry3)->F100_CLIEFOR+(cAliasQry3)->F100_LOJA, ; 
                                                                                                                       (cAliasQry3)->F100_EMISSAO,; 
                                                                                                                       (cAliasQry3)->F100_VALOR  )})

TRCell():New(oDoctoF,"F100_PAGREC" ,"SE1","Pag/Rec"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_VALPAG" ,"SE1","Vlr.Pagar"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoF,"F100_VALREC" ,"SE1","Vlr.Receber"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRFunction():New(oDoctoF:Cell("F100_VALPAG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoF:Cell("F100_VALREC"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return(oReport)
                                                                          			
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
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3)

Local nCnt     := 0   
Local cWhere   := ''
Local cOrder   := ''
Local nOrder   := oReport:Section(1):GetOrder()
Local cTipoTit	:= MVTAXA + "|" + MVPROVIS + "|" + MVABATIM + "|" + "PR|PRE"
Local cSerF100 := SuperGetMv('MV_DCSSPD',,'')
Local cEspF100 := SuperGetMv("MV_DOCSPD",,'')	
Local cSerIn   := ''
Local cEspIn   := ''

For nCnt := 1 To Len(cSerF100)
	If Substr(cSerF100,nCnt,1) == ';' .Or. ;
		Substr(cSerF100,nCnt,1) == '/' .Or. ;
		Substr(cSerF100,nCnt,1) == '-' .Or. ;
		Substr(cSerF100,nCnt,1) == ','
	   cSerIn += "', '"
	ElseIf nCnt == 1
		cSerIn += "'"	   	
	EndIf 
	cSerIn += Substr(cSerF100,nCnt,1)
Next nCnt			       
If !Empty(cSerIn)
	cSerIn += "'"
EndIf	

For nCnt := 1 To Len(cEspF100)
	If Substr(cEspF100,nCnt,1) == ';' .Or. ;
		Substr(cEspF100,nCnt,1) == '/' .Or. ;
		Substr(cEspF100,nCnt,1) == '-' .Or. ;
		Substr(cEspF100,nCnt,1) == ','
	   cEspIn += "', '"
	ElseIf nCnt == 1
		cEspIn += "'"	   	
	EndIf 
	cEspIn += Substr(cEspF100,nCnt,1)
Next nCnt			       
If !Empty(cEspIn)
	cEspIn += "'"
EndIf	

//-- Realiza leitura do arquivo do Sped
_cNomArq := AllTrim(mv_par06)
ReadFileSpd()

cWhere := "%" 
If mv_par05 == 1 //-- Entrada   
	cWhere += "FT_TIPOMOV = 'E' AND "
ElseIf mv_par05 == 2 //-- Saida
	cWhere += "FT_TIPOMOV = 'S' AND "
EndIf		
cWhere += "SFT.D_E_L_E_T_ = ' '" 
cWhere += "%"

cOrder := "%" 
If nOrder == 1 //-- CST
   cOrder += "FT_TIPOMOV, FT_CSTPIS, FT_SERIE, FT_NFISCAL"
Else
   cOrder += "FT_TIPOMOV, FT_CFOP  , FT_SERIE, FT_NFISCAL"
EndIf   
cOrder  += "%"     

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
     
     Column FT_ENTRADA as Date

	  SELECT  * FROM %table:SFT% SFT
	   WHERE  FT_FILIAL  >= %Exp:mv_par01%
	     AND  FT_FILIAL  <= %Exp:mv_par02%
	     AND  FT_ENTRADA >= %Exp:Dtos(mv_par03)%
	     AND  FT_ENTRADA <= %Exp:Dtos(mv_par04)%
	     AND (FT_DTCANC  = ' ' OR FT_DTCANC > %Exp:Dtos(mv_par04)% )  
	     AND  %Exp:cWhere%
	   ORDER  BY %Exp:cOrder% 
EndSql 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

oReport:Section(2):BeginQuery()	
BeginSql Alias cAliasQry2
     Column FT_ENTRADA as Date

	  SELECT * FROM %table:SFT% SFT
	   WHERE FT_FILIAL  >= %Exp:mv_par01%
	     AND FT_FILIAL  <= %Exp:mv_par02%
	     AND FT_ENTRADA >= %Exp:Dtos(mv_par03)%
	     AND FT_ENTRADA <= %Exp:Dtos(mv_par04)%
	     AND FT_DTCANC  <> ' ' 
	     AND FT_DTCANC  >= %Exp:Dtos(mv_par03)% 
        AND FT_DTCANC  <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWhere% 
	   ORDER BY %Exp:cOrder% 
EndSql

oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)

cWheSE1 := "%"
cWheSE1 += "SE1.E1_ORIGEM  NOT IN ( 'FINA460 ','FINA280 ') AND " 
cWheSE1 += "SE1.E1_TIPO    NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") ) + " AND "
cWheSE1 += "SE1.E1_PREFIXO IN (   " + cSerIn + " ) AND "
cWheSE1 += "SE1.D_E_L_E_T_ = ' '  "       
cWheSE1 += "%"

cWheSE2 := "%"
cWheSE2 += "SE2.E2_ORIGEM  NOT IN ( 'FINA460 ','FINA280 ') AND " 
cWheSE2 += "SE2.E2_TIPO    NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") ) + " AND "
cWheSE2 += "SF1.F1_ESPECIE IN (   " + cEspIn + " ) AND "
cWheSE2 += "SE2.D_E_L_E_T_ = ' '  "
cWheSE2 += "%"

oReport:Section(3):BeginQuery()	
BeginSql Alias cAliasQry3
     Column F100_EMISSAO as Date

	  SELECT E1_FILIAL  F100_FILIAL , E1_PREFIXO F100_PREFIXO, E1_NUM     F100_NUM    , E1_PARCELA F100_PARCELA, E1_TIPO F100_TIPO  ,;
	         E1_VLCRUZ  F100_VALREC , E1_EMIS1   F100_EMISSAO, E1_NATUREZ F100_NATUREZ, 'R'        F100_PAGREC , 0       F100_VALPAG,;
	         E1_CLIENTE F100_CLIEFOR, E1_LOJA    F100_LOJA   , E1_VLCRUZ  F100_VALOR
	    FROM %table:SE1% SE1 
	    JOIN %table:SED% SED
	      ON SED.ED_FILIAL   = %xFilial:SED%
	     AND SED.ED_CODIGO   = SE1.E1_NATUREZ
  	     AND SED.%NotDel%
	   WHERE SE1.E1_FILIAL  >= %Exp:mv_par01%
	     AND SE1.E1_FILIAL  <= %Exp:mv_par02%
	     AND SE1.E1_EMIS1 >= %Exp:Dtos(mv_par03)%
	     AND SE1.E1_EMIS1 <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWheSE1%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' ' 
		  
 	   UNION ALL

	  SELECT E2_FILIAL  F100_FILIAL , E2_PREFIXO F100_PREFIXO, E2_NUM     F100_NUM    , E2_PARCELA F100_PARCELA, E2_TIPO   F100_TIPO  ,;
	         0          F100_VALREC , E2_EMIS1   F100_EMISSAO, E2_NATUREZ F100_NATUREZ, 'P'        F100_PAGREC , E2_VLCRUZ F100_VALPAG,;
            E2_FORNECE F100_CLIEFOR, E2_LOJA    F100_LOJA   , E2_VLCRUZ  F100_VALOR
	    FROM %table:SE2% SE2 
	    JOIN %table:SED% SED
	      ON SED.ED_FILIAL   = %xFilial:SED%
	     AND SED.ED_CODIGO   = SE2.E2_NATUREZ
  	     AND SED.%NotDel% 
	    JOIN %table:SF1% SF1
	      ON SF1.F1_FILIAL   = SE2.E2_FILIAL 
        AND SF1.F1_DOC      = SE2.E2_NUM
        AND SF1.F1_SERIE    = SE2.E2_PREFIXO
        AND SF1.F1_FORNECE  = SE2.E2_FORNECE
        AND SF1.F1_LOJA     = SE2.E2_LOJA
  	     AND SF1.%NotDel% 
	   WHERE SE2.E2_FILIAL  >= %Exp:mv_par01%
	     AND SE2.E2_FILIAL  <= %Exp:mv_par02%
	     AND SE2.E2_EMIS1 >= %Exp:Dtos(mv_par03)%
	     AND SE2.E2_EMIS1 <= %Exp:Dtos(mv_par04)%
	     AND %Exp:cWheSE2%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' '

EndSql

oReport:Section(3):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(SFT->(LastRec()))

oReport:Section(1):Print()
oReport:Section(2):Print()
oReport:Section(3):Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR40Tes ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a TES utiliza no movto fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR40Tes(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov)

Local cTes     := ''    
Local cChave   := cFilDoc+cDoc+cSerie+cClieFor+cLoja+cCodPro+cItem

If cTipoMov == 'E'
	//-- D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	cTes := Posicione('SD1',1,cChave,'D1_TES')
Else
	//-- D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM	
	cTes := Posicione('SD2',3,cChave,'D2_TES')
EndIf
	
Return cTes  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR40Tes ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a TES utiliza no movto fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR40Imp(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov,nBaseICM,nAliqICM,nValICM,nTipImp,nTipRet)

Local   cTes    := ''
Local   nRet    := 0
Default nTipImp := 1 //-- 1=ICM, 2=ISS 
Default nTipRet := 1 //-- 1=

cTes    := U_AMR40Tes(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov)
cCalICM := Posicione('SF4',1,xFilial('SF4')+cTes,'F4_ICM')
cCalISS := SF4->F4_ISS 

If nTipImp == 1 //-- ICM 
   If cCalICM == 'S'
		If nTipRet == 1
			nRet := nBaseICM
		ElseIf nTipRet == 2
			nRet := nAliqICM
		ElseIf nTipRet == 3
			nRet := nValICM
		EndIf									
	EndIf
ElseIf nTipImp == 2 //-- ISS
	If cCalISS == 'S'
		If nTipRet == 1
			nRet := nBaseICM
		ElseIf nTipRet == 2
			nRet := nAliqICM
		ElseIf nTipRet == 3
			nRet := nValICM
		EndIf									
	EndIf
EndIf		  
	   	
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReadFileSpd ³ Autor ³ Experfite          ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetura leitura do arquivo do SPED PIS/COFINS              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                  
Static Function ReadFileSpd()

Local cLinTxt  := ''
Local cDadTxt  := ''
Local nPos     := 0
Local nPosBlq  := 0
Local nPosDoc  := 0
Local nI       := 0 
Local aBlocos  := {} 
Local cBloco   := ''
Local cSerie   := ''
Local cDocto   := ''
Local cDocFim  := ''
Local cIndOpe  := ''
Local cCliFor  := ''
Local dDatEmi  := Ctod('')
Local nValOpe  := 0

//-- ARRAY aBlocos
//-- [01] - Bloco
//-- [02] - Serie do docto
//-- [03] - No.docto ou docto inicial
//-- [04] - Docto final               
//-- [05] - Indicador do tipo de operacao   
//-- [06] - codigo do cliente ou fornecedor
//-- [07] - Data de emissao                 
//-- [08] - Valor da operacao               

Aadd(aBlocos,{ 'A100', 6, 8, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'C100', 7, 8, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'C500', 5, 7, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'D100', 7, 9, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'D200', 4, 6, 7, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'D500', 7, 9, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ '1101', 5, 7, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ '1501', 5, 7, 0, 0, 0, 0, 0 } )
Aadd(aBlocos,{ 'F100', 0, 0, 0, 2, 3, 5, 6 } )

If File(_cNomArq)
	
	//-- Abre arquivo e posiciona no inicio
	FT_FUSE(_cNomArq)
	FT_FGOTOP()
	
	While !FT_FEOF()
		
		cLinTxt := FT_FREADLN()
		nPos    := 0
		nPosBlq := 0
		cDadTxt := ''
		cDocto  := ''
		cDocFim := ''
		cIndOpe := ''
		cCliFor := ''
		dDatEmi := Ctod('')
		nValOpe := 0
		
		For nI := 1 To Len(cLinTxt)
			If Substr(cLinTxt,nI,1) == '|'
				If nPos > 0
					If nPos == 1
						nPosBlq := Ascan(aBlocos,{ | e | e[1] == cDadTxt })
						If nPosBlq == 0
							Exit
						EndIf							
						cBloco  := cDadTxt 
					ElseIf nPosBlq > 0
						If aBlocos[nPosBlq,2] == nPos
							cSerie  := Padr(AllTrim(cDadTxt),Len(SFT->FT_SERIE))
						ElseIf aBlocos[nPosBlq,3] == nPos
							cDocto  := StrZero(Val(cDadTxt),Len(SFT->FT_NFISCAL))
						ElseIf aBlocos[nPosBlq,4] == nPos
							cDocFim := StrZero(Val(cDadTxt),Len(SFT->FT_NFISCAL))
						ElseIf aBlocos[nPosBlq,5] == nPos
							cIndOpe := cDadTxt
						ElseIf aBlocos[nPosBlq,6] == nPos
							cCliFor := Substr(cDadTxt,4)
						ElseIf aBlocos[nPosBlq,7] == nPos
							dDatEmi := Stod(Substr(cDadTxt,5,4)+Substr(cDadTxt,3,2)+Substr(cDadTxt,1,2))
						ElseIf aBlocos[nPosBlq,8] == nPos
							nValOpe := Val(StrTran(cDadTxt,',','.'))
						EndIf
					EndIf													 
				EndIf
				nPos += 1
				cDadTxt := ''
			Else
				cDadTxt += Substr(cLinTxt,nI,1)
			EndIf
		Next nI																
		
		If nPosBlq > 0 
			nPosDoc := Ascan(_aDoctos,{ | e | e[1] == cBloco })
			If nPosDoc == 0
				Aadd(_aDoctos, { cBloco, {} } )
				nPosDoc := Len(_aDoctos)
			EndIf
			If Empty(cDocFim)
				cDocFim := cDocto
			EndIf				
			Aadd(_aDoctos[nPosDoc,2], { cSerie, cDocto, cDocFim, cIndOpe, cCliFor, dDatEmi, nValOpe } )
		EndIf
		
		FT_FSKIP()
	EndDo
	
	//-- Fecha arquivo
	FT_FUSE()
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR40Blc ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica bloco de utilizacao do docto                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR40Blc(cFilDoc,cDoc,cSerie)

Local nI   := 0
Local cRet := ''
Local nPos := 0 

cDoc   := StrZero(Val(cDoc),Len(SFT->FT_NFISCAL))
cSerie := Padr(AllTrim(cSerie),Len(SFT->FT_SERIE))

For nI := 1 To Len(_aDoctos)
	nPos:= Ascan(_aDoctos[nI,2],{ | e | e[1] == cSerie .And. cDoc >= e[2] .And. cDoc <= e[3] })
	If nPos > 0 
		If !Empty(cRet)
			cRet += ';'
		EndIf			
		cRet += _aDoctos[nI,1]
	EndIf
Next nI
			
Return cRet			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR40Tit ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica bloco de utilizacao do titulo                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR40Tit(cFilTit,cPagRec,cClieFor,dDatEmi,nValor)

Local nI      := 0
Local cRet    := ''
Local nPos    := 0
Local cIndOpe := Iif(cPagRec == 'P','0','1')  

For nI := 1 To Len(_aDoctos)
	nPos:= Ascan(_aDoctos[nI,2],{ | e | e[4] == cIndOpe .And. e[5] == cFilTit+cClieFor .And. e[6] == dDatEmi .And. e[7] == nValor } )
	If nPos > 0 
		If !Empty(cRet)
			cRet += ';'
		EndIf			
		cRet += _aDoctos[nI,1]
	EndIf
Next nI
			
Return cRet			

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

PutSx1( cPerg, "01","Filial Origem de?   " ,"Filial Origem de?   " ,"Filial Origem de?   " ,"mv_ch1","C",TamSX3('FT_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")
PutSx1( cPerg, "02","Filial Origem Até?  " ,"Filial Origem Até?  " ,"Filial Origem Até?  " ,"mv_ch2","C",TamSX3('FT_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par02")
PutSx1( cPerg, "03","Data Emissão de?    " ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch3","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par03")
PutSx1( cPerg, "04","Data Emissão Até?   " ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch4","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par04")
PutSx1( cPerg, "05","Documento?          " ,"Documento?          " ,"Documento?          " ,"mv_ch5","N",01                    ,0,1,"C","",""      ,""      ,"N","mv_par05","Entrada",,,,"Saida",,,"Ambos")
PutSx1( cPerg, "06","Arq.Verificação?    " ,"Arq.Verificação?    " ,"Arq.Verificação?    " ,"mv_ch6","C",60                    ,0,1,"G","","AMBGET",""      ,"N","mv_par06")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil

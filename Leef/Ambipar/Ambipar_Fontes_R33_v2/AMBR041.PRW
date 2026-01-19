#Include "Protheus.ch"
#Include "REPORT.CH" 

Static _aTesItem := {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR041   ºAutor  ³ Experfite          º Data ³  26/03/14   º±±                         			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ EFD Contribuicoes - Relatorio Auxiliar                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR041()

Local   oReport
Local   aArea    	:= 	GetArea()

Private _cTit    	:= 	''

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
±±³Uso       ³ AMBR041                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local   oReport
Local   cAliasQry  := GetNextAlias()
Local   cAliasQry2 := GetNextAlias()
Local   cAliasQry3 := GetNextAlias()
Local   cAliasQry4 := GetNextAlias()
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
oReport:= TReport():New("AMBR041","Rel.Auxiliar EFD Contribuições","AMBR041", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3,cAliasQry4)},"Emite as contribuições de cada CST do PIS/COFINS.") 
oReport:SetTotalInLine(.F.)
oReport:SetLandScape(.T.)  
//-- Tipo de impressão selecionado. Opções: 1-Arquivo,2-Impressora,3-
//-- email,4-Planilha e 5-Html
oReport:SetDevice(4)

AjustaSX1(oReport:uParam)

Pergunte(oReport:uParam,.F.)


/*

If MV_PAR07 == 1
	MV_PAR07 := ''
Endif

If MV_PAR08 == 1
	MV_PAR08 := ''
Endif

*/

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

TRCell():New(oDoctoS,"FT_CLIEFOR"   ,"SFT","CNPJ"                 ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Tes((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     'CGC')})
                                                                                                                     
TRCell():New(oDoctoS,"FT_CLIEFOR"   ,"SFT","Razao Social"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Tes((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV, ;
                                                                                                                     'CF')})

TRCell():New(oDoctoS,"FT_SERIE"  ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_NFISCAL","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_NFELETR","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ENTRADA","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ESPECIE","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_XMODELO","SFT","Modelo"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| AModNot((cAliasQry)->FT_ESPECIE) } )
TRCell():New(oDoctoS,"FT_PRODUTO","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XTES"   ,"SFT","TES"                 ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Tes((cAliasQry)->FT_FILIAL , ;
                                                                                                                     (cAliasQry)->FT_NFISCAL, ;
                                                                                                                     (cAliasQry)->FT_SERIE  , ;
                                                                                                                     (cAliasQry)->FT_CLIEFOR, ;
                                                                                                                     (cAliasQry)->FT_LOJA   , ;
                                                                                                                     (cAliasQry)->FT_PRODUTO, ;
                                                                                                                     (cAliasQry)->FT_ITEM   , ;
                                                                                                                     (cAliasQry)->FT_TIPOMOV)})

TRCell():New(oDoctoS,"FT_CFOP"   ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XBLOCO" ,"SFT","Bloco SPED"          ,/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
                                
TRCell():New(oDoctoS,"FT_VALCONT","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_CSTPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_BASEPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ALIQPIS","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_VALPIS" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_CSTCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_BASECOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_ALIQCOF","SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoS,"FT_VALCOF" ,"SFT",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oDoctoS,"FT_XBASICM","SFT","Base ICM"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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

TRCell():New(oDoctoS,"FT_XALQICM","SFT","Aliq.ICM"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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

TRCell():New(oDoctoS,"FT_XVALICM","SFT","Valor ICM"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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

TRCell():New(oDoctoS,"FT_XBASISS","SFT","Base ISS"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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

TRCell():New(oDoctoS,"FT_XALQISS","SFT","Aliq.ISS"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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

TRCell():New(oDoctoS,"FT_XVALISS","SFT","Valor ISS"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| U_AMR41Imp((cAliasQry)->FT_FILIAL , ;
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
                           
//Bloco F100. Paulo Apolinario. 20.04.2015
oBlocoF100:= TRSection():New(oReport,"Títulos F100",{"SE1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oBlocoF100:SetPageBreak(.T.)
oBlocoF100:SetTotalInLine(.F.)
oBlocoF100:SetTotalText("Total Titulos --> ") 
TRCell():New(oBlocoF100,"F100_FILIAL" ,"SE1","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_CNPJ"   ,"SE1","CNPJ"           	    ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_NOME"   ,"SE1","Razao Social"        ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_PREFIXO","SE1","Prefixo"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_NUM"    ,"SE1","Numero"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_PARCELA","SE1","Parcela"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_TIPO"   ,"SE1","Tipo"                ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_ESPECIE","SE1","Especie"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_EMISSAO","SE1","DT Emissao"          ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_NATUREZ","SE1","Natureza"            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_XBLOCO" ,"SE1","Bloco SPED"          ,/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_PAGREC" ,"SE1","Pag/Rec"             ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_VALPAG" ,"SE1","Vlr.Pagar"           ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF100,"F100_VALREC" ,"SE1","Vlr.Receber"         ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRFunction():New(oBlocoF100:Cell("F100_VALPAG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oBlocoF100:Cell("F100_VALREC"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//Final Bloco F100.

//Bloco F600. Paulo Apolinario. 20.04.2015
oBlocoF600:= TRSection():New(oReport,"Títulos F600",{"SE1"},,/*Campos do SX3*/,/*Campos do SIX*/)
oBlocoF600:SetPageBreak(.T.)
oBlocoF600:SetTotalInLine(.F.)
oBlocoF600:SetTotalText("Total Titulos --> ") 
TRCell():New(oBlocoF600,"F600_FILIAL" 	,"SE1","Filial"              	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_CNPJ"		,"SE1","CNPJ"	              	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 
TRCell():New(oBlocoF600,"F600_NOME"		,"SE1","Razao Social"	    	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_PREFIXO"	,"SE1","Prefixo"             	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_NUM"    	,"SE1","Numero"              	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_PARCELA"	,"SE1","Parcela"             	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_TIPO"   	,"SE1","Tipo"                	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_DATA"		,"SE1","Data"          			,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_NATUREZ"	,"SE1","Natureza"     			,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_VALOR"	,"SE1","Valor Baixa"    		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_BPIS"		,"SE1","Base PIS"    			,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_PIS"		,"SE1","PIS"            		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_BCOFINS" ,"SE1","Base COFINS"         	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_COFINS" 	,"SE1","COFINS"             	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_BCSL" 	,"SE1","Base CSLL"        		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_CSLL" 	,"SE1","CSLL"             		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_BIRF" 	,"SE1","Base IRRF"        		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_IRRF" 	,"SE1","IRRF"             		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_BINS" 	,"SE1","Base INSS"        		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oBlocoF600,"F600_INSS" 	,"SE1","INSS"             		,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRFunction():New(oBlocoF600:Cell("F600_VALOR"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//Final Bloco F600.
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
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3,cAliasQry4)

Local nCnt     := 0   
Local cWhere   := ''
Local cOrder   := ''
Local nOrder   := oReport:Section(1):GetOrder()
//Local cTipoTit	:= MVTAXA + "|" + MVPROVIS + "|" + MVABATIM + "|" + "PR|PRE"
Local cTipoTit := "AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-|PR|TX|PRE"
Local cSerF100 := SuperGetMv('MV_DCSSPD',,'')
Local cEspF100 := SuperGetMv("MV_DOCSPD",,'')	
Local cSerIn   := ''
Local cEspIn   := ''         
Local aMotBx 	:= ReadMotBx()
Local cMotBx	:=	"CAN|DAC"

//Filtra Motivos de baixa que não movimentam banco
//Para excluir os acertos
For nCnt := 1 to Len(aMotBx)
	If Substr(aMotBx[nCnt],26,01) == "N"
	  cMotBx += "|" + Substr(aMotBx[nCnt],1,3)
	Endif
Next nCnt	                        
cMotBx := FormatIn( cMotBx, '|' )  
cMotBx := '%' + cMotBx + '%'
                
/*
//Teste F600. 13.05.2015
Local aF600Aux		:= {}
Local	aRegF600		:= {}
Local	AF600Tmp		:= {}
Local aReg1300		:= {}
Local aReg1700		:= {}  

aF600Aux:= FinSpdF600(Month(mv_par03),Year(mv_par03))  //Retornar retenções	
RegF600(@aRegF600,aF600Aux,@aReg1300,@aReg1700,@aF600Tmp)


Alert('Fim do Teste F600')
//Fim.
*/

For nCnt := 1 To Len(cSerF100)
	If Substr(cSerF100,nCnt,1) == ';' .Or. ;
		Substr(cSerF100,nCnt,1) == '/' .Or. ;
		Substr(cSerF100,nCnt,1) == '-' .Or. ;
		Substr(cSerF100,nCnt,1) == ','
	   cSerIn += "', '"
	ElseIf nCnt == 1
		cSerIn += "'"	   	
	EndIf
	If !(Substr(cSerF100,nCnt,1) $ ';/-,')                  
		cSerIn += Substr(cSerF100,nCnt,1)
	EndIf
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
	if !(Substr(cEspF100,nCnt,1) $ ';/-,') 
		cEspIn += Substr(cEspF100,nCnt,1)		
	EndIf 
Next nCnt			       
If !Empty(cEspIn)
	cEspIn += "'"
EndIf	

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

lUseAnd := .F.

cWheSE1 := "%"     
If cSerIn <> "' '"
	cWheSE1 += "SE1.E1_PREFIXO IN (" + cSerIn + ")"
	lUseAnd := .T.
Endif
If cTipoTit <> "' '"
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif             
/*
If !Empty(MV_PAR07)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO IN " + FormatIn(Alltrim(MV_PAR07),If("|"$Alltrim(MV_PAR07),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
If !Empty(MV_PAR08)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO NOT IN " + FormatIn(Alltrim(MV_PAR08),If("|"$Alltrim(MV_PAR08),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
*/
cWheSE1 += "%"

lUseAnd := .F.
cWheSE2 := "%"
//If cEspIn <> "' '"
//	cWheSE2 += "SF1.F1_ESPECIE IN (" + cEspIn + ")"
//	lUseAnd := .T.
//Endif
If cTipoTit <> "' '"
	cWheSE2 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
/*
If !Empty(MV_PAR07)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO IN " + FormatIn(Alltrim(MV_PAR07),If("|"$Alltrim(MV_PAR07),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
If !Empty(MV_PAR08)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO NOT IN " + FormatIn(Alltrim(MV_PAR08),If("|"$Alltrim(MV_PAR08),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
*/
cWheSE2 += "%"

If mv_par06 == 1       //Emissao

	oReport:Section(3):BeginQuery()	
	BeginSql Alias cAliasQry3
		Column F100_EMISSAO as Date        
	     
		SELECT 	  E1_FILIAL  	F100_FILIAL 
					, A1_CGC 		F100_CNPJ
					, A1_NOME 		F100_NOME
					, E1_PREFIXO 	F100_PREFIXO
					, E1_NUM     	F100_NUM    
					, E1_PARCELA 	F100_PARCELA
					, E1_TIPO 		F100_TIPO  
					, '' 				F100_ESPECIE  
					, E1_VLCRUZ  	F100_VALREC 
					, E1_EMISSAO 	F100_EMISSAO
					, E1_EMIS1   	F100_EMIS1
					, E1_NATUREZ 	F100_NATUREZ
					, 'R'        	F100_PAGREC 
					, 0       	 	F100_VALPAG
					, E1_CLIENTE 	F100_CLIEFOR
					, E1_LOJA    	F100_LOJA   
					, E1_VLCRUZ  	F100_VALOR
		
		FROM %table:SE1% SE1 
		
		JOIN %table:SED% SED
		  ON SED.ED_FILIAL   = '     '
		 AND SED.ED_CODIGO   = SE1.E1_NATUREZ
		 
		INNER JOIN %table:SA1% SA1 
		ON SUBSTRING(SE1.E1_FILIAL,1,2) = SA1.A1_FILIAL 
		AND E1_CLIENTE = A1_COD 
		AND E1_LOJA = A1_LOJA     
		AND SA1.%NotDel%
		 
		//Filtro do F100
		WHERE SE1.%NotDel%
		  AND SED.%NotDel%
	     AND SE1.E1_FILIAL  >= %Exp:mv_par01%
	     AND SE1.E1_FILIAL  <= %Exp:mv_par02%
	     AND SE1.E1_EMISSAO >= %Exp:Dtos(mv_par03)%
	     AND SE1.E1_EMISSAO <= %Exp:Dtos(mv_par04)%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' '       
		  AND SE1.E1_TIPO NOT IN ('AB-','FB-','FC-','FU-','IR-','IN-','IS-','PI-','CF-','CS-','FE-','IV-','PR ',' TX ','PR ','PRE')
		  AND %Exp:cWheSE1%
		
		UNION ALL
		
		SELECT 	  E2_FILIAL  F100_FILIAL
					, A2_CGC 	 F100_CNPJ
					, A2_NOME 	 F100_NOME
					, E2_PREFIXO F100_PREFIXO
					, E2_NUM     F100_NUM    
					, E2_PARCELA F100_PARCELA
					, E2_TIPO    F100_TIPO
					, F1_ESPECIE F100_ESPECIE  
					, 0          F100_VALREC 
					, E2_EMISSAO F100_EMISSAO
					, E2_EMIS1   F100_EMIS1
					, E2_NATUREZ F100_NATUREZ
					, 'P'        F100_PAGREC 
					, E2_VLCRUZ + E2_COFINS + E2_PIS + E2_CSLL + E2_INSS + E2_IRRF F100_VALPAG
					, E2_FORNECE F100_CLIEFOR
					, E2_LOJA    F100_LOJA   
					, E2_VLCRUZ + E2_COFINS + E2_PIS + E2_CSLL + E2_INSS + E2_IRRF F100_VALOR
		
		FROM %table:SE2% SE2 
		
		JOIN %table:SED% SED
		  ON SED.ED_FILIAL   = '     '
		 AND SED.ED_CODIGO   = SE2.E2_NATUREZ

		LEFT JOIN %table:SF1% SF1
		  ON SF1.F1_FILIAL   = SE2.E2_FILIAL 
		 AND SF1.F1_DOC      = SE2.E2_NUM
		 AND SF1.F1_SERIE    = SE2.E2_PREFIXO
		 AND SF1.F1_FORNECE  = SE2.E2_FORNECE
		 AND SF1.F1_LOJA     = SE2.E2_LOJA
		 AND SF1.%NotDel%
		
		INNER JOIN %table:SA2% SA2 
		ON SUBSTRING(SE2.E2_FILIAL,1,2) = SA2.A2_FILIAL 
		AND E2_FORNECE = A2_COD 
		AND E2_LOJA = A2_LOJA
		AND SA2.%NotDel%
		
		WHERE SE2.%NotDel%
		  AND SED.%NotDel%
	     AND SE2.E2_FILIAL  >= %Exp:mv_par01%
	     AND SE2.E2_FILIAL  <= %Exp:mv_par02%
	     AND SE2.E2_EMIS1 	>= %Exp:Dtos(mv_par03)%
	     AND SE2.E2_EMIS1 	<= %Exp:Dtos(mv_par04)%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' '
		  AND (SE2.E2_ORIGEM  = 'FINA050' OR (SE2.E2_ORIGEM = 'MATA100' AND SF1.F1_ESPECIE IN ('DUP')))
		  AND %Exp:cWheSE2%
		
		ORDER BY F100_PAGREC DESC, F100_EMISSAO, F100_CLIEFOR, F100_LOJA  
	
	EndSql
	
	oReport:Section(3):EndQuery(/*Array com os parametros do tipo Range*/) 

Else //Baixa

	oReport:Section(3):BeginQuery()	
	BeginSql Alias cAliasQry3
		Column F100_EMISSAO as Date        
	     
		SELECT 	  E5_FILIAL  	F100_FILIAL
		 			, '' 				F100_CNPJ
		 			, '' 				F100_NOME
					, E5_PREFIXO 	F100_PREFIXO
					, E5_NUMERO   	F100_NUM    
					, E5_PARCELA	F100_PARCELA
					, E5_TIPO		F100_TIPO
					, ''				F100_ESPECIE  
					, E5_VALOR  	F100_VALREC 
					, E5_DATA   	F100_EMISSAO
					, E5_NATUREZ 	F100_NATUREZ
					, 'R'        	F100_PAGREC 
					, 0       	 	F100_VALPAG
					, E5_CLIFOR		F100_CLIEFOR
					, E5_LOJA		F100_LOJA   
					, E5_VALOR		F100_VALOR
		
		FROM %table:SE5% SE5
		
		INNER JOIN %table:SE1% SE1
		   ON SE1.E1_FILIAL = SE5.E5_FILIAL
		  AND SE1.E1_PREFIXO = SE5.E5_PREFIXO
		  AND SE1.E1_NUM = SE5.E5_NUMERO
		  AND SE1.E1_PARCELA = SE5.E5_PARCELA
		  AND SE1.E1_CLIENTE = SE5.E5_CLIFOR
		  AND SE1.E1_LOJA = SE5.E5_LOJA
		
		JOIN %table:SED% SED
		  ON SED.ED_FILIAL   = '     '
		 AND SED.ED_CODIGO   = SE5.E5_NATUREZ

		WHERE SE5.%NotDel%
		  AND SED.%NotDel%
		  AND SE1.%NotDel%
		  AND SE5.E5_FILIAL  >= %Exp:mv_par01%
		  AND SE5.E5_FILIAL  <= %Exp:mv_par02%
		  AND SE5.E5_DATA >= %Exp:Dtos(mv_par03)%
		  AND SE5.E5_DATA <= %Exp:Dtos(mv_par04)%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' ' 
		  AND SE5.E5_RECPAG = 'R'
		  AND SE5.E5_PREFIXO IN ('F')

		  AND SE1.E1_TIPO NOT IN ('AB-','FB-','FC-','FU-','IR-','IN-','IS-','PI-','CF-','CS-','FE-','IV-','PR ',' TX ','PR ','PRE')

		  //AND %Exp:cWheSE1%

		  AND NOT EXISTS ( 	SELECT E5_FILIAL 
									FROM %table:SE5% SE53
									WHERE  SE53.E5_FILIAL = SE5.E5_FILIAL 					 		
										AND SE53.E5_PREFIXO = SE5.E5_PREFIXO  						
										AND SE53.E5_NUMERO  = SE5.E5_NUMERO  						
										AND SE53.E5_PARCELA = SE5.E5_PARCELA  						
										AND SE53.E5_TIPO  = SE5.E5_TIPO  							
										AND SE53.E5_TIPODOC = 'ES'  								
										AND SE53.E5_CLIFOR  = SE5.E5_CLIFOR  						
										AND SE53.E5_LOJA  = SE5.E5_LOJA  					 		
										AND SE53.E5_SEQ = SE5.E5_SEQ  					 			
										AND CASE  													
											WHEN SE5.E5_RECPAG = 'P' THEN 'R'   					 							
											WHEN SE5.E5_RECPAG = 'R' THEN 'P'  					  							
										END = SE53.E5_RECPAG  									
									AND SE5.%NotDel%   					 			
									AND SE53.%NotDel%					 			
									)
		
		UNION ALL
		
		SELECT 	  E5_FILIAL  	F100_FILIAL
					, '' 				F100_CNPJ
					, '' 				F100_NOME 
					, E5_PREFIXO 	F100_PREFIXO
					, E5_NUMERO   	F100_NUM    
					, E5_PARCELA	F100_PARCELA
					, E5_TIPO		F100_TIPO 
					, F1_ESPECIE	F100_ESPECIE 
					, 0  				F100_VALREC 
					, E5_DATA   	F100_EMISSAO
					, E5_NATUREZ 	F100_NATUREZ
					, 'P'        	F100_PAGREC 
					, E5_VALOR     F100_VALPAG
					, E5_CLIFOR		F100_CLIEFOR
					, E5_LOJA		F100_LOJA   
					, E5_VALOR		F100_VALOR
		
		FROM %table:SE5% SE5
		
		INNER JOIN %table:SE2% SE2
		   ON SE2.E2_FILIAL = SE5.E5_FILIAL
		  AND SE2.E2_PREFIXO = SE5.E5_PREFIXO
		  AND SE2.E2_NUM = SE5.E5_NUMERO
		  AND SE2.E2_PARCELA = SE5.E5_PARCELA
		  AND SE2.E2_FORNECE = SE5.E5_CLIFOR
		  AND SE2.E2_LOJA = SE5.E5_LOJA
		
		JOIN %table:SED% SED
		  ON SED.ED_FILIAL   = '     '
		 AND SED.ED_CODIGO   = SE5.E5_NATUREZ

		LEFT JOIN %table:SF1% SF1
		  ON SF1.F1_FILIAL   = SE2.E2_FILIAL 
		 AND SF1.F1_DOC      = SE2.E2_NUM
		 AND SF1.F1_SERIE    = SE2.E2_PREFIXO
		 AND SF1.F1_FORNECE  = SE2.E2_FORNECE
		 AND SF1.F1_LOJA     = SE2.E2_LOJA
		 AND SF1.D_E_L_E_T_ <> '*'
		 
		//Filtro do F100
		WHERE SE5.%NotDel%
		  AND SED.%NotDel%
		  AND SE2.%NotDel%
		  AND SE5.E5_FILIAL  >= %Exp:mv_par01%
		  AND SE5.E5_FILIAL  <= %Exp:mv_par02%
		  AND SE5.E5_DATA >= %Exp:Dtos(mv_par03)%
		  AND SE5.E5_DATA <= %Exp:Dtos(mv_par04)%
		  AND SED.ED_APURCOF <> ' ' 
		  AND SED.ED_APURPIS <> ' ' 
		  AND SE5.E5_RECPAG = 'P'
		  AND (SE2.E2_ORIGEM  = 'FINA050' OR (SE2.E2_ORIGEM = 'MATA100' AND SF1.F1_ESPECIE IN ('DUP'))) 
		  AND %Exp:cWheSE2%
		  AND NOT EXISTS ( SELECT E5_FILIAL 
							FROM %table:SE5% SE53
							WHERE  SE53.E5_FILIAL = SE5.E5_FILIAL 					 		
								AND SE53.E5_PREFIXO = SE5.E5_PREFIXO  						
								AND SE53.E5_NUMERO  = SE5.E5_NUMERO  						
								AND SE53.E5_PARCELA = SE5.E5_PARCELA  						
								AND SE53.E5_TIPO  = SE5.E5_TIPO  							
								AND SE53.E5_TIPODOC = 'ES'  								
								AND SE53.E5_CLIFOR  = SE5.E5_CLIFOR  						
								AND SE53.E5_LOJA  = SE5.E5_LOJA  					 		
								AND SE53.E5_SEQ = SE5.E5_SEQ  					 			
								AND CASE  													
									WHEN SE5.E5_RECPAG = 'P' THEN 'R'   					 							
									WHEN SE5.E5_RECPAG = 'R' THEN 'P'  					  							
								END = SE53.E5_RECPAG  									
							AND SE5.D_E_L_E_T_ = ' '   					 			
							AND SE53.D_E_L_E_T_ = ' '   					 			
							)		

	
	EndSql
	
	oReport:Section(3):EndQuery(/*Array com os parametros do tipo Range*/)

Endif

//Tratamento Bloco F600. 
lUseAnd := .F.

cWheSE1 := "%"
/*     
If cSerIn <> "' '"
	cWheSE1 += "SE1.E1_PREFIXO IN (" + cSerIn + ")"
	lUseAnd := .T.
Endif
*/
If cTipoTit <> "' '"
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
/*
If !Empty(MV_PAR07)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO IN " + FormatIn(Alltrim(MV_PAR07),If("|"$Alltrim(MV_PAR07),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
If !Empty(MV_PAR08)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE1.E1_TIPO NOT IN " + FormatIn(Alltrim(MV_PAR08),If("|"$Alltrim(MV_PAR08),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
*/
cWheSE1 += "%"

lUseAnd := .F.
cWheSE2 := "%"
If cTipoTit <> "' '"
	cWheSE2 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
/*
If !Empty(MV_PAR07)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO IN " + FormatIn(Alltrim(MV_PAR07),If("|"$Alltrim(MV_PAR07),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
If !Empty(MV_PAR08)
	cWheSE1 += Iif(lUseAnd," AND ","") +"SE2.E2_TIPO NOT IN " + FormatIn(Alltrim(MV_PAR08),If("|"$Alltrim(MV_PAR08),"|",",") )
	lUseAnd := Iif(lUseAnd, .F., .T.)
Endif
*/
cWheSE2 += "%"

oReport:Section(4):BeginQuery()	
BeginSql Alias cAliasQry4
     Column F600_DATA as Date

		SELECT  DISTINCT
						SE5.E5_FILIAL F600_FILIAL , 
						SA1.A1_CGC F600_CNPJ ,
						SA1.A1_NOME F600_NOME , 
						SE5.E5_PREFIXO F600_PREFIXO , 
						SE5.E5_NUMERO F600_NUM , 
						SE5.E5_PARCELA F600_PARCELA , 
						SE5.E5_TIPO F600_TIPO ,
						SE5.E5_DATA F600_DATA , 
						SE5.E5_NATUREZ F600_NATUREZ ,
						SE5.E5_VALOR F600_VALOR ,  
						SE1.E1_BASEPIS  F600_BPIS,
						SE1.E1_PIS F600_PIS, 
						SE1.E1_BASECOF  F600_BCOFINS, 
						SE1.E1_COFINS F600_COFINS , 
						SE1.E1_BASECSL  F600_BCSL,
						SE1.E1_CSLL F600_CSLL , 
						SE1.E1_BASEIRF  F600_BIRF,
						SE1.E1_IRRF F600_IRRF , 
						SE1.E1_BASEINS  F600_BINS , 
						SE1.E1_INSS F600_INSS 		
		FROM %table:SE5% SE5
		
		INNER JOIN %table:SE1% SE1
		   ON SE1.E1_FILIAL = SE5.E5_FILIAL
		  AND SE1.E1_PREFIXO = SE5.E5_PREFIXO
		  AND SE1.E1_NUM = SE5.E5_NUMERO
		  AND SE1.E1_PARCELA = SE5.E5_PARCELA
		  AND SE1.E1_CLIENTE = SE5.E5_CLIFOR
		  AND SE1.E1_LOJA = SE5.E5_LOJA
		
		INNER JOIN %table:SC5% SC5 
			ON SC5.C5_FILIAL = SE1.E1_FILIAL 
		  AND SC5.C5_NUM = SE1.E1_PEDIDO
		
		INNER JOIN %table:SA1% SA1
		   ON SA1.A1_COD = SE1.E1_CLIENTE
		  AND SA1.A1_LOJA = SE1.E1_LOJA     
	     AND ( SA1.A1_FILIAL = SUBSTRING(SE1.E1_FILIAL,1,2) OR A1_FILIAL = '')

		INNER JOIN %table:SED% SED
		  ON SED.ED_FILIAL   = '     '
		 AND SED.ED_CODIGO   = SE1.E1_NATUREZ
                               
		//Filtro do F600
		WHERE SE5.D_E_L_E_T_ <> '*'
		  AND SE1.D_E_L_E_T_ <> '*'
		  AND SA1.D_E_L_E_T_ <> '*'
		  AND SED.D_E_L_E_T_ <> '*'
		  
		  AND SE5.E5_FILIAL  >= %Exp:mv_par01%
		  AND SE5.E5_FILIAL  <= %Exp:mv_par02%
		  
		  AND SE5.E5_DATA >= %Exp:Dtos(mv_par03)%
		  AND SE5.E5_DATA <= %Exp:Dtos(mv_par04)%

		  
		  AND (    ( SE1.E1_PIS > 0 AND SE1.E1_SABTPIS = 0 ) 
		        OR ( SE1.E1_COFINS > 0 AND SE1.E1_SABTCOF = 0 ) 
				OR ( SE1.E1_CSLL > 0 AND SE1.E1_SABTCSL = 0 )
				OR ( SE1.E1_IRRF > 0 AND SE1.E1_SABTIRF = 0 )
				OR ( SE1.E1_INSS > 0 )
			   )
		  
		  AND SE5.E5_VALOR > 0
		  
		  AND SE5.E5_TIPODOC NOT IN ('DC','JR','J2')
		
		  AND SE5.E5_MOTBX NOT IN %Exp:cMotBx%
		  
		  
		  AND SE5.E5_TIPO <> 'DDI'		  

		  //AND %Exp:cWheSE1%  
		  AND SE1.E1_TIPO NOT IN ('AB-','FB-','FC-','FU-','IR-','IN-','IS-','PI-','CF-','CS-','FE-','IV-','PR ',' TX ','PR ','PRE')
		
		  AND NOT EXISTS ( 	SELECT E5_FILIAL 
								FROM %table:SE5% SE53
								WHERE  SE53.E5_FILIAL = SE5.E5_FILIAL 					 		
									AND SE53.E5_PREFIXO = SE5.E5_PREFIXO  						
									AND SE53.E5_NUMERO  = SE5.E5_NUMERO  						
									AND SE53.E5_PARCELA = SE5.E5_PARCELA  						
									AND SE53.E5_TIPO  = SE5.E5_TIPO  							
									AND SE53.E5_TIPODOC = 'ES'  								
									AND SE53.E5_CLIFOR  = SE5.E5_CLIFOR  						
									AND SE53.E5_LOJA  = SE5.E5_LOJA  					 		
									AND SE53.E5_SEQ = SE5.E5_SEQ  					 			
									AND CASE  													
										WHEN SE5.E5_RECPAG = 'P' THEN 'R'   					 							
										WHEN SE5.E5_RECPAG = 'R' THEN 'P'  					  							
										END = SE53.E5_RECPAG  									
								AND SE5.D_E_L_E_T_ <> '*'
								AND SE53.D_E_L_E_T_ <> '*'			 			
								)
		  
  
EndSql            

				//, (SE1.E1_VALOR+SE1.E1_ISS) F600_VLRNF
				//, ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2) F600_PERC
				//, ROUND( (SE1.E1_VALOR+SE1.E1_ISS) * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)  F600_BASE
				//, ROUND(SE1.E1_PIS * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)	 F600_PIS
				//, ROUND(SE1.E1_COFINS * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)  F600_COFINS
				//, ROUND(SE1.E1_CSLL * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)    F600_CSLL
				//, ROUND(SE1.E1_IRRF * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)    F600_IRRF
				//, ROUND(SE1.E1_INSS * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2)    F600_INSS
				//, ROUND(SE1.E1_ISS * ROUND( (SE5.E5_VALOR-SE5.E5_VLJUROS) / (SE1.E1_BASEPIS-SE1.E1_PIS-SE1.E1_COFINS-SE1.E1_CSLL-SE1.E1_IRRF-SE1.E1_ISS-SE1.E1_INSS),2,2),2) 	 F600_ISS				
			      

oReport:Section(4):EndQuery(/*Array com os parametros do tipo Range*/)
//Fim Bloco F600. 

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(SFT->(LastRec()))

oReport:Section(1):Print()
oReport:Section(2):Print()
oReport:Section(3):Print()
oReport:Section(4):Print()//Bloco F600. Paulo Apolinario. 20.04.2015

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR41Tes ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a TES utiliza no movto fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR41Tes(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov,cOp)

Local cTes     := ''    
Local cChave   := cFilDoc+cDoc+cSerie+cClieFor+cLoja+cCodPro+cItem 

Default cOp := 'TES'

If cTipoMov == 'E'
	If cOp == 'TES'
		//-- D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		cTes := Posicione('SD1',1,cChave,'D1_TES')
	ElseIf cOp == 'CF'
		cTes := Posicione('SA2',1,Substr(AllTrim(cFilDoc),1,2)+'   '+cClieFor+cLoja,'A2_NOME')
	ElseIf cOp == 'CGC'
		cTes := Posicione('SA2',1,Substr(AllTrim(cFilDoc),1,2)+'   '+cClieFor+cLoja,'A2_CGC')
	EndIf
Else
	If cOp == 'TES'
		//-- D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM	
		cTes := Posicione('SD2',3,cChave,'D2_TES')
	ElseIf cOp == 'CF'
		cTes := Posicione('SA1',1,Substr(AllTrim(cFilDoc),1,2)+'   '+cClieFor+cLoja,'A1_NOME')
	ElseIf cOp == 'CGC'
		cTes := Posicione('SA1',1,Substr(AllTrim(cFilDoc),1,2)+'   '+cClieFor+cLoja,'A1_CGC')
	EndIf
EndIf
	
Return cTes  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMR41Tes ³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a TES utiliza no movto fiscal                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR41Imp(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov,nBaseICM,nAliqICM,nValICM,nTipImp,nTipRet)

Local   cTes    := ''
Local   nRet    := 0
Default nTipImp := 1 //-- 1=ICM, 2=ISS 
Default nTipRet := 1 //-- 1=

cTes    := U_AMR41Tes(cFilDoc,cDoc,cSerie,cClieFor,cLoja,cCodPro,cItem,cTipoMov)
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
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aArea := GetArea()

PutSx1( cPerg, "01","Filial Origem de?     " ,"Filial Origem de?     " ,"Filial Origem de?     " ,"mv_ch1","C",TamSX3('FT_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")
PutSx1( cPerg, "02","Filial Origem Até?    " ,"Filial Origem Até?    " ,"Filial Origem Até?    " ,"mv_ch2","C",TamSX3('FT_FILIAL')[1],0,0,"G","","DLB"   ,"033"   ,"N","mv_par02")
PutSx1( cPerg, "03","Data Emissão de?      " ,"Data Emissão de?      " ,"Data Emissão de?      " ,"mv_ch3","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par03")
PutSx1( cPerg, "04","Data Emissão Até?     " ,"Data Emissão Até?     " ,"Data Emissão Até      " ,"mv_ch4","D",08                    ,0,0,"G","",""      ,""      ,"N","mv_par04")
PutSx1( cPerg, "05","Documento?            " ,"Documento?            " ,"Documento?            " ,"mv_ch5","N",01                    ,0,1,"C","",""      ,""      ,"N","mv_par05","Entrada",,,,"Saida",,,"Ambos")
PutSx1( cPerg, "06","Filtra Bloco F100 por?" ,"Filtra Bloco F100 por?" ,"Filtra Bloco F100 por?" ,"mv_ch6","N",01                    ,0,1,"C","",""      ,""      ,"N","mv_par06","Emissao",,,,"Baixa",,,)
//PutSx1( cPerg, "07","Conserir Tipos        " ,"Conserir Tipos        " ,"Conserir Tipos        " ,"mv_ch7","C",99                    ,0,0,"C","",""      ,""      ,"N","mv_par07")
//PutSx1( cPerg, "08","Desconsiderar Tipos   " ,"Desconsiderar Tipos   " ,"Desconsiderar Tipos   " ,"mv_ch8","C",99                    ,0,0,"C","",""      ,""      ,"N","mv_par08")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil

static function fPercBx(cAliasF600)
	Local	nJurosBx 	:=	0  //(cAliasQry)->TIPODOC $ "JR_MT_J2_M2"
	Local	nDescBx		:=	0 //If(cAliasQry)->TIPODOC $ "DC_CM_D2_C2"
	Local 	lTitRet		:=	.F.		//Titulo retido em outro ou que retem outro.
	Local	nValLiq		:=	0
							 
/*	
	SFQ->(DbSetOrder(2)) // FQ_FILIAL+FQ_ENTDES+FQ_PREFDES+FQ_NUMDES+FQ_PARCDES+FQ_TIPODES+FQ_CFDES+FQ_LOJADES
	If SFQ->(DbSeek(xFilial("SFQ")+"SE1"+ (cAliasF600)->F600_PREFIXO + (cAliasF600)->F600_NUM + (cAliasF600)->F600_PARCELA  + "NF " + (cAliasF600)->F600_CLIFOR + (cAliasF600)->F600_LOJA ))               
		lTitRet		:=	.T.
	EndIf 

	nPercBx := 0
	If (cAliasF600)->F600_VALOR ==  (cAliasF600)->F600_VALE1
		nPercBx	:=	100
	Else
		If Alltrim((cAliasF600)->F600_ORIGEM) == "MATA460" .And. (cAliasF600)->F600_SALDO == 0 .And. lDescIss .And. cTpAbIss == "1"  	
			nPercBx	:=	((( (cAliasF600)->F600_VALOR + ((cAliasF600)->F600_PIS + (cAliasF600)->F600_COFINS + (cAliasF600)->F600_CSLL + (cAliasF600)->F600_IRRF + (cAliasF600)->F600_INSS) - nJurosBx + nDescBx ) *100)/ (cAliasF600)->F600_VALE1)						
		elseIf Alltrim((cAliasF600)->F600_ORIGEM) == "MATA460" .And. (cAliasF600)->F600_SALDO == 0 .And. !lDescIss .And. cTpAbIss == "1" 	
			nPercBx	:=	((( (cAliasF600)->F600_VALOR + ((cAliasF600)->F600_PIS + (cAliasF600)->F600_COFINS + (cAliasF600)->F600_CSLL + (cAliasF600)->F600_IRRF + (cAliasF600)->F600_ISS + (cAliasF600)->F600_INSS) - nJurosBx + nDescBx ) *100) / (cAliasF600)->F600_VALE1)						
		ElseIf (cAliasF600)->F600_SALDO > 0 //Titulo nao baixado totalmente
			nPercBx	:=	((( (cAliasF600)->F600_VALOR - nJurosBx + nDescBx ) *100)/ If((cAliasF600)->F600_TPMOEDA>1,(cAliasF600)->F600_VALOR,(cAliasF600)->F600_VALE1))	
		Else// baixa total ou ultima baixa do titulo precisa acrescentar o valor dos impostos descontados na movimentacao do SE5            
			If (cAliasF600)->F600_TPMOEDA > 1
				nPercBx	:=	((( (cAliasF600)->F600_VLRCRZ - nJurosBx + nDescBx ) *100)/ (cAliasF600)->F600_VLRCRZ)
			Else								
				If lTitRet //titulo retido em outro
					nPercBx	:=	(((cAliasF600)->F600_VALOR + F600_IRRF+(cAliasF600)->F600_ISS+(cAliasF600)->F600_INSS) *100)/ (cAliasF600)->F600_VALE1
				Else
					nPercBx	:=	((( (cAliasF600)->F600_VALOR + ((cAliasF600)->F600_PIS+(cAliasF600)->F600_COFINS+(cAliasF600)->F600_CSLL+(cAliasF600)->F600_IRRF+(cAliasF600)->F600_ISS+(cAliasF600)->F600_INSS) - nJurosBx + nDescBx ) *100)/ (cAliasF600)->F600_VALE1)
				Endif						
			Endif							
		Endif 
	EndIf
*/	
	nValLiq := (cAliasF600)->F600_VALE1 - ((cAliasF600)->F600_PIS + (cAliasF600)->F600_COFINS + (cAliasF600)->F600_CSLL + (cAliasF600)->F600_IRRF + (cAliasF600)->F600_INSS)
	
	nPercBx := (cAliasF600)->F600_VALOR  / nValLiq 
	
	If nPercBx > 1
		nPercBx := 1
	EndIf
	
return(nPercBx)
/*
			If Alltrim(aRegBx[nI,22]) == "MATA460" .And. (cAliasQry)->SALDO == 0 .And. lDescIss .And. cTpAbIss == "1"  	
					nPercBx	:=	((( nVlrSe5 + (aRegBx[nI,3]+aRegBx[nI,4]+aRegBx[nI,5]+aRegBx[nI,16]+aRegBx[nI,18]) - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])						
				elseIf Alltrim(aRegBx[nI,22]) == "MATA460" .And. (cAliasQry)->SALDO == 0 .And. !lDescIss .And. cTpAbIss == "1" 	
					nPercBx	:=	((( nVlrSe5 + (aRegBx[nI,3]+aRegBx[nI,4]+aRegBx[nI,5]+aRegBx[nI,16]+aRegBx[nI,17]+aRegBx[nI,18]) - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])						
				ElseIf aRegBx[nI,15] > 0 //Titulo nao baixado totalmente
					nPercBx	:=	((( nVlrSe5 - nJurosBx + nDescBx ) *100)/ If(nTpMoeda>1,aRegBx[nI,7],aRegBx[nI,6]))	
				ElseIf aRegBx[nI,24] = "1"     //Multiplas naturezas.
					If aRegBx[nI,15] == 0 .and. aRegBx[nI,6] == aRegBx[nI,7]//baixado totalmente e não descontou os impostos
						nPercBx	:=	(((nVlrSe5 - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])
					ElseIf Len(aTitRet) > 0
						nPercBx	:=	(((nVlrSe5 + (aRegBx[nI,27]+nTotPis+aRegBx[nI,28]+nTotCof+aRegBx[nI,29]+nTotCsll) - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])
						lTotalImp := .F.
					Else
						nPercBx	:=	(((nVlrSe5 + (aRegBx[nI,27]+aRegBx[nI,28]+aRegBx[nI,29]) - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])
					EndIf					
					If nTpMoeda > 1
						nPercBx	:= (nPercBx)/nTxMoeda
					Endif															
				Else// baixa total ou ultima baixa do titulo precisa acrescentar o valor dos impostos descontados na movimentacao do SE5            
					If nTpMoeda > 1
						nPercBx	:=	((( aRegBx[nI,19] - nJurosBx + nDescBx ) *100)/ aRegBx[nI,19])
					Else								
						If lTitRet //titulo retido em outro
							nPercBx	:=	((nVlrSe5 + aRegBx[nI,16]+aRegBx[nI,17]+aRegBx[nI,18]) *100)/ aRegBx[nI,6]
						Else
							nPercBx	:=	((( nVlrSe5 + if(!lRetSFQ,(aRegBx[nI,3]+aRegBx[nI,4]+aRegBx[nI,5]+aRegBx[nI,16]+aRegBx[nI,17]+aRegBx[nI,18]),0) + ;
												if(lRetSFQ,aRegBx[nI,23],0)	 - nJurosBx + nDescBx ) *100)/ aRegBx[nI,6])
						Endif						
					Endif							
				Endif

							AaDd(aRegBx,{SA1->A1_CGC,;  // 1
											(cAliasQry)->DATA,;  // 2
											nVrPIS,;  // 3
											nVrCOFINS,;  // 4
											nVrCSLL,;  // 5
										 	(cAliasQry)->VALORE1,;  // 6
										 	(cAliasQry)->VALORE5,;  // 7
										 	SA1->A1_RECPIS,;  // 8
										 	SA1->A1_RECCOFI,;  // 9
										  	SED->ED_PERCPIS,;  // 10
										  	Iif( lEDIndRet, SED->ED_INDRET, "" ),;  // 11
										  	Iif( lEDIndCMLT, SED->ED_INDCMLT, "" ),;  // 12
										  	(cAliasQry)->RECNO,;  // 13
										  	Iif( lEDCond, SED->ED_COND, ""),;  // 14
										  	(cAliasQry)->SALDO,;  // 15
										  	nVrIR,;  // 16
										  	If(lRecIss, nVrISS,0),;  // 17
										  	nVrINSS,;  // 18
										  	(cAliasQry)->VLCRUZ,;  // 19
										  	Iif( lA1IndRet,SA1->A1_INDRET, ""),;  // 20
										  	(cAliasQry)->BASEPIS,;  // 21
										  	(cAliasQry)->ORIGEM,;  // 22
										  	Iif(lRetSFQ,    ( (cAliasQry)->PIS+(cAliasQry)->COFINS+(cAliasQry)->CSLL+(cAliasQry)->VRIR+(cAliasQry)->VRINSS+;
										  							Iif(lRecIss,  (cAliasQry)->VRISS,0)),;
										  							0),;	// 23
										  	(cAliasQry)->MULTNAT,;  // 24
										  	0,;  // 25
										  	SED->ED_PERCCOF,;  // 26
										  	0,;  // 27
										  	0,;  // 28
										  	0})  // 29
										  	
										  	*/
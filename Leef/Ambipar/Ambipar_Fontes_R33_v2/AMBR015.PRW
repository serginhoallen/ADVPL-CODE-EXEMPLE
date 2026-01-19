#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR015   ºAutor  ³ Experfite          º Data ³  12/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relação de embarques diários                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 23/02/15 ³ Ademar Jr     ³ Implementado novas colunas no relatorio:   ³±±
±±³          ³               ³ -B5_ONU,DY3_CLASSE                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR015()

Local oReport
Local aArea := GetArea()

//-- Interface de impressao
oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Experfite             ³ Data ³ 12/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBR015                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()
Local aOrdem     := {}
Local oBreak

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
oReport:= TReport():New("AMBR015","Relação de Embarques Diários","AMBR015", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},"Emite a relação de embarques diários conforme os parâmetros informados. Devido a quantidade de colunas, este relatório deve ser gerado em planilha.") 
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
Aadd( aOrdem, "Origem+Destino" ) 

oDoctoE:= TRSection():New(oReport,"Embarques Seguro Empresa",{"DT6","DA3","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoE:SetTotalInLine(.F.)
oDoctoE:SetTotalText("Total de Embarques com Seguro pela Empresa") 

TRCell():New(oDoctoE,"DT6_FILDOC","DT6","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_SERIE" ,"DT6","Serie"               ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_DOC"   ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Right((cAliasQry)->DT6_DOC,6) })
TRCell():New(oDoctoE,"DT6_REGORI","DT6",RetTitle('DT0_REGORI'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_ESTORI","DT6","UF Orig."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_REGDES","DT6",RetTitle('DT0_REGDES'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_ESTDES","DT6","UF Dest."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DTR_CODVEI","DTR","Veiculo"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,01)} )
TRCell():New(oDoctoE,"DA3_FROVEI","DA3",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,02)} )
TRCell():New(oDoctoE,"DTR_CODRB1","DTR","Carreta"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,03)} )
TRCell():New(oDoctoE,"DA4_NOME"  ,"DA4","Motorista"           ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,04)} )
TRCell():New(oDoctoE,"DTC_NUMNFC","DTC",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,09)} )
TRCell():New(oDoctoE,"DTC_DESPRO","DTC","Produto"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,10)} )
TRCell():New(oDoctoE,"B5_ONU"    ,"SB5","Numero ONU"          ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,11)} )
TRCell():New(oDoctoE,"DY3_CLASSE","DY3","Classe Risco"        ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,12)} )
TRCell():New(oDoctoE,"DT6_NOMREM","SA1",RetTitle('DTC_CLIREM'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_NOMDES","SA1",RetTitle('DTC_CLIDES'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_NOMDEV","SA1",RetTitle('DTC_CLIDEV'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_DATEMI","DT6",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DUD_VIAGEM","DUD",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,08)} )
TRCell():New(oDoctoE,"DTY_PRCTRA","DTY",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,07)} )
TRCell():New(oDoctoE,"DT6_VALMER","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_PESO"  ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_PESOM3","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT8_VALPAS","DT8","Pdg.Rec."            ,"@E 999,999.99",/*Tamanho*/,/*lPixel*/,{||  U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) })
TRCell():New(oDoctoE,"DT6_VALFRE","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_FRESPD","DT6","Frete s/ Pdg."       ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) } )
TRCell():New(oDoctoE,"DT6_VALIMP","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//?TRCell():New(oDoctoE,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DT6_DOCTMS=="J" .And. (cAliasQry)->DIK_TXMOED>0,((cAliasQry)->DT6_VALTOT * (cAliasQry)->DIK_TXMOED),(cAliasQry)->DT6_VALTOT)})
TRCell():New(oDoctoE,"DTY_VALPDG","DTY","Pdg.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)} )
TRCell():New(oDoctoE,"DTY_VALFRE","DTY","Frt.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05)} )
TRCell():New(oDoctoE,"PER_PDGAGR","DTY","% Pdg.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06) / U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.)) * 100 } )
TRCell():New(oDoctoE,"PER_FRTAGR","DTY","% Frt.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) / ((cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.))) * 100 } )
TRCell():New(oDoctoE,"PER_FRTGLO","DTY","% Frt.Global"        ,"@E 9,999.99"  ,           ,/*lPixel*/,{||((U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) + U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)) / (cAliasQry)->DT6_VALFRE) * 100 } )
TRCell():New(oDoctoE,"DVA_KM","DVA","Km"        			  ,"@E 999,999.99"  ,           ,/*lPixel*/,{||(cAliasQry)->DVA_KM } )
TRCell():New(oDoctoE,"DT6_SERVIC","DT6","Srv."        		  ,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->DT6_SERVIC } )
TRCell():New(oDoctoE,"X5_DESCRI","SX5","Descr.Serviço"  	  ,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->X5_DESCRI } )

//oBreak := TRBreak():New(oDoctoD{ || AMR015Qbr((cAliasQry)->DT6_CDRORI,(cAliasQry)->DT6_CDRDES) },"Total da Região",.F.)  
TRFunction():New(oDoctoE:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,"@E 99,999,999.99",/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT8_VALPAS"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_FRESPD"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALIMP"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DTY_VALPDG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DVA_KM"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oDoctoC:= TRSection():New(oReport,"Embarques Seguro Cliente",{"DT6","DA3","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoC:SetPageBreak(.T.)
oDoctoC:SetTotalInLine(.F.)
oDoctoC:SetTotalText("Total de Embarques com Seguro pelo Cliente") 

TRCell():New(oDoctoC,"DT6_FILDOC","DT6","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_SERIE" ,"DT6","Serie"               ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_DOC"   ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Right((cAliasQry2)->DT6_DOC,6) })
TRCell():New(oDoctoC,"DT6_REGORI","DT6",RetTitle('DT0_REGORI'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_ESTORI","DT6","UF Orig."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_REGDES","DT6",RetTitle('DT0_REGDES'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_ESTDES","DT6","UF Dest."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DTR_CODVEI","DTR","Veiculo"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,01)} )
TRCell():New(oDoctoC,"DA3_FROVEI","DA3",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,02)} )
TRCell():New(oDoctoC,"DTR_CODRB1","DTR","Carreta"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,03)} )
TRCell():New(oDoctoC,"DA4_NOME"  ,"DA4","Motorista"           ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,04)} )
TRCell():New(oDoctoC,"DTC_NUMNFC","DTC",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,09)} )
TRCell():New(oDoctoC,"DTC_DESPRO","DTC","Produto"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,10)} )
TRCell():New(oDoctoC,"DT6_NOMREM","SA1",RetTitle('DTC_CLIREM'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_NOMDES","SA1",RetTitle('DTC_CLIDES'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_NOMDEV","SA1",RetTitle('DTC_CLIDEV'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_DATEMI","DT6",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DUD_VIAGEM","DUD",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,08)} )
TRCell():New(oDoctoC,"DTY_PRCTRA","DTY",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,07)} )
TRCell():New(oDoctoC,"DT6_VALMER","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_PESO"  ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_PESOM3","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT8_VALPAS","DT8","Pdg.Rec."            ,"@E 999,999.99",/*Tamanho*/,/*lPixel*/,{||  U_EDIComp( (cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) })
TRCell():New(oDoctoC,"DT6_VALFRE","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_FRESPD","DT6","Frete s/ Pdg."       ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry2)->DT6_VALFRE - U_EDIComp( (cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) } )
TRCell():New(oDoctoC,"DT6_VALIMP","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//?TRCell():New(oDoctoC,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoC,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{||  Iif((cAliasQry)->DT6_DOCTMS=="J" .And. (cAliasQry)->DIK_TXMOED>0,((cAliasQry)->DT6_VALTOT * (cAliasQry)->DIK_TXMOED),(cAliasQry)->DT6_VALTOT)})
TRCell():New(oDoctoC,"DTY_VALPDG","DTY","Pdg.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,06)} )
TRCell():New(oDoctoC,"DTY_VALFRE","DTY","Frt.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,05)} )
TRCell():New(oDoctoC,"PER_PDGAGR","DTY","% Pdg.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,06) / U_EDIComp( (cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.)) * 100 } )
TRCell():New(oDoctoC,"PER_FRTAGR","DTY","% Frt.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,05) / ((cAliasQry2)->DT6_VALFRE - U_EDIComp( (cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.))) * 100 } )
TRCell():New(oDoctoC,"PER_FRTGLO","DTY","% Frt.Global"        ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| ((U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,05) + U_AMR15Cmp((cAliasQry2)->DT6_FILDOC,(cAliasQry2)->DT6_DOC,(cAliasQry2)->DT6_SERIE,06)) / (cAliasQry2)->DT6_VALFRE) * 100 } )
TRCell():New(oDoctoC,"DVA_KM","DVA","Km"        				  ,"@E 999,999.99"  ,           ,/*lPixel*/,{||(cAliasQry2)->DVA_KM } )
TRCell():New(oDoctoC,"DT6_SERVIC","DT6","Srv."        		  ,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->DT6_SERVIC } )
TRCell():New(oDoctoC,"X5_DESCRI","SX5","Descr.Serviço"  	  ,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->X5_DESCRI } )

TRFunction():New(oDoctoC:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,"@E 99,999,999.99",/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT8_VALPAS"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_VALFRE"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_FRESPD"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_VALIMP"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DTY_VALPDG"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoC:Cell("DVA_KM"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)


Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local nCnt := 0

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
     
     Column DT6_DATEMI as Date

	  SELECT DT6_FILDOC, DT6_DOC   , DT6_SERIE , DT6_CLIDEV, DT6_LOJDEV, DT6_PESO  ,
	         DT6_DATEMI, DT6_CDRORI, DT6_CDRDES, DT6_VALMER, DT6_VALTOT, DT6_PESOM3,
	         DUYA.DUY_DESCRI DT6_REGORI, DUYA.DUY_EST   DT6_ESTORI,
	         DUYB.DUY_DESCRI DT6_REGDES, DUYB.DUY_EST   DT6_ESTDES,
	         SA1A.A1_NREDUZ  DT6_NOMREM, SA1B.A1_NREDUZ DT6_NOMDES,
	         SA1C.A1_NREDUZ  DT6_NOMDEV, DT6_VALIMP   , DT6_VALFRE, DT6_DOCTMS, DIK.DIK_TXMOED, DVA.DVA_KM, DT6_SERVIC, SX5.X5_DESCRI
	    FROM %table:DT6% DT6
	    JOIN %table:DUY% DUYA
	      ON DUYA.DUY_FILIAL = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	    JOIN %table:DUY% DUYB
	      ON DUYB.DUY_FILIAL = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	    JOIN %table:SA1% SA1A
	      ON SA1A.A1_FILIAL = %xFilial:SA1%
	     AND SA1A.A1_COD    = DT6_CLIREM
	     AND SA1A.A1_LOJA   = DT6_LOJREM
	     AND SA1A.%NotDel%
	    JOIN %table:SA1% SA1B
	      ON SA1B.A1_FILIAL = %xFilial:SA1%
	     AND SA1B.A1_COD    = DT6_CLIDES
	     AND SA1B.A1_LOJA   = DT6_LOJDES
	     AND SA1B.%NotDel%
	    JOIN %table:SA1% SA1C
	      ON SA1C.A1_FILIAL = %xFilial:SA1%
	     AND SA1C.A1_COD    = DT6_CLIDEV
	     AND SA1C.A1_LOJA   = DT6_LOJDEV
	     AND SA1C.%NotDel%

		 LEFT JOIN %table:DIK% DIK
	      ON DIK.DIK_FILIAL = %xFilial:DIK%
	     AND DIK.DIK_FILDOC = DT6_FILDOC
//?	     AND DIK.DIK_FILORI = DT6_FILORI
	     AND DIK.DIK_DOC    = DT6_DOC
	     AND DIK.DIK_SERIE  = DT6_SERIE
	     AND DIK.%NotDel%

		 LEFT JOIN %table:DVA% DVA 
			ON DVA.DVA_FILIAL = DT6_FILIAL 
   	  AND DVA.DVA_CDRORI = DT6_CDRORI 
		  AND DVA.DVA_CDRDES = DT6_CDRDES 
		  AND DVA.D_E_L_E_T_=' ' 
		  
		  LEFT JOIN SX5000 AS SX5
			ON SX5.X5_FILIAL = '14   '
			AND SX5.X5_TABELA = 'L4'
			AND SX5.X5_CHAVE = DT6_SERVIC		  
        
	   WHERE DT6_FILIAL = %xFilial:DT6%
	     AND DT6_FILDOC >= %Exp:mv_par01%
	     AND DT6_FILDOC <= %Exp:mv_par02%
	     AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	     AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	     AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	     AND DT6_DOCTMS >= %Exp:mv_par05%
	     AND DT6_DOCTMS <= %Exp:mv_par06%
	     AND DT6.%NotDel% 
	     AND NOT EXISTS ( SELECT  1 FROM %table:DV6% DV6
	                       WHERE  DV6_FILIAL = %xFilial:DV6%
	                         AND  DV6_CLIDEV = DT6_CLIDEV
	                         AND  DV6_LOJDEV = DT6_LOJDEV
	                         AND  DV6.DV6_INIVIG <= %Exp:Dtos(dDataBase)%
								  	 AND (DV6.DV6_FIMVIG  = %Exp:Space(Len(Dtos(DV6->DV6_FIMVIG)))% OR DV6.DV6_FIMVIG >= %Exp:Dtos(dDataBase)%) 
							       AND  DV6.%NotDel% ) 
   ORDER BY DT6_REGORI, DT6_REGDES, DT6_FILDOC, DT6_DOC, DT6_SERIE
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

     Column DT6_DATEMI as Date

	  SELECT DT6_FILDOC, DT6_DOC   , DT6_SERIE , DT6_CLIDEV, DT6_LOJDEV, DT6_PESO  ,
	         DT6_DATEMI, DT6_CDRORI, DT6_CDRDES, DT6_VALMER, DT6_VALTOT, DT6_PESOM3,
	         DUYA.DUY_DESCRI DT6_REGORI, DUYA.DUY_EST   DT6_ESTORI,
	         DUYB.DUY_DESCRI DT6_REGDES, DUYB.DUY_EST   DT6_ESTDES,
	         SA1A.A1_NREDUZ  DT6_NOMREM, SA1B.A1_NREDUZ DT6_NOMDES,
	         SA1C.A1_NREDUZ  DT6_NOMDEV, DT6_VALIMP   , DT6_VALFRE, DT6_DOCTMS, DVA.DVA_KM, DT6_SERVIC, SX5.X5_DESCRI
	    FROM %table:DT6% DT6
	    JOIN %table:DUY% DUYA
	      ON DUYA.DUY_FILIAL = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	    JOIN %table:DUY% DUYB
	      ON DUYB.DUY_FILIAL = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	    JOIN %table:SA1% SA1A
	      ON SA1A.A1_FILIAL = %xFilial:SA1%
	     AND SA1A.A1_COD    = DT6_CLIREM
	     AND SA1A.A1_LOJA   = DT6_LOJREM
	     AND SA1A.%NotDel%
	    JOIN %table:SA1% SA1B
	      ON SA1B.A1_FILIAL = %xFilial:SA1%
	     AND SA1B.A1_COD    = DT6_CLIDES
	     AND SA1B.A1_LOJA   = DT6_LOJDES
	     AND SA1B.%NotDel%
	    JOIN %table:SA1% SA1C
	      ON SA1C.A1_FILIAL = %xFilial:SA1%
	     AND SA1C.A1_COD    = DT6_CLIDEV
	     AND SA1C.A1_LOJA   = DT6_LOJDEV
	     AND SA1C.%NotDel%
	    LEFT JOIN %table:DVA% DVA 
			ON DVA.DVA_FILIAL = DT6_FILIAL 
   	  AND DVA.DVA_CDRORI = DT6_CDRORI 
		  AND DVA.DVA_CDRDES = DT6_CDRDES 
		  AND DVA.D_E_L_E_T_=' ' 
		  
		  LEFT JOIN SX5000 AS SX5
			ON SX5.X5_FILIAL = '14   '
			AND SX5.X5_TABELA = 'L4'
			AND SX5.X5_CHAVE = DT6_SERVIC			  

	   WHERE DT6_FILIAL = %xFilial:DT6%
	     AND DT6_FILDOC >= %Exp:mv_par01%
	     AND DT6_FILDOC <= %Exp:mv_par02%
	     AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	     AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	     AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	     AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	     AND DT6_DOCTMS >= %Exp:mv_par05%
	     AND DT6_DOCTMS <= %Exp:mv_par06%
	     AND DT6.%NotDel%
	     AND EXISTS ( SELECT  1 FROM %table:DV6% DV6
	                   WHERE  DV6_FILIAL = %xFilial:DV6%
	                     AND  DV6_CLIDEV = DT6_CLIDEV
	                     AND  DV6_LOJDEV = DT6_LOJDEV
	                     AND  DV6.DV6_INIVIG <= %Exp:Dtos(dDataBase)%
				     	  	   AND (DV6.DV6_FIMVIG  = %Exp:Space(Len(Dtos(DV6->DV6_FIMVIG)))% OR DV6.DV6_FIMVIG >= %Exp:Dtos(dDataBase)%)
							   AND  DV6.%NotDel% ) 
   ORDER BY DT6_REGORI, DT6_REGDES, DT6_FILDOC, DT6_DOC, DT6_SERIE
EndSql 
oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

//oReport:Section(1):SetParentQuery()
//oReport:Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT6_CDRORI+(cAliasQry)->DT6_CDRDES == cParam },{ || (cAliasQry)->DT6_CDRORI+(cAliasQry)->DT6_CDRDES })

oReport:Section(1):Print()
oReport:PrintTotal()

//-- Nao imprime o totalizador geral da secao 2
For nCnt := 1 To Len(oReport:aFunction)
	oReport:aFunction[nCnt]:lEndReport := .F.
Next nCnt

oReport:Section(2):Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AMR15Cmp ³ Autor ³ Experfite             ³ Data ³ 13/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna dados complementares da viagem                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AMBR015                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMR15Cmp(cFilDoc,cDoc,cSerie,nElem)

Local   cQuery    := ''
Local   cFilOri   := ''
Local   cViagem   := ''
Local   cPlaVei   := ''
Local   cPlaRb1   := ''
Local   cCodMot   := ''
Local   cNomMot   := ''
Local   cFroVei   := ''
Local   cAliasVge := ''
Local   aAreaDTC  := DTC->(GetArea())
Local   aAreaDTR  := {}                
Local   aAreaDTY  := {}                 
Local   nPos      := 0
Local   xRet      := ''
Local   cNumNFC   := ''
Local   cRomaneio := ''
Local   nValFre	:= 0
Local   nSaldo		:= 0
Local   cDesPro   := ''
Local   cNumONU   := ''
Local   cONUrisco := ''
Local   dEmiNFC	:= StoD(' ')
Local   cTipoVei  := ""	
Local   lRet		:= .F.
Local	aAreaDT6	:=	DT6->(GetArea())
Local	aAreaDTR	:=	DTR->(GetArea())
Local	aAreaDTC	:=	DTC->(GetArea())
Local	lComplem	:=	.F.
Local	lColeta		:=	.F.
             
Static  _aCbxFro  := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )
Static  _aCompVge := {}

Default nElem     := 1

DT6->(dbSetOrder(1))
If DT6->(dbSeek(xFilial("DT6") + cFilDoc + cDoc + cSerie))
	lComplem := AllTrim(DT6->DT6_DOCTMS) == '8'  
EndIf

nPos := Ascan(_aCompVge,{ | e | e[1] == cFilDoc+cDoc+cSerie }) 
If nPos == 0 
	aAreaDTC := DTC->(GetArea())
	DTC->(dbSetOrder(3))
	If DTC->(dbSeek(xFilial('DTC') + cFilDoc + cDoc + cSerie)) .Or. ;
	    (lComplem .And. DTC->(dbSeek(xFilial('DTC')+ DT6->DT6_FILDCO + DT6->DT6_DOCDCO + DT6->DT6_SERDCO)) )
		cNumNFC   := DTC->DTC_NUMNFC
		cRomaneio := DTC->DTC_ZZROMA
		dEmiNFC	 := DTC->DTC_EMINFC
		cDesPro   := AllTrim(Posicione('SB1',1,xFilial('SB1')+DTC->DTC_CODPRO,'B1_DESC'))
		cNumONU   := AllTrim(Posicione('SB5',1,xFilial('SB5')+DTC->DTC_CODPRO,'B5_ONU'))
		If !Empty(cNumONU)
			cONUrisco := "Classe "+AllTrim(Posicione('DY3',1,xFilial('DY3')+cNumONU,'DY3_CLASSE'))
		EndIf
		
		//Busca pela Solicitação de Coleta
		cAliasVge := GetNextAlias()  
		aAreaDTR  := DTR->(GetArea())
		cQuery := " SELECT Max(DUD.R_E_C_N_O_) DUDRECNO"
		cQuery += "  FROM " + RetSqlName('DUD') + " DUD "
		cQuery += "  WHERE DUD.DUD_FILIAL	 = '" + xFilial("DUD")  + "'" 
		cQuery += "    AND DUD.DUD_FILDOC	 = '" + DTC->DTC_FILCFS + "'" 
		cQuery += "    AND DUD.DUD_DOC   	 = '" + DTC->DTC_NUMSOL + "'" 
		cQuery += "    AND DUD.DUD_SERIE   	 = 'COL'" 
		cQuery += "    AND DUD.D_E_L_E_T_ 	 = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasVge, .F., .T.)
		If (cAliasVge)->(!Eof())
			DUD->( dbGoto( (cAliasVge)->DUDRECNO ) )
			lColeta := .T.
			cFilOri := DUD->DUD_FILORI
			cViagem := DUD->DUD_VIAGEM
			If !empty(cViagem)
				lRet := .T.
			EndIf							
		EndIf
		(cAliasVge)->(dbCloseArea())
		
		//Busca Pelo Documento
		If !lRet 
			cAliasVge := GetNextAlias()  
			cQuery := " SELECT Max(DUD.R_E_C_N_O_) DUDRECNO"
			cQuery += "  FROM " + RetSqlName('DUD') + " DUD "
			cQuery += "  WHERE DUD.DUD_FILIAL	 = '" + xFilial("DUD")  + "'" 
			cQuery += "    AND DUD.DUD_FILDOC	 = '" + DTC->DTC_FILDOC + "'" 
			cQuery += "    AND DUD.DUD_DOC   	 = '" + DTC->DTC_DOC + "'" 
			cQuery += "    AND DUD.DUD_SERIE   	 = '" + DTC->DTC_SERIE + "'" 
			cQuery += "    AND DUD.D_E_L_E_T_ 	 = ' '"
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasVge, .F., .T.)
			If (cAliasVge)->(!Eof())
				DUD->( dbGoto( (cAliasVge)->DUDRECNO ) )
				cFilOri := DUD->DUD_FILORI
				cViagem := DUD->DUD_VIAGEM							
			EndIf
			(cAliasVge)->(dbCloseArea())
		EndIf
		
		RestArea(aAreaDTC)
		DTR->(dbSetOrder(1))
		If ! Empty(cViagem) .and. DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem))
			cPlaVei := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_PLACA') 
			
			cTipoVei := Posicione('DUT',1,xFilial('DUT')+Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_TIPVEI'),'DUT_DESCRI')
			
			If !Empty(cPlaVei)
				cFroVei := AllTrim( _aCbxFro[ Ascan( _aCbxFro, { |x| x[ 2 ] == DA3->DA3_FROVEI} ), 3 ])
			EndIf				
			If !Empty(DTR->DTR_CODRB1)
				cPlaRb1 := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODRB1,'DA3_PLACA')
			EndIf
			cCodMot := Posicione('DUP',1,xFilial('DUP')+cFilOri+cViagem,'DUP_CODMOT')
			If !Empty(cCodMot)
				cNomMot := Posicione('DA4',1,xFilial('DA4')+cCodMot,'DA4_NOME')
			EndIf
			
			//Valor do Agregado
			If ! (lComplem .and. lColeta)
				nValFre	 := (DTR->DTR_VALFRE * DTR->DTR_PERADI) / 100	
				nSaldo 	 := DTR->DTR_VALFRE - nValFre				
			EndIf
		EndIf
		RestArea(aAreaDTR)
	Else
		RestArea(aAreaDTC)
	EndIf  
	cNumONU   := Iif(!Empty(cNumONU),cNumONU,"Produto Nao Classificado")
	cONUrisco := Iif(!Empty(cONUrisco),cONUrisco,"Produto Nao Classificado")
	Aadd(_aCompVge,{ cFilDoc+cDoc+cSerie, cPlaVei, cFroVei, cPlaRb1, cNomMot, 0, 0, '', cViagem, cNumNFC, cDesPro, cNumONU, cONUrisco, cRomaneio, nValfre, nSaldo, dEmiNFC, cTipoVei })
	
	nPos := Len(_aCompVge)
	If !Empty(cViagem)
		aAreaDTY := DTY->(GetArea())
		DTY->(dbSetOrder(2))
		If DTY->(dbSeek(Iif(Empty(xFilial('DTY')),xFilial('DTY'),cFilOri)+cFilOri+cViagem)) 
			_aCompVge[nPos,6] := DTY->DTY_VALFRE
		
			If _aCompVge[nPos,6] == 0 
				RestArea(aAreaDTC)
				DTR->(dbSetOrder(1))
				If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem))
					_aCompVge[nPos,6] :=	DTR->DTR_VALFRE					
				EndIf
				RestArea(aAreaDTR)
			EndIf
			
			_aCompVge[nPos,7] := DTY->DTY_VALPDG
			_aCompVge[nPos,8] := DTY->DTY_PRCTRA
		EndIf
		RestArea(aAreaDTY)			
	EndIf
EndIf		
If nPos > 0
	If nElem == 1 //-- Placa Veiculo
		xRet := _aCompVge[nPos,2]
	ElseIf nElem == 2 //-- Frota Veiculo
		xRet := _aCompVge[nPos,3]
	ElseIf nElem == 3 //-- Placa Carreta
		xRet := _aCompVge[nPos,4]
	ElseIf nElem == 4 //-- Nome do motorista
		xRet := _aCompVge[nPos,5]
	ElseIf nElem == 5 //-- Frete Pago         
		xRet := _aCompVge[nPos,6]
	ElseIf nElem == 6 //-- Pedagio Pago       
		xRet := _aCompVge[nPos,7]
	ElseIf nElem == 7 //-- No.Processo de Transporte na operadora
		xRet := _aCompVge[nPos,8]
	ElseIf nElem == 8 //-- No.Viagem                                       
		xRet := _aCompVge[nPos,9]
	ElseIf nElem == 9 //-- No.Dc.Cliente
		xRet := _aCompVge[nPos,10]
	ElseIf nElem == 10 //-- Desc.Produto
		xRet := _aCompVge[nPos,11]
	ElseIf nElem == 11 //-- Numero ONU
		xRet := _aCompVge[nPos,12]
	ElseIf nElem == 12 //-- Numero ONU -> Classe de Risco
		xRet := _aCompVge[nPos,13]
	ElseIf nElem == 13 //-- Numero do Romaneio
		xRet := _aCompVge[nPos,14]
	ElseIf nElem == 14 //-- Porcentagem do Frete (70%)
		xRet := _aCompVge[nPos,15]
	ElseIf nElem == 15 //-- Saldo
		xRet := _aCompVge[nPos,16]
	ElseIf nElem == 16 //-- Data de Emissão NFC
		xRet := _aCompVge[nPos,17]	
	ElseIf nElem == 17 //-- Tipo de Veículo
		xRet := _aCompVge[nPos,18]				
	EndIf	
EndIf	

RestArea(aAreaDT6)

Return xRet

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

PutSx1( cPerg, "01","Filial Origem de?   " ,"Filial Origem de?   " ,"Filial Origem de?   " ,"mv_ch1","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par01")
PutSx1( cPerg, "02","Filial Origem Até?  " ,"Filial Origem Até?  " ,"Filial Origem Até?  " ,"mv_ch2","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par02")
PutSx1( cPerg, "03","Data Emissão de?    " ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch3","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par03")
PutSx1( cPerg, "04","Data Emissão Até?   " ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch4","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par04")
PutSx1( cPerg, "05","Tipo Documento de?  " ,"Tipo Documento de?  " ,"Tipo Documento de?  " ,"mv_ch5","C",01                     ,0,0,"G","","DLC",""   ,"N","mv_par05")
PutSx1( cPerg, "06","Tipo Documento Até? " ,"Tipo Documento Até? " ,"Tipo Documento Até? " ,"mv_ch6","C",01                     ,0,0,"G","","DLC",""   ,"N","mv_par06")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil

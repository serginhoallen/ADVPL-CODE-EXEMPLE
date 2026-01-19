#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBR035   ºAutor  ³ Experfite          º Data ³  12/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ranking de embarques diários                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR035()

Local oReport
Local aArea := GetArea()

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
±±³Uso       ³ AMBR035                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
oReport:= TReport():New("AMBR035","Ranking de Embarques Diários","AMBR035", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},"Emite a relação de embarques diários conforme os parâmetros informados. Devido a quantidade de colunas, este relatório deve ser gerado em planilha.") 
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
Aadd( aOrdem, "Cliente Devedor") 
Aadd( aOrdem, "Cliente Remetente") 
Aadd( aOrdem, "Cliente Destinatário") 
Aadd( aOrdem, "Cavalo") 
Aadd( aOrdem, "Carreta") 
Aadd( aOrdem, "Motorista") 
Aadd( aOrdem, "Origem x Destino") 

oDoctoE:= TRSection():New(oReport,"Ranking de Embarques",{},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDoctoE:SetTotalInLine(.F.)
oDoctoE:SetTotalText("Total Embarques") 
//TRCell():New(oDoctoE,"DT6_FILDOC","DT6","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_SERIE" ,"DT6","Serie"               ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_DOC"   ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Right((cAliasQry)->DT6_DOC,6) })
//TRCell():New(oDoctoE,"DT6_REGORI","DT6",RetTitle('DT0_REGORI'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_ESTORI","DT6","UF Orig."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_REGDES","DT6",RetTitle('DT0_REGDES'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_ESTDES","DT6","UF Dest."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DTR_CODVEI","DTR","Veiculo"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,01)} )
//TRCell():New(oDoctoE,"DA3_FROVEI","DA3",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,02)} )
//TRCell():New(oDoctoE,"DTR_CODRB1","DTR","Carreta"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,03)} )
//TRCell():New(oDoctoE,"DA4_NOME"  ,"DA4","Motorista"           ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,04)} )
//TRCell():New(oDoctoE,"DTC_NUMNFC","DTC",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,09)} )
//TRCell():New(oDoctoE,"DTC_DESPRO","DTC","Produto"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,10)} )
//TRCell():New(oDoctoE,"DT6_NOMREM","SA1",RetTitle('DTC_CLIREM'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_NOMDES","SA1",RetTitle('DTC_CLIDES'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_NOMDEV","SA1",RetTitle('DTC_CLIDEV'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_DATEMI","DT6",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DUD_VIAGEM","DUD",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,08)} )
//TRCell():New(oDoctoE,"DTY_PRCTRA","DTY",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,07)} )
//TRCell():New(oDoctoE,"DT6_VALMER","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_PESO"  ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_PESOM3","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT8_VALPAS","DT8","Pdg.Rec."            ,"@E 999,999.99",/*Tamanho*/,/*lPixel*/,{||  U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','31','34'},.F.) })

TRCell():New(oDoctoE,"CPOCHV","","Chave"/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_VALFRE","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DT6_FRESPD","DT6","Frete s/ Pdg."       ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','31','34'},.F.) } )
TRCell():New(oDoctoE,"DT6_VALIMP","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDoctoE,"VALCONV","","Valor R$" /*Titulo*/         ,PesqPict("DT6","DT6_VALTOT")/*Picture*/    ,TamSx3("DT6_VALTOT")[1]/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oDoctoE,"DTY_VALPDG","DTY","Pdg.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)} )
//TRCell():New(oDoctoE,"DTY_VALFRE","DTY","Frt.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05)} )
//TRCell():New(oDoctoE,"PER_PDGAGR","DTY","% Pdg.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06) / U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','31','34'},.F.)) * 100 } )
//TRCell():New(oDoctoE,"PER_FRTAGR","DTY","% Frt.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) / ((cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','31','34'},.F.))) * 100 } )
//TRCell():New(oDoctoE,"PER_FRTGLO","DTY","% Frt.Global"        ,"@E 9,999.99"  ,           ,/*lPixel*/,{||((U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) + U_AMR35Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)) / (cAliasQry)->DT6_VALFRE) * 100 } )

//oBreak := TRBreak():New(oDoctoD{ || AMR035Qbr((cAliasQry)->DT6_CDRORI,(cAliasQry)->DT6_CDRDES) },"Total da Região",.F.)  
//TRFunction():New(oDoctoE:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,"@E 99,999,999.99",/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DT8_VALPAS"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DT6_FRESPD"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALIMP"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDoctoE:Cell("VALCONV"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//TRFunction():New(oDoctoE:Cell("DTY_VALPDG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)


Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local nCnt := 0
Local cKey := ";"

//-- Transforma parametros Range em expressao SQL
// MakeSqlExpr(oReport:uParam) // retirado pois não consegue resolver range no lugar correto na query..
If ";" $ mv_par05
	cKey := ";"
ElseIf "/" $ mv_par05
	cKey := "/"
ElseIf "," $ mv_par05
	cKey := ","
EndIf	
aAux := StrTokArr(mv_par05,cKey)
cFilPar05 := "%AND DT6_DOCTMS IN("
aEval(aAux, {|cTipo| cFilPar05 += "'"+Left(cTipo,Len(DT6->DT6_DOCTMS))+"',"} )
cFilPar05 := Substr(cFilPar05,1,Len(cFilPar05)-1)+ ")%"
              
//-- Controla a Ordenação do Relatório
cSelect := "%DT6_NOMDEV CPOCHV,%"
cSubSel := ""
cGroupB := "%GROUP BY DT6_NOMDEV%" 

If oReport:Section(1):GetOrder()     == 1		//-- Devedor
	cSelect := "%DT6_NOMDEV CPOCHV,%"
	cGroupB := "%GROUP BY DT6_NOMDEV%"
ElseIf oReport:Section(1):GetOrder() == 2		//-- Remetente
	cSelect := "%DT6_NOMREM CPOCHV,%"
	cGroupB := "%GROUP BY DT6_NOMREM%"
ElseIf oReport:Section(1):GetOrder() == 3		//-- Destinatário
	cSelect := "%DT6_NOMDES CPOCHV,%"
	cGroupB := "%GROUP BY DT6_NOMDES%"
ElseIf oReport:Section(1):GetOrder() == 4 	//-- Cavalo
	cSelect := "%DTR_CODVEI CPOCHV,%"
	cGroupB := "%GROUP BY DTR_CODVEI%"
ElseIf oReport:Section(1):GetOrder() == 5		//-- Carreta
	cSelect := "%DTR_CODRB1 CPOCHV,%"
	cGroupB := "%GROUP BY DTR_CODRB1%"
ElseIf oReport:Section(1):GetOrder() == 6		//-- Motorista
	cSelect := "%DUP_CODMOT CPOCHV,%"
	cGroupB := "%GROUP BY DUP_CODMOT%"
ElseIf oReport:Section(1):GetOrder() == 7		//-- Origem x Destino
	cSelect := "%DT6_REGORI + ' ' + DT6_REGDES CPOCHV,%"
	cGroupB := "%GROUP BY DT6_REGORI,DT6_REGDES%"
EndIf

//-- Tratamento de Dólar
If DT6->(FieldPos("DT6_TXMOED")) > 0   
	cSelect := Substr(cSelect,1,RAt("%",cSelect)-1)+ " ROUND(SUM(VALCONV),2) VALCONV,%"
	cSubSel := "%CASE WHEN DT6_TXMOED > 0 AND DT6_TIPTRA = '4' THEN DT6_VALTOT * DT6_TXMOED ELSE DT6_VALTOT END VALCONV,%
Else
	cSelect := Substr(cSelect,1,RAt("%",cSelect)-1)+ " 0 VALCONV,%"
EndIf

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
     
	SELECT %Exp:cSelect%
	  ROUND(SUM(DT6_VALFRE),2) DT6_VALFRE
	, ROUND(SUM(DT6_VALIMP),2) DT6_VALIMP
	, ROUND(SUM(DT6_VALTOT),2) DT6_VALTOT  
	FROM
	(
	  SELECT DISTINCT 
	  			DT6_FILDOC, DT6_DOC   , DT6_SERIE , DT6_CLIDEV, DT6_LOJDEV, DT6_PESO  ,
	         DT6_DATEMI, DT6_CDRORI, DT6_CDRDES, DT6_VALMER, DT6_VALTOT, DT6_PESOM3,
	        	%Exp:cSubSel%
	         DUYA.DUY_DESCRI DT6_REGORI, DUYA.DUY_EST   DT6_ESTORI,
	         DUYB.DUY_DESCRI DT6_REGDES, DUYB.DUY_EST   DT6_ESTDES,
	         SA1A.A1_NREDUZ  DT6_NOMREM, SA1B.A1_NREDUZ DT6_NOMDES,
	         SA1C.A1_NREDUZ  DT6_NOMDEV, DT6_VALIMP   , DT6_VALFRE,
	        	DTR_CODVEI,DTR_CODRB1,DUD_VIAGEM,DUP_CODMOT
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
	    LEFT JOIN %table:DTC% DTC
	      ON DTC.DTC_FILIAL   = %xFilial:DTC%
	     AND DTC.DTC_FILDOC   = CASE WHEN DT6_FILDCO = ' ' THEN DT6_FILDOC ELSE DT6_FILDCO END
	     AND DTC.DTC_DOC      = CASE WHEN DT6_DOCDCO = ' ' THEN DT6_DOC    ELSE DT6_DOCDCO END
	     AND DTC.DTC_SERIE    = CASE WHEN DT6_SERDCO = ' ' THEN DT6_SERIE  ELSE DT6_SERDCO END
	     AND DTC.%NotDel%
	    LEFT JOIN %table:DUD% DUDSC
	      ON DUDSC.DUD_FILIAL = %xFilial:DUD%
		  AND DUDSC.DUD_FILDOC = DTC.DTC_FILCFS
		  AND DUDSC.DUD_DOC    = DTC.DTC_NUMSOL 
		  AND DUDSC.DUD_SERIE  = 'COL' 
	     AND DUDSC.%NotDel%
	    LEFT JOIN %table:DTR% DTRSC
	      ON DTRSC.DTR_FILIAL = %xFilial:DTR%
	     AND DTRSC.DTR_FILORI = DUDSC.DUD_FILORI
	     AND DTRSC.DTR_VIAGEM = DUDSC.DUD_VIAGEM
	     AND DTRSC.%NotDel%
	    LEFT JOIN %table:DUP% DUPSC
	      ON DUPSC.DUP_FILIAL = %xFilial:DUP%
	     AND DUPSC.DUP_FILORI = DUDSC.DUD_FILORI
	     AND DUPSC.DUP_VIAGEM = DUDSC.DUD_VIAGEM
	     AND DUPSC.DUP_ITEDTR = DTRSC.DTR_ITEM
	     AND DUPSC.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	     AND DT6_FILDOC >= %Exp:mv_par01%
	     AND DT6_FILDOC <= %Exp:mv_par02%
	     AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	     AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	     AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	     AND DT6.%NotDel% 
	     %Exp:cFilPar05%
	) as qry1
	%Exp:cGroupB%
	ORDER BY VALCONV DESC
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


//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

//oReport:Section(1):SetParentQuery()
//oReport:Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT6_CDRORI+(cAliasQry)->DT6_CDRDES == cParam },{ || (cAliasQry)->DT6_CDRORI+(cAliasQry)->DT6_CDRDES })

oReport:Section(1):Print()
oReport:PrintTotal()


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

PutSx1( cPerg, "01","Filial Origem de?   " ,"Filial Origem de?   " ,"Filial Origem de?   " ,"mv_ch1","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par01")
PutSx1( cPerg, "02","Filial Origem Até?  " ,"Filial Origem Até?  " ,"Filial Origem Até?  " ,"mv_ch2","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par02")
PutSx1( cPerg, "03","Data Emissão de?    " ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch3","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par03")
PutSx1( cPerg, "04","Data Emissão Até?   " ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch4","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par04")
PutSx1( cPerg, "05","Tipos Documentos ?  " ,"Tipo Documento de?  " ,"Tipo Documento de?  " ,"mv_ch5","C",01                     ,0,0,"R","","DLC",""   ,"N","mv_par05","","","","DT6_DOCTMS")
//PutSx1( cPerg, "06","Tipo Documento Até? " ,"Tipo Documento Até? " ,"Tipo Documento Até? " ,"mv_ch6","C",01                     ,0,0,"G","","DLC",""   ,"N","mv_par06")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil

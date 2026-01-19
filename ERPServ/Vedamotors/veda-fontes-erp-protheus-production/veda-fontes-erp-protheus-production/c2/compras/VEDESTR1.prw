#INCLUDE "MATR115.CH"

/*
Este relatório tem por base o MATR115 - CONSULTA SA.
Nele foi inclusa a coluna LOCALIZAÇÃO FISICA
*/
//-----------------------------------------------------------------------------------------------------------------------------------
User Function VEDESTR1()

Local oReport
local _lRet := .f.
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	if msgYesNo("Este relatório somente está disponível no formato personalizado. Deseja emitir?","")
		oReport := ReportDef()
		oReport:PrintDialog()
	endif
EndIf

Return


//-----------------------------------------------------------------------------------------------------------------------------------
Static Function ReportDef()

Local oReport 
Local oSection 
Local oCell         
Local cPerg	:= "XXVEDESTR1"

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
oReport := TReport():New("VEDESTR1",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0002+" "+STR0003)  //"Controle de entrega das Solicitacoes ao Almox."##"  Este relatorio lista a posicao das Pre-Requisicoes geradas pelas"##"solicitacoes ao almoxarifado de acordo com parametros selecionados."
//If !(TamSX3("B1_COD")[1] > 15)
//	oReport:SetPortrait()  // sugere formato retrato
//Else
	oReport:SetLandscape() // sugere formato paisagem
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Perguntas Selecionadas                                     ³
//³ mv_par01  -  Da data      ?                                            ³
//³ mv_par02  -  Ate a data   ?                                            ³
//³ mv_par03  -  Numero de    ?                                            ³
//³ mv_par04  -  Numero Ate   ?                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)
Pergunte(cPerg,.F.)

oSection := TRSection():New(oReport,STR0009,{"SCQ","SCP","SC1"}) // "Itens da pre-requisição"
oSection:SetHeaderPage()

TRCell():New(oSection,"CQ_NUM"		,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_NUMSQ"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_PRODUTO"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_DESCRI"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"B1_LOCFIS"	,"SB1",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_DATPRF"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_QUANT"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_QTDISP"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CQ_NUMSC"	,"SCQ",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"C1_PEDIDO"	,"SC1",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CP_CC"		,"SCP",/*Titulo*/,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"CP_SOLICIT"	,"SCP",/*Titulo*/,"@X"			,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

Return(oReport)


//-----------------------------------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oSection  := oReport:Section(1)
Local cNReqVazia:= Criavar("CQ_NUMREQ",.F.)
#IFNDEF TOP
	Local cAliasQRY := "SCQ"
	Local cCondicao := ""
#ELSE
	Local cAliasQRY := GetNextAlias()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatorio da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	

	BeginSql Alias cAliasQRY
	SELECT CQ_FILIAL,CQ_NUM,CQ_NUMSQ,CQ_PRODUTO,CQ_DESCRI,CQ_DATPRF,CQ_QUANT,
			CQ_QTDISP,CQ_NUMSC,CQ_ITSC,CP_CC,CP_SOLICIT,B1_LOCFIS
	
	FROM %table:SCQ% SCQ
	  JOIN %table:SCP% SCP
	  ON CP_FILIAL = %xFilial:SCP% AND 
		CP_NUM   = CQ_NUM AND 
		CP_ITEM  = CQ_ITEM AND 
		CP_EMISSAO >= %Exp:Dtos(mv_par01)% AND 
		CP_EMISSAO <= %Exp:Dtos(mv_par02)% AND 
		CP_STATUS  <> 'E' AND
		SCP.%NotDel%
	  
	  JOIN %table:SB1% SB1
	  ON B1_COD = CQ_PRODUTO AND
	  SB1.%NotDel%
	  
	WHERE CQ_FILIAL = %xFilial:SCQ% AND 
		CQ_NUM   >= %Exp:mv_par03% AND 
		CQ_NUM   <= %Exp:mv_par04% AND 
 		CQ_NUMREQ = %Exp:cNReqVazia% AND
		CQ_STATUSC <> 'D' AND
		SCQ.%NotDel%

	ORDER BY %Order:SCQ%
			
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
	
	TRPosition():New(oSection,"SC1",1,{|| xFilial("SC1") + (cAliasQRY)->CQ_NUMSC+(cAliasQRY)->CQ_ITSC})

#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	cCondicao := 'CQ_FILIAL == "'+xFilial("SCQ")+'".And.' 
	cCondicao += 'CQ_NUM >= "'+mv_par03+'".And.CQ_NUM <="'+mv_par04+'".And.'
	cCondicao += 'CQ_NUMREQ = "'+cNReqVazia+'".And.CQ_STATUSC <> "D"'

	dbSelectArea("SCQ")                
	dbSetOrder(1)
	
	oSection:SetFilter(cCondicao,IndexKey())

	TRPosition():New(oSection,"SC1",1,{|| xFilial("SC1") + (cAliasQRY)->CQ_NUMSC+(cAliasQRY)->CQ_ITSC})
	TRPosition():New(oSection,"SCP",1,{|| xFilial("SCP") + (cAliasQRY)->CQ_NUM+(cAliasQRY)->CQ_ITEM})

	oSection:SetLineCondition({|| (!EMPTY(SCP->CP_EMISSAO) .And. SCP->CP_EMISSAO >= mv_par01 .And. SCP->CP_EMISSAO <= mv_par02 .And. SCP->CP_STATUS <> "E") })

#ENDIF		

oSection:Print()

Return NIL

//-----------------------------------------------------------------------------------------------------------------------------------
STATIC FUNCTION AjustaSX1(cPerg)

Local aArea:=GetArea()
Local i:=0,j:=0
Local aRegistros:={}
//                               Portugues              Espanhol                Ingles
AADD(aRegistros,{cPerg,"01","Da data?            ","Da data?            ","Da data?            ","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegistros,{cPerg,"02","Até a Data?         ","Até a Data?         ","Até a Data?         ","mv_ch2","D",08,0,2,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegistros,{cPerg,"03","Da solicitação?     ","Da solicitação?     ","Da solicitação?     ","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegistros,{cPerg,"04","Até a Solicitação?  ","Até a Solicitação?  ","Até a Solicitação?  ","mv_ch4","C",06,0,2,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

dbSelectArea("SX1")
For i:=1 to Len(aRegistros)
	If !dbSeek(aRegistros[i,1]+aRegistros[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegistros[i,j])
		Next j
		MsUnlock()
	EndIf
Next i
RestArea(aArea)
Return(NIL)


//-----------------------------------------------------------------------------------------------------------------------------------
//06-03-2014 - C2 - Marcelo Tadeu - Criação

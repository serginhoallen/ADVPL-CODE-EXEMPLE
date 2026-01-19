#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RUSR0001 ºAutor  ³Microsiga 	          º Data ³ 09/05/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio de faturamento RGFAT					 		  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RUSR0001()

Local aArea 	:= GetArea()
Local aParam    := {}    
Local oReport

Private cArqWM := GetNextAlias()

//Grava os dados no arquivo temporario
If PergRel(@aParam)

	//Grava os dados do relatorio na tabela temporaria	
	Processa({||; 
				GetDadosRel(aParam[1],; 	//Emissao de
							aParam[2],;		//Emissao ate 
							aParam[3],; 	//Doc de
							aParam[4],;		//Doc ate 
							aParam[5],;		//Serie de 
							aParam[6],;		//Serie ate 
							aParam[7],;		//Cliente de 
							aParam[8],;		//Cliente ate
							aParam[9],; 	//Loja de
							aParam[10],;	//Loja ate 
							aParam[11],; 	//Vendedor de
							aParam[12],;	//Vendedor ate 
							aParam[13],; 	//Segmento de
							aParam[14],;	//Segmento ate 
							aParam[15],;	//Tipo de venda de 
							aParam[16],;	//Tipo de venda ate
							aParam[17],;	//Tipo de impressao 
							aParam[18],;	//Filial de 
							aParam[19]);	//Filial ate
				}, "Aguarde...", "Processando os dados...") 	

	//Imprime o relatorio
	oReport := ReportDef(aParam)
	oReport:PrintDialog()

	If Select(cArqWM)>0
		(cArqWM)->(DbCloseArea())
	EndIf
EndIf	                 

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³PergRel	ºAutor  ³Microsiga		     º Data ³  28/03/2018 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas a serem utilizadas no filtro do relatorio        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Ap		                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PergRel(aParams)

Local aParamBox := {}
Local lRet      := .T.
Local cLoadArq	:= "rgfat"+Alltrim(RetCodUsr())+Alltrim(cEmpAnt) 

AADD(aParamBox,{1,"Emissão de"			,CtoD("//")						,"@D"	,"","","",70,.T.})
AADD(aParamBox,{1,"Emissão ate"			,CtoD("//")						,"@D"	,"","","",70,.T.})
AADD(aParamBox,{1,"N.Fiscal de"			,Space(TAMSX3("F2_DOC")[1])		,""	,"","","",50,.F.})
AADD(aParamBox,{1,"N.Fiscal ate"		,Space(TAMSX3("F2_DOC")[1])		,""	,"","","",50,.T.})
AADD(aParamBox,{1,"Serie de"			,Space(TAMSX3("F2_SERIE")[1])	,""	,"","","",50,.F.})
AADD(aParamBox,{1,"Serie ate"			,Space(TAMSX3("F2_SERIE")[1])	,""	,"","","",50,.T.})
AADD(aParamBox,{1,"Cliente de"			,Space(TAMSX3("A1_COD")[1])		,""	,"","SA1","",50,.F.})
AADD(aParamBox,{1,"Cliente ate"			,Space(TAMSX3("A1_COD")[1])		,""	,"","SA1","",50,.T.})
AADD(aParamBox,{1,"Loja de"				,Space(TAMSX3("A1_LOJA")[1])	,""	,"","","",50,.F.})
AADD(aParamBox,{1,"Loja ate"			,Space(TAMSX3("A1_LOJA")[1])	,""	,"","","",50,.T.})
AADD(aParamBox,{1,"Vendedor de"			,Space(TAMSX3("A3_COD")[1])		,""	,"","SA3","",50,.F.})
AADD(aParamBox,{1,"Vendedor ate"		,Space(TAMSX3("A3_COD")[1])		,""	,"","SA3","",50,.T.})

If IsExisCpo("C5_XSEGDES")
	AADD(aParamBox,{1,"Segmento de"			,Space(TAMSX3("C5_XSEGDES")[1])	,""	,"","SZG","",50,.F.})
	AADD(aParamBox,{1,"Segmento até"		,Space(TAMSX3("C5_XSEGDES")[1])	,""	,"","SZG","",50,.T.})
Else
	AADD(aParamBox,{1,"Segmento de"			,Space(2)	,""				,"","","",50,.F.})
	AADD(aParamBox,{1,"Segmento até"		,Space(2)	,""				,"","","",50,.T.})
EndIf

If IsExisCpo("C5_XTPVEND")
	AADD(aParamBox,{1,"Tp.Venda de"			,Space(TAMSX3("C5_XTPVEND")[1])	,""	,"","SZI","",50,.F.})   
	AADD(aParamBox,{1,"Tp.Venda ate"		,Space(TAMSX3("C5_XTPVEND")[1])	,""	,"","SZI","",50,.T.})   
Else
	AADD(aParamBox,{1,"Tp.Venda de"			,Space(2)						,""	,"","","",50,.F.})   
	AADD(aParamBox,{1,"Tp.Venda ate"		,Space(2)						,""	,"","","",50,.T.})   
EndIf

AADD(aParamBox,{2,"Impressão"			,"1", {"1=NF Saida","2=Devolução","3-Ambas"}, 70,".T."					,.F.})
AADD(aParamBox,{1,"Filial de"			,Space(TAMSX3("F2_FILIAL")[1])	,""	,"","SM0","",50,.F.})
AADD(aParamBox,{1,"Filial ate"			,Space(TAMSX3("F2_FILIAL")[1])	,""	,"","SM0","",50,.T.})


lRet := ParamBox(aParamBox, "Parâmetros", aParams, , /*alButtons*/, .T., /*nlPosx*/, /*nlPosy*/,, cLoadArq, .t., .t.)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Microsiga           º Data ³  28/03/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Definicao do objeto do relatorio personalizavel e das		  º±±
±±º          ³secoes que serao utilizadas                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(aParam)

Local oReport 
Local oSection1
Local cNomeprog := "RUSR0001"
Local oBreak3   := Nil
Local oTotal1   := Nil
Local oTotal2   := Nil
Local oTotal3   := Nil
            
Default aParam := {}

oReport:= TReport():New(cNomeprog,"Relatório Gerencial de Faturamento","", {|oReport| ReportPrint(oReport, aParam)},"Relatório Gerencial de Faturamento")
oReport:SetLandscape(.F.)    
oreport:DisableOrientation()

oSection1 := TRSection():New(oReport,"Relatório Gerencial de Faturamento",cArqWM)
oSection1:SetHeaderPage()
oSection1:lReadOnly := .T. 
oSection1:SetTotalInLine(.T.)  


DbSelectArea(cArqWM) 
                                                                                
TRCell():New(oSection1,"FILIAL"		,cArqWM,"Fil."			,X3PICTURE("F2_FILIAL")		,TAMSX3("F2_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"EMISSAO"	,cArqWM,"Emissão"		,X3PICTURE("F2_EMISSAO")	,TAMSX3("F2_EMISSAO")[1]+5	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"DOC"		,cArqWM,"Nota Fiscal"	,X3PICTURE("F2_DOC")		,TAMSX3("F2_DOC")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"SERIE"		,cArqWM,"Serie"			,X3PICTURE("F2_SERIE")		,TAMSX3("F2_SERIE")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"CLIENTE"	,cArqWM,"Cliente"		,X3PICTURE("A1_COD")		,TAMSX3("A1_COD")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"LOJA"		,cArqWM,"Loja"			,X3PICTURE("A1_LOJA")		,TAMSX3("A1_LOJA")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"NOMECLI"	,cArqWM,"N.Fantasia"	,X3PICTURE("A1_NREDUZ")		,TAMSX3("A1_NREDUZ")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"ESTADO"		,cArqWM,"Estado"		,X3PICTURE("F2_EST")		,TAMSX3("F2_EST")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"PEDIDO" 	,cArqWM,"Pedido"		,X3PICTURE("C5_NUM")		,TAMSX3("C5_NUM")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_XTPVEND"	,cArqWM,"Tp.Vend"		,Iif(IsExisCpo("C5_XTPVEND"),X3PICTURE("C5_XTPVEND"),"@!")	,Iif(IsExisCpo("C5_XTPVEND"),TAMSX3("C5_XTPVEND")[1],2)	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_XSEGDES"	,cArqWM,"Seg.Dest."		,Iif(IsExisCpo("C5_XSEGDES"),X3PICTURE("C5_XSEGDES"),"@!")	,Iif(IsExisCpo("C5_XSEGDES"),TAMSX3("C5_XSEGDES")[1],2)	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"VENDEDOR"	,cArqWM,"Vendedor"		,X3PICTURE("A3_COD")		,TAMSX3("A3_COD")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"NOMEVEND"	,cArqWM,"Nome"			,X3PICTURE("A3_NREDUZ")		,TAMSX3("A3_NREDUZ")[1]-5	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"COMISSAO"	,cArqWM,"%Comis."		,X3PICTURE("C5_COMIS1")		,TAMSX3("C5_COMIS1")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"VL_C_IPI"	,cArqWM,"Valor c/ IPI"	,X3PICTURE("F2_VALBRUT")	,TAMSX3("F2_VALBRUT")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"ICMSRET"	,cArqWM,"Valor ST"		,X3PICTURE("F2_ICMSRET")	,TAMSX3("F2_ICMSRET")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"VALTOT"		,cArqWM,"Total"			,X3PICTURE("F2_VALBRUT")	,TAMSX3("F2_VALBRUT")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)

//Total geral
oBreak3	:= TRBreak():New( oSection1, {|| (cArqWM)->(!Eof())}		,"Total Geral:")

oTotal1	:= TRFunction():New(oSection1:Cell("VL_C_IPI")	,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal2	:= TRFunction():New(oSection1:Cell("ICMSRET")	,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal3	:= TRFunction():New(oSection1:Cell("VALTOT")	,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)


Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Microsiga         º Data ³  26/03/2018 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preenchimento dos dados a ser impresso no relatório		  º±±
±±º          ³                                 							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport, aParam)

Local aArea 	:= GetArea()
Local oSection1 := oReport:Section(1)
Local nCnt		:= 0 
Local cChvAux	:= "" 

oReport:SetTitle(oReport:Title()+" - de: "+Dtoc(aParam[1])+" ate: "+Dtoc(aParam[2]))
//oReport:SetCustomText( {"__THINLINE__ ",oReport:Title(), cChar+"Período de: "+Dtoc(aParam[1])+" ate: "+Dtoc(aParam[2])  } )

DbSelectArea(cArqWM)

(cArqWM)->( DbGoTop() )
(cArqWM)->( dbEval( {|| nCnt++ },,{ || !Eof() } ) )
(cArqWM)->( DbGoTop() )

oReport:SetMeter(nCnt)  
oSection1:Init()
While (cArqWM)->(!Eof()	)

	If ((cArqWM)->FILIAL + (cArqWM)->DOC + (cArqWM)->SERIE + (cArqWM)->CLIENTE + (cArqWM)->LOJA != cChvAux)

		//Atualiza a chave do reistro
		cChvAux	:= (cArqWM)->FILIAL + (cArqWM)->DOC + (cArqWM)->SERIE + (cArqWM)->CLIENTE + (cArqWM)->LOJA
		
		oSection1:Cell("FILIAL"     ):Show()
		oSection1:Cell("EMISSAO"    ):Show()
		oSection1:Cell("DOC"        ):Show()
		oSection1:Cell("SERIE"      ):Show()
		oSection1:Cell("CLIENTE"    ):Show()
		oSection1:Cell("LOJA"       ):Show()
		oSection1:Cell("NOMECLI"    ):Show()
		oSection1:Cell("ESTADO"     ):Show()
		oSection1:Cell("PEDIDO"     ):Show()
		oSection1:Cell("C5_XTPVEND" ):Show()
		oSection1:Cell("C5_XSEGDES" ):Show()
		oSection1:Cell("VENDEDOR"   ):Show()
		oSection1:Cell("NOMEVEND"   ):Show()
		oSection1:Cell("COMISSAO"   ):Show()

		oSection1:Cell("VL_C_IPI"   ):setValue((cArqWM)->VL_C_IPI)
		oSection1:Cell("ICMSRET"   	):setValue((cArqWM)->ICMSRET)
		oSection1:Cell("VALTOT"   	):setValue((cArqWM)->VALTOT)


		oSection1:Cell("VL_C_IPI"   ):Show()
		oSection1:Cell("ICMSRET"    ):Show()
		oSection1:Cell("VALTOT"		):Show()		

	Else
		oSection1:Cell("FILIAL"     ):Hide()
		oSection1:Cell("EMISSAO"    ):Hide()
		oSection1:Cell("DOC"        ):Hide()
		oSection1:Cell("SERIE"      ):Hide()
		oSection1:Cell("CLIENTE"    ):Hide()
		oSection1:Cell("LOJA"       ):Hide()
		oSection1:Cell("NOMECLI"    ):Hide()
		oSection1:Cell("ESTADO"     ):Hide()
		oSection1:Cell("PEDIDO"     ):Show()
		oSection1:Cell("C5_XTPVEND" ):Hide()
		oSection1:Cell("C5_XSEGDES" ):Hide()
		oSection1:Cell("VENDEDOR"   ):Hide()
		oSection1:Cell("NOMEVEND"   ):Hide()
		oSection1:Cell("COMISSAO"   ):Hide()
		
		oSection1:Cell("VL_C_IPI"   ):setValue(0)
		oSection1:Cell("ICMSRET"   	):setValue(0)
		oSection1:Cell("VALTOT"   	):setValue(0)
		
		oSection1:Cell("VL_C_IPI"   ):Hide()
		oSection1:Cell("ICMSRET"	):Hide()
		oSection1:Cell("VALTOT"		):Hide() 	
	EndIf
	
	oReport:IncMeter()
	oSection1:PrintLine()
	
	(cArqWM)->(DbSkip())
EndDo                                 

oSection1:Finish() 

RestArea(aArea)
Return NIL  




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetDadosRel ºAutor  ³Microsiga          º Data ³ 26/03/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o arquivo temporario com os dados do relatorio	  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetDadosRel(dEmisDe, dEmisAte, cDocDe, cDocAte, cSerieDe, cSerieAte, cCliDe, cCliAte,;
							cLojaDe, cLojaAte, cVenDe, cVendAte, cSegDe, cSegAte, cTpVendDe, cTpVenAte,;
							cTpImp, cFilDe, cFilAte)

Local aArea 		:= GetArea()
Local cQuery		:= ""

Default dEmisDe		:= CTOD('')
Default dEmisAte	:= CTOD('')
Default cDocDe		:= ""
Default cDocAte		:= ""
Default cSerieDe	:= ""
Default cSerieAte	:= ""
Default cCliDe		:= ""
Default cCliAte		:= ""
Default cLojaDe		:= ""
Default cLojaAte	:= ""
Default cVenDe		:= ""
Default cVendAte	:= ""
Default cSegDe		:= ""
Default cSegAte		:= ""
Default cTpVendDe	:= ""
Default cTpVenAte	:= ""
Default cTpImp		:= ""
Default cFilDe		:= ""
Default cFilAte		:= ""

cQuery += " SELECT * FROM ( "+CRLF
If Substring(cTpImp,1,1) $ "1|3"//Nota fiscal normal e ambas

	cQuery += " SELECT DISTINCT "+CRLF
	cQuery += " F2_FILIAL FILIAL, F2_EMISSAO EMISSAO, F2_DOC DOC, F2_SERIE SERIE, F2_EST ESTADO, "
	cQuery += " (F2_VALFAT-F2_ICMSRET) VL_C_IPI, F2_ICMSRET ICMSRET, "+CRLF
	cQuery += " F2_VALFAT VALTOT,  "+CRLF
	cQuery += " D2_PEDIDO PEDIDO, D2_COMIS1 COMISSAO,  "+CRLF
	cQuery += " A1_COD CLIENTE, A1_LOJA LOJA, A1_NREDUZ NOMECLI, A1_EST ESTCLI, "+CRLF
	cQuery += " A3_COD VENDEDOR, A3_NREDUZ NOMEVEND,  "+CRLF
	cQuery += " "+Iif(IsExisCpo("C5_XSEGDES"),"C5_XSEGDES","' ' AS C5_XSEGDES")+", "+Iif(IsExisCpo("C5_XTPVEND"),"C5_XTPVEND","' ' AS C5_XTPVEND")+" "+CRLF
	
	cQuery += " FROM "+RetSqlName("SF2")+" SF2 "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 "+CRLF
	cQuery += " ON SD2.D2_FILIAL = SF2.F2_FILIAL "+CRLF
	cQuery += " AND SD2.D2_DOC = SF2.F2_DOC "+CRLF
	cQuery += " AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "+CRLF
	cQuery += " AND SD2.D2_LOJA = SF2.F2_LOJA "+CRLF
	cQuery += " AND SD2.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 "+CRLF
	cQuery += " ON SC5.C5_FILIAL = SD2.D2_FILIAL "+CRLF
	cQuery += " AND SC5.C5_NUM = SD2.D2_PEDIDO "+CRLF
	
	If IsExisCpo("C5_XTPVEND")
		cQuery += "	AND SC5.C5_XTPVEND BETWEEN '"+cTpVendDe+"' AND '"+cTpVenAte+"' "+CRLF
	EndIf
	
	If IsExisCpo("C5_XSEGDES")
		cQuery += "	AND SC5.C5_XSEGDES BETWEEN '"+cSegDe+"' AND '"+cSegAte+"' "+CRLF
	EndIf
	
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "+CRLF
	
	
	cQuery += " INNER JOIN "+RetSqlName("SF4")+" SF4 "+CRLF
	cQuery += " ON SF4.F4_FILIAL = "+Iif(IsCompart("SF4")," '"+xFilial("SF4")+"' ", " SF2.F2_FILIAL ")+" "+CRLF
	cQuery += " AND SF4.F4_CODIGO = SD2.D2_TES "+CRLF
	cQuery += " AND SF4.F4_DUPLIC = 'S' "+CRLF
	cQuery += " AND SF4.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 "+CRLF
	cQuery += " ON SA1.A1_FILIAL = "+Iif(IsCompart("SA1")," '"+xFilial("SA1")+"' ", " SF2.F2_FILIAL ")+" "+CRLF
	cQuery += " AND SA1.A1_COD = SF2.F2_CLIENTE "+CRLF
	cQuery += " AND SA1.A1_LOJA = SF2.F2_LOJA "+CRLF
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "+CRLF 
	
	cQuery += " LEFT JOIN "+RetSqlName("SA3")+" SA3 "+CRLF
	cQuery += " ON SA3.A3_FILIAL = "+Iif(IsCompart("SA3")," '"+xFilial("SA3")+"' ", " SF2.F2_FILIAL ")+" "+CRLF
	cQuery += " AND SA3.A3_COD = SF2.F2_VEND1 "+CRLF
	cQuery += " AND SA3.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " WHERE SF2.F2_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "+CRLF
	cQuery += " AND SF2.F2_DOC BETWEEN '"+cDocDe+"' AND '"+cDocAte+"' "+CRLF
	cQuery += " AND SF2.F2_SERIE BETWEEN '"+cSerieDe+"' AND '"+cSerieAte+"' "+CRLF
	cQuery += " AND SF2.F2_CLIENTE BETWEEN '"+cCliDe+"' AND '"+cCliAte+"' "+CRLF
	cQuery += " AND SF2.F2_LOJA BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"' "+CRLF
	cQuery += " AND SF2.F2_EMISSAO BETWEEN '"+DTOS(dEmisDe)+"' AND '"+DTOS(dEmisAte)+"' "+CRLF
	cQuery += " AND SF2.F2_VEND1 BETWEEN '"+cVenDe+"' AND '"+cVendAte+"' "+CRLF
	cQuery += " AND SF2.F2_TIPO != 'D' "+CRLF
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "+CRLF
EndIf

If Substring(cTpImp,1,1) == "3"//Ambos
	cQuery += " UNION ALL "+CRLF
EndIf

If Substring(cTpImp,1,1) $ "2|3"//Nota fiscal de devolução e ambas
	cQuery += " SELECT DISTINCT "+CRLF
	cQuery += " F1_FILIAL FILIAL, F1_DTDIGIT EMISSAO, F1_DOC DOC, F1_SERIE SERIE, F1_EST ESTADO, "
	cQuery += " ((F1_VALBRUT-F1_ICMSRET)*-1) VL_C_IPI, (F1_ICMSRET*-1) ICMSRET, (F1_VALBRUT*-1) VALTOT,  "+CRLF
	cQuery += " D2_PEDIDO PEDIDO, D2_COMIS1 COMISSAO,  "+CRLF
	cQuery += " A1_COD CLIENTE, A1_LOJA LOJA, A1_NREDUZ NOMECLI, A1_EST ESTCLI, "+CRLF
	cQuery += " A3_COD VENDEDOR, A3_NREDUZ NOMEVEND,  "+CRLF
	cQuery += " "+Iif(IsExisCpo("C5_XSEGDES"),"C5_XSEGDES","' ' AS C5_XSEGDES")+", "+Iif(IsExisCpo("C5_XTPVEND"),"C5_XTPVEND","' ' AS C5_XTPVEND")+" "+CRLF
	
	cQuery += " FROM "+RetSqlName("SF1")+" SF1 "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SD1")+" SD1 "+CRLF
	cQuery += " ON SD1.D1_FILIAL = SF1.F1_FILIAL "+CRLF
	cQuery += " AND SD1.D1_DOC = SF1.F1_DOC "+CRLF
	cQuery += " AND SD1.D1_FORNECE = SF1.F1_FORNECE "+CRLF
	cQuery += " AND SD1.D1_LOJA = SF1.F1_LOJA "+CRLF
	cQuery += " AND SD1.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 "+CRLF
	cQuery += " ON SD2.D2_FILIAL = SD1.D1_FILIAL "+CRLF
	cQuery += " AND SD2.D2_DOC = SD1.D1_NFORI "+CRLF
	cQuery += " AND SD2.D2_SERIE = SD1.D1_SERIORI "+CRLF
	cQuery += " AND SD2.D2_CLIENTE = SD1.D1_FORNECE "+CRLF
	cQuery += " AND SD2.D2_LOJA = SD1.D1_LOJA "+CRLF
	cQuery += " AND SD2.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SF2")+" SF2 "+CRLF
	cQuery += " ON SF2.F2_FILIAL = SD2.D2_FILIAL "+CRLF
	cQuery += " AND SF2.F2_DOC = SD2.D2_DOC "+CRLF
	cQuery += " AND SF2.F2_SERIE = SD2.D2_SERIE "+CRLF
	cQuery += " AND SF2.F2_CLIENTE = SD2.D2_CLIENTE "+CRLF
	cQuery += " AND SF2.F2_LOJA = SD2.D2_LOJA "+CRLF
	cQuery += " AND SF2.F2_VEND1 BETWEEN '"+cVenDe+"' AND '"+cVendAte+"' "+CRLF
	cQuery += " AND SF2.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 "+CRLF
	cQuery += " ON SC5.C5_FILIAL = SD2.D2_FILIAL "+CRLF
	cQuery += " AND SC5.C5_NUM = SD2.D2_PEDIDO "+CRLF
	
	If IsExisCpo("C5_XTPVEND")
		cQuery += "	AND SC5.C5_XTPVEND BETWEEN '"+cTpVendDe+"' AND '"+cTpVenAte+"' "+CRLF
	EndIf
	
	If IsExisCpo("C5_XSEGDES")
		cQuery += "	AND SC5.C5_XSEGDES BETWEEN '"+cSegDe+"' AND '"+cSegAte+"' "+CRLF
	EndIf
	
	cQuery += " AND SC5.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SF4")+" SF4 "+CRLF
	cQuery += " ON SF4.F4_FILIAL  = "+Iif(IsCompart("SF4")," '"+xFilial("SF4")+"' ", " SD1.D1_FILIAL ")+" "+CRLF
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "+CRLF
	cQuery += " AND SF4.F4_DUPLIC = 'S' "+CRLF
	cQuery += " AND SF4.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 "+CRLF
	cQuery += " ON SA1.A1_FILIAL = "+Iif(IsCompart("SA1")," '"+xFilial("SA1")+"' ", " SD1.D1_FILIAL ")+" "+CRLF
	cQuery += " AND SA1.A1_COD = SF1.F1_FORNECE "+CRLF
	cQuery += " AND SA1.A1_LOJA = SF1.F1_LOJA "+CRLF
	cQuery += " AND SA1.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " LEFT JOIN "+RetSqlName("SA3")+" SA3 "+CRLF
	cQuery += " ON SA3.A3_FILIAL = "+Iif(IsCompart("SA3")," '"+xFilial("SA3")+"' ", " SD1.D1_FILIAL ")+" "+CRLF
	cQuery += " AND SA3.A3_COD = SF2.F2_VEND1 "+CRLF
	cQuery += " AND SA3.D_E_L_E_T_ = ' ' "+CRLF
	
	cQuery += " WHERE SF1.F1_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "+CRLF
	cQuery += " AND SF1.F1_DOC BETWEEN '"+cDocDe+"' AND '"+cDocAte+"' "+CRLF
	cQuery += " AND SF1.F1_SERIE BETWEEN '"+cSerieDe+"' AND '"+cSerieAte+"' "+CRLF
	cQuery += " AND SF1.F1_FORNECE BETWEEN '"+cCliDe+"' AND '"+cCliAte+"' "+CRLF
	cQuery += " AND SF1.F1_LOJA BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"' "+CRLF
	cQuery += " AND SF1.F1_DTDIGIT BETWEEN '"+DTOS(dEmisDe)+"' AND '"+DTOS(dEmisAte)+"' "+CRLF
	cQuery += " AND SF1.F1_TIPO = 'D'
	cQuery += " AND SF1.D_E_L_E_T_ = ' ' "+CRLF
EndIf                             

cQuery += " ) DADOS "+CRLF
cQuery += " ORDER BY FILIAL, EMISSAO, DOC, SERIE "+CRLF

          
//Aviso("Query",cQuery,{"Ok"},3)

cQuery := ChangeQuery(cQuery)
dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cArqWM,.T.,.T.) 

TcSetField(cArqWM,"EMISSAO","D",8,0)

RestArea(aArea)
Return                   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IsExisCpo	  ºAutor  ³Microsiga          º Data ³ 17/05/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o campo existe no SX3							  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IsExisCpo(cCpo)

Local aArea := GetArea()
Local lRet	:= .F.

Default cCpo := ""

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->(DbSeek(cCpo))
	lRet	:= .T.
Else	          
	lRet	:= .F.
EndIf

RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IsCompart	  ºAutor  ³Microsiga          º Data ³ 17/05/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a tabela e compartilhada						  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IsCompart(cTbVer)

Local aArea := GetArea()
Local lRet	:= .T. //Verdadeiro a tabela é compartilhada

Default cTbVer := ""

DbSelectArea("SX2")
DbSetOrder(1)

If SX2->(DbSeek(cTbVer))
	If Alltrim(SX2->X2_MODO) == "C"
		lRet	:= .T.
	Else
		lRet	:= .F.	
	EndIf
EndIf

RestArea(aArea)
Return lRet
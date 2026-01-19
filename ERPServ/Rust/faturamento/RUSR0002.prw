#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RUSR0002 ºAutor  ³Microsiga 	          º Data ³ 09/05/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio gerencial de vendas RGVEN				 		  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RUSR0002()  

Local aArea 	:= GetArea()
Local aParam    := {}    
Local oReport

Private cArqWM := GetNextAlias()

//Grava os dados no arquivo temporario
If PergRel(@aParam)

	//Grava os dados do relatorio na tabela temporaria	
	Processa({||; 
				GetDadosRel(aParam[15],;//Filial de
							aParam[16],;//Filial Ate
							aParam[3],; //Pedido de
							aParam[4],; //Pedido ate
							aParam[1],; //Emissao De
							aParam[2],;	//Emissao até 
							aParam[5],;	//Cliente de
						 	aParam[6],; //Cliente ate
						 	aParam[7],; //Loja de
						 	aParam[8],;	//Loja ate
						 	aParam[9],;	//Tipo de venda de
						 	aParam[10],;//Tipo de Venda ate
						 	aParam[11],;//Vendedor de
						 	aParam[12],;//vendedor ate
						 	aParam[13],;//Segmento de
						 	aParam[14]);//Segmento ate			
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
Local cLoadArq	:= "rgven"+Alltrim(RetCodUsr())+Alltrim(cEmpAnt) 

AADD(aParamBox,{1,"Emissão de"			,CtoD("//")						,"@D"	,"","","",70,.T.})
AADD(aParamBox,{1,"Emissão ate"			,CtoD("//")						,"@D"	,"","","",70,.T.})
AADD(aParamBox,{1,"Pedido de"			,Space(TAMSX3("C5_NUM")[1])		,""	,"","","",50,.F.})
AADD(aParamBox,{1,"Pedido ate"			,Space(TAMSX3("C5_NUM")[1])		,""	,"","","",50,.T.})
AADD(aParamBox,{1,"Cliente de"			,Space(TAMSX3("A1_COD")[1])		,""	,"","SA1","",50,.F.})
AADD(aParamBox,{1,"Cliente ate"			,Space(TAMSX3("A1_COD")[1])		,""	,"","SA1","",50,.T.})
AADD(aParamBox,{1,"Loja de"				,Space(TAMSX3("A1_LOJA")[1])	,""	,"","","",50,.F.})
AADD(aParamBox,{1,"Loja ate"			,Space(TAMSX3("A1_LOJA")[1])	,""	,"","","",50,.T.})

If IsExisCpo("C5_XTPVEND")
	AADD(aParamBox,{1,"Tp.Venda de"			,Space(TAMSX3("C5_XTPVEND")[1])	,""	,"","SZI","",50,.F.})   
	AADD(aParamBox,{1,"Tp.Venda ate"		,Space(TAMSX3("C5_XTPVEND")[1])	,""	,"","SZI","",50,.T.})   
Else
	AADD(aParamBox,{1,"Tp.Venda de"			,Space(2)						,""	,"","","",50,.F.})   
	AADD(aParamBox,{1,"Tp.Venda ate"		,Space(2)						,""	,"","","",50,.T.})   
EndIf

AADD(aParamBox,{1,"Vendedor de"			,Space(TAMSX3("A3_COD")[1])		,""	,"","SA3","",50,.F.})
AADD(aParamBox,{1,"Vendedor ate"		,Space(TAMSX3("A3_COD")[1])		,""	,"","SA3","",50,.T.})
 
If IsExisCpo("C5_XSEGDES")
	AADD(aParamBox,{1,"Segmento de"			,Space(TAMSX3("C5_XSEGDES")[1])	,""	,"","SZG","",50,.F.})
	AADD(aParamBox,{1,"Segmento até"		,Space(TAMSX3("C5_XSEGDES")[1])	,""	,"","SZG","",50,.T.})
Else
	AADD(aParamBox,{1,"Segmento de"			,Space(2)	,""				,"","","",50,.F.})
	AADD(aParamBox,{1,"Segmento até"		,Space(2)	,""				,"","","",50,.T.})
EndIf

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
Local cNomeprog := "RUSR0002"
Local oBreak3   := Nil
Local oTotal1   := Nil
Local oTotal2   := Nil
Local oTotal3   := Nil
            
Default aParam := {}

oReport:= TReport():New(cNomeprog,"Relatório Gerencial de Vendas","", {|oReport| ReportPrint(oReport, aParam)},"Relatório Gerencial de Vendas")
oReport:SetLandscape(.F.)    
oreport:DisableOrientation()

oSection1 := TRSection():New(oReport,"Relatório Gerencial de Vendas",cArqWM)
oSection1:SetHeaderPage()
oSection1:lReadOnly := .T. 
oSection1:SetTotalInLine(.T.)  


DbSelectArea(cArqWM) 

TRCell():New(oSection1,"C5_FILIAL"	,cArqWM,"Fil."			,X3PICTURE("C5_FILIAL")		,TAMSX3("F2_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_EMISSAO"	,cArqWM,"Emissão"		,X3PICTURE("C5_EMISSAO")	,TAMSX3("C5_EMISSAO")[1]+5	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_NUM" 	,cArqWM,"Pedido"		,X3PICTURE("C5_NUM")		,TAMSX3("C5_NUM")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A1_COD"		,cArqWM,"Cliente"		,X3PICTURE("A1_COD")		,TAMSX3("A1_COD")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A1_LOJA"	,cArqWM,"Loja"			,X3PICTURE("A1_LOJA")		,TAMSX3("A1_LOJA")[1],/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A1_NREDUZ"	,cArqWM,"N.Fantasia"	,X3PICTURE("A1_NREDUZ")		,TAMSX3("A1_NREDUZ")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A1_EST"		,cArqWM,"Estado"		,X3PICTURE("A1_EST")		,TAMSX3("A1_EST")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_XSEGDES"	,cArqWM,"Seg.Dest."		,Iif(IsExisCpo("C5_XSEGDES"),X3PICTURE("C5_XSEGDES"),"@!")	,Iif(IsExisCpo("C5_XSEGDES"),TAMSX3("C5_XSEGDES")[1],2)	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_XTPVEND"	,cArqWM,"Tp.Vend"		,Iif(IsExisCpo("C5_XTPVEND"),X3PICTURE("C5_XTPVEND"),"@!")	,Iif(IsExisCpo("C5_XTPVEND"),TAMSX3("C5_XTPVEND")[1],2)	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A3_COD"		,cArqWM,"Vendedor"		,X3PICTURE("A3_COD")		,TAMSX3("A3_COD")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"A3_NREDUZ"	,cArqWM,"Nome"			,X3PICTURE("A3_NREDUZ")		,TAMSX3("A3_NREDUZ")[1]-5	,/*lPixel*/,/*{|| code-block de impressao }*/, "LEFT",,"LEFT",,,.F.)
TRCell():New(oSection1,"C5_COMIS1"	,cArqWM,"%Comis."		,X3PICTURE("C5_COMIS1")		,TAMSX3("C5_COMIS1")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"C6_VALOR"	,cArqWM,"Valor s/ IPI"	,X3PICTURE("C6_VALOR")		,TAMSX3("C6_VALOR")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"VLIPI"		,cArqWM,"Valor IPI"		,X3PICTURE("C6_VALOR")		,TAMSX3("C6_VALOR")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)
TRCell():New(oSection1,"VL_C_IPI"	,cArqWM,"Valor c/ IPI"	,X3PICTURE("C6_VALOR")		,TAMSX3("C6_VALOR")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/, "RIGHT",,"RIGHT",,,.F.)

//Total geral
oBreak3	:= TRBreak():New( oSection1, {|| (cArqWM)->(!Eof())}		,"Total Geral:") 

oTotal1	:= TRFunction():New(oSection1:Cell("C6_VALOR")	,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal2	:= TRFunction():New(oSection1:Cell("VLIPI")		,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal3	:= TRFunction():New(oSection1:Cell("VL_C_IPI")	,/* cID */,"SUM",oBreak3,""	,"@E 999,999,999,999.99",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)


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

oReport:SetTitle(oReport:Title()+" - de: "+Dtoc(aParam[1])+" ate: "+Dtoc(aParam[2]))

DbSelectArea(cArqWM)

(cArqWM)->( DbGoTop() )
(cArqWM)->( dbEval( {|| nCnt++ },,{ || !Eof() } ) )
(cArqWM)->( DbGoTop() )

oReport:SetMeter(nCnt)  
oSection1:Init()
While (cArqWM)->(!Eof()	)
	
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
Static Function GetDadosRel(cFilDe, cFilAte, cNumDe, cNumAte, dEmisDe, dEmisAte, cCliDe,;
						 cCliAte, cLojaDe, cLojaAte, cTpVenDe, cTpVenAte,  cVenDe,;
						 cVendAte, cSegDe, cSegAte)

Local aArea 		:= GetArea()
Local cQuery		:= ""

Default cFilDe		:= "" 
Default cFilAte		:= "" 
Default cNumDe		:= "" 
Default cNumAte		:= "" 
Default dEmisDe		:= CTOD('') 
Default dEmisAte	:= CTOD('') 
Default cCliDe		:= "" 
Default cCliAte		:= "" 
Default cLojaDe		:= "" 
Default cLojaAte	:= "" 
Default cTpVenDe	:= "" 
Default cTpVenAte	:= ""  
Default cVenDe		:= "" 
Default cVendAte	:= "" 
Default cSegDe		:= "" 
Default cSegAte		:= "" 
                                                    
//Query para apresentar os dados do relatorio
cQuery := GetQuery(cFilDe, cFilAte, cNumDe, cNumAte, dEmisDe, dEmisAte, cCliDe,;
						 cCliAte, cLojaDe, cLojaAte, cTpVenDe, cTpVenAte,  cVenDe,;
						 cVendAte, cSegDe, cSegAte )

//Aviso("Query",cQuery,{"Ok"},3)
dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cArqWM,.T.,.T.)

TcSetField(cArqWM,"C5_EMISSAO","D",8,0)

RestArea(aArea)
Return                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetQuery	  ºAutor  ³Microsiga          º Data ³ 26/03/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna query												  º±±
±±º          ³												    		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³			                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetQuery(cFilDe, cFilAte, cNumDe, cNumAte, dEmisDe, dEmisAte, cCliDe,;
						 cCliAte, cLojaDe, cLojaAte, cTpVenDe, cTpVenAte,  cVenDe,;
						 cVendAte, cSegDe, cSegAte )

Local aArea 		:= GetArea()
Local cQuery    	:= ""                

Default cFilDe		:= "" 
Default cFilAte		:= "" 
Default cNumDe		:= "" 
Default cNumAte		:= "" 
Default dEmisDe		:= CTOD('') 
Default dEmisAte	:= CTOD('') 
Default cCliDe		:= "" 
Default cCliAte		:= "" 
Default cLojaDe		:= "" 
Default cLojaAte	:= "" 
Default cTpVenDe	:= "" 
Default cTpVenAte	:= ""  
Default cVenDe		:= "" 
Default cVendAte	:= "" 
Default cSegDe		:= "" 
Default cSegAte		:= "" 

cQuery := " SELECT C5_FILIAL, C5_EMISSAO, C5_NUM, "+Iif(IsExisCpo("C5_XSEGDES"),"C5_XSEGDES","' ' AS C5_XSEGDES")+", "+Iif(IsExisCpo("C5_XTPVEND"),"C5_XTPVEND","' ' AS C5_XTPVEND")+", "+CRLF
cQuery += "	C5_VEND1, C5_COMIS1, "+CRLF
cQuery += "		A1_COD, A1_LOJA, A1_NREDUZ, A1_EST, A3_COD, A3_NREDUZ, "+CRLF
cQuery += "			SUM(C6_VALOR) AS C6_VALOR, SUM(VLIPI) AS VLIPI, SUM(VL_C_IPI) AS VL_C_IPI  "+CRLF
cQuery += "	FROM( "+CRLF
		
cQuery += "	SELECT C5_FILIAL, C5_EMISSAO, C5_NUM, "+Iif(IsExisCpo("C5_XSEGDES"),"C5_XSEGDES","' ' AS C5_XSEGDES")+", "+Iif(IsExisCpo("C5_XTPVEND"),"C5_XTPVEND","' ' AS C5_XTPVEND")+", "+CRLF
cQuery += " C5_VEND1, C5_COMIS1, "+CRLF
cQuery += "			A1_COD, A1_LOJA, A1_NREDUZ, A1_EST, A3_COD, A3_NREDUZ, "+CRLF
cQuery += "			C6_VALOR,"+CRLF
cQuery += "			(CASE "+CRLF
cQuery += "	            WHEN F4_IPI = 'S' "+CRLF
cQuery += "	            THEN (C6_VALOR * (B1_IPI/100)) "+CRLF
cQuery += "	            ELSE 0 "+CRLF
cQuery += "	        END) AS VLIPI, "+CRLF
cQuery += "			(CASE "+CRLF
cQuery += "	            WHEN F4_IPI = 'S' "+CRLF
cQuery += "	            THEN (C6_VALOR * (B1_IPI/100)) "+CRLF
cQuery += "	            ELSE 0 "+CRLF
cQuery += "	        END) + C6_VALOR AS VL_C_IPI "+CRLF

cQuery += "	FROM "+RetSqlName("SC5")+" SC5 "+CRLF

cQuery += "	INNER JOIN "+RetSqlName("SC6")+" SC6 "+CRLF
cQuery += "	ON SC6.C6_FILIAL = SC5.C5_FILIAL "+CRLF
cQuery += "	AND SC6.C6_NUM = SC5.C5_NUM "+CRLF
cQuery += "	AND SC6.D_E_L_E_T_ = ' ' "+CRLF

cQuery += "	INNER JOIN "+RetSqlName("SB1")+" SB1 "+CRLF
cQuery += "	ON SB1.B1_FILIAL = "+Iif(IsCompart("SB1")," '"+xFilial("SB1")+"' ", " SC6.C6_FILIAL ")+" "+CRLF 
cQuery += "	AND SB1.B1_COD = SC6.C6_PRODUTO "+CRLF
cQuery += "	AND SB1.D_E_L_E_T_ = ' ' "+CRLF

cQuery += "	INNER JOIN "+RetSqlName("SF4")+" SF4 "+CRLF
cQuery += "	ON SF4.F4_FILIAL = "+Iif(IsCompart("SF4")," '"+xFilial("SF4")+"' ", " SC6.C6_FILIAL ")+" "+CRLF
cQuery += "	AND SF4.F4_CODIGO = SC6.C6_TES "+CRLF
cQuery += "	AND SF4.F4_DUPLIC = 'S' "+CRLF
cQuery += "	AND SF4.D_E_L_E_T_ = ' ' "+CRLF
		
cQuery += "	INNER JOIN "+RetSqlName("SA1")+" SA1 "+CRLF
cQuery += "	ON SA1.A1_FILIAL = "+Iif(IsCompart("SA1")," '"+xFilial("SA1")+"' ", " SC5.C5_FILIAL ")+" "+CRLF
cQuery += "	AND SA1.A1_COD = SC5.C5_CLIENTE "+CRLF
cQuery += "	AND SA1.A1_LOJA = SC5.C5_LOJACLI "+CRLF
cQuery += "	AND SA1.D_E_L_E_T_ = ' ' "+CRLF

cQuery += "	LEFT JOIN "+RetSqlName("SA3")+" SA3 "+CRLF
cQuery += "	ON SA3.A3_FILIAL = "+Iif(IsCompart("SA3")," '"+xFilial("SA3")+"' ", " SC5.C5_FILIAL ")+" "+CRLF
cQuery += "	AND SA3.A3_COD = SC5.C5_VEND1 "+CRLF
cQuery += "	AND SA3.D_E_L_E_T_ = ' ' "+CRLF

cQuery += "	WHERE SC5.C5_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "+CRLF
cQuery += "	AND SC5.C5_NUM BETWEEN '"+cNumDe+"' AND '"+cNumAte+"' "+CRLF
cQuery += "	AND SC5.C5_EMISSAO BETWEEN '"+DtoS(dEmisDe)+"' AND '"+DtoS(dEmisAte)+"' "+CRLF
cQuery += "	AND SC5.C5_CLIENTE BETWEEN '"+cCliDe+"' AND '"+cCliAte+"' "+CRLF
cQuery += "	AND SC5.C5_LOJACLI BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"' "+CRLF

If IsExisCpo("C5_XTPVEND")
	cQuery += "	AND SC5.C5_XTPVEND BETWEEN '"+cTpVenDe+"' AND '"+cTpVenAte+"' "+CRLF
EndIf

If IsExisCpo("C5_XSEGDES")
	cQuery += "	AND SC5.C5_XSEGDES BETWEEN '"+cSegDe+"' AND '"+cSegAte+"' "+CRLF
EndIf

cQuery += "	AND SC5.C5_VEND1 BETWEEN '"+cVenDe+"' AND '"+cVendAte+"' "+CRLF
cQuery += "	AND SC5.D_E_L_E_T_ = ' ' "+CRLF
cQuery += "	) DADOS "+CRLF
cQuery += "	GROUP BY C5_FILIAL, C5_EMISSAO, C5_NUM "
cQuery += Iif(IsExisCpo("C5_XSEGDES"),",C5_XSEGDES","")+Iif(IsExisCpo("C5_XTPVEND"),",C5_XTPVEND","")+" , C5_VEND1, C5_COMIS1, "+CRLF
cQuery += "			A1_COD, A1_LOJA, A1_NREDUZ, A1_EST, A3_COD, A3_NREDUZ "+CRLF
cQuery += "	ORDER BY C5_FILIAL, C5_EMISSAO, C5_NUM "

RestArea(aArea)
Return cQuery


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
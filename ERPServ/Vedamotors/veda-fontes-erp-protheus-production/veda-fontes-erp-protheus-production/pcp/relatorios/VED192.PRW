#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED192    บAutor ณThagor Perfoll Meurerบ Data ณ  28/03/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de acompanhamento de entregas                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED192()
**********************
Local oReport
Local cPerg	:= 'VED192'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
oReport := TReport():New('VED192',"Relatorio Calculo Difal",'VED192',{|oReport| PrintReport(oReport)},"Relatorio Calculo Difal")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

//TRCell():New(oSection2,"F3_TIPO"		,"QRY","Tipo NF"	   		    	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_ENTRADA"		,"QRY","Dat.Digita็ใo"	   		    ,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_NFISCAL"		,"QRY","Nota Fiscal"	   			,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_SERIE"		,"QRY","Serie"	   		         	,,3,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_CLIEFOR"		,"QRY","Fornecedor"	   		    	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_LOJA"		,"QRY","Loja"	     		    	,,2,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_CFO"		    ,"QRY","CFOP"	   	    	    	,,6,.F.,/*{|| code-block de impressao }*/)  
TRCell():New(oSection2,"F3_ESTADO"	    ,"QRY","Estado"	   		        	,,2,.F.,/*{|| code-block de impressao }*/) 
TRCell():New(oSection2,"F3_EMISSAO"		,"QRY","Dat. Emissใo"	   		    ,,8,.F.,/*{|| code-block de impressao }*/)  
TRCell():New(oSection2,"F3_ALIQICM"		,"QRY","Alq. ICMS"	   			    ,,3,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_VALCONT"		,"QRY","Vlr.Contabil"	         	,"@E 9,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_BASEICM"		,"QRY","Base ICMS 	 "	   		    	,"@E 9,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_VALICM"		,"QRY","Vlr ICMS"	     		   	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_BASEIPI"	    ,"QRY","Base IPI"	   	    	   	,"@E 9,999,999.99",20,.F.,/*{|| code-block de impressao }*/)  
TRCell():New(oSection2,"F3_VALIPI"	    ,"QRY","Vlr IPI"	   		       	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/) 
TRCell():New(oSection2,"TR_VALMERC"		,"QRY","Vlr.Mercadoria"	         	,"@E 9,999,999.99",20,.F.,{|| nTotalMerc })
TRCell():New(oSection2,"F3_BASERET"		,"QRY","B. ICMS Ret"	   		    ,"@E 9,999,999.99",20,.F.,/*{|| code-block de impressao }*/)   
TRCell():New(oSection2,"F3_ICMSRET"		,"QRY","V.ICMS Ret"	   		    	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_DESPESA"		,"QRY","Despesa"	     		   	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F3_DIFAL"	    ,"QRY","Difal"	   	    	       	,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/) 
TRCell():New(oSection2,"F3_VFCPDIF"		,"QRY","Dif Difal"	     		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)                                                                                                                     
TRCell():New(oSection2,"F3_OBSERV"	    ,"QRY","Obs"	     	     	   	,,20,.F.,/*{|| code-block de impressao }*/)  

oBreak2 := TRBreak():New(oSection2, {|| QRY->TR_TIPO+QRY->F3_ESTADO} , 	{|| "S U B - T O T A L --->"  },.F. )
oBreak := TRBreak():New(oSection2, {|| QRY->F3_ESTADO} , {|| "S U B - T O T A L --->" + cEstado },.F. )

TRFunction():New(oSection2:Cell("F3_VALCONT"),"F3_VALCONT","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALCONT"),"F3_VALCONT","SUM",oBreak2,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALCONT"),"F3_VALCONT","SUM",oBreak,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("TR_VALMERC"),"TR_VALMERC","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("TR_VALMERC"),"TR_VALMERC","SUM",oBreak2,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("TR_VALMERC"),"TR_VALMERC","SUM",oBreak,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_BASEICM"),"F3_BASEICM","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASEICM"),"F3_BASEICM","SUM",oBreak2,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASEICM"),"F3_BASEICM","SUM",oBreak,,"@E 9,999,999.99",/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_VALICM"),"F3_VALICM","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALICM"),"F3_VALICM","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALICM"),"F3_VALICM","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_BASEIPI"),"F3_BASEIPI","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASEIPI"),"F3_BASEIPI","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASEIPI"),"F3_BASEIPI","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_VALIPI"),"F3_VALIPI","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALIPI"),"F3_VALIPI","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VALIPI"),"F3_VALIPI","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_BASERET"),"F3_BASERET","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASERET"),"F3_BASERET","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_BASERET"),"F3_BASERET","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_ICMSRET"),"F3_ICMSRET","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_ICMSRET"),"F3_ICMSRET","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_ICMSRET"),"F3_ICMSRET","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_DESPESA"),"F3_DESPESA","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_DESPESA"),"F3_DESPESA","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_DESPESA"),"F3_DESPESA","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_DIFAL")	,"F3_DIFAL","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_DIFAL")	,"F3_DIFAL","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_DIFAL")	,"F3_DIFAL","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.F.,/*pagina*/.F.)

TRFunction():New(oSection2:Cell("F3_VFCPDIF"),"F3_VFCPDIF","SUM",,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VFCPDIF"),"F3_VFCPDIF","SUM",oBreak2,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.f.,/*pagina*/.F.)
TRFunction():New(oSection2:Cell("F3_VFCPDIF"),"F3_VFCPDIF","SUM",oBreak,,"@E 9,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.f.,/*pagina*/.F.)

oSection2:SetTotalInLine(.F.)


//TRFunction():New(oSection:Cell("CONSUMO_KG"),"","SUM",oBreak,,,,.F.,.F.)
//TRFunction():New(oSection:Cell("CONSUMO_KG"),  ,"SUM",,"Total",/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.) 


//TRCell():New(oSection2,"TF3_ESTADO"		,"QRY","Observa็ใo Entrega"	     	,'@!',50,.F.,/*{|| code-block de impressao }*/)

//SELECT F3_ENTRADA,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_CFO,F3_ESTADO,F3_EMISSAO,F3_ALIQICM,
//F3_VALCONT,F3_BASEICM,F3_VALICM,F3_BASEIPI,F3_VALIPI,F3_BASERET,F3_ICMSRET,F3_DESPESA,F3_OBSERV,F3_DIFAL,F3_ICMSCOM,F3_VFCPDIF


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relat๓rio                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)
Local oSection2 := oReport:Section(1)
                                     
//SELECT F3_ENTRADA,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_CFO,F3_ESTADO//
//  FROM SF3010 WHERE F3_ENTRADA BETWEEN 20190201 AND 20190228  AND D_E_L_E_T_ = ' ' AND F3_DIFAL <> ' 'AND F3_DTCANC = ' ' AND F3_ESTADO = 'SP' 

cQuery := ""
cQuery += " SELECT (CASE WHEN F3_TIPO=' ' THEN 'N' ELSE F3_TIPO END) F3_TIPO, F3_ENTRADA,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_CFO,F3_ESTADO, F3_EMISSAO,F3_OBSERV, "    
cQuery += " (CASE WHEN F3_TIPO='D' THEN 'D' ELSE 'N' END) TR_TIPO,
cQuery += "  F3_ALIQICM, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_VALCONT*(-1)) ELSE F3_VALCONT END) AS F3_VALCONT, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_BASEICM*(-1)) ELSE F3_BASEICM END) AS F3_BASEICM, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_VALICM*(-1)) ELSE F3_VALICM END) AS F3_VALICM, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_BASEIPI*(-1)) ELSE F3_BASEIPI END) AS F3_BASEIPI, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_VALIPI*(-1)) ELSE F3_VALIPI END) AS F3_VALIPI, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_BASERET*(-1)) ELSE F3_BASERET END) AS F3_BASERET, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_ICMSRET*(-1)) ELSE F3_ICMSRET END) AS F3_ICMSRET, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_DESPESA*(-1)) ELSE F3_DESPESA END) AS F3_DESPESA, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_DIFAL*(-1)) ELSE F3_DIFAL END) AS F3_DIFAL, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_ICMSCOM*(-1)) ELSE F3_ICMSCOM END) AS F3_ICMSCOM, "
cQuery += " (CASE WHEN F3_TIPO='D' THEN (F3_VFCPDIF*(-1)) ELSE F3_VFCPDIF END) AS F3_VFCPDIF "
cQuery += " FROM "+RetSqlName("SF3")+""
cQuery += " WHERE "
cQuery += " D_E_L_E_T_ = ' ' AND F3_DIFAL <> ' ' AND F3_DTCANC = ' ' AND F3_FILIAL='"+xFilial("SF3")+"' AND "
cQuery += " F3_ENTRADA BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"' AND F3_ESTADO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
cQuery += " ORDER BY F3_ESTADO, F3_TIPO DESC, F3_ENTRADA, F3_NFISCAL "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","F3_ENTRADA","D")
TCSetField("QRY","F3_NFISCAL","C")
TCSetField("QRY","F3_SERIE","C")
TCSetField("QRY","F3_CLIEFOR","C")    
TCSetField("QRY","F3_LOJA","C") 
TCSetField("QRY","F3_CFO","C") 
TCSetField("QRY","F3_ESTADO","C")                                                  
TCSetField("QRY","F3_EMISSAO","D")
TCSetField("QRY","F3_ALIQICM","C")
TCSetField("QRY","F3_VALCONT","C")
TCSetField("QRY","F3_BASEICM","C")    
TCSetField("QRY","F3_BASEIPI","C") 
TCSetField("QRY","F3_VALIPI","C") 
TCSetField("QRY","F3_BASERET","C") 
TCSetField("QRY","F3_ICMSRET","C")
TCSetField("QRY","F3_DESPESA","C")
TCSetField("QRY","F3_OBSERV","C")
TCSetField("QRY","F3_DIFAL","C")    
TCSetField("QRY","F3_ICMSCOM","C") 
TCSetField("QRY","F3_VFCPDIF","C") 
                                                                       

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

oSection2:Init()

Private nTotalMerc :=0

Private cEstado:=QRY->F3_ESTADO

While QRY->(!Eof())
    
	
	If oReport:Cancel()
		Exit
	EndIf

  	oSection2:Cell("F3_ESTADO"):SetValue(QRY->F3_ESTADO)	

	nTotalMerc:=	QRY->F3_VALCONT-QRY->F3_VALIPI-QRY->F3_DESPESA-QRY->F3_ICMSRET

	oSection2:PrintLine()

	If cEstado<>QRY->F3_ESTADO
		cEstado:=QRY->F3_ESTADO
	Endif		
	
	QRY->(dbSkip())
	
End

oSection2:Finish()

oReport:IncMeter()


Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfigura็ใo das perguntas do relat๓rio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Digitacao De"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Digitacao De"},{""},{""})
U_XPutSx1(cPerg,"02","Digitacao Ate"	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Digitacao Ate"},{""},{""})
U_XPutSx1(cPerg,"03","Estado De"	,"","","mv_ch3","C",2,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Estado de"},{""},{""})  
U_XPutSx1(cPerg,"04","Estado Ate"	,"","","mv_ch4","C",2,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Estado ate"},{""},{""})
//U_XPutSx1(cPerg,"04","Entrega Ate"	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Emissao De"},{""},{""})
//U_XPutSx1(cPerg,"05","Cliente de"	,"","","mv_ch5","C",6,0,1,"G","","SA1COD","","","mv_par05","","","","","","","","","","","","","","","","",{"Cliente De"},{""},{""})
//U_XPutSx1(cPerg,"06","Cliente Ate"	,"","","mv_ch6","C",6,0,1,"G","","SA1COD","","","mv_par06","","","","","","","","","","","","","","","","",{"Cliente De"},{""},{""})


Return

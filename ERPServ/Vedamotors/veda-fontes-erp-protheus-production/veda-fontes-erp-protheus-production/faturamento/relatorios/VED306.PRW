#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED306    ºAutor  ³Willian Wamser Rosa    º Data ³  16/08/19º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED306()
**********************
Local oReport
Local cPerg	:= 'VED306'


fAjusteSx1(cPerg)

if Pergunte(cPerg,.T.)
	oReport:= ReportDef()
	oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
Local oReport

Local oSection1
oReport := TReport():New('VED306',"Relatorio de Lucratividade",,{|oReport| PrintReport(oReport)},"Relatorio de Lucratividade")
oReport:SetLandscape(.T.)
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Lucratividade",{"QRY"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()

	If mv_par01==1

		/*
			01    	POR CLIENTE
			02    	POR PRODUTO
			03    	POR ESTADO
			04    	POR MERCADO
			05    	POR VENDEDOR
			06    	POR GRUPO DE VENDA
		*/

		If Rtrim(mv_par02)=="01" //CLIENTE
			
			TRCell():New(oSection1,"COD_CLIENTE"		        ,"QRY","C. Cliente"	   		,,15,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"FILIAL_CLIENTE"            	,"QRY","Loja"	   		    ,,05,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"NOME_CLI"		            ,"QRY","Cliente"	   		,,60,.F.,/*{|| code-block de impressao }*/)
		ElseIf Rtrim(mv_par02)=="02"//PRODUTO
		
			TRCell():New(oSection1,"D2_COD"		                ,"QRY","Cód. Produto"	  	,,20,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"NOM_PROD"                   ,"QRY","Produto"	  		,,80,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"PRECO_MED"                   ,"QRY","Preço Méd."	  	,,15,.F.,/*{|| code-block de impressao }*/)

		ElseIf Rtrim(mv_par02)=="03"//ESTADO
			
			TRCell():New(oSection1,"A1_EST"		                ,"QRY","Estado"	   			,,7,.F.,/*{|| code-block de impressao }*/)
			
		ElseIf Rtrim(mv_par02)=="04"//MERCADO
		
			TRCell():New(oSection1,"NOM_MERC"		            ,"QRY","Mercado"	  		,,35,.F.,/*{|| code-block de impressao }*/)

		ElseIf Rtrim(mv_par02)=="05"//VENDEDOR
			
			TRCell():New(oSection1,"F2_VEND1"		            ,"QRY","Cód. Vendedor"	   	,,10,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"NOM_VEND"		            ,"QRY","Vendedor"	  	 	,,60,.F.,/*{|| code-block de impressao }*/)

		ElseIf Rtrim(mv_par02)=="06"//GRUPO VENDA
			
			TRCell():New(oSection1,"ZV_GRUPO"		            ,"QRY","Cód. Grupo Venda"	,,15,.F.,/*{|| code-block de impressao }*/)
			TRCell():New(oSection1,"ZV_DESC"		            ,"QRY","Grupo venda"	   	,,41,.F.,/*{|| code-block de impressao }*/)
	
		Else
			Alert("Parametro de Ordem do Relatório INVÁLIDO")
			Return
		Endif

		TRCell():New(oSection1,"D2_QUANT"		            ,"QRY","Qtde."	   			,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"FRETE"		            	,"QRY","V. Frete"	   		,"@E 999,999,999.99",10,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_TOTAL"		            ,"QRY","V. Total"	   		,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"TOT_MAIS_FRETE"        		,"QRY","V. Total+V. Frete"	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"DESPESA"		            ,"QRY","Despesa"	   		,"@E 999,999,999.99",8,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"CUSTO_STD_ATUAL"		    ,"QRY","C. STD Atual"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"LC_STD_ATUAL"		    	,"QRY","L. STD Atual"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"P_L_STD"		        	,"QRY","P. C. SDT"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"CUSTO_MEDIO"		        ,"QRY","C. Médio"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"LC_CT_MEDIO"		    	,"QRY","L. Custo Médio"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"P_L_MEDIO"			        ,"QRY","P. C. Médio"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)

		TRFunction():New(oSection1:Cell("D2_QUANT"),"D2_QUANT","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("FRETE"),"F2_FRETE","SUM",,,					"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("D2_TOTAL"),"D2_TOTAL","SUM",,,					"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("TOT_MAIS_FRETE"),"TTOT_MAIS_FRETE","SUM",,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("DESPESA"),"DESPESA","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("CUSTO_STD_ATUAL"),"CUSTO_STD_ATUAL","SUM",,,	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("LC_STD_ATUAL"),"TLC_STD_ATUAL","SUM",,,		"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("P_L_STD"),"TP_L_STD","ONPRINT",,,				"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("CUSTO_MEDIO"),"CUSTO_MEDIO","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("LC_CT_MEDIO"),"TLC_CT_MEDIO","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("P_L_MEDIO"),"TP_L_C_MEDIO","ONPRINT",,,		"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

		If Rtrim(mv_par02)=="02"//PRODUTO SÓ MOSTRA ESTE TOTALIZADOR DE PREÇO MEDIO QUANDO É PRODUTO, APENAS ELE TEM.
			TRFunction():New(oSection1:Cell("PRECO_MED"),"TPRECO_MED","ONPRINT",,,		"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
			oReport:GetFunction("TPRECO_MED"):SetFormula({|| oReport:GetFunction("D2_TOTAL"):GetValue() / oReport:GetFunction("D2_QUANT"):GetValue()  })
		endIf
		oReport:GetFunction("TP_L_STD"):SetFormula({|| (oReport:GetFunction("TLC_STD_ATUAL"):GetValue() / oReport:GetFunction("TTOT_MAIS_FRETE"):GetValue() ) * 100})
		oReport:GetFunction("TP_L_C_MEDIO"):SetFormula({|| (oReport:GetFunction("TLC_CT_MEDIO"):GetValue() / oReport:GetFunction("TTOT_MAIS_FRETE"):GetValue() ) * 100})

	Else
		TRCell():New(oSection1,"NUM_NOTA_FISCAL"			,"QRY","Nota Fiscal"	   	,,15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_PEDIDO"					,"QRY","Pedido"	   			,,15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"COD_CLIENTE"		        ,"QRY","C. Cliente"	   		,,15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"FILIAL_CLIENTE"            	,"QRY","Loja"	   		    ,,05,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"NOME_CLI"		            ,"QRY","Cliente"	   		,,60,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"GRUPO_CLIENTE"		        ,"QRY","Grupo Cliente"	   	,,20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"F2_VEND1"		            ,"QRY","Cód. Vendedor"	   	,,10,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"NOM_VEND"		            ,"QRY","Vendedor"	  	 	,,60,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"A1_EST"		                ,"QRY","Estado"	   			,,7,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"NOM_MERC"		            ,"QRY","Mercado"	  		,,35,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_COD"		                ,"QRY","Cód. Produto"	  	,,20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"NOM_PROD"                   ,"QRY","Produto"	  		,,80,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"ZV_GRUPO"		            ,"QRY","Cód. Grupo Venda"	,,15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"ZV_DESC"		            ,"QRY","Grupo venda"	   	,,41,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"F2_EMISSAO"		            ,"QRY","Dt. Emissão"	  	,,8,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_QUANT"		            ,"QRY","Qtde."	   			,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"PRECO_VEN"		            ,"QRY","Preço Venda"		,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_TOTAL"		            ,"QRY","V. Total"	   		,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"FRETE"		            	,"QRY","V. Frete"	   		,"@E 999,999,999.99",10,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"TOT_MAIS_FRETE"        		,"QRY","V. Total+V. Frete"	,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"COFINS"		            	,"QRY","Cofins"	   			,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"PIS"		            	,"QRY","Pis"	   			,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"DESPESA"		            ,"QRY","Despesa"	   		,"@E 999,999,999.99",8,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"D2_VALICM"		            ,"QRY","ICMS"	   			,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"COMISSAO"		            ,"QRY","Comissão"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		
		TRCell():New(oSection1,"MKP_ADM"   					,"QRY","Markup ADM"			,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_ADM_P"   				,"QRY","Markup ADM Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_VEN"   					,"QRY","Markup Venda"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_VEN_P"   				,"QRY","Markup Venda Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_TRIB"   				,"QRY","Markup Trib."		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_TRIB_P"   				,"QRY","Markup Trib. Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_BANC"   				,"QRY","Markup Banco"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_BANC_P"   				,"QRY","Markup Banco Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_IRCS"   				,"QRY","Markup IR/CS"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_IRCS_P"   				,"QRY","Markup IR/CS Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_FRETE"   				,"QRY","Markup Frete"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_FRETE_P"   				,"QRY","Markup Frete Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_APOIO"   				,"QRY","Markup Apoio"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_APOIO_P"   				,"QRY","Markup Apoio Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_ICMS"   				,"QRY","Markup ICMS"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_ICMS_P"   				,"QRY","Markup ICMS Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_COMIS"   				,"QRY","Markup Comiss."		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"MKP_COMIS_P"   				,"QRY","Markup Comiss. Perc.","@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)    
		TRCell():New(oSection1,"TOTAL_MKP"   				,"QRY","Tot. Markup"		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"TOT_MKP_Perc"   			,"QRY","Tot. Markup Perc."	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)

		TRCell():New(oSection1,"CUSTO_STD_ATUAL"		    ,"QRY","C. STD Atual"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"LC_STD_ATUAL"		    	,"QRY","L. STD Atual"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"P_L_STD"		        	,"QRY","P. C. SDT"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"CUSTO_MEDIO"		        ,"QRY","C. Médio"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"LC_CT_MEDIO"		    	,"QRY","L. Custo Médio"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"P_L_MEDIO"		       		,"QRY","P. C. Médio"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"LC_SAIDA"		        	,"QRY","L. Saída"	   		,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1,"PERC_C_SAIDA"		        ,"QRY","P. C. Saída"	   	,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)

		TRFunction():New(oSection1:Cell("D2_QUANT"),"D2_QUANT","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("PRECO_VEN"),"TPRECO_VEN","ONPRINT",,,		 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("FRETE"),"F2_FRETE","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("TOT_MAIS_FRETE"),"TTOT_MAIS_FRETE","SUM",,, "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("COFINS"),"D2_VALIMP5","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("PIS"),"D2_VALIMP6","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("DESPESA"),"F2_DESPESA","SUM",,,			 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("D2_VALICM"),"D2_VALICM","SUM",,,			 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("D2_TOTAL"),"D2_TOTAL","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("COMISSAO"),"COMISSAO","SUM",,,				 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("CUSTO_STD_ATUAL"),"CUSTO_STD_ATUAL","SUM",,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("CUSTO_MEDIO"),"CUSTO_MEDIO","SUM",,,		 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("P_L_STD"),"TP_L_STD","ONPRINT",,,			 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("P_L_MEDIO"),"TP_L_C_MEDIO","ONPRINT",,,	 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		TRFunction():New(oSection1:Cell("LC_STD_ATUAL"),"TLC_STD_ATUAL","SUM",,,	 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("LC_CT_MEDIO"),"TLC_CT_MEDIO","SUM",,,		 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("LC_SAIDA"),"TLC_SAIDA","SUM",,,			 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		TRFunction():New(oSection1:Cell("PERC_C_SAIDA"),"TP_L_SAIDA","ONPRINT",,,	 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
		
		oReport:GetFunction("TPRECO_VEN"):SetFormula({|| oReport:GetFunction("D2_TOTAL"):GetValue() / oReport:GetFunction("D2_QUANT"):GetValue()  })

		oReport:GetFunction("TP_L_STD"):SetFormula({|| (oReport:GetFunction("TLC_STD_ATUAL"):GetValue() / oReport:GetFunction("TTOT_MAIS_FRETE"):GetValue() ) * 100})
		oReport:GetFunction("TP_L_C_MEDIO"):SetFormula({|| (oReport:GetFunction("TLC_CT_MEDIO"):GetValue() / oReport:GetFunction("TTOT_MAIS_FRETE"):GetValue() ) * 100})
		oReport:GetFunction("TP_L_SAIDA"):SetFormula({|| (oReport:GetFunction("TLC_SAIDA"):GetValue() / oReport:GetFunction("TTOT_MAIS_FRETE"):GetValue() ) * 100})

		oSection1:SetTotalInLine(.F.)
	EndIf
Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local cQuery:= ""

	If mv_par01==1
		/*
				01    	POR CLIENTE
				02    	POR PRODUTO
				03    	POR ESTADO
				04    	POR MERCADO
				05    	POR VENDEDOR
				06    	POR GRUPO DE VENDA
		*/
		
		cQuery += "SELECT "
		If Rtrim(mv_par02)=="01" //CLIENTE
			cQuery += "	         COD_CLIENTE, "
			cQuery += "			 FILIAL_CLIENTE, "
			cQuery += "			 NOME_CLI, "	
		ElseIf Rtrim(mv_par02)=="02"//PRODUTO
			cQuery += "			 D2_COD, "
			cQuery += "			 NOM_PROD," 
			cQuery += "			 SUM(D2_TOTAL)/SUM(D2_QUANT) PRECO_MED, "
		ElseIf Rtrim(mv_par02)=="03"//ESTADO
			cQuery += "			 VIEW_TABLEAU2.A1_EST, "
		ElseIf Rtrim(mv_par02)=="04"//MERCADO
			cQuery += "			 NOM_MERC, "
		ElseIf Rtrim(mv_par02)=="05"//VENDEDOR
			cQuery += "			 F2_VEND1, "
			cQuery += "			 NOM_VEND, "
		ElseIf Rtrim(mv_par02)=="06"//GRUPO VENDA
			cQuery += "			 ZV_GRUPO, "
			cQuery += "          ZV_DESC, "
		Endif
		cQuery += "			 SUM(D2_QUANT)D2_QUANT, "
		cQuery += "			 SUM(FRETE)FRETE, "
		cQuery += "			 SUM(D2_TOTAL)D2_TOTAL, "
		cQuery += "			 SUM(D2_TOTAL+FRETE) TOT_MAIS_FRETE, "
		cQuery += "			 SUM(DESPESA)DESPESA, "
		cQuery += "			 SUM(CUSTO_STD_ATUAL)CUSTO_STD_ATUAL, " 
		cQuery += "			 SUM(CUSTO_MEDIO)CUSTO_MEDIO, "
		cQuery += "			 SUM(LC_STD_ATUAL)LC_STD_ATUAL, "
		cQuery += "			 SUM(LC_STD_ATUAL)/(SUM(D2_TOTAL)+SUM(FRETE))*100 P_L_STD,"
		cQuery += "			 SUM(LC_CT_MEDIO)LC_CT_MEDIO,"
		cQuery += "			 SUM(LC_CT_MEDIO)/(SUM(D2_TOTAL)+SUM(FRETE))*100 P_L_MEDIO"
	Else

		cQuery := ""
		cQuery += "SELECT "
		cQuery += "			 VIEW_TABLEAU2.A1_EST, "
		cQuery += "			 NUM_NOTA_FISCAL, "
		cQuery += "			 F2_EMISSAO, "
		cQuery += "			 F2_VEND1, "
		cQuery += "			 NOM_VEND, "
		cQuery += "			 NOME_CLI, "
		cQuery += "			 D2_COD, "
		cQuery += "			 NOM_PROD," 
		cQuery += "			 ZV_GRUPO, "
		cQuery += "          ZV_DESC, "
		cQuery += "			 MERCADO, "
		cQuery += "			 NOM_MERC, "
		cQuery += "			 D2_QUANT, "
		cQuery += "			 D2_TOTAL, "
		cQuery += "			 D2_TOTAL/D2_QUANT PRECO_VEN, "
		cQuery += "			 D2_TOTAL+FRETE TOT_MAIS_FRETE, "
		cQuery += "			 D2_PEDIDO," 
		cQuery += "			 CUSTO_STD_ATUAL," 
		cQuery += "			 CUSTO_MEDIO,"
		cQuery += "			 D2_VALICM, "
		cQuery += "			 F2_FRETE, "
		cQuery += "			 CUSTO_SAIDA, "
		cQuery += "			 D2_GRTRIB, "
		cQuery += "			 COFINS, "
		cQuery += "			 PIS, "
		cQuery += "			 FRETE," 
		cQuery += "			 DESPESA, "
		cQuery += "			 COMISSAO, "
		cQuery += "			 MKP_ADM, "
		cQuery += "			 MKP_ADM_P,"
		cQuery += "		 	 MKP_VEN, "
		cQuery += "          MKP_VEN_P,"
		cQuery += "			 MKP_TRIB, "
		cQuery += "			 MKP_TRIB_P,"
		cQuery += "			 MKP_BANC, "
		cQuery += "			 MKP_BANC_P,"
		cQuery += "			 MKP_IRCS,"
		cQuery += "			 MKP_IRCS_P,"
		cQuery += "			 MKP_FRETE, "
		cQuery += "          MKP_FRETE_P, "
		cQuery += "			 MKP_APOIO, "
		cQuery += "			 MKP_APOIO_P,"
		cQuery += "			 MKP_ICMS, "
		cQuery += "			 MKP_ICMS_P, "
		cQuery += "			 MKP_COMIS, "
		cQuery += "			 MKP_COMIS_P, "
		cQuery += "			 D2_PICM, "
		cQuery += "          TOTAL_MKP, "
		cQuery += "          TOT_MKP_PERC,"
		cQuery += "			 LC_STD_ATUAL,"
		cQuery += "			 LC_STD_ATUAL/(D2_TOTAL+FRETE)*100 P_L_STD,"
		cQuery += "			 LC_CT_MEDIO,"
		cQuery += "			 LC_CT_MEDIO/(D2_TOTAL+FRETE)*100 P_L_MEDIO,"
		cQuery += "			 LC_SAIDA,"
		cQuery += "			 PERC_C_SAIDA,"
		cQuery += "			 GRUPO_CLIENTE,"
		cQuery += "	         COD_CLIENTE,"
		cQuery += "			 FILIAL_CLIENTE "
		
	EndIf
		cQuery += "FROM"
		cQuery += "		     V_BI_FATURAMENTO_GERAL_TABLEAU2_TESTEW VIEW_TABLEAU2"

		cQuery+="  	INNER JOIN		"+RetSqlTab("SA1")+" ON "+RetSqlFil("SA1")+"AND A1_COD = COD_CLIENTE AND A1_LOJA = FILIAL_CLIENTE"
		cQuery+="  	INNER JOIN 		"+RetSqlTab("SX5")+" ON "+RetSqlFil("SX5")+" AND X5_TABELA='ZY' AND X5_DESCSPA=A1_CTAREC AND X5_CHAVE BETWEEN '"+mv_par19+"' AND '"+mv_par20+"' AND "+RetSqlDel("SX5")
		
		cQuery += "WHERE "

		cQuery += "			 F2_EMISSAO BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"

		cQuery += "			 AND"
		cQuery += "	         COD_CLIENTE BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"

		cQuery += "			 AND"
		cQuery += "			 NUM_NOTA_FISCAL BETWEEN '"+mv_par07+"' AND '"+mv_par08+"'"

		cQuery += "	         AND"
		cQuery += "	         FILIAL_CLIENTE BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'"

		cQuery += "	         AND"
		cQuery += "	          D2_COD BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'"

		cQuery += "	         AND"
		cQuery += "	          F2_VEND1 BETWEEN '"+mv_par13+"' AND '"+mv_par14+"'"
		
		cQuery += "	         AND"
		cQuery += "	          VIEW_TABLEAU2.A1_EST BETWEEN '"+mv_par15+"' AND '"+mv_par16+"'"

		cQuery += "	         AND"
		cQuery += "	          ZV_GRUPO BETWEEN '"+mv_par17+"' AND '"+mv_par18+"'"
		 
		/*cQuery += "	         AND"
		cQuery += "	          MERCADO BETWEEN '"+mv_par19+"' AND '"+mv_par20+"'"*/
		/*
				01    	POR CLIENTE
				02    	POR PRODUTO
				03    	POR ESTADO
				04    	POR MERCADO
				05    	POR VENDEDOR
				06    	POR GRUPO DE VENDA
		*/
		If mv_par01==1
		
			If Rtrim(mv_par02)=="01"
				cQuery+=" GROUP BY COD_CLIENTE, FILIAL_CLIENTE, NOME_CLI "
			ElseIf Rtrim(mv_par02)=="02"
				cQuery+=" GROUP BY  D2_COD, NOM_PROD "
			ElseIf Rtrim(mv_par02)=="03"
				cQuery+=" GROUP BY  VIEW_TABLEAU2.A1_EST "
			ElseIf Rtrim(mv_par02)=="04"
				cQuery+=" GROUP BY   NOM_MERC "
			ElseIf Rtrim(mv_par02)=="05"
				cQuery+=" GROUP BY F2_VEND1,  NOM_VEND "
			ElseIf Rtrim(mv_par02)=="06"
				cQuery+=" GROUP BY ZV_GRUPO,ZV_DESC "
			Endif
		
		Endif
		
		If Rtrim(mv_par02)=="01"
			cQuery+=" ORDER BY COD_CLIENTE, FILIAL_CLIENTE, NOME_CLI "
		ElseIf Rtrim(mv_par02)=="02"
			cQuery+=" ORDER BY  D2_COD, NOM_PROD "
		ElseIf Rtrim(mv_par02)=="03"
			cQuery+=" ORDER BY  VIEW_TABLEAU2.A1_EST "
		ElseIf Rtrim(mv_par02)=="04"
			cQuery+=" ORDER BY   NOM_MERC "
		ElseIf Rtrim(mv_par02)=="05"
			cQuery+=" ORDER BY F2_VEND1,  NOM_VEND "
		ElseIf Rtrim(mv_par02)=="06"
			cQuery+=" ORDER BY ZV_GRUPO "
		Endif

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
		
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	If mv_par01==1
		/*
				01    	POR CLIENTE
				02    	POR PRODUTO
				03    	POR ESTADO
				04    	POR MERCADO
				05    	POR VENDEDOR
				06    	POR GRUPO DE VENDA
		*/
		If Rtrim(mv_par02)=="01" //CLIENTE
				TCSetField("QRY","COD_CLIENTE"	   ,"C")
				TCSetField("QRY","FILIAL_CLIENTE"  ,"C")
				TCSetField("QRY","NOME_CLI"		   ,"C")
			ElseIf Rtrim(mv_par02)=="02"//PRODUTO
				TCSetField("QRY","D2_COD"		   ,"C")    
				TCSetField("QRY","NOM_PROD"        ,"C")   
				TCSetField("QRY","PRECO_MED"       ,"C")   
			ElseIf Rtrim(mv_par02)=="03"//ESTADO
				TCSetField("QRY","A1_EST"		   ,"C")      
			ElseIf Rtrim(mv_par02)=="04"//MERCADO
				TCSetField("QRY","NOM_MERC"		   ,"C")   
			ElseIf Rtrim(mv_par02)=="05"//VENDEDOR
				TCSetField("QRY","F2_VEND1"		   ,"C")  
				TCSetField("QRY","NOM_VEND"		   ,"C")   
			ElseIf Rtrim(mv_par02)=="06"//GRUPO VENDA
				TCSetField("QRY","ZV_GRUPO"		   ,"C")
				TCSetField("QRY","ZV_DESC"		   ,"C")
			Endif
		TCSetField("QRY","D2_QUANT"		   ,"C")
		TCSetField("QRY","FRETE"		   ,"C")
		TCSetField("QRY","D2_TOTAL"	  	   ,"C")  
		TCSetField("QRY","TOT_MAIS_FRETE"  ,"C")  
		TCSetField("QRY","DESPESA"		   ,"C")
		TCSetField("QRY","CUSTO_STD_ATUAL" ,"C")
		TCSetField("QRY","LC_STD_ATUAL"	   ,"C")
		TCSetField("QRY","P_L_STD"		   ,"C")
		TCSetField("QRY","CUSTO_MEDIO"	   ,"C")  
		TCSetField("QRY","LC_CT_MEDIO"     ,"C")
		TCSetField("QRY","P_L_MEDIO"	   ,"C")
	Else

		TCSetField("QRY","NUM_NOTA_FISCAL" ,"C")
		TCSetField("QRY","COD_CLIENTE"	   ,"C")
		TCSetField("QRY","FILIAL_CLIENTE"  ,"C")
		TCSetField("QRY","NOME_CLI"		   ,"C")
		TCSetField("QRY","GRUPO_CLIENTE"   ,"C")
		TCSetField("QRY","F2_VEND1"		   ,"C")  
		TCSetField("QRY","NOM_VEND"		   ,"C")   
		TCSetField("QRY","A1_EST"		   ,"C")      
		TCSetField("QRY","NOM_MERC"		   ,"C")   
		TCSetField("QRY","D2_COD"		   ,"C")    
		TCSetField("QRY","NOM_PROD"        ,"C")   
		TCSetField("QRY","ZV_GRUPO"		   ,"C")
		TCSetField("QRY","ZV_DESC"		   ,"C")
		TCSetField("QRY","F2_EMISSAO"	   ,"D")
		
		TCSetField("QRY","D2_QUANT"		   ,"C")
		TCSetField("QRY","PRECO_VEN"       ,"C")   
		TCSetField("QRY","D2_TOTAL"	  	   ,"C")  
		TCSetField("QRY","FRETE"		   ,"C")
		TCSetField("QRY","TOT_MAIS_FRETE"  ,"C")  
		
		TCSetField("QRY","COFINS"		   ,"C")
		TCSetField("QRY","PIS"		       ,"C")
		TCSetField("QRY","DESPESA"		   ,"C")
		TCSetField("QRY","D2_VALICM"	   ,"C")
		
		TCSetField("QRY","COMISSAO"		   ,"C")
		
		TCSetField("QRY","MKP_ADM"   	   ,"C")
		TCSetField("QRY","MKP_ADM_P"       ,"C")
		TCSetField("QRY","MKP_VEN"     	   ,"C")
		TCSetField("QRY","MKP_VEN_P"       ,"C")
		TCSetField("QRY","MKP_TRIB"        ,"C")
		TCSetField("QRY","MKP_TRIB_P"      ,"C")
		TCSetField("QRY","MKP_BANC"        ,"C")
		TCSetField("QRY","MKP_BANC_P"      ,"C")
		TCSetField("QRY","MKP_IRCS"        ,"C")
		TCSetField("QRY","MKP_IRCS_P"      ,"C")
		TCSetField("QRY","MKP_FRETE"       ,"C")
		TCSetField("QRY","MKP_FRETE_P"     ,"C")
		TCSetField("QRY","MKP_APOIO"       ,"C")
		TCSetField("QRY","MKP_APOIO_P"     ,"C")
		TCSetField("QRY","MKP_ICMS"        ,"C")
		TCSetField("QRY","MKP_ICMS_P"      ,"C")
		TCSetField("QRY","MKP_COMIS"   	   ,"C")
		TCSetField("QRY","MKP_COMIS_P"     ,"C")

		TCSetField("QRY","TOTAL_MKP"	   ,"C")
		TCSetField("QRY","TOT_MKP_Perc"    ,"C")

		TCSetField("QRY","CUSTO_STD_ATUAL" ,"C")
		TCSetField("QRY","LC_STD_ATUAL"	   ,"C")
		TCSetField("QRY","PERC_C_STD"	   ,"C")

		TCSetField("QRY","CUSTO_MEDIO"	   ,"C")   
		TCSetField("QRY","LC_CT_MEDIO"     ,"C")
		TCSetField("QRY","PERC_C_MEDIO"	   ,"C")
		
		TCSetField("QRY","LC_SAIDA"		   ,"C")
		TCSetField("QRY","PERC_C_SAIDA"	   ,"C")

	EndIf	
			
		cQuebra := ''

		oReport:SetMeter(RecCount())

		cQuebra := ""
		DbSelectArea("QRY")

		oSection1:Init()

		While QRY->(!Eof())
					
			If oReport:Cancel()
				Exit
			ENDIF
			oSection1:PrintLine()

			QRY->(dbSkip())
			
		End

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Layout"				,"","","mv_ch1","N",01,0,1,"C","","","","","mv_par01","Sintetico","","","","Analitico","","","","","","","","","","","",{"Formato do relatorio"},{""},{""})//VALORES 1 SENT 2 ANA
	U_XPutSx1(cPerg,"02","Ordem do Relatorio"	,"","","mv_ch2","C",06,0,1,"G","","ZW","","","mv_par02","","","","","","","","","","","","","","","","",{"Ordem do relatorio"},{""},{""})

	U_XPutSx1(cPerg,"03","Data Inicial"	 	 	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Data Final"  		    ,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	U_XPutSx1(cPerg,"05","Cliente De"	 	 	,"","","mv_ch5","C",10,0,1,"G","","","","SA1","mv_par05","","","","","","","","","","","","","","","","",{"Cliente De"},{""},{""})
	U_XPutSx1(cPerg,"06","Cliente Até"  		,"","","mv_ch6","C",10,0,1,"G","","","","SA1","mv_par06","","","","","","","","","","","","","","","","",{"Cliente Até"},{""},{""})
    U_XPutSx1(cPerg,"07","Nota De"	 	 	    ,"","","mv_ch7","C",10,0,1,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",{"Nota De"},{""},{""})
	U_XPutSx1(cPerg,"08","Nota Até"  		    ,"","","mv_ch8","C",10,0,1,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",{"Nota De"},{""},{""})
    U_XPutSx1(cPerg,"09","Loja De"	 	 	    ,"","","mv_ch9","C",3,0,1,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",{"Loja De"},{""},{""})
	U_XPutSx1(cPerg,"10","Loja Até"  		    ,"","","mv_ch10","C",3,0,1,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",{"Loja Até"},{""},{""})
	
	U_XPutSx1(cPerg,"11","Produto de"			,"","","mv_ch11","C",30,0,1,"G","","SB1","","","mv_par11","","","","","","","","","","","","","","","","",{"Informe o Código Inicial do Produto"},{""},{""})
	U_XPutSx1(cPerg,"12","Produto Ate"			,"","","mv_ch12","C",30,0,1,"G","","SB1","","","mv_par12","","","","","","","","","","","","","","","","",{"Informe o Código Final do Produto"},{""},{""})
	U_XPutSx1(cPerg,"13","Vendedor de"			,"","","mv_ch13","C",6,0,1,"G","","SA3","","","mv_par13","","","","","","","","","","","","","","","","",{"Informe o Código Inicial do Vendedor"},{""},{""})
	U_XPutSx1(cPerg,"14","Vendedor Ate"			,"","","mv_ch14","C",6,0,1,"G","","SA3","","","mv_par14","","","","","","","","","","","","","","","","",{"Informe o Código Final do Vendedor"},{""},{""})
	U_XPutSx1(cPerg,"15","Estado De"			,"","","mv_ch15","C",02,0,1,"G","","12","","","mv_par15","","","","","","","","","","","","","","","","",{"Informe o Estado Inicial "},{""},{""})
	U_XPutSx1(cPerg,"16","Estado Ate"			,"","","mv_ch16","C",02,0,1,"G","","12","","","mv_par16","","","","","","","","","","","","","","","","",{"Informe o Estado Final"},{""},{""})
	U_XPutSx1(cPerg,"17","Grupo de Venda De"	,"","","mv_ch17","C",06,0,1,"G","","SZV","","","mv_par17","","","","","","","","","","","","","","","","",{"Informe o Estado Inicial "},{""},{""})
	U_XPutSx1(cPerg,"18","Grupo de Venda Ate"	,"","","mv_ch18","C",06,0,1,"G","","SZV","","","mv_par18","","","","","","","","","","","","","","","","",{"Informe o Estado Final"},{""},{""})
	U_XPutSx1(cPerg,"19","Mercado de Venda De"	,"","","mv_ch19","C",30,0,1,"G","","ZY","","","mv_par19","","","","","","","","","","","","","","","","",{"Informe o Mercado Inicial "},{""},{""})
	U_XPutSx1(cPerg,"20","Mercado de Venda Ate	","","","mv_ch20","C",30,0,1,"G","","ZY","","","mv_par20","","","","","","","","","","","","","","","","",{"Informe o Mercado Final"},{""},{""})
Return
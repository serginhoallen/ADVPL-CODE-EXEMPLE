#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED308    ºAutor  ³Willian Wamser Rosa    º Data ³  02/10/19º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED308()
**********************
    Local oReport
    Local cPerg	:= 'VED308'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED308',"Relatório de custos/importação Narwal",,{|oReport| PrintReport(oReport)},"Relatório de custos/importação Narwal")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Custos/Importacao Narwal",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeçalho
	
	TRCell():New(oSection1,"NUMERO"	            ,,"Núm. Processo"   	            ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NM_NOT_ENT"		    ,,"Núm. NF-e"		                ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DATAREGDI"		    ,,"Data Reg. D.I."	                ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_FORN"		    ,,"Cód. Fornecedor"	                ,,18,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOME_FORN"		    ,,"Nome Fornecedor"	                ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CIDADE_ORI"		    ,,"Cidade Origem"	   	            ,,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MOEDA"		        ,,"Moeda"	   	                    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXAMOEDA"		    ,,"Taxa Moeda"	  	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXADI"		        ,,"Taxa DI"	                        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"COD_PROD"		    ,,"Cód. Produto"	   	            ,,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESCPROD"		    ,,"Desc. Produto"	   	            ,,75,.F.,/*{|| code-block de impressao }*/)
    
    TRCell():New(oSection1,"QTDE"		        ,,"Qtde."	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLME"		        ,,"Valor FOB"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SEGURO"		        ,,"Seguro"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FRETE"		        ,,"Frete"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALORCIF"		    ,,"Valor CIF"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXAII"		        ,,"% II"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALORII"		    ,,"Valor II"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXAIPI"		    ,,"% IPI"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALORIPI"		    ,,"Valor IPI"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXAPIS"		    ,,"% PIS"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLPIS"		        ,,"Valor PIS"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXACOFINS"		    ,,"% COFINS"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLCOFINS"		    ,,"Valor COFINS"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESP_ADUAN"		    ,,"Desp. Aduaneiras"	            ,"@E 999,999,999.99",17,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLBASEICMS"		    ,,"Base ICMS"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TAXAICMS"		    ,,"% ICMS"	   	                    ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"IPIBASEICMS"		,,"IPI BASE ICMS"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLCTMEDMOEDA"		,,"Valor C. Méd. Moeda"             ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLANTICUMPING"		,,"Antidumping"	   	                ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLACRESCIMOS"		,,"THC"	   	                        ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLDESPCTPROD"		,,"Desp. Custo Prod."	            ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CTUNSEMIMP"	    	,,"Custo Un. (S/ Imp.)"             ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CTUN_COM_IMP"		,,"Custo Un. (C/ Imp. + Despesas)"  ,"@E 999,999,999.99",30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLDESP"		        ,,"Valor Despesa"	   	            ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESP_TOTAL"		    ,,"Desp. Total (CIF+II+Desp)"       ,"@E 999,999,999.99",30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VLTOTENTD"		    ,,"Total da NF"                     ,"@E 999,999,999.99",30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FAT_IMPORTACAO"		,,"%Fat. Importação"	            ,"@E 999,999,999.99",20,.F.,/*{|| code-block de impressao }*/)

    //oBreak := TRBreak():New(oSection1, {|| QRY->NUMERO } , {|| "S U B - T O T A L --->" },.F. )

    
    TRFunction():New(oSection1:Cell("QTDE"),"QTDE","SUM",,,				            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLME"),"VLME","SUM",,,		                    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("SEGURO"),"SEGURO","SUM",,,			            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("FRETE"),"FRETE","SUM",,,			            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VALORCIF"),"VALORCIF","SUM",,,                 "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VALORII"),"VALORII","SUM",,,		            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("VALORIPI"),"VALORIPI","SUM",,,		            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("VLPIS"),"VLPIS","SUM",,,			            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLCOFINS"),"VLCOFINS","SUM",,,		            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("DESP_ADUAN"),"DESP_ADUAN","SUM",,,	            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLBASEICMS"),"VLBASEICMS","SUM",,,	            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLCTMEDMOEDA"),"VLCTMEDMOEDA","SUM",,,         "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLANTICUMPING"),"VLANTICUMPING","SUM",,,       "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLACRESCIMOS"),"VLACRESCIMOS","SUM",,,	        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLDESPCTPROD"),"VLDESPCTPROD","SUM",,,	        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("CTUNSEMIMP"),"CTUNSEMIMP","SUM",,,		        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("CTUN_COM_IMP"),"CTUN_COM_IMP","SUM",,,	        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLDESP"),"VLDESP","SUM",,,	                    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("DESP_TOTAL"),"DESP_TOTAL","SUM",,,		        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VLTOTENTD"),"VLTOTENTD","SUM",,,		        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("FAT_IMPORTACAO"),"TFAT_IMPORTACAO","ONPRINT",,,"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oReport:GetFunction("TFAT_IMPORTACAO"):SetFormula({|| (oReport:GetFunction("VALORCIF"):GetValue()+oReport:GetFunction("VALORII"):GetValue()+oReport:GetFunction("VLDESP"):GetValue())/oReport:GetFunction("VALORCIF"):GetValue()})
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
    Local dDataDi:=""
    Local cMoeda:=""
    //consulta SQL
    
    /*if mv_par10 = 1 //Real
        cMoeda:= 1
        elseif mv_par10 = 2 //Dolar
            cMoeda:= 2
        elseif mv_par10 = 3 //Euro
            cMoeda:= 5
        elseif mv_par10 = 4 //China Yuan
            cMoeda:= 6
        elseif mv_par10 = 5 //Franco Suico
            cMoeda:= 7
        elseif mv_par10 = 6 //Iene
            cMoeda:= 8
    endIf*/

    cQuery += " SELECT "
    cQuery += "    COD_PROD, "
    cQuery += "    NUMERO, "
    cQuery += "    DATAREGDI, "
    cQuery += "    CIDADE_ORI, "
    cQuery += "    TAXADI, "
    cQuery += "    TAXAMOEDA, "
    cQuery += "    NM_NOT_ENT, "
    cQuery += "    COD_FORN, "
    cQuery += "    NOME_FORN, "
    cQuery += "    MOEDA, "
    cQuery += "    DESCPROD, "
    cQuery += "    QTDE, "
    cQuery += "    VLME, "
    cQuery += "    SEGURO, "
    cQuery += "    FRETE, "
    cQuery += "    VALORCIF, "
    cQuery += "    TAXAII, "
    cQuery += "    VALORII, "
    cQuery += "    TAXAIPI, "
    cQuery += "    VALORIPI, "
    cQuery += "    IPIBASEICMS, "
    cQuery += "    TAXAPIS, "
    cQuery += "    VLPIS, "
    cQuery += "    TAXACOFINS, "
    cQuery += "    VLCOFINS, "
    cQuery += "    DESP_ADUAN, "
    cQuery += "    VLBASEICMS, "
    cQuery += "    TAXAICMS, "
    cQuery += "    VLCTMEDMOEDA, "
    cQuery += "    VLANTICUMPING, "
    cQuery += "    VLACRESCIMOS, "
    cQuery += "    VLDESPCTPROD, "
    cQuery += "    CTUNSEMIMP, "
    cQuery += "    CTUN_COM_IMP, "
    cQuery += "    VLDESP,"
    cQuery += "    DESP_TOTAL, "
    cQuery += "    FAT_IMPORTACAO, "
    cQuery += "    VLTOTENTD "
    
    If(FWCodEmp()=='01')
        cQuery += " FROM NW_ITENS_PROCESSO "
    ElseIf(FWCodEmp()=='02')
        cQuery += " FROM NW_ITENS_PROCESSO_SPORTECH "
    EndIf

    cQuery += "WHERE "
    cQuery += "    NM_NOT_ENT IS NOT NULL "
    cQuery += "    AND NUMERO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery += "    AND  DATAREGDI BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
    cQuery += "    AND  COD_FORN BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery += "    AND  COD_PROD BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
    
    //cQuery += "    AND CHAVEMOEDA ='"+cValToChar(cMoeda)+"'"
    cQuery += "    AND CHAVEMOEDA ='"+cValToChar(mv_par10)+"'"

    IF mv_par09 = 1
        cQuery += " AND B1_TIPO<>'AM' "
    ENDIF

    cQuery += "ORDER BY  "
    cQuery += "    NUMERO,ORDEM "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
	//coloca os registros na tela
		
		If oReport:Cancel()
			Exit
		ENDIF
		
        dDataDi:= substr(cValToChar(QRY->DATAREGDI),1,10)

        oSection1:CELL("NUMERO"):SetBlock({|| QRY->NUMERO })
        oSection1:CELL("NM_NOT_ENT"):SetBlock({|| QRY->NM_NOT_ENT })
        oSection1:CELL("DATAREGDI"):SetBlock({|| dDataDi /*substr(dDataDi,9,2)+"/"+substr(dDataDi,6,2)+"/"+substr(dDataDi,1,4)*/ }) //2018-10-10
        oSection1:CELL("COD_FORN"):SetBlock({|| QRY->COD_FORN })
        oSection1:CELL("NOME_FORN"):SetBlock({|| QRY->NOME_FORN })
        oSection1:CELL("CIDADE_ORI"):SetBlock({|| QRY->CIDADE_ORI })
        oSection1:CELL("MOEDA"):SetBlock({|| QRY->MOEDA })
        oSection1:CELL("TAXAMOEDA" ):SetBlock({|| QRY->TAXAMOEDA })
        oSection1:CELL("TAXADI"):SetBlock({|| QRY->TAXADI })
        oSection1:CELL("COD_PROD"):SetBlock({|| QRY->COD_PROD })
        oSection1:CELL("DESCPROD"):SetBlock({|| cValToChar(QRY->DESCPROD) })
        oSection1:CELL("QTDE"):SetBlock({|| QRY->QTDE })
        oSection1:CELL("VLME"):SetBlock({|| QRY->VLME })
        oSection1:CELL("SEGURO"):SetBlock({|| QRY->SEGURO })
        oSection1:CELL("FRETE"):SetBlock({|| QRY->FRETE })
        oSection1:CELL("VALORCIF"):SetBlock({|| QRY->VALORCIF })
        oSection1:CELL("TAXAII"):SetBlock({|| QRY->TAXAII })
        oSection1:CELL("VALORII"):SetBlock({|| QRY->VALORII })
        oSection1:CELL("TAXAIPI"):SetBlock({|| QRY->TAXAIPI })
        oSection1:CELL("VALORIPI"):SetBlock({|| QRY->VALORIPI })
        oSection1:CELL("TAXAPIS"):SetBlock({|| QRY->TAXAPIS })
        oSection1:CELL("VLPIS"):SetBlock({|| QRY->VLPIS })
        oSection1:CELL("TAXACOFINS"):SetBlock({|| QRY->TAXACOFINS })
        oSection1:CELL("VLCOFINS"):SetBlock({|| QRY->VLCOFINS })
        oSection1:CELL("DESP_ADUAN"):SetBlock({|| QRY->DESP_ADUAN })
        oSection1:CELL("VLBASEICMS"):SetBlock({|| QRY->VLBASEICMS })
        oSection1:CELL("TAXAICMS"):SetBlock({|| QRY->TAXAICMS })
        oSection1:CELL("IPIBASEICMS"):SetBlock({|| QRY->IPIBASEICMS })
        oSection1:CELL("VLCTMEDMOEDA"):SetBlock({|| QRY->VLCTMEDMOEDA})
        oSection1:CELL("VLANTICUMPING"):SetBlock({|| QRY->VLANTICUMPING })
        oSection1:CELL("VLACRESCIMOS"):SetBlock({|| QRY->VLACRESCIMOS })
        oSection1:CELL("VLDESPCTPROD"):SetBlock({|| QRY->VLDESPCTPROD })
        oSection1:CELL("CTUNSEMIMP"):SetBlock({|| QRY->CTUNSEMIMP })
        oSection1:CELL("CTUN_COM_IMP"):SetBlock({|| QRY->CTUN_COM_IMP })
        oSection1:CELL("VLDESP"):SetBlock({|| QRY->VLDESP })
        oSection1:CELL("DESP_TOTAL"):SetBlock({|| QRY->DESP_TOTAL })
        oSection1:CELL("VLTOTENTD"):SetBlock({|| QRY->VLTOTENTD })
        oSection1:CELL("FAT_IMPORTACAO"):SetBlock({|| QRY->FAT_IMPORTACAO })    
    
        oSection1:PrintLine()
    	QRY->(dbSkip())
		
	End
    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Processo de"	 	 	 ,"","","mv_ch1","C",15,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Número do processo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Processo até"	 	 	 ,"","","mv_ch2","C",15,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Número do processo Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Data Emissão Inicial"	 ,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Emissão Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Data Emissão Final"	 ,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Emissão Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Fornecedor de"	 	 ,"","","mv_ch5","C",15,0,1,"G","","SA2","","","mv_par05","","","","","","","","","","","","","","","","",{"Fornecedor Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Fornecedor até"	 	 ,"","","mv_ch6","C",15,0,1,"G","","SA2","","","mv_par06","","","","","","","","","","","","","","","","",{"Fornecedor Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Produto de"	 	 	 ,"","","mv_ch7","C",15,0,1,"G","","SB1","","","mv_par07","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
    U_XPutSx1(cPerg,"08","Produto até"	 	 	 ,"","","mv_ch8","C",15,0,1,"G","","SB1","","","mv_par08","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
    U_xPutSx1(cPerg,"09","Descontar Amostra"	 ,"","","mv_ch9","N",1,0,1,"C","","","","","mv_par09","Sim","","","","Não","","","","","","","","","","","",{"Sim"},{"Não"})
    //U_xPutSx1(cPerg,"10","Moeda"	             ,"","","mv_ch10","N",1,0,1,"C","","","","","mv_par10","Real","","","","Dolar","","","Euro","","","China Yuan","","","Franco Suico","","",{""},{""},{""})
	U_xPutSx1(cPerg,"10","Moeda"	             ,"","","mv_ch10","C",1,0,1,"G","","Z4","","","mv_par10","","","","","","","","","","","","","","","","",{""},{""},{""})	

Return

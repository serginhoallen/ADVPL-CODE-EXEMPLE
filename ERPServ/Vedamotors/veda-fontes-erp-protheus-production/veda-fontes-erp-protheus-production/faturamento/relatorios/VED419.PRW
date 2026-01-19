#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED419    บAutor  ณWillian Wamser Rosa    บ Data ณ  21/06/21 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณrelat๓rio de catแlogo de produtos.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED419()
	**********************
	Local oReport
	Local cPerg	:= 'VED419'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED419',"Catแlogo de Produtos",,{|oReport| PrintReport(oReport)},"Catแlogo de Produtos")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Catแlogo de Produtos",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"PRODUTO"		    ,"QRY","Produto"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B5_EXIBCAT"		    ,"QRY","Exib. Catแlogo"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"desc_familia"	,   "QRY","Desc. Familia"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"desc_agrupador",    "QRY","Desc. Agrupador"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"desc_grupo_venda",  "QRY","Desc. Grupo Venda"	   	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_SITE"	        ,"QRY","Desc. Site"	     ,/*"@E 999,999.99"*/,70,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DESC_EXTRA"	        ,"QRY","Desc. Extra"	 ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"EXPORTACAO"	        ,"QRY","Exporta็ใo"	   	 ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FABRICANTE"	        ,"QRY","Fabricante"	   	 ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_FABRICANTE"	,"QRY","Desc. Fabric."   ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MODELO"	            ,"QRY","Modelo"          ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_MODELO"	    ,"QRY","Desc. Modelo"    ,/*"@E 999,999.99"*/,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CILINDRADA"	        ,"QRY","Cilindrada"      ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DES_SITE_GRUPO"	    ,"QRY","Desc Site Grupo" ,/*"@E 999,999.99"*/,100,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FAMILIA"	        ,"QRY","Famํlia."        ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SEG_MODELO"	        ,"QRY","Seg. Modelo"    ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SEG_PRODUTO"	    ,"QRY","Seg. Catalogo"    ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"GRUPO_VENDA"	    ,"QRY","Grupo Venda."    ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_GRUPO_VENDA"	,"QRY","Desc. Grp. Venda",/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ANO_INICIO"	        ,"QRY","Ano Inicial."    ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ANO_FIM"	        ,"QRY","Ano Final"       ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PESO_BRUTO"	        ,"QRY","Peso Bruto"      ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NCMSH"	            ,"QRY","NCMSH"           ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"UM"	                ,"QRY","UM"              ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"QTDE_EMBALAGEM"	    ,"QRY","Qtde. Emb."      ,/*"@E 999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CODIGOS_OEM"	    ,"QRY","C๓digo OEM"      ,/*"@E 999,999.99"*/,30,.F.,/*{|| code-block de impressao }*/)
    	    
    //Totalizadores
    //TRFunction():New(oSection1:Cell("D4_QTDEORI"),"D4_QTDEORI","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    //TRFunction():New(oSection1:Cell("D4_QUANT"),"D4_QUANT","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" WITH menu_categorias AS ( "
    cQuery+=" 	SELECT  "
    cQuery+="           grupo.ACU_COD  AS codigo_grupo_venda,  "
    cQuery+="           grupo.ACU_DESC AS desc_grupo_venda, " 
    cQuery+="           agrupador.ACU_COD AS codigo_agrupador,  "
    cQuery+="           agrupador.ACU_DESC AS desc_agrupador,   "
    cQuery+="           familia.ACU_COD AS codigo_familia, "
    cQuery+="           familia.ACU_DESC AS desc_familia "
    cQuery+="          FROM "+RetSqlName("ACU")+" grupo "
    cQuery+="     LEFT JOIN "+RetSqlName("ACU")+" agrupador "
    cQuery+="            ON grupo.ACU_CODPAI = agrupador.ACU_COD "
    cQuery+="     LEFT JOIN "+RetSqlName("ACU")+" familia "
    cQuery+="            ON agrupador.ACU_CODPAI = familia.ACU_COD "
    cQuery+=" ), "

    cQuery+=" categoria_produto AS ( "
    cQuery+=" 	SELECT  "
    cQuery+=" 		  menu_categorias.* , "
    cQuery+="           amarracao.ACV_CODPRO "
    cQuery+="          FROM "+RetSqlName("ACV")+" amarracao   "    
    cQuery+="     LEFT JOIN menu_categorias "
    cQuery+="            ON menu_categorias.codigo_grupo_venda = amarracao.ACV_CATEGO "
    cQuery+=" ) "

    cQuery+=" SELECT Z35.Z35_PRODUT PRODUTO, "
    cQuery+=" 	CASE "
	cQuery+=" 		WHEN SB5.B5_EXIBCAT = '0' THEN 'Nao' "
    cQuery+=" 		WHEN SB5.B5_EXIBCAT = '1' THEN 'Sim' "
    cQuery+=" 		END	AS B5_EXIBCAT, "
    cQuery+=" 	categoria_produto.desc_familia, "
    cQuery+=" 	categoria_produto.desc_agrupador, "
    cQuery+=" 	categoria_produto.desc_grupo_venda, "

    cQuery+=" 	ISNULL(CAST(CAST(SB5.B5_DSCSITE AS VARBINARY(8000)) AS VARCHAR(8000)),'') DESC_SITE,  "
    cQuery+=" 	ISNULL(CAST(CAST(SB5.B5_DSCEXTR AS VARBINARY(8000)) AS VARCHAR(8000)),'') DESC_EXTRA, "
    cQuery+=" 	Z03.Z03_EXPORT EXPORTACAO, "
    cQuery+=" 	Z35.Z35_FABRIC FABRICANTE, "
    cQuery+=" 	Z01.Z01_DESCRI DESC_FABRICANTE, "
    cQuery+=" 	Z35.Z35_MODELO MODELO, "
    cQuery+=" 	Z03.Z03_DESCRI DESC_MODELO, "
    cQuery+=" 	Z35.Z35_CC CILINDRADA, "
    cQuery+=" 	ISNULL(CAST(CAST(ZV_DESSIT AS VARBINARY(8000)) AS VARCHAR(8000)),'') DES_SITE_GRUPO, "
    cQuery+=" 	SX5.X5_DESCRI FAMILIA, "
    cQuery+=" 	Z32.Z32_DESCRI SEG_MODELO, "
    cQuery+=" 	Z36.Z36_DESCRI SEG_PRODUTO, "
    cQuery+=" 	SB1.B1_GRVENDA GRUPO_VENDA, "
    cQuery+=" 	SZV.ZV_DESC DESC_GRUPO_VENDA, "
    cQuery+=" 	Z35.Z35_ANOINI ANO_INICIO, "
    cQuery+=" 	Z35.Z35_ANOFIM ANO_FIM, "
    cQuery+=" 	SB1.B1_PESO PESO_BRUTO, "
    cQuery+=" 	SB1.B1_POSIPI NCMSH, "
    cQuery+=" 	SB1.B1_UM UM, "
    cQuery+=" 	SB1.B1_QE QTDE_EMBALAGEM, "

    cQuery+=" COALESCE( "
 	cQuery+=" 		 SUBSTRING(CAST(( "
	cQuery+=" 					SELECT ', ' + RTRIM(LTRIM(Z33_CODOEM)) "
	cQuery+=" 					FROM "+RetSqlName("Z33")+" "
	cQuery+=" 					WHERE Z33_PRODUT = B1_COD "
	cQuery+=" 						AND D_E_L_E_T_ <> '*' "
	cQuery+=" 						AND Z33_FILIAL = '"+xFilial("Z33")+"' FOR XML PATH ('') "
	cQuery+=" 				,  "
	cQuery+=" 						TYPE  "
	cQuery+=" 				) AS VARCHAR(1000) ),2,1000) "
 	cQuery+=" 	,  "
	cQuery+=" ''  "
    cQuery+=" ) CODIGOS_OEM "
    
    cQuery+=" FROM "+RetSqlName("Z35")+" Z35 "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z03")+" Z03 ON Z03.Z03_CODIGO = Z35.Z35_MODELO "
    cQuery+=" 	    AND Z03.Z03_CC = Z35.Z35_CC "
    cQuery+=" 	    AND Z03.Z03_FABRIC = Z35.Z35_FABRIC "
    cQuery+=" 	    AND Z03.Z03_SEGMEN = Z35.Z35_SEGMEN "
    cQuery+=" 	    AND Z03.Z03_FILIAL = '"+xFilial("Z03")+"' "
    cQuery+=" 	    AND Z03.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z01")+" Z01 ON Z01.Z01_CODIGO = Z03.Z03_FABRIC "
    cQuery+=" 	    AND Z01.Z01_FILIAL = '"+xFilial("Z01")+"' "
    cQuery+=" 	    AND Z01.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z02")+" Z02 ON Z02.Z02_CODIGO = Z03.Z03_CC "
    cQuery+=" 	    AND Z02.Z02_FILIAL = '"+xFilial("Z02")+"' "
    cQuery+=" 	    AND Z02.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("Z32")+" Z32 ON Z32.Z32_CODIGO = Z03.Z03_SEGMEN "
    cQuery+=" 	    AND Z32.Z32_FILIAL = '"+xFilial("Z32")+"' "
    cQuery+=" 	    AND Z32.D_E_L_E_T_ <> '*' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z34")+" Z34 ON Z34.Z34_CODIGO = Z35.Z35_SUCASI "
    cQuery+=" 	    AND Z34.Z34_FILIAL = '"+xFilial("Z34")+"' "
    cQuery+=" 	    AND Z34.D_E_L_E_T_ <> '*' "
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = Z35.Z35_PRODUT "
    cQuery+=" 	    AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	    AND B1_TIPO IN ('PA', 'ME') "
    cQuery+=" 	    AND B1_MSBLQL <> '1' "
    cQuery+=" 	    AND SB1.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT JOIN "+RetSqlName("SZV")+" SZV ON SZV.ZV_GRUPO = SB1.B1_GRVENDA "
    cQuery+=" 	    AND SZV.ZV_FILIAL = '"+xFilial("SZV")+"' "
    cQuery+=" 	    AND SZV.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT JOIN "+RetSqlName("SX5")+" SX5 ON SX5.X5_CHAVE = SZV.ZV_FAMILIA "
    cQuery+="   	AND SX5.D_E_L_E_T_ <> '*' "
    cQuery+=" 	    AND SX5.X5_TABELA = 'ZV' "
    cQuery+=" 	INNER JOIN "+RetSqlName("SB5")+" SB5 ON SB5.B5_COD = SB1.B1_COD "
    cQuery+=" 	    AND SB5.B5_FILIAL = '"+xFilial("SB5")+"' "
    cQuery+=" 	    AND SB5.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT JOIN "+RetSqlName("Z33")+" Z33 ON Z33.Z33_PRODUT = SB1.B1_COD "
    cQuery+=" 	    AND Z33.Z33_MODELO = Z03.Z03_CODIGO "
    cQuery+=" 	    AND Z33.Z33_FILIAL = '"+xFilial("Z33")+"' "
    cQuery+=" 	    AND Z33.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("Z36")+" Z36 ON B5_SEGPROD = Z36_CODIGO " 
    cQuery+=" 	    AND Z36_FILIAL = '"+xFilial("Z36")+"' "
    cQuery+=" 	    AND Z36.D_E_L_E_T_ <>'*' "
    cQuery+="   LEFT JOIN categoria_produto ON categoria_produto.ACV_CODPRO = SB1.B1_COD "
    cQuery+=" WHERE Z35.D_E_L_E_T_ <> '*' "
    cQuery+=" 	AND Z35.Z35_FILIAL = '"+xFilial("Z35")+"' "
    cQuery+=" 	AND	Z35.Z35_PRODUT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("PRODUTO"):SetBlock({|| QRY->PRODUTO })
    oSection1:CELL("B5_EXIBCAT"):SetBlock({|| QRY->B5_EXIBCAT })
    oSection1:CELL("desc_familia"):SetBlock({|| QRY->desc_familia })
    oSection1:CELL("desc_agrupador"):SetBlock({|| QRY->desc_agrupador })
    oSection1:CELL("desc_grupo_venda"):SetBlock({|| QRY->desc_grupo_venda })
    oSection1:CELL("DESC_SITE"):SetBlock({||QRY->DESC_SITE})
    oSection1:CELL("DESC_EXTRA"):SetBlock({||QRY->DESC_EXTRA})
    oSection1:CELL("EXPORTACAO"):SetBlock({|| QRY->EXPORTACAO})
    oSection1:CELL("FABRICANTE"):SetBlock({|| QRY->FABRICANTE})
    oSection1:CELL("DESC_FABRICANTE"):SetBlock({|| QRY->DESC_FABRICANTE})
    oSection1:CELL("MODELO"):SetBlock({|| QRY->MODELO})
    oSection1:CELL("DESC_MODELO"):SetBlock({|| QRY->DESC_MODELO})
    oSection1:CELL("CILINDRADA"):SetBlock({|| QRY->CILINDRADA})
    oSection1:CELL("DES_SITE_GRUPO"):SetBlock({|| QRY->DES_SITE_GRUPO})
    oSection1:CELL("FAMILIA"):SetBlock({|| QRY->FAMILIA})
    oSection1:CELL("SEG_MODELO"):SetBlock({|| QRY->SEG_MODELO})
    oSection1:CELL("SEG_PRODUTO"):SetBlock({|| QRY->SEG_PRODUTO})
    oSection1:CELL("GRUPO_VENDA"):SetBlock({|| QRY->GRUPO_VENDA})
    oSection1:CELL("DESC_GRUPO_VENDA"):SetBlock({|| QRY->DESC_GRUPO_VENDA})
    oSection1:CELL("ANO_INICIO"):SetBlock({|| QRY->ANO_INICIO})
    oSection1:CELL("ANO_FIM"):SetBlock({|| QRY->ANO_FIM})
    oSection1:CELL("PESO_BRUTO"):SetBlock({|| QRY->PESO_BRUTO})
    oSection1:CELL("NCMSH"):SetBlock({|| QRY->NCMSH})
    oSection1:CELL("UM"):SetBlock({|| QRY->UM})
    oSection1:CELL("QTDE_EMBALAGEM"):SetBlock({|| QRY->QTDE_EMBALAGEM})
    oSection1:CELL("CODIGOS_OEM"):SetBlock({|| QRY->CODIGOS_OEM})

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
		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Produto Inicial"	 	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Produto Final"  		,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})

Return

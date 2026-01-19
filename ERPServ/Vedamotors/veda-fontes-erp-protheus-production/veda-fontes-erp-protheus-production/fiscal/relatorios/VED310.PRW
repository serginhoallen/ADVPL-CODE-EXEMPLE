#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED310    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  08/06/19∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria estrutura do relatÛrio                                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED310()
**********************
Local oReport
Local cPerg	:= 'VED310'


fAjusteSx1(cPerg)

if Pergunte(cPerg,.T.)
	oReport:= ReportDef()
	oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
Local oReport

Local oSection1
Local oSection2
oReport := TReport():New('VED310',"Relatorio Informativo de PIS de SaÌda",,{|oReport| PrintReport(oReport)},"Relatorio Informativo de PIS de SaÌda")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()

if (mv_par03=1)
//monta cabeÁalho da opÁ„o analitico

	TRCell():New(oSection1,"D2_COD"			,"QRY","CÛdigo"	   		    		,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_QUANT"		,"QRY","Qtde."	   		    		,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_PRCVEN"		,"QRY","Valor unit·rio"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_TOTAL"		,"QRY","Valor Total"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_VALIPI"		,"QRY","Valor IPI"	   				,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_VALICM"		,"QRY","Valor ICMS"	   				,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_CF"			,"QRY","CFOP"	   					,,7,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_CLIENTE"		,"QRY","CÛd. Cliente"   	  	 	,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_LOJA"		,"QRY","Loja"	   					,,7,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_DOC"			,"QRY","N˙m. Documento"	  		 	,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_EMISSAO"		,"QRY","Data Emiss„o"	  			,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_SERIE"		,"QRY","SÈrie"	   					,,8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_ICMSRET"		,"QRY","ICMS Retido"	  		 	,"@E 999,999.99",10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_BASIMP5"		,"QRY","Base COFINS"	   				,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_ALQIMP5"		,"QRY","AlÌq. COFINS"	   				,"@E 999,999.99",8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_VALIMP5"		,"QRY","Valor COFINS"	   				,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_BASIMP6"		,"QRY","Base PIS"	   			,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_ALQIMP6"		,"QRY","AlÌq. PIS"	   			,"@E 999,999.99",8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_VALIMP6"		,"QRY","Valor PIS"	   			,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)

	TRFunction():New(oSection1:Cell("D2_BASIMP5"),"D2_BASIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D2_VALIMP5"),"D2_VALIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D2_BASIMP6"),"D2_BASIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D2_VALIMP6"),"D2_VALIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    
	oSection1:SetTotalInLine(.F.)
elseif (mv_par03=2)

	//monta opÁ„o sintetico
	TRCell():New(oSection1,"D2_ALQIMP6"		,"QRY","AlÌquota PIS"	   		,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_CF"			,"QRY","CFOP"	   		    		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_BASIMP6"		,"QRY","Base PIS"	   		    ,"@E 99,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D2_VALIMP6"		,"QRY","Valor PIS"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)

    TRFunction():New(oSection1:Cell("D2_BASIMP6"),"D2_BASIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D2_VALIMP6"),"D2_VALIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)

	oSection1:SetTotalInLine(.F.)

	oSection1:SetPageBreak(.T.)
	
	oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY2"},/*Ordem*/)
	
	TRCell():New(oSection2,"D2_CF"			,"QRY2","CFOP"	   		    		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D2_BASIMP6"		,"QRY2","Base PIS"	   		    ,"@E 99,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D2_VALIMP6"		,"QRY2","Valor PIS"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)

 	TRFunction():New(oSection2:Cell("D2_BASIMP6"),"D2_BASIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection2:Cell("D2_VALIMP6"),"D2_VALIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)

	oSection2:SetTotalInLine(.F.)

endif

Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESS√O PARA A VARIAVEL oSection1
Local oSection2 := oReport:Section(2) 

if (mv_par03=1)
//consulta da opÁ„o analitico

	cQuery := "                                                                      "
	cQuery += " select                                                               "  
	cQuery += "  D2_COD,                                                             "
	cQuery += "  D2_QUANT,                                                           "
	cQuery += "  D2_PRCVEN,                                                          "
	cQuery += "  D2_TOTAL,                                                           "
	cQuery += "  D2_VALIPI,                                                          "
	cQuery += "  D2_VALICM,                                                          "
	cQuery += "  D2_CF,                                                              "
	cQuery += "  D2_CLIENTE,                                                         "
	cQuery += "  D2_LOJA,                                                            "
	cQuery += "  D2_DOC,                                                             "
	cQuery += "  D2_EMISSAO,                                                         "
  	cQuery += "  D2_SERIE,                                                           "
	cQuery += "  D2_ICMSRET,                                                         "
	cQuery += "  D2_BASIMP5,                                                         "
	cQuery += "  D2_ALQIMP5,                                                         "
	cQuery += "  D2_VALIMP5,                                                         "
	cQuery += "  D2_BASIMP6,                                                         "
	cQuery += "  D2_ALQIMP6,                                                         "
	cQuery += "  D2_VALIMP6                                                          "
	cQuery += " From                                                                 "  
	cQuery += "  "+RetSqlName("SD2")+"                                               "
	cQuery += " where                                                                "
	cQuery += "  D2_FILIAL = '"+xFilial("SD2")+"'                                    "

//Se datas inicial e final n„o forem vazias entra no if e faz o filtro.
	
	  cQuery += "  AND                                                               "
	  cQuery += "  D2_EMISSAO BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'  "
	

	cQuery += " AND                                                                  "
	cQuery += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery += " AND                                                                  "
	cQuery += " D2_ALQIMP6 <>0                                                       "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

elseif (mv_par03=2)
//consulta opÁ„o sintetico

	cQuery := "                                                                      "
	cQuery += " select                                                               " 
	cQuery += "  D2_ALQIMP6,                                                         " 
	cQuery += "  D2_CF,                                                              "
	cQuery += "  SUM(D2_BASIMP6) D2_BASIMP6,							             "
	cQuery += "  SUM(D2_VALIMP6) D2_VALIMP6   						                 "
	cQuery += " From                                                                 "  
	cQuery += "  "+RetSqlName("SD2")+"                                               "
	cQuery += " where                                                                "
	cQuery += "  D2_FILIAL = '"+xFilial("SD2")+"'                                    "

	//Se datas inicial e final n„o forem vazias entra no if e faz o filtro.

	  cQuery += "  AND                                                               "
	  cQuery += "  D2_EMISSAO BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'  "

	cQuery += " AND                                                                  "
	cQuery += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery += " AND                                                                  "
	cQuery += " D2_ALQIMP6 <>0                                                       "
	cQuery += " GROUP BY D2_ALQIMP6,D2_CF											 "
	cQuery += " ORDER BY 1															 "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	cQuery2 := "                                                                      "
	cQuery2 += " select                                                               " 
	cQuery2 += "  D2_CF,                                                              "
	cQuery2 += "  SUM(D2_BASIMP6) D2_BASIMP6,							           	  "
	cQuery2 += "  SUM(D2_VALIMP6) D2_VALIMP6   						      	          "
	cQuery2 += " From                                                                 "  
	cQuery2 += "  "+RetSqlName("SD2")+"                                               "
	cQuery2 += " where                                                                "
	cQuery2 += "  D2_FILIAL = '"+xFilial("SD2")+"'                                    "

	//Se datas inicial e final n„o forem vazias entra no if e faz o filtro.
	
	  cQuery2 += "  AND                                                               "
	  cQuery2 += "  D2_EMISSAO BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'  "

	cQuery2 += " AND                                                                  "
	cQuery2 += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery2 += " AND                                                                  "
	cQuery2 += " D2_ALQIMP6 <>0                                                       "
	cQuery2 += " GROUP BY D2_CF													      "
	cQuery2 += " ORDER BY 1															  "

	If Select("QRY2") > 0
		dbSelectARea("QRY2")
		dbCloseArea()
	Endif

	cQuery2 := ChangeQuery(cQuery2)
	TCQUERY cQuery2 NEW ALIAS "QRY2"

endif

if(mv_par03=1)
	//seta os campos do filtro analitico

	TCSetField("QRY","D2_COD","C")
	TCSetField("QRY","D2_QUANT","C")
	TCSetField("QRY","D2_PRCVEN","C")
	TCSetField("QRY","D2_TOTAL","C")
	TCSetField("QRY","D2_VALIPI","C")
	TCSetField("QRY","D2_VALICM","C")
	TCSetField("QRY","D2_CF","C")   
	TCSetField("QRY","D2_CLIENTE","C")   
	TCSetField("QRY","D2_LOJA","C")   
	TCSetField("QRY","D2_DOC","C")   
	TCSetField("QRY","D2_EMISSAO","D")   
	TCSetField("QRY","D2_SERIE","C")   
	TCSetField("QRY","D2_ICMSRET","C")
	TCSetField("QRY","D2_BASIMP5","C")
	TCSetField("QRY","D2_ALQIMP5","C")
	TCSetField("QRY","D2_VALIMP5","C")
	TCSetField("QRY","D2_BASIMP6","C")
	TCSetField("QRY","D2_ALQIMP6","C")
	TCSetField("QRY","D2_VALIMP6","C")                                                                             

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
		
	End

elseif(mv_par03=2)
	//seta os campos sinteticos

	TCSetField("QRY","D2_ALQIMP6","C")
	TCSetField("QRY","D2_CF","C")
	TCSetField("QRY","D2_BASIMP6","C")
	TCSetField("QRY","D2_VALIMP6","C")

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
		
	End

    oSection1:Finish()

	TCSetField("QRY2","D2_CF","C")
	TCSetField("QRY2","D2_BASIMP6","C")
	TCSetField("QRY2","D2_VALIMP6","C")

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY2")

	oSection2:Init()
	While QRY2->(!Eof())
	//coloca os registros na tela
	
		If oReport:Cancel()
			Exit
		ENDIF
		
		oSection2:PrintLine()

		QRY2->(dbSkip())
		
	EndDo
	oSection2:Finish()
endif

oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data Inicial"	 	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	U_xPutSx1(cPerg,"03","Tipo RelatÛrio"		,"","","mv_ch3","N",1,0,1,"C","","","","","mv_par03","AnalÌtico","","","","SintÈtico","","","","","","","","","","","",{"AnalÌtico"},{"SintÈtico"},{"Sem opÁ„o"})
Return
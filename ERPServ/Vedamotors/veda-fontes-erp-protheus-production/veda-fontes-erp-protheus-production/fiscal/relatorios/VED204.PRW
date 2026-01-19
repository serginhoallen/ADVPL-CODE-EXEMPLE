#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED204    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  08/06/19∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria estrutura do relatÛrio                                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED204()
**********************
Local oReport
Local cPerg	:= 'VED204'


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

Local oSection3
//Local oSection4

oReport := TReport():New('VED204',"Relatorio Informativo de COFINS de Entrada",,{|oReport| PrintReport(oReport)},"Relatorio Informativo de COFINS de Entrada")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Geral",{"QRY"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()

if (mv_par03=1)
//monta cabeÁalho da opÁ„o analitico

	TRCell():New(oSection1,"D1_COD"			,"QRY","CÛdigo"	   		    		,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_QUANT"		,"QRY","Qtde."	   		    		,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VUNIT"		,"QRY","Valor unit·rio"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_TOTAL"		,"QRY","Valor Total"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VALIPI"		,"QRY","Valor IPI"	   				,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VALICM"		,"QRY","Valor ICMS"	   				,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_CF"			,"QRY","CFOP"	   					,,7,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_FORNECE"		,"QRY","CÛd. Fornecedor"	  	 	,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_LOJA"		,"QRY","Loja"	   					,,7,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_DOC"			,"QRY","N˙m. Documento"	  		 	,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_EMISSAO"		,"QRY","Data Emiss„o"	  			,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_DTDIGIT"		,"QRY","Data DigitaÁ„o"	   			,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_SERIE"		,"QRY","SÈrie"	   					,,8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_ICMSRET"		,"QRY","ICMS Retido"	  		 	,"@E 999,999.99",10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VALCMAJ"		,"QRY","Valor Majorado"	   			,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_BASIMP5"		,"QRY","Base COFINS"	   				,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_ALQIMP5"		,"QRY","AlÌq. COFINS"	   				,"@E 999,999.99",8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VALIMP5"		,"QRY","Valor COFINS"	   				,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_BASIMP6"		,"QRY","Base PIS"	   			,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_ALQIMP6"		,"QRY","AlÌq. PIS"	   			,"@E 999,999.99",8,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D1_VALIMP6"		,"QRY","Valor PIS"	   			,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	

	TRFunction():New(oSection1:Cell("D1_BASIMP5"),"D1_BASIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D1_VALIMP5"),"D1_VALIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D1_BASIMP6"),"D1_BASIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	TRFunction():New(oSection1:Cell("D1_VALIMP6"),"D1_VALIMP6","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("D1_VALCMAJ"),"D1_VALCMAJ","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
	
	oSection1:SetTotalInLine(.F.)
elseif (mv_par03=2)
	
	oSection2 := TRSection():New(oReport,"Geral",{"QRY2"},/*Ordem*/)
	
	TRCell():New(oSection2,"D1_ALQIMP5"		,"QRY2","AlÌquota COFINS"	   		,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D1_CF"			,"QRY2","CFOP"	   		    	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D1_VALCMAJ"		,"QRY2","Valor Majorado"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D1_BASIMP5"		,"QRY2","Base COFINS"	   		    ,"@E 99,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D1_VALIMP5"		,"QRY2","Valor COFINS"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	
 	TRFunction():New(oSection2:Cell("D1_BASIMP5"),"D1_BASIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection2:Cell("D1_VALIMP5"),"D1_VALIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection2:Cell("D1_VALCMAJ"),"D1_VALCMAJ","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)

	oSection2:SetTotalInLine(.F.)
	oSection2:SetPageBreak(.T.)
	
	oSection3 := TRSection():New(oReport,"Resumido",{"QRY3"},/*Ordem*/)
	TRCell():New(oSection3,"D1_CF"			,"QRY3","CFOP"	   		    		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"D1_VALCMAJ"		,"QRY3","Valor Majorado"	   		,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"D1_BASIMP5"		,"QRY3","Base COFINS"	   		    ,"@E 99,999,999.99",25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,"D1_VALIMP5"		,"QRY3","Valor COFINS"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	
 	TRFunction():New(oSection3:Cell("D1_BASIMP5"),"D1_BASIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection3:Cell("D1_VALIMP5"),"D1_VALIMP5","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	TRFunction():New(oSection3:Cell("D1_VALCMAJ"),"D1_VALCMAJ","SUM",,,"@E 99,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.T.,/*report*/.F.,/*pagina*/.F.)
	oSection3:SetTotalInLine(.F.)
	oSection3:SetPageBreak(.T.)
	
	endif

Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESS√O PARA A VARIAVEL oSection1
Local oSection2 := oReport:Section(2) 
Local oSection3 := oReport:Section(3) 

if (mv_par03=1)
//consulta da opÁ„o analitico

	cQuery := "                                                                      "
	cQuery += " select                                                               "  
	cQuery += "  D1_COD,                                                             "
	cQuery += "  D1_QUANT,                                                           "
	cQuery += "  D1_VUNIT,                                                           "
	cQuery += "  D1_TOTAL,                                                           "
	cQuery += "  D1_VALIPI,                                                          "
	cQuery += "  D1_VALICM,                                                          "
	cQuery += "  D1_CF,                                                              "
	cQuery += "  D1_FORNECE,                                                         "
	cQuery += "  D1_LOJA,                                                            "
	cQuery += "  D1_DOC,                                                             "
	cQuery += "  D1_EMISSAO,                                                         "
	cQuery += "  D1_DTDIGIT,                                                         "   
	cQuery += "  D1_SERIE,                                                           "
	cQuery += "  D1_ICMSRET,                                                         "
	cQuery += "  D1_BASIMP5,                                                         "
	cQuery += "  D1_ALQIMP5,                                                         "
	cQuery += "  D1_VALIMP5,                                                         "
	cQuery += "  D1_BASIMP6,                                                         "
	cQuery += "  D1_ALQIMP6,                                                         "
	cQuery += "  D1_VALIMP6,                                                         "
	cQuery += "	 D1_VALCMAJ															 "
	cQuery += " From                                                                 "  
	cQuery += "  "+RetSqlName("SD1")+"                                               "
	cQuery += " where                                                                "
	cQuery += "  D1_FILIAL = '"+xFilial("SD1")+"'                                    "



	  cQuery += "  AND                                                               "
	  cQuery += "  D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'  "

	cQuery += " AND                                                                  "
	cQuery += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery += " AND                                                                  "
	cQuery += " D1_ALQIMP6 <>0                                                       "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

elseif (mv_par03=2)
//consulta opÁ„o sintetico

	cQuery2 := "                                                                      "
	cQuery2 += " select                                                               " 
	cQuery2 += "  D1_ALQIMP5,                                                         " 
	cQuery2 += "  D1_CF,                                                              "
	cQuery2 += "  SUM(D1_BASIMP5) D1_BASIMP5,							           	  "
	cQuery2 += "  SUM(D1_VALIMP5) D1_VALIMP5,   						      	      "
	cQuery2 += "  SUM(D1_VALCMAJ) D1_VALCMAJ										  "
	cQuery2 += " From                                                                 "  
	cQuery2 += "  "+RetSqlName("SD1")+"                                               "
	cQuery2 += " where                                                                "
	cQuery2 += "  D1_FILIAL = '"+xFilial("SD1")+"'                                    "

	
	
	  cQuery2 += "  AND                                                               "
	  cQuery2 += "  D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'  "
	
	cQuery2 += " AND                                                                  "
	cQuery2 += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery2 += " AND                                                                  "
	cQuery2 += " D1_ALQIMP5 <>0                                                       "
	cQuery2 += " GROUP BY D1_ALQIMP5,D1_CF										      "
	cQuery2 += " ORDER BY 1															  "

	If Select("QRY2") > 0
		dbSelectARea("QRY2")
		dbCloseArea()
	Endif

	cQuery2 := ChangeQuery(cQuery2)
	TCQUERY cQuery2 NEW ALIAS "QRY2"


	cQuery3 := "                                                                      "
	cQuery3 += " select                                                               " 
	cQuery3 += "  D1_CF,                                                              "
	cQuery3 += "  SUM(D1_BASIMP5) D1_BASIMP5,							           	  "
	cQuery3 += "  SUM(D1_VALIMP5) D1_VALIMP5,   						      	      "
	cQuery3 += "  SUM(D1_VALCMAJ) D1_VALCMAJ										  "
	cQuery3 += " From                                                                 "  
	cQuery3 += "  "+RetSqlName("SD1")+"                                               "
	cQuery3 += " where                                                                "
	cQuery3 += "  D1_FILIAL = '"+xFilial("SD1")+"'                                    "

	cQuery3 += "  AND                                                                 "
	cQuery3 += "  D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'    "
	
	cQuery3 += " AND                                                                  "
	cQuery3 += "  D_E_L_E_T_ <> '*'                                                   "
	cQuery3 += " AND                                                                  "
	cQuery3 += " D1_ALQIMP5 <>0                                                       "
	cQuery3 += " GROUP BY D1_CF													      "
	cQuery3 += " ORDER BY 1															  "

	If Select("QRY3") > 0
		dbSelectARea("QRY3")
		dbCloseArea()
	Endif

	cQuery3 := ChangeQuery(cQuery3)
	TCQUERY cQuery3 NEW ALIAS "QRY3"

	
endif

if(mv_par03=1)
	//seta os campos do filtro analitico

	TCSetField("QRY","D1_COD","C")
	TCSetField("QRY","D1_QUANT","C")
	TCSetField("QRY","D1_VUNIT","C")
	TCSetField("QRY","D1_TOTAL","C")
	TCSetField("QRY","VALIPI","C")
	TCSetField("QRY","D1_VALICM","C")
	TCSetField("QRY","D1_CF","C")   
	TCSetField("QRY","D1_FORNECE","C")   
	TCSetField("QRY","D1_LOJA","C")   
	TCSetField("QRY","D1_DOC","C")   
	TCSetField("QRY","D1_EMISSAO","D")   
	TCSetField("QRY","D1_DTDIGIT","D")   
	TCSetField("QRY","D1_SERIE","C")   
	TCSetField("QRY","D1_ICMSRET","C")
	TCSetField("QRY","D1_VALCMAJ","C")                                                                             
	TCSetField("QRY","D1_BASIMP5","C")
	TCSetField("QRY","D1_ALQIMP5","C")
	TCSetField("QRY","D1_VALIMP5","C")
	TCSetField("QRY","D1_BASIMP6","C")
	TCSetField("QRY","D1_ALQIMP6","C")
	TCSetField("QRY","D1_VALIMP6","C")                                                                             
	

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

	TCSetField("QRY2","D1_ALQIMP5","C")
	TCSetField("QRY2","D1_CF","C")
	TCSetField("QRY2","D1_VALCMAJ","C")
	TCSetField("QRY2","D1_BASIMP5","C")
	TCSetField("QRY2","D1_VALIMP5","C")
	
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

	TCSetField("QRY3","D1_CF","C")
	TCSetField("QRY3","D1_VALCMAJ","C")
	TCSetField("QRY3","D1_BASIMP5","C")
	TCSetField("QRY3","D1_VALIMP5","C")
	
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY3")

	oSection3:Init()
   
	While QRY3->(!Eof())
	//coloca os registros na tela
	
		If oReport:Cancel()
			Exit
		ENDIF
		
		oSection3:PrintLine()

		QRY3->(dbSkip())
		
	EndDo
	oSection3:Finish()

endif

oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data Inicial"	 	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	U_xPutSx1(cPerg,"03","Tipo RelatÛrio"		,"","","mv_ch3","N",1,0,1,"C","","","","","mv_par03","AnalÌtico","","","","SintÈtico","","","","","","","","","","","",{"AnalÌtico"},{"SintÈtico"},{"Sem opÁ„o"})
Return
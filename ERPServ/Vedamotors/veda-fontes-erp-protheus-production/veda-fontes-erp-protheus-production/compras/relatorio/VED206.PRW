#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED206    บAutor  ณWillian Wamser Rosa    บ Data ณ  02/09/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED206()
**********************
	Local oReport
	Local cPerg	:= 'VED206'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	oReport := TReport():New('VED206',"Relat๓rio de Fator de Importa็ใo",,{|oReport| PrintReport(oReport)},"Relat๓rio de Fator de Importa็ใo")
	oReport:SetLandscape()	
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Fator de Importa็ใo",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	//monta cabe็alho

	TRCell():New(oSection1,"Z10_CODTAB"		,"QRY","C๓digo"	   		        		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_DESC"		,"QRY","Descri็ใo"	   				    ,,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_FORN"		,"QRY","C๓d. Fornecedor"	   			,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Z10_DESCFO"		,"QRY","Desc. Fornecedor"	   			,,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_LOJA"		,"QRY","Loja"	   					    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_DATAIN"	    ,"QRY","Data Inicial"   	  	 	    ,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_DATAFI"		,"QRY","Data Final"	   					,,10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_FATOR"		,"QRY","Fator"	  		 	            ,"@E 999,999.99",10,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z10_MOEDA"		,"QRY","Moeda"	  			            ,,10,.F.,/*{|| code-block de impressao }*/)
		
	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1) 

	//consulta SQL

	cQuery := "                                                                      "
	cQuery += " select                                                               "  
	cQuery += "  Z10_CODTAB,                                                         "
    cQuery += "  Z10_DESC,                                                           "
    cQuery += "  Z10_FORN,                                                           "
    cQuery += "  Z10_DESCFO,                                                         "
	cQuery += "  Z10_LOJA,                                                           "
    cQuery += "  Z10_DATAIN,                                                         "
    cQuery += "  Z10_DATAFI,                                                         "
    cQuery += "  Z10_FATOR,                                                          "
    cQuery += "  Z10_MOEDA                                                           "
    cQuery += " From                                                                 "  
	cQuery += "  "+RetSqlName("Z10")+" Z10                                           "
	cQuery += " where                                                                "
	cQuery += "  Z10_FILIAL = '"+xFilial("Z10")+"'                                   "
    cQuery += " AND                                                                  "
	cQuery += "  D_E_L_E_T_ <> '*'                                                   "

    //Se datas inicial e final nใo forem vazias entra no if e faz o filtro.
	if(mv_par01<=mv_par02)
        cQuery += "  AND                                                                               "
	    cQuery += "  Z10.Z10_DATAIN >= '"+dtos(mv_par01)+"' AND Z10.Z10_DATAFI <='"+dtos(mv_par02)+"'  "
    endIf
    //endif

    //Parโmetro fornecedor ้ vazio?
      cQuery += "  AND                                                               "
	  cQuery += "  Z10.Z10_FORN between '"+mv_par03+"' and '"+mv_par04+"'            "
	

	//Loja ้ vazio?
	  cQuery += "  AND                                                               "
	  cQuery += "  Z10.Z10_LOJA between '"+mv_par05+"' and '"+mv_par06+"'            "
	
    //Tabela ้ vazio?
      cQuery += "  AND                                                               "
	  cQuery += "  Z10.Z10_CODTAB between '"+mv_par07+"' and '"+mv_par08+"'          "
	
    
	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	TCSetField("QRY","Z10_CODTAB","C")
	TCSetField("QRY","Z10_DESC","C")
	TCSetField("QRY","Z10_FORN","C")
    TCSetField("QRY","Z10_DESCFO","C")
	TCSetField("QRY","Z10_LOJA","C")
	TCSetField("QRY","Z10_DATAIN","D")
	TCSetField("QRY","Z10_DATAFI","D")
	TCSetField("QRY","Z10_FATOR","C")   
	TCSetField("QRY","Z10_MOEDA","C")   
	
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

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data Inicial"	 	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	
	U_XPutSx1(cPerg,"03","C๓d. Forn. Inicial"	,"","","mv_ch3","C",6,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"C๓d. Forn. Inicial"},{""},{""})    
	U_XPutSx1(cPerg,"04","C๓d. Forn. Final"	 	,"","","mv_ch4","C",6,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"C๓d. Forn. Final"},{""},{""})    
    
	U_XPutSx1(cPerg,"05","C๓d. Loja Inicial"	,"","","mv_ch5","C",2,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"C๓d. Loja Inicial"},{""},{""})    
	U_XPutSx1(cPerg,"06","C๓d. Loja Final"	 	,"","","mv_ch6","C",2,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"C๓d. Loja Final"},{""},{""})    
    
	U_XPutSx1(cPerg,"07","C๓d. Tabela Inicial"	,"","","mv_ch7","C",4,0,1,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",{"C๓d. Tabela Inicial"},{""},{""})    
	U_XPutSx1(cPerg,"08","C๓d. Tabela Final"	,"","","mv_ch8","C",4,0,1,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",{"C๓d. Tabela Final"},{""},{""})    

Return
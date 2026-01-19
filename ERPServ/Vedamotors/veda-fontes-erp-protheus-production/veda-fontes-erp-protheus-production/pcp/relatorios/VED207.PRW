#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED207    บAutor  ณWillian Wamser Rosa    บ Data ณ  02/09/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED207()
**********************
	Local oReport
	Local cPerg	:= 'VED207'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	oReport := TReport():New('VED207',"Relat๓rio de Pedidos Vencidos",,{|oReport| PrintReport(oReport)},"Relat๓rio de Pedidos Vencidos")
	oReport:SetLandscape()	
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	//monta cabe็alho

	TRCell():New(oSection1,"C5_NUM"		    ,"QRY","N๚mero"	   			,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CODCLI"		    ,"QRY","C๓d. Cliente"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C5_LOJACLI"		,"QRY","Loja Cliente"	   	,,07,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NOMECLI"	    ,"QRY","Nome Cliente"   	,,60,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C5_EMISSAO"		,"QRY","Data Emissใo"	   	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C5_ENTREG"		,"QRY","Data Entrega"	  	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Z06_DTLBEX"		,"QRY","DT Lib Expedicao"	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"ZZ6_DATA"		,"QRY","DT IMP Expedicao"	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"STATUS" 		,"QRY","Status"     	    ,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"A1_EST"		    ,"QRY","UF"	  			    ,,08,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"QUANT"	    	,"QRY","Qtde."	   			,"@E 999,999.99",10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C5_MENNOTA"		,"QRY","Msg. Nota"	   		,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C5_MENPED"		,"QRY","Msg. Pedido"	   	,,50,.F.,/*{|| code-block de impressao }*/)
	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1) 
	Local cQuery:=""
		
	cQuery += "   SELECT																										"
 	cQuery += "       C5.C5_NUM,																								"
  	cQuery += "       C5.C5_CLIENTE AS CODCLI,																					"
  	cQuery += "       C5.C5_LOJACLI,																							"
  	cQuery += "       SA1.A1_NOME AS NOMECLI,																					"
  	cQuery += "       CONVERT(DATETIME, C5.C5_EMISSAO, 103) AS C5_EMISSAO,														"
  	cQuery += "       CONVERT(DATETIME, C5.C5_ENTREG, 103) AS C5_ENTREG,														"
	cQuery += "(SELECT TOP 1 CONVERT(DATETIME, Z06.Z06_DTLBEX, 103) AS Z06_DTLBEX   FROM "+RetSqlName("Z06")+" AS Z06           "
	cQuery += " WHERE Z06_PEDIDO = C5.C5_NUM  AND D_E_L_E_T_ = ' '                                                              "
	cQuery += " AND Z06_NF = ' 'AND  Z06_FILIAL ='"+xFilial("Z06")+"'                                                           "
	cQuery += " ORDER BY Z06_DTITF DESC)AS Z06_DTLBEX ,                                                                         "
	cQuery += "(SELECT TOP 1                                                                                                    "
	cQuery += "            CASE 																								"
	cQuery += "			   	WHEN Z06_STATUS = 'S' THEN 'SEPARACAO'                                                          	"
	cQuery += "            	WHEN Z06_STATUS = 'L' THEN 'LIBERADO' 																"
	cQuery += "            	WHEN Z06_STATUS IS NULL THEN 'PEDIDO EM ATRASO DA EXPEDICAO' 										"
	cQuery += "				ELSE 'VER' 																							"
	cQuery += "			   END AS STATUS 													                                    "
	cQuery += "            FROM "+RetSqlName("Z06")+" AS Z06                                                                    "
	cQuery += " WHERE Z06.Z06_PEDIDO = C5.C5_NUM                                                                                "
	cQuery += " AND Z06.Z06_NF = ' 'AND  Z06.Z06_FILIAL ='01'                                                                   "
	cQuery += " ORDER BY Z06.Z06_DTITF DESC)AS STATUS ,                                                                         "	
	cQuery += "(SELECT TOP 1 CONVERT(DATETIME,ZZ6_DATA,103) AS ZZ6_DATA                                                         "
    cQuery += "FROM "+RetSqlName("ZZ6")+"  AS ZZ6                                                                               "     
    cQuery += "WHERE ZZ6_NUMPED = C5.C5_NUM                                                                                     "          
    cQuery += "ORDER BY ZZ6_DATA DESC, ZZ6_HORA DESC) AS ZZ6_DATA,                                                              "           
	cQuery += "		  SA1.A1_EST,																								"  
	cQuery += "       SUM(C6.C6_QTDVEN - C6.C6_QTDENT) AS QUANT,																"
	cQuery += "       C5.C5_MENNOTA,																							"
	cQuery += "       C5.C5_MENPED																								"
	cQuery += "   FROM																											"
	cQuery += "       "+RetSqlName("SC6")+" AS C6 																				"

	cQuery += "       INNER JOIN "+RetSqlName("SC5")+" AS C5  ON																"
	cQuery += "       	C6.C6_FILIAL = C5.C5_FILIAL AND C6.C6_NUM = C5.C5_NUM AND C5.D_E_L_E_T_ <> '*'							"
	cQuery += "       INNER JOIN "+RetSqlName("SA1")+" AS SA1 ON 																"
	cQuery += "       	SA1.A1_COD = C5.C5_CLIENTE AND SA1.A1_LOJA = C5.C5_LOJACLI AND SA1.D_E_L_E_T_ <> '*'					"
	
	cQuery += "   WHERE																											"
	cQuery += "       (C6.D_E_L_E_T_ <> '*')																					"
	cQuery += "       AND (C6.C6_BLQ = '')																						"
	cQuery += "       AND (C5.C5_ENTREG < '"+dtos(mv_par01)+"')																	"
	cQuery += "		  AND (C5.C5_ENTREG <> '')																					"

	cQuery += "       AND (C6.C6_QTDENT = 0)																					"
	cQuery += "       AND (C6.C6_NOTA = '')																						"
	cQuery += "       AND (C6.C6_SERIE = '')																					"
	cQuery += "       AND ((																									"
	cQuery += "           SELECT																								"
	cQuery += "               SUM(C6_QTDENT) AS Expr1																			"
	cQuery += "           FROM																									"
	cQuery += "               "+RetSqlName("SC6")+" 																			"
	cQuery += "           WHERE																									"
	cQuery += "               (D_E_L_E_T_ <> '*')																				"
	cQuery += "               AND (C6_BLQ = '')																					"
	cQuery += "               AND (C6_NUM = C6.C6_NUM)) = 0)																	"
	cQuery += "				  AND (C6.C6_BLQ = '')																				"
	cQuery += "       AND YEAR(C5_EMISSAO) >= YEAR(CONVERT(VARCHAR(10), GETDATE(), 112))										"

	cQuery += "       AND 																										"
	cQuery += "(SELECT TOP 1                                                                                                    "
	cQuery += "            	Z06_STATUS 																							"
	cQuery += "            FROM "+RetSqlName("Z06")+" AS Z06                                                                    "
	cQuery += " WHERE Z06.Z06_PEDIDO = C5.C5_NUM                                                                                "
	cQuery += " AND Z06.Z06_NF = ' 'AND  Z06.Z06_FILIAL ='01'                                                                   "
	IF 	mv_par02 = 1
		cQuery += " ORDER BY Z06.Z06_DTITF DESC) = 'S'																			"
		ElseIF 	mv_par02 = 2
			cQuery += " ORDER BY Z06.Z06_DTITF DESC) = 'L'																		"
		elseIf mv_par02 = 3
			cQuery += " ORDER BY Z06.Z06_DTITF DESC) is null																	"
	EndIf
	cQuery += "   GROUP BY C5_NUM,C5_LOJACLI,C5_CLIENTE,A1_NOME,C5_ENTREG,C5_EMISSAO, C5.C5_MENNOTA,C5.C5_MENPED,SA1. A1_EST	"

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	TCSetField("QRY","C5_NUM","C")
    TCSetField("QRY","CODCLI","C")
	TCSetField("QRY","C5_LOJACLI","C")
	TCSetField("QRY","NOMECLI","C")
	TCSetField("QRY","C5_EMISSAO","D")
	TCSetField("QRY","C5_ENTREG","D") 
	TCSetField("QRY","Z06_DTLBEX","D")
	TCSetField("QRY","STATUS","C")
	TCSetField("QRY","ZZ6_DATA","D")    
	TCSetField("QRY","A1_EST","C")   
	TCSetField("QRY","QUANT","C")   
    TCSetField("QRY","MENNOTA","C")   
    TCSetField("QRY","MENPED","C")   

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
	U_XPutSx1(cPerg,"02","Status"	 	 		,"","","mv_ch2","N",8,0,1,"C","","","","","mv_par02","Separacao","","","","Liberado","","","Atraso","","","","","","","","",{"Informe o Status"},{""},{""})
Return
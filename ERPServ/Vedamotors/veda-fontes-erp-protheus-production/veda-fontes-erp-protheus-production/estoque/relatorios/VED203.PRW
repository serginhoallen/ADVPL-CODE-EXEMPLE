#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED203    บAutor  ณWillian Wamser Rosa    บ Data ณ  16/06/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED203()
**********************
	Local oReport
	Local cPerg	:= 'VED203'


	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED203',"Relatorio de Excesso de estoque",,{|oReport| PrintReport(oReport)},"Relatorio de Excesso de estoque")
	oReport:SetLandscape(.T.)
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Excesso de estoque",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	TRCell():New(oSection1,"B1_COD"			            ,     ,"C๓digo"	   		     	,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_DESC"		            ,     ,"Produto"	   		 	,,75,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_TIPO"		            ,     ,"Tipo"	   		     	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_GRUPO"		            ,     ,"Grupo"	   		     	,,20,.F.,/*{|| code-block de impressao }*/)
	
	If(MV_PAR07=1)
		TRCell():New(oSection1,"DTPRIENT"		            ,     ,"Dt. Prim. Entrada"	   	,,10,.F.,/*{|| code-block de impressao }*/)
	EndIf

	TRCell():New(oSection1,"SLD_EST"            		,     ,"Saldo Est."	   		 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"SLD_VALOR"          		,     ,"Saldo Valor."		 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"VALOR_UNIT"             	,     ,"Valor Unit."		 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
		
	TRCell():New(oSection1,"MEDIA_6"		            ,     ,"M้dia 6 Meses"	   	 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MESES_ET6"		 			,	  ,"Estoque 6 Meses"     	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Q_EXCESSO_6"		    	,	  ,"Q. Excesso 6 Meses"   	,"@E 99,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"V_EXCESSO_6"		    	,	  ,"V. Excesso 6 Meses"   	,"@E 99,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"STATUS_6"		    		,	  ,"Status 6 Meses"    		,,35,.F.,/*{|| code-block de impressao }*/)

	TRCell():New(oSection1,"MEDIA_12"		            ,	  ,"M้dia 12 Meses"	   	 	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MESES_ET12"				    ,	  ,"Estoque 12 Meses"    	,"@E 999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"Q_EXCESSO_12"		    	,	  ,"Q. Excesso 12 Meses"    ,"@E 99,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"V_EXCESSO_12"		    	,	  ,"V. Excesso 12 Meses"    ,"@E 99,999,999.99",20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"STATUS_12"		    		,	  ,"Status 12 Meses"    	,,35,.F.,/*{|| code-block de impressao }*/)

	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function MontaSql(cMes)
	// Nesta fun็ใo ้ feito a montagem dos campos dinamicamente conforme a data que o usuแrio digita, pegando o m๊s anterior.

	
	//local cMes := val(cValToChar(month(mv_par06))) //Obtenho data que usuแrio colocou
	local cLinha:=""
	local cI:=1
		
	While (cI<=6 )
	if (cMes-cI=0)
			cLinha+= "B3_Q12+"
		elseif (cMes-cI=-1)
			cLinha+= "B3_Q11+"
		elseif (cMes-cI=-2)    
			cLinha+= "B3_Q10+"
		elseif (cMes-cI=-3)    
			cLinha+= "B3_Q09+"
		elseif (cMes-cI=-4)    
			cLinha+= "B3_Q08+"
		elseif (cMes-cI=-5)    
			cLinha+= "B3_Q07+"
		
		elseif (cMes-cI=11)    
			cLinha+= "B3_Q11+"	
		elseif (cMes-cI=10)    
			cLinha+= "B3_Q10+"	
		
		
		elseif (cMes-cI<-5)
			alert("Problema na fun็ใo MontaSql(), contate o TI.")		
		else
			cLinha+= "B3_Q0"+cValToChar(cMes-cI)+"+"
		endIf 
		cI:=cI+1
	EndDo
	cLinha:=SubStr(cLinha,1,Len(cLinha)-1)
Return cLinha

Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESSรO PARA A VARIAVEL oSection1
	local cMes := val(cValToChar(month(mv_par06))) //Obtenho data que usuแrio colocou
	Local cRetorno:= MontaSql(cMes)
	local nReal6:=0
	local nReal12:=0
	local nExValor6:=0
	local nExValor12:=0
	local nExQtde6:=0
	local nExQtde12:=0
	local cStatus6:=''
	local cStatus12:=''
	local dLanc:=''
	local dMv_par:=''
	local nDifMeses:=0
	local cPGrupo:=''
	local cPTipo:=''
	local cPDescGrupo:=''
	local cPDescTipo:=''

	Local nMediaAj6:=0
	Local nMediaAj12:=0

	cPTipo:=alltrim(StrTran(mv_par01,",","','"))
	cPGrupo:=alltrim(StrTran(mv_par02,",","','"))
	cPDescTipo:=alltrim(StrTran(mv_par04,",","','"))
	cPDescGrupo:=alltrim(StrTran(mv_par05,",","','"))

	cQuery := ""
	cQuery += "SELECT                                                                                                                              "
	cQuery += "B1_COD,                                                                                                                             "
	cQuery += "B1_DESC,                                                                                                                            "
	cQuery += "B1_TIPO,                                                                                                                            "
	cQuery += "B1_GRUPO,                                                                                                                           "
	cQuery += "B1_MSBLQL,                                                                                                                          "

	cQuery += "  (SELECT TOP 1																													   "
	cQuery += "   		sum(B9_QINI)B9_QINI																										   "
	cQuery += "   FROM																															   "
	cQuery += "   		SB9010 SB9																												   "
	cQuery += "   WHERE																															   "
	cQuery += "   		SB9.B9_COD = SB1.B1_COD																									   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																					   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.D_E_L_E_T_ <> '*'																									   "
	cQuery += "   		AND																														   "
	/*cQuery += "   		YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																				   "
	cQuery += "   		AND																														   "
	cQuery += "   		MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																				   "*/
	cQuery += "   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																						   "
	cQuery += "   GROUP BY B9_DATA																												   "
	cQuery += "   ORDER BY SB9.B9_DATA DESC																										   "
	cQuery += "  ) SLD_EST,																														   "

	cQuery += "			 (SELECT TOP 1																											   "
	cQuery += "			  		sum(B9_VINI1)B9_VINI1																							   "
	cQuery += "		      FROM																													   "
	cQuery += "		      		SB9010 SB9																										   "
	cQuery += "	          WHERE																													   "
	cQuery += "		      		SB9.B9_COD = SB1.B1_COD																							   "
	cQuery += "		      		AND																												   "
	cQuery += "		      		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																			   "
	cQuery += "		      		AND																												   "
	cQuery += "		      		SB9.D_E_L_E_T_ <> '*'																							   "
	cQuery += "   				AND																												   "
	/*cQuery += "   				YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																		   "
	cQuery += "   				AND																												   "
	cQuery += "   				MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																		   "*/
	cQuery += "			   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																				   "
	cQuery += "	          GROUP BY B9_DATA																										   "
	cQuery += "	          ORDER BY SB9.B9_DATA DESC																								   "
	cQuery += "			 ) SLD_VALOR,																											   "

	cQuery += "ROUND((("+cRetorno+")/6),4) MEDIA_6,																								   "
	//cQuery += "ROUND((((B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12)/12)),4) MEDIA_12, 					   "
	cQuery += "ROUND(((("+fGera11Mes(cMes)+")/11)),4) MEDIA_12, 					   "
	

	//AQUI CALCULO A MษDIA DE 6 MESES EM CIMA DA QUANTIDADE DE ESTOQUE , EM CIMA DELE, CRIEI UM CASE PARA CASO FOR 0 O DIVISOR NรO DAR ERRO DE DIVISรO POR ZERO
	cQuery += "  (CASE when ROUND((("+cRetorno+")/6),4) = 0 then																				   "
	cQuery += "  0																																   "
	cQuery += "  else																															   "

	cQuery += "  ROUND((SELECT TOP 1																											   "
	cQuery += "   		sum(B9_QINI)B9_QINI																										   "
	cQuery += "   FROM																															   "
	cQuery += "   		SB9010 SB9																												   "
	cQuery += "   WHERE																															   "
	cQuery += "   		SB9.B9_COD = SB1.B1_COD																									   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																					   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.D_E_L_E_T_ <> '*'																									   "
	cQuery += "   		AND																														   "
	/*cQuery += "   		YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																				   "
	cQuery += "   		AND																														   "
	cQuery += "   		MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																				   "*/
	cQuery += "   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																						   "
	cQuery += "   GROUP BY B9_DATA																												   "
	cQuery += "   ORDER BY SB9.B9_DATA DESC																										   "
	cQuery += "  ),4)/																															   "
	cQuery += "  ROUND((("+cRetorno+")/6),4)																									   "
	cQuery += "  end																															   "
	cQuery += ") MESES_ET6,																													   "

	//AQUI CALCULO A MษDIA DE 12 MESES EM CIMA DA QUANTIDADE DE ESTOQUE , EM CIMA DELE, CRIEI UM CASE PARA CASO FOR 0 O DIVISOR NรO DAR ERRO DE DIVISรO POR ZERO
	//cQuery += "   (CASE when ROUND(((B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12)/12),4) = 0 then  		   "
	cQuery += "   (CASE when ROUND((("+fGera11Mes(cMes)+")/11),4) = 0 then  		   "
	
	cQuery += "   0																																   "
	cQuery += "   else																															   "

	cQuery += "  ROUND((SELECT TOP 1																											   "
	cQuery += "   		sum(B9_QINI)B9_QINI																										   "
	cQuery += "   FROM																															   "
	cQuery += "   		SB9010 SB9																												   "
	cQuery += "   WHERE																															   "
	cQuery += "   		SB9.B9_COD = SB1.B1_COD																									   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																					   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.D_E_L_E_T_ <> '*'																									   "
	cQuery += "   		AND																														   "
	/*cQuery += "   		YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																				   "
	cQuery += "   		AND																														   "
	cQuery += "   		MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																				   "*/
	cQuery += "   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																						   "
	cQuery += "   GROUP BY B9_DATA																												   "
	cQuery += "   ORDER BY SB9.B9_DATA DESC																										   "
	cQuery += "  ),4)/																															   "
	
	//cQuery += "   ROUND(((B3_Q01+B3_Q02+B3_Q03+B3_Q04+B3_Q05+B3_Q06+B3_Q07+B3_Q08+B3_Q09+B3_Q10+B3_Q11+B3_Q12)/12),4)							   "
	cQuery += "   ROUND((("+fGera11Mes(cMes)+")/11),4)							   "
	

	cQuery += "   end																															   "
	cQuery += ") MESES_ET12,	  																											  	   "

	/*cQuery += "   (SELECT TOP (1)  																												   "
	cQuery += "  	C2_EMISSAO																													   "
	cQuery += "   FROM																															   "
	cQuery += "  	SC2010 SC2																													   "
	cQuery += "   WHERE																															   "
	cQuery += "  	SC2.C2_PRODUTO=SB1.B1_COD																									   "
	cQuery += "     AND SC2.D_E_L_E_T_ <> '*' "
	cQuery += "  	AND SC2.C2_FILIAL = '"+xFilial("SC2")+"'																					   "	
	cQuery += "   ORDER BY																														   "
	cQuery += "  	SC2.C2_EMISSAO ASC) C2_EMISSAO,																								   "*/

	cQuery += " (SELECT TOP 1 "
	cQuery += "  	SD3.D3_EMISSAO "
	cQuery += "  FROM "
	cQuery += "  	SD3010 SD3 "
	cQuery += "  WHERE "
	cQuery += "  	CAST(SD3.D3_TM AS INT) <= 499 "
	cQuery += "  	AND "
	cQuery += "  	SD3.D3_COD=SB1.B1_COD "
	cQuery += "  	AND "
	cQuery += "  	SD3.D3_FILIAL='"+xFilial("SD3")+"' "
	cQuery += "  	AND "
	cQuery += "  	SD3.D_E_L_E_T_<>'*' "
	cQuery += "  ORDER BY "																										   
	cQuery += "  	SD3.D3_EMISSAO ASC) D3_EMISSAO, "

	cQuery += "   (SELECT TOP(1)																												   "
	cQuery += "    D1_DTDIGIT																													   "
	cQuery += "    FROM																															   "
	cQuery += "     SD1010 SD1																													   "
	cQuery += "    WHERE																														   "
	cQuery += "     SD1.D1_COD = SB1.B1_COD																										   "
	cQuery += "     AND SD1.D_E_L_E_T_ <> '*' "
	cQuery += "  	AND SD1.D1_FILIAL = '"+xFilial("SD1")+"'																					   "	
	cQuery += "		AND D1_TIPO NOT IN ('D', 'B') "
	cQuery += "    ORDER BY																														   "
	cQuery += "     SD1.D1_DTDIGIT ASC)D1_DTDIGIT																								   "

	cQuery += "FROM                                                                                                                                "
	cQuery += " "+RetSqlName("SB1")+" SB1	                                                                                                       "
	cQuery += "INNER JOIN "+RetSqlName("SB2")+" SB2 ON                                                                                             "
	cQuery += "	SB2.B2_COD= SB1.B1_COD AND SB2.B2_FILIAL='"+xFilial("SB2")+"' AND SB2.D_E_L_E_T_<>'*'					                           "
	cQuery += "LEFT JOIN "+RetSqlName("SB3")+" SB3 ON                                                                                             "
	cQuery += "	SB3.B3_COD= SB1.B1_COD AND SB3.B3_FILIAL='"+xFilial("SB3")+"' AND SB3.D_E_L_E_T_<>'*'  						                       "
	cQuery += "WHERE                                                                                                                               "
	cQuery += "SB1.D_E_L_E_T_<>'*'                                                                                                                 "
	cQuery += "AND                                                                                                                                 "

	cQuery += "  (SELECT TOP 1																													   "
	cQuery += "   		sum(B9_QINI)B9_QINI																										   "
	cQuery += "   FROM																															   "
	cQuery += "   		SB9010 SB9																												   "
	cQuery += "   WHERE																															   "
	cQuery += "   		SB9.B9_COD = SB1.B1_COD																									   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																					   "
	cQuery += "   		AND																														   "
	cQuery += "   		SB9.D_E_L_E_T_ <> '*'																									   "
	cQuery += "   		AND																														   "
	/*cQuery += "   		YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																				   "
	cQuery += "   		AND																														   "
	cQuery += "   		MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																				   "*/
	cQuery += "   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																						   "
	cQuery += "   GROUP BY B9_DATA																												   "
	cQuery += "   ORDER BY SB9.B9_DATA DESC																										   "
	cQuery += "  )>0																															   "

	cQuery += "AND                                                                                                                                 "

	cQuery += "			 (SELECT TOP 1																											   "
	cQuery += "			  		sum(B9_VINI1)B9_VINI1																							   "
	cQuery += "		      FROM																													   "
	cQuery += "		      		SB9010 SB9																										   "
	cQuery += "	          WHERE																													   "
	cQuery += "		      		SB9.B9_COD = SB1.B1_COD																							   "
	cQuery += "		      		AND																												   "
	cQuery += "		      		SB9.B9_FILIAL = '"+xFilial("SB9")+"'																			   "
	cQuery += "		      		AND																												   "
	cQuery += "		      		SB9.D_E_L_E_T_ <> '*'																							   "
	cQuery += "   				AND																												   "
	/*cQuery += "   				YEAR(SB9.B9_DATA) <= '"+mv_par04+"'       																		   "
	cQuery += "   				AND																												   "
	cQuery += "   				MONTH(SB9.B9_DATA) <= '"+mv_par03+"'       																		   "*/
	cQuery += "   		SB9.B9_DATA<='"+DTOS(mv_par06)+"'																						   "
	cQuery += "	          GROUP BY B9_DATA																										   "
	cQuery += "	          ORDER BY SB9.B9_DATA DESC																								   "
	cQuery += "			 )>0																													   "

	if !Empty(mv_par01)
		cQuery += "AND																															   "
		cQuery += "SB1.B1_TIPO in('"+cPTipo+"')																									   "
	endif

	if !Empty(mv_par02)
		cQuery += "AND																															   "
		cQuery += "SB1.B1_GRUPO in('"+cPGrupo+"')								    															   "
	endif

	if !Empty(mv_par03)
		cQuery += "AND																															   "
		cQuery += "SB1.B1_COD ='"+mv_par03+"'																									   "
	endif

	if !Empty(mv_par04)
		cQuery += "AND																															   "
		cQuery += "SB1.B1_TIPO not in('"+cPDescTipo+"')																							   "
	endif

	if !Empty(mv_par05)
		cQuery += "AND																															   "
		cQuery += "SB1.B1_GRUPO not in('"+cPDescGrupo+"')								    													   "
	endif

	cQuery += "GROUP BY                                                                                                                            "
	//cQuery += "B1_COD,B1_DESC,B1_TIPO,B1_GRUPO,B3_Q01,B3_Q02,B3_Q03,B3_Q04,B3_Q05,B3_Q06,B3_Q07,B3_Q08,B3_Q09,B3_Q10,B3_Q11,B3_Q12,B3_MEDIA,B1_MSBLQL;       "
	cQuery += "B1_COD,B1_DESC,B1_TIPO,B1_GRUPO,"+REPLACE(fGera11Mes(cMes),"+",",")+",B3_MEDIA,B1_MSBLQL; "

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
			
		If oReport:Cancel()
			Exit
		ENDIF
				
		If(QRY->MEDIA_6<0)
			nMediaAj6:=0
		Else
			nMediaAj6:=QRY->MEDIA_6
		EndIf

		If(QRY->MEDIA_12<0)
			nMediaAj12:=0
		Else
			nMediaAj12:=QRY->MEDIA_12
		EndIf

		//REALIZAVEL  MESES
		If (round(QRY->SLD_EST,2)>(round(nMediaAj6,2)*6))
			nReal6:=round(nMediaAj6,2)*6
				
		else
			nReal6:=round(QRY->SLD_EST,2)
		endIf	
			
			//REALIZAVEL 12 MESES
		If (round(QRY->SLD_EST,2)>(round(nMediaAj12,2)*12))
			nReal12:=round(nMediaAj12,2)*12
		else
			nReal12:=round(QRY->SLD_EST,2)
		endIf	

		//Obtenho a data de lan็amento menor entre a D1_DTDIGIT e D3_EMISSAO
		If((!Empty(QRY->D1_DTDIGIT)) .and. (!Empty(QRY->D3_EMISSAO)))
			
			if(StoD(QRY->D1_DTDIGIT) < StoD(QRY->D3_EMISSAO))
				dLanc:=QRY->D1_DTDIGIT
			
			elseIf (StoD(QRY->D1_DTDIGIT)>StoD(QRY->D3_EMISSAO))
				dLanc:=QRY->D3_EMISSAO
			elseIf (StoD(QRY->D1_DTDIGIT)=StoD(QRY->D3_EMISSAO))
			    dLanc:=QRY->D3_EMISSAO
			endIf

		elseIf (!Empty(QRY->D1_DTDIGIT))
			dLanc:=QRY->D1_DTDIGIT
		elseIf (!Empty(QRY->D3_EMISSAO))
			dLanc:=QRY->D3_EMISSAO
		else
			dLanc:=''
		endIf
		
		//EXCESSO 6
		If(stod(dLanc)>FirstDate(DaySub(LastDate(MonthSub(mv_par06,1)),180)) .or. (dLanc==''))
			nExValor6:=0
			nExQtde6:=0
		Else
			nExValor6:=round(QRY->SLD_VALOR-((QRY->SLD_VALOR/QRY->SLD_EST)*nReal6),2) 
			nExQtde6:=round(nExValor6/(QRY->SLD_VALOR/QRY->SLD_EST),2)
		EndIf
		
		//EXCESSO 12
		If(stod(dLanc)>FirstDate(DaySub(LastDate(MonthSub(mv_par06,1)),360)).or. (dLanc==''))
			nExValor12:=0
			nExQtde12:=0
		Else
			nExValor12:=round(QRY->SLD_VALOR-((QRY->SLD_VALOR/QRY->SLD_EST)*nReal12),2) 
			nExQtde12:=round(nExValor12/(QRY->SLD_VALOR/QRY->SLD_EST),2)
		EndIf
			
		//STATUS 6 MESES
		If(stod(dLanc)>=FirstDate(DaySub(LastDate(MonthSub(mv_par06,1)),180)))

			cStatus6:= 'Lan็amento'
			
			ElseIf((nExQtde6>0) .And. (nMediaAj6>0) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And. ((RAt('99',QRY->B1_GRUPO)=0) .And. (RAt('9999',QRY->B1_GRUPO)=0)) .And. ((RAt('8888',QRY->B1_GRUPO)=0) .And. (cValToChar(QRY->B1_MSBLQL)<>'1')) .And. (dLanc<>'')) //Excesso maior que 0 e diferente de aproveitamento (AP)
			cStatus6:= 'Excesso'
				
			elseIf(((RAt('99',QRY->B1_GRUPO)<>0) .or. (RAt('9999',QRY->B1_GRUPO)<>0)) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And. ((RAt('8888',QRY->B1_GRUPO)=0) .And. (cValToChar(QRY->B1_MSBLQL)<>'1')) .And.(dLanc<>''))
				cStatus6:='Extinto/Inativo'
				
			elseif(((RAt('8888',QRY->B1_GRUPO)<>0) .or. (cValToChar(QRY->B1_MSBLQL)=='1')).And. (cValToChar(QRY->B1_TIPO) <>'AP') .And.(dLanc<>''))
				cStatus6:='Bloqueado'
				
			elseif((nMediaAj6=0) .and. (nExQtde6>0) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And.(dLanc<>''))//Nใo tem demanda e tem excesso 6 meses
				cStatus6:='C/Excesso. Deman. Zerada'
							
			elseif ((dLanc=='') .And. (cValToChar(QRY->B1_TIPO) <>'AP')) //Lan็amento sem entrada
							
				cStatus6:= 'Lan็amento'
													
			elseif((cValToChar(QRY->B1_TIPO) =='AP'))
				cStatus6:='Aproveitamento'
							
			else
				
				cStatus6:='Nใo gerou excesso'
					
		endif

		//STATUS 12 MESES
		If(stod(dLanc)>=FirstDate(DaySub(LastDate(MonthSub(mv_par06,1)),360)))
			
			cStatus12:= 'Lan็amento'
			
			ElseiF((nExQtde12>0) .And. (nMediaAj12>0) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And. ((RAt('99',QRY->B1_GRUPO)=0) .And. (RAt('9999',QRY->B1_GRUPO)=0)) .And. ((RAt('8888',QRY->B1_GRUPO)=0) .And. (cValToChar(QRY->B1_MSBLQL)<>'1')) .And. (dLanc<>'')) //Excesso maior que 0 e diferente de aproveitamento (AP)
				cStatus12:= 'Excesso'
				
			elseIf(((RAt('99',QRY->B1_GRUPO)<>0) .or. (RAt('9999',QRY->B1_GRUPO)<>0)) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And. ((RAt('8888',QRY->B1_GRUPO)=0) .And. (cValToChar(QRY->B1_MSBLQL)<>'1')) .And.(dLanc<>''))
				cStatus12:='Extinto/Inativo'
			
			elseif(((RAt('8888',QRY->B1_GRUPO)<>0) .or. (cValToChar(QRY->B1_MSBLQL)=='1')).And. (cValToChar(QRY->B1_TIPO) <>'AP') .And.(dLanc<>''))
				cStatus12:='Bloqueado'
			
			elseif((nMediaAj12=0) .and. (nExQtde12>0) .And. (cValToChar(QRY->B1_TIPO) <>'AP') .And.(dLanc<>''))//Nใo tem demanda e tem excesso 6 meses
				cStatus12:='C/Excesso. Deman. Zerada'
						
			elseif ((dLanc=='') .And. (cValToChar(QRY->B1_TIPO) <>'AP')) //Lan็amento sem entrada
							
				cStatus12:= 'Lan็amento'
												
			elseif((cValToChar(QRY->B1_TIPO) =='AP'))
				cStatus12:='Aproveitamento'
						
			else
				cStatus12:='Nใo gerou excesso'
		endif
		
		If(nExQtde6=0)
			nExValor6:=0
		EndIf

		If(nExQtde12=0)
			nExValor12:=0
		EndIf
				
		oSection1:CELL("B1_COD"):SetBlock({|| QRY-> B1_COD })
		oSection1:CELL("B1_DESC"):SetBlock({|| QRY-> B1_DESC })
		oSection1:CELL("B1_TIPO"):SetBlock({|| QRY-> B1_TIPO })
		oSection1:CELL("B1_GRUPO"):SetBlock({|| QRY-> B1_GRUPO 	})
		
		If(MV_PAR07=1)
		oSection1:CELL("DTPRIENT"):SetBlock({|| SmsDtComp(QRY-> B1_COD)	})
		EndIf

		oSection1:CELL("SLD_EST"):SetBlock({|| round(QRY->SLD_EST,2) })
		oSection1:CELL("SLD_VALOR"):SetBlock({|| round(QRY->SLD_VALOR,2) })
		oSection1:CELL("VALOR_UNIT"):SetBlock({|| round((QRY->SLD_VALOR/QRY->SLD_EST),2) })
		
		oSection1:CELL("MEDIA_6"):SetBlock({|| round(nMediaAj6,2)	})

		If(QRY->MEDIA_6<0)
			oSection1:CELL("MESES_ET6"):SetBlock({|| round(0,2) })
		Else
			oSection1:CELL("MESES_ET6"):SetBlock({|| round(QRY->MESES_ET6,2) })
		EndIf

		oSection1:CELL("Q_EXCESSO_6"):SetBlock({|| nExQtde6 })
		oSection1:CELL("V_EXCESSO_6"):SetBlock({|| nExValor6 })
		oSection1:CELL("STATUS_6"):SetBlock({|| cStatus6  })

		oSection1:CELL("MEDIA_12"):SetBlock({|| round(nMediaAj12,2) })
		
		If(QRY->MEDIA_12<0)
			oSection1:CELL("MESES_ET12"):SetBlock({|| round(0,2) })
		Else
			oSection1:CELL("MESES_ET12"):SetBlock({|| round(QRY->MESES_ET12,2) })
		EndIf

		oSection1:CELL("Q_EXCESSO_12"):SetBlock({|| nExQtde12 })
		oSection1:CELL("V_EXCESSO_12"):SetBlock({|| nExValor12 })
		oSection1:CELL("STATUS_12"):SetBlock({|| cStatus12 })

		oSection1:PrintLine()

		QRY->(dbSkip())

		//Reiniciar todas as variaveis para o pr๓ximo loop
		nReal6:=0
		nReal12:=0
		nExValor6:=0
		nExValor12:=0
		nExQtde6:=0
		nExQtde12:=0
		cStatus6:=''
		cStatus12:=''
		dLanc:=''
		dMv_par:=''
		nDifMeses:=0
	
	EndDo

oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Tipo de Produto"	 		,"","","mv_ch1","C",50,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Tipo de Produto"},{""},{""})
	U_XPutSx1(cPerg,"02","Grupo de Produto"  		,"","","mv_ch2","C",50,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Grupo de Produto"},{""},{""})
	//U_XPutSx1(cPerg,"03","Mes"	 	 			,"","","mv_ch3","C",2,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Mes"},{""},{""})
	//U_XPutSx1(cPerg,"04","Ano"	 	 			,"","","mv_ch4","C",4,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Ano"},{""},{""})
	U_XPutSx1(cPerg,"03","C๓d. Produto"	 	 		,"","","mv_ch3","C",15,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"C๓d. Produto"},{""},{""})    
	U_XPutSx1(cPerg,"04","Desc. Tipo de Produto"	,"","","mv_ch4","C",50,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Desc. Tipo de Produto"},{""},{""})
	U_XPutSx1(cPerg,"05","Desc. Grupo de Produto"	,"","","mv_ch5","C",50,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Desc. Grupo de Produto"},{""},{""}) 
	U_XPutSx1(cPerg,"06","Data"	 	 				,"","","mv_ch6","D",08,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Data"},{""},{""})
	U_xPutSx1(cPerg,"07","Dt. Prim. Entrada: "		,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED203    บAutor  ณWillian Wamser Rosa    บ Data ณ  08/04/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo copiada do fonte C2COMR01 para trazer a primeira dataบฑฑ
ฑฑบ          ณ de entrada do produto do parametro.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function SmsDtComp(xCodP)

	Local cQry := ""
	Local cPriData := ""
	
	cQry += "	SELECT D1_DTDIGIT EMISSAO, "
	cQry += "	        D1_COD PRODUTO "
	cQry += "	FROM "+Retsqlname('SD1')+" SD1 "
	cQry += "	        INNER JOIN "+Retsqlname('SF1')+" SF1 ON ( "
	cQry += "	                D1_DOC + D1_SERIE = F1_DOC + F1_SERIE "
	cQry += "	                AND "+RetSqlCond('SF1')+" "
	cQry += "	        ) "
	cQry += "	WHERE D1_COD = '"+xCodP+"' "
	cQry += "	        AND "+RetSqlCond('SD1')+" "
	cQry += "	        AND D1_TIPO NOT IN ('D', 'B') "
	cQry += "	     	AND D1_DTDIGIT<>'' "
	
	cQry += "	UNION ALL "

	cQry += "	SELECT SD3.D3_EMISSAO EMISSAO, "
	cQry += "	        SD3.D3_COD PRODUTO "
	cQry += "	FROM "+Retsqlname('SD3')+" SD3 "
	cQry += "	WHERE D_E_L_E_T_ <> '*' "
	cQry += "			AND CAST(SD3.D3_TM AS INT) <= 499 "	
	cQry += "	        AND SD3.D3_FILIAL = '"+xFilial("SD3")+"' "
	cQry += "	        AND SD3.D3_COD = '"+xCodP+"' "
	cQry += "	        AND SD3.D3_EMISSAO<>'' "
	cQry += "	ORDER BY EMISSAO "

	If ( SELECT("DTCOMP") ) > 0
		dbSelectArea("DTCOMP")
		DTCOMP->(dbCloseArea())
	EndIf

	cQry := ChangeQuery(cQry)
	TCQUERY cQry NEW ALIAS "DTCOMP"

	dbSelectArea("DTCOMP")
	DTCOMP->(dbGoTop())

	If DTCOMP->(!eof())
		cPriData := DTCOMP->EMISSAO
	Endif

	cPriData := substr(cPriData,7,2)+'/'+substr(cPriData,5,2)+'/'+substr(cPriData,1,4)

Return cPriData

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED203    บAutor  ณWillian Wamser Rosa    บ Data ณ  10/06/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo criada para gerar a m้dia de 11 meses removendo o m๊sบฑฑ
ฑฑบ          ณ da data atual.											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGera11Mes(cMes)

	Local cRetorno:=""
	Local i:=1

	While(i<=12)
	
		If(cMes<>i)
			If(Len(cValToChar(i))=1)
				cRetorno+= "B3_Q0"+cValToChar(i)+"+"
			ElseIf(Len(cValToChar(i))=2)
				cRetorno+= "B3_Q"+cValToChar(i)+"+"
			EndIf
		EndIf


		i+=1
	EndDO
	
	cRetorno:=SubStr(cRetorno,1,Len(cRetorno)-1)

Return cRetorno

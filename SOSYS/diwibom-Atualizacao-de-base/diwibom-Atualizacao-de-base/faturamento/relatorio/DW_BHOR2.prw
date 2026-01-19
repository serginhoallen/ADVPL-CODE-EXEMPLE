#include 'totvs.ch'
#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

/* ***********************************************************************
*********************** RELATÓRIO DE REEMBOLSO DE TTS ********************
**************************************************************************
***** DATA: 19/01/2015 ***************************************************
************************************************************************** */

/*
Data    Modificação

*/

// -------------------- FUNCAO PRINCIPAL
User Function DW_BHORA()
	
	cPerg   := "DW_BHORA"
	_ValidPerg()
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oSection1
	Local oBreak
	Local cTitulo:='Relatório de BANCO DE HORAS EXTRAS'
		
	oReport := TReport():New("DW_BHORA",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório ira imprimir os registros de Banco de Horas EXTRAS .")
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	//oReport:EndPage()
	
	oSection1 := TRSection():New(oReport,"Bancos Horas Extras",{""})
	oSection1:SetTotalInLine(.F.)
	
	//Colunas do relatório

/*	IF MV_PAR05 = 1
		TRCell():New(oSection1,"EVENTO"		    ,	,"EVENTO"   	,    					,08,, {|| ARQ->EVENTO						},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"DESCRICAO"	    ,	,"DESCRICAO"	    ,  					,20,, {|| ARQ->DESCRICAO				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"MATRICULA"		,	,"MATRICULA"  		,					,08,, {|| ARQ->MATRICULA 				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"FUNCIONARIO"	,	,"FUNCIONARIO"  		,				,20,, {|| ARQ->FUNCIONARIO  			},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"DATA"			,	,"DATA"  		,						,12,, {|| ARQ->DATA 						},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_50"		,	,"HORAS_50"	   	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_50					},"RIGHT" ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_100"		,	,"HORAS_100"  	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_100					},"RIGHT" ,,,,,,,,.F.)
	Else
		TRCell():New(oSection1,"DESCRICAO"	    ,	,"DESCRICAO"	    ,  					,20,, {|| ARQ->DESCRICAO				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"MATRICULA"		,	,"MATRICULA"  		,					,08,, {|| ARQ->MATRICULA 				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"FUNCIONARIO"	,	,"FUNCIONARIO"  		,				,20,, {|| ARQ->FUNCIONARIO  			},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_50"		,	,"HORAS_50"	   	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_50					},"RIGHT" ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_100"		,	,"HORAS_100"  	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_100					},"RIGHT" ,,,,,,,,.F.)
	Endif 
		

	TRFunction():New(oSection1:Cell("HORAS_50")   ,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
	TRFunction():New(oSection1:Cell("HORAS_100")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)	*/

Return oReport

// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1)

	IF MV_PAR05 = 1
		TRCell():New(oSection1,"EVENTO"		    ,	,"EVENTO"   	,    					,08,, {|| ARQ->EVENTO						},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"DESCRICAO"	    ,	,"DESCRICAO"	    ,  					,20,, {|| ARQ->DESCRICAO				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"MATRICULA"		,	,"MATRICULA"  		,					,08,, {|| ARQ->MATRICULA 				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"FUNCIONARIO"	,	,"FUNCIONARIO"  		,				,20,, {|| ARQ->FUNCIONARIO  			},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"DATA"			,	,"DATA"  		,						,12,, {|| ARQ->DATA 						},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_50"		,	,"HORAS_50"	   	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_50					},"RIGHT" ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_100"		,	,"HORAS_100"  	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_100					},"RIGHT" ,,,,,,,,.F.)
	Else
		TRCell():New(oSection1,"DESCRICAO"	    ,	,"DESCRICAO"	    ,  					,20,, {|| ARQ->DESCRICAO				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"MATRICULA"		,	,"MATRICULA"  		,					,08,, {|| ARQ->MATRICULA 				},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"FUNCIONARIO"	,	,"FUNCIONARIO"  		,				,20,, {|| ARQ->FUNCIONARIO  			},"LEFT"  ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_50"		,	,"HORAS_50"	   	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_50					},"RIGHT" ,,,,,,,,.F.)
		TRCell():New(oSection1,"HORAS_100"		,	,"HORAS_100"  	,"@E 999,999.99"  		,12,, {|| ARQ->HORAS_100					},"RIGHT" ,,,,,,,,.F.)
	Endif 
		
	IF MV_PAR06 = 1
		TRFunction():New(oSection1:Cell("HORAS_50")   ,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)
		TRFunction():New(oSection1:Cell("HORAS_100")	,NIL,"SUM",,,"@E 999,999,999.99",,.T.,.F.,,,)	
	Endif 

	IF MV_PAR05 = 1
	
		cQryAux := ""
	    cQryAux += " SELECT PI_PD AS EVENTO, P9_DESC AS DESCRICAO, PI_MAT AS MATRICULA, RA_NOME AS FUNCIONARIO, "        
	    cQryAux += "		CONVERT(DATE, PI_DATA) DATA, PI_QUANT AS QTD_ORIGINAL, PI_QUANTV AS QTD_CALCULADA,"      
	    cQryAux += "		CONVERT(INT, PI_QUANT)+ ((PI_QUANT-CONVERT(INT, PI_QUANT))/60*100) AS QUANTIDADE, "    
	    cQryAux += "		CASE WHEN  P9_DESC LIKE '%50%' THEN CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100) ELSE 0  END as HRC_50, "
	    cQryAux += "		CASE WHEN  P9_DESC LIKE '%100%' THEN CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100)  ELSE 0  END as HRC_100, "  

	    If  MV_PAR06 = 2
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%50%' THEN PI_QUANTV ELSE 0  END as HORAS_50, "
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%100%' THEN PI_QUANTV ELSE 0  END as HORAS_100 "
		Else
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%50%' THEN CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100) ELSE 0  END as HORAS_50, "
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%100%' THEN CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100)  ELSE 0  END as HORAS_100 "  
		Endif
	    cQryAux += "   FROM SPI010 A, SP9010 B, SRA010 C"        
	    cQryAux += "   WHERE A.D_E_L_E_T_ = '' "       
	    cQryAux += "     AND PI_DATA BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "    
	    cQryAux += "	 AND PI_PD = P9_CODIGO"       
	    cQryAux += "     AND PI_MAT BETWEEN '"+MV_PAR03+"' and '"+MV_PAR04+"' "
	    cQryAux += "	 AND B.D_E_L_E_T_ = ''"        
	    cQryAux += "	 AND (P9_DESC LIKE '%50%' OR P9_DESC LIKE '%100%') "        
	    cQryAux += "	 AND PI_MAT = RA_MAT"        
	    cQryAux += "	 AND C.D_E_L_E_T_ = ''"        
	    cQryAux += "ORDER BY PI_MAT, PI_DATA, P9_DESC"       
	
	ELSE
	
	 	cQryAux := ""
	 	cQryAux += "SELECT MAX(PI_MAT) AS MATRICULA, MAX(RA_NOME) AS FUNCIONARIO, MAX(P9_DESC) AS DESCRICAO, "
		cQryAux += "	   CASE WHEN P9_DESC LIKE '%50%' THEN SUM(CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100)) ELSE 0  END as HRC_50, "	
		cQryAux += "	   CASE WHEN P9_DESC LIKE '%100%' THEN SUM(CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100))  ELSE 0  END as HRC_100, "
	    If  MV_PAR06 = 2
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%50%' THEN SUM(PI_QUANTV) ELSE 0  END as HORAS_50, "
		    cQryAux += "		CASE WHEN  P9_DESC LIKE '%100%' THEN SUM(PI_QUANTV) ELSE 0  END as HORAS_100 "
		Else
		 	cQryAux += "	   CASE WHEN P9_DESC LIKE '%50%' THEN SUM(CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100)) ELSE 0  END as HORAS_50, "	
		 	cQryAux += "	   CASE WHEN P9_DESC LIKE '%100%' THEN SUM(CONVERT(INT, PI_QUANTV)+ ((PI_QUANTV-CONVERT(INT, PI_QUANTV))/60*100))  ELSE 0  END as HORAS_100 "
		Endif
	    cQryAux += "   FROM SPI010 A, SP9010 B, SRA010 C"        
	    cQryAux += "   WHERE A.D_E_L_E_T_ = '' "       
	    cQryAux += "     AND PI_DATA BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "    
	    cQryAux += "	 AND PI_PD = P9_CODIGO"       
	    cQryAux += "     AND PI_MAT BETWEEN '"+MV_PAR03+"' and '"+MV_PAR04+"' "
	    cQryAux += "	 AND B.D_E_L_E_T_ = ''"        
	    cQryAux += "	 AND (P9_DESC LIKE '%50%' OR P9_DESC LIKE '%100%') "        
	    cQryAux += "	 AND PI_MAT = RA_MAT"        
	    cQryAux += "	 AND C.D_E_L_E_T_ = '' "        
	    cQryAux += "  GROUP BY PI_MAT, P9_DESC "
	    cQryAux += "  ORDER BY PI_MAT, P9_DESC "
	    
    ENDIF
    
   	dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQryAux),"ARQ", .F., .T.)
	
	oReport:SetTitle("Relatório de banco de horas extras  Perído de "+DTOC(mv_par01)+ " ate "+ DTOC(mv_par02))
	oReport:SetMeter(ARQ->(LastRec()))
	
	oSection1:Init()
	oSection1:SetHeaderSection(.T.)
	
	dbselectarea("ARQ")
	DbGoTop()
	
	cMat := ARQ->MATRICULA
	
	nH50 := 0
	nH100 := 100
	While !eof ()
		
		If ARQ->MATRICULA <> cMat
			oReport:SkipLine(3)
		Endif
		
		oSection1:PrintLine()
		
		cMat := ARQ->MATRICULA
		
		nH50 += ARQ->HRC_50
		nH100 += ARQ->HRC_100
		
		dbselectarea("ARQ")
		dbskip()
		oReport:IncMeter()
		
	enddo
	
	
	IF MV_PAR06 = 2				
		oReport:SkipLine(2)
		linha := oReport:Row()
		oReport:PrintText("Total Horas 50 % : " + Transform(nH50, '@E 999,999.99')  ,linha,,,,,.T.)
		
		oReport:SkipLine(2)
		linha := oReport:Row()
		oReport:PrintText("Total Horas 100 % : " + Transform(nH100, '@E 999,999.99'),linha,,,,,.T.) 
	ENDIF

	dbselectarea("ARQ")
	DBCloseArea()
	
	oSection1:Finish()
	
	dbselectarea("TRA")
	DBCloseArea()
	
Return

//---------------------- PERGUNTAS

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	AADD(_aRegsPerg,{01,"Periodo de  	          ", 	"D", 8, 0, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{02,"Período até          	  ",	"D", 8, 0, "",   ""		, {},                           ""})
	AADD(_aRegsPerg,{03,"Matricula de             ",	"C", 6, 0, "",   "SRA"	, {},                           ""})
	AADD(_aRegsPerg,{04,"Matricula ATÉ            ",	"C", 6, 0, "",   "SRA"	, {},                           ""})
	AADD(_aRegsPerg,{05,"Analitico?    ",	"N",30, 0, "",   "   "	, {"Sim","Nao"}, })
	AADD(_aRegsPerg,{06,"Horas Centesimais?    ",	"N",30, 0, "",   "   "	, {"Sim","Nao"}, })

	U_ValPerg (cPerg, _aRegsPerg)
	
Return
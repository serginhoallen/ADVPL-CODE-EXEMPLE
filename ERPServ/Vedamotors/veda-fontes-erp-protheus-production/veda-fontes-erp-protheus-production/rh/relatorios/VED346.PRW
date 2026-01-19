#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED346    บAutor  ณWillian Wamser Rosa    บ Data ณ  07/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED346()
**********************
    Local oReport
    Local cPerg	:= 'VED346'
    
	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

    oReport:= ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
    Local oReport
    Local oSection1
     
    oReport := TReport():New('VED346',"Relat๓rio de dados do colaborador",,{|oReport| PrintReport(oReport)},"Relat๓rio de dados do colaborador")
    
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Relat๓rio de dados do colaborador",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabe็alho

	TRCell():New(oSection1,"TIPO    "	        ,"QRY","Tipo Contrato"          ,,6,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"MATRICULA"	        ,"QRY","Matrํcula"          ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOME"	            ,"QRY","Nome"               ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SITUACAO"	        ,"QRY","Situa็ใo"           ,,12,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CC"	                ,"QRY","C๓d. CC."           ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CENTRO_CUSTO"       ,"QRY","Desc. CC."          ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CPF"	            ,"QRY","CPF"                ,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_RG"	            ,"QRY","RG"                 ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_PIS"	            ,"QRY","C๓d. PIS"           ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RJ_CODCBO"	        ,"QRY","Cod. CBO"           ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_NUMCP"	        ,"QRY","Cart. Profis"       ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NASCIMENTO"	        ,"QRY","Dt. Nascimento"     ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ADMISSAO"	        ,"QRY","Dt. Admissใo"       ,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FUNCAO"	            ,"QRY","Fun็ใo"             ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TURNO"	            ,"QRY","Turno"              ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ENDERECO"	        ,"QRY","Endere็o"           ,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COMPL"	            ,"QRY","Complemento"        ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"BAIRRO"	            ,"QRY","Bairro"             ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CIDADE"	            ,"QRY","Cidade"             ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"UF"	                ,"QRY","UF"                 ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_MUNNASC"	        ,"QRY","Cidade Natural"     ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_NATURAL"        ,"QRY","UF Natural"          ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CEP"	            ,"QRY","CEP"                ,,8,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"FONE"	            ,"QRY","Telefone"           ,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PAI"	            ,"QRY","Nome Pai"           ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MAE"	            ,"QRY","Nome Mใe"           ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SEXO"	            ,"QRY","Sexo"               ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"EST_CIVIL"	        ,"QRY","Est. Civil"         ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Escolaridade"	    ,"QRY","Escolaridade"       ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Constr_Assis"	    ,"QRY","Const. Assis."      ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Constr_Confed"	    ,"QRY","Const. Confed."     ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"Constr_Sindical"    ,"QRY","Const. Sindical"    ,,6,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"RA_CODUNIC"     	,"QRY","Matricula E-Social" ,,20,.F.,/*{|| code-block de impressao }*/)
        
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""

    cQuery+= " SELECT "
    cQuery+= "     RA.RA_MAT AS MATRICULA, "
    cQuery+= "     RTRIM(RA.RA_NOME) AS NOME, "
    
    cQuery+= "     CASE "
    cQuery+= "         WHEN RA_SITFOLH = '' THEN 'NORMAL' "
    cQuery+= "         WHEN RA_SITFOLH = 'F' THEN 'FERIAS' "
    cQuery+= "         WHEN RA_SITFOLH = 'A' THEN 'AFASTADO' "
    cQuery+= "     END AS SITUACAO, "

    cQuery+= "     RA.RA_CC AS CC, "
    cQuery+= "     RTRIM(CT.CTT_DESC01) AS CENTRO_CUSTO, "
    cQuery+= "     SUBSTRING(RA.RA_CIC, 1, 3) + '.' + SUBSTRING(RA.RA_CIC, 4, 3) + '.' + SUBSTRING(RA.RA_CIC, 7, 3) + '-' + SUBSTRING(RA.RA_CIC, 10, 2) AS CPF, "
    cQuery+= "     RA.RA_NASC NASCIMENTO, "
    cQuery+= "     RA.RA_ADMISSA AS ADMISSAO, "
    cQuery+= "     RTRIM(RJ.RJ_DESC) AS FUNCAO, "
    cQuery+= "     RA.RA_TNOTRAB + ' - ' + R6.R6_DESC AS TURNO, "
    cQuery+= "     RTRIM(RA.RA_ENDEREC) AS ENDERECO, "
    cQuery+= "     RTRIM(RA.RA_COMPLEM) AS COMPL, "
    cQuery+= "     RTRIM(RA.RA_BAIRRO) AS BAIRRO, "
    cQuery+= "     RTRIM(RA.RA_MUNICIP) AS CIDADE, "
    cQuery+= "     RTRIM(RA.RA_ESTADO) AS UF, "
    cQuery+= "     RTRIM(RA.RA_MUNNASC) AS RA_MUNNASC, "
    cQuery+= "     RTRIM(RA.RA_NATURAL) AS RA_NATURAL, "
    cQuery+= "     SUBSTRING(RA.RA_CEP, 1, 5) + '-' + SUBSTRING(RA.RA_CEP, 6, 3) AS CEP, "
    cQuery+= "     RA.RA_TELEFON AS FONE, "
    cQuery+= "     RTRIM(RA.RA_PAI) AS PAI, "
    cQuery+= "     RTRIM(RA.RA_MAE) AS MAE, "
    cQuery+= "     RA.RA_SEXO AS SEXO, "
    cQuery+= "     RA.RA_ESTCIVI AS EST_CIVIL, "
    cQuery+= "     RJ.RJ_CODCBO, "
    cQuery+= "     RA.RA_NUMCP, "
    cQuery+= "     RA.RA_RG, "
    cQuery+= "     RA.RA_PIS, "
    cQuery+= "     X5.X5_DESCRI AS Escolaridade, "
    
    cQuery+= "     CASE "
    cQuery+= "         WHEN RA_ASSIST = '1' THEN 'SIM' "
    cQuery+= "         ELSE 'NAO' "
    cQuery+= "     END AS Constr_Assis, "
    
    cQuery+= "     CASE "
    cQuery+= "         WHEN RA_CONFED = '1' THEN 'SIM' "
    cQuery+= "         ELSE 'NAO' "
    cQuery+= "     END AS Constr_Confed, "
    
    cQuery+= "     CASE "
    cQuery+= "         WHEN RA_MENSIND = '1' THEN 'SIM' "
    cQuery+= "         ELSE 'NAO' "
    cQuery+= "     END AS Constr_Sindical, "
    cQuery+= "    RA_CODUNIC,"
    cQuery+= "    'CLT'  AS TIPO"
    
    cQuery+= " FROM "+RetSqlName("SRA")+" AS RA "
    cQuery+= "     INNER JOIN "+RetSqlName("SRJ")+" AS RJ ON RA.RA_CODFUNC = RJ.RJ_FUNCAO "
    cQuery+= "     INNER JOIN "+RetSqlName("CTT")+" AS CT ON RA.RA_CC = CT.CTT_CUSTO "
    cQuery+= "     INNER JOIN "+RetSqlName("SR6")+" AS R6 ON RA.RA_TNOTRAB = R6.R6_TURNO "
    cQuery+= "     INNER JOIN "+RetSqlName("SX5")+" AS X5 ON RA.RA_GRINRAI = X5.X5_CHAVE "
    cQuery+= "     AND X5.X5_TABELA = '26' "
    cQuery+= "     AND X5.X5_FILIAL = '"+xFilial("SX5")+"' "

    cQuery+= " WHERE (RA.D_E_L_E_T_ = '') "
    cQuery+= "     AND (RJ.D_E_L_E_T_ = '') "
    cQuery+= "     AND (CT.D_E_L_E_T_ = '') "
    cQuery+= "     AND (R6.D_E_L_E_T_ = '') "
    cQuery+= "     AND (RA.RA_SITFOLH <> 'D') "
    cQuery+= "     AND (RA.RA_DEMISSA = ' '  AND  RA_CATEFD IN ('101', '103') ) "
    cQuery+= "     AND (RA.RA_NOME NOT LIKE '%REINALDO%') "
    cQuery+= "     AND RA_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+= " UNION ALL"

    cQuery+= " 	SELECT Z51_MAT AS MATRICULA,"
    cQuery+= " 	       Z51_NOME AS NOME ,"
    cQuery+= " 		   'NORMAL' SITUACAO,"
    cQuery+= " 		   Z51_CC AS CC,"
    cQuery+= " 		   CTT_DESC01 AS CENTRO_CUSTO,"
    cQuery+= " 		   SUBSTRING(Z51_CIC, 1, 3) + '.' + SUBSTRING(Z51_CIC, 4, 3) + '.' + SUBSTRING(Z51_CIC, 7, 3) + '-' + SUBSTRING(Z51_CIC, 10, 2) AS CPF,"
    cQuery+= "            Z51_NASC NASCIMENTO,"
    cQuery+= " 		   Z51_ADMISS ADMISSAO,"
    cQuery+= " 		   RJ_DESC FUNCAO,"
    cQuery+= " 		   Z51_TNOTRA + ' - ' + R6.R6_DESC AS TURNO,"
    cQuery+= " 		   RTRIM(Z51_ENDERE) AS ENDERECO,"
    cQuery+= " 		   RTRIM(Z51_COMPLE) AS COMPL,"
    cQuery+= " 		   RTRIM(Z51_BAIRRO) AS BAIRRO,"
    cQuery+= " 		   RTRIM(Z51_NOMMUN) AS CIDADE,"
    cQuery+= " 		   RTRIM(Z51_ESTADO) AS UF,"
    cQuery+= " 		   'NรO CADASTRADO' AS RA_MUNNASC,"
    cQuery+= " 		   'NรO CADASTRADO'  AS RA_NATURAL,"
    cQuery+= " 	       SUBSTRING(Z51_CEP, 1, 5) + '-' + SUBSTRING(Z51_CEP, 6, 3) AS CEP,"
    cQuery+= " 		    Z51_TELEFO AS FONE,"
    cQuery+= " 		   RTRIM(Z51_PAI) AS PAI,"
    cQuery+= " 		   RTRIM(Z51_MAE) AS MAE,"
    cQuery+= " 		   Z51_SEXO AS SEXO,"
    cQuery+= " 		   Z51_ESTCIV AS EST_CIVIL, "
    cQuery+= " 		    RJ.RJ_CODCBO,"
    cQuery+= " 			'NรO CADASTRADO' RA_NUMCP,"
    cQuery+= " 			Z51_RG,"
    cQuery+= " 			 'NรO CADASTRADO' PIS,"
    cQuery+= " 			 'NรO CADASTRADO' AS Escolaridade,"
    cQuery+= " 			CASE  WHEN Z51_ASSIST = '1' THEN 'SIM' ELSE 'NAO' END AS Constr_Assis,"
    cQuery+= " 		    CASE  WHEN Z51_CONFED = '1' THEN 'SIM'  ELSE 'NAO'  END AS Constr_Confed, "
    cQuery+= " 			CASE  WHEN  Z51_MENSIN = '1' THEN 'SIM'  ELSE 'NAO'  END AS Constr_Sindical," 
    cQuery+= " 			'NรO CADASTRADO'  RA_CODUNIC,"
    cQuery+= "    'PJ'  AS TIPO"
	cQuery+= " FROM "+RetSqlName("Z51")+" Z51 "
	cQuery+= " LEFT OUTER JOIN "+RetSqlName("CTT")+" AS CT ON Z51_CC = CT.CTT_CUSTO AND CT.D_E_L_E_T_ =''"
	cQuery+= " LEFT OUTER JOIN "+RetSqlName("SRJ")+" AS RJ ON Z51_CODFUN = RJ.RJ_FUNCAO AND RJ.D_E_L_E_T_ =''"
	cQuery+= " LEFT OUTER JOIN "+RetSqlName("SR6")+" AS R6 ON Z51_TNOTRA = R6.R6_TURNO AND R6.D_E_L_E_T_ =''"
	cQuery+= " WHERE  Z51.D_E_L_E_T_ ='' "
      cQuery+= " AND Z51_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+= " ORDER BY MATRICULA "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
    
    TCSetField("QRY","TIPO","C")	
    TCSetField("QRY","MATRICULA","C")	     
    TCSetField("QRY","NOME","C")	          
    TCSetField("QRY","SITUACAO","C")	      
    TCSetField("QRY","CC","C")	            
    TCSetField("QRY","CENTRO_CUSTO","C")   
    TCSetField("QRY","CPF","C")	           
    TCSetField("QRY","RA_RG","C")	         
    TCSetField("QRY","RA_PIS","C")	  
    TCSetField("QRY","RJ_CODCBO","C")	     
    TCSetField("QRY","RA_NUMCP","C")	
    TCSetField("QRY","NASCIMENTO","D")	    
    TCSetField("QRY","ADMISSAO","D")	      
    TCSetField("QRY","FUNCAO","C")	        
    TCSetField("QRY","TURNO","C")	         
    TCSetField("QRY","ENDERECO","C")	      
    TCSetField("QRY","COMPL","C")	         
    TCSetField("QRY","BAIRRO","C")	        
    TCSetField("QRY","CIDADE","C")	        
    TCSetField("QRY","UF","C")	   
    TCSetField("QRY","RA_MUNNASC","C")	        
    TCSetField("QRY","RA_NATURAL","C")	              
    TCSetField("QRY","CEP","C")	           
    TCSetField("QRY","FONE","C")	          
    TCSetField("QRY","PAI","C")	           
    TCSetField("QRY","MAE","C")	           
    TCSetField("QRY","SEXO","C")	          
    TCSetField("QRY","EST_CIVIL","C")	     
    TCSetField("QRY","Escolaridade","C")	  
    TCSetField("QRY","Constr_Assis","C")	  
    TCSetField("QRY","Constr_Confed","C")	 
    TCSetField("QRY","Constr_Sindical","C")
    TCSetField("QRY","RA_CODUNIC","C")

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

    U_XPutSx1(cPerg,"01","Matrํcula inicial"  ,"","","mv_ch1","C",6,0,1,"G","","SRA","","","mv_par01","","","","","","","","","","","","","","","","",{"Matrํcula inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Matrํcula final"	  ,"","","mv_ch2","C",6,0,1,"G","","SRA","","","mv_par02","","","","","","","","","","","","","","","","",{"Matrํcula final"},{""},{""})
    
Return

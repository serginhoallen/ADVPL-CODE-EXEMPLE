#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED307    ºAutor  ³Willian Wamser Rosa    º Data ³  03/09/19º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED307()
**********************
    Local oReport
    Local cPerg	:= 'VED307'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED307',"Relatório de Manutenção Preventiva",,{|oReport| PrintReport(oReport)},"Relatório de Manutenção Preventiva")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeçalho

	
	TRCell():New(oSection1,"DT_APONTA"		    ,"QRY","Data Apont."	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DT_INI"		        ,"QRY","Data Inicial"	   	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DT_FIM"		        ,"QRY","Data Final"	   	    ,,07,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HR_INI"	            ,"QRY","Hora Inicial"   	,,14,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HR_FIM"		        ,"QRY","Hora Final"	   	    ,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"TEMPO"		        ,"QRY","Tempo Decorrido"	,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"COD_OPERAD"		    ,"QRY","Cód. Técnico"	  	,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NOME"	    	    ,"QRY","Nome Técnico"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COD_RECURSO"		,"QRY","Cód. Recurso"		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NOME_RECURSO"		,"QRY","Nome Recurso"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
    //consulta SQL

    cQuery += " SELECT "
    cQuery += "     H6.H6_DTAPONT AS DT_APONTA, "
    cQuery += "     H6.H6_DATAINI AS DT_INI, "
    cQuery += "     H6.H6_DATAFIN AS DT_FIM, "
    cQuery += "     H6.H6_HORAINI AS HR_INI, "
    cQuery += "     H6.H6_HORAFIN AS HR_FIM, "
    cQuery += "     H6.H6_TEMPO AS TEMPO, "
    cQuery += "     H6.H6_OPERADO AS COD_OPERAD, "
    cQuery += " ( "
    cQuery += "     SELECT "
    cQuery += "         TOP(1) RA_NOME "
    cQuery += "     FROM "
    cQuery += "         "+RetSqlName("SRA")+" "
    cQuery += "     WHERE "
    cQuery += "         RA_FILIAL = '01' "
    cQuery += "         AND RA_MAT = H6.H6_OPERADO "
    cQuery += "         AND D_E_L_E_T_ = ' ' "
    cQuery += " ) AS NOME, "
    cQuery += " H6.H6_RECURSO AS COD_RECURSO, "
    cQuery += " ( "
    cQuery += "     SELECT "
    cQuery += "         TOP(1) H1_DESCRI "
    cQuery += "     FROM "
    cQuery += "        "+RetSqlName("SH1")+" "
    cQuery += "     WHERE "
    cQuery += "         H1_CODIGO = H6.H6_RECURSO "
    cQuery += "     AND D_E_L_E_T_ = ' ' "
    cQuery += " ) AS NOME_RECURSO "
    cQuery += " FROM "
    cQuery += "     "+RetSqlName("SH6")+" H6 "
    cQuery += " WHERE "
    /*cQuery += "     H6.H6_RECURSO BETWEEN '      ' "
    cQuery += "     AND 'ZZZZZZ' "*/
    cQuery += "     H6_OP = ' ' "
    cQuery += "     AND H6.D_E_L_E_T_ = ' ' "
    cQuery += "     AND H6.H6_RECURSO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' " 
    cQuery += "     AND H6.H6_DATAFIN BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"' "
    cQuery += "     AND H6.H6_MOTIVO = 'MP' "
    cQuery += "     ORDER BY "
    cQuery += "     H6.H6_DTAPONT "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	TCSetField("QRY","DT_APONTA","D")
    TCSetField("QRY","DT_INI","D")
	TCSetField("QRY","DT_FIM","D")
	TCSetField("QRY","HR_INI","C")
	TCSetField("QRY","HR_FIM","C")
	TCSetField("QRY","TEMPO","C")   
	TCSetField("QRY","COD_OPERAD","C")  
    TCSetField("QRY","NOME","C")   
    TCSetField("QRY","COD_RECURSO","C")
	TCSetField("QRY","NOME_RECURSO","C")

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

	U_XPutSx1(cPerg,"01","Recurso Inicial"	 	 	,"","","mv_ch1","C",15,0,1,"G","","SH1","","","mv_par01","","","","","","","","","","","","","","","","",{"Recurso Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Recurso Final"	 	 	,"","","mv_ch2","C",15,0,1,"G","","SH1","","","mv_par02","","","","","","","","","","","","","","","","",{"Recurso Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Data Fim Inicial"	 	 	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Fim Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Data Fim Final"	 	 	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Fim Final"},{""},{""})
		
Return
#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED398    ºAutor  ³Willian Wamser Rosa    º Data ³  19/02/21º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED398()
**********************
Local oReport
Local cPerg	:= 'VED398'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED398',"Horas Extras por CC",,{|oReport| PrintReport(oReport)},"Horas Extras por CC")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Horas Extras por CC",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"PERIODO"	    ,"QRY","Periodo"	   	,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CC"	            ,"QRY","CC"	         	,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESCRICAO"		,"QRY","Descrição"	   	,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VERBA"		    ,"QRY","Verba"	   		,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HORAS"		    ,"QRY","Horas"	   	    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"VALOR"		    ,"QRY","Valor"	   	    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"SETOR"		    ,"QRY","Setor"	   	    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"STATUS"         ,"QRY","Status"     	,,20,.F.,/*{|| code-block de impressao }*/)
    
    TRFunction():New(oSection1:Cell("HORAS"),"HORAS","SUM",,,				            "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("VALOR"),"VALOR","SUM",,,		                    "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""
    //Local cVerba:=""

    //cVerba:=alltrim(StrTran(mv_par03,",","','"))
    
    cQuery+=" SELECT PERIODO, "
    cQuery+="     CC, "
    cQuery+="     DESCRICAO, "
    cQuery+="     VERBA, "
    cQuery+="     SUM(HORAS) HORAS, "
    cQuery+="     SUM(VALOR) VALOR, "
    cQuery+="     SETOR, "
    cQuery+="     STATUS "
    cQuery+=" FROM ( "
    cQuery+="         SELECT RD_PERIODO PERIODO, "
    cQuery+="             RD_CC CC, "
    cQuery+="             CTT_DESC01 DESCRICAO, "
    cQuery+="             RD_PD VERBA, "
    cQuery+="             SUM(RD_HORAS) AS HORAS, "
    cQuery+="             SUM(RD_VALOR) AS VALOR, "
    cQuery+="             CASE "
    cQuery+="                 WHEN RD_CC LIKE '1%' THEN 'ADM' "
    cQuery+="                 WHEN RD_CC LIKE '2%' THEN 'APOIO' "
    cQuery+="                 WHEN RD_CC LIKE '3%' "
    cQuery+="                 OR RD_CC LIKE '9%' THEN 'PRODUTIVO' "
    cQuery+="             END AS SETOR, "
    cQuery+="             STATUS = 'FECHADO' "
    cQuery+="         FROM "+RetSqlName("SRD")+" RD "
    cQuery+="             INNER JOIN "+RetSqlName("CTT")+" CTT ON RD_CC = CTT_CUSTO "
    cQuery+="             AND CTT.D_E_L_E_T_ = ' ' "
    cQuery+="             AND CTT_FILIAL = '"+xFilial("CTT")+"' "
    cQuery+="         WHERE RD.D_E_L_E_T_ = ' ' "
    cQuery+="         GROUP BY RD_CC, "
    cQuery+="             CTT_DESC01, "
    cQuery+="             RD_PD, "
    cQuery+="             RD_PERIODO "
    cQuery+="         UNION ALL "
    cQuery+="         SELECT RC_PERIODO PERIODO, "
    cQuery+="             RC_CC CC, "
    cQuery+="             CTT_DESC01 DESCRICAO, "
    cQuery+="             RC_PD VERBA, "
    cQuery+="             SUM(RC_HORAS) AS HORAS, "
    cQuery+="             SUM(RC_VALOR) AS VALOR, "
    cQuery+="             CASE "
    cQuery+="                 WHEN RC_CC LIKE '1%' THEN 'ADM' "
    cQuery+="                 WHEN RC_CC LIKE '2%' THEN 'APOIO' "
    cQuery+="                 WHEN RC_CC LIKE '3%' "
    cQuery+="                 OR RC_CC LIKE '9%' THEN 'PRODUTIVO' "
    cQuery+="                 ELSE 'VERIFICAR' "
    cQuery+="             END AS SETOR, "
    cQuery+="             STATUS = 'ABERTO' "
    cQuery+="         FROM "+RetSqlName("SRC")+" RC "
    cQuery+="             INNER JOIN "+RetSqlName("CTT")+" CTT ON RC_CC = CTT_CUSTO "
    cQuery+="             AND CTT.D_E_L_E_T_ = ' ' "
    cQuery+="             AND CTT_FILIAL = '"+xFilial("CTT")+"' "
    cQuery+="         WHERE RC.D_E_L_E_T_ = ' ' "
    cQuery+="         GROUP BY RC_CC, "
    cQuery+="             RC_PD, "
    cQuery+="             CTT_DESC01, "
    cQuery+="             RC_PERIODO "
    cQuery+="     ) AS TAB "
    cQuery+=" WHERE PERIODO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery+="     AND VERBA IN('105','253','107') "
    //cQuery+="     AND VERBA IN('"+cVerba+"') "
    cQuery+=" GROUP BY PERIODO, "
    cQuery+="     CC, "
    cQuery+="     DESCRICAO, "
    cQuery+="     SETOR, "
    cQuery+="     STATUS, "
    cQuery+="     VERBA "
    cQuery+=" ORDER BY PERIODO, "
    cQuery+="     SETOR "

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
            EndIf
                   
                oSection1:CELL("PERIODO"):SetBlock({|| QRY->PERIODO })
                oSection1:CELL("CC"):SetBlock({|| QRY->CC })
                oSection1:CELL("DESCRICAO"):SetBlock({|| QRY->DESCRICAO })
                oSection1:CELL("VERBA"):SetBlock({|| QRY->VERBA })
                oSection1:CELL("HORAS"):SetBlock({|| QRY->HORAS })
                oSection1:CELL("VALOR"):SetBlock({|| QRY->VALOR })
                oSection1:CELL("SETOR"):SetBlock({|| QRY->SETOR })
                oSection1:CELL("STATUS"):SetBlock({|| QRY->STATUS })
                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Período Inicial","","","mv_ch1","G",6,0,1,"C","","","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
    U_XPutSx1(cPerg,"02","Período Final","","","mv_ch2","G",6,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
	//U_XPutSx1(cPerg,"03","Verba","","","mv_ch3","G",50,0,1,"C","","","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""},{""})
Return

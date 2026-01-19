#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED350    ºAutor  ³Willian Wamser Rosa    º Data ³  19/08/20º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatório de totais de horas por funcionario por area.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED350()
    **********************
    Local oReport
    Local cPerg	:= 'VED350'

    fAjusteSx1(cPerg)

    if Pergunte(cPerg,.T.)
        oReport:= ReportDef()
        oReport:PrintDialog()
    Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED350',"Relatório de horas por funcionário e por catraca",,{|oReport| PrintReport(oReport)},"Relatório de horas por funcionário e por catraca")
    oReport:SetLandscape()
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Horarios",{"QRYVWPC"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeçalho

    TRCell():New(oSection1,"MATRICULA"	   ,,"Matricúla"   	  ,,20,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOME"		   ,,"Nome Completo"  ,,60,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DS_GRUPO"	   ,,"Grupo"	      ,,30,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DS_ORIGEM"	   ,,"Origem"	 	  ,,15,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DS_DESTINO"    ,,"Destino"	      ,,15,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DT_REQUISI"	   ,,"Data"	    	  ,,10,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HR_ENTRADA"	   ,,"Hr. Entrada"	  ,,15,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HR_SAIDA"	    ,,"Hr. Saída"	  ,,15,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TP_RELOGIO"	   ,,"Tempo Relógio",,15,.T.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TP_DECIMAL"	   ,,"Tempo Decimal"  ,,15,.T.,/*{|| code-block de impressao }*/)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1)
    Local cQuery:=""

    //Variabeis Totalizador Geral
    cHrTotRlg:="00:00"
    nHrTotDcm:=0.00

    cQuery += " SELECT "
    cQuery += "     MATRICULA, "
    cQuery += "     NOME, "
    cQuery += "     DS_GRUPO, "
    cQuery += "     DS_ORIGEM, "
    cQuery += "     DS_DESTINO, "
    cQuery += "     DT_REQUISI, "
    cQuery += "     HR_ENTRADA, "
    cQuery += "     HR_SAIDA, "
    cQuery += "     TP_RELOGIO, "
    cQuery += "     TP_DECIMAL "
    cQuery += " FROM "
    cQuery += "     VW_PONTO_CATRACA "
    cQuery += " WHERE "
    cQuery += "     HR_SAIDA IS NOT NULL "
    cQuery += "     AND "
    cQuery += "     MATRICULA='"+AllTrim(mv_par01)+"' "
    cQuery += "     AND "
    cQuery += "     CAST(CAST(DT_REQUISI AS VARCHAR(8)) AS DATE) BETWEEN CAST('"+dtos(mv_par02)+"' AS  DATE) AND CAST('"+dtos(mv_par03)+"' AS  DATE) "
    cQuery += " ORDER BY "
    cQuery += "     MONTH(DT_REQUISI) ASC, "
    cQuery += "     DAY(DT_REQUISI) ASC "

    If Select("QRYVWPC") > 0
        dbSelectARea("QRYVWPC")
        dbCloseArea()
    Endif

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYVWPC"
    cQuebra := ''
    oReport:SetMeter(RecCount())
    cQuebra := ""
    
    oSection1:Init()

    While QRYVWPC->(!Eof())

        If oReport:Cancel()
            Exit
        ENDIF

        oSection1:CELL("MATRICULA"):SetBlock({|| QRYVWPC->MATRICULA })
        oSection1:CELL("NOME"):SetBlock({|| QRYVWPC->NOME })
        oSection1:CELL("DS_GRUPO"):SetBlock({|| QRYVWPC->DS_GRUPO })
        oSection1:CELL("DS_ORIGEM"):SetBlock({|| QRYVWPC->DS_ORIGEM })
        oSection1:CELL("DS_DESTINO"):SetBlock({|| QRYVWPC->DS_DESTINO })
        oSection1:CELL("DT_REQUISI"):SetBlock({|| QRYVWPC->DT_REQUISI })
        oSection1:CELL("HR_ENTRADA"):SetBlock({|| QRYVWPC->HR_ENTRADA })
        oSection1:CELL("HR_SAIDA"):SetBlock({|| QRYVWPC->HR_SAIDA })
        oSection1:CELL("TP_RELOGIO"):SetBlock({|| QRYVWPC->TP_RELOGIO })
        oSection1:CELL("TP_DECIMAL"):SetBlock({|| QRYVWPC->TP_DECIMAL })

        oSection1:PrintLine()

        //Alimentação Totalizadores total geral
        cHrTotRlg:= (SomaHoras(cHrTotRlg, QRYVWPC->TP_RELOGIO))
        nHrTotDcm:=(nHrTotDcm+Val(StrTran(ALLTRIM(QRYVWPC->TP_DECIMAL),',','.')))

        QRYVWPC->(dbSkip())

    EndDo

    //Totalizador geral
    If(QRYVWPC->(Eof()))

        oSection1:CELL("MATRICULA"):SetBlock({|| "TOTALIZADOR FINAL: " })
        oSection1:CELL("NOME"):SetBlock({|| "" })
        oSection1:CELL("DS_GRUPO"):SetBlock({|| "" })
        oSection1:CELL("DS_ORIGEM"):SetBlock({|| "" })
        oSection1:CELL("DS_DESTINO"):SetBlock({|| "" })
        oSection1:CELL("DT_REQUISI"):SetBlock({|| "" })
        oSection1:CELL("HR_ENTRADA"):SetBlock({|| "" })
        oSection1:CELL("HR_SAIDA"):SetBlock({||"" })
        oSection1:CELL("TP_RELOGIO"):SetBlock({|| U_fMascHr(cHrTotRlg) })
        oSection1:CELL("TP_DECIMAL"):SetBlock({|| StrTran(cValToChar(nHrTotDcm),'.',',')})

        oSection1:PrintLine()

    EndIf

    oSection1:Finish()
    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
    **********************************

    U_XPutSx1(cPerg,"01","Matricula"	 	 	 			 ,"","","mv_ch1","C",6,0,1,"G","","SRA","","","mv_par01","","","","","","","","","","","","","","","","",{"Matricúla do funcionário"},{""},{""})
    //U_XPutSx1(cPerg,"02","Matricula até"	 	 			 ,"","","mv_ch2","C",6,0,1,"G","","SRA","","","mv_par02","","","","","","","","","","","","","","","","",{"Matricúla final de funcionário"},{""},{""})
    U_XPutSx1(cPerg,"02","Data Inicial"	         			 ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Emissão Inicial"},{""},{""})
    U_XPutSx1(cPerg,"03","Data Final"	         			 ,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Emissão Final"},{""},{""})
    //U_xPutSx1(cPerg,"05","Descontar Demitidos?" 			 ,"","","mv_ch5","N",1,0,1,"C","","","","","mv_par05","Sim","","","","Não","","","","","","","","","","","",{"Sim"},{"Não"})

Return
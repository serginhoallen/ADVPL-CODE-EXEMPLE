#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED372    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED372()
**********************
Local oReport
Local cPerg	:= 'VED372'

fAjusteSx1(cPerg)

If(Pergunte(cPerg,.T.))
    oReport:= ReportDef()
    oReport:PrintDialog()
Endif

Return

Static Function ReportDef()
    Local oReport
    Local oSection1

    oReport := TReport():New('VED372',"Conf. SPED Exporta็ใo",,{|oReport| PrintReport(oReport)},"Conf. SPED Exporta็ใo")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Lotes de producao",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    TRCell():New(oSection1,"NOTAFISCAL"	    ,"QRY","Nota"	   		    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TPDOC"		    ,"QRY","Tp. Doc."	   		    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DECLARACAO"		,"QRY","Declara็ใo"	   	        ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DTDECLARA"	    ,"QRY","Dt. Decl."	   	        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NAT_EXPORT"     ,"QRY","Nt. Exporta็ใo"	   	    ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"REGISTRO"		,"QRY","Registro"	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DTREGISTRO"		,"QRY","Dt. Registro"	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CONHECIMEN"		,"QRY","Conhecimento"	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DTCONHECIM"	    ,"QRY","Dt. Conhecimento"	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DTAVERBACA"	    ,"QRY","Dt. Averba็ใo"	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TPCONHECIM"	    ,"QRY","Tp. Conhecimento"	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MEMORANDO"	    ,"QRY","Memorando"	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"UFEMBARQU"	    ,"QRY","UF Embarque"	   	,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"LCEMBARQUE"	    ,"QRY","Lc. Embarque"	   	,,25,.F.,/*{|| code-block de impressao }*/)
    
    //TRFunction():New(oSection1:Cell("PRODUZIR"),"PRODUZIR","SUM",,,				 	"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)

    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)

    Local oSection1 := oReport:Section(1)
    Local cQuery := ""
  
    cQuery+=" SELECT CDL_DOC NOTAFISCAL, "
    cQuery+="   CASE "
    cQuery+="     WHEN CDL_INDDOC = '0' THEN 'DECLARAวรODEEXPORTAวรO' "
    cQuery+="     WHEN CDL_INDDOC = '1' THEN 'DECLARAวรOSIMPLIFICADADEEXPORTAวรO' "
    cQuery+="     WHEN CDL_INDDOC = '2' THEN 'DECLARAวรOฺNICADEEXPORTAวรO-DU-e' "
    cQuery+="   END TPDOC, "
    cQuery+="   CDL_NUMDE DECLARACAO, "
    cQuery+="   CDL_DTDE DTDECLARA, "
    cQuery+="   CASE "
    cQuery+="     WHEN CDL_NATEXP = '0' THEN 'EXPORTAวรODIRETA' "
    cQuery+="     WHEN CDL_NATEXP = '1' THEN 'EXPORTAวรOINDIRETA' "
    cQuery+="   END NAT_EXPORT, "
    cQuery+="   CDL_NRREG REGISTRO, "
    cQuery+="   CDL_DTREG DTREGISTRO, "
    cQuery+="   CDL_CHCEMB CONHECIMEN, "
    cQuery+="   CDL_DTCHC DTCONHECIM, "
    cQuery+="   CDL_DTAVB DTAVERBACA, "
    cQuery+="   X5_DESCRI TPCONHECIM, "
    cQuery+="   CDL_NRMEMO MEMORANDO, "
    cQuery+="   CDL_UFEMB UFEMBARQU, "
    cQuery+="   CDL_LOCEMB LCEMBARQUE "
    cQuery+=" FROM "+RetSqlName("CDL")+" CDL "
    cQuery+="   LEFT OUTER JOIN "+RetSqlName("SX5")+" ON X5_TABELA = 'SV' "
    cQuery+="   AND CDL_TPCHC = X5_CHAVE "
    cQuery+=" WHERE CDL.D_E_L_E_T_ <>'*' "
    cQuery+="   AND CDL_FILIAL = '"+xFilial("CDL")+"' "
    cQuery+="   AND CDL_DTDE BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="   AND CDL_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+=" GROUP BY CDL_DOC, "
    cQuery+="   CDL_INDDOC, "
    cQuery+="   CDL_NUMDE, "
    cQuery+="   CDL_NRMEMO, "
    cQuery+="   X5_DESCRI, "
    cQuery+="   CDL_UFEMB, "
    cQuery+="   CDL_LOCEMB, "
    cQuery+="   CDL_DTDE, "
    cQuery+="   CDL_NRREG, "
    cQuery+="   CDL_LOCEMB, "
    cQuery+="   CDL_DTAVB, "
    cQuery+="   CDL_DTCHC, "
    cQuery+="   CDL_CHCEMB, "
    cQuery+="   CDL_NATEXP, "
    cQuery+="   CDL_DTREG "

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
        //coloca os registros na tela
            
            If oReport:Cancel()
                Exit
            EndIf
    
                oSection1:CELL("NOTAFISCAL"):SetBlock({|| QRY->NOTAFISCAL })
                oSection1:CELL("TPDOC"):SetBlock({|| QRY->TPDOC })
                oSection1:CELL("DECLARACAO"):SetBlock({|| QRY->DECLARACAO })
                oSection1:CELL("DTDECLARA"):SetBlock({|| StoD(QRY->DTDECLARA) })
                oSection1:CELL("NAT_EXPORT"):SetBlock({|| QRY->NAT_EXPORT })
                oSection1:CELL("REGISTRO"):SetBlock({|| QRY->REGISTRO })
                oSection1:CELL("DTREGISTRO"):SetBlock({|| StoD(QRY->DTREGISTRO) })
                oSection1:CELL("CONHECIMEN"):SetBlock({|| QRY->CONHECIMEN })
                oSection1:CELL("DTCONHECIM"):SetBlock({|| StoD(QRY->DTCONHECIM) })
                oSection1:CELL("DTAVERBACA"):SetBlock({|| StoD(QRY->DTAVERBACA) })
                oSection1:CELL("TPCONHECIM"):SetBlock({|| QRY->TPCONHECIM })
                oSection1:CELL("MEMORANDO"):SetBlock({|| QRY->MEMORANDO })
                oSection1:CELL("UFEMBARQU"):SetBlock({|| QRY->UFEMBARQU })
                oSection1:CELL("LCEMBARQUE"):SetBlock({|| QRY->LCEMBARQUE })
                
                oSection1:PrintLine()

            QRY->(dbSkip())
            
        EndDo

        oSection1:Finish()

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Dt. Declarada Inicial","","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Declarada Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Declarada Final"  ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Declarada Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Documento Inicial"	,"","","mv_ch3","C",9,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Documento Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Documento Final"  	,"","","mv_ch4","C",9,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Documento Final"},{""},{""})
    /*U_XPutSx1(cPerg,"05","Pedido Inicial"	    ,"","","mv_ch5","C",6,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Pedido Final"  	    ,"","","mv_ch6","C",6,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Produto Inicial"	    ,"","","mv_ch7","C",15,0,1,"G","","SB1","","","mv_par07","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","Produto Final"  	    ,"","","mv_ch8","C",15,0,1,"G","","SB1","","","mv_par08","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})*/

Return

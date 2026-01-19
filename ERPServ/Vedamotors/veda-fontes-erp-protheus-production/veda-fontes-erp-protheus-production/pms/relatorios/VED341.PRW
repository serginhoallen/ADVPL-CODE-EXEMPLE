#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED341    บAutor  ณWillian Wamser    บ Data ณ  19/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de tabela de pedidos pendentes de produ็ใo       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED341()
**********************
    Local oReport
    Local cPerg	:= 'VED341'


    fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED341    บAutor  ณWillian Wamser    บ Data ณ  19/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
Local oSection3

oReport := TReport():New('VED341',"Relat๓rio de hist๓rico de projeto",'VED341',{|oReport| PrintReport(oReport)},"Relat๓rio de hist๓rico de projeto")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Hist๓rico",{"QRYZ15"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()
	
TRCell():New(oSection1,"Z15_CODPRO"		,"QRYZ15"		,"Projeto",/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"Z15_DESCRI"		,"QRYZ15"		,"Desc. Projeto",/*Picture*/,100,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 
TRCell():New(oSection1,"Z15_COORDE"		,"QRYZ15"		,"Coord.",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"AE8_DESCRI"		,"QRYZ15"		,"Nome Coord.",/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection1,"Z15_PRODUT"		,"QRYZ15"		,"Produto",/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection1,"B1_DESC"		,"QRYZ15"		,"Nome Produto.",/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"Z15_DEMAND"		,"QRYZ15"		,"Qtd. Demanda","@E 999,999,999.99",15,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"Z15_PRCOBJ"		,"QRYZ15"		,"Prc. Objetivo","@E 999,999,999.99",15,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"Z15_CLIENT"	    ,"QRYZ15"		,"Cliente",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"A1_NOME"		,"QRYZ15"		,"Desc. Cliente",/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

oSection1:SetTotalInLine(.F.)

oSection2 := TRSection():New(oReport,"Sub Consulta",{"QRYZ17"},/*Ordem*/,,,,,,.F.)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()


TRCell():New(oSection2,"Z17_SEQUEN"		,"QRYZ17"		,"Seq.",/*Picture*/,3,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"Z17_ETAPA"		,"QRYZ17"		,"C๓d. Etapa",/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"Z16_DESCRI"		,"QRYZ17"		,"Desc. Etapa",/*Picture*/,25,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"Z17_RECURS"		,"QRYZ17"		,"C๓d. Recurso",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"AE8_DESCRI"		,"QRYZ17"		,"Recurso",/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"Z17_COSUPR"		,"QRYZ17"		,"Sub Projeto",/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"Z15_DESCRI"		,"QRYZ17"		,"Desc. Sub Projeto",/*Picture*/,150,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

oSection2:SetTotalInLine(.F.)

oSection3 := TRSection():New(oReport,"Hist. Etapa",{"QRYZ19"},/*Ordem*/,,,,,,.T.)
oSection3:SetHeaderBreak()
//oSection3:SetHeaderSection(.T.)
oSection3:SetReadOnly()


TRCell():New(oSection3,"Z19_DTINI"		,"QRYZ19"		,"Data Inํcio",/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"Z19_HRINI"		,"QRYZ19"		,"Hora Inicํo",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"Z19_DTFIM"		,"QRYZ19"		,"Data Fim",/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"Z19_HRFIM"		,"QRYZ19"		,"Hora Fim",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"HORASTOTAIS"	,""		        ,"Horas Totais",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"Z19_RECURS"		,"QRYZ19"		,"Recurso",/*Picture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"AE8_DESCRI"		,"QRYZ19"		,"Nome Recurso",/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection3,"Z19_OBS2"		,"QRYZ19"		,"Observa็ใo",/*Picture*/,100,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

oSection3:SetTotalInLine(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED341    บAutor  ณWillian Wamser    บ Data ณ  19/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relat๓rio                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local oSection3 := oReport:Section(3)
Local cQueryZ15:=""
Local cQueryZ17 :=""
Local cQueryZ19 :=""

cQueryZ15 += " SELECT "
cQueryZ15 += "     Z15.Z15_CODPRO, "
cQueryZ15 += "     Z15.Z15_DESCRI, "
cQueryZ15 += "     Z15.Z15_COORDE, "
cQueryZ15 += "     AE8.AE8_DESCRI, "
//cQueryZ15 += "     Z15.Z15_PRODUT, "
//cQueryZ15 += "     SB1.B1_DESC, "
cQueryZ15 += "     Z15.Z15_DEMAND, "
cQueryZ15 += "     Z15.Z15_PRCOBJ, "
cQueryZ15 += "     Z15.Z15_CLIENT, "
cQueryZ15 += "     SA1.A1_NOME "
cQueryZ15 += " FROM "
cQueryZ15 += "     "+RetSqlName("Z15")+" Z15 "

cQueryZ15 += " INNER JOIN "+RetSqlName("AE8")+" AE8 ON  "
cQueryZ15 += "     AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
/*cQueryZ15 += " LEFT JOIN "+RetSqlName("SB1")+" SB1 ON  "
cQueryZ15 += "     SB1.B1_COD =Z15.Z15_PRODUT AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*' "*/
cQueryZ15 += " LEFT JOIN "+RetSqlName("SA1")+" SA1 ON  "
cQueryZ15 += "     SA1.A1_COD =Z15.Z15_CLIENT AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND SA1.D_E_L_E_T_<>'*' "

cQueryZ15 += " WHERE "
cQueryZ15 += "     Z15.Z15_FILIAL='"+xFilial("Z15")+"' "
cQueryZ15 += "     AND "
cQueryZ15 += "     Z15.Z15_CODPRO='"+mv_par01+"' "
cQueryZ15 += "     AND "
cQueryZ15 += "     Z15.D_E_L_E_T_<>'*' "

If Select("QRYZ15") > 0
	dbSelectARea("QRYZ15")
	dbCloseArea()
Endif

cQueryZ15 := ChangeQuery(cQueryZ15)
TCQUERY cQueryZ15 NEW ALIAS "QRYZ15"

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRYZ15")

oSection1:Init()

    While QRYZ15->(!Eof())

        If oReport:Cancel()
            Exit
        EndIf
        
        oSection1:CELL("Z15_CODPRO"):SetBlock({|| QRYZ15-> Z15_CODPRO })
        oSection1:CELL("Z15_DESCRI"):SetBlock({|| QRYZ15-> Z15_DESCRI })
        oSection1:CELL("Z15_COORDE"):SetBlock({|| QRYZ15-> Z15_COORDE })
        oSection1:CELL("AE8_DESCRI"):SetBlock({|| QRYZ15-> AE8_DESCRI 	})
        /*oSection1:CELL("Z15_PRODUT"):SetBlock({|| QRYZ15->Z15_PRODUT })
        oSection1:CELL("B1_DESC"):SetBlock({|| QRYZ15->B1_DESC })*/
        oSection1:CELL("Z15_DEMAND"):SetBlock({|| QRYZ15->Z15_DEMAND })
        oSection1:CELL("Z15_PRCOBJ"):SetBlock({|| QRYZ15->Z15_PRCOBJ	})
        oSection1:CELL("Z15_CLIENT"):SetBlock({|| QRYZ15->Z15_CLIENT })
        oSection1:CELL("A1_NOME"):SetBlock({|| QRYZ15->A1_NOME })
        
        oSection1:PrintLine()
        
        cQueryZ17 += " SELECT "
        cQueryZ17 += "   Z17.Z17_SEQUEN, "
        cQueryZ17 += "   Z17.Z17_ETAPA, "
        cQueryZ17 += "   Z16.Z16_DESCRI, "
        cQueryZ17 += "   Z17.Z17_RECURS, "
        cQueryZ17 += "   AE8.AE8_DESCRI, "
        cQueryZ17 += "   Z17.Z17_COSUPR, "
        cQueryZ17 += "   Z15.Z15_DESCRI, "
        cQueryZ17 += "   Z17.Z17_IDENTI "
        cQueryZ17 += " FROM "
        cQueryZ17 += " "+RetSqlName("Z17")+" Z17 "
        
        cQueryZ17 += "   INNER JOIN "+RetSqlName("AE8")+" AE8 ON  "
	    cQueryZ17 += "       AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
        
        cQueryZ17 += "   LEFT JOIN "+RetSqlName("Z15")+" Z15 ON  "
	    cQueryZ17 += "       Z15.Z15_CODPRO=Z17.Z17_COSUPR AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"'  "
        
        cQueryZ17 += "   LEFT JOIN "+RetSqlName("Z16")+" Z16 ON  "
	    cQueryZ17 += "       Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"'  "
        
        cQueryZ17 += " WHERE "
        cQueryZ17 += "   Z17.Z17_FILIAL='"+xFilial("Z17")+"' "
        cQueryZ17 += "   AND "
        cQueryZ17 += "   Z17.D_E_L_E_T_<>'*' "
        cQueryZ17 += "   AND "
        cQueryZ17 += "   Z17.Z17_CODPRO='"+QRYZ15->Z15_CODPRO+"' "
        cQueryZ17 += " ORDER BY CAST(Z17.Z17_SEQUEN AS INT) "

        If Select("QRYZ17") > 0
                dbSelectARea("QRYZ17")
                dbCloseArea()
        Endif

        cQueryZ17 := ChangeQuery(cQueryZ17)
        TCQUERY cQueryZ17 NEW ALIAS "QRYZ17"

        cQuebra := ''
        oReport:SetMeter(RecCount())
        
       
       
        While QRYZ17->(!Eof())
            oSection2:Init()          
            
            oSection2:CELL("Z17_SEQUEN"):SetBlock({|| QRYZ17-> Z17_SEQUEN })
            oSection2:CELL("Z17_ETAPA"):SetBlock({|| QRYZ17-> Z17_ETAPA	})
            oSection2:CELL("Z16_DESCRI"):SetBlock({|| QRYZ17-> Z16_DESCRI })
            oSection2:CELL("Z17_RECURS"):SetBlock({|| QRYZ17->Z17_RECURS })
            oSection2:CELL("AE8_DESCRI"):SetBlock({|| QRYZ17->AE8_DESCRI })
            oSection2:CELL("Z17_COSUPR"):SetBlock({|| QRYZ17->Z17_COSUPR })
            oSection2:CELL("Z15_DESCRI"):SetBlock({|| QRYZ17->Z15_DESCRI })
                        
            oSection2:PrintLine()
            oSection2:Finish()    
            cQueryZ19 += " SELECT "
            cQueryZ19 += "  Z19_DTINI, "
            cQueryZ19 += "  Z19_HRINI, "
            cQueryZ19 += "  Z19_DTFIM, "
            cQueryZ19 += "  Z19_HRFIM, "
            cQueryZ19 += "  Z19_RECURS, "
            cQueryZ19 += "  AE8.AE8_DESCRI, "
            cQueryZ19 += "  Z19_OBS2 "
            cQueryZ19 += " FROM "
            cQueryZ19 += "  "+RetSqlName("Z19")+" Z19 "
            cQueryZ19 += "      INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
            cQueryZ19 += "          AE8.AE8_RECURS=Z19.Z19_RECURS AND AE8.AE8_FILIAL ='"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
            cQueryZ19 += " WHERE "
            cQueryZ19 += "  Z19_IDEETA = '"+QRYZ17->Z17_IDENTI+"' "
            
            If Select("QRYZ19") > 0
                dbSelectARea("QRYZ19")
                dbCloseArea()
             Endif

            cQueryZ19 := ChangeQuery(cQueryZ19)
            TCQUERY cQueryZ19 NEW ALIAS "QRYZ19"

            cQuebra := ''
            oReport:SetMeter(RecCount())
            //oSection2:Finish()
            oSection3:Init()

            While QRYZ19->(!Eof())
                       
                oSection3:CELL("Z19_DTINI"):SetBlock({|| STOD(QRYZ19-> Z19_DTINI) })
                oSection3:CELL("Z19_HRINI"):SetBlock({|| QRYZ19-> Z19_HRINI	})
                oSection3:CELL("Z19_DTFIM"):SetBlock({|| STOD(QRYZ19-> Z19_DTFIM) })
                oSection3:CELL("Z19_HRFIM"):SetBlock({|| QRYZ19->Z19_HRFIM })
                oSection3:CELL("HORASTOTAIS"):SetBlock({|| U_fMascHr(SubHoras(QRYZ19->Z19_HRFIM,QRYZ19-> Z19_HRINI)) })
                oSection3:CELL("Z19_RECURS"):SetBlock({|| QRYZ19->Z19_RECURS })
                oSection3:CELL("AE8_DESCRI"):SetBlock({|| QRYZ19->AE8_DESCRI })
                oSection3:CELL("Z19_OBS2"):SetBlock({|| QRYZ19->Z19_OBS2 })
                        
                oSection3:PrintLine()
            
                QRYZ19->(dbSkip())
                
            EndDo
            cQueryZ19:=""
            oSection3:Finish()
            QRYZ17->(dbSkip())
            
        EndDo
        cQueryZ17:=""
        QRYZ15->(dbSkip())
        
    
    End
    
    oSection1:Finish()
    oReport:IncMeter()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED341    บAutor  ณWillian Wamser    บ Data ณ  19/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfigura็ใo das perguntas do relat๓rio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","C๓digo do Projeto"			,"","","mv_ch1","C",8,0,1,"G","","Z15","","","mv_par01","","","","","","","","","","","","","","","","",{"C๓digo do Projeto"},{""},{""})

Return

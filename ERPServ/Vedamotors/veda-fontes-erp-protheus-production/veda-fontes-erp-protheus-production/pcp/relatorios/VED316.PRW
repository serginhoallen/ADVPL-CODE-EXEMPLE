#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED316    บAutor  ณWillian Wamser    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de tabela de pedidos pendentes de produ็ใo       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED316()
**********************
    Local oReport
    Local cPerg	:= 'VED316'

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
ฑฑบPrograma  ณVED316    บAutor  ณWillian Wamser    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
oReport := TReport():New('VED316',"Relatorio de tabela de pedidos pendentes de produ็ใo",'VED316',{|oReport| PrintReport(oReport)},"Relatorio de Pedidos Pendentes da Produ็ใo")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Consulta",{"QRY"},/*Ordem*/)
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()


	//C9_PRODUTO, B1_DESC,B1_GRUPO,SUM(C9_QTDLIB) C9_QTDLIB ,B2_QATU ,B2_RESERVA,(B2_QATU-B2_RESERVA) AS DISPONIVEL, (B2_QATU-B2_RESERVA)-(SUM(C9_QTDLIB)) AS PRODUZIR,COD_RECURSO,RECURSO
TRCell():New(oSection1,"C9_PRODUTO"		,"QRY"		,"C๓d. Produto",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"B1_DESC"		,"QRY"		,"Desc. Produto",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 
TRCell():New(oSection1,"B1_GRUPO"		,"QRY"		,"Grupo",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"C9_QTDLIB"		,"QRY"		,"Qtde. Lib.",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"B2_QATU"		,"QRY"		,"Qtde. Atu.",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"B2_RESERVA"		,"QRY"		,"Qtde. Reservada",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"DISPONIVEL"		,"QRY"		,"Saldo Disponivel",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"PRODUZIR"		,"QRY"		,"Saldo Produzir",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"COD_RECURSO"	,"QRY"		,"C๓d. Recurso",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection1,"RECURSO"		,"QRY"		,"Desc. Recurso",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

oSection1:SetTotalInLine(.F.)

/*"COD_PA")
"B1_DESC")
"OPERACAO")
"G2_DESC01"
"B1_GRUPO")
"C9_QTDLIB"
"B2_QATU")
"B2_RESERVA
"DISPONIVEL
"PRODUZIR")*/
oSection2 := TRSection():New(oReport,"Sub Consulta",{"QRYOP"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

//TRCell():New(oSection2,"COD_PA"		    ,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection2,"B1_DESC"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 
//TRCell():New(oSection2,"OPERACAO"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"G2_DESC01"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"B1_GRUPO"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"C9_QTDLIB"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"B2_QATU"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"B2_RESERVA"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"DISPONIVEL"	    ,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
//TRCell():New(oSection2,"PRODUZIR"		,"QRYOP"		,,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

//TRCell():New(oSection2,"COD_PA"		    ,"QRYOP"		,"C๓d. Produto",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
//TRCell():New(oSection2,"B1_DESC"		,"QRYOP"		,"Desc. Produto",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) 
TRCell():New(oSection2,"OPERACAO"		,"QRYOP"		,"Opera็ใo",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"G2_DESC01"		,"QRYOP"		,"Desc. Opera็ใo",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B1_GRUPO"		,"QRYOP"		,"Grupo",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"C9_QTDLIB"		,"QRYOP"		,"Qtde. Lib.",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B2_QATU"		,"QRYOP"		,"Saldo Disponivel",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B2_RESERVA"		,"QRYOP"		,"Saldo Produzir",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"DISPONIVEL"	    ,"QRYOP"		,"Qtde. Disponivel",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"PRODUZIR"		,"QRYOP"		,"Qtde. Produzir",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

oSection2:SetTotalInLine(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED316    บAutor  ณWillian Wamser    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relat๓rio                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local cQueryOp :=''

cQuery := ""
cQuery += " SELECT C9_PRODUTO, B1_DESC,B1_GRUPO,SUM(C9_QTDLIB) C9_QTDLIB ,B2_QATU ,B2_RESERVA,(B2_QATU-B2_RESERVA) AS DISPONIVEL, (B2_QATU-B2_RESERVA)-(SUM(C9_QTDLIB)) AS PRODUZIR,  " 
cQuery += "CASE WHEN B1_TIPO <> 'ME' THEN (SELECT TOP 1 H1_CODIGO FROM SG2010 G2 (NOLOCK) INNER JOIN SH1010 H1 ON H1_CODIGO=G2_RECURSO WHERE G2.D_E_L_E_T_ = ' ' AND H1.D_E_L_E_T_ = ' ' AND G2_OPERAC LIKE 'X%' AND G2.G2_PRODUTO=C9_PRODUTO AND G2_CODIGO = B1_OPERPAD GROUP BY H1_CODIGO) WHEN B1_TIPO = 'ME' THEN 'ME' END COD_RECURSO,"
cQuery += "CASE WHEN B1_TIPO <> 'ME' THEN (SELECT TOP 1 H1_DESCRI FROM SG2010 G2 (NOLOCK) INNER JOIN SH1010 H1 ON H1_CODIGO=G2_RECURSO WHERE G2.D_E_L_E_T_ = ' ' AND H1.D_E_L_E_T_ = ' ' AND G2_OPERAC LIKE 'X%' AND G2.G2_PRODUTO=C9_PRODUTO AND G2_CODIGO = B1_OPERPAD  GROUP BY H1_DESCRI)"
cQuery += "WHEN B1_TIPO  = 'ME' THEN 'PRODUTO ME' ELSE  'VER' END RECURSO"
cQuery += " FROM "+RetSqlName("SC9")+"  (NOLOCK) "
cQuery += " 	INNER JOIN "+RetSqlName("SB2")+" SB2 (NOLOCK)  ON B2_FILIAL=C9_FILIAL AND B2_COD=C9_PRODUTO AND B2_LOCAL=C9_LOCAL AND SB2.D_E_L_E_T_<>'*'  "
cQuery += " 	INNER JOIN "+RetSqlName("SC6")+" SC6 (NOLOCK)  ON C6_FILIAL=C9_FILIAL AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM AND SC6.D_E_L_E_T_<>'*' "
cQuery += " 	INNER JOIN "+RetSqlName("SF4")+" SF4 (NOLOCK)  ON F4_FILIAL = '"+xFilial("SF4")+"' AND F4_CODIGO=C6_TES AND F4_ESTOQUE='S' AND SF4.D_E_L_E_T_<>'*'  "
cQuery += " 	INNER JOIN "+RetSqlName("SB1")+" SB1 (NOLOCK)  ON B1_FILIAL='"+xFilial("SF4")+"' AND B1_COD=C9_PRODUTO AND SB1.D_E_L_E_T_<>'*'  "
cQuery += " 	INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK)  ON C5_FILIAL=C9_FILIAL AND C5_NUM=C9_PEDIDO  AND SC5.D_E_L_E_T_<>'*' "
cQuery += " 	INNER JOIN "+RetSqlName("SA1")+" SA1 (NOLOCK)  ON A1_FILIAL='"+xFilial("SF4")+"' AND A1_COD=C5_CLIENTE AND A1_LOJA=C5_LOJACLI AND SA1.D_E_L_E_T_<>'*'  "
cQuery += " 	INNER JOIN "+RetSqlName("SX5")+" SX5 (NOLOCK)  ON X5_FILIAL='"+xFilial("SX5")+"'  AND X5_TABELA='ZY' AND X5_DESCSPA=A1_CTAREC AND X5_CHAVE BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' AND SX5.D_E_L_E_T_<>'*' "
cQuery += " WHERE "
cQuery += " 	C9_FILIAL='"+xFilial("SC9")+"' AND C9_BLEST<>' ' AND C9_NFISCAL=' ' AND C9_BLCRED=' ' AND "
cQuery += " 	C6_ENTREG BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' AND "
cQuery += " 	C6_CLI BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' AND "
cQuery += " 	C6_PRODUTO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' AND "
cQuery += " 	SC9010.D_E_L_E_T_<>'*' " 

cQuery += " 	GROUP BY C9_PRODUTO, B1_DESC,B2_QATU,B2_RESERVA,B2_SALPEDI,B1_OPERPAD,B1_TIPO,B1_GRUPO "
If mv_par07==1
	cQuery += " 	HAVING (B2_QATU-B2_RESERVA)-(SUM(C9_QTDLIB)) < '0' "
ElseIf mv_par07==2
	cQuery += " 	HAVING (B2_QATU-B2_RESERVA)-(SUM(C9_QTDLIB)) < '0'  "
Endif
       
cQuery += " ORDER BY C9_PRODUTO  "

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
        
        //C9_PRODUTO, B1_DESC,B1_GRUPO,SUM(C9_QTDLIB) C9_QTDLIB ,B2_QATU ,B2_RESERVA,(B2_QATU-B2_RESERVA) AS DISPONIVEL, (B2_QATU-B2_RESERVA)-(SUM(C9_QTDLIB)) AS PRODUZIR,COD_RECURSO,RECURSO
        oSection1:CELL("C9_PRODUTO"):SetBlock({|| QRY-> C9_PRODUTO })
        oSection1:CELL("B1_DESC"):SetBlock({|| QRY-> B1_DESC })
        oSection1:CELL("B1_GRUPO"):SetBlock({|| QRY-> B1_GRUPO })
        oSection1:CELL("C9_QTDLIB"):SetBlock({|| QRY-> C9_QTDLIB 	})
        oSection1:CELL("B2_QATU"):SetBlock({|| QRY->B2_QATU })
        oSection1:CELL("B2_RESERVA"):SetBlock({|| QRY->B2_RESERVA })
        oSection1:CELL("DISPONIVEL"):SetBlock({|| QRY->DISPONIVEL })
        oSection1:CELL("PRODUZIR"):SetBlock({|| QRY->PRODUZIR	})
        oSection1:CELL("COD_RECURSO"):SetBlock({|| QRY->COD_RECURSO })
        oSection1:CELL("RECURSO"):SetBlock({|| QRY->RECURSO })
        
        oSection1:PrintLine()
        
        cQueryOp += " SELECT "
        cQueryOp += "       G2_PRODUTO AS COD_PA, "
        cQueryOp += "       ' ' AS  B1_DESC,  "
        cQueryOp += " 		G2_OPERAC OPERACAO, "
        cQueryOp += "       G2_DESC01, "
        cQueryOp += "      	B1_GRUPO, " 
        cQueryOp += " 		0 AS C9_QTDLIB, "
        cQueryOp += " 		0 AS B2_QATU, "
        cQueryOp += " 		0 AS B2_RESERVA, "
        cQueryOp += " 		0 AS DISPONIVEL, "
        cQueryOp += " 		0 AS PRODUZIR "
        cQueryOp += " FROM SG2010 G2  INNER JOIN SB1010 B1 ON B1_COD = G2_PRODUTO AND B1_FILIAL = ' ' AND B1.D_E_L_E_T_ = ' ' "
        cQueryOp += " WHERE G2.D_E_L_E_T_ = ' ' AND G2_FILIAL =' ' AND G2_PRODUTO = '"+QRY->C9_PRODUTO+"'  "

        If Select("QRYOP") > 0
                dbSelectARea("QRYOP")
                dbCloseArea()
        Endif

        cQueryOp := ChangeQuery(cQueryOp)
        TCQUERY cQueryOp NEW ALIAS "QRYOP"

        cQuebra := ''
        oReport:SetMeter(RecCount())
        
        oSection2:Init()

        While QRYOP->(!Eof())

           
            /*oSection2:CELL("COD_PA"):SetBlock({|| QRYOP-> COD_PA })
            oSection2:CELL("B1_DESC"):SetBlock({|| QRYOP-> B1_DESC })*/
            oSection2:CELL("OPERACAO"):SetBlock({|| QRYOP-> OPERACAO })
            oSection2:CELL("G2_DESC01"):SetBlock({|| QRYOP-> G2_DESC01	})
            oSection2:CELL("B1_GRUPO"):SetBlock({|| QRYOP->B1_GRUPO })
            oSection2:CELL("C9_QTDLIB"):SetBlock({|| QRYOP->C9_QTDLIB })
            oSection2:CELL("B2_QATU"):SetBlock({|| QRYOP->B2_QATU })
            oSection2:CELL("B2_RESERVA"):SetBlock({|| QRYOP->B2_RESERVA	})
            oSection2:CELL("DISPONIVEL"):SetBlock({|| QRYOP->DISPONIVEL })
            oSection2:CELL("PRODUZIR"):SetBlock({|| QRYOP->PRODUZIR })
            
            oSection2:PrintLine()
            
            QRYOP->(dbSkip())
        

        EndDo
        
        QRY->(dbSkip())
        oSection2:Finish()
    
          

    End
    
    oSection1:Finish()
    oReport:IncMeter()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED316    บAutor  ณWillian Wamser    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfigura็ใo das perguntas do relat๓rio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Entrega De"			,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Entrega De"},{""},{""})
U_XPutSx1(cPerg,"02","Entrega Ate"			,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Entrega Ate"},{""},{""})
U_XPutSx1(cPerg,"03","Cliente de"	   		,"","","mv_ch3","C",6,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente de"},{""},{""})
U_XPutSx1(cPerg,"04","Cliente Ate"	   		,"","","mv_ch4","C",6,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Ate"},{""},{""})
U_XPutSx1(cPerg,"05","Produto de    "	   	,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto de"},{""},{""})
U_XPutSx1(cPerg,"06","Produto Ate    "	   	,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Ate"},{""},{""})
U_xPutSx1(cPerg,"07","Filtro Saldo"			,"","","mv_ch1","N",01,0,1,"C","",""	,"","","mv_par07","Sem Saldo","","","","Sem Saldo e sem OP","","","Sem Filtro (Todos)","","","","","","","","",{"Define se lista pedidos com"},{"produtos importados"},{"Sem Filtro=Mostra TODOS os pedidos"})
U_xPutSx1(cPerg,"08","Mercado de Venda De"	,"","","mv_ch8","C",06,0,1,"G","","ZY","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe o Mercado Inicial "},{""},{""})
U_xPutSx1(cPerg,"09","Mercado de Venda Ate"	,"","","mv_ch9","C",06,0,1,"G","","ZY","","","mv_par09","","","","","","","","","","","","","","","","",{"Informe o Mercado Final"},{""},{""})


Return
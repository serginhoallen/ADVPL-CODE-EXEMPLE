#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED462    บAutor  ณWillian Wamser         บ Data ณ  01/02/22 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio de etapas do projeto.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED462()
	**********************
	Local oReport
	Local cPerg	:= 'VED462'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()

	Local oReport
	Local oSection1
    

	oReport := TReport():New('VED462',"Etapas de projeto",,{|oReport| PrintReport(oReport)},"Etapas de projeto")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Etapas de projeto",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"PROJETO"	      ,"QRY","Projeto"       ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DESC_PROJETO"	  ,"QRY","Desc. Projeto" ,/*cPicture*/,90,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DATA_INICIAL"	  ,"QRY","Dt. Inicial"   ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"COORDENADOR"	  ,"QRY","Coordenador"   ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NOME_COORDENADOR" ,"QRY","Nome. Coord."  ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"GRUPO_TIPO"	      ,"QRY","Grupo Tipo"    ,/*cPicture*/,65,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TIPO"	          ,"QRY","Tipo"          ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"STATUS"	          ,"QRY","Status"        ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MODELO"	          ,"QRY","Modelo"        ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MERCADO"	      ,"QRY","Mercado"       ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ORIGEM"	          ,"QRY","Origem"        ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CODIGO_RECURSO"	  ,"QRY","Recurso"       ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOME_RECURSO"	  ,"QRY","Nome Recurso"  ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    
    //Totalizadores
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    Local cStatusIni:="0"
    Local cStatusFim:="0"
    
    cQuery+=" SELECT Z15.Z15_CODPRO PROJETO, "  
    cQuery+=" 	Z15.Z15_DESCRI DESC_PROJETO,   "
    cQuery+=" 	Z15.Z15_DTINI DATA_INICIAL,   "
    cQuery+=" 	Z15.Z15_COORDE COORDENADOR,   "
    cQuery+=" 	AE8.AE8_DESCRI NOME_COORDENADOR,   "
    cQuery+=" 	COALESCE((   "
    cQuery+=" 		SELECT X5_DESCRI   "
    cQuery+=" 		FROM SX5010   "
    cQuery+=" 		WHERE D_E_L_E_T_ <> '*'   "
    cQuery+=" 			AND X5_FILIAL = '01'   "
    cQuery+=" 			AND X5_TABELA = 'ZP'   "
    cQuery+=" 			AND X5_CHAVE = Z15.Z15_GRPTIP   "
    cQuery+=" 	),'') GRUPO_TIPO,   "
    cQuery+=" 	COALESCE((   "
    cQuery+=" 		SELECT Z21.Z21_DESCRI   "
    cQuery+=" 		FROM Z21010 Z21   "
    cQuery+=" 		WHERE Z21.Z21_CODIGO = Z15.Z15_TIPO   "
    cQuery+=" 			AND Z21.D_E_L_E_T_ <> '*'   "
    cQuery+=" 			AND Z21.Z21_FILIAL = '  '   "
    cQuery+=" 	),'') TIPO,   "
    cQuery+=" 	CASE WHEN Z15_STATUS = '0' THEN 'ABERTO'   "
    cQuery+=" 		 WHEN Z15_STATUS = '1' THEN 'ENCERRADO'  " 
    cQuery+=" 		 WHEN Z15_STATUS = '0' THEN 'CANCELADO'   "
    cQuery+=" 	END STATUS,   "
    cQuery+=" 	CASE WHEN Z15_MODELO = '0' THEN 'NAO'   "
    cQuery+=" 		 WHEN Z15_MODELO = '1' THEN 'SIM'   "
    cQuery+=" 	END MODELO,   "
    cQuery+=" 	CASE WHEN Z15_MERCAD = '0' THEN 'After Market'   "
    cQuery+=" 		 WHEN Z15_MERCAD = '1' THEN 'Ind๚stria'   "
    cQuery+=" 		 WHEN Z15_MERCAD = '2' THEN 'Exporta็ใo'   "
    cQuery+=" 		 WHEN Z15_MERCAD = '3' THEN 'Athena'   "
    cQuery+=" 		 WHEN Z15_MERCAD = '4' THEN 'Diversos'   "
    cQuery+=" 		 ELSE ''   "
    cQuery+=" 	END MERCADO,   "
    cQuery+=" 	CASE WHEN Z15_ORIGEM = '0' THEN 'Nacional'   "
    cQuery+=" 		 WHEN Z15_ORIGEM = '1' THEN 'Importado'   "
    cQuery+=" 		 ELSE ''   "
    cQuery+=" 	END ORIGEM,   "
    cQuery+=" 	Z15.R_E_C_N_O_ RECNO,  "
    cQuery+=" 	Z17.Z17_RECURS CODIGO_RECURSO,  "
    cQuery+=" 	AE82.AE8_DESCRI NOME_RECURSO  "
    
    cQuery+=" FROM "+RetSqlName("Z15")+" Z15   "

    cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON AE8.AE8_RECURS = Z15.Z15_COORDE   "
    cQuery+=" 		AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"'   "
    cQuery+=" 		AND AE8.D_E_L_E_T_ <> '*'   "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("Z17")+" Z17 ON Z17.Z17_CODPRO = Z15.Z15_CODPRO  "
    cQuery+=" 		AND Z17.Z17_FILIAL = '"+xFilial("Z17")+"'   "
    cQuery+=" 		AND Z17.D_E_L_E_T_ <> '*'   "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE82 ON AE82.AE8_RECURS = Z17.Z17_RECURS  "
    cQuery+=" 		AND AE82.AE8_FILIAL = '"+xFilial("AE8")+"'   "
    cQuery+=" 		AND AE82.D_E_L_E_T_ <> '*'   "

    If(MV_PAR07=1)
        cStatusIni:="0"
    ElseIf(MV_PAR07=2)
        cStatusIni:="1"
    ElseIf(MV_PAR07=3)
        cStatusIni:="2"
    ElseIf(MV_PAR07=4)
        cStatusIni:="3"
    ElseIf(MV_PAR07=5)
        cStatusIni:="4"
    EndIf

      If(MV_PAR08=1)
        cStatusFim:="0"
    ElseIf(MV_PAR08=2)
        cStatusFim:="1"
    ElseIf(MV_PAR08=3)
        cStatusFim:="2"
    ElseIf(MV_PAR08=4)
        cStatusFim:="3"
    ElseIf(MV_PAR08=5)
        cStatusFim:="4"
    EndIf

    cQuery+=" WHERE   "
    cQuery+=" 	Z15.Z15_STATUS in('0','1')  "
    cQuery+=" 	AND  "
    cQuery+=" 	Z17.Z17_STATUS BETWEEN '"+cStatusIni+"' AND '"+cStatusFim+"'  "
    cQuery+=" 	AND  "
    cQuery+=" 	Z15.D_E_L_E_T_ <> '*'   "
    cQuery+=" 	AND  "
    cQuery+="   Z15.Z15_DTINI BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    
    If(mv_par09=2)
        cQuery+=" 	AND  "
        cQuery+=" 	Z15.Z15_MODELO = '1'   "
    EndIf
    
    cQuery+=" 	AND  "
    cQuery+=" 	Z17.Z17_ETAPA BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'  "
    cQuery+=" 	AND  "
    cQuery+=" 	Z17.Z17_RECURS BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'  "
    cQuery+=" ORDER BY Z15.R_E_C_N_O_ "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("PROJETO"):SetBlock({|| QRY->PROJETO })
    oSection1:CELL("DESC_PROJETO"):SetBlock({||QRY->DESC_PROJETO})
    oSection1:CELL("DATA_INICIAL"):SetBlock({|| StoD(QRY->DATA_INICIAL)})
    oSection1:CELL("COORDENADOR"):SetBlock({|| QRY->COORDENADOR})
	oSection1:CELL("NOME_COORDENADOR"):SetBlock({|| QRY->NOME_COORDENADOR})
	oSection1:CELL("GRUPO_TIPO"):SetBlock({|| QRY->GRUPO_TIPO})
    oSection1:CELL("TIPO"):SetBlock({|| QRY->TIPO})
    oSection1:CELL("STATUS"):SetBlock({|| QRY->STATUS})
    oSection1:CELL("MODELO"):SetBlock({|| QRY->MODELO})
    oSection1:CELL("MERCADO"):SetBlock({|| QRY->MERCADO})
    oSection1:CELL("ORIGEM"):SetBlock({|| QRY->ORIGEM})
    oSection1:CELL("CODIGO_RECURSO"):SetBlock({|| QRY->CODIGO_RECURSO})
    oSection1:CELL("NOME_RECURSO"):SetBlock({|| QRY->NOME_RECURSO})
            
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

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
    
    U_XPutSx1(cPerg,"01","Data De"		    ,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"02","Data Ate"			,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	
    U_XPutSx1(cPerg,"03","Etapa De"	,"","","MV_CH3","C",08,0,0,"G","","Z16"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"04","Etapa Ate"	,"","","MV_CH4","C",08,0,0,"G","","Z16"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})

    U_XPutSx1(cPerg,"05","Recurso De"	,"","","MV_CH5","C",06,0,0,"G","","AE8"	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"06","Recurso Ate"	,"","","MV_CH6","C",06,0,0,"G","","AE8"	,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""})

    U_xPutSx1(cPerg,"07","Status" ,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","0-Nใo Iniciado","","","","1-Iniciado","","","2-Pausado","","","3-Encerrado","","","4-Rejeitado","","",{"Nใo"},{"Sim"})
    U_xPutSx1(cPerg,"08","Status" ,"","","mv_ch8","N",1,0,1,"C","","","","","mv_par08","0-Nใo Iniciado","","","","1-Iniciado","","","2-Pausado","","","3-Encerrado","","","4-Rejeitado","","",{"Nใo"},{"Sim"})

    U_xPutSx1(cPerg,"9","Apenas Modelo" ,"","","mv_ch9","N",1,0,1,"C","","","","","mv_par09","Nใo","","","","Sim","","","","","","","","","","","",{"Nใo"},{"Sim"})
    
    
Return

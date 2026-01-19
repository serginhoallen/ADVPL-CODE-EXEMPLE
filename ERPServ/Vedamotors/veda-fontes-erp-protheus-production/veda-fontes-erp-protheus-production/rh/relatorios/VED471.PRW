#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED471    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/03/22 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio dos aniversแriantes por periodo.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED471()
	**********************
	Local oReport
	Local cPerg	:= 'VED471'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1

	oReport := TReport():New('VED471',"Aniversariantes por periodo",,{|oReport| PrintReport(oReport)},"Aniversariantes por periodo")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Aniversariantes por periodo",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"MATRICULA"	    ,"QRY","Matrํcula"      ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOMECOMP"	    ,"QRY","Nome Completo"  ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CCDESC"	        ,"QRY","Setor"          ,/*"@E 999,999.99"*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TURNO"	        ,"QRY","Turno"          ,/*"@E 999,999.99"*/,40,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"NASCIMENTO"	    ,"QRY","Dt. Nascimento" ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DTRESUMIDA"	    ,"QRY","Dt. Resumida" ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"ANOS"	        ,"QRY","Idade"          ,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	   	
	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""

    cQuery+=" SELECT SRA.RA_MAT MATRICULA, "
    cQuery+="   SRA.RA_NOMECMP NOMECOMP, "
    cQuery+="   CTT.CTT_DESC01 CCDESC, "
    cQuery+="   SR6.R6_DESC TURNO, "
    cQuery+="   RA_NASC NASCIMENTO, "
    cQuery+="   DATEDIFF(year,CAST(RA_NASC AS DATE),GETDATE()) ANOS, "
    cQuery+="   DAY(RA_NASC) DIA, "
    cQuery+="   MONTH(RA_NASC) MES "
    cQuery+=" FROM "+RetSqlName("SRA")+" SRA "
    cQuery+="   LEFT JOIN "+RetSqlName("SR6")+" SR6 ON SR6.R6_TURNO = SRA.RA_TNOTRAB "
    cQuery+="       AND SR6.R6_FILIAL = '"+xFilial("SR6")+"' "
    cQuery+="       AND SR6.D_E_L_E_T_ <> '*' "
    cQuery+="   INNER JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_CUSTO = SRA.RA_CC "
    cQuery+="       AND CTT_FILIAL = '"+xFilial("CTT")+"' "
    cQuery+="       AND CTT.D_E_L_E_T_ <> '*' "
    cQuery+=" WHERE SRA.D_E_L_E_T_ <> '*' "
    cQuery+="   AND SRA.RA_FILIAL = '"+xFilial("SRA")+"' "
    cQuery+="   AND SRA.RA_MAT NOT LIKE '%9900%' "
    cQuery+="   AND SRA.RA_DEMISSA = '' "
    cQuery+="   AND RA_SITFOLH <> 'D' "
    cQuery+="   AND ( MONTH(RA_NASC) BETWEEN "+CVALTOCHAR(mv_par01)+" AND "+CVALTOCHAR(mv_par02)+" ) "
    cQuery+="   AND ( DAY(RA_NASC) BETWEEN "+CVALTOCHAR(mv_par03)+" AND "+CVALTOCHAR(mv_par04)+" ) "
    cQuery+="   AND RA_MODCONT IN ('0', '1', '3') "
          
    cQuery+=" ORDER BY MES,DIA,NOMECOMP "
    	
	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("MATRICULA"):SetBlock({||QRY->MATRICULA})
	oSection1:CELL("NOMECOMP"):SetBlock({||QRY->NOMECOMP})
	oSection1:CELL("CCDESC"):SetBlock({||QRY->CCDESC})
    oSection1:CELL("TURNO"):SetBlock({||QRY->TURNO})
	oSection1:CELL("NASCIMENTO"):SetBlock({||StoD(QRY->NASCIMENTO)})
	oSection1:CELL("DTRESUMIDA"):SetBlock({||SUBSTR(CVALTOCHAR(StoD(QRY->NASCIMENTO)),1,5)})
	oSection1:CELL("ANOS"):SetBlock({||CVALTOCHAR(QRY->ANOS)})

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

    U_XPutSx1(cPerg,"01","M๊s Inicial"	 ,"","","mv_ch1","N",2,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"M๊s Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","M๊s Final"  	 ,"","","mv_ch2","N",2,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"M๊s Final"},{""},{""})

    U_XPutSx1(cPerg,"03","Dia Inicial"	,"","","mv_ch3","N",2,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dia Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Dia Final"  	,"","","mv_ch4","N",2,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dia Final"},{""},{""})
        
Return

#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelat๓rio de totais de horas por funcionario                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED314()
**********************
    Local oReport
    Local cPerg	:= 'VED314'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED314',"Relat๓rio de totais de horas por funcionแrio",,{|oReport| PrintReport(oReport)},"Relat๓rio de totais de horas por funcionแrio")
    oReport:SetLandscape()	
	oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Funcionarios",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabe็alho
	
	TRCell():New(oSection1,"MATRICULA"	                    ,,"Matric๚la"   	        ,,12,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"NOMECOMP"		                ,,"Nome Completo"		    ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TURNO"		                    ,,"Turno"	                ,,40,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"CCUSTO"		                    ,,"C๓digo CC."	 	        ,,18,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"CCDESC"		                    ,,"Descri็ใo CC."	        ,,30,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRTRAB"		                    ,,"Hr. Trabalhadas"	    	,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRFERIAS"		                ,,"Hr. F้rias"	       		,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRATESTADO"		            	,,"Hr. Atestado"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRBHSALDO"		                ,,"Sld. Banco Horas Ant." 	,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRBHMAIS"		                ,,"Banco Horas +"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRBHMENOS"		                ,,"Banco Horas -"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRBHTOTAL"		    			,,"Sld. BH. Atual"	    	,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRFALSJUST"		    			,,"Hr. Fal. S/ Just."	    ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRFALJUST"		  				,,"Hr. Fal. Justificada"	,,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HRFALTA004"		  				,,"Hr. Falta (004)"	        ,,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HRCOVID"		  				,,"Hr. Fal. Covid"	    	,,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HRGESTA"		  				,,"Hr. Fal. Gestante"    	,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HREXTRAS"		                ,,"Hr. Extra"	            ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"HRLIQUIDAS"		    			,,"Hr. Lํquidas"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""
	Local cCcCusto:=""
	Local cCcDesc:=""
	
	Local nHrPos:=0
	Local nHrNeg:=0
	//Local nHrNegABS:=0

	//Variaveis Listadas
	Local nHrTrab:= 0
	Local nHrFerias:=0
	
	Local nHrAfast:=0
	//Local nHrAfasABS:=0

	Local nHrSldAnt:=0
	Local nHrBhMais:=0
	Local nHrBhMenos:=0
	Local nHrBhTotal:=0
	Local nHrFalsjus:=0
	Local nHrFaljus:=0
	
	Local nHrFal004:=0
	Local nHrCovid:=0
	Local nHrGesta:=0
	
	Local nHrExtras:=0

	//Variaveis Totalizador CC
	Local nTrabC:= 0
	Local nFeriasC:=0
	Local nAfastC:=0
	Local nAfasABSC:=0
	Local nSldAntC:=0
	Local nBhMaisC:=0
	Local nBhMenosC:=0
	Local nBhTotalC:=0
	Local nFalsjusC:=0
	Local nFaljusC:=0
	
	Local nFalta004C:=0
	Local nCovidC:=0
	Local nGestaC:=0
	
	Local nExtrasC:=0
	Local nLiqC:=0
	Local cPercAbsC:=""	

	//Variabeis Totalizador Geral
    Local nTrabT:= 0
	Local nFeriasT:=0
	Local nAfastT:=0
	Local nAfasABST:=0
	Local nSldAntT:=0
	Local nBhMaisT:=0
	Local nBhMenosT:=0
	Local nBhTotalT:=0
	Local nFalsjusT:=0
	Local nFaljusT:=0
	
	Local nFalta004T:=0
	Local nCovidT:=0
	Local nGestaT:=0
	
	Local nExtrasT:=0
	Local nLiqT:=0
	Local cPercAbsT:=""

    cQuery += " select "
    cQuery += "     SRA.RA_MAT MATRICULA, "
    cQuery += "     SRA.RA_NOMECMP NOMECOMP, "
    cQuery += "     SRA.RA_FILIAL FILIAL, "
    cQuery += "     SRA.RA_HRSMES HRTRAB, "
    cQuery += "     SRA.RA_CC CCUSTO, "
	cQuery += "     CTT.CTT_DESC01 CCDESC, "
    cQuery += "     SR6.R6_DESC TURNO, "
    cQuery += "     SRA.RA_HRSDIA HRDIA, "
    cQuery += "     SRA.RA_HRSMES HRMES "
    cQuery += " From "
    cQuery += "     "+RetSqlName("SRA")+ " SRA "
    cQuery += "     INNER JOIN "+RetSqlName("SR6")+ " SR6 ON"
    cQuery += "          SR6.R6_TURNO=SRA.RA_TNOTRAB  AND SR6.R6_FILIAL = '"+xFilial("SR6")+"' AND SR6.D_E_L_E_T_ <>'*' "
	cQuery += "     INNER JOIN "+RetSqlName("CTT")+ " CTT ON"
	cQuery += "			 CTT.CTT_CUSTO = SRA.RA_CC AND CTT_FILIAL = '"+xFilial("CTT")+"' AND CTT.D_E_L_E_T_ <>'*' "
    cQuery += " Where "
    cQuery += "     SRA.RA_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
    cQuery += "     AND "
    cQuery += "     SRA.D_E_L_E_T_ <>'*' "
	cQuery += "     AND "
	cQuery += "     SRA.RA_MAT NOT LIKE '%9900%' " //Remove os funcionarios terceirizados da empresa.
	cQuery += "     AND "
    cQuery += "     SRA.RA_CODFUNC<>'181' " //Remove os menores aprendizes

	cQuery += "     AND "	
	cQuery += "     ((RA_ADMISSA BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"')OR(RA_ADMISSA<='"+DTOS(mv_par03)+"'))" // faz funcionarios aparecerem s๓ depois que foram admitidos

	If(mv_par05=1)
		cQuery += "     AND "
		cQuery += "     SRA.RA_DEMISSA ='' "
		cQuery += "     AND "
		cQuery += "     RA_SITFOLH <> 'D' "
	Else
		
		cQuery += "     AND "
		cQuery += "     ((RA_DEMISSA BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND RA_SITFOLH = 'D') OR (SRA.RA_DEMISSA > '"+DTOS(mv_par04)+"'AND RA_SITFOLH = 'D') OR (SRA.RA_DEMISSA ='' AND RA_SITFOLH <> 'D')) 
		//Referente a linha acima, se o funcionario estiver com data de demissao entre data inicial e final e como demitido,
		// ou data demissao maior que o periodo atual e como demitido ou estiver com data de demissao vazia e nao estiver como demitido
	EndIf

	cQuery += " Order by "
	cQuery += "     5,2 "
	//cQuery += "     6,2 "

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
		ENDIF

		//Totalizador por Centro de custo
		If(QRY->CCUSTO<>cCcCusto .and. cCcCusto<>"")

			//cPercAbsC:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastC/*nAfasABSC*/,nFalsjusC),nFalta004C),nCovidC)/(nLiqC))*100)
			cPercAbsC:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastC/*nAfasABSC*/,nFalsjusC),nCovidC),nGestaC)/(nLiqC))*100)

			oSection1:CELL("MATRICULA"):SetBlock({|| "TOTALIZADOR CENTRO DE CUSTO: "+cCcCusto+" - "+cCcDesc })
        	oSection1:CELL("NOMECOMP"):SetBlock({|| "" })
        	oSection1:CELL("TURNO"):SetBlock({|| "Absenteํsmo: "+(StrTran(SubStr(cPercAbsC,1,At(".",cPercAbsC)+2),".",","))+"%" })
        	oSection1:CELL("CCUSTO"):SetBlock({|| "" })
			oSection1:CELL("CCDESC"):SetBlock({|| "" })
			oSection1:CELL("HRTRAB"):SetBlock({|| U_fMascHr(nTrabC) }) 
        	oSection1:CELL("HRFERIAS"):SetBlock({|| U_fMascHr(nFeriasC) })
			oSection1:CELL("HRATESTADO"):SetBlock({||U_fMascHr(nAfastC) })
        	oSection1:CELL("HRBHSALDO"):SetBlock({|| U_fMascHr(nSldAntC) })
        	oSection1:CELL("HRBHMAIS"):SetBlock({|| U_fMascHr(nBhMaisC)})
        	oSection1:CELL("HRBHMENOS"):SetBlock({|| U_fMascHr(nBhMenosC)})
			oSection1:CELL("HRBHTOTAL"):SetBlock({|| U_fMascHr(nBhTotalC)})
        	oSection1:CELL("HRFALSJUST"):SetBlock({|| U_fMascHr(nFalsjusC)})
			oSection1:CELL("HRFALJUST"):SetBlock({|| U_fMascHr(nFaljusC)})
			oSection1:CELL("HRFALTA004"):SetBlock({|| U_fMascHr(nFalta004C)})
			oSection1:CELL("HRCOVID"):SetBlock({|| U_fMascHr(nCovidC)})
			oSection1:CELL("HRGESTA"):SetBlock({|| U_fMascHr(nGestaC)})
			oSection1:CELL("HREXTRAS"):SetBlock({|| U_fMascHr(nExtrasC)})
			oSection1:CELL("HRLIQUIDAS"):SetBlock({|| U_fMascHr(nLiqC) })

			oSection1:PrintLine()

			nTrabC:= 0
			nFeriasC:=0
			nAfastC:=0
			nAfasABSC:=0
			nSldAntC:=0
			nBhMaisC:=0
			nBhMenosC:=0
			nBhTotalC:=0
			nFalsjusC:=0
			nFaljusC:=0
			nFalta004C:=0
			nCovidC:=0
			nGestaC:=0
			nExtrasC:=0
			nLiqC:=0

		EndIf

		//Calc๚lo e impress๕es registros normais
		nHrTrab:= fHrTrab(QRY->MATRICULA,mv_par03,mv_par04,QRY->HRMES)
		nHrFerias:=fSmHrFeria(QRY->MATRICULA,mv_par03,mv_par04,QRY->HRMES)
		
		nHrAfast:=fSmHrAtest(QRY->MATRICULA,mv_par03,mv_par04,QRY->HRMES)
		//nHrAfasABS:=fSmHrAtABS(QRY->MATRICULA,mv_par03,mv_par04,QRY->HRMES)//Horas afastamento para o absenteismo
		
		nHrSldAnt:=fSldBhAnt(QRY->MATRICULA,DaySub(mv_par03,1))
		nHrBhMais:=fSmBhAtual(QRY->MATRICULA,mv_par03,mv_par04,"1")
		nHrBhMenos:=fSmBhAtual(QRY->MATRICULA,mv_par03,mv_par04,"2")
		nHrBhTotal:=fSldAtzBh(QRY->MATRICULA,mv_par03,mv_par04)
		nHrFalsjus:=fSmHrFalta(QRY->MATRICULA,mv_par03,mv_par04)
		nHrFaljus:=fSmHrJust(QRY->MATRICULA,mv_par03,mv_par04)

		nHrFal004:=fSmHrFl004(QRY->MATRICULA,mv_par03,mv_par04)
		nHrCovid:=fSmHrCovid(QRY->MATRICULA,mv_par03,mv_par04)
		nHrGesta:=fSmHrGesta(QRY->MATRICULA,mv_par03,mv_par04)

		nHrExtras:=fSmHrExtra(QRY->MATRICULA,mv_par03,mv_par04)
		
		nHrPos:= SomaHoras(SomaHoras(nHrTrab,nHrBhMais),nHrExtras)
		
		nHrNeg:= SomaHoras(SomaHoras(SomaHoras(SomaHoras(SomaHoras(SomaHoras(SomaHoras(nHrFerias,nHrAfast),nHrBhMenos),nHrFalsjus),nHrFaljus),nHrFal004),nHrCovid),nHrGesta)
				
		nHrLiquida:= SubHoras(nHrPos,nHrNeg)

	    oSection1:CELL("MATRICULA"):SetBlock({|| QRY->MATRICULA })
        oSection1:CELL("NOMECOMP"):SetBlock({|| QRY->NOMECOMP })
        oSection1:CELL("TURNO"):SetBlock({|| QRY->TURNO })
        oSection1:CELL("CCUSTO"):SetBlock({|| QRY->CCUSTO })
		oSection1:CELL("CCDESC"):SetBlock({|| QRY->CCDESC })
		oSection1:CELL("HRTRAB"):SetBlock({|| U_fMascHr(nHrTrab) }) 
        oSection1:CELL("HRFERIAS"):SetBlock({|| U_fMascHr(nHrFerias) })
		oSection1:CELL("HRATESTADO"):SetBlock({||U_fMascHr(nHrAfast) })
        oSection1:CELL("HRBHSALDO"):SetBlock({|| U_fMascHr(nHrSldAnt) })
        oSection1:CELL("HRBHMAIS"):SetBlock({|| U_fMascHr(nHrBhMais)})
        oSection1:CELL("HRBHMENOS"):SetBlock({|| U_fMascHr(nHrBhMenos)})
		oSection1:CELL("HRBHTOTAL"):SetBlock({|| U_fMascHr(nHrBhTotal)})
        oSection1:CELL("HRFALSJUST"):SetBlock({|| U_fMascHr(nHrFalsjus)})
		oSection1:CELL("HRFALJUST"):SetBlock({|| U_fMascHr(nHrFaljus)})
		oSection1:CELL("HRFALTA004"):SetBlock({|| U_fMascHr(nHrFal004)})
		oSection1:CELL("HRCOVID"):SetBlock({|| U_fMascHr(nHrCovid)})
		oSection1:CELL("HRGESTA"):SetBlock({|| U_fMascHr(nHrGesta)})
		oSection1:CELL("HREXTRAS"):SetBlock({|| U_fMascHr(nHrExtras)})
		oSection1:CELL("HRLIQUIDAS"):SetBlock({|| U_fMascHr(nHrLiquida)})
		oSection1:PrintLine()
		//oSection1:Print()

		//Alimenta็ใo totalizadores centro custo
			nTrabC:= SomaHoras(nHrTrab,nTrabC)
			nFeriasC:= SomaHoras(nHrFerias,nFeriasC)
			nAfastC:= SomaHoras(nHrAfast,nAfastC)
			//nAfasABSC:= SomaHoras(nHrAfasABS,nAfasABSC)
			nSldAntC:= SomaHoras(nHrSldAnt,nSldAntC)
			nBhMaisC:= SomaHoras(nHrBhMais,nBhMaisC)
			nBhMenosC:= SomaHoras(nHrBhMenos,nBhMenosC)
			nBhTotalC:= SomaHoras(nHrBhTotal,nBhTotalC)
			nFalsjusC:= SomaHoras(nHrFalsjus,nFalsjusC)
			nFaljusC:= SomaHoras(nHrFaljus,nFaljusC)
			nFalta004C:= SomaHoras(nHrFal004,nFalta004C)
			nCovidC:= SomaHoras(nHrCovid,nCovidC)
			nGestaC:= SomaHoras(nHrGesta,nGestaC)
			nExtrasC:= SomaHoras(nHrExtras,nExtrasC)
			nLiqC:= SomaHoras(nHrLiquida,nLiqC)

        //Alimenta็ใo Totalizadores total geral
			nTrabT:= SomaHoras( nHrTrab,nTrabT)
			nFeriasT:= SomaHoras(nHrFerias,nFeriasT)
			nAfastT:= SomaHoras(nHrAfast,nAfastT)
			//nAfasABST:= SomaHoras(nHrAfasABS,nAfasABST)
			nSldAntT:= SomaHoras(nHrSldAnt,nSldAntT)
			nBhMaisT:= SomaHoras(nHrBhMais,nBhMaisT)
			nBhMenosT:= SomaHoras(nHrBhMenos,nBhMenosT)
			nBhTotalT:= SomaHoras(nHrBhTotal,nBhTotalT)
			nFalsjusT:= SomaHoras(nHrFalsjus,nFalsjusT)
			nFaljusT:= SomaHoras(nHrFaljus,nFaljusT)
			nFalta004T:= SomaHoras(nHrFal004,nFalta004T)
			nCovidT:= SomaHoras(nHrCovid,nCovidT)
			nGestaT:= SomaHoras(nHrGesta,nGestaT)
			nExtrasT:= SomaHoras(nHrExtras,nExtrasT)
			nLiqT:= SomaHoras(nHrLiquida,nLiqT)

		nHrTrab:= 0
		nHrFerias:=0
		nHrAfast:=0
		//nHrAfasABS:=0
		nHrSldAnt:=0
		nHrBhMais:=0
		nHrBhMenos:=0
		nHrBhTotal:=0
		nHrFalsjus:=0
		nHrFaljus:=0
		nHrFal004:=0
		nHrCovid:=0
		nHrGesta:=0
		nHrExtras:=0
		nHrLiquida:=0
		nHrPos:=0
		nHrNeg:=0

		cCcCusto:=QRY->CCUSTO
		cCcDesc:=QRY->CCDESC
		QRY->(dbSkip())
               
	EndDo

	//ultimo totalizador grupo
    If(QRY->(Eof()))

		//cPercAbsC:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastC/*nAfasABSC*/,nFalsjusC),nFalta004C),nCovidC)/(nLiqC))*100)
		//cPercAbsC:=cValToChar((SomaHoras(SomaHoras(nAfastC/*nAfasABSC*/,nFalsjusC),nCovidC)/(nLiqC))*100)
		cPercAbsC:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastC/*nAfasABSC*/,nFalsjusC),nCovidC),nGestaC)/(nLiqC))*100)
		      
      	oSection1:CELL("MATRICULA"):SetBlock({|| "TOTALIZADOR CENTRO DE CUSTO: "+cCcCusto+" - "+cCcDesc })
        oSection1:CELL("NOMECOMP"):SetBlock({|| "" })
        oSection1:CELL("TURNO"):SetBlock({|| "Absenteํsmo: "+(StrTran(SubStr(cPercAbsC,1,At(".",cPercAbsC)+2),".",","))+"%" })
        oSection1:CELL("CCUSTO"):SetBlock({|| "" })
		oSection1:CELL("CCDESC"):SetBlock({|| "" })
		oSection1:CELL("HRTRAB"):SetBlock({|| U_fMascHr(nTrabC) }) 
        oSection1:CELL("HRFERIAS"):SetBlock({|| U_fMascHr(nFeriasC) })
		oSection1:CELL("HRATESTADO"):SetBlock({||U_fMascHr(nAfastC) })
        oSection1:CELL("HRBHSALDO"):SetBlock({|| U_fMascHr(nSldAntC) })
        oSection1:CELL("HRBHMAIS"):SetBlock({|| U_fMascHr(nBhMaisC)})
        oSection1:CELL("HRBHMENOS"):SetBlock({|| U_fMascHr(nBhMenosC)})
		oSection1:CELL("HRBHTOTAL"):SetBlock({|| U_fMascHr(nBhTotalC)})
        oSection1:CELL("HRFALSJUST"):SetBlock({|| U_fMascHr(nFalsjusC)})
		oSection1:CELL("HRFALJUST"):SetBlock({|| U_fMascHr(nFaljusC)})
		oSection1:CELL("HRFALTA004"):SetBlock({|| U_fMascHr(nFalta004C)})
		oSection1:CELL("HRCOVID"):SetBlock({|| U_fMascHr(nCovidC)})
		oSection1:CELL("HRGESTA"):SetBlock({|| U_fMascHr(nGestaC)})
		oSection1:CELL("HREXTRAS"):SetBlock({|| U_fMascHr(nExtrasC)})
		oSection1:CELL("HRLIQUIDAS"):SetBlock({|| U_fMascHr(nLiqC) })
        
        oSection1:PrintLine()
        
       	nTrabC:= 0
		nFeriasC:=0
		nAfastC:=0
		nAfasABSC:=0
		nSldAntC:=0
		nBhMaisC:=0
		nBhMenosC:=0
		nBhTotalC:=0
		nFalsjusC:=0
		nFaljusC:=0
		nFalta004C:=0
		nCovidC:=0
		nGestaC:=0
		nExtrasC:=0
		nLiqC:=0

    EndIf

    //Totalizador geral
    If(QRY->(Eof()))
		//cPercAbsT:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastT/*nAfasABST*/,nFalsjusT),nFalta004T),nCovidT)/(nLiqT))*100)
		cPercAbsT:=cValToChar((SomaHoras(SomaHoras(SomaHoras(nAfastT/*nAfasABST*/,nFalsjusT),nCovidT),nGestaT)/(nLiqT))*100)
		
    	oSection1:CELL("MATRICULA"):SetBlock({|| "TOTALIZADOR FINAL: " })
        oSection1:CELL("NOMECOMP"):SetBlock({|| "" })
        oSection1:CELL("TURNO"):SetBlock({|| "Absenteํsmo: "+(StrTran(SubStr(cPercAbsT,1,At(".",cPercAbsT)+2),".",","))+"%" })
        oSection1:CELL("CCUSTO"):SetBlock({|| "" })
		oSection1:CELL("CCDESC"):SetBlock({|| "" })
		oSection1:CELL("HRTRAB"):SetBlock({|| U_fMascHr(nTrabT) }) 
        oSection1:CELL("HRFERIAS"):SetBlock({|| U_fMascHr(nFeriasT) })
		oSection1:CELL("HRATESTADO"):SetBlock({||U_fMascHr(nAfastT) })
        oSection1:CELL("HRBHSALDO"):SetBlock({|| U_fMascHr(nSldAntT) })
        oSection1:CELL("HRBHMAIS"):SetBlock({|| U_fMascHr(nBhMaisT)})
        oSection1:CELL("HRBHMENOS"):SetBlock({|| U_fMascHr(nBhMenosT)})
		oSection1:CELL("HRBHTOTAL"):SetBlock({|| U_fMascHr(nBhTotalT)})
        oSection1:CELL("HRFALSJUST"):SetBlock({|| U_fMascHr(nFalsjusT)})
		oSection1:CELL("HRFALJUST"):SetBlock({|| U_fMascHr(nFaljusT)})
		oSection1:CELL("HRFALTA004"):SetBlock({|| U_fMascHr(nFalta004T)})
		oSection1:CELL("HRCOVID"):SetBlock({|| U_fMascHr(nCovidT)})
		oSection1:CELL("HRGESTA"):SetBlock({|| U_fMascHr(nGestaT)})
		oSection1:CELL("HREXTRAS"):SetBlock({|| U_fMascHr(nExtrasT)})
		oSection1:CELL("HRLIQUIDAS"):SetBlock({|| U_fMascHr(nLiqT) })
        
        oSection1:PrintLine()
            
    EndIf

    oSection1:Finish()
    oReport:IncMeter()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  28/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo obter as horas trabalhadas	  บฑฑ
ฑฑบ          ณdo funcionario durante o periodo.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHrTrab (cMat,dDataIni,dDataFim,nHrMes)
	
	Local nHrTrab:=0
	Local cHrTrab:=""
	Local nDiasUteis:=0
	Local cHrDia:="" 
	Local cTurno:=AllTrim(fRetTurno(cMat))
	Local aPeriodo:={}
	Local lTurno3:=.F.
			
	//Local cQuerySPG:=""
	
	lTurno3:= (cTurno=="04")
		
				
		cHrDia:=U_fConHora(((nHrMes/5)/5),",") //Fa็o a divisใo das horas mensais por semanas e por dia para chegar na hora diaria.

		dbSelectArea('SRA')
		dbSetOrder(1) // SRA_FILIAL + SRA_MAT
		dbSeek(xFilial('SRA')+cMat)

		If((!Empty(DTOS(SRA->RA_DEMISSA)) .and. (DTOS(SRA->RA_DEMISSA)<>'')).or.(!Empty(DTOS(SRA->RA_ADMISSA)) .and. (DTOS(SRA->RA_ADMISSA)<>'')))
			IF((SRA->RA_DEMISSA>=dDataIni) .AND. (SRA->RA_DEMISSA<=dDataFim)) .AND.((SRA->RA_ADMISSA>=dDataIni) .AND. (SRA->RA_ADMISSA<=dDataFim))
			

				//RestArea("SRA")

				/*cQuerySPG+=" select "
				cQuerySPG+=" 	count(PG_DATA) QTDE_REG "
				cQuerySPG+=" from( "
				cQuerySPG+=" 		select "
				cQuerySPG+=" 			PG_DATA "
				cQuerySPG+=" 		from "
				cQuerySPG+=" 			"+RetSqlName("SPG")+" SPG "
				
				cQuerySPG+="        INNER JOIN "+RetSqlName("SRA")+" RA ON  "
				cQuerySPG+="            RA.RA_MAT = SPG.PG_MAT AND RA.D_E_L_E_T_<>'*' AND RA.RA_FILIAL ='"+xFilial("SRA")+"'"
				
				cQuerySPG+=" 		WHERE "
				cQuerySPG+=" 			SPG.PG_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
				cQuerySPG+=" 			AND "
				cQuerySPG+=" 			SPG.PG_MAT = '"+cMat+"' "
				cQuerySPG+=" 			AND "
				cQuerySPG+=" 			SPG.PG_FILIAL = '"+xFilial("SPG")+"' "
				cQuerySPG+=" 			AND "
				cQuerySPG+=" 			SPG.D_E_L_E_T_<>'*' "

				cQuerySPG += "     		AND "
				cQuerySPG += "     		((RA.RA_DEMISSA <>'' "
				cQuerySPG += "     		AND "
				cQuerySPG += "     		RA.RA_SITFOLH = 'D') "
				cQuerySPG += "     		OR "
				cQuerySPG += "     		(RA.RA_ADMISSA  BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' AND RA.RA_SITFOLH <> 'D' ))"

				cQuerySPG+=" 		GROUP BY "
				cQuerySPG+=" 			PG_DATA "
				cQuerySPG+=" 	) as SPG_TAB "

				If Select("QRYSPG") > 0
					dbSelectARea("QRYSPG")
					dbCloseArea()
				Endif

				cQuerySPG := ChangeQuery(cQuerySPG)
				TCQUERY cQuerySPG NEW ALIAS "QRYSPG"

				If(QRYSPG->(!Eof()) .and. QRYSPG->QTDE_REG>0)
			
					nDiasUteis:=QRYSPG->QTDE_REG
		
				endIf*/
				
				nDiasUteis:=U_fDiaUtil(SRA->RA_ADMISSA,SRA->RA_DEMISSA)

				If(lTurno3)
					aPeriodo:=fRetHr3tur(SRA->RA_ADMISSA,SRA->RA_DEMISSA,.T.)
				EndIf
				
			ElseIF((SRA->RA_DEMISSA>=dDataIni) .AND. (SRA->RA_DEMISSA<=dDataFim))

				nDiasUteis:=U_fDiaUtil(dDataIni,SRA->RA_DEMISSA)

				If(lTurno3)
					aPeriodo:=fRetHr3tur(dDataIni,SRA->RA_DEMISSA,.T.)
				EndIf

			ElseIF((SRA->RA_ADMISSA>=dDataIni) .AND. (SRA->RA_ADMISSA<=dDataFim))

				nDiasUteis:=U_fDiaUtil(RA_ADMISSA,dDataFim)

				If(lTurno3)
					aPeriodo:=fRetHr3tur(RA_ADMISSA,dDataFim,.T.)
				EndIf

			Else
				nDiasUteis:=U_fDiaUtil(dDataIni,dDataFim)
				If(lTurno3)
					aPeriodo:=fRetHr3tur(dDataIni,dDataFim,.T.)
				EndIf
			EndIf

			/*ElseIf (cQuerySPG="")
			nDiasUteis:=U_fDiaUtil(dDataIni,dDataFim)*/
		EndIf

		If(lTurno3)
			
			nHrTrab:= aPeriodo[1][1][7] // Obtenho as horas totais do periodo.
			cHrTrab:= U_fMascHr(cValToChar(nHrTrab))
		
		Else
			If(cTurno=='13'.or.cTurno=='20')
				cHrDia:='08,37'
			EndIf
			nHrTrab:= (fHrToMin(cHrDia)*(nDiasUteis))/60 //Transformo a hora diaria em minutos e multiplico pelos dias vแlidos e o resultado divido por 60
			cHrTrab:= U_fConHora(nHrTrab,":")
		
		EndIf

Return cHrTrab

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  10/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo as horas de um periodo de	  บฑฑ
ฑฑบ          ณtempo descontando apenas os feriados e contando domingos.   บฑฑ
ฑฑบ          ณas horas diแrias sใo fixas, por que isso ้ usado para o     บฑฑ
ฑฑบ          ณterceiro turno.										      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetHr3tur(dInicial,dFinal,lFeriado)

	/*
	Domingo = 1
	Segunda-feira = 2
	Ter็a-feira = 3
	Quarta-feira = 4
	Quinta-feira = 5
	Sexta-feira	= 6
	Sแbado = 7
	*/
		
	Local dCont:=date()
	//Local aDSemana:={}
	Local aHPeriodo:={}
	Local aPeriodo:={}
	Local nDom:=0
	Local nSeg:=0
	Local nTer:=0
	Local nQua:=0
	Local nQui:=0
	Local nSex:=0
	//Local nSab:=0
	//Local nTDiasUtil:=0
	Local aFeriados:={}
	Local nDia:=0
	Local dDataAux:=date()

	/*
	Segunda = 07:59
	ter็a = 05:28
	quarta = 05:28
	quinta = 05:28
	sexta = 08:39
	*/

	Local cHDom:="00:00"
	Local cHSeg:="00:00"
	Local cHTer:="00:00"
	Local cHQua:="00:00"
	Local cHQui:="00:00"
	Local cHSex:="00:00"
	//Local cHSab:="00:00"
	Local cTHoras:="00:00"

	If(lFeriado)
		aFeriados:=U_fRtFeria(dInicial,dFinal) // retorna feriados do periodo.
	EndIf

	//Caso a data inicial for maior que a final, fa็o uma troca de valores para calcular certo a diferen็a.
	If(dInicial>dFinal)
		dDataAux:=dInicial
		dInicial:=dFinal
		dFinal:=dDataAux
	EndIf

	dCont:=dInicial

	While(dCont<=dFinal)

		//If(U_fDiaUtil(dCont,dCont)=1) // valida็ใo com apenas dias uteis
		
		If(aScan(aFeriados,DTOC(dCont))=0) //Se nใo achou a data como feriado ele entra.
			nDia:=DOW(dCont)

			If(nDia=1)
				nDom+=1
				cHDom:=SomaHoras(cHDom,"07:59")
			ElseIf(nDia=2)
				nSeg+=1
				cHSeg:=SomaHoras(cHSeg,"05:28")
			ElseIf(nDia=3)
				nTer+=1
				cHTer:=SomaHoras(cHTer,"05:28")
			ElseIf(nDia=4)
				nQua+=1
				cHQua:=SomaHoras(cHQua,"05:28")
			ElseIf(nDia=5)
				nQui+=1	
				cHQui:=SomaHoras(cHQui,"05:28")
			ElseIf(nDia=6)
				nSex+=1
				cHSex:=SomaHoras(cHSex,"08:39")
			EndIf
		
		EndIf
		
		dCont:=DaySum(dCont,1)

	EndDo
	
	//nTDiasUtil:=nDom+nSeg+nTer+nQua+nQui+nSex//+nSab
//	AAdd(aDSemana,{nDom,nSeg,nTer,nQua,nQui,nSex,nTDiasUtil})

	cTHoras:=SomaHoras(cTHoras,cHDom)
	cTHoras:=SomaHoras(cTHoras,cHSeg)
	cTHoras:=SomaHoras(cTHoras,cHTer)
	cTHoras:=SomaHoras(cTHoras,cHQua)
	cTHoras:=SomaHoras(cTHoras,cHQui)
	cTHoras:=SomaHoras(cTHoras,cHSex)
	//cTHoras:=SomaHoras(cTHoras,cHSab)

	AAdd(aHPeriodo,{cHDom,cHSeg,cHTer,cHQua,cHQui,cHSex,cTHoras})

//	AAdd(aPeriodo,{aDSemana,aHPeriodo})
	AAdd(aPeriodo,aHPeriodo)

Return aPeriodo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  10/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo obter as horas ferias do 	  บฑฑ
ฑฑบ          ณfuncionario durante o periodo.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetTurno(cMat)

	Local cRetorno:=""

	DbSelectArea("SRA")
	DbSetOrder(1)
	dbSeek(xFilial("SRA")+cMat)

	cRetorno:=SRA->RA_TNOTRAB
	
	DBCloseArea("SRA")

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  28/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo obter as horas ferias do 	  บฑฑ
ฑฑบ          ณfuncionario durante o periodo.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrFeria (cMat,dDataIni,dDataFim,nHrMes)
	
	Local cHrFerias:=""
	Local cQuerySRH:=""
	Local cTurno:=AllTrim(fRetTurno(cMat))
	Local lTurno3:= (cTurno=="04")
	Local aPeriodo:={}

	cQuerySRH+=" SELECT "
	cQuerySRH+="    RH_DATAINI, "
	cQuerySRH+="    RH_DATAFIM "
	cQuerySRH+=" FROM "
	cQuerySRH+="    "+RetSqlName("SRH")+" "
	cQuerySRH+=" WHERE "
	cQuerySRH+="    RH_MAT = '"+cMat+"' "
	cQuerySRH+="    AND "
	cQuerySRH+="    D_E_L_E_T_ <>'*' "
	cQuerySRH+="    AND "
	cQuerySRH+="    ((RH_DATAINI BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"') "
	cQuerySRH+="    or " 
	cQuerySRH+="    (RH_DATAFIM BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"'))"

	If Select("QRYSRH") > 0
		dbSelectARea("QRYSRH")
		dbCloseArea()
	Endif

	cQuerySRH := ChangeQuery(cQuerySRH)
	TCQUERY cQuerySRH NEW ALIAS "QRYSRH"

	While (QRYSRH->(!Eof()))

		if ((STOD(QRYSRH->RH_DATAINI) < dDataIni .and. STOD(QRYSRH->RH_DATAINI) < dDataFim) .and. (STOD(QRYSRH->RH_DATAFIM) > dDataIni .and. STOD(QRYSRH->RH_DATAFIM) < dDataFim))
			
			If(lTurno3)
				aPeriodo:=fRetHr3tur(dDataIni,STOD(QRYSRH->RH_DATAFIM),.T.)
				cHrFerias:=SomaHoras(cHrFerias,aPeriodo[1][1][7])
			Else
				cHrFerias:=SomaHoras(cHrFerias,fHrFerias(dDataIni,STOD(QRYSRH->RH_DATAFIM),nHrMes,cMat))
			EndIf

			ElseIf ((STOD(QRYSRH->RH_DATAINI) > dDataIni .and. STOD(QRYSRH->RH_DATAINI) < dDataFim) .and. (STOD(QRYSRH->RH_DATAFIM) > dDataIni .and. STOD(QRYSRH->RH_DATAFIM) > dDataFim))

				If(lTurno3)
					aPeriodo:=fRetHr3tur(dDataFim,STOD(QRYSRH->RH_DATAINI),.T.)
					cHrFerias:=SomaHoras(cHrFerias,aPeriodo[1][1][7])
				Else
					cHrFerias:=SomaHoras(cHrFerias,fHrFerias(dDataFim,STOD(QRYSRH->RH_DATAINI),nHrMes,cMat))
				EndIf

			ElseIf ((STOD(QRYSRH->RH_DATAINI) >= dDataIni .and. STOD(QRYSRH->RH_DATAINI) < dDataFim) .and. (STOD(QRYSRH->RH_DATAFIM) > dDataIni .and. STOD(QRYSRH->RH_DATAFIM) <= dDataFim))

				If(lTurno3)
					aPeriodo:=fRetHr3tur(STOD(QRYSRH->RH_DATAFIM),STOD(QRYSRH->RH_DATAINI),.T.)
					cHrFerias:=SomaHoras(cHrFerias,aPeriodo[1][1][7])
				Else				
					cHrFerias:=SomaHoras(cHrFerias,fHrFerias(STOD(QRYSRH->RH_DATAFIM),STOD(QRYSRH->RH_DATAINI),nHrMes,cMat))
				EndIf

			Else

				cHrFerias:=SomaHoras(cHrFerias,'0:00')

		EndIf
		QRYSRH->(DBSkip())
	EndDo

Return cHrFerias

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo converter a hora e minuto	  บฑฑ
ฑฑบ          ณpara tudo em minutos.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHrToMin (cHoraMin)

    Local nHora:= val(substr(cHoraMin,1,2))*60
    Local nMin:= val(substr(cHoraMin,4,2))
    Local nRetorno:=nHora+nMin

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo calcular as horas de f้rias   บฑฑ
ฑฑบ          ณdeverแ ser repassado data inicial e final das f้rias        บฑฑ
ฑฑบ			 ณe as horas que o mesmo trabalha por dia. 					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fHrFerias(dDataIni,dDataFim,nHrMes,cMat)
    Local nQtdeDias:=0
    //Local nQtdeDias:= U_fDiaUtil(dDataFim,dDataIni)// Obtenho apenas os dias uteis das f้rias (desconto fim de semana e feriados)
	//Local nQtdeDias:= DateDiffDay(dDataFim,dDataIni)
	Local nHrFerias:=0
    Local cHrFerias:=""
    Local cHrDia:= U_fConHora(((nHrMes/5)/5),",") //Fa็o a divisใo das horas mensais por semanas e por dia para chegar na hora diaria.
	Local cTurno:=AllTrim(fRetTurno(cMat))
	
	If(dDataFim>=dDataIni)
		nQtdeDias:= U_fDiaUtil(dDataIni,dDataFim)// Obtenho apenas os dias uteis das f้rias (desconto fim de semana e feriados)
	Else
		nQtdeDias:= U_fDiaUtil(dDataFim,dDataIni)// Obtenho apenas os dias uteis das f้rias (desconto fim de semana e feriados)
	EndIf
	
	If(cTurno=='13'.or.cTurno=='20')
		cHrDia:='08,37'
	EndIf

    nHrFerias:=  (fHrToMin(cHrDia)*(nQtdeDias))/60 //Transformo a hora diaria em minutos e multiplico pelos dias vแlidos e o resultado divido por 60
    cHrFerias:= U_fConHora(nHrFerias,":")

Return cHrFerias

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas saldo do BH บฑฑ
ฑฑบ          ณdo funcionแrio repasado no parametro					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSldBhAnt(cMatricula, dDataFim)
******************************************************
Local nSaldoAnt	:=0
Local nHoras	:=2

Local aSave		:=SRA->(GetArea())

SRA->(DBSetOrder(1))
If 	SRA->(DbSeek(xFilial("SRA") + cMatricula))
	
	SPI->(dbSetOrder(2))
	If 	SPI->(dbSeek( xFilial("SRA") + cMatricula ))
		
		While SPI->(!Eof()) .And. SPI->PI_FILIAL+SPI->PI_MAT == SRA->RA_FILIAL+SRA->RA_MAT .and. SPI->PI_DATA <= dDataFim
			If SPI->PI_STATUS == " " .And. SPI->PI_DATA <= dDataFim
				If PosSP9( SPI->PI_PD , SRA->RA_FILIAL, "P9_TIPOCOD") $ "1*3"
					If nHoras==1	// Horas Normais
						nSaldoAnt:=SomaHoras(nSaldoAnt,SPI->PI_QUANT)
					Else
						nSaldoAnt:=SomaHoras(nSaldoAnt,SPI->PI_QUANTV)
					Endif
				Else
					If nHoras==1
						nSaldoAnt:=SubHoras(nSaldoAnt,SPI->PI_QUANT)
					Else
						nSaldoAnt:=SubHoras(nSaldoAnt,SPI->PI_QUANTV)
					Endif
				Endif
				nSaldo := nSaldoAnt
			Endif
			SPI->(DBSkip())
		End
	Endif
Endif                                                           

RestArea(aSave)

Return nSaldoAnt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas atual do BH บฑฑ
ฑฑบ          ณdo funcionแrio repasado no parametro, o parametro cTipo     บฑฑ
ฑฑบ          ณquando marcado como 1 tras as horas credito e quando 2 traz บฑฑ
ฑฑบ          ณas horas debitos										      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmBhAtual (cMat,dDataIni,dDataFim,cTipo)

    Local cQuerySPI:=""
	Local cQuerySRA:=""
    Local nSaldoTot:=0

	If(cTipo='2')

		cQuerySRA+=" SELECT "
		cQuerySRA+=" SRA.RA_DEMISSA "
		cQuerySRA+=" FROM "
		cQuerySRA+=" "+RetSqlName("SRA")+" SRA "
		cQuerySRA+=" WHERE "
		cQuerySRA+=" SRA.RA_MAT = '"+cMat+"' "

		If Select("QRYSRA") > 0
			dbSelectARea("QRYSRA")
			dbCloseArea()
		Endif

		cQuerySRA := ChangeQuery(cQuerySRA)
		TCQUERY cQuerySRA NEW ALIAS "QRYSRA"

	EndIf

    cQuerySPI+=" SELECT "
	cQuerySPI+="    PI.PI_QUANTV "
	cQuerySPI+=" FROM "
	cQuerySPI+="   "+RetSqlName("SPI")+" PI "
	cQuerySPI+="        INNER JOIN "+RetSqlName("SP9")+" P9 ON  "
	cQuerySPI+="            P9.P9_CODIGO = PI.PI_PD AND P9.D_E_L_E_T_<>'*' AND P9.P9_FILIAL ='"+xFilial("SP9")+"'"
	cQuerySPI+=" WHERE  "
	cQuerySPI+="    PI.PI_MAT = '"+QRY->MATRICULA+"' "
	cQuerySPI+="    AND "
	
	if(cTipo='2' .and. (SToD(QRYSRA->RA_DEMISSA)>=dDataIni .and. SToD(QRYSRA->RA_DEMISSA)<=dDataFim))
		cQuerySPI+="    PI.PI_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+QRYSRA->RA_DEMISSA+"' "
	Else
		cQuerySPI+="    PI.PI_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	EndIf
	
	cQuerySPI+="    AND "
    cQuerySPI+="    PI.D_E_L_E_T_<>'*' "
	cQuerySPI+="    AND "
	cQuerySPI+="    P9.P9_TIPOCOD IN ('"+cTipo+"') "
	cQuerySPI+="    AND "
	cQuerySPI+="    PI.PI_FILIAL ='"+xFilial("SPI")+"' "

	If(cTipo='2')
	
		cQuerySPI+="    AND "
		cQuerySPI+="    PI.PI_PD <> '151' "
	
	EndIf
	/*If(cTipo='1')
	
		cQuerySPI+="    AND "
		cQuerySPI+="    PI.PI_PD <> '150' "
	
	EndIf*/

    If Select("QRYSPI") > 0
	    dbSelectARea("QRYSPI")
	    dbCloseArea()
	Endif

	cQuerySPI := ChangeQuery(cQuerySPI)
	TCQUERY cQuerySPI NEW ALIAS "QRYSPI"

    While (QRYSPI->(!Eof()))
        
        nSaldoTot:=SomaHoras(QRYSPI->PI_QUANTV,nSaldoTot)
        QRYSPI->(DBSkip())
    EndDo

Return nSaldoTot

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  25/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas faltas	  บฑฑ
ฑฑบ          ณ justificadas do funcionแrio repasado no parametro		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrJust (cMat,dDataIni,dDataFim)

	Local cQuerySPK:=""
	Local nSaldo:=0
	
	cQuerySPK+=" SELECT "
	cQuerySPK+=" 	PK_DATA, "
	cQuerySPK+=" 	PK_HRSABO "
	cQuerySPK+=" FROM "
	cQuerySPK+="   "+RetSqlName("SPK")+" PK "
	cQuerySPK+=" WHERE "
	cQuerySPK+=" 	PK_MAT = '"+cMat+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	D_E_L_E_T_ <>'*' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_CODABO NOT IN ('13','006','005','007','14','004','16') " //Katie solicitou para nใo aparecer com HR justificada cursos externos e viagens a cliente.
	
	//Kati๊ pediu para remover a situa็ใo 14 - FALTA JUST COVID-19, 004 - hora falta e 16 - HRS JUST GESTANTES.

	//CODABO 007 nใo ้ visto pois ้ quando foi colocada as horas justificadas para BH, isso foi feito pois essas horas apareciam tanto nas horas justificadas como no BH.

	If Select("QRYSPK") > 0
	    dbSelectARea("QRYSPK")
	    dbCloseArea()
	Endif

	cQuerySPK := ChangeQuery(cQuerySPK)
	TCQUERY cQuerySPK NEW ALIAS "QRYSPK"

	While (QRYSPK->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPK->PK_HRSABO,nSaldo)
        QRYSPK->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  14/06/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas   		  บฑฑ
ฑฑบ          ณ 16-HRS JUST GESTANTES do funcionแrio repasado no parโmetro.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrGesta (cMat,dDataIni,dDataFim)

	Local cQuerySPK:=""
	Local nSaldo:=0
	
	cQuerySPK+=" SELECT "
	cQuerySPK+=" 	PK_DATA, "
	cQuerySPK+=" 	PK_HRSABO "
	cQuerySPK+=" FROM "
	cQuerySPK+="   "+RetSqlName("SPK")+" PK "
	cQuerySPK+=" WHERE "
	cQuerySPK+=" 	PK_MAT = '"+cMat+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	D_E_L_E_T_ <>'*' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_CODABO IN ('16') " 

	If Select("QRYSPK") > 0
	    dbSelectARea("QRYSPK")
	    dbCloseArea()
	Endif

	cQuerySPK := ChangeQuery(cQuerySPK)
	TCQUERY cQuerySPK NEW ALIAS "QRYSPK"

	While (QRYSPK->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPK->PK_HRSABO,nSaldo)
        QRYSPK->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  01/06/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas falta		  บฑฑ
ฑฑบ          ณ do funcionแrio repasado no parโmetro.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrFl004 (cMat,dDataIni,dDataFim)

	Local cQuerySPK:=""
	Local nSaldo:=0
	
	cQuerySPK+=" SELECT "
	cQuerySPK+=" 	PK_DATA, "
	cQuerySPK+=" 	PK_HRSABO "
	cQuerySPK+=" FROM "
	cQuerySPK+="   "+RetSqlName("SPK")+" PK "
	cQuerySPK+=" WHERE "
	cQuerySPK+=" 	PK_MAT = '"+cMat+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	D_E_L_E_T_ <>'*' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_CODABO IN ('004') " 

	If Select("QRYSPK") > 0
	    dbSelectARea("QRYSPK")
	    dbCloseArea()
	Endif

	cQuerySPK := ChangeQuery(cQuerySPK)
	TCQUERY cQuerySPK NEW ALIAS "QRYSPK"

	While (QRYSPK->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPK->PK_HRSABO,nSaldo)
        QRYSPK->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  01/06/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas faltas	  บฑฑ
ฑฑบ          ณ referente ao Covid do funcionแrio repasado no parโmetro.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrCovid (cMat,dDataIni,dDataFim)

	Local cQuerySPK:=""
	Local nSaldo:=0
	
	cQuerySPK+=" SELECT "
	cQuerySPK+=" 	PK_DATA, "
	cQuerySPK+=" 	PK_HRSABO "
	cQuerySPK+=" FROM "
	cQuerySPK+="   "+RetSqlName("SPK")+" PK "
	cQuerySPK+=" WHERE "
	cQuerySPK+=" 	PK_MAT = '"+cMat+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	D_E_L_E_T_ <>'*' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_CODABO IN ('14') " 

	If Select("QRYSPK") > 0
	    dbSelectARea("QRYSPK")
	    dbCloseArea()
	Endif

	cQuerySPK := ChangeQuery(cQuerySPK)
	TCQUERY cQuerySPK NEW ALIAS "QRYSPK"

	While (QRYSPK->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPK->PK_HRSABO,nSaldo)
        QRYSPK->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  25/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas totais	  บฑฑ
ฑฑบ          ณ de saldo atualizado do BH atual							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSldAtzBh (cMat,dDataIni,dDataFim)

	Local nSaldo:=0

	nSaldo := SubHoras(SomaHoras(fSmBhAtual(cMat,dDataIni,dDataFim,"1"),fSldBhAnt(cMat,DaySub(dDataIni,1))),fSmBhNegat(cMat,dDataIni,dDataFim))

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  25/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas de		  บฑฑ
ฑฑบ          ณ afastamento do funcionario durante o periodo				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrAtest (cMat,dDataIni,dDataFim,nHrMes)

	Local cQuerySR8:=""
	Local nQtdeDias:=0
	Local nHrAfast:=0
    Local cHrAfast:="00:00"
    Local cHrDia:= U_fConHora(((nHrMes/5)/5),",") //Fa็o a divisใo das horas mensais por semanas e por dia para chegar na hora diaria.

	Local cTurno:=AllTrim(fRetTurno(cMat))
	Local lTurno3:= (cTurno=="04")
	Local aPeriodo:={}
	Local cAfastaSPK:=0

	cQuerySR8+=" SELECT 
	cQuerySR8+=" 	R8.R8_DATAINI, "
	cQuerySR8+=" 	R8.R8_DATAFIM, "
	cQuerySR8+=" 	R8.R8_TIPOAFA "
	cQuerySR8+=" FROM "
	cQuerySR8+=" 	"+RetSqlName("SR8")+" R8 "
	cQuerySR8+=" 		INNER JOIN "+RetSqlName("RCM")+" RCM ON "
	cQuerySR8+=" 			RCM.RCM_TIPO = R8.R8_TIPOAFA AND RCM.D_E_L_E_T_ <>'*' "
	cQuerySR8+=" WHERE "
	cQuerySR8+=" 	R8.R8_MAT = '"+cMat+"' "
	cQuerySR8+=" 	AND "
	cQuerySR8+=" 	R8.R8_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySR8+=" 	and "
	cQuerySR8+=" 	((R8.R8_DATAINI BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"') "
    cQuerySR8+=" 	or  "
    cQuerySR8+=" 	(R8.R8_DATAFIM BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"') "
    cQuerySR8+=" 	or  "					
	cQuerySR8+=" 	(R8.R8_DATAINI < '"+DTOS(dDataIni)+"' AND R8.R8_DATAFIM > '"+DTOS(dDataFim)+"')) "
	cQuerySR8+=" 	AND "
    cQuerySR8+=" 	R8.D_E_L_E_T_ <>'*' "
	cQuerySR8+=" 	AND (RCM.RCM_TIPOAF IN ('1') OR R8.R8_TIPOAFA=20) "

	If Select("QRYSR8") > 0
	    dbSelectARea("QRYSR8")
	    dbCloseArea()
	Endif

	cQuerySR8 := ChangeQuery(cQuerySR8)
	TCQUERY cQuerySR8 NEW ALIAS "QRYSR8"

	While (QRYSR8->(!Eof()))
           
		if ((STOD(QRYSR8->R8_DATAINI) < mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) < mv_par04))

			If(lTurno3)
				aPeriodo:=fRetHr3tur(mv_par03,STOD(QRYSR8->R8_DATAFIM),.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(mv_par03,STOD(QRYSR8->R8_DATAFIM))
			EndIf
			
		ElseIf ((STOD(QRYSR8->R8_DATAINI) > mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) > mv_par04))
			
			If(lTurno3)
				aPeriodo:=fRetHr3tur(STOD(QRYSR8->R8_DATAINI),mv_par04,.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(STOD(QRYSR8->R8_DATAINI),mv_par04)
			EndIf

		ElseIf ((STOD(QRYSR8->R8_DATAINI) >= mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) <= mv_par04))

			If(lTurno3)
				aPeriodo:=fRetHr3tur(STOD(QRYSR8->R8_DATAFIM),STOD(QRYSR8->R8_DATAINI),.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(STOD(QRYSR8->R8_DATAFIM),STOD(QRYSR8->R8_DATAINI))
			EndIf

		ElseIf (STOD(QRYSR8->R8_DATAINI) <= mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) >= mv_par04)

			If(lTurno3)
				aPeriodo:=fRetHr3tur(mv_par03,mv_par04,.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(mv_par03,mv_par04)
			EndIf

		EndIf

 		QRYSR8->(DBSkip())
		
	EndDo

	If(!lTurno3)
		If(cTurno=='13'.or.cTurno=='20')
			cHrDia:='08,37'
		EndIf
		nHrAfast:= (fHrToMin(cHrDia)*(nQtdeDias))/60 //Transformo a hora diaria em minutos e multiplico pelos dias vแlidos e o resultado divido por 60
		cHrAfast:= U_fConHora(nHrAfast,":")
		
	EndIf

	cAfastaSPK:=AllTrim(cValToChar(fSmHrSPK5(cMat,dDataIni,dDataFim)))
	cHrAfast:=SomaHoras(cValToChar(cHrAfast),cAfastaSPK)
	cHrAfast:= StrTran(cValToChar(cHrAfast),".",":")

Return cHrAfast


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  30/08/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas faltas	  บฑฑ
ฑฑบ          ณ justificadas da situa็ใo 005 - Atestado da tabela SPK.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrSPK5 (cMat,dDataIni,dDataFim)

	Local cQuerySPK:=""
	Local nSaldo:=0
	
	cQuerySPK+=" SELECT "
	cQuerySPK+=" 	PK_DATA, "
	cQuerySPK+=" 	PK_HRSABO "
	cQuerySPK+=" FROM "
	cQuerySPK+="   "+RetSqlName("SPK")+" PK "
	cQuerySPK+=" WHERE "
	cQuerySPK+=" 	PK_MAT = '"+cMat+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	D_E_L_E_T_ <>'*' "
	cQuerySPK+=" 	AND "
	cQuerySPK+=" 	PK_CODABO IN ('005') " //Katie solicitou para nใo aparecer com HR justificada cursos externos e viagens a cliente.
	
	//Kati๊ pediu para remover a situa็ใo 14 - FALTA JUST COVID-19, 004 - hora falta e 16 - HRS JUST GESTANTES.

	//CODABO 007 nใo ้ visto pois ้ quando foi colocada as horas justificadas para BH, isso foi feito pois essas horas apareciam tanto nas horas justificadas como no BH.

	If Select("QRYSPK") > 0
	    dbSelectARea("QRYSPK")
	    dbCloseArea()
	Endif

	cQuerySPK := ChangeQuery(cQuerySPK)
	TCQUERY cQuerySPK NEW ALIAS "QRYSPK"

	While (QRYSPK->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPK->PK_HRSABO,nSaldo)
        QRYSPK->(DBSkip())
		
    EndDo

Return nSaldo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  25/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas de		  บฑฑ
ฑฑบ          ณ afastamento do funcionario durante o periodo para o 		  บฑฑ
ฑฑบ          ณ o ABSENTEISMO									 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrAtABS (cMat,dDataIni,dDataFim,nHrMes)

	Local cQuerySR8:=""
	Local nQtdeDias:=0
	Local nHrAfast:=0
    Local cHrAfast:="00:00"
    Local cHrDia:= U_fConHora(((nHrMes/5)/5),",") //Fa็o a divisใo das horas mensais por semanas e por dia para chegar na hora diaria.

	Local cTurno:=AllTrim(fRetTurno(cMat))
	Local lTurno3:= (cTurno=="04")
	Local aPeriodo:={}

	cQuerySR8+=" SELECT 
	cQuerySR8+=" 	R8.R8_DATAINI, "
	cQuerySR8+=" 	R8.R8_DATAFIM, "
	cQuerySR8+=" 	R8.R8_TIPOAFA "
	cQuerySR8+=" FROM "
	cQuerySR8+=" 	"+RetSqlName("SR8")+" R8 "
	cQuerySR8+=" 		INNER JOIN "+RetSqlName("RCM")+" RCM ON "
	cQuerySR8+=" 			RCM.RCM_TIPO = R8.R8_TIPOAFA AND RCM.D_E_L_E_T_ <>'*' "
	cQuerySR8+=" WHERE "
	cQuerySR8+=" 	R8.R8_MAT = '"+cMat+"' "
	cQuerySR8+=" 	AND "
	cQuerySR8+=" 	R8.R8_FILIAL = '"+xFilial("SPK")+"' "
	cQuerySR8+=" 	and "
	cQuerySR8+=" 	((R8.R8_DATAINI BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"') "
    cQuerySR8+=" 	or  "
    cQuerySR8+=" 	(R8.R8_DATAFIM BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"') "
    cQuerySR8+=" 	or  "					
	cQuerySR8+=" 	(R8.R8_DATAINI < '"+DTOS(dDataIni)+"' AND R8.R8_DATAFIM > '"+DTOS(dDataFim)+"')) "
	cQuerySR8+=" 	AND "
    cQuerySR8+=" 	R8.D_E_L_E_T_ <>'*' "
	cQuerySR8+=" 	AND (RCM.RCM_TIPOAF IN ('1') OR R8.R8_TIPOAFA=20) "

	cQuerySR8+=" 	AND (RCM.RCM_TIPO NOT IN ('006','023')) "

	If Select("QRYSR8") > 0
	    dbSelectARea("QRYSR8")
	    dbCloseArea()
	Endif

	cQuerySR8 := ChangeQuery(cQuerySR8)
	TCQUERY cQuerySR8 NEW ALIAS "QRYSR8"

	While (QRYSR8->(!Eof()))
           
		if ((STOD(QRYSR8->R8_DATAINI) < mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) < mv_par04))

			If(lTurno3)
				aPeriodo:=fRetHr3tur(mv_par03,STOD(QRYSR8->R8_DATAFIM),.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(mv_par03,STOD(QRYSR8->R8_DATAFIM))
			EndIf
			
		ElseIf ((STOD(QRYSR8->R8_DATAINI) > mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) > mv_par04))
			
			If(lTurno3)
				aPeriodo:=fRetHr3tur(STOD(QRYSR8->R8_DATAINI),mv_par04,.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(STOD(QRYSR8->R8_DATAINI),mv_par04)
			EndIf

		ElseIf ((STOD(QRYSR8->R8_DATAINI) >= mv_par03 .and. STOD(QRYSR8->R8_DATAINI) < mv_par04) .and. (STOD(QRYSR8->R8_DATAFIM) > mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) <= mv_par04))

			If(lTurno3)
				aPeriodo:=fRetHr3tur(STOD(QRYSR8->R8_DATAFIM),STOD(QRYSR8->R8_DATAINI),.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(STOD(QRYSR8->R8_DATAFIM),STOD(QRYSR8->R8_DATAINI))
			EndIf

		ElseIf (STOD(QRYSR8->R8_DATAINI) <= mv_par03 .and. STOD(QRYSR8->R8_DATAFIM) >= mv_par04)

			If(lTurno3)
				aPeriodo:=fRetHr3tur(mv_par03,mv_par04,.T.)
				cHrAfast:=SomaHoras(cHrAfast,aPeriodo[1][1][7])
			Else
				nQtdeDias:=nQtdeDias+U_fDiaUtil(mv_par03,mv_par04)
			EndIf

		EndIf

 		QRYSR8->(DBSkip())
		
	EndDo

	If(!lTurno3)
		If(cTurno=='13'.or.cTurno=='20')
			cHrDia:='08,37'
		EndIf
		nHrAfast:= (fHrToMin(cHrDia)*(nQtdeDias))/60 //Transformo a hora diaria em minutos e multiplico pelos dias vแlidos e o resultado divido por 60
		cHrAfast:= U_fConHora(nHrAfast,":")
		
	EndIf
Return cHrAfast

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  27/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas de		  บฑฑ
ฑฑบ          ณ falta injustificada do funcionario durante o periodo		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrFalta (cMat,dDataIni,dDataFim)

	Local cQuerySPH:=""
	Local nSaldo:=0

	cQuerySPH += " SELECT "
	cQuerySPH += " PH_DATA, "
	cQuerySPH += " PH_PD, "
	cQuerySPH += " PH_PDI, "
	cQuerySPH += " PH_QUANTC "
	cQuerySPH += " FROM "
	cQuerySPH += " "+RetSqlName("SPH")+" PH "
	cQuerySPH += " INNER JOIN "+RetSqlName("SP9")+" P9 ON "
	cQuerySPH += " P9.P9_CODIGO = PH.PH_PDI  AND P9.D_E_L_E_T_<>'*' "
	cQuerySPH += " WHERE "
	cQuerySPH += " PH.PH_MAT = '"+cMat+"' "
	cQuerySPH += " AND "
	cQuerySPH += " PH.PH_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPH += " AND "
	cQuerySPH += " PH.D_E_L_E_T_<>'*' "
	cQuerySPH += " AND "
	cQuerySPH += " PH.PH_PDI IN ('410','426','429','481','420') "
	cQuerySPH += " AND "
	cQuerySPH += " PH.PH_FILIAL='"+xFilial("SPH")+"' "
	cQuerySPH += " AND "
	cQuerySPH += " P9.P9_FILIAL='"+xFilial("SP9")+"' "

	/*and
	P9.P9_CLASEV = '02';*/ // esta condi็ใo pega s๓ o que ้ hora falta

	If Select("QRYSPH") > 0
		dbSelectARea("QRYSPH")
		dbCloseArea()
	Endif

	cQuerySPH := ChangeQuery(cQuerySPH)
	TCQUERY cQuerySPH NEW ALIAS "QRYSPH"

	While (QRYSPH->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPH->PH_QUANTC,nSaldo)
        QRYSPH->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  28/11/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas extras 	  บฑฑ
ฑฑบ          ณ (pagas) para o funcionario								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmHrExtra (cMat,dDataIni,dDataFim)

	Local cQuerySPH:=""
	Local nSaldo:=0

	cQuerySPH += " SELECT "
	cQuerySPH += " 	PH_DATA, "
	cQuerySPH += " 	PH_PD, "
	cQuerySPH += " 	PH_PDI, "
	cQuerySPH += " 	PH_QUANTC "
	cQuerySPH += " FROM "
	cQuerySPH += " 	"+RetSqlName("SPH")+" PH "
	cQuerySPH += " 		INNER JOIN "+RetSqlName("SP9")+" P9 ON "
	cQuerySPH += " 			P9.P9_CODIGO = PH.PH_PDI  AND P9.D_E_L_E_T_<>'*' "
	cQuerySPH += " WHERE "
	cQuerySPH += " 	PH.PH_MAT = '"+cMat+"' "
	cQuerySPH += " 	AND "
	cQuerySPH += " 	PH.PH_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPH += " 	AND "
	cQuerySPH += " 	PH.D_E_L_E_T_<>'*' "
	cQuerySPH += " 	AND "
	cQuerySPH += " 	PH.PH_PD IN ('105','107') " //Hr. Extra 50% da folha e Hr. Extra 100% da folha
	cQuerySPH += " 	AND "
	cQuerySPH += " 	PH.PH_PDI <> '109' "
	cQuerySPH += " 	AND "
	cQuerySPH += " 	PH.PH_FILIAL='"+xFilial("SPH")+"' "
	cQuerySPH += " 	AND "
	cQuerySPH += " 	P9.P9_FILIAL='"+xFilial("SP9")+"' "

	If Select("QRYSPH") > 0
		dbSelectARea("QRYSPH")
		dbCloseArea()
	Endif

	cQuerySPH := ChangeQuery(cQuerySPH)
	TCQUERY cQuerySPH NEW ALIAS "QRYSPH"

	While (QRYSPH->(!Eof()))
        
        nSaldo:=SomaHoras(QRYSPH->PH_QUANTC,nSaldo)
        QRYSPH->(DBSkip())
		
    EndDo

Return nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED314    บAutor  ณWillian Wamser Rosa    บ Data ณ  09/12/19บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEsta fun็ใo tem como objetivo retornar as horas negativas	  บฑฑ
ฑฑบ          ณdo BH do funcionแrio repasado no parametro.			      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSmBhNegat (cMat,dDataIni,dDataFim)

    Local cQuerySPI:=""
    Local nSaldoTot:=0

    cQuerySPI+=" SELECT "
	cQuerySPI+="    PI.PI_QUANTV "
	cQuerySPI+=" FROM "
	cQuerySPI+="   "+RetSqlName("SPI")+" PI "
	cQuerySPI+="        INNER JOIN "+RetSqlName("SP9")+" P9 ON  "
	cQuerySPI+="            P9.P9_CODIGO = PI.PI_PD AND P9.D_E_L_E_T_<>'*' AND P9.P9_FILIAL ='"+xFilial("SP9")+"'"
	cQuerySPI+=" WHERE  "
	cQuerySPI+="    PI.PI_MAT = '"+QRY->MATRICULA+"' "
	cQuerySPI+="    AND "
	cQuerySPI+="    PI.PI_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
	cQuerySPI+="    AND "
    cQuerySPI+="    PI.D_E_L_E_T_<>'*' "
	cQuerySPI+="    AND "
	cQuerySPI+="    P9.P9_TIPOCOD = '2' "
	cQuerySPI+="    AND "
	cQuerySPI+="    PI.PI_FILIAL ='"+xFilial("SPI")+"' "
	
    If Select("QRYSPI") > 0
	    dbSelectARea("QRYSPI")
	    dbCloseArea()
	Endif

	cQuerySPI := ChangeQuery(cQuerySPI)
	TCQUERY cQuerySPI NEW ALIAS "QRYSPI"

    While (QRYSPI->(!Eof()))
        
        nSaldoTot:=SomaHoras(QRYSPI->PI_QUANTV,nSaldoTot)
        QRYSPI->(DBSkip())
    EndDo

Return nSaldoTot

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Matricula de"	 	 	 			 ,"","","mv_ch1","C",6,0,1,"G","","SRA","","","mv_par01","","","","","","","","","","","","","","","","",{"Matric๚la inicial de funcionแrio"},{""},{""})
    U_XPutSx1(cPerg,"02","Matricula at้"	 	 			 ,"","","mv_ch2","C",6,0,1,"G","","SRA","","","mv_par02","","","","","","","","","","","","","","","","",{"Matric๚la final de funcionแrio"},{""},{""})
    U_XPutSx1(cPerg,"03","Data Inicial"	         			 ,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Emissใo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Data Final"	         			 ,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Emissใo Final"},{""},{""})
	U_xPutSx1(cPerg,"05","Descontar Demitidos?" 			 ,"","","mv_ch5","N",1,0,1,"C","","","","","mv_par05","Sim","","","","Nใo","","","","","","","","","","","",{"Sim"},{"Nใo"})
    
Return

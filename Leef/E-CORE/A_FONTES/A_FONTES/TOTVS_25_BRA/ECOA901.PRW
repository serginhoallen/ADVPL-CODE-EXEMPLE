 #Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOA901  ³ Autor ³ Manoel M              ³ Data ³23/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Refresh Entidades Contabeis                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOA901()                                                  ³±±
±±³ Atualizado por Assis em : 28/12/20 16:10  - testando a existencia     ³±±
±±³ dos camps antes do Update                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOA901()

Local cQuery := ""
Local cEol:=Chr(13)+Chr(10)
Local aEmp:={"01","02","03"}       
Local nK
If !Msgbox("Do you confirm the reprocessing of Management Entities?","Confirm?","YESNO")
	Return 
End

/*
	If SD2->(FieldPos("D2_CLORCD")) > 0 .and. SC6->(FieldPos("C6_CLORCD")) > 0
	Code de exmplo para testar a existentcia dos campos.
*/


FOR NK:=1 TO LEN(aEmp)
	
	cQuery := " UPDATE SC6"+aEmp[nK]+"0"+cEol
	cQuery += " SET "+cEol
	If SC6->(FieldPos("C6_CCUSTO")) > 0 .and. CNB->(FieldPos("CNB_CC")) > 0
		cQuery += "     C6_CCUSTO= CASE RTRIM(LTRIM(C6_CCUSTO))  WHEN '' THEN CNB_CC ELSE C6_CCUSTO END,"+cEol
	endif
	If SC6->(FieldPos("C6_CLVL")) > 0 .and. CNB->(FieldPos("CNB_CLVL")) > 0
		cQuery += " 	C6_CLVL=   CASE RTRIM(LTRIM(C6_CLVL))  WHEN '' THEN CNB_CLVL ELSE C6_CLVL END,"+cEol
	endif
	If SC6->(FieldPos("C6_ITEMCC")) > 0 .and. CNB->(FieldPos("CNB_ITEMCT")) > 0
		cQuery += " 	C6_ITEMCC= CASE RTRIM(LTRIM(C6_ITEMCC))  WHEN '' THEN CNB_ITEMCT ELSE C6_ITEMCC END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC05CR")) > 0 .and. CNB->(FieldPos("CNB_EC05CR")) > 0
		cQuery += "		C6_EC05CR= CASE RTRIM(LTRIM(C6_EC05CR))  WHEN '' THEN CNB_EC05CR ELSE C6_EC05CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC06CR")) > 0 .and. CNB->(FieldPos("CNB_EC06CR")) > 0
		cQuery += "		C6_EC06CR= CASE RTRIM(LTRIM(C6_EC06CR))  WHEN '' THEN CNB_EC06CR ELSE C6_EC06CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC07CR")) > 0 .and. CNB->(FieldPos("CNB_EC07CR")) > 0
		cQuery += "		C6_EC07CR= CASE RTRIM(LTRIM(C6_EC07CR))  WHEN '' THEN CNB_EC07CR ELSE C6_EC07CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC08CR")) > 0 .and. CNB->(FieldPos("CNB_EC08CR")) > 0
		cQuery += "		C6_EC08CR= CASE RTRIM(LTRIM(C6_EC08CR))  WHEN '' THEN CNB_EC08CR ELSE C6_EC08CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC09CR")) > 0 .and. CNB->(FieldPos("CNB_EC09CR")) > 0
		cQuery += "		C6_EC09CR= CASE RTRIM(LTRIM(C6_EC09CR))  WHEN '' THEN CNB_EC09CR ELSE C6_EC09CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC10C")) > 0 .and. CNB->(FieldPos("CN9_ACNID")) > 0
		cQuery += "		C6_EC10C =	CASE RTRIM(LTRIM(C6_EC10C))  WHEN '' THEN CN9_ACNID ELSE C6_EC10C END,"+cEol
	endif
	If SC6->(FieldPos("C6_CLORCC")) > 0 .and. CNB->(FieldPos("CNB_CLORCC")) > 0
		cQuery += "		C6_CLORCC=	CASE RTRIM(LTRIM(C6_CLORCC))  WHEN '' THEN CNB_CLORCC ELSE C6_CLORCC END,"+cEol
	endif
	If SC6->(FieldPos("C6_OPERC")) > 0 .and. CNB->(FieldPos("CNB_OPERC")) > 0
		cQuery += "		C6_OPERC=	CASE RTRIM(LTRIM(C6_OPERC))  WHEN '' THEN CNB_OPERC ELSE C6_OPERC END,"+cEol
	endif
	If SC6->(FieldPos("C6_UNIORC")) > 0 .and. SC6->(FieldPos("C6_CLI")) > 0
		cQuery += "		C6_UNIORC=	CASE RTRIM(LTRIM(C6_UNIORC))  WHEN '' THEN C6_CLI ELSE C6_UNIORC END"+cEol
	endif
	cQuery += "	FROM CNB"+aEmp[nK]+"0 CNB, CN9"+aEmp[nK]+"0 CN9, SC5"+aEmp[nK]+"0 SC5"+cEol
	cQuery += "	WHERE CNB.D_E_L_E_T_=''"+cEol
	cQuery += "	AND SC6"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += "	AND CN9.D_E_L_E_T_=''"+cEol
	cQuery += "	AND SC5.D_E_L_E_T_=''"+cEol
	cQuery += "	AND C5_NUM=C6_NUM"+cEol
	cQuery += "	AND C5_MDCONTR <>''"+cEol
	cQuery += "	AND CN9_NUMERO=C5_MDCONTR"+cEol
	cQuery += "	AND CNB_CONTRA=CN9_NUMERO"+cEol
	cQuery += "	AND CNB_REVISA=CN9_REVISA"+cEol
	cQuery += "	AND CNB_ITEM=C6_ITEMED"+cEol
	cQuery += "	AND C6_TPWORK=''"+cEol
	cQuery += "	
	cQuery += "	UPDATE SC6"+aEmp[nK]+"0"+cEol
	cQuery += "	SET "+cEol
	If SC6->(FieldPos("C6_CCUSTO")) > 0 .and. SZ3->(FieldPos("Z3_CC")) > 0
		cQuery += "	    C6_CCUSTO=	CASE RTRIM(LTRIM(C6_CCUSTO))  WHEN '' THEN Z3_CC ELSE C6_CCUSTO END,"+cEol
	endif
	If SC6->(FieldPos("C6_CLVL")) > 0 .and. SZ3->(FieldPos("Z3_CLVL")) > 0
		cQuery += "		C6_CLVL=	CASE RTRIM(LTRIM(C6_CLVL))  WHEN '' THEN Z3_CLVL ELSE C6_CLVL END,"+cEol
	endif
	If SC6->(FieldPos("C6_ITEMCC")) > 0 .and. SZ3->(FieldPos("Z3_ITEMCT")) > 0
		cQuery += "		C6_ITEMCC= CASE RTRIM(LTRIM(C6_ITEMCC))  WHEN '' THEN Z3_ITEMCT ELSE C6_ITEMCC END,"+cEol
    endif
	If SC6->(FieldPos("C6_EC05CR")) > 0 .and. SZ3->(FieldPos("Z3_EC05DB")) > 0
		cQuery += "		C6_EC05CR= CASE RTRIM(LTRIM(C6_EC05CR))  WHEN '' THEN Z3_EC05DB ELSE C6_EC05CR END,"+cEol
    endif
	If SC6->(FieldPos("C6_EC06CR")) > 0 .and. SZ3->(FieldPos("Z3_EC06DB")) > 0
		cQuery += "		C6_EC06CR= CASE RTRIM(LTRIM(C6_EC06CR))  WHEN '' THEN Z3_EC06DB ELSE C6_EC06CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC07CR")) > 0 .and. SZ3->(FieldPos("Z3_EC07DB")) > 0
		cQuery += "		C6_EC07CR= CASE RTRIM(LTRIM(C6_EC07CR))  WHEN '' THEN Z3_EC07DB ELSE C6_EC07CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC08CR")) > 0 .and. SZ3->(FieldPos("Z3_EC08DB")) > 0
		cQuery += "		C6_EC08CR= CASE RTRIM(LTRIM(C6_EC08CR))  WHEN '' THEN Z3_EC08DB ELSE C6_EC08CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_EC09CR")) > 0 .and. SZ3->(FieldPos("Z3_EC09DB")) > 0
		cQuery += "		C6_EC09CR= CASE RTRIM(LTRIM(C6_EC09CR))  WHEN '' THEN Z3_EC09DB ELSE C6_EC09CR END,"+cEol
	endif
	If SC6->(FieldPos("C6_CLORCC")) > 0 .and. SZ3->(FieldPos("Z3_CLORCC")) > 0
		cQuery += "		C6_CLORCC=	CASE RTRIM(LTRIM(C6_CLORCC))  WHEN '' THEN Z3_CLORCC ELSE C6_CLORCC END,"+cEol
	endif
	If SC6->(FieldPos("C6_OPERC")) > 0 .and. SZ3->(FieldPos("Z3_OPERC")) > 0
		cQuery += "		C6_OPERC=	CASE RTRIM(LTRIM(C6_OPERC))  WHEN '' THEN Z3_OPERC ELSE C6_OPERC END"+cEol
	endif
	cQuery += "	FROM SZ3010 SZ3, SC5"+aEmp[nK]+"0 SC5"+cEol
	cQuery += "	WHERE SZ3.D_E_L_E_T_=''"+cEol
	cQuery += "	AND SC6"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += "	AND Z3_CODIGO=C6_EC10C"+cEol
	cQuery += "	AND SC5.D_E_L_E_T_=''"+cEol
	cQuery += "	AND C5_NUM=C6_NUM"+cEol
	cQuery += "	AND C5_MDCONTR<>''"+cEol
	cQuery += "	AND C6_TPWORK=''"+cEol
	
	cQuery += "	UPDATE SC6"+aEmp[nK]+"0"+cEol
	cQuery += "	SET "
	if SC6->(FieldPos("C6_CCUSTO")) > 0 .and. SB1->(FieldPos("B1_CC")) > 0
		cQuery += "		C6_CCUSTO=	CASE RTRIM(LTRIM(C6_CCUSTO))  WHEN '' THEN B1_CC ELSE C6_CCUSTO END,"+cEol
	endif
	if SC6->(FieldPos("C6_CLVL")) > 0 .and. SB1->(FieldPos("B1_CLVL")) > 0
		cQuery += "		C6_CLVL=	CASE RTRIM(LTRIM(C6_CLVL))  WHEN '' THEN B1_CLVL ELSE C6_CLVL END,"+cEol
	endif
	if SC6->(FieldPos("C6_ITEMCC")) > 0 .and. SB1->(FieldPos("B1_ITEMCC")) > 0
		cQuery += "		C6_ITEMCC= CASE RTRIM(LTRIM(C6_ITEMCC))  WHEN '' THEN B1_ITEMCC ELSE C6_ITEMCC END,"+cEol
	endif
	if SC6->(FieldPos("C6_EC05CR")) > 0 .and. SB1->(FieldPos("B1_EC05CR")) > 0
		cQuery += "		C6_EC05CR= CASE RTRIM(LTRIM(C6_EC05CR))  WHEN '' THEN B1_EC05CR ELSE C6_EC05CR END,"+cEol
	endif
	if SC6->(FieldPos("C6_EC06CR")) > 0 .and. SB1->(FieldPos("B1_EC06CR")) > 0
		cQuery += "		C6_EC06CR= CASE RTRIM(LTRIM(C6_EC06CR))  WHEN '' THEN B1_EC06CR ELSE C6_EC06CR END,"+cEol
	endif
	if SC6->(FieldPos("C6_EC07CR")) > 0 .and. SB1->(FieldPos("B1_EC07CR")) > 0
		cQuery += "		C6_EC07CR= CASE RTRIM(LTRIM(C6_EC07CR))  WHEN '' THEN B1_EC07CR ELSE C6_EC07CR END,"+cEol
	endif
	if SC6->(FieldPos("C6_EC08CR")) > 0 .and. SB1->(FieldPos("B1_EC08CR")) > 0
		cQuery += "		C6_EC08CR= CASE RTRIM(LTRIM(C6_EC08CR))  WHEN '' THEN B1_EC08CR ELSE C6_EC08CR END,"+cEol
	endif
	if SC6->(FieldPos("C6_EC09CR")) > 0 .and. SB1->(FieldPos("B1_EC09CR")) > 0
		cQuery += "		C6_EC09CR= CASE RTRIM(LTRIM(C6_EC09CR))  WHEN '' THEN B1_EC09CR ELSE C6_EC09CR END,"+cEol
	endif
	if SC6->(FieldPos("C6_CLORCC")) > 0 .and. SB1->(FieldPos("B1_CLORCC")) > 0
		cQuery += "		C6_CLORCC=	CASE RTRIM(LTRIM(C6_CLORCC))  WHEN '' THEN B1_CLORCC ELSE C6_CLORCC END,"+cEol
	endif
	if SC6->(FieldPos("C6_OPERC")) > 0 .and. SB1->(FieldPos("B1_OPERC")) > 0
		cQuery += "		C6_OPERC=	CASE RTRIM(LTRIM(C6_OPERC))  WHEN '' THEN B1_OPERC ELSE C6_OPERC END"+cEol
	endif
	cQuery += "	FROM SB1"+aEmp[nK]+"0 SB1, SC5"+aEmp[nK]+"0 SC5"+cEol
	cQuery += "	WHERE SB1.D_E_L_E_T_=''"+cEol
	cQuery += "	AND SC5.D_E_L_E_T_=''"+cEol
	cQuery += "	AND SC6"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += "	AND B1_COD=C6_PRODUTO"+cEol
	cQuery += "	AND C5_NUM=C6_NUM"+cEol
	cQuery += "	AND C5_MDCONTR<>''"+cEol
	cQuery += "	AND C6_TPWORK=''"+cEol
	
	MEMOWRITE("\logs\ECOA091_1.SQL", cQuery)
	
	nRet:=TcSqlExec(cQuery)  
	
	If nRet<>0
		Alert(TCSQLERROR())
	else
		MSGINFO("Reprocessing of the company "+aEmp[nK]+" (step 1) completed.")
	End         
Next

FOR NK:=1 TO LEN(aEmp)
	
	cQuery := " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET Z2_CC='',"+cEol
	cQuery += " Z2_CLASSE='',"+cEol
	cQuery += " Z2_ITEM='',"+cEol
	cQuery += " Z2_EC05='',"+cEol
	cQuery += " Z2_EC06='',"+cEol
	cQuery += " Z2_EC07='',"+cEol
	cQuery += " Z2_EC08='',"+cEol
	cQuery += " Z2_EC09='',"+cEol
	cQuery += " Z2_CLORCC='',"+cEol
	cQuery += " Z2_CLORCD='',"+cEol
	cQuery += " Z2_OPERC='',"+cEol
	cQuery += " Z2_OPERD='',"+cEol
	cQuery += " Z2_UNIDORC=LEFT(Z2_CLIENTE ,6)"+cEol
	
	cQuery += " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET "
	if SZ2->(FieldPos("Z2_CC")) > 0 .and. CNB->(FieldPos("CNB_CC")) > 0
		cQuery += " Z2_CC=CNB_CC,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLASSE")) > 0 .and. CNB->(FieldPos("CNB_CLVL")) > 0
		cQuery += " Z2_CLASSE=CNB_CLVL,"+cEol
	endif
	if SZ2->(FieldPos("Z2_ITEM")) > 0 .and. CNB->(FieldPos("CNB_ITEMCT")) > 0
		cQuery += " Z2_ITEM=CNB_ITEMCT,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC05")) > 0 .and. CNB->(FieldPos("CNB_EC05DB")) > 0
		cQuery += " Z2_EC05=CNB_EC05DB,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC06")) > 0 .and. CNB->(FieldPos("CNB_EC06DB")) > 0
		cQuery += " Z2_EC06=CNB_EC06DB,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC07")) > 0 .and. CNB->(FieldPos("CNB_EC07DB")) > 0
		cQuery += " Z2_EC07=CNB_EC07DB,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC08")) > 0 .and. CNB->(FieldPos("CNB_EC08DB")) > 0
		cQuery += " Z2_EC08=CNB_EC08DB,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC09")) > 0 .and. CNB->(FieldPos("CNB_EC09DB")) > 0
		cQuery += " Z2_EC09=CNB_EC09DB,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCC")) > 0 .and. CNB->(FieldPos("CNB_CLORCC")) > 0
		cQuery += " Z2_CLORCC=CNB_CLORCC,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCD")) > 0 .and. CNB->(FieldPos("CNB_CLORCD")) > 0
		cQuery += " Z2_CLORCD=CNB_CLORCD,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERC")) > 0 .and. CNB->(FieldPos("CNB_OPERC")) > 0
		cQuery += " Z2_OPERC=CNB_OPERC,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERD")) > 0 .and. CNB->(FieldPos("CNB_OPERD")) > 0
		cQuery += " Z2_OPERD=CNB_OPERD,"+cEol
	endif
	if SZ2->(FieldPos("Z2_UNIDORC")) > 0 
		cQuery += " Z2_UNIDORC=LEFT(Z2_CLIENTE ,6)"+cEol
	endif
	cQuery += " FROM CNB"+aEmp[nK]+"0 CNB"+cEol
	cQuery += " WHERE SZ2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND CNB.D_E_L_E_T_=''"+cEol
	cQuery += " AND CNB_CONTRA=Z2_CONTRAT"+cEol
	cQuery += " AND CNB_REVISA=Z2_REVISA"+cEol
	cQuery += " AND CNB_PRODUT=Z2_PROMED"+cEol
	cQuery += " AND Z2_CONTRAT<>''"+cEol
	
	cQuery += " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET  "
	if SZ2->(FieldPos("Z2_CC")) > 0 .and. SZ3->(FieldPos("Z3_CC")) > 0
	cQuery += " Z2_CC=CASE RTRIM(LTRIM(Z2_CC)) WHEN '' THEN Z3_CC ELSE Z2_CC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLASSE")) > 0 .and. SZ3->(FieldPos("Z3_CLVL")) > 0
	cQuery += " Z2_CLASSE=CASE RTRIM(LTRIM(Z2_CLASSE)) WHEN '' THEN Z3_CLVL ELSE Z2_CLASSE END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_ITEM")) > 0 .and. SZ3->(FieldPos("Z3_ITEMCT")) > 0
	cQuery += " Z2_ITEM=CASE RTRIM(LTRIM(Z2_ITEM)) WHEN '' THEN Z3_ITEMCT ELSE Z2_ITEM END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC05")) > 0 .and. SZ3->(FieldPos("Z3_EC05DB")) > 0
	cQuery += " Z2_EC05=CASE RTRIM(LTRIM(Z2_EC05)) WHEN '' THEN Z3_EC05DB ELSE Z2_EC05 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC06")) > 0 .and. SZ3->(FieldPos("Z3_EC06DB")) > 0
	cQuery += " Z2_EC06=CASE RTRIM(LTRIM(Z2_EC06)) WHEN '' THEN Z3_EC06DB ELSE Z2_EC06 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC07")) > 0 .and. SZ3->(FieldPos("Z3_EC07DB")) > 0
	cQuery += " Z2_EC07=CASE RTRIM(LTRIM(Z2_EC07)) WHEN '' THEN Z3_EC07DB ELSE Z2_EC07 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC08")) > 0 .and. SZ3->(FieldPos("Z3_EC08DB")) > 0
	cQuery += " Z2_EC08=CASE RTRIM(LTRIM(Z2_EC08)) WHEN '' THEN Z3_EC08DB ELSE Z2_EC08 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC09")) > 0 .and. SZ3->(FieldPos("Z3_EC09DB")) > 0
	cQuery += " Z2_EC09=CASE RTRIM(LTRIM(Z2_EC09)) WHEN '' THEN Z3_EC09DB ELSE Z2_EC09 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCC")) > 0 .and. SZ3->(FieldPos("Z3_CLORCC")) > 0
	cQuery += " Z2_CLORCC=CASE RTRIM(LTRIM(Z2_CLORCC)) WHEN '' THEN Z3_CLORCC ELSE Z2_CLORCC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCD")) > 0 .and. SZ3->(FieldPos("Z3_CLORCD")) > 0
	cQuery += " Z2_CLORCD=CASE RTRIM(LTRIM(Z2_CLORCD)) WHEN '' THEN Z3_CLORCD ELSE Z2_CLORCD END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERC")) > 0 .and. SZ3->(FieldPos("Z3_OPERC")) > 0
	cQuery += " Z2_OPERC=CASE RTRIM(LTRIM(Z2_OPERC)) WHEN '' THEN Z3_OPERC ELSE Z2_OPERC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERD")) > 0 .and. SZ3->(FieldPos("Z3_OPERD")) > 0
	cQuery += " Z2_OPERD=CASE RTRIM(LTRIM(Z2_OPERD)) WHEN '' THEN Z3_OPERD ELSE Z2_OPERD END"+cEol
	endif
	cQuery += " FROM SZ3010 SZ3"+cEol
	cQuery += " WHERE SZ2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND SZ3.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_EC10=Z3_CODIGO"+cEol
	cQuery += " AND Z2_EC10<>''"+cEol
	cQuery += " AND Z2_MASTER=''"+cEol
	

	cQuery += " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET "
	if SZ2->(FieldPos("Z2_CC")) > 0 .and. SZ3->(FieldPos("Z3_CC")) > 0
	cQuery += " Z2_CC=CASE RTRIM(LTRIM(Z2_CC)) WHEN '' THEN Z3_CC ELSE Z2_CC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLASSE")) > 0 .and. SZ3->(FieldPos("Z3_CLVL")) > 0
	cQuery += " Z2_CLASSE=CASE RTRIM(LTRIM(Z2_CLASSE)) WHEN '' THEN Z3_CLVL ELSE Z2_CLASSE END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_ITEM")) > 0 .and. SZ3->(FieldPos("Z3_ITEMCT")) > 0
	cQuery += " Z2_ITEM=CASE RTRIM(LTRIM(Z2_ITEM)) WHEN '' THEN Z3_ITEMCT ELSE Z2_ITEM END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC05")) > 0 .and. SZ3->(FieldPos("Z3_EC05DB")) > 0
	cQuery += " Z2_EC05=CASE RTRIM(LTRIM(Z2_EC05)) WHEN '' THEN Z3_EC05DB ELSE Z2_EC05 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC06")) > 0 .and. SZ3->(FieldPos("Z3_EC06DB")) > 0
	cQuery += " Z2_EC06=CASE RTRIM(LTRIM(Z2_EC06)) WHEN '' THEN Z3_EC06DB ELSE Z2_EC06 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC07")) > 0 .and. SZ3->(FieldPos("Z3_EC07DB")) > 0
	cQuery += " Z2_EC07=CASE RTRIM(LTRIM(Z2_EC07)) WHEN '' THEN Z3_EC07DB ELSE Z2_EC07 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC08")) > 0 .and. SZ3->(FieldPos("Z3_EC08DB")) > 0
	cQuery += " Z2_EC08=CASE RTRIM(LTRIM(Z2_EC08)) WHEN '' THEN Z3_EC08DB ELSE Z2_EC08 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC09")) > 0 .and. SZ3->(FieldPos("Z3_EC09DB")) > 0
	cQuery += " Z2_EC09=CASE RTRIM(LTRIM(Z2_EC09)) WHEN '' THEN Z3_EC09DB ELSE Z2_EC09 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCC")) > 0 .and. SZ3->(FieldPos("Z3_CLORCC")) > 0
	cQuery += " Z2_CLORCC=CASE RTRIM(LTRIM(Z2_CLORCC)) WHEN '' THEN Z3_CLORCC ELSE Z2_CLORCC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCD")) > 0 .and. SZ3->(FieldPos("Z3_CLORCD")) > 0
	cQuery += " Z2_CLORCD=CASE RTRIM(LTRIM(Z2_CLORCD)) WHEN '' THEN Z3_CLORCD ELSE Z2_CLORCD END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERC")) > 0 .and. SZ3->(FieldPos("Z3_OPERC")) > 0
	cQuery += " Z2_OPERC=CASE RTRIM(LTRIM(Z2_OPERC)) WHEN '' THEN Z3_OPERC ELSE Z2_OPERC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERD")) > 0 .and. SZ3->(FieldPos("Z3_OPERD")) > 0
	cQuery += " Z2_OPERD=CASE RTRIM(LTRIM(Z2_OPERD)) WHEN '' THEN Z3_OPERD ELSE Z2_OPERD END"+cEol
	endif
	cQuery += " FROM SZ3010 SZ3"+cEol
	cQuery += " WHERE SZ2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND SZ3.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_MASTER=Z3_CODIGO"+cEol
	cQuery += " AND Z2_MASTER<>''"+cEol



	cQuery += " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET "
	if SZ2->(FieldPos("Z2_CC")) > 0 .and. SB1->(FieldPos("B1_CC")) > 0
	cQuery += " Z2_CC=CASE RTRIM(LTRIM(Z2_CC)) WHEN '' THEN B1_CC ELSE Z2_CC END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_CLASSE")) > 0 .and. SB1->(FieldPos("B1_CLVL")) > 0
	cQuery += " Z2_CLASSE=CASE RTRIM(LTRIM(Z2_CLASSE)) WHEN '' THEN B1_CLVL ELSE Z2_CLASSE END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_ITEM")) > 0 .and. SB1->(FieldPos("B1_ITEMCC")) > 0
	cQuery += " Z2_ITEM=CASE RTRIM(LTRIM(Z2_ITEM)) WHEN '' THEN B1_ITEMCC ELSE Z2_ITEM END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_EC05")) > 0 .and. SB1->(FieldPos("B1_EC05DB")) > 0
	cQuery += " Z2_EC05=CASE RTRIM(LTRIM(Z2_EC05)) WHEN '' THEN B1_EC05DB ELSE Z2_EC05 END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_EC06")) > 0 .and. SB1->(FieldPos("B1_EC06DB")) > 0
	cQuery += " Z2_EC06=CASE RTRIM(LTRIM(Z2_EC06)) WHEN '' THEN B1_EC06DB ELSE Z2_EC06 END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_EC07")) > 0 .and. SB1->(FieldPos("B1_EC07DB")) > 0
	cQuery += " Z2_EC07=CASE RTRIM(LTRIM(Z2_EC07)) WHEN '' THEN B1_EC07DB ELSE Z2_EC07 END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_EC08")) > 0 .and. SB1->(FieldPos("B1_EC08DB")) > 0
	cQuery += " Z2_EC08=CASE RTRIM(LTRIM(Z2_EC08)) WHEN '' THEN B1_EC08DB ELSE Z2_EC08 END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_EC09")) > 0 .and. SB1->(FieldPos("B1_EC09DB")) > 0
	cQuery += " Z2_EC09=CASE RTRIM(LTRIM(Z2_EC09)) WHEN '' THEN B1_EC09DB ELSE Z2_EC09 END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_CLORCC")) > 0 .and. SB1->(FieldPos("B1_CLORCC")) > 0
	cQuery += " Z2_CLORCC=CASE RTRIM(LTRIM(Z2_CLORCC)) WHEN '' THEN B1_CLORCC ELSE Z2_CLORCC END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_CLORCD")) > 0 .and. SB1->(FieldPos("B1_CLORCD")) > 0
	cQuery += " Z2_CLORCD=CASE RTRIM(LTRIM(Z2_CLORCD)) WHEN '' THEN B1_CLORCD ELSE Z2_CLORCD END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_OPERC")) > 0 .and. SB1->(FieldPos("B1_OPERC")) > 0
	cQuery += " Z2_OPERC=CASE RTRIM(LTRIM(Z2_OPERC)) WHEN '' THEN B1_OPERC ELSE Z2_OPERC END,"+cEol
    Endif
	if SZ2->(FieldPos("Z2_OPERD")) > 0 .and. SB1->(FieldPos("B1_OPERD")) > 0
	cQuery += " Z2_OPERD=CASE RTRIM(LTRIM(Z2_OPERD)) WHEN '' THEN B1_OPERD ELSE Z2_OPERD END"+cEol
    Endif
	cQuery += " FROM SB1"+aEmp[nK]+"0 SB1"+cEol
	cQuery += " WHERE SZ2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND SB1.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_PROMED=B1_COD"+cEol
	cQuery += " AND Z2_PROMED<>''"+cEol
	
	//BUSCA DADOS DO PRODUTO DO CONSULTOR
	
	cQuery += " UPDATE SZ2"+aEmp[nK]+"0"+cEol
	cQuery += " SET "
	if SZ2->(FieldPos("Z2_CC")) > 0 .and. SB1->(FieldPos("B1_CC")) > 0
	cQuery += " Z2_CC=CASE RTRIM(LTRIM(Z2_CC)) WHEN '' THEN B1_CC ELSE Z2_CC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLASSE")) > 0 .and. SB1->(FieldPos("B1_CLVL")) > 0
	cQuery += " Z2_CLASSE=CASE RTRIM(LTRIM(Z2_CLASSE)) WHEN '' THEN B1_CLVL ELSE Z2_CLASSE END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_ITEM")) > 0 .and. SB1->(FieldPos("B1_ITEMCC")) > 0
	cQuery += " Z2_ITEM=CASE RTRIM(LTRIM(Z2_ITEM)) WHEN '' THEN B1_ITEMCC ELSE Z2_ITEM END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC05")) > 0 .and. SB1->(FieldPos("B1_EC05DB")) > 0
	cQuery += " Z2_EC05=CASE RTRIM(LTRIM(Z2_EC05)) WHEN '' THEN B1_EC05DB ELSE Z2_EC05 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC06")) > 0 .and. SB1->(FieldPos("B1_EC06DB")) > 0
	cQuery += " Z2_EC06=CASE RTRIM(LTRIM(Z2_EC06)) WHEN '' THEN B1_EC06DB ELSE Z2_EC06 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC07")) > 0 .and. SB1->(FieldPos("B1_EC07DB")) > 0
	cQuery += " Z2_EC07=CASE RTRIM(LTRIM(Z2_EC07)) WHEN '' THEN B1_EC07DB ELSE Z2_EC07 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC08")) > 0 .and. SB1->(FieldPos("B1_EC08DB")) > 0
	cQuery += " Z2_EC08=CASE RTRIM(LTRIM(Z2_EC08)) WHEN '' THEN B1_EC08DB ELSE Z2_EC08 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_EC09")) > 0 .and. SB1->(FieldPos("B1_EC09DB")) > 0
	cQuery += " Z2_EC09=CASE RTRIM(LTRIM(Z2_EC09)) WHEN '' THEN B1_EC09DB ELSE Z2_EC09 END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCC")) > 0 .and. SB1->(FieldPos("B1_OPB1_CLORCCERD")) > 0
	cQuery += " Z2_CLORCC=CASE RTRIM(LTRIM(Z2_CLORCC)) WHEN '' THEN B1_CLORCC ELSE Z2_CLORCC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_CLORCD")) > 0 .and. SB1->(FieldPos("B1_CLORCD")) > 0
	cQuery += " Z2_CLORCD=CASE RTRIM(LTRIM(Z2_CLORCD)) WHEN '' THEN B1_CLORCD ELSE Z2_CLORCD END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERC")) > 0 .and. SB1->(FieldPos("B1_OPERC")) > 0
	cQuery += " Z2_OPERC=CASE RTRIM(LTRIM(Z2_OPERC)) WHEN '' THEN B1_OPERC ELSE Z2_OPERC END,"+cEol
	endif
	if SZ2->(FieldPos("Z2_OPERD")) > 0 .and. SB1->(FieldPos("B1_OPERD")) > 0
	cQuery += " Z2_OPERD=CASE RTRIM(LTRIM(Z2_OPERD)) WHEN '' THEN B1_OPERD ELSE Z2_OPERD END"+cEol
	endif
	cQuery += " FROM SB1"+aEmp[nK]+"0 SB1"+cEol
	cQuery += " WHERE SZ2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND SB1.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_PRODUTO=B1_COD"+cEol
	
	cQuery += " UPDATE SC6"+aEmp[nK]+"0"+cEol
	cQuery += " SET 
	if SC6->(FieldPos("C6_CCUSTO")) > 0 .and. SZ2->(FieldPos("Z2_CC")) > 0
	cQuery += " C6_CCUSTO=	Z2_CC,"+cEol
	endif
	if SC6->(FieldPos("C6_CLVL")) > 0 .and. SZ2->(FieldPos("Z2_CLASSE")) > 0
	cQuery += " C6_CLVL=	Z2_CLASSE,"+cEol
	endif
	if SC6->(FieldPos("C6_ITEMCC")) > 0 .and. SZ2->(FieldPos("Z2_ITEM")) > 0
	cQuery += " C6_ITEMCC= Z2_ITEM,"+cEol
	endif
	if SC6->(FieldPos("C6_EC05CR")) > 0 .and. SZ2->(FieldPos("Z2_EC05")) > 0
	cQuery += " C6_EC05CR= Z2_EC05,"+cEol
	endif
	if SC6->(FieldPos("C6_EC06CR")) > 0 .and. SZ2->(FieldPos("Z2_EC06")) > 0
	cQuery += " C6_EC06CR=	Z2_EC06,"+cEol
	endif
	if SC6->(FieldPos("C6_EC07CR")) > 0 .and. SZ2->(FieldPos("Z2_EC07")) > 0
	cQuery += " C6_EC07CR=	Z2_EC07,"+cEol
	endif
	if SC6->(FieldPos("C6_EC08CR")) > 0 .and. SZ2->(FieldPos("Z2_EC08")) > 0
	cQuery += " C6_EC08CR=	Z2_EC08,"+cEol
	endif
	if SC6->(FieldPos("C6_EC09CR")) > 0 .and. SZ2->(FieldPos("Z2_EC09")) > 0
	cQuery += " C6_EC09CR=	Z2_EC09,"+cEol
	endif
	if SC6->(FieldPos("C6_EC10C")) > 0 .and. SZ2->(FieldPos("Z2_EC10")) > 0
	cQuery += " C6_EC10C =	Z2_EC10,"+cEol
	endif
	if SC6->(FieldPos("C6_CLORCC")) > 0 .and. SZ2->(FieldPos("Z2_CLORCC")) > 0
	cQuery += " C6_CLORCC=	Z2_CLORCC,"+cEol
	endif
	if SC6->(FieldPos("C6_CLORCD")) > 0 .and. SZ2->(FieldPos("Z2_CLORCD")) > 0
	cQuery += " C6_CLORCD=	Z2_CLORCD,"+cEol
	endif
	if SC6->(FieldPos("C6_OPERC")) > 0 .and. SZ2->(FieldPos("Z2_OPERC")) > 0
	cQuery += " C6_OPERC=	Z2_OPERC,"+cEol
	endif
	if SC6->(FieldPos("C6_OPERD")) > 0 .and. SZ2->(FieldPos("Z2_OPERD")) > 0
	cQuery += " C6_OPERD=	Z2_OPERD,"+cEol
	endif
	if SC6->(FieldPos("C6_UNIORC")) > 0 .and. SZ2->(FieldPos("Z2_UNIDORC")) > 0
	cQuery += " C6_UNIORC=	Z2_UNIDORC"+cEol
	endif
	cQuery += " FROM SZ2"+aEmp[nK]+"0 SZ2, CNE"+aEmp[nK]+"0 CNE"+cEol
	cQuery += " WHERE SZ2.D_E_L_E_T_=''"+cEol
	cQuery += " AND CNE.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_MEDICAO<>''"+cEol
	cQuery += " AND CNE_NUMMED=Z2_MEDICAO"+cEol
	cQuery += " AND CNE_PRODUT=Z2_PRODUTO"+cEol
	cQuery += " AND SC6"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND C6_NUM=CNE_PEDIDO"+cEol 
	cQuery += " AND Z2_EC10 = Z2_MASTER "+cEol 
	cQuery += " AND C6_PRODUTO=CNE_PRODUT"+cEol
	
	cQuery += " UPDATE SC6"+aEmp[nK]+"0"+cEol
	cQuery += " SET "
	if SC6->(FieldPos("C6_CCUSTO")) > 0 .and. SZ2->(FieldPos("Z2_CC")) > 0
	cQuery += " C6_CCUSTO=	Z2_CC,"+cEol
	endif
	if SC6->(FieldPos("C6_CLVL")) > 0 .and. SZ2->(FieldPos("Z2_CLASSE")) > 0
	cQuery += " C6_CLVL=	Z2_CLASSE,"+cEol
	endif
	if SC6->(FieldPos("C6_ITEMCC")) > 0 .and. SZ2->(FieldPos("Z2_ITEM")) > 0
	cQuery += " C6_ITEMCC= Z2_ITEM,"+cEol
	endif
	if SC6->(FieldPos("C6_EC05CR")) > 0 .and. SZ2->(FieldPos("Z2_EC05")) > 0
	cQuery += " C6_EC05CR= Z2_EC05,"+cEol
	endif
	if SC6->(FieldPos("C6_EC06CR")) > 0 .and. SZ2->(FieldPos("Z2_EC06")) > 0
	cQuery += " C6_EC06CR=	Z2_EC06,"+cEol
	endif
	if SC6->(FieldPos("C6_EC07CR")) > 0 .and. SZ2->(FieldPos("Z2_EC07")) > 0
	cQuery += " C6_EC07CR=	Z2_EC07,"+cEol
	endif
	if SC6->(FieldPos("C6_EC08CR")) > 0 .and. SZ2->(FieldPos("Z2_EC08")) > 0
	cQuery += " C6_EC08CR=	Z2_EC08,"+cEol
	endif
	if SC6->(FieldPos("C6_EC09CR")) > 0 .and. SZ2->(FieldPos("Z2_EC09")) > 0
	cQuery += " C6_EC09CR=	Z2_EC09,"+cEol
	endif
	if SC6->(FieldPos("C6_EC10C")) > 0 .and. SZ2->(FieldPos("Z2_EC10")) > 0
	cQuery += " C6_EC10C =	Z2_EC10,"+cEol
	endif
	if SC6->(FieldPos("C6_CLORCC")) > 0 .and. SZ2->(FieldPos("Z2_CLORCC")) > 0
	cQuery += " C6_CLORCC=	Z2_CLORCC,"+cEol
	endif
	if SC6->(FieldPos("C6_CLORCD")) > 0 .and. SZ2->(FieldPos("Z2_CLORCD")) > 0
	cQuery += " C6_CLORCD=	Z2_CLORCD,"+cEol
	endif
	if SC6->(FieldPos("C6_OPERC")) > 0 .and. SZ2->(FieldPos("Z2_OPERC")) > 0
	cQuery += " C6_OPERC=	Z2_OPERC,"+cEol
	endif
	if SC6->(FieldPos("C6_OPERD")) > 0 .and. SZ2->(FieldPos("Z2_OPERD")) > 0
	cQuery += " C6_OPERD=	Z2_OPERD,"+cEol
	endif
	if SC6->(FieldPos("C6_UNIORC")) > 0 .and. SZ2->(FieldPos("Z2_UNIDORC")) > 0
	cQuery += " C6_UNIORC=	Z2_UNIDORC"+cEol
	endif
	cQuery += " FROM SZ2"+aEmp[nK]+"0 SZ2"+cEol
	cQuery += " WHERE SZ2.D_E_L_E_T_=''"+cEol
	cQuery += " AND Z2_PEDIDO<>''"+cEol
	cQuery += " AND SC6"+aEmp[nK]+"0.D_E_L_E_T_='' "+cEol
	cQuery += " AND C6_NUM=Z2_PEDIDO"+cEol
	cQuery += " AND C6_PRODUTO=Z2_PROMED"+cEol
	cQuery += " AND Z2_EC10 = Z2_MASTER "+cEol   //manoel 13/03 cfe discutido com Rafael
	cQuery += " "+cEol      
	
	cQuery += " UPDATE SD2"+aEmp[nK]+"0 "+cEol
	cQuery += " SET "
	if SD2->(FieldPos("D2_CCUSTO")) > 0 .and. SC6->(FieldPos("C6_CCUSTO")) > 0
	cQuery += " D2_CCUSTO=	C6_CCUSTO,"+cEol
	endif
	if SD2->(FieldPos("D2_CLVL")) > 0 .and. SC6->(FieldPos("C6_CLVL")) > 0
	cQuery += " D2_CLVL=	C6_CLVL,"+cEol
	endif
	if SD2->(FieldPos("D2_ITEMCC")) > 0 .and. SC6->(FieldPos("C6_ITEMCC")) > 0
	cQuery += " D2_ITEMCC= C6_ITEMCC,"+cEol
	endif
	if SD2->(FieldPos("D2_EC05CR")) > 0 .and. SC6->(FieldPos("C6_EC05CR")) > 0
	cQuery += " D2_EC05CR= C6_EC05CR,"+cEol
	endif
	if SD2->(FieldPos("D2_EC05DB")) > 0 .and. SC6->(FieldPos("C6_EC05DB")) > 0
	cQuery += " D2_EC05DB= C6_EC05DB,"+cEol
	endif
	if SD2->(FieldPos("D2_EC06CR")) > 0 .and. SC6->(FieldPos("C6_EC06CR")) > 0
	cQuery += " D2_EC06CR=	C6_EC06CR,"+cEol
	endif
	if SD2->(FieldPos("D2_EC06DB")) > 0 .and. SC6->(FieldPos("C6_EC06DB")) > 0
	cQuery += " D2_EC06DB=	C6_EC06DB,"+cEol
	endif
	if SD2->(FieldPos("D2_EC07CR")) > 0 .and. SC6->(FieldPos("C6_EC07CR")) > 0
	cQuery += " D2_EC07CR=	C6_EC07CR,"+cEol
	endif
	if SD2->(FieldPos("D2_EC07DB")) > 0 .and. SC6->(FieldPos("C6_EC07DB")) > 0
	cQuery += " D2_EC07DB=	C6_EC07DB,"+cEol
	endif
	if SD2->(FieldPos("D2_EC08CR")) > 0 .and. SC6->(FieldPos("C6_EC08CR")) > 0
	cQuery += " D2_EC08CR=	C6_EC08CR,"+cEol
	endif
	if SD2->(FieldPos("D2_EC08DB")) > 0 .and. SC6->(FieldPos("C6_EC08DB")) > 0
	cQuery += " D2_EC08DB=	C6_EC08DB,"+cEol
	endif
	if SD2->(FieldPos("D2_EC09CR")) > 0 .and. SC6->(FieldPos("C6_EC09CR")) > 0
	cQuery += " D2_EC09CR=	C6_EC09CR,"+cEol
	endif
	if SD2->(FieldPos("D2_EC09DB")) > 0 .and. SC6->(FieldPos("C6_EC09DB")) > 0
	cQuery += " D2_EC09DB=	C6_EC09DB,"+cEol
	endif
	if SD2->(FieldPos("D2_EC10C")) > 0 .and. SC6->(FieldPos("C6_EC10C")) > 0
	cQuery += " D2_EC10C =	C6_EC10C,"+cEol
	endif
	if SD2->(FieldPos("D2_EC10D")) > 0 .and. SC6->(FieldPos("C6_EC10D")) > 0
	cQuery += " D2_EC10D =	C6_EC10D,"+cEol
	endif
	if SD2->(FieldPos("D2_CLORCC")) > 0 .and. SC6->(FieldPos("C6_CLORCC")) > 0
	cQuery += " D2_CLORCC=	C6_CLORCC,"+cEol
	endif
	if SD2->(FieldPos("D2_CLORCD")) > 0 .and. SC6->(FieldPos("C6_CLORCD")) > 0
	cQuery += " D2_CLORCD=	C6_CLORCD,"+cEol
	endif
	if SD2->(FieldPos("D2_OPERC")) > 0 .and. SC6->(FieldPos("C6_OPERC")) > 0
	cQuery += " D2_OPERC=	C6_OPERC,"+cEol
	endif
	if SD2->(FieldPos("D2_OPERD")) > 0 .and. SC6->(FieldPos("C6_OPERD")) > 0
	cQuery += " D2_OPERD=	C6_OPERD,"+cEol
	endif
	if SD2->(FieldPos("D2_UNIORC")) > 0 .and. SC6->(FieldPos("C6_UNIORC")) > 0
	cQuery += " D2_UNIORC=C6_UNIORC"+cEol
	endif
	cQuery += " FROM SC6"+aEmp[nK]+"0 SC6"+cEol
	cQuery += " WHERE SC6.D_E_L_E_T_=''"+cEol
	cQuery += " AND SD2"+aEmp[nK]+"0.D_E_L_E_T_=''"+cEol
	cQuery += " AND D2_PEDIDO=C6_NUM"+cEol
	cQuery += " AND D2_ITEMPV=C6_ITEM"+cEol
	// Alert("Ketelen , aqui comeca a CT2 ")
	cQuery += " UPDATE CT2"+aEmp[nK]+"0 "+cEol
	cQuery += " SET "
	if CT2->(FieldPos("CT2_EC05DB")) > 0 .and. SD2->(FieldPos("D2_EC05CR")) > 0
	cQuery += " CT2_EC05DB=D2_EC05CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC06DB")) > 0 .and. SD2->(FieldPos("D2_EC06CR")) > 0
	cQuery += " 	CT2_EC06DB=D2_EC06CR,"+cEol
	endif
	Alert("Vai entrar no CT2_EC07DB da linha 609")
	if CT2->(FieldPos("CT2_EC07DB")) > 0 .and. SD2->(FieldPos("D2_EC07CR")) > 0
		Alert("ENTROU no CT2_EC07DB da linha 611")
		cQuery += " 	CT2_EC07DB=D2_EC07CR,"+cEol
	else			
		Alert("ERRO _ NAO ENTROU no CT2_EC07DB da linha 614")
	endif
	if CT2->(FieldPos("CT2_EC08DB")) > 0 .and. SD2->(FieldPos("D2_EC08CR")) > 0
	cQuery += " 	CT2_EC08DB=D2_EC08CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC09DB")) > 0 .and. SD2->(FieldPos("D2_EC09CR")) > 0
	cQuery += " 	CT2_EC09DB=D2_EC09CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_CLVLDB")) > 0 .and. SD2->(FieldPos("D2_CLVL")) > 0
	cQuery += " 	CT2_CLVLDB=D2_CLVL,"+cEol
	endif
	if CT2->(FieldPos("CT2_ITEMD")) > 0 .and. SD2->(FieldPos("D2_ITEMCC")) > 0
	cQuery += " 	CT2_ITEMD=D2_ITEMCC,"+cEol
	endif
	if CT2->(FieldPos("CT2_CLORCD")) > 0 .and. SD2->(FieldPos("D2_CLORCC")) > 0
	cQuery += " 	CT2_CLORCD=D2_CLORCC,"+cEol
	endif
	if CT2->(FieldPos("CT2_OPERD")) > 0 .and. SD2->(FieldPos("D2_OPERC")) > 0
	cQuery += " 	CT2_OPERD=D2_OPERC,"+cEol
	endif
	if CT2->(FieldPos("CT2_UNORCD")) > 0 .and. SD2->(FieldPos("D2_UNIORC")) > 0
	cQuery += " 	CT2_UNORCD=D2_UNIORC,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC10D")) > 0 .and. SD2->(FieldPos("D2_EC10C")) > 0
	cQuery += " 	CT2_EC10D=D2_EC10C,"+cEol
	endif
	if CT2->(FieldPos("CT2_CCD")) > 0 .and. SD2->(FieldPos("D2_CCUSTO")) > 0
	cQuery += " 	CT2_CCD=D2_CCUSTO"+cEol
	endif
	cQuery += " FROM CTK"+aEmp[nK]+"0 CTK, SD2"+aEmp[nK]+"0 SD2"+cEol
	cQuery += " WHERE CTK_TABORI='SD2'"+cEol
	cQuery += " AND CTK.D_E_L_E_T_=''"+cEol
	cQuery += " AND CTK_RECORI=SD2.R_E_C_N_O_"+cEol
	cQuery += " AND CTK_RECDES=CT2"+aEmp[nK]+"0.R_E_C_N_O_"+cEol
	cQuery += " AND LEFT(CT2_DEBITO,1)='3'"+cEol
	memowrit("C:\temp\Query_CT2_DB",cQuery)
	cQuery += " UPDATE CT2"+aEmp[nK]+"0 "+cEol
	cQuery += " SET "
	if CT2->(FieldPos("CT2_UNORCC")) > 0 .and. SD2->(FieldPos("D2_UNIORC")) > 0
		cQuery += "    CT2_UNORCC=D2_UNIORC,"+cEol
	endif
	if CT2->(FieldPos("CT2_OPERC")) > 0 .and. SD2->(FieldPos("D2_OPERC")) > 0
	cQuery += " 	CT2_OPERC=D2_OPERC,"+cEol
	endif
	if CT2->(FieldPos("CT2_CLORCC")) > 0 .and. SD2->(FieldPos("D2_CLORCC")) > 0
	cQuery += " 	CT2_CLORCC=D2_CLORCC,"+cEol
	endif
	if CT2->(FieldPos("CT2_ITEMC")) > 0 .and. SD2->(FieldPos("D2_ITEMCC")) > 0
	cQuery += " 	CT2_ITEMC=D2_ITEMCC,"+cEol
	endif
	if CT2->(FieldPos("CT2_CLVLCR")) > 0 .and. SD2->(FieldPos("D2_CLVL")) > 0
	cQuery += " 	CT2_CLVLCR=D2_CLVL,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC08CR")) > 0 .and. SD2->(FieldPos("D2_EC08CR")) > 0
	cQuery += " 	CT2_EC08CR=D2_EC08CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC07CR")) > 0 .and. SD2->(FieldPos("D2_EC07CR")) > 0
	cQuery += " 	CT2_EC07CR=D2_EC07CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC06CR")) > 0 .and. SD2->(FieldPos("D2_EC06CR")) > 0
	cQuery += " 	CT2_EC06CR=D2_EC06CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC05CR")) > 0 .and. SD2->(FieldPos("D2_UNIORC")) > 0
	cQuery += " 	CT2_EC05CR=D2_EC05CR,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC09CR")) > 0 .and. SD2->(FieldPos("D2_EC09CR")) > 0
	cQuery += " 	CT2_EC09CR=D2_EC09CR, "+cEol
	endif
	if CT2->(FieldPos("CT2_EC10C")) > 0 .and. SD2->(FieldPos("D2_EC10C")) > 0
	cQuery += " 	CT2_EC10C=D2_EC10C,"+cEol
	endif
	if CT2->(FieldPos("CT2_CCC")) > 0 .and. SD2->(FieldPos("D2_CCUSTO")) > 0
	cQuery += " 	CT2_CCC=D2_CCUSTO"+cEol
	endif
	cQuery += " FROM CTK"+aEmp[nK]+"0 CTK, SD2"+aEmp[nK]+"0 SD2"+cEol
	cQuery += " WHERE CTK_TABORI='SD2'"+cEol
	cQuery += " AND CTK.D_E_L_E_T_=''"+cEol
	cQuery += " AND CTK_RECORI=SD2.R_E_C_N_O_"+cEol
	cQuery += " AND CTK_RECDES=CT2"+aEmp[nK]+"0.R_E_C_N_O_"+cEol
	//cQuery += " AND CT2_DC IN ('2','3')"+cEol
	cQuery += " AND LEFT(CT2_CREDIT,1)='3'"+cEol
		
	MEMOWRITE("\logs\ECOA091_2.SQL", cQuery)

	nRet:=TcSqlExec(cQuery)  
	
	If nRet<>0
		Alert(TCSQLERROR())
	else
		MSGINFO("Reprocessing of the company "+aEmp[nK]+" (step 2) completed.")
	End         
Next                                

FOR NK:=1 TO LEN(aEmp)
	
	cQuery := " UPDATE CT2"+aEmp[nK]+"0"+cEol
	cQuery += " SET "+cEol
	if CT2->(FieldPos("CT2_EC05CR")) > 0 
    cQuery += "  CT2_EC05CR=(SELECT CT2_EC05CR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC06CR")) > 0 
	cQuery += "  CT2_EC06CR=(SELECT CT2_EC06CR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	Alert("Vai entrar no CT2_EC07CR da linha 718")
	if CT2->(FieldPos("CT2_EC07CR")) > 0 
	Alert("ENTROU  no CT2_EC07CR da linha 720")
	cQuery += "  CT2_EC07CR=(SELECT CT2_EC07CR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	else
	Alert("ERRO NAO ENTROU  no CT2_EC07CR da linha 720")
	endif
	if CT2->(FieldPos("CT2_EC08CR")) > 0 
	cQuery += "  CT2_EC08CR=(SELECT CT2_EC08CR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC09CR")) > 0 
	cQuery += "  CT2_EC09CR=(SELECT CT2_EC09CR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC05DB")) > 0 
	cQuery += "  CT2_EC05DB=(SELECT CT2_EC05DB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC06DB")) > 0 
	cQuery += "  CT2_EC06DB=(SELECT CT2_EC06DB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC07DB")) > 0 
	cQuery += "  CT2_EC07DB=(SELECT CT2_EC07DB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC08DB")) > 0 
	cQuery += "  CT2_EC08DB=(SELECT CT2_EC08DB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') ,"+cEol
	endif
	if CT2->(FieldPos("CT2_EC09DB")) > 0 
	cQuery += "  CT2_EC09DB=(SELECT CT2_EC09DB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CLORCC")) > 0 
	cQuery += "  CT2_CLORCC=(SELECT CT2_CLORCC FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CLORCD")) > 0 
	cQuery += "  CT2_CLORCD=(SELECT CT2_CLORCD FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_OPERC")) > 0 
	cQuery += "  CT2_OPERC= (SELECT CT2_OPERC FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_OPERD")) > 0 
	cQuery += "  CT2_OPERD= (SELECT CT2_OPERD FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_EC10C")) > 0 
	cQuery += "  CT2_EC10C= (SELECT CT2_EC10C FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_EC10D")) > 0 
	cQuery += "  CT2_EC10D= (SELECT CT2_EC10D FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_UNORCC")) > 0 
	cQuery += "  CT2_UNORCC= (SELECT CT2_UNORCC FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_UNORCD")) > 0 
	cQuery += "  CT2_UNORCD= (SELECT CT2_UNORCD FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CCD")) > 0 
	cQuery += "  CT2_CCD= (SELECT CT2_CCD FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CCC")) > 0 
	cQuery += "  CT2_CCC= (SELECT CT2_CCC FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_ITEMC")) > 0 
	cQuery += "  CT2_ITEMC= (SELECT CT2_ITEMC FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_ITEMD")) > 0 
	cQuery += "  CT2_ITEMD= (SELECT CT2_ITEMD FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CLVLCR")) > 0 
	cQuery += "  CT2_CLVLCR= (SELECT CT2_CLVLCR FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') , "+cEol
	endif
	if CT2->(FieldPos("CT2_CLVLDB")) > 0 
	cQuery += "  CT2_CLVLDB= (SELECT CT2_CLVLDB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') "+cEol
	endif
	cQuery += " WHERE CT2_MOEDLC='02'"+cEol
	cQuery += " AND D_E_L_E_T_=''"+cEol
	cQuery += " AND CT2_DC<>'4'"+cEol                                
	cQuery += " AND EXISTS (SELECT CT2_CLVLDB FROM CT2"+aEmp[nK]+"0 A WHERE A.D_E_L_E_T_='' AND A.CT2_DATA		=CT2"+aEmp[nK]+"0.CT2_DATA AND A.CT2_FILIAL	=CT2"+aEmp[nK]+"0.CT2_FILIAL AND A.CT2_LOTE		=CT2"+aEmp[nK]+"0.CT2_LOTE AND A.CT2_SBLOTE	=CT2"+aEmp[nK]+"0.CT2_SBLOTE AND A.CT2_DOC		=CT2"+aEmp[nK]+"0.CT2_DOC AND A.CT2_LINHA		=CT2"+aEmp[nK]+"0.CT2_LINHA AND A.CT2_DC		=CT2"+aEmp[nK]+"0.CT2_DC AND A.CT2_MOEDLC	='01') "+cEol
	
	MEMOWRITE("\logs\ECOA091_3.SQL", cQuery)
	
	nRet:=TcSqlExec(cQuery)  
	
	If nRet<>0
		Alert(TCSQLERROR())
	else
		MSGINFO("Reprocessing of the company "+aEmp[nK]+" (step 3) completed.")
	End         

next
Return

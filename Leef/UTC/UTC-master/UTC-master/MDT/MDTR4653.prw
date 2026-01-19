#include "Totvs.ch"
#INCLUDE "mdtr465.ch"
#Include "Protheus.ch"
#INCLUDE "TOPCONN.CH"

User Function MDTR4653(oPrint)      
Local nLCorrente
//MSGALERT(FunName ())

If FunName () == "_MDTR465" .or. FunName () == "MDTA200"// apenas rotina customizada

    MSGALERT(FunName ())
    msgalert(mv_par17)
	
	oPrint := paramixb
	
	lPRIN  := .f.
	lPRIN2 := .f.
	
	//lin := 1900
	nLinaux := lin + 5
	//oPrint:Line(lin,80,lin,2320)
	//oPrint:Line(lin+120,55,lin+100,2325)
	//oPrint:Line(lin+5,80,lin+100,80)
	//oPrint:Line(lin+5,2325,lin+100,2325)
	
	//oPrint:Line(lin+5,80,lin,80)
	//oPrint:Line(lin,2320,lin+5,2325)
	
	oPrint:Say(lin+50,550,STR0112,oFont13) //"REALIZOU OS SEGUINTES EXAMES OCUPACIONAIS"
	//oPrint:Line(lin+120,55,lin+100,2325)
	If lPrin
		oPrint:Say(lin+130,900,STR0113,oFont13) //"TIPO"
		oPrint:Say(lin+130,1995,STR0114,oFont13) //"DATA"
		lin += 100
	EndIf
	lin += 100
	//oPrint:Line(lin,550,lin,2300)
	lin+=20
	lAdd := .t.
	
	_cFuncao:= POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CODFUN")
	_Ccc:=POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CC")
	MSGALERT(FunName ())
	MSGALERT(_cFuncao)
	msgalert(_Ccc)
	
	cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0," + RetSqlName('TN2') +" TN2," + RetSqlName('TO1') +" TO1" "
	cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
	cQuery += " AND TN2.D_E_L_E_T_ <> '*'
	cQuery += " AND TO1.D_E_L_E_T_ <> '*'
	cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
	cQuery += " AND TN0_FILIAL = TN2_FILIAL"
	cQuery += " AND TN0_NUMRIS = TN2_NUMRIS"
	cQuery += " AND TN0_NUMRIS = TO1_NUMRIS"
	If FunName () == "MDTA200"
	cQuery += " AND TO1_LAUDO = '" + mv_par17 + "'"  // ERA 21 MACHADO 280820
	Else
	cQuery += " AND TO1_LAUDO = '" + mv_par22 + "'"  // ERA 21 MACHADO 280820
	Endif
	cQuery += " AND TN0_CC = '" + _Ccc + "'"
	
	cQuery += " ORDER BY TN2_EXAME"
	TCQUERY cQuery NEW ALIAS "TRB1"
	
	
	_Exameant:= " "
	
	dbSelectArea("TRB1")
	DbGoTop()
	
	While !EOF()
		
		_DescExame:=POSICIONE("TM4",1,xFilial("TM4")+trb1->TN2_EXAME,"TM4_NOMEXA")
		
		If trb1->TN2_EXAME <> _Exameant
			//		msgalert(trb1->TN2_EXAME+" - " +_Exameant + " - " +_DescExame)
			oPrint:Say(lin,120,SubStr(_DescExame,1,40),oFont12)
			oPrint:Say(lin,1970,"____/____/____",oFont12)
			lin+=55
			lPRIN:=.t.
		Endif
		
		//	Next yy
		_Exameant:=trb1->TN2_EXAME
		
		dbSelectArea("TRB1")
		DbSkip()
	Enddo
	trb1 -> (dbclosearea ())
	
	If !lPRIN2 .and. !lPRIN
		cTextoExa := STR0115 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
		oPrint:Say(lin,90,cTextoExa,oFont12)
		//cDescri:=_DescExame
		If !Empty(cDescri)
			oPrint:Line(lin+75,50,lin+75,2300)
			oPrint:Say(lin+90,90,STR0116,oFont13) //"OBSERVAÇÕES:"
			lin += 80
			nLMemo := MLCOUNT(cDescri,63)
			For nLCorrente := 1 to nLMemo
				If !empty((MemoLine(cDescri,63,nLCorrente)))
					oPrint:Say(lin+10,470,MemoLine(cDescri,63,nLCorrente),oFont12)
					lin += 50
				Endif
			Next LCorrente
			lin -= 40
		EndIf
	Else
		//	cDescri:=_DescExame
		nAdd := -5
		If lAdd
			nAdd := 95
		EndIf
		If cGrpExam == "2" //Agrupa os exames por Data
			oPrint:line(lin-15, 2000, nLinaux+nAdd, 2000)
		Else
			oPrint:line(lin-15, 1820, nLinaux+nAdd, 1820)
		Endif
		oPrint:Say(lin+10,120,STR0116,oFont13) //"OBSERVAÇÕES:"
		If !Empty(cDescri)
			nLMemo := MLCOUNT(cDescri,90)
			For nLCorrente := 1 to nLMemo
				If !empty((MemoLine(cDescri,90,nLCorrente)))
					oPrint:Say(lin+10,470,MemoLine(cDescri,90,nLCorrente),oFont12)
					lin += 50
				Endif
			Next LCorrente
			lin -= 40
		EndIf
	Endif
	
	cNOMERES := "CHRISTIAN TECH" //cNOMEMED  //pedido para colocar fixo dia 06/06/2017
	cCRMRES  := "024713" //cCRMMDE
	cTELRES  := "" //cTELMED
	cENDRES  := "" //cENDMED
	
	dDatabase:= stod("__/__/__")
	
Endif

Return oPrint

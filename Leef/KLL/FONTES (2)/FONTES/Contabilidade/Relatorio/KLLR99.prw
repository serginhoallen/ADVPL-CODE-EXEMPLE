#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

//
// Fonte: KLLR99
// Modulo: CTB
// Descricao: Balancete de contas x centro de custo
// Criado por: Edson Luis Deluca 
// Criacao: 10/01/2022
// 

User Function KLLR99()
	Local oReport
	Private cPerg := PadR("KLLR99",10)

	Pergunte (cPerg,.T.)

	oReport := ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
	Local oReport
	Local oSection
	Local oNew
	Local oBreak

	oReport := TReport():New("KLLR99","Balancete Gerencial Conta X Centro de Custo","KLLR99",{|oReport| PrintReport(oReport)},"Balancete Gerencial Conta X Centro de Custo")
	oSection := TRSection():New(oReport,"","CT2")

	TRCell():New(oSection,"XCC" 	    ,"   ","CENTRO CUSTO"  ,PesqPict("CT2","CT2_CCD"),TamSx3("CT2_CCD")[1]+3)
	TRCell():New(oSection,"XDESCCC" 	,"   ","DESCRICAO CC"  ,PesqPict("CTT","CTT_DESC01"),TamSx3("CTT_DESC01")[1]+3)
	TRCell():New(oSection,"XCONTA"      ,"   ","CONTA"         ,PesqPict("CT2","CT2_DEBITO"),TamSx3("CT2_DEBITO")[1]+3)
	TRCell():New(oSection,"XDESCCONTA"  ,"   ","DESC CONTA"    ,PesqPict("CT1","CT1_DESC01"),TamSx3("CT1_DESC01")[1]+3)
	TRCell():New(oSection,"XVLRDEB"   	,"   ","VALOR DEBITO"  ,PesqPict("CT2","CT2_VALOR"),TamSx3("CT2_VALOR")[1]+3)
	TRCell():New(oSection,"XVLRCRED"    ,"   ","VALOR CREDITO" ,PesqPict("CT2","CT2_VALOR"),TamSx3("CT2_VALOR")[1]+3)
	TRCell():New(oSection,"XVLRMOV"     ,"   ","VLR MOVIMENTO" ,PesqPict("CT2","CT2_VALOR"),TamSx3("CT2_VALOR")[1]+3)
	//XDESCCONTA
	oBreak := TRBreak():New(oSection,oSection:Cell("XCC"),,.F.)

Return oReport

Static Function PrintReport(oReport)

	Local Area   := GetArea()
	Local oSection := oReport:Section(1)
	Local cQry  := ""
	Local cQryS := ""
	Local nConTSS
	Local nConPro
	Local cStatusSped := ""
	Local cStatusCanc := ""
	Local cStatus := ""
	Local cStCanc := ""
	Local cAlias  := GetNextAlias()
	Local aFields := {}

	oReport:SetMeter(RecCount())

	oSection:BeginQuery()

	cQry := " SELECT R_E_C_N_O_,CT2.CT2_CCD AS XCC,CT2.CT2_DEBITO AS XCONTA,CT2.CT2_VALOR AS XVALOR, 'D' AS XDC "
	cQry += " FROM "+RetSqlName("CT2")+" CT2 "
	cQry += " WHERE CT2.D_E_L_E_T_ = ' ' "
	cQry += " AND   CT2.CT2_FILIAL  = '"+xFilial("CT2")+"' "
	cQry += " AND   CT2.CT2_DATA >= '"+Dtos(MV_PAR01)+"' "
	cQry += " AND   CT2.CT2_DATA <= '"+Dtos(MV_PAR02)+"' "
	cQry += " AND   CT2_LOTE <> 'RATEIO' "
	cQry += " AND   CT2_TPSALD = '1' "
	cQry += " AND   CT2_CCD >= '"+Trim(MV_PAR03)+"' AND CT2_CCD <= '"+Trim(MV_PAR04)+"' "
	cQry += " AND   CT2_CCD <> ' ' "
	cQry += " UNION "
	cQry += " SELECT R_E_C_N_O_,CT2.CT2_CCC AS XCC,CT2.CT2_CREDIT AS XCONTA,CT2.CT2_VALOR AS XVALOR, 'C' AS XDC "
	cQry += " FROM "+RetSqlName("CT2")+" CT2 "
	cQry += " WHERE CT2.D_E_L_E_T_ = ' ' "
	cQry += " AND   CT2.CT2_FILIAL  = '"+xFilial("CT2")+"' "
	cQry += " AND   CT2.CT2_DATA >= '"+Dtos(MV_PAR01)+"' "
	cQry += " AND   CT2.CT2_DATA <= '"+Dtos(MV_PAR02)+"' "
	cQry += " AND   CT2_LOTE <> 'RATEIO' "
	cQry += " AND   CT2_TPSALD = '1' "
	cQry += " AND   CT2_CCC >= '"+Trim(MV_PAR03)+"' AND CT2_CCC <= '"+Trim(MV_PAR04)+"' "
	cQry += " AND   CT2_CCC <> ' ' "
	cQry += " ORDER BY XCC, XCONTA "

	//MEMOWRITE( "C:\temp\sqlkllr99.txt", cQry )

	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQry),'QRY',.T.,.T.)

	TCSetField('QRY','XVALOR','N',14,2)

	oSection:EndQuery()

	aadd(aFields,{"TEMPCC"    ,"C",tamsx3("CT2_CCD")[1],0})
	aadd(aFields,{"TEMPCONTA" ,"C",tamsx3("CT2_DEBITO")[1],0})
	aadd(aFields,{"TEMPDEBITO","N",tamsx3("CT2_VALOR")[1],tamsx3("CT2_VALOR")[2]})
	aadd(aFields,{"TEMPCREDIT","N",tamsx3("CT2_VALOR")[1],tamsx3("CT2_VALOR")[2]})

	oTempTable := FWTemporaryTable():New( cAlias )
	oTemptable:SetFields( aFields )
	oTempTable:AddIndex("indice1", {"TEMPCC","TEMPCONTA"} )
	oTempTable:Create()

	dbSelectArea(cAlias)
	dbsetorder(1)

	dbSelectArea("QRY")
	QRY->(dbGoTop())

	While QRY->(!Eof())

		dbSelectArea(cAlias)
		If dbSeek(QRY->XCC+QRY->XCONTA,.F.)
			If RecLock(cAlias,.F.)
			    (cAlias)->TEMPCC    := QRY->XCC
				If QRY->XDC=="D"
					(cAlias)->TEMPDEBITO := (cAlias)->TEMPDEBITO + QRY->XVALOR
				Else
				    (cAlias)->TEMPCREDIT := (cAlias)->TEMPCREDIT + QRY->XVALOR
				EndIf
			EndIf
			MsUnLock(cAlias)
		Else
			If RecLock(cAlias,.T.)
				(cAlias)->TEMPCC    := QRY->XCC
			    (cAlias)->TEMPCONTA := QRY->XCONTA
				If QRY->XDC=="D"
					(cAlias)->TEMPDEBITO := (cAlias)->TEMPDEBITO + QRY->XVALOR
				Else
					(cAlias)->TEMPCREDIT := (cAlias)->TEMPCREDIT + QRY->XVALOR
				EndIf
			EndIf
			MsUnLock(cAlias)
		EndIf

		dbSelectArea("QRY")
		dbSkip()

	End

	oSection:Init()

	dbSelectArea(cAlias)
	(cAlias)->(DbGoTop())

	lPrimeira := .T.
	nTot1     := 0.00
	nTot2     := 0.00
	_xCC      := ""

	Do While !(cAlias)->(Eof())

		If oReport:Cancel()
			Exit
		EndIf
		dbSelectArea("CT1")
		CT1->(dbSetOrder(1))
		If dbSeek(FWxFilial("CT1")+(cAlias)->TEMPCONTA,.F.)
			XDESCCONTA := CT1->CT1_DESC01
		Else
			XDESCCONTA := "Descrição não encontrado"
		EndIf
		dbSelectArea("CTT")
		CTT->(dbSetOrder(1))
		If dbSeek(FWxFilial("CTT")+(cAlias)->TEMPCC,.F.)
			XDESCCC := CTT->CTT_DESC01
		Else
			XDESCCC := "CC nÃ£o encontrado"
		EndIf
		If lPrimeira
            oSection:Cell("XCC"):SetValue((cAlias)->TEMPCC)
			oSection:Cell("XDESCCC"):SetValue(XDESCCC)
			oSection:Cell("XDESCCC"):SetAlign("LEFT")
			oSection:Cell("XCONTA"):SetValue(" ")
			//oSection:Cell("XDESCCONTA"):SetValue(XDESCCONTA)
			//oSection:Cell("XDESCCONTA"):SetAlign("LEFT")
			oSection:Cell("XVLRDEB"):SetValue(0)
			oSection:Cell("XVLRCRED"):SetValue(0)
			oSection:Cell("XVLRMOV"):SetValue(0)
			oSection:PrintLine()
			lPrimeira := .F.
		EndIf

		If Empty((cAlias)->TEMPCC)
			dbSelectArea(cAlias)
			dbSkip()
			Loop
		EndIf

		_cCCAnterior := (cAlias)->TEMPCC

		oSection:Cell("XCC"):SetValue(" ")
		oSection:Cell("XDESCCC"):SetValue(" ")
		oSection:Cell("XCONTA"):SetValue((cAlias)->TEMPCONTA)
		oSection:Cell("XCONTA"):SetAlign("LEFT")
		oSection:Cell("XDESCCONTA"):SetValue(XDESCCONTA)
		oSection:Cell("XDESCCONTA"):SetAlign("LEFT")
		oSection:Cell("XVLRDEB"):SetValue((cAlias)->TEMPDEBITO)
		oSection:Cell("XVLRDEB"):SetAlign("RIGHT")
		oSection:Cell("XVLRCRED"):SetValue((cAlias)->TEMPCREDIT)
		oSection:Cell("XVLRCRED"):SetAlign("RIGHT")
		oSection:Cell("XVLRMOV"):SetValue((cAlias)->TEMPDEBITO-(cAlias)->TEMPCREDIT)
		oSection:Cell("XVLRMOV"):SetAlign("RIGHT")

		oSection:PrintLine()
		nTot1 := nTot1 + (cAlias)->TEMPDEBITO
		nTot2 := nTot2 + (cAlias)->TEMPCREDIT

		(cAlias)->(dbSkip())

		If _cCCAnterior <> (cAlias)->TEMPCC
			oSection:Cell("XDESCCC"):SetValue("T O T A L")
			oSection:Cell("XDESCCC"):SetAlign("LEFT")
			oSection:Cell("XCONTA"):SetValue(" ")
			oSection:Cell("XDESCCONTA"):SetValue(" ")
			oSection:Cell("XVLRDEB"):SetValue(nTot1)
			oSection:Cell("XVLRCRED"):SetValue(nTot2)
			oSection:Cell("XVLRMOV"):SetValue(0)
			oSection:PrintLine()
			oReport:ThinLine()
			oReport:ThinLine()
			nTot1 := 0
			nTot2 := 0

			If !Empty((cAlias)->TEMPCC)
				oSection:Cell("XCC"):SetValue((cAlias)->TEMPCC)

				dbSelectArea("CT1")
				CT1->(dbSetOrder(1))
				If dbSeek(FWxFilial("CT1")+(cAlias)->TEMPCONTA,.F.)
					XDESCCONTA := CT1->CT1_DESC01
				Else
					XDESCCONTA := "Descrição não encontrado"
				EndIf
				dbSelectArea("CTT")
				CTT->(dbSetOrder(1))
				If dbSeek(FWxFilial("CTT")+(cAlias)->TEMPCC,.F.)
					XDESCCC := CTT->CTT_DESC01
				Else
					XDESCCC := "CC nÃ£o encontrado"
				EndIf
				oSection:Cell("XDESCCC"):SetValue(XDESCCC)
				oSection:Cell("XDESCCC"):SetAlign("LEFT")
				oSection:Cell("XCONTA"):SetValue(" ")
				oSection:Cell("XDESCCONTA"):SetValue("")
				oSection:Cell("XVLRDEB"):SetValue(0)
				oSection:Cell("XVLRCRED"):SetValue(0)
				oSection:Cell("XVLRMOV"):SetValue(0)
			Else
				oSection:Cell("XCC"):SetValue(" ")
				oSection:Cell("XDESCCC"):SetValue(" ")
				oSection:Cell("XCONTA"):SetValue(" ")
				oSection:Cell("XDESCCONTA"):SetValue(" ")
				oSection:Cell("XDESCCONTA"):SetAlign(" ")
				oSection:Cell("XVLRDEB"):SetValue(0)
				oSection:Cell("XVLRCRED"):SetValue(0)
				oSection:Cell("XVLRMOV"):SetValue(0)
			EndIf
			oSection:PrintLine()
		EndIf

	EndDo

	oSection:Finish()

	QRY->(dbCloseArea())
	oTemptable:Delete()

	RestArea(Area)
Return


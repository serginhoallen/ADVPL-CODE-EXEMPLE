#INCLUDE "PROTHEUS.CH"  
#INCLUDE "PONR010.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HOLERITE ºAutor  ³Rafael Barbosa      º Data ³              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function HOLERITE()

	Local oGrvTXT

	Private cAlias 		:= "QRYSRC"
	Private aCpos 		:= {}
	Private nX 			:= 0
	Private cPerg       := "PHOLER01"
	Private dMes		:= ""
	Private dAno		:= ""
	Private cData 		:= ""
	Private cTipoRel	:= 0
	Private cTipoImp	:= 0
	Private cFilDe		:= ''
	Private cFilAte		:= 'ZZ'
	Private cCateg      := " ("
	Private CPROCESSO   := ''
	Private CROT        := ''

	// aStruSF4 := dbStruct() // Pega a Strutura da Tabela no BD

	DEFINE MSDIALOG oGrvTXT TITLE OemToAnsi("Gerar Arquivo Texto") FROM 000,000 TO 200,400 PIXEL
	@ 005,005 TO 095,195 OF oGrvTXT PIXEL
	@ 010,020 Say " Este programa gerara um arquivo texto, conforme os parame- " OF oGrvTXT PIXEL
	@ 018,020 Say " tros definidos pelo usuário, com os registros do arquivo de " OF oGrvTXT PIXEL
	@ 026,020 Say " SRC " OF oGrvTXT PIXEL
	DEFINE SBUTTON FROM 070, 030 TYPE 1 ACTION (HOLERITE(),oGrvTXT:End()) ENABLE OF oGrvTXT
	//DEFINE SBUTTON FROM 070, 070 TYPE 5 ACTION (PERGUNTE(cPerg)) ENABLE OF oGrvTXT       // MV_PAR01 102015        MV_PAR02 1-Mensais(SRC) ; 2-Acumulado(SRD)  Type 5 parametros
	DEFINE SBUTTON FROM 070, 110 TYPE 2 ACTION (oGrvTXT:End()) ENABLE OF oGrvTXT

	ACTIVATE DIALOG oGrvTXT CENTERED
Return Nil

Static Function HOLERITE
	//+-----------------------------------------------------------------------------
	//| Criar o arquivo texto
	//+-----------------------------------------------------------------------------
	Local I := 1

	Local cPath := "C:\holerite\"
	Private cArqTxt := "Holerite.TxT"
	Private nHdl := fCreate(cPath+cArqTxt)

	if ! PERGUNTE(cPerg) 
		return()
	endif

	cFilDe  := mv_par05
	cFilAte := mv_par06

	For I := 1 To Len(AllTrim(mv_par07))
		cCateg += "'"+SubSTr(mv_par07,I,1)+"'"
		If I <> Len(AllTrim(mv_par07))
			cCateg += ","
		EndIf
	Next     
	cCateg += ")"

	cProcesso := mv_par08
	cRot	  := mv_par09
	cPeriodo  := mv_par10
	cNumPag   := mv_par11

	if Len(cCateg) < 5
		MsgInfo("Informe pelo menos uma Categoria!","CATEGORIA") 
		Return
	endif

	if Empty(CPROCESSO) .Or. Empty(CROT) .Or. Empty(cPeriodo) .Or. Empty(cNumPag) 
		MsgInfo("Informe o Processo, Roteiro, Periodo e Numero Pagamento!","PROCESSO,ROTEIRO e PERIODO")  
		Return
	endif

	i:=0
	x:=0
	If nHdl == -1
		MsgAlert("O arquivo de nome "+cArqTxt+" não pode ser gerado! Verifique osparâmetros.","Atenção!")
		Return
	Endif

	Processa({|| RunCont() },"Processando.....")
Return Nil


Static Function RunCont
	Local cLin

	local i := 0
	local x := 0

	Local gwCodMat := {}

	ProcRegua(RecCount())
	x++
	cNomeArq := "Holerite"
	nProv :=0

	cProv:=""
	cDesc:=""
	cTipoReg := "C"
	cTipoRegi := "D"
	cTipoRegis:= "R"
	cTipoRegiss:= "E"
	cTitulo  :="DEMONSTRATIVO DE PAGAMENTO"
	nZ :="00"
	nZa :="00000000000"
	nCodEmpresa :="001"
	nLiq:=0
	dMes		:= mv_par01
	dAno		:= mv_par02
	cTipoRel	:= mv_par03
	cTipoImp	:= mv_par04
	cData		:= ""+dAno+""+dMes+""


	cEmpregador:= SPACE(45) //"CONCEBRA-CONCESSIONARIA DAS RODOVIAS CENTRAIS"
	nCNPJ 	   := SPACE(14)
	cLogra     := SPACE(49)

	if cTipoRel == 1

		if cTipoImp == 1 // 1° parcela 13°

			cQry:=" SELECT CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RC_VALOR, RC_PD, RC_HORAS, RC_DATA, RV_TIPOCOD, RV_DESC"
			cQry+=" FROM "+RetSqlName("SRC")+" SRC,"+RetSqlName("SRV")+" SRV, "+RetSqlName("CTT")+" CTT,"+RetSqlName("SRA")+" SRA"
			cQry+="	WHERE SRC.D_E_L_E_T_= ' ' AND SRV.D_E_L_E_T_= ' '"    		
			cQry+=" AND RC_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017 
			cQry+=" AND RV_COD = RC_PD
			cQry+=" AND RV_COD IN ('201','730','778','036','261','018','260','261','231','427','159')"   // VERBAS QUE VÃO ENTRAR
			cQry+=" AND RC_FILIAL = RA_FILIAL AND RA_MAT = RC_MAT AND SRA.D_E_L_E_T_= ' ' "
			cQry+=" AND CTT_FILIAL = '"+xFilial("CTT")+"' AND RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_= ' ' "	

			// Qualitor 42195
			cQry+=" AND RC_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RC_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RC_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RC_SEMANA = '" + cNumPag + "' " 		

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD"

		elseif cTipoImp == 2 // 2° parcela 13°

			cQry:="  SELECT  CTT_DESC01, RA_NOME, RC_FILIAL,RC_MAT, RC_VALOR, RC_PD, "
			cQry+=" 	RC_HORAS, RC_DATA, RV_TIPOCOD,RV_DESC "
			cQry+=" FROM "+RetSqlName("SRC")+" SRC "  
			cQry+=" INNER JOIN "+RetSqlName("SRA")+" SRA ON RC_FILIAL = RA_FILIAL AND RA_MAT = RC_MAT AND SRA.D_E_L_E_T_= SRC.D_E_L_E_T_ "
			cQry+=" LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT_FILIAL = '"+xFilial("CTT")+"' AND CTT_CUSTO = RA_CC AND CTT.D_E_L_E_T_= SRC.D_E_L_E_T_ "
			cQry+=" LEFT JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = '"+xFilial("SRV")+"' AND RV_COD = RC_PD AND SRV.D_E_L_E_T_= SRC.D_E_L_E_T_ "
			cQry+=" WHERE  SRC.D_E_L_E_T_= ' ' AND SUBSTRING(RC_DATA,1,6) = '"+cData+"'
			cQry+=" AND RC_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016	
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017	

			// Qualitor 42195
			cQry+=" AND  RC_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RC_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RC_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RC_SEMANA = '" + cNumPag + "' " 		

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD "

		else   // mensal

			cQry:=" SELECT  CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RC_VALOR, RC_PD, RC_HORAS, RC_DATA, RV_TIPOCOD, RV_DESC"
			cQry+=" FROM "+RetSqlName("SRC")+" SRC,"+RetSqlName("SRV")+" SRV, "+RetSqlName("CTT")+" CTT,"+RetSqlName("SRA")+" SRA"
			cQry+="	WHERE SRC.D_E_L_E_T_= ' ' AND SRV.D_E_L_E_T_= ' '"
			cQry+=" AND RC_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017		
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017
			cQry+=" AND RV_COD = RC_PD "
			cQry+=" AND RC_FILIAL = RA_FILIAL AND RA_MAT = RC_MAT AND SRA.D_E_L_E_T_= ' ' "
			cQry+=" AND CTT_FILIAL = '"+xFilial("CTT")+"' AND RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_= ' ' "	

			// Qualitor 42195
			cQry+=" AND RC_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RC_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RC_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RC_SEMANA = '" + cNumPag + "' " 			

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD"

		endif

	else // acumulado

		if cTipoImp == 1 // 1° parcela 13°

			cQry:=" SELECT  CTT_DESC01, RA_NOME, RD_FILIAL AS RC_FILIAL, RD_MAT AS RC_MAT, RD_VALOR AS RC_VALOR, RD_PD AS RC_PD, RD_HORAS AS RC_HORAS, RD_DATPGT AS RC_DATA, RV_TIPOCOD, RV_DESC"
			cQry+=" FROM "+RetSqlName("SRD")+" SRD,"+RetSqlName("SRV")+" SRV, "+RetSqlName("CTT")+" CTT,"+RetSqlName("SRA")+" SRA"
			cQry+="	WHERE SRD.D_E_L_E_T_= ' ' AND SRV.D_E_L_E_T_= ' '"
			cQry+=" AND RD_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017		
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017
			cQry+=" AND RV_COD = RD_PD
			cQry+=" AND RD_DATARQ = '"+cData+"'
			cQry+=" AND RV_COD IN ('201','730','778','036','261','018','260','261','231','427','159')"   // VERBAS QUE VÃO ENTRAR		
			//		cQry+=" AND RV_COD IN ('201','730','778')"   // VERBAS QUE VÃO ENTRAR
			cQry+=" AND RD_FILIAL = RA_FILIAL AND RA_MAT = RD_MAT AND SRA.D_E_L_E_T_= ' ' "
			cQry+=" AND CTT_FILIAL = '"+xFilial("CTT")+"' AND RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_= ' ' "

			// Qualitor 42195
			cQry+=" AND RD_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RD_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RD_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RD_SEMANA = '" + cNumPag + "' " 			

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD"

		ELSEif cTipoImp == 2 // 2° parcela 13°

			// Diego Bueno - 16/12/2015 - Decimo Terceiro tem que obter do SRI
			cQry:="  SELECT  CTT_DESC01, RA_NOME, RI_FILIAL AS RC_FILIAL,RI_MAT AS RC_MAT, RI_VALOR AS RC_VALOR, RI_PD AS RC_PD, "
			cQry+=" 	RI_HORAS AS RC_HORAS, RI_DATA AS RC_DATA, RV_TIPOCOD,RV_DESC "
			cQry+=" FROM "+RetSqlName("SRI")+" SRI "  
			cQry+=" INNER JOIN "+RetSqlName("SRA")+" SRA ON RI_FILIAL = RA_FILIAL AND RA_MAT = RI_MAT AND SRA.D_E_L_E_T_= SRI.D_E_L_E_T_ "
			cQry+=" LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT_FILIAL = '"+xFilial("CTT")+"' AND CTT_CUSTO = RA_CC AND CTT.D_E_L_E_T_= SRI.D_E_L_E_T_ "
			cQry+=" LEFT JOIN "+RetSqlName("SRV")+" SRV ON RV_FILIAL = '"+xFilial("SRV")+"' AND RV_COD = RI_PD AND SRV.D_E_L_E_T_= SRI.D_E_L_E_T_ "
			cQry+=" WHERE  SRI.D_E_L_E_T_= ' ' AND SUBSTRING(RI_DATA,1,6) = '"+cData+"'
			cQry+=" AND RI_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017		
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017

			// Qualitor 42195
			cQry+=" AND  RI_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RI_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RI_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RI_SEMANA = '" + cNumPag + "' " 			

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RI_FILIAL, RI_MAT, RV_TIPOCOD, RI_PD "

		ELSE // acumulado		
			cQry:=" SELECT CTT_DESC01, RA_NOME, RD_FILIAL AS RC_FILIAL, RD_MAT AS RC_MAT, RD_VALOR AS RC_VALOR, RD_PD AS RC_PD, RD_HORAS AS RC_HORAS, RD_DATPGT AS RC_DATA, RV_TIPOCOD, RV_DESC"
			cQry+=" FROM "+RetSqlName("SRD")+" SRD,"+RetSqlName("SRV")+" SRV, "+RetSqlName("CTT")+" CTT,"+RetSqlName("SRA")+" SRA"
			cQry+="	WHERE SRD.D_E_L_E_T_= ' ' AND SRV.D_E_L_E_T_= ' ' "
			cQry+=" AND RD_FILIAL BETWEEN '"+cFilDe+"' AND '"+cFilAte+"' "  // Chamado qualitor 24672 - Diego - 21/02/2017		
			cQry+="	AND ( RA_CATFUNC <> 'A' OR LTRIM(RTRIM(RA_CODFUNC)) = '0161' ) "   // Chamado qualitor 18830 - Diego - 11/10/2016
			cQry+=" AND RA_CATFUNC IN "+cCateg+" "  // Chamado qualitor 27861 - Diego - 24/04/2017		
			cQry+=" AND RV_COD = RD_PD "
			cQry+=" AND RD_DATARQ = '"+cData+"'
			cQry+=" AND RD_FILIAL = RA_FILIAL AND RA_MAT = RD_MAT AND SRA.D_E_L_E_T_= ' ' "
			cQry+=" AND CTT_FILIAL = '"+xFilial("CTT")+"' AND RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_= ' ' "

			// Qualitor 42195
			cQry+=" AND  RD_PROCES = '" + cProcesso + "' " 
			cQry+=" AND RD_ROTEIR = '" + cRot + "' " 
			cQry+=" AND RD_PERIODO = '" + cPeriodo + "' " 
			cQry+=" AND RD_SEMANA = '" + cNumPag + "' " 	

			cQry+=" ORDER BY CTT_DESC01, RA_NOME, RC_FILIAL, RC_MAT, RV_TIPOCOD, RC_PD "
		endif

	endif

	cQry := ChangeQuery(cQry)

	if Select("QRYSRC") > 0
		QRYSRC->(DbCloseArea())
	endif


	//MemoWrite("C:\temp\HOLERITE.sql",cQry)

	TcQuery cQry New Alias "QRYSRC"

	//TcSetField("TRB","DTADMISSAO","D",8,0)
	//TcSetField("TRB","RA_ADMISSA","C",8,0)

	dbSelectArea("QRYSRC")
	QRYSRC->(dbGoTop())

	cAlias := "QRYSRC"    

	While ! QRYSRC->(EOF())
		IncProc()

		/*if !QRYSRC->RC_MAT $ '001442/002697/003480/001410' //'003480/002697'
			QRYSRC->(DbSkip())
			LOOP
		endif*/

		//	cNumSeqRem := StrZero(x,2,0)
		DBSELECTAREA("SRA")
		DBSETORDER(1)
		DBSeek(QRYSRC->RC_FILIAL+QRYSRC->RC_MAT)

		DBSELECTAREA("SRJ")
		DBSETORDER(1)
		DBSeek(xFilial("SRJ")+SRA->RA_CODFUNC)

		dbselectarea("SQB")
		DBSETORDER(1)
		DBSEEK(xFilial("SQB")+SRA->RA_DEPTO)

		dbselectarea("QRYSRC")

		cDataD:= SUBS(DTOS(DDATABASE),5,2)+SUBS(DTOS(DDATABASE),1,4)

		nSalario:= strzero(SRA->RA_SALARIO*100,12)
		cDataFunc :=DTOS(SRA->RA_ADMISSA) //),8,2)+SUBS(DTOS(SRA->RA_ADMISSA),6,2)+SUBS(DTOS(SRA->RA_ADMISSA),4,4)
		cNomeFunc:= SRA->RA_NOME

		nRecSM0 := SM0->( Recno() )
		DBSelectArea("SM0")
		IF DBSeek(cEmpAnt + QRYSRC->RC_FILIAL)
			cEmpregador:= SUBSTR(SM0->M0_NOMECOM,1,45) //"CONCEBRA-CONCESSIONARIA DAS RODOVIAS CENTRAIS"
			nCNPJ := SUBS(SM0->M0_CGC,1,14)
			cLogra:=SUBSTR(SM0->M0_ENDENT,1,49)
		ENDIF
		SM0->( DBGoto( nRecSM0 ))
		DBSelectArea("QRYSRC")

		nCartProf:=STRZERO(VAL(ALLTRIM(SRA->RA_NUMCP)),10)
		nCPF:=STRZERO(VAL(ALLTRIM(SRA->RA_CIC)),11)
		nCentCust:=STRZERO(VAL(ALLTRIM(SRA->RA_CC)),20)
		i++

		__cFilial:= QRYSRC->RC_FILIAL
		cMat    := QRYSRC->RC_MAT

		cNomeFunc:= SRA->RA_NOME
		nCodDP:= STRZERO(VAL(ALLTRIM(SRA->RA_DEPTO)),20)
		cDescDP:= SQB->QB_DESCRIC
		cCodFunc:=STRZERO(VAL(ALLTRIM(SRA->RA_CODFUNC)),6)
		cDescFunc:=SRJ->RJ_DESC
		nMatric:= STRZERO(VAL(SRA->RA_MAT),9)
		nProv:=0
		nDesc:=0
		nLanc:=0
		cDataPag:=QRYSRC->RC_DATA
		nSerie:=STRZERO(VAL(ALLTRIM(SRA->RA_SERCP)),5)

		dbSelectArea("SRA")
		dbsetorder(1)
		dbSeek(QRYSRC->RC_FILIAL+QRYSRC->RC_MAT)
		DBSELECTAREA("QRYSRC")

		IF SRA->RA_DEMISSA <= DDATABASE .and. ALLTRIM(SRA->RA_SITFOLH)$ "D"
			DBSKIP()
			LOOP
		ENDIF

		fWrite(nHdl,(cTipoReg)+(cTitulo)+space(14)+(nCodEmpresa)+(cEmpregador)+(nCNPJ)+(cDataD)+SPACE(2)+(nMatric)+(cNomeFunc)+;
		SPACE(15)+(nCodDP)+(cDescDP)+space(5)+(cCodFunc)+(cDescFunc)+space(15)+;
		SPACE(10)+(nSalario)+(cDataFunc)+SUBSTR(SRA->RA_BCDEPSA,1,3)+(nZ)+SUBSTR(SRA->RA_BCDEPSA,5,8)+SPACE(10)+(cDataPag)+(cLogra)+space(1)+;
		(nCartProf)+(nSerie)+(nCPF)+(nCentCust)+chr(13)+chr(10))

		if SRA->RA_REGRA <> '99'
			fEscBH()
		endif

		IF QRYSRC->RC_MAT == "999991"
			lentra := .t.
		ENDIF
		nVal721 := 0
		nLiq    := 0
		While !EOF() .and. QRYSRC->RC_FILIAL = __cFilial .and. QRYSRC->RC_MAT == cMat

			//cTipEvent:=IF(QRYSRC->RV_TIPOCOD =="1","P",IF(QRYSRC->RV_TIPOCOD =="2","D",IF(QRYSRC->RV_TIPOCOD == "3","R",)))
			cTipEvent:=IF(QRYSRC->RV_TIPOCOD =="1","P",IF(QRYSRC->RV_TIPOCOD =="2","D",IF(QRYSRC->RV_TIPOCOD == "3","R",IF(QRYSRC->RV_TIPOCOD == "4","E",))))

			dbSelectArea("SRA")
			dbsetorder(1)
			dbSeek(QRYSRC->RC_FILIAL+QRYSRC->RC_MAT)
			DBSELECTAREA("QRYSRC")

			IF SRA->RA_DEMISSA <= DDATABASE .and. ALLTRIM(SRA->RA_SITFOLH)$"D"
				DBSKIP()
				LOOP
			ENDIF


			If QRYSRC->RV_TIPOCOD = "1"
				nProv += QRYSRC->RC_VALOR
			endif

			If QRYSRC->RV_TIPOCOD = "2"
				nDesc += QRYSRC->RC_VALOR
			endif

			IF QRYSRC->RC_PD $ "799/797/796/798/159"
				nLiq:= QRYSRC->RC_VALOR
			ENDIF

			nVrb1:= 0
			nVrb2:= 0
			cCODVERB:=STRZERO(VAL(ALLTRIM(QRYSRC->RC_PD)),5)

			if QRYSRC->RC_PD $ "721/722"
				//nRecSRC := QRYSRC->(Recno())

				DBSelectArea("SRC")
				IF DBSeek(QRYSRC->RC_FILIAL+QRYSRC->RC_MAT + "722")
					lLoop := .t.
				ELSE
					lLoop := .f.
				ENDIF

				DBSelectArea("QRYSRC")
				//DBGoto( nRecSRC )
				nVal721 += QRYSRC->RC_VALOR

				if QRYSRC->RC_PD == "721" .and. lLoop
					QRYSRC->(DBSKip())
					loop
				endif
			else
				nVal721 := 0
			endif
			cQantHoras:= strzero(QRYSRC->RC_HORAS*100,6)
			nValor:=STRZERO(if(nVal721 > 0, nVal721,QRYSRC->RC_VALOR)*100,12)
			cDescrVerb:= QRYSRC->RV_DESC


			fWrite(nHdl,(cTipoRegi)+(cTipEvent)+(cCODVERB)+(cDescrVerb)+space(20)+(cQantHoras)+(nValor)+space(2)+space(2)+chr(13)+chr(10))

			nVal721 := 0
			(cAlias)->(dbSkip())

		EndDo


		fWrite(nHdl,(cTipoRegis)+STRZERO(nProv*100,12)+STRZERO(nDesc*100,12)+STRZERO(nLiq*100,12)+space(12)+space(12)+space(12)+space(12)+space(12)+;
		space(12)+space(12)+space(12)+space(12)+space(12)+space(12)+;
		space(100)+space(100)+space(6)+chr(13)+chr(10))

	EndDo

	fClose(nHdl)
	QRYSRC->( DBCloseArea() )
	MsgInfo("Processo finalizado. Arquivo gerado!")
Return NIL

static function fEscBH()
	local cIniPer := SubStr(DtoS(MonthSub(StoD(cData + '01'),1)),0,6) + '15'
	local cFimPer := cData + '14'
	local cBHReg := 'B'
	local aArea := getArea()

	local cEoL := chr(13)+chr(10)
	local nDescSize  := getMv("MV_XHDSI",,30) 
	local nValorSize := getMv("MV_XHDSI",,14) 

	local nValor := 0
	Local nSaldoAnt := 0
	Local nSaldoAtu := 0

	local Saldo50 := 0
	local Saldo100 := 0
	local SaldoDes := 0

	local nTotal := 0

	Local aRet := {}
	Local aDias := {}
	Local aSDias := {}
	Local aSaldo := {}
	Local aSaldoAnt := {}

	local SCredito := 0
	Local SDebito := 0

	local xCount := 1
	local xCount2 := 1
	local xCount3 := 1

	local lGravaZZD := .F.
	Local aAbonosPer	:= {}

	local nDescSize  := getMv("MV_XHDSI",,30) 
	local nValorSize := getMv("MV_XHDSI",,14) 

	Local lSPJExclu		:= !Empty( xFilial("SPJ") )
	Local cLastFil		:= "__cLastFil__"
	local lTerminal := .F.
	local cHrExtra := ""

	Local cSeq			:= ""
	Local cTurno		:= ""

	local dPerIni := StoD("")
	local dPerFim := StoD("")

	Private dMarcIni   := Ctod("//")	//-- Data Inicial a Considerar para Recuperar as Marcacoes
	Private dMarcFim   := Ctod("//")

	Private aImp      := {}

	Private aMarcacoes := {}
	Private aTabPadrao := {}
	Private aTabCalend := {}
	Private aPeriodos  := {}

	Private lImpExcecao := .F.
	Private lImpAcum   := .F.
	Private nImpHrs		:= 3 	
	Private nImpAut		:= 1						//Demonstrar horas Autoriz/Nao Autorizada
	Private lImpRes		:= .T. 				//Imprime eventos a partir do resultado ?
	Private lSexagenal	:= .T.			//Horas em  (Sexagenal/Centesimal)
	Private lImpMarc := .T.
	Private cFilSPA	 := xFilial("SPA", SRA->RA_FILIAL)
	Private aFuncFunc  := {SPACE(1), SPACE(1), SPACE(1), SPACE(1), SPACE(1), SPACE(1)}

	Private dIniPonMes := Ctod("//")	//-- Data Inicial do Periodo em Aberto 
	Private dFimPonMes := Ctod("//")	//-- Data Final do Periodo em Aberto 
	Private aId		   := {}
	Private aInfo    := {}
	Private aResult	   := {}
	Private aBoxSPC	   := LoadX3Box("PC_TPMARCA") 

	dDataFim :=  StoD(cData + '14')
	dDataIni := MonthSub(dDataFim,1)
	dDataIni := StoD(AnoMes(dDataIni) + '15')

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Inicializa Variaveis Static								   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	( CarExtAut() , RstGetTabExtra() )

	DbSelectArea("SRA")
	SRA->(DbSetOrder(1)) //RA_FILIAL, RA_MAT, R_E_C_N_O_, D_E_L_E_T_
	SRA->(DbGoTop())

	if SRA->(DbSeek(QRYSRC->RC_FILIAL + QRYSRC->RC_MAT)) 

		gwFilial := SRA->RA_FILIAL
		gwMat := SRA->RA_MAT
		dAdmissa := SRA->RA_ADMISSA

		aPeriodos := Monta_Per( dDataIni , dDataFim , gwFilial , gwMat,dAdmissa )

		if !Empty(aPeriodos)

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Reinicializa as Datas Inicial e Final a cada Periodo Lido.	  ³
			³Os Valores de dPerIni e dPerFim foram preservados nas   varia³
			³veis: dCaleIni e dCaleFim.									  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			dPerIni		:= aPeriodos[ 1 , 1 ]
			dPerFim		:= aPeriodos[ 1 , 2 ] 

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Obtem as Datas para Recuperacao das Marcacoes				  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			dMarcIni	:= aPeriodos[ 1 , 3 ]
			dMarcFim	:= aPeriodos[ 1 , 4 ]


		endif 

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica a Troca de Filial           						  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If !( SRA->RA_FILIAL == cLastFil )

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Alimenta as variaveis com o conteudo dos MV_'S correspondetes³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/		
			lMvAbosEve	:= ( Upper(AllTrim(SuperGetMv("MV_ABOSEVE",NIL,"N",cLastFil))) == "S" )	//--Verifica se Deduz as horas abonadas das horas do evento Sem a necessidade de informa o Codigo do Evento no motivo de abono que abona horas
			lMvSubAbAp	:= ( Upper(AllTrim(SuperGetMv("MV_SUBABAP",NIL,"N",cLastFil))) == "S" )	//--Verifica se Quando Abono nao Abonar Horas e Possuir codigo de Evento, se devera Gera-lo em outro evento e abater suas horas das Horas Calculadas

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Atualiza a Filial Corrente           						  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cLastFil := SRA->RA_FILIAL


			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Obtem datas do Periodo em Aberto							  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			GetPonMesDat( @dIniPonMes , @dFimPonMes , cLastFil )

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Atualiza o Array de Informa‡”es sobre a Empresa.			  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			aInfo := {}
			fInfo( @aInfo , cLastFil )

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Carrega as Tabelas de Horario Padrao						  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If ( lSPJExclu .or. Empty( aTabPadrao ) )
				aTabPadrao := {}
				fTabTurno( @aTabPadrao , If( lSPJExclu , cLastFil , NIL ) )
			EndIf

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Carrega TODOS os Eventos da Filial						  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If ( Empty( aId ) .or. ( lSP9Exclu ) )
				aId := {}
				CarId( fFilFunc("SP9") , @aId , "*" )
			EndIf

		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica se Impressao eh de Acumulado						  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		lImpAcum := ( dPerFim < dIniPonMes )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Retorna Turno/Sequencia das Marca‡”es Acumuladas			  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If ( lImpAcum )
			If SPF->( dbSeek( SRA->( RA_FILIAL + RA_MAT ) + Dtos( dPerIni) ) ) .and. !Empty(SPF->PF_SEQUEPA)
				cTurno	:= SPF->PF_TURNOPA
				cSeq	:= SPF->PF_SEQUEPA
			Else
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Tenta Achar a Sequencia Inicial utilizando RetSeq()³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				If !RetSeq(cSeq,@cTurno,dPerIni,dPerFim,dDataBase,aTabPadrao,@cSeq) .or. Empty( cSeq )
					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³Tenta Achar a Sequencia Inicial utilizando fQualSeq()		  ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					cSeq := fQualSeq( NIL , aTabPadrao , dPerIni , @cTurno )
				EndIf
			EndIf

			If ( Empty(cTurno) )
				SPF->( dbSeek( SRA->( RA_FILIAL + RA_MAT ) ) )
				Do While	( !EOF() ) .AND.;
				( SRA->RA_FILIAL + SRA->RA_MAT == SPF->PF_FILIAL + SPF->PF_MAT )
					If ( SPF->PF_DATA >= dPerIni .AND. SPF->PF_DATA <= dPerFim )						
						cTurno	:= SPF->PF_TURNOPA
						cSeq	:= SPF->PF_SEQUEPA
						Exit
					Else
						SPF->( dbSkip() )
					EndIf
				EndDo
			EndIf
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Obtem Codigo e Descricao da Funcao do Trabalhador na Epoca   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/			
			fBuscaCC(dMarcFim, @aFuncFunc[1], @aFuncFunc[2], Nil, .F. , .T.  ) 
			aFuncFunc[2]:= Substr(aFuncFunc[2], 1, 25)
			U_xfBuscaFunc(dMarcFim, @aFuncFunc[3], @aFuncFunc[4],20, @aFuncFunc[5], @aFuncFunc[6],25, .F. )
			If Empty(aFuncFunc[6])
				aFuncFunc[6] := DescCateg(SRA->RA_CATFUNC , 25)
			EndIf	
		Else
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Considera a Sequencia e Turno do Cadastro            		  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			cTurno	:= SRA->RA_TNOTRAB
			cSeq	:= SRA->RA_SEQTURN  
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Obtem Codigo e Descricao da Funcao do Trabalhador     		  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/			
			aFuncFunc[1]:= SRA->RA_CC
			aFuncFunc[2]:= DescCc(aFuncFunc[1], SRA->RA_FILIAL, 25)
			aFuncFunc[3]:= SRA->RA_CODFUNC 
			aFuncFunc[4]:= DescFun(SRA->RA_CODFUNC , SRA->RA_FILIAL)
			aFuncFunc[6]:= DescCateg(SRA->RA_CATFUNC , 25)
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Carrega Arrays com as Marca‡”es do Periodo (aMarcacoes), com³
		³o Calendario de Marca‡”es do Periodo (aTabCalend) e com    as³	
		³Trocas de Turno do Funcionario (aTurnos)					  ³	
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		( aMarcacoes := {} , aTabCalend := {} , aTurnos := {} )

		If lImpMarc   
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Importante: 												  ³
			³ O periodo fornecido abaixo para recuperar as marcacoes   cor³
			³ respondente ao periodo de apontamentoo Calendario de 	 Marca³	
			³ ‡”es do Periodo ( aTabCalend ) e com  as Trocas de Turno  do³	
			³ Funcionario ( aTurnos ) integral afim de criar o  calendario³	
			³ com as ordens correspondentes as gravadas nas marcacoes	  ³	
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If !GetMarcacoes(	@aMarcacoes					,;	//Marcacoes dos Funcionarios
			@aTabCalend					,;	//Calendario de Marcacoes
			@aTabPadrao					,;	//Tabela Padrao
			@aTurnos					,;	//Turnos de Trabalho
			dPerIni 					,;	//Periodo Inicial
			dPerFim						,;	//Periodo Final
			SRA->RA_FILIAL				,;	//Filial
			SRA->RA_MAT					,;	//Matricula
			cTurno						,;	//Turno
			cSeq						,;	//Sequencia de Turno
			SRA->RA_CC					,;	//Centro de Custo
			If(lImpAcum,"SPG","SP8")	,;	//Alias para Carga das Marcacoes
			NIL							,;	//Se carrega Recno em aMarcacoes
			.T.							,;	//Se considera Apenas Ordenadas
			.T.    						,;	//Se Verifica as Folgas Automaticas
			.F.    			 			 ;	//Se Grava Evento de Folga Automatica Periodo Anterior
			)

			EndIf
		EndIf					 

		aPrtTurn:={}
		Aeval(aTurnos, {|x| If( x[2] >= dPerIni .AND. x[2]<= dPerFim, Aadd(aPrtTurn, x),Nil )} ) 

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Reinicializa os Arrays aToais e aAbonados					  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		( aTotais := {} , aAbonados := {} )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Carrega os Abonos Conforme Periodo       					  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If 	lImpMarc
			fAbonosPer( @aAbonosPer , dPerIni , dPerFim , cLastFil , SRA->RA_MAT )
		EndIf

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Carrega os Totais de Horas e Abonos.						  ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If 	lImpMarc	
			CarAboTot( @aTotais , @aAbonados , aAbonosPer, lMvAbosEve, lMvSubAbAp )
		EndIf


		If  !fMontaAimp( aTabCalend, aMarcacoes, @aImp,dMarcIni,dMarcFim, lTerminal, lImpAcum)
			//erro
		EndIf

	endif
	//Monta Lançamentos do Mes
	for xCount := 1 to len(aImp)
		aEntSai := {}
		cMarcacao := ""
		//cAbono := Space(5)
		//cHrExtra := Space(5)
		//cAbsent := Space(5)

		cDataDia := DtoS(aImp[xCount][1])

		if ValType(aImp[xCount][3]) == "A"
			//cAbono := aImp[xCount][3][2]
			cObs := aImp[xCount][3][1]
		else
			cObs := aImp[xCount][3]
		endif
		/*
		If Len(aResult) > 0

		nValAux := 0
		Aeval(aResult, {|x| If( x[1] == DtoS(aImp[xCount,1]) .and. x[2] == "1", nValAux := __TimeSum(nValAux,x[3]),Nil )} )
		if nValAux > 0
		cHrExtra := StrTran(StrZero(nValAux,5,2),'.',':')
		nValAux := 0
		endif

		Aeval(aResult, {|x| If( x[1] == DtoS(aImp[xCount,1]) .and. x[2] == "2", nValAux := __TimeSum(nValAux,x[3]),Nil )} )
		if nValAux > 0
		cAbsent := StrTran(StrZero(nValAux,5,2),'.',':')
		nValAux := 0
		endif
		endif*/

		if len(aImp[xCount]) >= 4
			for xCount2 := 1 to len(aImp[xCount])
				nPoS := xCount2 + 3
				if nPoS <= len(aImp[xCount]) .and. nPoS <= 7
					aAdd(aEntSai,aImp[xCount][nPoS])
				endif
			next xCount2
		endif


		cLinha := (cBHReg)
		cLinha += (cDataDia)
		cLinha += "DIA"


		if !Empty(aEntSai)
			for xCount3 := 1 to len(aEntSai)
				cMarcacao += iif(len(aEntSai[xCount3]) < 6 ,aEntSai[xCount3] + space(6 - len(aEntSai[xCount3])),aEntSai[xCount3])
			next xCount3
		else
			cMarcacao := Space(24)
		endif

		if len(cMarcacao) <= 24
			cTamanho := 24 - len(cMarcacao)
			cLinha += cMarcacao + space(cTamanho)
		endif

		//Colunas Abono, HR Extra, Absentismo
		//cLinha += cAbono
		//cLinha += cHrExtra
		//cLinha += cAbsent

		//Coluna com obs
		cTamanho := 36 - len(cObs)
		cLinha += cObs + space(cTamanho)

		cLinha += cEoL
		fWrite(nHdl,cLinha)
	next xCount


	gwZZDPer := AnoMes(MonthSum(dPerIni,1))
	gwOp := 3	//Pegar sem considerar baixa

	aRet1 := u_fCarSld(gwFilial,gwMat,dAdmissa,dPerIni,dPerFim,gwZZDPer,gwOp)

	/*
	aAdd(aSaldo,;
	{"Hora Extra 50% ",; 	//Verba
	MesS050,;				//Saldo Mes
	ResBH050,; 			 	//Saldo Banco de Horas
	FinS050,;			  	//Saldo Final
	ResF050,;			  	//Folha
	MesD050,;			  	//Debito
	MesC050})			  	//Credito

	aAdd(aSaldo,;
	{"Hora Extra 100% ",;	//Verba
	MesS100,;				//Saldo Mes
	ResBH100,;				//Saldo Banco de Horas
	FinS100,;				//Saldo Final
	ResF100,;				//Folha
	MesD100,;				//Debito
	MesC100})			//Credito

	aAdd(aSaldo,;
	{"Atraso",;				//Verba
	(-1)*MSaldoDes,; 			//Saldo Mes
	0,; 						//Saldo Banco de Horas
	(-1)*SaldoDes,;				//Saldo Final
	0,;						//Folha
	MSaldoDes,;				//Debito
	0})						//Credito

	aAdd(aSaldo,;
	{"Anterior",;	//Verba
	Ant50,; 		//Anterior 50
	Ant100,;		//Anterior 100
	AntDes,;		//Anterior Desconto
	0,;
	0})

	aAdd(aSaldo,lFechado)				
	*/

	//valores quadro analitico
	if !Empty(aRet1)
		for xCount := 1 to (len(aRet1) - 2)
			aAdd(aSaldo,;
			{aRet1[xCount][1],; //Evento
			aRet1[xCount][6],;  //Débito
			aRet1[xCount][7],;  //Crédito
			aRet1[xCount][3],;  //Saldo Banco de Horas
			aRet1[xcount][2],; 	//Saldo Mes
			aRet1[xCount][5]}) 	//Folha

		next xCount

		lFechado := aRet1[5]

	else
		restArea(aArea)
		return .T.
	endif

	if !Empty(aSaldo)


		Ant50 := aRet1[4][2]
		Ant100 := aRet1[4][3]
		AntDes := aRet1[4][4]

		nSaldoAnt := __TimeSum(Ant50,Ant100)

		//Caso saldo anterior zerado, considerar desconto
		if nSaldoAnt == 0
			nSaldoAnt := (-1)*AntDes
		endif

		//Valores quadro sintetico

		//Verificar se o banco esta fechado
		if lFechado


			//Saldo Final
			nSldFin :=  __TimeSum(aRet1[1][4],aRet1[2][4])//__TimeSum(Saldo50,Saldo100)
			if aRet1[3][4] <> 0
				nSldFin := __TimeSum(nSldFin,aRet1[3][4])
			endif

			//Saldo Folha
			nSldFol :=  __TimeSum(aSaldo[1][6],aSaldo[2][6])//Saldo Folha 50 + Saldo Folha 100
			nSldFol :=  __TimeSum(nSldFol,nSldFin)



			//Saldo do Mes
			SMes := __TimeSum(aSaldo[1][5],aSaldo[2][5]) //Saldo Mes 50 + Saldo Mes 100
			nSldMes := SMes

			//Zerar o reultado BH
			nVlBH := 0
			//Zerar o Saldo final
			nSldFin := 0 
		else


			//Saldo Folha		
			nSldFol :=  __TimeSum(aSaldo[1][6],aSaldo[2][6])//__TimeSum(Folha50,Folha100)

			//Saldo do Mes
			SMes := __TimeSum(aSaldo[1][5],aSaldo[2][5]) //Saldo Mes 50 + Saldo Mes 100
			nSldMes := SMes

			//Saldo Final
			nSldFin :=  __TimeSum(aRet1[1][4],aRet1[2][4])//__TimeSum(Saldo50,Saldo100)
			if aRet1[3][4] <> 0
				nSldFin := __TimeSum(nSldFin,aRet1[3][4])
			endif

			//Saldo Banco de Horas
			nVlBH := __TimeSum(aSaldo[1][4],aSaldo[2][4])
			if aSaldo[3][5] <> 0
				nVlBH := __TimeSum(nVlBH,aSaldo[3][4])
			endif

		endif




		//Resumo Mensal
		for xCount := 1 to len(aSaldo)
			cBHReg := 'S'
			cLinha := (cBHReg)

			if len(aSaldo[xCount][1]) <= nDescSize
				cEspLinha := nDescSize - len(aSaldo[xCount][1])
				cLinha += aSaldo[xCount][1] + space(cEspLinha)
			endif

			cLinha += cValtoChar(iif(aSaldo[xCount][2] >=0, ' ' + STRZERO(aSaldo[xCount][2]*100,nValorSize),'-' + STRZERO(aSaldo[xCount][2]*(-1)*100,nValorSize))) 		//Débito
			cLinha += cValtoChar(iif(aSaldo[xCount][3] >=0, ' ' + STRZERO(aSaldo[xCount][3]*100,nValorSize),'-' + STRZERO(aSaldo[xCount][3]*(-1)*100,nValorSize))) 		//Crédito
			cLinha += cValtoChar(iif(aSaldo[xCount][4] >=0, ' ' + STRZERO(aSaldo[xCount][4]*100,nValorSize),'-' + STRZERO(aSaldo[xCount][4]*(-1)*100,nValorSize))) 		//Saldo Mes
			cLinha += cValtoChar(iif(aSaldo[xCount][5] >=0, ' ' + STRZERO(aSaldo[xCount][5]*100,nValorSize),'-' + STRZERO(aSaldo[xCount][5]*(-1)*100,nValorSize))) 		//Folha
			cLinha += cEoL
			fWrite(nHdl,cLinha)
		next xCount



		//Saldo Final
		cBHReg := 'T'
		cLinha := (cBHReg)
		cLinha += 'TOTAL' + space(25)  											//Evento
		cLinha += cValtoChar(iif(nSaldoAnt >=0, ' ' + STRZERO(nSaldoAnt*100,nValorSize),'-' + STRZERO(nSaldoAnt*(-1)*100,nValorSize)))				//Saldo Anterior
		cLinha += cValtoChar(iif(nSldMes >=0, ' ' + STRZERO(nSldMes*100,nValorSize),'-' + STRZERO(nSldMes*(-1)*100,nValorSize)))					//Saldo Mes
		cLinha += cValtoChar(iif(nSldFol >=0, ' ' + STRZERO(nSldFol*100,nValorSize),'-' + STRZERO(nSldFol*(-1)*100,nValorSize))) 					//Folha
		cLinha += cValtoChar(iif(nVlBH >=0, ' ' + STRZERO(nVlBH*100,nValorSize),'-' + STRZERO(nVlBH*(-1)*100,nValorSize))) 							//Banco de Horas
		cLinha += cValtoChar(iif(nSldFin >=0, ' ' + STRZERO(nSldFin*100,nValorSize),'-' + STRZERO(nSldFin*(-1)*100,nValorSize)))					//Saldo
		cLinha += cEoL

		fWrite(nHdl,cLinha)
	endif

	restArea(aArea)
return


Static Function Monta_Per( dDataIni , dDataFim , cFil , cMat,dAdmissa )

	Local aPeriodos := {}
	Local dPerIni   := Ctod("//")
	Local dPerFim   := Ctod("//")

	DbSelectArea("ZPO")
	ZPO->( dbSetOrder( 1 ) )
	ZPO->( dbGoTop() )
	While ZPO->( !Eof() )

		dPerIni := ZPO->ZPO_DATAINI
		dPerFim := ZPO->ZPO_DATAFI  

		//-- Filtra Periodos de Apontamento a Serem considerados em funcao do Periodo Solicitado
		If dPerFim < dDataIni .OR. dPerIni > dDataFim                                                      
			ZPO->( dbSkip() )  
			Loop  
		EndIf

		//-- Somente Considera Periodos de Apontamentos com Data Final Superior a Data de Admissao
		If ( dPerFim >= dAdmissa )
			aAdd( aPeriodos , { dPerIni , dPerFim , Max( dPerIni , dDataIni ) , Min( dPerFim , dDataFim ) } )
		Else
			Exit
		EndIf

		ZPO->( dbSkip() )

	End While



Return( aPeriodos )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CarAboTot ³ Autor ³ EQUIPE DE RH          ³ Data ³ 08/08/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os totais do SPC e os abonos                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ POR010IMP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CarAboTot( aTotais , aAbonados , aAbonosPer, lMvAbosEve, lMvSubAbAp ) 

	Local aTotSpc		:= {} //-- 1-SPC->PC_PD/2-SPC->PC_QUANTC/3-SPC->PC_QUANTI/4-SPC->PC_QTABONO
	Local aCodAbono		:= {}
	Local cFilSP9   	:= xFilial( "SP9" , SRA->RA_FILIAL )
	Local cFilSRV		:= xFilial( "SRV" , SRA->RA_FILIAL )
	Local cImpHoras 	:= If(nImpHrs==1,"C",If(nImpHrs==2,"I","*")) //-- Calc/Info/Ambas
	Local cAutoriza 	:= "*" //Ambas
	Local cAliasRes		:= IF( lImpAcum , "SPL" , "SPB" )
	Local cAliasApo		:= IF( lImpAcum , "SPH" , "SPC" )
	Local bAcessaSPC 	:= &("{ || " + ChkRH("PONR010","SPC","2") + "}")
	Local bAcessaSPH 	:= &("{ || " + ChkRH("PONR010","SPH","2") + "}")
	Local bAcessaSPB 	:= &("{ || " + ChkRH("PONR010","SPB","2") + "}")
	Local bAcessaSPL 	:= &("{ || " + ChkRH("PONR010","SPL","2") + "}")
	Local bAcessRes		:= IF( lImpAcum , bAcessaSPH , bAcessaSPC )
	Local bAcessApo		:= IF( lImpAcum , bAcessaSPL , bAcessaSPB )
	Local nColSpc   	:= 0.00
	Local nCtSpc    	:= 0.00
	Local nPass     	:= 0.00
	Local nHorasCal 	:= 0.00
	Local nHorasInf 	:= 0.00
	Local nX        	:= 0.00

	If ( lImpRes )
		//Totaliza Codigos a partir do Resultado	
		fTotalSPB(;
		@aTotSpc		,;
		SRA->RA_FILIAL	,;
		SRA->RA_Mat		,;
		dMarcIni		,;
		dMarcFim		,;
		bAcessRes		,;
		cAliasRes		,;
		cAutoriza		 ;
		)
		//-- Converte as horas para sexagenal quando impressao for a partir do resultado
		If ( lSexagenal )	// Sexagenal
			For nCtSpc := 1 To Len(aTotSpc)
				For nColSpc := 2 To 4
					aTotSpc[nCtSpc,nColSpc]:=fConvHr(aTotSpc[nCtSpc,nColSpc],'H')
				Next nColSpc
			Next nCtSpc
		EndIf
	EndIf

	//Totaliza Codigos a partir do Movimento
	fTotaliza(;
	@aTotSpc,;
	SRA->RA_FILIAL,;
	SRA->RA_MAT,;
	bAcessApo,;
	cAliasApo,;
	cAutoriza,;
	@aCodAbono,;
	aAbonosPer,;
	lMvAbosEve,;
	lMvSubAbAp;
	)
	//-- Converte as horas para Centesimal quando impressao for a partir do apontamento
	If !( lImpRes ) .and. !( lSexagenal ) // Centesimal
		For nCtSpc :=1 To Len(aTotSpc)
			For nColSpc :=2 To 4
				aTotSpc[nCtSpc,nColSpc]:=fConvHr(aTotSpc[nCtSpc,nColSpc],'D')
			Next nColSpc
		Next nCtSpc
	EndIf

	//-- Monta Array com Totais de Horas
	If nImpHrs # 4  //-- Se solicitado para Listar Totais de Horas
		For nPass := 1 To Len(aTotSpc)
			If ( lImpRes ) //Impressao dos Resultados
				//-- Se encontrar o Codigo da Verba ou For um codigo de hora extra valido de acordo com o solicitado  
				If PosSrv( aTotSpc[nPass,1] , cFilSRV , NIL , 01 )
					nHorasCal 	:= aTotSpc[nPass,2] //-- Calculado - Abonado
					nHorasInf 	:= aTotSpc[nPass,3] //-- Informado
					If nHorasCal > 0 .and. cImpHoras $ 'Cú*' .or. nHorasInf > 0 .and. cImpHoras $ 'Iú*'
						cHorCal := If(cImpHoras$'Cú*',Transform(nHorasCal, '@E 999.99'),Space(9)) + Space(1)
						cHorInf := If(cImpHoras$'Iú*',Transform(nHorasInf, '@E 999.99'),Space(9))
						aAdd(aTotais, { aTotSpc[nPass,1], SRV->RV_DESC , cHorCal, cHorInf } )
					EndIf	
				EndIf
			ElseIf PosSP9( aTotSpc[nPass,1] , cFilSP9 , NIL , 01 )
				//-- Impressao a Partir do Movimento
				nHorasCal 	:= aTotSpc[nPass,2] //-- Calculado - Abonado
				nHorasInf 	:= aTotSpc[nPass,3] //-- Informado
				If nHorasCal > 0 .and. cImpHoras $ 'Cú*' .or. nHorasInf > 0 .and. cImpHoras $ 'Iú*'
					cHorCal := If(cImpHoras$'Cú*',Transform(nHorasCal, '@E 999.99'),Space(9)) + Space(1)
					cHorInf := If(cImpHoras$'Iú*',Transform(nHorasInf, '@E 999.99'),Space(9))
					aAdd(aTotais, { aTotSpc[nPass,1] , DescPDPon(aTotSpc[nPass,1], cFilSP9 ) , cHorCal, cHorInf } )
				EndIf  
			EndIf
		Next nPass

		//-- Acrescenta as informacoes referentes aos eventos associados aos motivos de abono
		//-- Condicoes: Se nao For Impressao de Resultados 
		//-- 			e Se For para Imprimir Horas Calculadas ou Ambas
		If !( lImpRes ) .and. (nImpHrs == 1 .or. nImpHrs == 3) 
			For nX := 1 To Len(aCodAbono) 
				// Converte as horas para Centesimal
				If !( lSexagenal ) // Centesimal
					aCodAbono[nX,2]:=fConvHr(aCodAbono[nX,2],'D')
				EndIf
				aAdd(aTotais, { aCodAbono[nX,1] , DescPDPon(aCodAbono[nX,1], cFilSP9) , '  0,00'  , Transform(aCodAbono[nX,2],'@E 999.99') } )
			Next nX
		EndIf
	EndIf

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fTotalSPB ³ Autor ³ EQUIPE DE RH		    ³ Data ³ 05/06/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totaliza eventos a partir do SPB.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fTotalSPB(aTotais,cFil,cMat,dDataIni,dDataFim,bAcessa,cAlias)

	Local cPrefix := ""

	cPrefix		:= SubStr(cAlias,-2)

	If ( cAlias )->( dbSeek( cFil + cMat ) )
		While (cAlias)->( !Eof() .and. cFil+cMat == &(cPrefix+"_FILIAL")+&(cPrefix+"_MAT") )

			If (cAlias)->( &(cPrefix+"_DATA") < dDataIni .or. &(cPrefix+"_DATA") > dDataFim )
				(cAlias)->( dbSkip() )
				Loop
			EndIf

			If (cAlias)->( !Eval(bAcessa) )
				(cAlias)->( dbSkip() )
				Loop
			EndIf

			If ( nPos := aScan(aTotais,{|x| x[1] == (cAlias)->( &(cPrefix+"_PD") ) }) ) > 0
				aTotais[nPos,2] := aTotais[nPos,2] + (cAlias)->( &(cPrefix+"_HORAS") ) 
			Else
				aAdd(aTotais,{(cAlias)->( &(cPrefix+"_PD") ),(cAlias)->( &(cPrefix+"_HORAS") ),0,0 })
			EndIf
			(cAlias)->( dbSkip() )
		End While
	EndIf

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FMontaaIMP³ aUTOR ³ EQUIPE DE RH          ³ dATA ³ 09/04/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o Vetor aImp , utilizado na impressao do espelho     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ POR010IMP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FMontaAimp(aTabCalend, aMarcacoes, aImp,dInicio,dFim, lTerminal, lImpAcum)

	Local aDescAbono := {}
	Local aCodigos	 := {}
	Local cTipAfas   := ""
	Local cDescAfas  := ""
	Local cOcorr     := ""
	Local cOrdem     := ""
	Local cTipDia    := ""
	Local dData      := Ctod("//")
	Local dDtBase    := dFim
	Local lRet       := .T.
	Local lFeriado   := .T.
	Local lTrabaFer  := .F.
	Local lAfasta    := .T.   
	Local nX         := 0
	Local nDia       := 0
	Local nMarc      := 0
	Local nLenMarc	 := Len( aMarcacoes )
	Local nLenDescAb := Len( aDescAbono )
	Local nTab       := 0
	Local nContMarc  := 0
	Local nDias		 := 0 

	//-- Variaveis ja inicializadas.
	aImp := {}

	nDias := ( dDtBase - dInicio )
	For nDia := 0 To nDias

		//-- Reinicializa Variaveis.
		dData      := dInicio + nDia
		aDescAbono := {}
		cOcorr     := ""
		cTipAfas   := ""
		cDescAfas  := ""
		cOcorr	   := ""

		If !lImpMarc	
			//-- Adiciona Nova Data a ser impressa.
			aAdd(aImp,{})
			aAdd(aImp[Len(aImp)], dData)
			aAdd(aImp[Len(aImp)], Space(1))
			nContMarc++
			Loop 
		EndIf	

		//-- o Array aTabcalend ‚ setado para a 1a Entrada do dia em quest„o.
		If ( nTab := aScan(aTabCalend, {|x| x[1] == dData .and. x[4] == '1E' }) ) == 0.00
			Loop
		EndIf

		//-- o Array aMarcacoes ‚ setado para a 1a Marca‡„o do dia em quest„o.
		nMarc := aScan(aMarcacoes, { |x| x[3] == aTabCalend[nTab, 2] })

		//-- Consiste Afastamentos, Demissoes ou Transferencias.
		If ( ( lAfasta := aTabCalend[ nTab , 24 ] ) .or. SRA->( RA_SITFOLH $ 'DúT' .and. dData > RA_DEMISSA ) )
			lAfasta		:= .T.
			cTipAfas	:= IF(!Empty(aTabCalend[ nTab , 25 ]),aTabCalend[ nTab , 25 ],fDemissao(SRA->RA_SITFOLH, SRA->RA_RESCRAI) )
			cDescAfas	:= fDescAfast( cTipAfas, Nil, Nil, SRA->( RA_SITFOLH == 'D' .and. dData > RA_DEMISSA ), aTabCalend[ nTab , 47 ] )
		EndIf

		//Verifica Regra de Apontamento ( Trabalha Feriado ? )
		lTrabaFer := ( PosSPA( aTabCalend[ nTab , 23 ] , cFilSPA , "PA_FERIADO" , 01 ) == "S" )

		//-- Consiste Feriados.
		If ( lFeriado := aTabCalend[ nTab , 19 ] )  .AND. !lTrabaFer
			cOcorr := aTabCalend[ nTab , 22 ]
		EndIf

		//-- Carrega Array aDescAbono com os Abonos ocorridos no Dia
		nLenDescAb := Len(aAbonados)
		For nX := 1 To nLenDescAb
			If aAbonados[nX,1] == dData
				aAdd(aDescAbono, { aAbonados[nX,2] , aAbonados[nX,3] , aAbonados[nX,4] })
			EndIf
		Next nX

		//-- Ordem e Tipo do dia em quest„o.
		cOrdem  := aTabCalend[nTab,2]
		cTipDia := aTabCalend[nTab,6]

		//-- Se a Data da marcacao for Posterior a Admissao
		If dData >= SRA->RA_ADMISSA
			//-- Se Afastado
			If ( lAfasta  .AND. aTabCalend[nTab,10] <> 'E' ) .OR. ( lAfasta  .AND. aTabCalend[nTab,10] == 'E' .AND. ( !lImpExcecao .OR. !aTabCalend[nTab,32] ) )
				cOcorr := cDescAfas 
				//-- Se nao for Afastado
			Else                    

				//-- Se tiver EXCECAO para o Dia  ------------------------------------------------
				If aTabCalend[nTab,10] == 'E'			
					//-- Se excecao trabalhada
					If cTipDia == 'S'  
						//-- Se nao fez Marcacao
						If Empty(nMarc)
							cOcorr := STR0020  // '** Ausente **'	
							//-- Se fez marcacao	 
						Else
							//-- Motivo da Marcacao
							If !Empty(aTabCalend[nTab,11])
								cOcorr := AllTrim(aTabCalend[nTab,11])
							Else
								cOcorr := STR0018  // '** Excecao nao Trabalhada **'
							EndIf
						EndIf	 
						//-- Se excecao outros dias (DSR/Compensado/Nao Trabalhado)
					Else
						//-- Motivo da Marcacao
						If !Empty(aTabCalend[nTab,11])
							cOcorr := AllTrim(aTabCalend[nTab,11])
						Else
							cOcorr := STR0018  // '** Excecao nao Trabalhada **'  
						EndIf
					EndIf	

					//-- Se nao Tiver Excecao  no Dia ---------------------------------------------------
				Else    
					//-- Se feriado 
					If lFeriado 
						//-- Se nao trabalha no Feriado
						If !lTrabaFer 
							cOcorr := If(!Empty(cOcorr),cOcorr,STR0019 ) // '** Feriado **' 
							//-- Se trabalha no Feriado
						Else                  
							//-- Se Dia Trabalhado e Nao fez Marcacao
							If cTipDia == 'S' .and. Empty(nMarc)
								cOcorr := STR0020  // '** Ausente **'
							ElseIf cTipDia == 'D'
								cOcorr := STR0021  // '** D.S.R. **'  
							ElseIf cTipDia == 'C'
								cOcorr := STR0022  // '** Compensado **'
							ElseIf cTipDia == 'N'
								cOcorr := STR0023  // '** Nao Trabalhado **'
							EndIf
						EndIf
					Else                                    
						//-- Se Dia Trabalhado e Nao fez Marcacao
						If cTipDia == 'S' .and. Empty(nMarc)
							cOcorr := STR0020  // '** Ausente **'
						ElseIf cTipDia == 'D'
							cOcorr := STR0021  // '** D.S.R. **'
						ElseIf cTipDia == 'C'
							cOcorr := STR0022  // '** Compensado **'
						ElseIf cTipDia == 'N'
							cOcorr := STR0023  // '** Nao Trabalhado **'
						EndIf

					EndIf	
				EndIf
			EndIf
		EndIf	    

		nLenDescAb := Len(aDescAbono) 

		//-- Adiciona Nova Data a ser impressa.
		aAdd(aImp,{})
		aAdd(aImp[Len(aImp)], aTabCalend[nTab,1])

		//-- Ocorrencia na Data.
		If (lTerminal) 
			aAdd( aImp[Len(aImp)], cOcorr) 
		EndIf	

		//-- Abono na Data.
		If ( nLenDescAb  > 0 )
			If !( lTerminal)
				If cOcorr == STR0020  // '** Ausente **'
					aAdd( aImp[Len(aImp)], cOcorr ) // '** Ausente **'
				Else
					If !empty(cOcorr)
						aAdd( aImp[Len(aImp)],	Space(01)) 
						aAdd( aImp[Len(aImp)], cOcorr )
						aAdd( aImp,{})
						aAdd( aImp[Len(aImp)], aTabCalend[nTab,1])
						aAdd( aImp[Len(aImp)],	Space(01) )
					Else                                   
						aAdd( aImp[Len(aImp)],	Space(01)) 
					EndIf	
				EndIf
			EndIf
			For nX := 1 To nLenDescAb
				If nX == 1
					aAdd( aImp[Len(aImp)], aDescAbono[nX])
				Else
					aAdd(aImp, {})
					aAdd(aImp[Len(aImp)], aTabCalend[nTab,1]		)
					aAdd(aImp[Len(aImp)], Space(01)			 	)
					aAdd(aImp[Len(aImp)], aDescAbono[nX]			)
				EndIf
			Next nX
		Else
			If ( lTerminal ) 
				aAdd( aImp[Len(aImp)], '' )
			Else
				If cOcorr == STR0020  // '** Ausente **'
					aAdd( aImp[Len(aImp)], cOcorr) 
					aAdd( aImp[Len(aImp)], Space(01)) 
				Else
					aAdd( aImp[Len(aImp)], Space(01)) 
					aAdd( aImp[Len(aImp)], cOcorr )
				EndIf	
			EndIf		
		EndIf

		//-- Marca‡oes ocorridas na data.
		If nMarc > 0
			While nMarc <= nLenMarc .and. cOrdem == aMarcacoes[nMarc,3]
				nContMarc ++
				aAdd( aImp[Len(aImp)], StrTran(StrZero(aMarcacoes[nMarc,2],5,2),'.',':') + If(aMarcacoes[nMarc,28]<>"O","*","") ) //Se nao for original, inclui asterisco na frente da marcacao
				nMarc ++
			End While
		EndIf

	Next nDia

	If lImpMarc .and. !lTerminal //Carrega o array aResult para exibicao das HE, faltas e adc. noturno.
		aResult := {}
		fGetApo(@aResult, dInicio, dFim, lImpAcum)
	EndIf

	lRet := If(nContMarc>=1,.T.,.F.)

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGetApo   ³ Autor ³ Leandro Dr.           ³ Data ³ 23.03.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna Apontamentos do funcionario.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ponr010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fGetApo(aResult,dInicio,dFim,lImpAcum)
	Local aArea		:= GetArea()
	Local cAliasQry	:= GetNextAlias()
	Local cWhere	:= ""
	Local cAliasAux := If(lImpAcum,"SPH","SPC")
	Local cPrefixo	:= If(lImpAcum,"PH_","PC_")
	Local cJoinFil	:= ""

	cWhere += "%"
	cWhere += cPrefixo + "FILIAL = '" + SRA->RA_FILIAL + "' AND "
	cWhere += cPrefixo + "MAT = '" + SRA->RA_MAT + "' AND "
	cWhere += cPrefixo + "DATA >= '" + DtoS(dInicio) + "' AND "
	cWhere += cPrefixo + "DATA <= '" + DtoS(dFim) + "' "
	cWhere += "%"

	If lImpAcum
		cJoinFil:= "%" + FWJoinFilial("SPH", "SP9") + "%"

		BeginSql Alias cAliasQry

			SELECT             
			SPH.PH_DATA, SPH.PH_PD, SPH.PH_QUANTC, SPH.PH_QUANTI, SP9.P9_CLASEV, SP9.P9_IDPON
			FROM 
			%Table:SPH% SPH
			INNER JOIN %Table:SP9% SP9
			ON %exp:cJoinFil% AND SP9.%NotDel% AND SPH.PH_PD = SP9.P9_CODIGO		
			WHERE
			%Exp:cWhere% AND SPH.%NotDel%
			ORDER BY SPH.PH_DATA, SPH.PH_PD	

		EndSql 	
	Else
		cJoinFil:= "%" + FWJoinFilial("SPC", "SP9") + "%"

		BeginSql Alias cAliasQry

			SELECT             
			SPC.PC_DATA, SPC.PC_PD, SPC.PC_QUANTC, SPC.PC_QUANTI, SP9.P9_CLASEV, SP9.P9_IDPON
			FROM 
			%Table:SPC% SPC
			INNER JOIN %Table:SP9% SP9
			ON %exp:cJoinFil% AND SP9.%NotDel% AND SPC.PC_PD = SP9.P9_CODIGO			
			WHERE
			%Exp:cWhere%  AND SPC.%NotDel%
			ORDER BY SPC.PC_DATA, SPC.PC_PD	
		EndSql 	
	EndIf

	While !(cAliasQry)->(Eof())
		If (cAliasQry)->P9_CLASEV == "01" //Hora Extra
			(cAliasQry)->(aAdd(aResult,{&(cPrefixo+"DATA"),"1",If(&(cPrefixo+"QUANTI")>0,&(cPrefixo+"QUANTI"),&(cPrefixo+"QUANTC"))}))
		ElseIf (cAliasQry)->P9_CLASEV $ "02*03*04*05" //Faltas/Atrasos/Saida antecipada
			(cAliasQry)->(aAdd(aResult,{&(cPrefixo+"DATA"),"2",If(&(cPrefixo+"QUANTI")>0,&(cPrefixo+"QUANTI"),&(cPrefixo+"QUANTC"))}))
		ElseIf (cAliasQry)->P9_IDPON $ "003N*004A*027N*028A" //Adicional Noturno
			(cAliasQry)->(aAdd(aResult,{&(cPrefixo+"DATA"),"3",If(&(cPrefixo+"QUANTI")>0,&(cPrefixo+"QUANTI"),&(cPrefixo+"QUANTC"))}))
		EndIf	
		(cAliasQry)->(DbSkip())
	EndDo

	(cAliasQry)->(DbCloseArea())

	RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CarExtAut³ Autor ³ Mauricio MR           ³ Data ³ 24/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna Relacao de Horas Extras por Filial/Turno           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodExtras --> String que Contem ou Contera os Codigos     ³±±
±±³          ³ cTnoCad    --> Turno conforme o Dia                        ³±±
±±³          ³ cAutoriza  --> "*" Horas Autorizadas/Nao Autorizadas       ³±± 
±±³          ³                "A" Horas Autorizadas                       ³±± 
±±³          ³                "N" Horas Nao Autorizadas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PONM010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CarExtAut( cCodExtras , cTnoCad , cAutoriza , lRemonta )

	Local aTabExtra		:= {}
	Local cFilSP4		:= fFilFunc("SP4")
	Local cTno			:= ""
	Local lFound		:= .F.
	Local lRet			:= .T.
	Local nX			:= 0
	Local naTabExtra	:= 0    
	Local ncTurno	    := 0.00

	Static aExtrasTno

	If ( PCount() == 0.00 )

		aExtrasTno	:= NIL              

	Else

		DEFAULT aExtrasTno	:= {} 

		//-- Procura Tabela (Filial + Turno corrente)
		If ( lFound	:= ( SP4->( dbSeek( cFilSP4 + cTnoCad , .F. ) ) ) )
			cTno		:=	cTnoCad
			lFound	:=	.T.
		Else      
			//-- Procura Tabela (Filial)    
			cTno	:= Space(Len(SP4->P4_TURNO))
			lFound	:= SP4->( dbSeek(  cFilSP4 + cTno , .F.) )
		EndIf    

		//-- Se Existe Tabela de HE
		If ( lFound )
			//-- Verifica se a Tabela de HE para o Turno ainda nao foi carregada
			If (lRemonta) .OR. (ncTurno:=aScan(aExtrasTno,{|aTurno| aTurno[1]  == cFilSP4 .and. aTurno[2] == cTno} )) == 0.00
				//-- Se nao Encontrou Carrega Tabela para Filial e Turno especificos
				GetTabExtra( @aTabExtra , cFilSP4 , cTno , .F. , .F. )     
				//-- Posiciona no inicio da Tabela de HE da Filial Solicitada
				If !Empty(aTabExtra)
					naTabExtra:=	Len(aTabExtra)
					//-- Corre C¢digos de Hora Extra da Filial
					For nX:=1 To naTabExtra
						//-- Se Ambos os Tipos de Eventos ou Autorizados
						If cAutoriza == '*' .or. (cAutoriza == 'A' .and. !Empty(aTabExtra[nX,4]))
							cCodExtras += aTabExtra[nX,4]+'A' //-- Cod Autorizado                
						EndIf
						//-- Se Ambos os Tipos de Eventos ou Nao Autorizados					
						If cAutoriza == '*' .or. (cAutoriza == 'N' .and. !Empty(aTabExtra[nX,5]))
							cCodExtras += aTabExtra[nX,5]+'N' //-- Cod Nao Autorizado                
						EndIf
					Next nX
				EndIf	  
				//-- Cria Nova Relacao de Codigos Extras para o Turno Lido
				aAdd(aExtrasTno,{cFilSP4,cTno,cCodExtras})
			Else
				//-- Recupera Tabela Anteriormente Lida
				cCodExtras:=aExtrasTno[ncTurno,3] 
			EndIf                    

		EndIf	

	EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CarId    ³ Autor ³ Mauricio MR           ³ Data ³ 24/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna Relacao de Eventos da Filial						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFil       --> Codigo da Filial desejada					  ³±±
±±³          ³ aId    	  --> Array com a Relacao	                      ³±±
±±³          ³ cAutoriza  --> "*" Horas Autorizadas/Nao Autorizadas       ³±± 
±±³          ³                "A" Horas Autorizadas                       ³±± 
±±³          ³                "N" Horas Nao Autorizadas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PONM010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Static Function CarId( cFil , aId , cAutoriza )

	Local nPos	:= 0.00

	//-- Preenche o Array aCodAut com os Eventos (Menos DSR Mes Ant.)
	SP9->( dbSeek( cFil , .T. ) )
	While SP9->( !Eof() .and. cFil == P9_FILIAL )
		If ( ( Right(SP9->P9_IDPON,1) == cAutoriza ) .or. ( cAutoriza == "*" ) )
			aAdd( aId , Array( 04 ) )
			nPos := Len( aId )
			aId[ nPos , 01 ] := SP9->P9_CODIGO	//-- Codigo do Evento 
			aId[ nPos , 02 ] := SP9->P9_IDPON 	//-- Identificador do Ponto 
			aId[ nPos , 03 ] := SP9->P9_CODFOL	//-- Codigo do da Verba Folha
			aId[ nPos , 04 ] := SP9->P9_BHORAS	//-- Evento para B.Horas
		EndIf
		SP9->( dbSkip() )
	EndDo

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fTotaliza ³ Autor ³ Mauricio MR           ³ Data ³ 27/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totalizar as Verbas do SPC (Apontamentos) /SPH (Acumulado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fTotaliza(	aTotais		,;
	cFil		,;
	cMat		,;
	bAcessa 	,;
	cAlias		,;
	cAutoriza	,;
	aCodAbono	,;
	aAbonosPer	,;
	lMvAbosEve	,;
	lMvSubAbAp 	 ;
	)

	Local aJustifica	:= {}
	Local cCodigo		:= ""
	Local cPrefix		:= SubStr(cAlias,-2)
	Local cTno			:= ""
	Local cCodExtras	:= ""
	Local cEvento		:= ""
	Local cPD			:= ""
	Local cPDI			:= ""
	Local cCC			:= ""
	Local cTPMARCA		:= ""
	Local lExtra		:= .T.
	Local lAbHoras		:= .T.
	Local nQuaSpc		:= 0.00
	Local nX			:= 0.00 
	Local nEfetAbono	:= 0.00
	Local nQUANTC		:= 0.00
	Local nQuanti		:= 0.00
	Local nQTABONO		:= 0.00
	Local cAliasSP6		:= "SP6"
	Local lRemonta		:= .F.
	Local lContinua		:= .F.

	If ( cAlias )->(dbSeek( cFil + cMat ) )
		While (cAlias)->( !Eof() .and. cFil+cMat == &(cPrefix+"_FILIAL")+&(cPrefix+"_MAT") )

			dData	:= (cAlias)->(&(cPrefix+"_DATA"))  	//-- Data do Apontamento
			cPD		:= (cAlias)->(&(cPrefix+"_PD"))    	//-- Codigo do Evento
			cPDI	:= (cAlias)->(&(cPrefix+"_PDI"))     	//-- Codigo do Evento Informado
			nQUANTC	:= (cAlias)->(&(cPrefix+"_QUANTC"))  	//-- Quantidade Calculada pelo Apontamento
			nQuanti	:= (cAlias)->(&(cPrefix+"_QUANTI"))  	//-- Quantidade Informada
			nQTABONO:= (cAlias)->(&(cPrefix+"_QTABONO")) 	//-- Quantidade Abonada
			cTPMARCA:= (cAlias)->(&(cPrefix+"_TPMARCA")) 	//-- Tipo da Marcacao
			cCC		:= (cAlias)->(&(cPrefix+"_CC")) 		//-- Centro de Custos

			If (cAlias)->( !Eval(bAcessa) )
				(cAlias)->( dbSkip() )
				Loop
			EndIf

			If dData < dMarcIni .or. dDATA > dMarcFim 
				(cAlias)->( dbSkip() )
				Loop
			EndIf

			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Obtem TODOS os ABONOS do Evento							   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			//-- Trata a Qtde de Abonos
			aJustifica 	:= {} //-- Reinicializa aJustifica
			nEfetAbono	:=	0.00
			If nQuanti == 0 .and. fAbonos( dData , cPD , NIL , @aJustifica , cTPMARCA , cCC , aAbonosPer ) > 0

				//-- Corre Todos os Abonos
				For nX := 1 To Len(aJustifica)

					/*
					ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					³ Cria Array Analitico de Abonos com horas Convertidas.		   ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					//-- Obtem a Quantidade de Horas Abonadas
					nQuaSpc := aJustifica[nX,2] //_QtAbono

					//-- Converte as horas Abonadas para Centesimal
					If !( lSexagenal ) // Centesimal
						nQuaSpc:= fConvHr(nQuaSpc,'D')
					EndIf

					//-- Cria Novo Elemento no array ANALITICO de Abonos 
					aAdd( aAbonados, {} )
					aAdd( aAbonados[Len(aAbonados)], dData )
					aAdd( aAbonados[Len(aAbonados)], DescAbono(aJustifica[nX,1],'C' , NIL , SRA->RA_FILIAL) )

					aAdd( aAbonados[Len(aAbonados)], StrTran(StrZero(nQuaSpc,5,2),'.',':') )
					aAdd( aAbonados[Len(aAbonados)], DescTpMarca(aBoxSPC,cTPMARCA))

					If !( lImpres )
						/*
						ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						³ Trata das Informacoes sobre o Evento Associado ao Motivo corrente ³
						ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
						//-- Obtem Evento Associado
						cEvento := PosSP6( aJustifica[nX,1] , SRA->RA_FILIAL , "P6_EVENTO" , 01 )
						If ( lAbHoras := ( PosSP6( aJustifica[nX,1] , SRA->RA_FILIAL , "P6_ABHORAS" , 01 ) $ " S" ) )
							//-- Se o motivo abona Horas
							If ( lAbHoras )
								If !Empty( cEvento )
									If ( nPos := aScan( aCodAbono, { |x| x[1] == cEvento } ) ) > 0
										aCodAbono[nPos,2] := __TimeSum(aCodAbono[nPos,2], aJustifica[nX,2] ) //_QtAbono
									Else
										aAdd(aCodAbono, {cEvento,  aJustifica[nX,2] }) // Codigo do Evento e Qtde Abonada
									EndIf
								Else 
									/*
									ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									³ A T E N C A O: Neste Ponto deveriamos tratar o paramentro MV_ABOSEVE  ³
									³                no entanto, como ja havia a deducao abaixo e caso al-  ³
									³                guem migra-se da versao 609 com o cadastro de motivo   ³
									³                de abonos abonando horas mas sem o codigo, deixariamos ³
									³                de tratar como antes e o cliente argumentaria alteracao³
									³                de conceito.											³
									ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
									//-- Se o motivo  nao possui abono associado
									//-- Calcula o total de horas a abonar efetivamente
									nEfetAbono:= __TimeSum(nEfetAbono, aJustifica[nX,2] ) //_QtAbono
								EndIf
							EndIf
						Else	
							/*
							ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							³Se Motivo de Abono Nao Abona Horas e o Codigo do Evento Relaci³
							³onado ao Abono nao Estiver Vazio, Eh como se fosse uma  altera³
							³racao do Codigo de Evento. Ou seja, Vai para os Totais      as³
							³Horas do Abono que serao subtraidas das Horas Calculadas (  Po³
							³deriamos Chamar esta operacao de "Informados via Abono" ).	   ³
							³Para que esse processo seja feito o Parametro MV_SUBABAP  deve³
							³ra ter o Conteudo igual a "S"								   ³
							ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
							If ( ( lMvSubAbAp ) .and. !Empty( cEvento ) )
								//-- Se o motivo  nao possui abono associado
								//-- Calcula o total de horas a abonar efetivamente 
								If ( nPos := aScan( aCodAbono, { |x| x[1] == cEvento } ) ) > 0
									aCodAbono[nPos,2] := __TimeSum(aCodAbono[nPos,2], aJustifica[nX,2] ) //_QtAbono
								Else
									aAdd(aCodAbono, {cEvento,  aJustifica[nX,2] }) // Codigo do Evento e Qtde Abonada
								EndIf
								//-- O total de horas acumulado em nEfetAbono sera deduzido do 
								//-- total de horas apontadas.
								nEfetAbono:= __TimeSum(nEfetAbono, aJustifica[nX,2] ) //_QtAbono
							EndIf
						EndIf
					EndIf	
				Next nX 
			EndIf

			If !( lImpres )
				//-- Obtem o Codigo do Evento  (Informado ou Calculado)
				cCodigo:= If(!Empty(cPDI), cPDI, cPD )

				//-- Obtem a posicao no Calendario para a Data

				If ( nPos 	:= aScan(aTabCalend, {|x| x[1] ==dDATA .and. x[4] == '1E' }) ) > 0 
					//-- Obtem o Turno vigente na Data
					cTno	:=	aTabCalend[nPos,14]  
					//-- Carrega ou recupera os codigos correspondentes a horas extras na Data
					cCodExtras	:= ''
					lRemonta	:= .F.
					If ( cAutoriza $ "A|N" .AND. !Empty(ALLTRIM(cPdi) ) ) 
						lRemonta	:= .T.
					EndIf	
					CarExtAut( @cCodExtras , cTno , cAutoriza , lRemonta )
					lExtra:=.F.
					If cCodigo$cCodExtras 
						lExtra:=.T.
					EndIf   
				EndIf      

				//-- Se o Evento for Alguma HE Solicitada (Autorizada ou Nao Autorizada) 
				//-- Ou  Valido Qquer Evento (Autorizado e Nao Autorizado)
				//-- OU  Evento possui um identificador correspondente a Evento Autorizado ou Nao Autorizado.
				//-- Ou  Evento e' referente a banco de horas 
				lContinua	:= .F.	
				If ( cAutoriza == "A" )
					If ( lExtra )
						lContinua	:= .T.
					EndIf	
				Else
					If ( lExtra .or. cAutoriza == '*' .or. (aScan(aId,{|aEvento| ( aEvento[1] == cCodigo .and. Right(aEvento[2],1) == cAutoriza ) .Or. ( aEvento[1] == cCodigo .And. cAutoriza == 'A' .And. Empty(aEvento[2]) .And. aEvento[4] == "S" ) }  ) > 0.00))
						lContinua	:= .T.
					EndIf
				EndIf

				If ( lContinua )

					//-- Procura em aTotais pelo acumulado do Evento Lido
					If ( nPos := aScan(aTotais,{|x| x[1] = cCodigo  }) ) > 0    
						//-- Subtrai do evento a qtde de horas que efetivamente abona horas conforme motivo de abono
						aTotais[nPos,2] := __TimeSum(aTotais[nPos,2],If(nQuanti>0, 0, __TimeSub(nQUANTC,nEfetAbono)))
						aTotais[nPos,3] := __TimeSum(aTotais[nPos,3],nQuanti)
						aTotais[nPos,4] := __TimeSum(aTotais[nPos,4],nQTABONO)

					Else 
						//-- Adiciona Evento em Acumulados
						//-- Subtrai do evento a qtde de horas que efetivamente abona horas conforme motivo de abono
						aAdd(aTotais,{cCodigo,If(nQuanti > 0, 0, __TimeSub(nQUANTC,nEfetAbono)), nQuanti,nQTABONO,lExtra })
					EndIf
				EndIf
			EndIf
			(cAlias)->( dbSkip() )
		End While
	EndIf

Return( NIL )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadX3Box ³ Autor ³ Mauricio MR           ³ Data ³ 10.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array da ComboBox                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo - Nome do Campo                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function LoadX3Box(cCampo)

	Local aRet:={},nCont,nIgual
	Local cCbox,cString
	Local aSvArea := SX3->(GetArea())

	SX3->(DbSetOrder(2))
	SX3->(DbSeek(cCampo))

	cCbox := SX3->(X3Cbox())
	//-- Opcao 1   |Opcao 2 |Opcao 3|Opcao 4
	//-- 01=Amarelo;02=Preto;03=Azul;04=Vermelho  
	//   | À->nIgual        À->nCont
	//   À->cString: 01=Amarelo
	//aRet:={{01,Amarelo},{02.Preto},...}

	While !Empty(cCbox) 
		nCont:=AT(";",cCbox) 
		nIgual:=AT("=",cCbox)
		cString:=AllTrim(SubStr(cCbox,1,nCont-1)) //Opcao
		IF nCont == 0
			aAdd(aRet,{SubStr(cString,1,nigual-1),SubStr(cString,nigual+1)})
			Exit
		Else
			aAdd(aRet,{SubStr(cString,1,nigual-1),SubStr(cString,nigual+1)})
		Endif 
		cCbox:=SubStr(cCbox,nCont+1)
	Enddo

	RestArea(aSvArea)

Return( aRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DescTPMarc³ Autor ³ Mauricio MR           ³ Data ³ 10.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna Descricao do Tipo da Marcacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aBox     - Array Contendo as Opcoes do Combox Ja Carregadas³±±
±±³          ³ cTpMarca - Tipo da Marcacao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ponr010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function DescTpMarca(aBox,cTpMarca)

	Local aTpMarca:={},cRet:='',nTpMarca:=0
	//-- SE Existirem Opcoes Realiza a Busca da Marcacao
	If Len(aBox)>0
		nTpmarca:=aScan(aBox,{|xtp| xTp[1] == cTpMarca})
		cRet:=If(nTpMarca>0,aBox[nTpmarca,2],"")
	EndIf

Return( cRet )
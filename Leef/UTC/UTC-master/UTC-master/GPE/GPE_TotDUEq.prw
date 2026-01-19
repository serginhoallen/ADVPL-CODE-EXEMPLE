#include "rwmake.ch"
#include "Protheus.Ch"
#INCLUDE "TOPCONN.CH"




Static function fValidRH()



	/***************************************************************
	DIVERGENCIAS QUANTIDADE DE DEPENDETES
	SELECT RA_MAT,SUBSTRING(RA_DEPIR,2,1) AS DEP_IR
	, SUBSTRING(RA_DEPSF,2,1)  AS DEP_SALFAM
	,(
	SELECT COUNT(*)
	FROM SRB010
	WHERE RB_MAT = RA_MAT
	AND RB_FILIAL = RA_FILIAL AND (RB_TIPIR<>4 OR RB_TIPSF<>3)
	) AS
	FROM SRA010  WHERE RA_SITFOLH IN ('','A')
	AND
	SUBSTRING(RA_DEPIR,2,1)<>
	(
	SELECT COUNT(*)
	FROM SRB010
	WHERE RB_MAT = RA_MAT
	AND RB_FILIAL = RA_FILIAL  AND (RB_TIPIR<>4 OR RB_TIPSF<>3)
	)

	AND RA_MAT<='90000'

	***************************************************************/
	LOCAL aAreaAnt := GETAREA()
	Local nCont:=0

	Local nRA_DEPIR:="0"
	//Local nRA_DEPSF:=Iff(EMPTY(SRA->RA_DEPSF,0,VAL(SRA->RA_DEPSF)))

	If EMPTY(SRA->RA_DEPIR)
		nRA_DEPIR:="0"
	Else
		nRA_DEPIR:=cValToChar(VAL(SRA->RA_DEPIR))
	EndIf
	If EMPTY(SRA->RA_DEPSF)
		nRA_DEPSF:="0"
	Else
		nRA_DEPSF:= cValToChar(VAL(SRA->RA_DEPSF))
	EndIf

	dbSelectArea("SRB")
	SRB->(DBSetOrder(1))//RB_FILIAL+RB_MAT+RB_COD
	If 	SRB->(dbSeek(XFILIAL("SRB") + SRA->RA_MAT,.T. ))
		While !SRB->(Eof()) .AND.XFILIAL("SRB") == SRA->RA_FILIAL .AND. SRB->RB_MAT==SRA->RA_MAT
			If   SRB->RB_TIPIR<> "4"  .OR. SRB->RB_TIPSF<>"3"
				If !EMPTY(SRB->RB_TIPSF) .OR. !EMPTY(SRB->RB_TIPIR)
					nCont++
				EndIf
			EndIf
			SRB->(DbSkip())
		EndDo
	EndIf
	If nRA_DEPIR<>cValToChar(nCont) .OR. nRA_DEPSF<>cValToChar(nCont)
		MSGALERT( "Existe divergências nas configurações de depoentes  da matricula " +  SRA->RA_MAT + " na tabela SRB e as configurações RA_DEPIR (DEPENDETES IR) e RA_DEPSF (DEPENDETES SAL. FAMILIA)", "ATENÇÃO" )
	EndIf

	RESTAREA(aAreaAnt)

Return


User Function _CalcDu()

	_totref:= 0
	_nRefeic:=GETMV("MV_REFEIC")
	_nRefDia:=GETMV("MV_REFDIA")

	//If SRA->RA_VR_TNH == "S" .AND. !SRA->RA_SITFOLH$("A*D")
	If SRA->RA_VR_TNH == "S" .AND. SRA->RA_SITFOLH <> "D"

		//	If left(dtos(sra->ra_admissa),6) == left(dtos(ddatabase),6)
		//	_totdias:=QtdDUteis(sra->ra_admissa,ddatabase)
		//_totref:=(_totdias * _nRefDia)
		//Else
		//		_totref:=_nRefeic


		If SRA->RA_CATFUNC = "M"
			_dDiasTrab:=_c001:=fBuscaPD("001","H")
			_totref:=((_nRefeic/30)* (_dDiasTrab))

		Elseif SRA->RA_CATFUNC = "H"
			_n009 := fBuscaPD("009","H")
			_n014 := fBuscaPD("014","H")
			_dDiasTrab:=((_n009+_n014) / 7.333)
			_totref:=((_nRefeic/day(lastday(ddatabase)))*(_dDiastrab))
		Endif
		//Endif

		If SRA->RA_SITFOLH == "D"
			_totref:=0
		Endif

	Endif

	FGeraVerba("543",_totref,0.00,CSEMANA, ,"V","A")

Return _totref

Static function QtdDUteis(_dData1,_dData2)
	Local _dData, _nUteis
	_nUteis := 0
	for _ddata := _dData1 to _dData2
		If DataValida(_dData) == _dData
			++_nUteis
		EndIf
	Next
Return(_nUteis)


// PROCURA TURNO PARA LANCAMENTO DE ATESTADOS
// criada funcao para facilitar a digitacao dos atestados, ja que o ususario nao tem acesso ao turno do
// funcionario no momento da digitacao do atestado e por causa disso digitava horarios aleatorios causando
// distorções no ponto

User Function _Iniatest()

	//msgalert(M->TNY_NUMFIC)
	//msgalert(M->TM0_NUMFIC)

	_nHorine:=0
	_cMat:= POSICIONE("TM0",1,xFilial("TM0")+ M->TNY_NUMFIC,"TM0_MAT")
	_xFilial:=POSICIONE("TM0",1,xFilial("TM0")+ M->TNY_NUMFIC,"TM0_FILFUN")
	_cNome := POSICIONE("SRA",1,_xFilial+_cMat,"RA_NOME")
	_cTurno:=POSICIONE("SRA",1,_xFilial+_cMat,"RA_TNOTRAB")
	//MSGALERT(_cMat)
	//msgalert(_xFilial)
	//msgalert(_cNome)
	//msgalert(_cTurno)
	_nEntra1:=POSICIONE("SPJ",1,xFilial("SPJ")+_cTurno+"01"+"3","PJ_ENTRA1")
	_nSaida1:=POSICIONE("SPJ",1,xFilial("SPJ")+_cTurno+"01"+"3","PJ_SAIDA1")
	_nEntra2:=POSICIONE("SPJ",1,xFilial("SPJ")+_cTurno+"01"+"3","PJ_ENTRA2")
	_nSaida2:=POSICIONE("SPJ",1,xFilial("SPJ")+_cTurno+"01"+"3","PJ_SAIDA2")

	MSGALERT("Horario do Funcionario " + _cNome + Chr(13)+ Chr(10) + transform(_nEntra1,'@R 99.99') + " as " + transform(_nSaida1,'@R 99.99') + " das " + transform(_nEntra2,'@R 99.99') + " as " + transform(_nSaida2,'@R 99.99'))

Return .t.

User Function _Finatest()

	_nHorFin:=0
	_cMat:=M->M0_MAT
	_cTurno:=POSICIONE("SRA",1,xFilial("SRA")+_cMat,"RA_TNOTRAB")
	_nHorFin:=POSICIONE("SPJ",1,xFilial("SPJ")+_cTurno,"PJ_SAIDA2")

Return ALLTRIM(sTR(_nHorFin))

//--calculo assistencial venancio aires - sindicato 43 todos os funcionarios

User Function _CalcAss()


	// chamdo
	_ntotass:= 0
	_nAssist:= GETMV("TN_ASSIST")  //PARAMETRO CONFIGURADOR

	If SRA->RA_SINDICA $ "43|26|08" .and. SRA->RA_ASSIST == "1"   // incluido sindicato 08 (assis e Edson)

		//	_ntotass:=((19.20/last_day(ddatabase))*diastrab)
		_n009 := fBuscaPD("009","H")
		_n014 := fBuscaPD("014","H")
		_n012 := fBuscaPD("012","H")


		_V009 := fBuscaPD("009","V")
		_V014 := fBuscaPD("014","V")
		_V001 := fBuscaPD("001","V")
		_V012 := fBuscaPD("012","V")


		If SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0103" .AND. SRA->RA_SINDICA=='43'
			_ntotass:=((_nAssist/30)*diastrab)
		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0103".AND. SRA->RA_SINDICA=='43'
			_dDiasTrab:=((_n009+_n014) / sra->ra_hrsdia)
			_ntotass:=((_nAssist/day(lastday(ddatabase)))*_dDiastrab)

		ElseIf SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0107" .AND. SRA->RA_SINDICA=='43'
			_ntotass:=((_nAssist/30)*diastrab)
		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0107".AND. SRA->RA_SINDICA=='43'
			_dDiasTrab:=((_n009+_n014) / sra->ra_hrsdia)
			_ntotass:=((_nAssist/day(lastday(ddatabase)))*_dDiastrab)

		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0101".AND. SRA->RA_SINDICA=='26'
			_ntotass:=(_V014+_V009+_V012)*_nAssist/100

		ElseIf SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0101".AND. SRA->RA_SINDICA=='26'
			_ntotass:=(_V001+_V012)*_nAssist/100

		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0108".AND. SRA->RA_SINDICA=='26'
			_ntotass:=(_V014+_V009+_V012)*_nAssist/100

		ElseIf SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0108".AND. SRA->RA_SINDICA=='26'
			_ntotass:=(_V001+_V012)*_nAssist/100


		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0109".AND. SRA->RA_SINDICA=='26'
			_ntotass:=(_V014+_V009)*_nAssist/100

		ElseIf SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0109".AND. SRA->RA_SINDICA=='26'
			_ntotass:=_V001*_nAssist/100
// Incluido Por Assis e Edson da LEef em 300322 - 1753
		ElseIf SRA->RA_CATFUNC == "H" .AND.FwCodFil() == "0109".AND. SRA->RA_SINDICA=='08'
			//_ntotass:=(_V014+_V009)*_nAssist/100  // retirado por assis em 310322 1019
			// Chumabdo parametro pela Bruna Bru er Assi como avalisata o edson que mandou ,  dela  010422 1123
			_ntotass:=_nAssist 
			/*
			_dDiasTrab:=((_n009+_n014) / sra->ra_hrsdia)
			_ntotass:=((_nAssist/day(lastday(ddatabase)))*_dDiastrab)	
			If _ntotass < _nAssist
			   _ntotass:=_nAssist //igual
     		Endif		
			*/
		ElseIf SRA->RA_CATFUNC == "M" .AND.FwCodFil() == "0109".AND. SRA->RA_SINDICA=='08'
			_ntotass:=((_nAssist/30)*diastrab)
//			_ntotass:=_V001*_nAssist/100   // retirado por assis em 310322
// ate aqui 

		Endif

		If SRA->RA_SITFOLH =="D"
			_ntotass:=0
		Endif

		If SRA->RA_SITFOLH =="A" //afastado no mes ou retorno não proporcionaliza
			_sQuery := ""
			_sQuery += "SELECT *"
			_sQuery += " FROM "+RETSQLName("SR8")+" SR8 "
			_sQuery += " WHERE D_E_L_E_T_ <> '*'"
			_sQuery += " AND R8_MAT = '" + SRA->RA_MAT + "'"
			_sQuery += " AND (R8_DATAFIM BETWEEN '" + DTOS(FIRSTDAY(DDATABASE)) + "' AND '" + DTOS(LASTDAY(DDATABASE))+ "'"
			_sQuery += " OR R8_DATAINI BETWEEN '" + DTOS(FIRSTDAY(DDATABASE)) + "' AND '" + DTOS(LASTDAY(DDATABASE))+ "')"
			tcquery _sQuery new alias _TRB1

			_trb1 -> (dbgoTop ())

//			If !eof()
//				_ntotass:=0
//				_ntotass:=_nAssist
//			ELse
			If eof()
				_ntotass:=0
			Endif

			_trb1 -> (dbclosearea ())

		Endif

		If SRA->RA_SITFOLH == "F"
			_ntotass:=_nAssist //Ferias não proporcionaliza
		Endif


		FGeraVerba("440",_ntotass,0.00,CSEMANA, ,"V","A")
	Endif
	//0fValidRH()
Return _ntotass


// Vale transporte
User Function _CalValtran()

	Local _nTransp:=0
	Local _nValTrans:=0
	Local nDiasTrab:=0
	If SRA->RA_VT_TNH == "S"


		// chamado  1059
		_n001:=fBuscaPD("001")
		_n009:=fBuscaPD("009")
		_n014:=fBuscaPD("014")

		nSal:=(_n001+_n009+_n014)
		_nTransp:= GETMV("MV_GPE003")
		/*If SRA->RA_FILIAL == "0101"
		_nTransp:= GETMV("MV_GPE003")

		Else
		_nTransp:= GETMV("MV_GPE003")

		Endif  */


		///// CALCULO MESNALISTA
		_c001:=fBuscaPD("001","H")
		// Regra

		//_c001:=_c001-7

		IF  SRA->RA_CATFUNC=="M" .AND. (nSal*6/100) >=_nTransp
			_nValTrans:= _nTransp/ 30 * _c001
		ElseIf SRA->RA_CATFUNC=="M" .AND. (nSal*6/100) < _nTransp
			_nValTrans:=(nSal*6/100)/30 * _c001
		EndIf

		_nH009:=fBuscaPD("009","H")
		_nH014:=fBuscaPD("014","H")
		nDiasTrab:=(_nH009+_nH014)/7.33

		//nDiasTrab:=nDiasTrab-8

		IF  SRA->RA_CATFUNC=="H" .AND. nSal*6/100 >=_nTransp
			_nValTrans:=_nTransp/ day(lastday(ddatabase)) * nDiasTrab
			If _nValTrans >_nTransp
				_nValTrans:=_nTransp
			EndIf

		ElseIf SRA->RA_CATFUNC=="H" .AND. nSal*6/100 <_nTransp
			_nValTrans:=(nSal*6/100)/day(lastday(ddatabase))* nDiasTrab
		EndIf



		FGeraVerba("544",_nValTrans,0.00,CSEMANA, ,"V","A")
	Endif
Return _nValTrans

//refeicao rescisao

User Function _DemCalcDu()
	_totref:= 0
	_nRefeic:=GETMV("MV_REFEIC")
	_nRefDia:=GETMV("MV_REFDIA")
	_totref:= 0

	If SRA->RA_VR_TNH == "S"

		diastrab:= DateDiffDay( FirstDate (ddatabase) , M->RG_DTAVISO )+1

		If M->RG_PROCES ="00001"

			_totref:=((_nRefeic/30)*diastrab)

		ElseIF M->RG_PROCES ="00005"

			_n009 := fBuscaPD("009","H")
			_n014 := fBuscaPD("014","H")

			_dDiasTrab:=((_n009+_n014) / 7.333)

			_dDiasTrab:=diastrab

			_totref:=((_nRefeic/day(lastday(ddatabase)))*_dDiasTrab)

		Endif


	Endif

	FGeraVerba("543",_totref,0.00,CSEMANA, ,"V","A")

Return _totref


// Vale transporte RESCISAO
User Function _ResVT()

	_nValTrans:=0

	If SRA->RA_VT_TNH == "S"

		_n018:=fBuscaPD("018")

		If SRA->RA_FILIAL == "0101"
			_nValTrans:=IIF((_n018 * .06) > GETMV("MV_GPE003"),GETMV("MV_GPE003"),(_n018* .06))
		Else
			_nValTrans:=IIF((_n018 * .06) >GETMV("MV_GPE003"),GETMV("MV_GPE003"),(_n018* .06))
		Endif

		FGeraVerba("544",_nValTrans,0.00,CSEMANA, ,"V","A")

	Endif

Return _nValTrans

User Function _calc13()

	n13Sal :=  ( (  Salario / 12 )  * nAvos ) * nPercentua
	n13Sal := ( n13Sal  - nAntec13)
	nDif13Sal :=  ( (  Salario / 12 * nAvos  ) + nMedia ) * nPercentua
	nDif13Sal := ( nDif13Sal  - nAntec13)

	FGeraVerba(aCodfol[22,1], n13Sal, nAvos/2, CSemana)

Return n13sal


User Function _fCaixa()


	_cAlias:=Alias()

	cString :="SRA"
	cDesc1  :="Este programa tem como objetivo Imprimir Fluxo de Caixa "
	cDesc2  :=" "
	cDesc3  :=""
	tamanho :="M"
	aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
	aLinha  :={ }
	nLastKey:=0
	cPerg:= padr("_RELFLX",len(SX1->X1_GRUPO)," ")
	titulo  :="Fluxo de Caixa"
	wnrel   :="_RELFLU"
	nTipo   :=0
	nLin    :=0
	nTamNf  :=32
	_nVal1:=0
	_nVal2:=0
	_nVal3:=0
	_nVal4:=0
	_nVal5:=0
	_nVal6:=0
	_nVal7:=0
	_nVal8:=0

	ValidPerg()
	Pergunte(cPerg,.t.)      // Pergunta no SX1

	/*
	_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha

	_clin:="Relacao Divergencia Planilha Salarial"+";"+_Fim
	_cLin+="Nome;Data Base;Venct Exp;Funcao;Sal Cadastro;Sal Tabela;;;;Faixa1;Faixa2;Faixa3;Faixa4"+";"+_Fim
	cArq   := "C:\temp\arquivo.csv"
	nHdl   := fCreate(cArq)
	fWrite(nHdl,_cLin,Len(_cLin))
	_cLin:= " "
	*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Defini‡„o dos cabe‡alhos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	_NomeFar:=" "

	titulo := "F L U X O   D E    C A I X A "
	cabec1 := ""
	cabec2 := "                                                                                                                                                                       |----------    VALORES     --------|"                                                "
	*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
	*****                1         2         3         4         5         6         7         8         9         10        11        12        13
	*****      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

	If nLastKey == 27
		Return
	Endif

	SetDefault(aReturn,cString)
	If nLastKey == 27
		Return
	Endif

	RptStatus ({|| Rpt3Detail()})// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    RptStatus ({|| Execute(RptDetail)})
Return

Static Function Rpt3Detail()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa  regua de impressao                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(LastRec())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTipo := IIF(aReturn[4]==1,15,18)
	li    := 80
	m_pag := 1
	_nValor:=0

	SetPrc(0,0)

	Set Device To Print

	_dAdmissa:=dtos(firstday(mv_par06))
	_dDia10:=firstday(mv_par06)+10

	//admitidos de 01 a 10 somente horista

	_sQuery := "SELECT RA_FILIAL,count(RA_MAT) AS TOTFUN FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0101'"
	_sQuerY += " AND RA_PROCES = '00005'"
	_sQuery += " AND RA_ADMISSA BETWEEN '" + _dAdmissa + "'AND'" + dtos(_dDia10) + "'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_Adto0101 := _TRB1->TOTFUN * 410

	_trb1 -> (dbclosearea ())

	/////

	//admitidos de 01 a 10 somente horista

	_sQuery := "SELECT RA_FILIAL,count(RA_MAT) AS TOTFUN FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0103'"
	_sQuerY += " AND RA_PROCES = '00005'"
	_sQuery += " AND RA_ADMISSA BETWEEN '" + _dAdmissa + "'AND'" + dtos(_dDia10) + "'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_Adto0103 := _TRB1->TOTFUN * 410

	_trb1 -> (dbclosearea ())

	//QTE DE FUNCIONARIOS ADMITIDOS NO MES

	//QTE DE FUNCIONARIOS ADMITIDOS NO MES

	_sQuery := "SELECT RA_FILIAL,SUM(RA_SALARIO / 30 * CONVERT(INT,SUBSTRING(RA_ADMISSA,7,2))) AS TOTFUN FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0101'"
	_sQuery += " AND RA_ADMISSA > '" + _dAdmissa +"'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nSalxhrs := _TRB1->TOTFUN

	_trb1 -> (dbclosearea ())

	//--------------------------------
	_sQuery := "SELECT RA_FILIAL,COUNT(RA_MAT) AS TOTFUN FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0101'"
	_sQuery += " AND RA_ADMISSA > '" + _dAdmissa +"'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nTot0101 := _TRB1->TOTFUN

	_trb1 -> (dbclosearea ())

	_sQuery := "SELECT RA_FILIAL,COUNT(RA_MAT) AS TOTFUN FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0103'"
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"
	_sQuery += " AND D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_MAT < '900000'
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nTot0103 := _TRB1->TOTFUN

	_trb1 -> (dbclosearea ())

	// query geracao fluxo de caixa
	// ADMITIDOS NO MES mensalistas- SALARIO
	_sQuery := "SELECT RA_PROCES,SUM(RA_SALARIO) AS SALMES FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_PROCES = '00001'"
	_sQuery += " AND RA_ADMISSA > '" + _dAdmissa +"'"
	_sQuery += " GROUP BY RA_PROCES"

	tcquery _sQuery new alias _TRB1

	_nAdmMen := _TRB1->SALMES

	_trb1 -> (dbclosearea ())

	// ADMITIDOS NO MES Horistas - SALARIO

	_sQuery := "SELECT SUM(RA_SALARIO* RA_HRSDIA * (CONVERT(INT,SUBSTRING(('" + dtos(ddatabase) + "'),7,2))-CONVERT(INT,SUBSTRING((RA_ADMISSA),7,2))+1) ) AS SALMES FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0103'
	_sQuery += " AND RA_ADMISSA >= '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nAdmH0103 := _TRB1->SALMES

	_trb1 -> (dbclosearea ())


	// ADMITIDOS NO MES Horistas - SALARIO // AJUSRADO DIA 18/04 PARA NOVA REGRA
	_nUltdia:=day(ultimodia(ddatabase))
	_sQuery := "SELECT SUM(RA_SALARIO* RA_HRSDIA * (CONVERT(INT,SUBSTRING(('" + dtos(ddatabase) + "'),7,2))-CONVERT(INT,SUBSTRING((RA_ADMISSA),7,2))+1) ) AS SALMES FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_ADMISSA >= '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nAdmH0101 := _TRB1->SALMES

	_trb1 -> (dbclosearea ())


	//----------------------------------------------------------------------
	//empregados efetivos processo 000001

	/*
	_sQuery := "SELECT SUM(RD_VALOR) AS EMPEFE FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RD_PROCES = '00001'
	_sQuery += " AND RD_MAT = RA_MAT
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD
	_sQuery += " AND RD_PD IN( '006','001','040','260')
	//_sQuery += " GROUP BY RA_FILIAL, RA_NOME
	//_sQuery += " ORDER BY RA_FILIAL, RA_NOME
	*/

	_sQuery := "SELECT SUM(RA_SALARIO) AS EMPEFE FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00001'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nEmpEfe := _TRB1->EMPEFE

	_trb1 -> (dbclosearea ())

	//-----------------------------------------------------

	_sQuery := "SELECT RA_FILIAL,SUM(RD_VALOR) AS PROLABORE FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	//_sQuery += " AND RD_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_sQuery += " AND RD_PROCES = '00003'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '003'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nProLabore := _TRB1->PROLABORE

	_trb1 -> (dbclosearea ())

	//-------------------------------------------------------

	/*
	_sQuery := "SELECT SUM(RD_VALOR) AS EMP0103 FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RD_PROCES = '00005'
	_sQuery += " AND RD_FILIAL = '0103'"
	_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	_sQuery += " AND RD_MAT = RA_MAT
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD
	_sQuery += " AND RD_PD IN( '006','009','040','260','014')
	*/
	_sQuery := "SELECT SUM(((RA_SALARIO* RA_HRSDIA) * 30)) AS EMP0103 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0103'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nEmp0103 := _TRB1->EMP0103

	_trb1 -> (dbclosearea ())


	_sQuery := "SELECT SUM(((RA_SALARIO* RA_HRSDIA) * 30)) AS EMP0101 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nEmp0101 := _TRB1->EMP0101

	_trb1 -> (dbclosearea ())

	//unimed -------------------------------------------------------

	_sQuery := "SELECT RD_DATARQ,SUM(RD_VALOR) AS EMP0101 FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	//_sQuery +=  "AND RD_FILIAL = '0101'"
	//_sQuery +=  "AND RD_PROCES = '00005'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('550','551')"
	_sQuery += " GROUP BY RD_DATARQ"

	tcquery _sQuery new alias _TRB1

	_nUNimed := _TRB1->EMP0101

	_trb1 -> (dbclosearea ())


	//--------------------------------------------------------------------------

	_SalNom:= (_nEmpEfe + _nProLabore + _nEmp0103 + _nEmp0101 + _nAdmMen)

	//----------------------------------------------------------------------------

	//-------------------------------------------------------

	_sQuery := "SELECT SUM(RD_VALOR) AS ADTQUI FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	//_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	_sQuery += " AND RD_PROCES = '00005'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '525'"
	//_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nAdtQui := _TRB1->ADTQUI

	_trb1 -> (dbclosearea ())

	//--------------------------------------------------------

	_nNomSaf:= _SalNom - _nadtqui -_Adto0103 -_Adto0101

	//---------------------------------------------------------

	_sQuery := "SELECT RA_FILIAL,RA_PROCES,SUM(RD_VALOR) AS VALPLR FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	//_sQuery += " AND RD_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	//_sQuery += " AND RD_PROCES BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '047'"
	_sQuery += " GROUP BY RA_FILIAL,RA_PROCES"

	tcquery _sQuery new alias _TRB1

	_nValPlr := _TRB1->VALPLR

	_trb1 -> (dbclosearea ())

	//------------------------------------------------------------

	/*
	_sQuery := "SELECT SUM(RD_VALOR) AS ADT0101 FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	//_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	//_sQuery += "AND RD_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	//_sQuery += "AND RD_PROCES BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_sQuery += " AND RD_FILIAL = '0101'"
	_sQuery += " AND RD_PROCES = '00005'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '525'"
	//_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1
	*/

	_sQuery := "SELECT RA_FILIAL,count(RA_MAT) AS ADT0101 FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0101'"
	_sQuerY += " AND RA_PROCES = '00005'"
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa + "'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nAdt0101 := _TRB1->ADT0101 * 410

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	//------------------------------------------------------------

	/*
	_sQuery := "SELECT SUM(RD_VALOR) AS ADT0103 FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	//_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')" //ALTERADO DIA 10/10 - FERNANDO
	//_sQuery += " AND RD_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	//_sQuery += " AND RD_PROCES BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_sQuery += " AND RD_FILIAL = '0103'"
	_sQuery += " AND RD_PROCES = '00005'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '525'"
	//_sQuery += " GROUP BY RA_FILIAL"
	*/

	_sQuery := "SELECT RA_FILIAL,count(RA_MAT) AS ADT0103 FROM "+RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuerY += " AND RA_FILIAL = '0103'"
	_sQuerY += " AND RA_PROCES = '00005'"
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa + "'"
	_sQuery += " GROUP BY RA_FILIAL"

	tcquery _sQuery new alias _TRB1

	_nAdt0103 := _TRB1->ADT0103 * 410

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	//INSS EMPRESA
	//Permanentes 0101

	_sQuery := "SELECT SUM(RA_SALARIO) AS INSSPER01 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00001'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nINPer01:=_TRB1->INSSPER01 * .3057

	_trb1 -> (dbclosearea ())

	//Safristas 0101
	_sQuery := "SELECT SUM(((RA_SALARIO* RA_HRSDIA) * 30)) AS INSSSAF01 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nINSaf01:=_TRB1->INSSSAF01 * .3057

	_trb1 -> (dbclosearea ())


	//Permanentes 0103
	_sQuery := "SELECT SUM(RA_SALARIO) AS INSSPER03 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00001'
	_sQuery += " AND RA_FILIAL = '0103'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nINSPer03:=_TRB1->INSSPER03 *.288

	_trb1 -> (dbclosearea ())

	//Safristas 0103
	_sQuery := "SELECT SUM(((RA_SALARIO* RA_HRSDIA) * 30)) AS INSSSAF03 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_FILIAL = '0103'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nINSAF03:=_TRB1->INSSSAF03 * .288


	_trb1 -> (dbclosearea ())


	//Pro labore 0101
	_sQuery := "SELECT SUM(RA_SALARIO) AS PRO01 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00003'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nPro01:=_TRB1->PRO01 * .20

	_trb1 -> (dbclosearea ())


	//Pro labore 0103
	_sQuery := "SELECT SUM(RA_SALARIO) AS PRO03 FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00003'
	_sQuery += " AND RA_FILIAL = '0103'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nPro03:=_TRB1->PRO03 * .20

	_trb1 -> (dbclosearea ())

	//_nINSSPer01+_nINSSSaf01+_nINSSSPer03+_nINSSSAF03+_nPro01+_nPro03
	//----------------------------------------------------------



	_sQuery := "SELECT RA_PROCES,SUM(RD_VALOR) AS INSSPER FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	//_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	_sQuery += " AND RD_PROCES = '00001'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('919','920','922')"
	_sQuery += " GROUP BY RA_PROCES"

	tcquery _sQuery new alias _TRB1

	_nInssPer := _TRB1->INSSPER

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	_sQuery := "SELECT RA_PROCES,SUM(RD_VALOR) AS INSSPRO FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND RD_PROCES = '00003'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('919','920','922')"
	_sQuery += " GROUP BY RA_PROCES"

	tcquery _sQuery new alias _TRB1

	_nInssPro := _TRB1->INSSPRO

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	//----------------------------------------------------------------------------

	_sQuery := "SELECT RA_PROCES,SUM(RD_VALOR) AS INSSSAF FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	_sQuery += " AND RA_PROCES = '00005'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('919','920','922')"
	_sQuery += " GROUP BY RA_PROCES"

	tcquery _sQuery new alias _TRB1

	_nInssSaf := _TRB1->INSSSAF

	msgalert(_nInssSaf)

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	_sQuery := "SELECT RD_PD,SUM(RD_VALOR) AS INSSFUN FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	//_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND (RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = '" + MV_PAR05 + "')"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('401','403')"
	_sQuery += " GROUP BY RD_PD"

	tcquery _sQuery new alias _TRB1

	_nInssFun := _TRB1->INSSFUN

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	_sQuery := "SELECT RD_PD,SUM(RD_VALOR) AS IRRF FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD IN ('410','412')"
	_sQuery += " GROUP BY RD_PD"

	tcquery _sQuery new alias _TRB1

	_nIrrf := _TRB1->IRRF

	_trb1 -> (dbclosearea ())

	// F G T S----------------------------------------------------------------------------

	_sQuery := "SELECT SUM(RA_SALARIO) AS FGTSEFE FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00001'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nFGTSEFE:=_TRB1->FGTSEFE * .08

	_trb1 -> (dbclosearea ())

	//Safristas 0101
	_sQuery := "SELECT SUM(((RA_SALARIO* RA_HRSDIA) * 30)) AS FGTSSAF FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_nFGTSSAF:=_TRB1->FGTSSAF * .08

	_trb1 -> (dbclosearea ())

	_sQuery := "SELECT RD_PD,SUM(RD_VALOR) AS FGTS FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '702'"
	_sQuery += " GROUP BY RD_PD"

	tcquery _sQuery new alias _TRB1

	_nFgts := _TRB1->FGTS

	_trb1 -> (dbclosearea ())

	//----------------------------------------------------------------------------

	/*
	_sQuery := "SELECT RD_PD,SUM(RD_VALOR) AS ASSIST FROM "+RETSQLName("SRA")+" SRA, " + RETSQLName("SRD")+" SRD, " + RETSQLName("SRV")+" SRV"
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRD.D_E_L_E_T_ <> '*'"
	_sQuery += " AND SRV.D_E_L_E_T_ <> '*'"
	_sQuery += " AND RA_SITFOLH <> 'D'"
	_sQuery += " AND RD_MAT = RA_MAT"
	_sQuery += " AND RD_DATARQ = '" + MV_PAR05 +"'"
	_sQuery += " AND RV_COD = RD_PD"
	_sQuery += " AND RD_PD = '440'"
	_sQuery += " GROUP BY RD_PD"
	*/

	_sQuery := "SELECT SUM(RA_SALARIO) AS LASSIST FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_PROCES = '00001'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_LAssis:= _TRB1->LASSIST

	_trb1 -> (dbclosearea ())

	_sQuery := "SELECT SUM(RA_SALARIO*RA_HRSMES) AS BASSIST FROM " + RETSQLName("SRA")+" SRA "
	_sQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND RA_SITFOLH <> 'D'
	_sQuery += " AND RA_FILIAL = '0101'
	_sQuery += " AND RA_PROCES = '00005'
	_sQuery += " AND RA_ADMISSA < '" + _dAdmissa +"'"

	tcquery _sQuery new alias _TRB1

	_BAssis:= _TRB1->BASSIST

	_trb1 -> (dbclosearea ())

	_nAssist := _LAssis + _BAssis


	If li > 58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	@li, 01 PSAY "Empregados Efetivos"
	@li, 80 PSAY _nEmpEfe Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Pro - Labore"
	@li, 80 PSAY _nProLabore Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Frete 268"
	li := li + 1
	@li, 01 PSAY "Empregados Temporais (Safristas) VA"
	@li, 80 PSAY _nEmp0103 +_nAdmH0103 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Empregados Temporais (Safristas) SCS"
	@li, 80 PSAY _nEmp0101 + _nAdmH0101  Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "1 - Salario Nominal - Total"
	@li, 80 PSAY _nEmpEfe + _nProLabore + _nEmp0103 + _nAdmH0103 + _nEmp0101 + _nAdmH0101 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "2 - Adiantamento Safrista"
	@li, 80 PSAY _nAdt0103 + _Adto0103 + _nadt0101 + _adto0101 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "3 - Salario Nominal - Adiantamento Safristas"
	@li, 80 PSAY (_nEmpEfe + _nProLabore + _nEmp0103 + _nAdmH0103 + _nEmp0101 + _nAdmH0101)-(_nAdt0103 + _Adto0103 + _nadt0101 + _adto0101) Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "LIQUIDO FOLHA"
	li := li + 1

	_ninssFun:=((_nEmpEfe + _nProLabore + _nEmp0103 + _nAdmH0103 + _nEmp0101 + _nAdmH0101)*.08) //CALCULO O INSS PELO TOTAL DO SALARIO VEZES 8%

	@li, 01 PSAY " "
	@li, 80 PSAY ((_nEmpEfe + _nProLabore + _nEmp0103 + _nAdmH0103 + _nEmp0101 + _nAdmH0101)-(_nAdt0103 + _Adto0103 + _nadt0101 + _adto0101+_ninssFun + _nIrrf + (_nAssist * .007) + (_nTot0103 * 21) +_nUNimed)) Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "P.P.R."
	//if substr(mv_par05,5,2)$("03*11")
	//@li, 80 PSAY _nValPlr Picture "@R 999,999,999.99"
	//endif
	li := li + 1
	@li, 01 PSAY "ADIANTAMENTO SAFRISTA"
	li := li + 1
	@li, 01 PSAY "(Descontar Valor Salario) Pagamento dia 15"
	li := li + 1
	@li, 01 PSAY "Adiantamento Salario VA"
	@li, 80 PSAY _nadt0103+_Adto0103 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Adiantamento Salario SCS"
	@li, 80 PSAY _nadt0101+_Adto0101 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "INSS + RAT + TERC. (28.8%)"
	//@li, 80 PSAY (_nINSSPer+_nINSSPro+_nINSSSaf)+((_nAdmH0103 + _nAdmH0101 +_nAdmMen)*.288)   Picture "@R 999,999,999.99"
	@li, 80 PSAY  _nINPer01+_nINSaf01+_nINSPer03+_nINSAF03+_nPro01+_nPro03+_nINSSFun Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Pagto dia 20  mes subsequente"
	li := li + 1
	@li, 01 PSAY "Empregados Fixos (Permanentes)"
	@li, 80 PSAY _nINPer01+_nINSPer03 Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Pro-Labore (-Rat e Terceiros)"
	@li, 80 PSAY _nINSSPro Picture "@R 999,999,999.99"
	li := li + 1
	@li, 01 PSAY "Empregados Temporais (Safristas)"
	@li, 80 PSAY _nINSaf01+_nINSaf03  Picture "@R 999,999,999.99"
	li := li + 2
	@li, 01 PSAY "Desconto Empregado na Folha de Pagamento"
	//@li, 80 PSAY _nINSSFun Picture "@R 999,999,999.99"
	@li, 80 PSAY ((_nEmpEfe + _nProLabore + _nEmp0103 + _nAdmH0103 + _nEmp0101 + _nAdmH0101)*.08) Picture "@R 999,999,999.99"
	li := li + 2
	@li, 01 PSAY "IRRF Desconto Empregado"
	li := li + 1
	@li, 01 PSAY "Pgto dia 20 Mes Subsequente"
	@li, 80 PSAY _nIrrf Picture "@R 999,999,999.99"
	li := li + 2
	@li, 01 PSAY "FGTS(8%)"
	li := li + 1
	@li, 01 PSAY "Pgto dia 07 Mes Subsequente"
	@li, 80 PSAY _nFGTSEFE + _nFGTSSAF Picture "@R 999,999,999.99"
	li := li + 2
	@li, 01 PSAY "CONTRIBUICAO ASSISTENCIA e Sindical (marco) desconto empregado na Folha de Pagamento"
	li := li + 1
	@li, 01 PSAY "Pagamento dia 05 (VA) e 10 (SCS) mes subsequente"
	@li, 80 PSAY (_nAssist * .007) + (_nTot0103 * 21)  Picture "@R 999,999,999.99"
	li:=li + 1
	@li, 01 PSAY "Unimed/Uniodonto"
	@li, 80 PSAY _nUNimed Picture "@R 999,999,999.99"
	li:=li + 1
	Set Device To Screen

	If aReturn[5]==1
		Set Printer TO
		dbcommitAll()
		ourspool(wnrel)
	Endif

	MS_FLUSH()

	DbselectArea(_cAlias)

Return()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()

	local aRegs  := {}
	local i      := 0
	local j      := 0


	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",04,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"03","Processo De        ?","","","mv_ch3","C",05,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04","Processo Ate       ?","","","mv_ch4","C",05,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05","Referencia AAAAMM  ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06","Referencia Admiss  ?","","","mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	//DbSelectArea(cAlias)
Return

User Function _AjusTM0()

	_sQuery := "SELECT TM0_NUMFIC, TM0_FILFUN, TM0_MAT, TM0_NOMFIC, TM0_RG, RA_MAT,RA_FILIAL, RA_NOME,RA_RG  FROM TM0010 TM0, SRA010 SRA"
	_sQuery += " WHERE TM0.D_E_L_E_T_ <> '*'
	_sQuery += " AND SRA.D_E_L_E_T_ <> '*'
	_sQuery += " AND TM0_MAT = ' '
	_sQuery += " AND TM0_RG = RA_RG
	_sQuery += " AND TM0_RG <> ' '

	tcquery _sQuery new alias _TRB1

	_trb1 -> (dbgoTop ())

	Do While !eof()

		_cFilial:=_TRB1->RA_FILIAL
		_cMat   :=_TRB1->RA_MAT

		DbSelectArea("TM0")
		DbSetOrder(6)
		DbSeek(xFilial("TM0")+_trb1->ra_rg)

		If Found()
			Reclock("TM0",.F.)
			TM0->TM0_FILFUN:=_cFilial
			TM0->TM0_MAT   :=_cMat
			MSUNLOCK()
		Else
			msgalert("não foi encontrado registro no TM0 para a funcionario(a) " + _trb1->ra_nome)
		Endif

		DbSelectArea("_TRB1")
		DbSkip()
	EndDo

	msgalert ("Processo Finalizado")

Return

User Function _Busca035()

	_n516:=0

	//RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC

	_sQuery := ""
	_sQuery += "SELECT RD_FILIAL,RD_MAT,SUM(RD_VALOR)VALOR"
	_sQuery += " FROM "+RETSQLName("SRD")+" SRD "
	_sQuery += " WHERE D_E_L_E_T_ <> '*'"
	_sQuery += " AND RD_MAT = '" + SRA->RA_MAT + "'"
	_sQuery += " AND RD_PD IN ('035','036','037','042','160','162')
	_sQuery += " AND RD_ROTEIR = '131'
	_sQuery += " AND RD_DATARQ IN ('201706','201711')"
	_sQuery += " GROUP BY RD_FILIAL,RD_MAT"


	tcquery _sQuery new alias _TRB1

	_n516:=_trb1->VALOR

	_trb1 -> (dbclosearea ())

	fGeraVerba("516",_n516,,,,,,,,,.T.)

Return _n516


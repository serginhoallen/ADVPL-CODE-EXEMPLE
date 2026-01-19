#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RGPER012  ¦ Autor ¦ Joao Elso          ¦ Data ¦ 2020/01/11 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio de Saldo de Banco de Horas Periodo Aberto		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function RGPER012
	Local aArea := getArea()
	Local oReport

	Private cPerg := "RGPER012"

	Private cFilialDe
	Private cFilialAte
	Private cCCustoDe
	Private cCCustoAte
	Private cMatDe
	Private cMatAte
	Private cNomeDe
	Private cNomeAte
	Private cSit
	Private cPerDe
	Private cPerAte
	Private nOrdem

	Private aPeriodos

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValidPerg()


	Pergunte(cPerg,.F.)

	oReport := TReport():New("RGPER012","Movimentações Banco de Horas","RGPER012",{|oReport| fDefReport(oReport)},"Relatorio com as movimentações do Banco de Horas dos Colaboradores")
	oReport:PrintDialog()

	restArea(aArea)
return 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fDefReport  ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2019/12/03 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Define a estrutura do relatorio							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

Static Function fDefReport(oReport)

	local xCount := 1

	cFilialDe	:= MV_PAR01
	cFilialAte	:= MV_PAR02
	cCCustoDe	:= MV_PAR03
	cCCustoAte	:= MV_PAR04
	cMatDe		:= MV_PAR05
	cMatAte		:= MV_PAR06
	cSit		:= MV_PAR07
	cPerDe		:= MV_PAR08
	cPerAte		:= MV_PAR09
	nOrdem 		:= MV_PAR10
	nForHora 	:= MV_PAR11

	aPeriodos := Monta_Per( cPerDe , cPerAte)

	for xCount := 1 to len(aPeriodos)
		DtIni := aPeriodos[xCount][1]
		DtFim := aPeriodos[xCount][2]

		oSection1 := TRSection():New(oReport,"Periodo: "+DtoC(DtIni)+" ate "+DtoC(DtFim))

		TRCell():New(oSection1,"ZPO_DATAINI",,"Inicio Periodo")
		TRCell():New(oSection1,"ZPO_DATAFI",,"Fim Periodo")

		oSection2 := TRSection():New(oReport,"Funcionarios")

		TRCell():New(oSection2,"RA_FILIAL","XSRA","FILIAL")
		TRCell():New(oSection2,"RA_MAT","XSRA","MATRICULA")
		TRCell():New(oSection2,"RA_NOME","XSRA","NOME")
		TRCell():New(oSection2,"RA_ADMISSA","XSRA","ADMISSAO")
		TRCell():New(oSection2,"RA_CC","XSRA","C. CUSTO")
		TRCell():New(oSection2,"RJ_DESC","XSRA","FUNCAO")

		//Anterior
		TRCell():New(oSection2,"SALDOANT","XZZD","SALDO ANTERIOR")
		//TRCell():New(oSection2,"ZZD_ANT100","XZZD","SALDO ANTERIOR_BH 100%")
		//TRCell():New(oSection2,"ZZD_ANTDES","XZZD","SALDO ANTERIOR_BH NEGATIVO")

		//Saldo Mes
		TRCell():New(oSection2,"ZZD_MS050","XZZD","SALDO 50%")
		TRCell():New(oSection2,"ZZD_MS100","XZZD","SALDO 100%")
		TRCell():New(oSection2,"ZZD_MDES","XZZD","SALDO ATRASO")
		//Resultado
		//TRCell():New(oSection2,"ZZD_RBH050","XZZD","BH_BANCO_50%")
		//TRCell():New(oSection2,"ZZD_RF050","XZZD","BH_FOLHA_50%")

		//TRCell():New(oSection2,"ZZD_RBH100","XZZD","BH_BANCO_100%")
		//TRCell():New(oSection2,"ZZD_RF100","XZZD","BH_FOLHA_100%")

		//TRCell():New(oSection2,"ZZD_RDES","XZZD","RESULTADO DESCONTO")

		//Saldos Final
		//TRCell():New(oSection2,"ZZD_FS050","XZZD","SALDO 50%")
		//TRCell():New(oSection2,"ZZD_FS100","XZZD","SALDO 100%")
		//TRCell():New(oSection2,"ZZD_FDES","XZZD","SALDO ATRASO")

		//Saldo "Atual"
		TRCell():New(oSection2,"SALDOATU","XZZD","SALDO ATUAL")

		oSection1:SetPageBreak(.T.)

		fPrintSection(oReport,oSection1,oSection2,DtIni,DtFim)
	next xCount

Return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPrintSection  ¦ Autor ¦ Joao Elso     ¦ Data ¦ 2019/12/03 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Imprime as secoes do relatorio   							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fPrintSection(oReport,oSection1,oSection2,DtIni,DtFim)

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local cSituacao := ""
	local gwZZDPer := AnoMes(MonthSum(DtIni,1))
	local nX := 1

	cFilialDe	:= MV_PAR01
	cFilialAte	:= MV_PAR02
	cCCustoDe	:= MV_PAR03
	cCCustoAte	:= MV_PAR04
	cMatDe		:= MV_PAR05
	cMatAte		:= MV_PAR06
	cSit		:= MV_PAR07
	cPerDe		:= MV_PAR08
	cPerAte		:= MV_PAR09
	nOrdem 		:= MV_PAR10
	nForHora 	:= MV_PAR11

	For nX:=1 to Len(cSit)
		If Subs(cSit,nX,1) <> "*"
			cSituacao += "'"+Subs(cSit,nX,1)+"'"
			If ( nX+1 ) <= Len(cSit)
				cSituacao += "," 
			EndIf
		EndIf
	Next nX

	If !Empty(cSituacao) .and. Subs(cSituacao,Len(cSituacao),1) == ","
		cSituacao := Subs(cSituacao,1,Len(cSituacao)-1)
	EndIf 


	cQuery := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_ADMISSA,SRA.RA_CC,SRJ.RJ_DESC" + cEoL
	cQuery += "FROM " +RetSQLName("SRA")+ " SRA" + cEoL
	cQuery += "INNER JOIN "+RetSQLName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_ = SRA.D_E_L_E_T_"+cEoL
	cQuery += "WHERE SRA.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND '"+cFilialAte+"'" + cEoL
	cQuery += "AND SRA.RA_CC BETWEEN '"+cCCustoDe+"' AND '"+cCCustoAte+"'" + cEoL
	cQuery += "AND SRA.RA_MAT BETWEEN '"+cMatDe+"' AND '"+cMatAte+"'" + cEoL
	cQuery += "AND SRA.RA_ACUMBH = 'S'"+ cEol
	cQuery += "AND SRA.RA_SITFOLH IN ( " + cSituacao + ") " + cEol

	//Matricula
	if nOrdem == 1
		cQuery += "ORDER BY SRA.RA_FILIAL,SRA.RA_MAT"+ cEoL
		//Nome
	elseif nOrdem == 2
		cQuery += "ORDER BY SRA.RA_FILIAL,SRA.RA_NOME"+ cEoL
		//Centro de Custo
	elseif	nOrdem == 3
		cQuery += "ORDER BY SRA.RA_FILIAL,SRA.RA_CC"+ cEoL
	endif


	MemoWrite("C:\temp\RGPER011A.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSRA") > 0                       
		XSRA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSRA" 

	oSection1:Init()
	oSection1:Cell("ZPO_DATAINI"):SetValue(DtoC(DtIni))
	oSection1:Cell("ZPO_DATAFI"):SetValue(DtoC(DtFim))
	oSection1:Printline()

	oSection2:Init()

	while XSRA->(!Eof())

		gdFilial := XSRA->RA_FILIAL
		gdMat := XSRA->RA_MAT
		gdNome := XSRA->RA_NOME
		gdAdmissa:= StoD(XSRA->RA_ADMISSA)
		gdCC:= XSRA->RA_CC
		gdFunc := XSRA->RJ_DESC

		gwOp := 3
		
		aRet1 := U_fCarSld(gwFilial,gwMat,gwAdmi,dPerIni,dPerFim,gwZZDPer,gwOp)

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
		*/

		//valores quadro analitico
		if !Empty(aRet1)
			aSaldo50 := aRet1[1]
			aSaldo100 := aRet1[2]
			aDes := aRet1[3]
			aAnt := aRet1[4]

			gdAnt050 := aAnt[2]
			gdAnt100 := aAnt[3]
			gdAntDes := aAnt[4]

			SaldoAnt := __TimeSum(gdAnt050,gdAnt100)
			//Desconto anterior
			if  gdAntDes <> 0
				SaldoAnt := __TimeSub(SaldoAnt,gdAntDes)
			endif

			gdMS050 := aSaldo50[2]
			gdMS100 := aSaldo100[2]
			gdMSDes := aDes[2]

		
			//Saldo Anterio + Saldo Mes 050
			SaldoAtu := __TimeSum(SaldoAnt,gdMS050)
			//Saldo Anterio + Saldo Mes 050 + Saldo Mes100 
			SaldoAtu := __TimeSum(SaldoAtu,gdMS100) 
			
			//Desconto
			if gdMSDes <> 0
				SaldoAtu := __TimeSub(SaldoAtu,(-1)*gdMSDes)
			endif


			//Centesimal
			if nForHora == 2
				SaldoAnt := fConvHr(SaldoAnt,'D')

				gdMS050 := fConvHr(gdMS050,'D')
				gdMS100 := fConvHr(gdMS100,'D')
				gdMSDes := fConvHr(gdMSDes,'D')

				SaldoAtu := fConvHr(SaldoAtu,'D')
			endif 
		else
			return
		endif
		
		oSection2:Cell("RA_FILIAL"):SetValue(gdFilial)
		oSection2:Cell("RA_MAT"):SetValue(gdMat)
		oSection2:Cell("RA_NOME"):SetValue(gdNome)
		oSection2:Cell("RA_ADMISSA"):SetValue(DtoC(gdAdmissa))
		oSection2:Cell("RA_CC"):SetValue(gdCC)
		oSection2:Cell("RJ_DESC"):SetValue(gdFunc)

		//Anterior
		oSection2:Cell("SALDOANT"):SetValue(SaldoAnt)
		//oSection2:Cell("ZZD_ANT050"):SetValue(gdAnt050)
		//oSection2:Cell("ZZD_ANT100"):SetValue(gdAnt100)
		//oSection2:Cell("ZZD_ANTDES"):SetValue(gdAntDes)
		//Mes
		oSection2:Cell("ZZD_MS050"):SetValue(gdMS050)
		oSection2:Cell("ZZD_MS100"):SetValue(gdMS100)
		oSection2:Cell("ZZD_MDES"):SetValue(gdMSDes)
		//Resultado
		//oSection2:Cell("ZZD_RBH050"):SetValue(gdRBH050)
		//oSection2:Cell("ZZD_RF050"):SetValue(gdRF050)
		//oSection2:Cell("ZZD_RBH100"):SetValue(gdRBH100)
		//oSection2:Cell("ZZD_RF100"):SetValue(gdRF100)
		//oSection2:Cell("ZZD_RDES"):SetValue(gdRDES)
		//Final
		//oSection2:Cell("ZZD_FS050"):SetValue(gdFS050)
		//oSection2:Cell("ZZD_FS100"):SetValue(gdFS100)
		//oSection2:Cell("ZZD_FDES"):SetValue(gdFDES)
		oSection2:Cell("SALDOATU"):SetValue(SaldoAtu)

		oSection2:Printline()


		XSRA->(DbSkip())
	enddo
	oSection2:Finish()
	oReport:ThinLine()

	oSection1:Finish()
return 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ValidPerg  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2020/01/11 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Validar as perguntas na tabela SX1						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Filial De           ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","YM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Filial Ate          ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","YM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"03","C.Custo De          ?","."     ,"."       ,"mv_CH3","C",09,0,0,"G","","CTT","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"04","C.Custo Ate         ?","."     ,"."       ,"mv_CH4","C",09,0,0,"G","","CTT","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"05","Matricula De        ?","."     ,"."       ,"mv_CH5","C",06,0,0,"G","","SRA","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"06","Matricula Ate       ?","."     ,"."       ,"mv_CH6","C",06,0,0,"G","","SRA","","","MV_PAR06","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"07","Situação	           ?","."     ,"."       ,"mv_CH7","C",05,0,0,"G","fSituacao","","","","MV_PAR07","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"08","Periodo Inicial     ?","."     ,"."       ,"mv_CH8","D",08,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"09","Periodo Final       ?","."     ,"."       ,"mv_CH9","D",08,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"10","Ordem Impressao     ?","."     ,"."       ,"mv_CHA","N",01,0,0,"C","","","","","MV_PAR10","Matricula","","","","Nome","","","Centro de Custo","","","","","","","","")
	u_xPutSx1(     cPerg,"11","Horas em            ?","."     ,"."       ,"mv_CHB","N",01,0,0,"C","","","","","MV_PAR11","Sexagesimal","","","","Centesimal","","","","","","","","","","","")
	dbSelectArea(_sAlias)

Return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ Monta_Per  ¦ Autor ¦ Joao Elso 		  ¦ Data ¦ 2019/12/03 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para montar os periodos em um array 				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

Static Function Monta_Per( dDataIni , dDataFim)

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

		aAdd( aPeriodos , { dPerIni , dPerFim  } )

		ZPO->( dbSkip() )

	End While

Return( aPeriodos )
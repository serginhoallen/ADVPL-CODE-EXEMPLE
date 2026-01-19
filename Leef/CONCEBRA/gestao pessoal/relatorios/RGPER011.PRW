#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RGPER011  ¦ Autor ¦ Joao Elso          ¦ Data ¦ 2019/12/03 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio de Saldo de Banco de Horas						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function RGPER011()
	Local aArea := getArea()
	Local oReport

	Private cPerg := "RGPER011"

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

	oReport := TReport():New("RGPER011","Movimentações Banco de Horas","RGPER011",{|oReport| fDefReport(oReport)},"Relatorio com as movimentações do Banco de Horas dos Colaboradores")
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
	
	Local xCount := 1
	
	cFilialDe	:= MV_PAR01
	cFilialAte	:= MV_PAR02
	cCCustoDe	:= MV_PAR03
	cCCustoAte	:= MV_PAR04
	cMatDe		:= MV_PAR05
	cMatAte		:= MV_PAR06
	cSit	:= MV_PAR07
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
		TRCell():New(oSection2,"ZZD_ANT050","XZZD","SALDO ANTERIOR_BH 50%")
		TRCell():New(oSection2,"ZZD_ANT100","XZZD","SALDO ANTERIOR_BH 100%")
		TRCell():New(oSection2,"ZZD_ANTDES","XZZD","SALDO ANTERIOR_BH NEGATIVO")

		//Saldo Mes
		TRCell():New(oSection2,"ZZD_MS050","XZZD","SALDO MÊS_BH 50%")
		TRCell():New(oSection2,"ZZD_MS100","XZZD","SALDO MÊS_BH 100%")
		TRCell():New(oSection2,"ZZD_MDES","XZZD","SALDO MÊS_BH NEGATIVO")
		//Resultado
		TRCell():New(oSection2,"ZZD_RBH050","XZZD","BH_BANCO_50%")
		TRCell():New(oSection2,"ZZD_RF050","XZZD","BH_FOLHA_50%")

		TRCell():New(oSection2,"ZZD_RBH100","XZZD","BH_BANCO_100%")
		TRCell():New(oSection2,"ZZD_RF100","XZZD","BH_FOLHA_100%")

		TRCell():New(oSection2,"ZZD_RDES","XZZD","RESULTADO DESCONTO")

		//Saldos Final
		TRCell():New(oSection2,"ZZD_FS050","XZZD","SALDO FINAL_BH 50%")
		TRCell():New(oSection2,"ZZD_FS100","XZZD","SALDO FINAL_BH 100%")
		TRCell():New(oSection2,"ZZD_FDES","XZZD","BH_SALDO NEGATIVO")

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
	
	Local nX := 1
	Local cSituacao := ""
	
	cFilialDe	:= MV_PAR01
	cFilialAte	:= MV_PAR02
	cCCustoDe	:= MV_PAR03
	cCCustoAte	:= MV_PAR04
	cMatDe		:= MV_PAR05
	cMatAte		:= MV_PAR06
	cSit	:= MV_PAR07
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

	cQuery := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_ADMISSA,SRA.RA_CC,SRJ.RJ_DESC," + cEoL
	cQuery += "ZZD.ZZD_ANT050,ZZD.ZZD_ANT100,ZZD.ZZD_ANTDES," + cEoL
	//Saldo Mes
	cQuery += "ZZD.ZZD_MS050,ZZD.ZZD_MS100,ZZD.ZZD_MDES," +cEoL
	//Saldo Resultado
	cQuery += "ZZD.ZZD_RBH050,ZZD.ZZD_RF050,ZZD.ZZD_RBH100,ZZD.ZZD_RF100,ZZD.ZZD_RDES,"+cEoL
	//Saldo Final
	cQuery += "ZZD.ZZD_FS050,ZZD.ZZD_FS100,ZZD.ZZD_FDES"+cEoL
	cQuery += "FROM " +RetSQLName("SRA")+ " SRA" + cEoL
	cQuery += "INNER JOIN "+RetSQLName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_ = SRA.D_E_L_E_T_"+cEoL
	cQuery += "INNER JOIN " +RetSQLName("ZZD")+ " ZZD ON ZZD.ZZD_FILIAL = SRA.RA_FILIAL AND ZZD.ZZD_MAT = SRA.RA_MAT AND ZZD.D_E_L_E_T_ = SRA.D_E_L_E_T_"+cEoL
	cQuery += "WHERE SRA.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND '"+cFilialAte+"'" + cEoL
	cQuery += "AND SRA.RA_CC BETWEEN '"+cCCustoDe+"' AND '"+cCCustoAte+"'" + cEoL
	cQuery += "AND SRA.RA_MAT BETWEEN '"+cMatDe+"' AND '"+cMatAte+"'" + cEoL
	cQuery += "AND ZZD.ZZD_DATAIN =  '"+DtoS(DtIni)+"'"+cEoL
	cQuery += "AND ZZD.ZZD_DATAFI = '"+DtoS(DtFim)+"'" +cEoL
	cQuery += " AND SRA.RA_SITFOLH IN ( " + cSituacao + ") " + cEol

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
		gdAdmissa:= XSRA->RA_ADMISSA
		gdCC:= XSRA->RA_CC
		gdFunc := XSRA->RJ_DESC

		if nForHora == 1
			//Saldo Anterior
			gdAnt050 := XSRA->ZZD_ANT050
			gdAnt100 := XSRA->ZZD_ANT100
			gdAntDes := XSRA->ZZD_ANTDES
			//Mes
			gdMS050 := XSRA->ZZD_MS050
			gdMS100 := XSRA->ZZD_MS100
			gdMSDes := XSRA->ZZD_MDES
			//Resultado
			gdRBH050 := XSRA->ZZD_RBH050
			gdRF050  := XSRA->ZZD_RF050

			gdRBH100 := XSRA->ZZD_RBH100
			gdRF100  := XSRA->ZZD_RF100
			gdRDES   := XSRA->ZZD_RDES
			//Final
			gdFS050 := XSRA->ZZD_FS050
			gdFS100 := XSRA->ZZD_FS100
			gdFDES 	:= XSRA->ZZD_FDES
		else
			//Saldo Anterior
			gdAnt050 := fConvHr(XSRA->ZZD_ANT050,'D')
			gdAnt100 := fConvHr(XSRA->ZZD_ANT100,'D')
			gdAntDes := fConvHr(XSRA->ZZD_ANTDES,'D')
			//Mes
			gdMS050 := fConvHr(XSRA->ZZD_MS050,'D')
			gdMS100 := fConvHr(XSRA->ZZD_MS100,'D')
			gdMSDes := fConvHr(XSRA->ZZD_MDES,'D')
			//Resultado
			gdRBH050 := fConvHr(XSRA->ZZD_RBH050,'D')
			gdRF050  := fConvHr(XSRA->ZZD_RF050,'D')

			gdRBH100 := fConvHr(XSRA->ZZD_RBH100,'D')
			gdRF100  := fConvHr(XSRA->ZZD_RF100,'D')
			gdRDES   := fConvHr(XSRA->ZZD_RDES,'D')
			//Final
			gdFS050 := fConvHr(XSRA->ZZD_FS050,'D')
			gdFS100 := fConvHr(XSRA->ZZD_FS100,'D')
			gdFDES 	:= fConvHr(XSRA->ZZD_FDES,'D')

		endif


		oSection2:Cell("RA_FILIAL"):SetValue(XSRA->RA_FILIAL)
		oSection2:Cell("RA_MAT"):SetValue(XSRA->RA_MAT)
		oSection2:Cell("RA_NOME"):SetValue(XSRA->RA_NOME)
		oSection2:Cell("RA_ADMISSA"):SetValue(DtoC(StoD( XSRA->RA_ADMISSA)))
		oSection2:Cell("RA_CC"):SetValue(XSRA->RA_CC)
		oSection2:Cell("RJ_DESC"):SetValue(XSRA->RJ_DESC)
		//Anterior
		oSection2:Cell("ZZD_ANT050"):SetValue(gdAnt050)
		oSection2:Cell("ZZD_ANT100"):SetValue(gdAnt100)
		oSection2:Cell("ZZD_ANTDES"):SetValue(gdAntDes)
		//Mes
		oSection2:Cell("ZZD_MS050"):SetValue(gdMS050)
		oSection2:Cell("ZZD_MS100"):SetValue(gdMS100)
		oSection2:Cell("ZZD_MDES"):SetValue(gdMSDes)
		//Resultado
		oSection2:Cell("ZZD_RBH050"):SetValue(gdRBH050)
		oSection2:Cell("ZZD_RF050"):SetValue(gdRF050)
		oSection2:Cell("ZZD_RBH100"):SetValue(gdRBH100)
		oSection2:Cell("ZZD_RF100"):SetValue(gdRF100)
		oSection2:Cell("ZZD_RDES"):SetValue(gdRDES)
		//Final
		oSection2:Cell("ZZD_FS050"):SetValue(gdFS050)
		oSection2:Cell("ZZD_FS100"):SetValue(gdFS100)
		oSection2:Cell("ZZD_FDES"):SetValue(gdFDES)

		//fPrintMat(oSection,DtIni,DtFim,gdFilial,gdMat,gdNome,gdAdmissa,gdCC,gdFunc) 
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
¦¦¦Funçào    ¦ ValidPerg  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2019/12/03 ¦¦¦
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
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ROP001  	 ¦ Autor ¦ Joao Elso          ¦ Data ¦ 2019/12/13 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio Controle Financeiro do Dia					      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function ROP001()
	Local aArea := getArea()
	Local oReport

	Private cPerg := "ROP001"

	Private cCCustoDe
	Private cCCustoAte
	Private DataConDe
	Private DataConAte
	Private nTipo

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValidPerg()


	Pergunte(cPerg,.F.)

	oReport := TReport():New("ROP001","Controle Financeiro do Dia","ROP001",{|oReport| fDefReport(oReport)},"Relatorio com as informações finaceira por data contabil")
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

	local aPrefixos := {}
	
	local xCount := 1
	
	cCCustoDe	:= MV_PAR01
	cCCustoAte	:= MV_PAR02
	DataConDe	:= MV_PAR03
	DataConAte	:= MV_PAR04
	nTipo 		:= MV_PAR05

	aPrefixos := u_fPrefixos('','ZZZ')

	nDias := DateDiffDay( DataConDe , DataConAte )+1
	oSection2 := nil
	oSection3 := nil
	oSection4 := nil

	for xCount := 1 to nDias

		DataContabil := DaySum( DataConDe , xCount-1 ) 

		//oSection1 := TRSection():New(oReport,"Data Contabil: "+DtoC(DataContabil))

		//TRCell():New(oSection1,"E1_XDTCON",,"Data Contabil")

		oSection1 := TRSection():New(oReport,"Sintetico")
		TRCell():New(oSection1,"E1_XDTCON",,"Data Contabil")
		TRCell():New(oSection1,"CTT_CUSTO",,"Centro de Custo")
		TRCell():New(oSection1,"ZZE_DESC",,"OPERADORA","@!",30,.F.,,"LEFT")
		TRCell():New(oSection1,"TOTAL_INC",,"TOTAL INCLUIDO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		TRCell():New(oSection1,"ACERTOS",,"ACERTOS","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		TRCell():New(oSection1,"TOTAL",,"TOTAL","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		TRCell():New(oSection1,"ACEITO",,"ACEITO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		TRCell():New(oSection1,"REJEITADO",,"REJEITADO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		TRCell():New(oSection1,"ABERTO",,"ABERTO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")

		if nTipo == 2

			//oSection3 := TRSection():New(oReport,"C. de Custo "+DtoC(DataContabil))

			//TRCell():New(oSection3,"CTT_CUSTO",,"Centro de Custo")

			oSection2 := TRSection():New(oReport,"Analitico")
			TRCell():New(oSection2,"E1_XDTCON",,"Data Contabil")
			TRCell():New(oSection2,"CTT_CUSTO",,"Centro de Custo")
			TRCell():New(oSection2,"ZZE_DESC",,"OPERADORA","@!",30,.F.,,"LEFT")
			TRCell():New(oSection2,"TOTAL_INC",,"TOTAL INCLUIDO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
			TRCell():New(oSection2,"ACERTOS",,"ACERTOS","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
			TRCell():New(oSection2,"TOTAL",,"TOTAL","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
			TRCell():New(oSection2,"ACEITO",,"ACEITO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
			TRCell():New(oSection2,"REJEITADO",,"REJEITADO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
			TRCell():New(oSection2,"ABERTO",,"ABERTO","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
		endif

		oSection1:SetPageBreak(.T.)

		fPrintSection(oReport,oSection1,oSection2,oSection3,oSection4,DataContabil,aPrefixos)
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

static function fPrintSection(oReport,oSection1,oSection2,oSection3,oSection4,DataContabil,aPrefixos)

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local nTotalIn := 0
	local nAceito := 0
	local nAcerto := 0
	local nAberto := 0
	local nRejeitado := 0
	local nTotal := 0
	
	local xCount := 1
	local nPrefixo := 1
	
	cCCustoDe	:= MV_PAR01
	cCCustoAte	:= MV_PAR02
	nTipo 		:= MV_PAR05

	//oSection1:Init()
	//oSection1:Cell("E1_XDTCON"):SetValue(DtoC(DataContabil))
	//oSection1:Printline()

	oSection1:Init()

	CCusto := 'GERAL'

	for xCount := 1 to len(aPrefixos) 
		Prefixo := aPrefixos[xCount][1]
		Descricao := aPrefixos[xCount][2]


		nTotalIn := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte,"","",.T.)
		nAceito := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte,"DP","")
		nAcerto := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte,"NCC","")
		nAberto := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte,"PR","1")
		nRejeitado := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte,"PR","2")
		nTotal := nTotalIn - nAcerto

		oSection1:Cell("E1_XDTCON"):SetValue(DtoC(DataContabil))
		oSection1:Cell("CTT_CUSTO"):SetValue(CCusto)
		oSection1:Cell("ZZE_DESC"):SetValue(Descricao)
		oSection1:Cell("TOTAL_INC"):SetValue(nTotalIn)
		oSection1:Cell("ACERTOS"):SetValue(nAcerto)
		oSection1:Cell("TOTAL"):SetValue(nTotal)
		oSection1:Cell("ACEITO"):SetValue(nAceito)
		oSection1:Cell("REJEITADO"):SetValue(nRejeitado)
		oSection1:Cell("ABERTO"):SetValue(nAberto)

		oSection1:Printline()

	next xCount

	oSection1:Finish()
	oReport:ThinLine()

	//Analitico
	if nTipo == 2
		cQuery := ""
		cEoL   := chr(13)+chr(10)

		cQuery := "SELECT CTT.CTT_CUSTO FROM "+RetSqlName("CTT")+" CTT" + cEoL
		cQuery += "WHERE CTT.D_E_L_E_T_ <> '*'" + cEoL
		cQuery += "AND CTT.CTT_CUSTO BETWEEN '"+cCCustoDe+"' AND '"+cCCustoAte+"'"
		cQuery += "AND CTT.CTT_XIDOPR <> ''"

		MemoWrite("C:\temp\ROP001C.TXT",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XCTT") > 0                       
			XCTT->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XCTT" 

		while XCTT->(!Eof())
			CCusto := XCTT->CTT_CUSTO

			//oSection3:Init()
			//oSection3:Cell("CTT_CUSTO"):SetValue(CCusto)
			//oSection3:Printline()

			oSection2:Init()


			for nPrefixo := 1 to len(aPrefixos)
				Prefixo := aPrefixos[nPrefixo][1]
				Descricao := aPrefixos[nPrefixo][2]

				nTotalIn := fGetValor(DataContabil,Prefixo,CCusto,CCusto,"","",.T.)
				nAceito := fGetValor(DataContabil,Prefixo,CCusto,CCusto,"DP","")
				nAcerto := fGetValor(DataContabil,Prefixo,CCusto,CCusto,"NCC","")
				nAberto := fGetValor(DataContabil,Prefixo,CCusto,CCusto,"PR","1")
				nRejeitado := fGetValor(DataContabil,Prefixo,CCusto,CCusto,"PR","2")
				nTotal := nTotalIn - nAcerto
				
				oSection2:Cell("E1_XDTCON"):SetValue(DtoC(DataContabil))
				oSection2:Cell("CTT_CUSTO"):SetValue(CCusto)
				oSection2:Cell("ZZE_DESC"):SetValue(Descricao)
				oSection2:Cell("TOTAL_INC"):SetValue(nTotalIn)
				oSection2:Cell("ACERTOS"):SetValue(nAcerto)
				oSection2:Cell("TOTAL"):SetValue(nTotal)
				oSection2:Cell("ACEITO"):SetValue(nAceito)
				oSection2:Cell("REJEITADO"):SetValue(nRejeitado)
				oSection2:Cell("ABERTO"):SetValue(nAberto)

				oSection2:Printline()

			next nPrefixo

			oSection2:Finish()
			oReport:ThinLine()

			//oSection3:Finish()
			XCTT->(DbSkip())
		enddo 
	endif

	//oSection1:Finish()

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


	u_xPutSx1(     cPerg,"01","C.Custo De          ?","."     ,"."       ,"mv_CH1","C",09,0,0,"G","","CTT","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","C.Custo Ate         ?","."     ,"."       ,"mv_CH2","C",09,0,0,"G","","CTT","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"03","Data Contabil De    ?","."     ,"."       ,"mv_CH3","D",08,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"04","Data Contabil Ate   ?","."     ,"."       ,"mv_CH4","D",08,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"05","Tipo de Relatorio   ?","."     ,"."       ,"mv_CH5","N",01,0,0,"C","","","","","MV_PAR05","Sintetico","","","","Analitico","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return  

static function fGetValor(DataContabil,Prefixo,CCDe,CCAte,cTipo,cTipRej,lTotalIn)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local nValor := 0

	default lTotalIn := .F.

	cQuery := "SELECT SUM(SE1.E1_VALOR) VALOR" + cEoL
	cQuery += "FROM SE1010 SE1" +cEoL
	cQuery += "INNER JOIN CTT010 CTT ON CTT.CTT_CUSTO = SE1.E1_CCUSTO AND CTT.D_E_L_E_T_ = SE1.D_E_L_E_T_" +cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' " +cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(DataContabil)+"'" + cEoL
	cQuery += iif(!Empty(cTipo), "AND SE1.E1_TIPO = '"+cTipo+"'" + cEoL,"")
	cQuery += iif(lTotalIn, "AND SE1.E1_TIPO <> 'NCC'" + cEoL,"")
	cQuery += "AND SE1.E1_PREFIXO = '"+Prefixo+"'" + cEoL
	cQuery += iif(!Empty(cTipRej),"AND SE1.E1_XTPPR = '"+cTipRej+"'" + cEoL,"")
	cQuery += "AND CTT.CTT_CUSTO BETWEEN '"+CCDe+"' AND '"+CCAte+"' AND CTT.CTT_XIDOPR <> ''" + cEoL

	MemoWrite("C:\temp\ROP001B.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE1") > 0                       
		XSE1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE1" 

	if XSE1->(!Eof())
		nValor := XSE1->VALOR
	endif

return nValor


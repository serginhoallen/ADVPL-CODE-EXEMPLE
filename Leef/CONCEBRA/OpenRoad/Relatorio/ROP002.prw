#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ROP002  	 ¦ Autor ¦ Joao Elso          ¦ Data ¦ 2019/12/14 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio Data Contabil X Vencimento				      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User function ROP002
	Local aArea := getArea()
	Local oReport

	Private cPerg := "ROP002"

	Private cCCustoDe
	Private cCCustoAte
	Private DataConDe
	Private DataConAte
	Private PrefixoDe
	Private PrefixoAte
	private lXSE1 := .F.

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValidPerg()


	Pergunte(cPerg,.F.)

	oReport := TReport():New("ROP002","Data Contabil X Vencimento","ROP002",{|oReport| fDefReport(oReport)},"Relatorio com as informações finaceira Data Contabil X Vencimento")
	oReport:PrintDialog()

	restArea(aArea)
return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fDefReport  ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2019/12/14 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Define a estrutura do relatorio							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

Static Function fDefReport(oReport)

	local aValores := {}
	local aPrefixos := {}
	local xCount := 1

	Private aDados := {}
	Private nDias := 0
	Private MaxDate := StoD("10001231")
	Private MinDate := StoD("29991231")
	Private aVencTot := {}

	cCCustoDe	:= MV_PAR01
	cCCustoAte	:= MV_PAR02
	DataConDe	:= MV_PAR03
	DataConAte	:= MV_PAR04
	PrefixoDe	:= MV_PAR05
	PrefixoAte  := MV_PAR06

	aPrefixos := u_fPrefixos(PrefixoDe,PrefixoAte)

	for xCount := 1 to len(aPrefixos)

		aDados := {}
		nDias := 0
		MaxDate := StoD("10001231")
		MinDate := StoD("29991231")
		aVencTot := {}

		oSection1 := TRSection():New(oReport,"Prefixo: "+aPrefixos[xCount][1]+" - "+aPrefixos[xCount][2])
		oSection1:SetPageBreak(.F.)


		TRCell():New(oSection1,"PREFIXO",,"PREFIXO")

		oSection2 := TRSection():New(oReport,"Valores Data Contabil X Vencimento")
		oSection2:SetPageBreak(.F.)

		aPrefixo := aPrefixos[xCount]

		fDefSection(oReport,oSection1,oSection2,aPrefixo)

		fPrint(oReport,oSection1,oSection2,aPrefixo)
	next xCount

Return


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPrintSection  ¦ Autor ¦ Joao Elso     ¦ Data ¦ 2019/12/14 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Imprime as secoes do relatorio   							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


static function fDefSection(oReport,oSection1,oSection2,aPrefixo)

	local xCount := 0
	Private nTotCon := 0

	cCCustoDe	:= MV_PAR01
	cCCustoAte	:= MV_PAR02
	DataConDe	:= MV_PAR03
	DataConAte	:= MV_PAR04

	Prefixo := aPrefixo[1]
	Descricao :=  aPrefixo[2]

	nDtCon := DateDiffDay( DataConDe , DataConAte )+1

	for xCount := 1 to nDtCon

		DataContabil := DaySum( DataConDe , xCount-1 )

		aValores := fGetValor(DataContabil,Prefixo,cCCustoDe,cCCustoAte)

		aAdd(aDados,{DataContabil,aValores,nTotCon})

	next xCount
	if lXSE1
		nDias := DateDiffDay( MinDate , MaxDate )+1

		TRCell():New(oSection2,"XDTCON",,"Data Contabil")

		for xCount := 1 to nDias
			DataDia := DaySum( MinDate , xCount-1 )

			TRCell():New(oSection2,DtoS(DataDia),,DtoC(DataDia),"@E 9,999,999,999,999.99",18,.F.,,"RIGHT")

		next xCount
	else
		TRCell():New(oSection2,"XDTCON",,"Data Contabil")
	endif
	

	TRCell():New(oSection2,"TOTAL_CON",,"Total Dt Contabil","@E 9,999,999,999,999.99",18,.F.,,"RIGHT")

return


static function fPrint(oReport,oSection1,oSection2,aPrefixo)
	local xCount := 0
	local aValores := 1
	local DataCon := 1

	Prefixo := aPrefixo[1]
	Descricao :=  aPrefixo[2]

	oSection1:Init()
	oSection1:Cell("PREFIXO"):SetValue(Prefixo+" - "+Descricao)
	oSection1:Printline()

	oSection2:Init()

	for DataCon := 1 to len(aDados)
		oSection2:Cell("XDTCON"):SetValue(DtoC(aDados[DataCon][1]))

		for xCount := 1 to nDias
			DataDia := DaySum( MinDate , xCount-1 )

			oSection2:Cell(DtoS(DataDia)):SetValue(0)

		next xCount

		for aValores := 1 to len(aDados[DataCon][2])
			oSection2:Cell(aDados[DataCon][2][aValores][1]):SetValue(aDados[DataCon][2][aValores][2])
		next aValores

		//Coluna de Total
		oSection2:Cell("TOTAL_CON"):SetValue(aDados[DataCon][3])

		oSection2:Printline()
	next DataCon

	//Linha de Total
	for xCount := 1 to nDias
		DataDia := DaySum( MinDate , xCount-1 )

		oSection2:Cell(DtoS(DataDia)):SetValue(0)

	next xCount

	oSection2:Cell("XDTCON"):SetValue("Total Venc")

	for xCount := 1 to len(aVencTot)
		oSection2:Cell(aVencTot[xCount][1]):SetValue(aVencTot[xCount][2])
	next xCount

	oSection2:Cell("TOTAL_CON"):SetValue(0)

	oSection2:Printline()
	/**********************/


	oSection2:Finish()
	oReport:ThinLine()

	oSection1:Finish()

return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ValidPerg  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2019/12/14 ¦¦¦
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
	u_xPutSx1(     cPerg,"05","Prefixo De	       ?","."     ,"."       ,"mv_CH5","C",03,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"06","Prefixo Ate	       ?","."     ,"."       ,"mv_CH6","C",03,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fGetValor  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2019/12/14 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Consulta para retornar array com os valores por vencimento  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fGetValor(DataContabil,Prefixo,CCDe,CCAte)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aValores := {}

	nTotCon := 0

	cQuery := "SELECT SE1.E1_VENCTO,SUM(E1_VALOR) AS E1_VALOR" + cEoL
	cQuery += "FROM SE1010 SE1" +cEoL
	cQuery += "INNER JOIN CTT010 CTT ON CTT.CTT_CUSTO = SE1.E1_CCUSTO AND CTT.D_E_L_E_T_ = SE1.D_E_L_E_T_" +cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' " +cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(DataContabil)+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = 'DP'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+Prefixo+"'" + cEoL
	cQuery += "AND CTT.CTT_CUSTO BETWEEN '"+CCDe+"' AND '"+CCAte+"' AND CTT.CTT_XIDOPR <> ''" + cEoL
	cQuery += "GROUP BY SE1.E1_VENCTO"
	MemoWrite("C:\temp\ROP002A.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE1") > 0
		XSE1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE1"

	While XSE1->(!Eof())

		lXSE1 := .T.

		if MinDate > StoD(XSE1->E1_VENCTO)
			MinDate :=  StoD(XSE1->E1_VENCTO)
		endif

		if MaxDate < StoD(XSE1->E1_VENCTO)
			MaxDate :=  StoD(XSE1->E1_VENCTO)
		endif

		nTotCon += XSE1->E1_VALOR

		fVenTot(XSE1->E1_VENCTO,XSE1->E1_VALOR)

		aAdd(aValores,{XSE1->E1_VENCTO,XSE1->E1_VALOR})
		XSE1->(DbSkip())
	enddo

	if !lXSE1
		MaxDate := MinDate
	endif


return aValores

static function fVenTot(dData,nValor)

	nPos := aScan(aVencTot, { |x| x[1] == dData } )
	if nPos <> 0
		aVencTot[nPos][2] += nValor
	else
		aAdd(aVencTot,{dData,nValor})
	endif

return



#Include "Protheus.ch"
#Include "Topconn.ch"

//Relatorio gerencial de informacoes complementares
User Function C2COMR01()

Private cPerg := "C2COMR01"

C2SX1()

If Pergunte(cPerg)
	C2RELATO()
EndIf

Return

Static Function C2RELATO()

Local oReport
Local oSection
Local cPict := PesqPict("SD2","D2_TOTAL")
Local nTamanho := TamSX3("D2_TOTAL")[1]
Private aMeses := ARRAY(12)

oReport := TReport():New(cPerg,"Informações Complementares",cPerg, {|oReport| C2IMPRELA(oReport)},"Relatorio gerencial de informacoes complementares")

oSection:= TRSection():New(oReport, "Sessao")
oSection:SetHeaderPage()
oSection:SetTotalInLine(.F.)


TRCELL():NEW(oSection, "GRUPO"		, , RetTitle("B1_GRUPO")	,PesqPict("SB1","B1_GRUPO")	, TamSX3("B1_GRUPO")[1]	)
TRCELL():NEW(oSection, "B1_COD"		, , RetTitle("B1_COD")		,PesqPict("SB1","B1_COD")	, TamSX3("B1_COD")[1]	)
TRCELL():NEW(oSection, "B1_DESC"	, , RetTitle("B1_DESC")		,PesqPict("SB1","B1_DESC")	, TamSX3("B1_DESC")[1]	)

//Revisao 007 - 25/03/2015 - adição de campos
TRCELL():NEW(oSection, "CODPA"		, , 'Codigo PA'					,PesqPict("SB1","B1_COD")    	, TamSX3("B1_COD")[1]	)
TRCELL():NEW(oSection, "B1_GRVENDA", , RetTitle("B1_GRVENDA")		,PesqPict("SB1","B1_GRVENDA")	, TamSX3("B1_GRVENDA")[1])
TRCELL():NEW(oSection, "PDATACOM", , 'Data Primeira Entrada do PI'	,''	, 10)



TRCELL():NEW(oSection, "SaldoPI"	, , "Saldo PI"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "Alm98"	    , , "Arm98"				    ,cPict						, nTamanho				)
TRCELL():NEW(oSection, "Alm90"	    , , "Arm90"				    ,cPict						, nTamanho				)
TRCELL():NEW(oSection, "SaldoPA"	, , "Saldo PA"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "ESTSEG"		, , "Est. Segurança"		,cPict						, nTamanho				)
TRCELL():NEW(oSection, "Empenho"	, , "Empenho"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "Entrada"	, , "Entrada"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "PEDVEND"	, , "Ped.Vend."				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "Reservado"	, , "Reservado"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "RESIDUO"	, , "Residuo"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "DEMANDA"	, , "Demanda 6"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "DEMANDA2"	, , "Demanda 12"			,cPict						, nTamanho				)
//TRCELL():NEW(oSection, "RESDEM"		, , "Res. + Dem."			,cPict						, nTamanho				)
TRCELL():NEW(oSection, "STOTAL"		, , "Saldo Atual"			,cPict						, nTamanho				)
TRCELL():NEW(oSection, "MESES"		, , "Meses"					,							, nTamanho				)
TRCELL():NEW(oSection, "LTMIN"		, , "Lote Minimo"			,PesqPict("SB1","B1_LM")	, TamSX3("B1_LM")[1]	)
TRCELL():NEW(oSection, "QTDEMB"		, , "Qtd Embalagem"			,PesqPict("SB1","B1_QE")	, TamSX3("B1_QE")[1]	)
TRCELL():NEW(oSection, "LTECON"		, , "Lote Economico"		,PesqPict("SB1","B1_LE")	, TamSX3("B1_LE")[1]	)
TRCELL():NEW(oSection, "LEADTIME"	, , "Lead Time"				,PesqPict("SB1","B1_PE")	, TamSX3("B1_PE")[1]	)
TRCELL():NEW(oSection, "COMPRAR"	, , "Comprar"				,cPict						, nTamanho				)

//REVISAO 006 - 18/03/2015
TRCELL():NEW(oSection, "B3_Q01"	, , "Dem-Jan"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q02"	, , "Dem-Fev"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q03"	, , "Dem-Mar"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q04"	, , "Dem-Abr"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q05"	, , "Dem-Mai"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q06"	, , "Dem-Jun"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q07"	, , "Dem-Jul"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q08"	, , "Dem-Ago"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q09"	, , "Dem-Set"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q10"	, , "Dem-Out"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q11"	, , "Dem-Nov"				,cPict						, nTamanho				)
TRCELL():NEW(oSection, "B3_Q12"	, , "Dem-Dez"				,cPict						, nTamanho				)


oReport:PrintDialog()

Return

Static Function C2IMPRELA(oReport)

Local oSection 	:= oReport:Section(1)
Local _cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local cProdAnt 	:= ""
Local cDescri	:= ""
Local cProdVend	:= ""
Local cGrupo	:= ""

Local nX 		:= 0
Local nMeses 	:= 0
Local nRec		:= 0
Local nResiduo	:= 0
Local nDemanda	:= 0
Local nSTotal 	:= 0
Local nSaldoPI	:= 0
Local nSaldoPA 	:= 0
Local nEstSeg 	:= 0
Local nReserva	:= 0
Local nPedVend	:= 0
Local nComprar	:= 0
Local nEntrada	:= 0
Local nEmpenho	:= 0
Local nLtMin	:= 0
Local nLtEcon	:= 0
Local nQtdEmb	:= 0
Local nLeadTme	:= 0
Local cGrVenAnt := ""

Private nDemanda2 := 0

aMeses	:= AFILL(aMeses, 0)

cQuery := C2QRYPROD()

C2SQL(_cAlias, cQuery)

oSection:Init()

While (_cAlias)->(!EoF())
	
	If Empty(cProdAnt)
		cProdAnt   := (_cAlias)->B1_COD
		cProdCodPA := (_cAlias)->CODPA
	EndIf
	
	//CArrega Primeira Data de Compra
	cPDATACOM := SmsDtComp(cProdAnt)
	
	//Agrupa por produto
	While(cProdAnt == (_cAlias)->B1_COD .and. cProdCodPA == (_cAlias)->CODPA)
		
		cGrupo		:= (_cAlias)->B1_GRUPO
		cDescri 	:= (_cAlias)->B1_DESC
		nSaldoPI	:= (_cAlias)->SALDOPI
		nEstSeg 	:= (_cAlias)->B1_ESTSEG
		nEmpenho	:= (_cAlias)->EMPENHO
		nEntrada	:= (_cAlias)->ENTRADA
		cProdvend	:= (_cAlias)->PRODVEND
		cProdComp	:= (_cAlias)->PRODCOMP
		nKit 		:= (_cAlias)->PCKIT
		nLtMin		:= (_cAlias)->B1_LM
		nLtEcon		:= (_cAlias)->B1_LE
		nQtdEmb		:= (_cAlias)->B1_QE
		nLeadTme	:= (_cAlias)->B1_PE
		
		For nX := 1 To 12
			aMeses[nX] := &(_cAlias+"->B3_Q"+StrZero(nX, 2))
		Next nX
		
		cGrVenAnt := (_cAlias)->B1_GRVENDA
		
		
		nResiduo += (C2RESIDUO(cProdVend, nKit)/6)
		nDemanda += (C2DEMANDA(cProdVend, nKit))
		nSaldoPA += (_cAlias)->SALDOPA
		nPedVend += (_cAlias)->PEDVEND
		nReserva += (_cAlias)->RESERVADO
		
		(_cAlias)->(DbSkip())
		
	EndDo
	
	oReport:FatLine()
	
	nArm98 := POSICIONE('SB2',1,xfilial('SB2')+cProdAnt+'98',"B2_QATU")
	nArm90 := POSICIONE('SB2',1,xfilial('SB2')+cProdAnt+'90',"B2_QATU")
	
	nResDem := nResiduo + nDemanda
	//Revisao 007 - Alterado Fórmula
	nSTotal := (nSaldoPI + nSaldoPA + nArm98) - (nPedVend + nReserva) - nResiduo//nEstSeg
	//nSTotal := IIF(nSTotal < 0, nSTotal *-1, nSTotal)
	//Revisão 007 - Alterado fórmula
	nMeses := (nSTotal/nDemanda2)
	//nMeses := (nSTotal/nResDem)
	
	//	nMeses := IIF(nMeses < 0, 0, nMeses)
	nComprar := IIF((nMeses<MV_PAR04),(((MV_PAR04-nMeses)*nResDem)-nEntrada) , 0)
	nComprar := IIF(nComprar < 0, 0, nComprar)
	
	oSection:CELL("GRUPO"		):SetBlock({|| cGrupo	})
	oSection:CELL("B1_COD"		):SetBlock({|| cProdAnt	})
	oSection:CELL("CODPA"		):SetBlock({|| cProdCodPA	})
	oSection:CELL("B1_DESC"		):SetBlock({|| cDescri	})
	oSection:CELL("PDATACOM"	):SetBlock({|| cPDATACOM	})
	oSection:CELL("SaldoPI"		):SetBlock({|| round(nSaldoPI,2)	})
	oSection:CELL("Alm98"		):SetBlock({|| round(nArm98	,2)	})   
	oSection:CELL("Alm90"		):SetBlock({|| round(nArm90	,2)	})
	oSection:CELL("SaldoPA"		):SetBlock({|| round(nSaldoPA,2)	})
	oSection:CELL("ESTSEG"		):SetBlock({|| round(nEstSeg,2)		})
	oSection:CELL("Empenho"		):SetBlock({|| round(nEmpenho,2)	})
	oSection:CELL("Entrada"		):SetBlock({|| round(nEntrada,2)	})
	oSection:CELL("PEDVEND"		):SetBlock({|| round(nPedVend,2)	})
	oSection:CELL("Reservado"	):SetBlock({|| round(nReserva,2)	})
	oSection:CELL("RESIDUO"		):SetBlock({|| round(nResiduo,2)	})
	oSection:CELL("DEMANDA"		):SetBlock({|| round(nDemanda,2)	})
	oSection:CELL("DEMANDA2"	):SetBlock({|| round(nDemanda2,2)	})
	//	oSection:CELL("RESDEM"		):SetBlock({|| round(nResDem,0)		})
	oSection:CELL("STOTAL"		):SetBlock({|| round(nSTotal,2)		})
	oSection:CELL("COMPRAR"		):SetBlock({|| round(nComprar,2)	})
	oSection:CELL("LTMIN"		):SetBlock({|| round(nLtMin,2)		})
	oSection:CELL("QTDEMB"		):SetBlock({|| round(nQtdEmb,2)		})
	oSection:CELL("LTECON"		):SetBlock({|| round(nLteCon,2)		})
	oSection:CELL("LEADTIME"	):SetBlock({|| round(nLeadTme,2)	})
	oSection:CELL("MESES"		):SetBlock({|| round(nMeses,2)		})
	
	//REVISAO 006 - 18/03/2015
	oSection:CELL("B3_Q01"		):SetBlock({|| (aMeses[1])	})
	oSection:CELL("B3_Q02"		):SetBlock({|| (aMeses[2])	})
	oSection:CELL("B3_Q03"		):SetBlock({|| (aMeses[3])	})
	oSection:CELL("B3_Q04"		):SetBlock({|| (aMeses[4])	})
	oSection:CELL("B3_Q05"		):SetBlock({|| (aMeses[5])	})
	oSection:CELL("B3_Q06"		):SetBlock({|| (aMeses[6])	})
	oSection:CELL("B3_Q07"		):SetBlock({|| (aMeses[7])	})
	oSection:CELL("B3_Q08"		):SetBlock({|| (aMeses[8])	})
	oSection:CELL("B3_Q09"		):SetBlock({|| (aMeses[9])	})
	oSection:CELL("B3_Q10"		):SetBlock({|| (aMeses[10])	})
	oSection:CELL("B3_Q11"		):SetBlock({|| (aMeses[11])	})
	oSection:CELL("B3_Q12"		):SetBlock({|| (aMeses[12])	})
	oSection:CELL("B1_GRVENDA"	):SetBlock({|| cGrVenAnt	})
	
	
	oSection:PrintLine()
	
	/*aProdutPA := BuscaPA( cProdAnt )
	
	if len(aProdutPA) > 0
	
	For ix := 1 to len(aProdutPA)
	
	If Alltrim(cProdCodPA) <> Alltrim(aProdutPA[Ix][1])
	
	cCodPA  := aProdutPA[Ix][1]
	cDESCPA := aProdutPA[Ix][2]
	
	oSection:CELL("GRUPO"		):SetBlock({|| ''	})
	oSection:CELL("B1_COD"		):SetBlock({|| ''	})
	oSection:CELL("CODPA"		):SetBlock({|| cCodPA	})
	oSection:CELL("PDATACOM"	):SetBlock({|| ''	})
	oSection:CELL("B1_DESC"		):SetBlock({|| ''	})
	oSection:CELL("SaldoPI"		):SetBlock({|| 0	})
	oSection:CELL("SaldoPA"		):SetBlock({|| 0	})
	oSection:CELL("ESTSEG"		):SetBlock({|| 0		})
	oSection:CELL("Empenho"		):SetBlock({|| 0	})
	oSection:CELL("Entrada"		):SetBlock({|| 0	})
	oSection:CELL("PEDVEND"		):SetBlock({|| 0	})
	oSection:CELL("Reservado"	):SetBlock({|| 0	})
	oSection:CELL("RESIDUO"		):SetBlock({|| 0	})
	oSection:CELL("DEMANDA"		):SetBlock({|| 0	})
	oSection:CELL("DEMANDA2"	):SetBlock({|| 0	})
	//	oSection:CELL("RESDEM"		):SetBlock({|| round(nResDem,0)		})
	oSection:CELL("STOTAL"		):SetBlock({|| 0		})
	oSection:CELL("COMPRAR"		):SetBlock({|| 0	})
	oSection:CELL("LTMIN"		):SetBlock({|| 0		})
	oSection:CELL("QTDEMB"		):SetBlock({|| 0		})
	oSection:CELL("LTECON"		):SetBlock({|| 0		})
	oSection:CELL("LEADTIME"	):SetBlock({|| 0	})
	oSection:CELL("MESES"		):SetBlock({|| 0		})
	
	//REVISAO 006 - 18/03/2015
	oSection:CELL("B3_Q01"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q02"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q03"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q04"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q05"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q06"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q07"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q08"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q09"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q10"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q11"		):SetBlock({|| 0	})
	oSection:CELL("B3_Q12"		):SetBlock({|| 0	})
	oSection:CELL("B1_GRVENDA"	):SetBlock({|| ''	})
	
	oSection:PrintLine()
	Endif
	Next ix
	Endif
	*/
	cProdAnt := (_cAlias)->B1_COD
	cProdCodPA := (_cAlias)->CODPA
	nSaldoPA := 0
	nPedVend := 0
	nReserva := 0
	nResiduo := 0
	nDemanda := 0
	nDemanda2:= 0
	aMeses	:= AFILL(aMeses, 0)
EndDo

Return

Static Function C2DEMANDA(cProduto, nKit)

Local nRet := 0
Local nDe := 0
Local nX := 0
Local nD2 := 0
Local cQuery := ""
Local aMaiores := Array(12)
Local _cAlias_ := GetNextAlias()
Local nposAtual := 0


cQuery += "SELECT B3_FILIAL, B3_COD, B3_Q01, B3_Q02, B3_Q03, B3_Q04, B3_Q05, B3_Q06, B3_Q07, B3_Q08, B3_Q09, B3_Q10, B3_Q11, B3_Q12 "
cQuery += "FROM " + RetSqlName("SB3") + " SB3 "
cQuery += "WHERE B3_FILIAL='" + xFilial("SB3") + "' AND D_E_L_E_T_='' And B3_COD = '" + cProduto + "' "

C2SQL(_cAlias_, cQuery)

AFILL(aMaiores, 0)

While (_cAlias_)->(!EoF())
	
	For nX := 1 To Len(aMaiores)
		aMaiores[nX] += &(_cAlias_+"->B3_Q"+StrZero(nX, 2))
	Next nX
	
	(_cAlias_)->(DbSkip())
	
EndDo

//REVISAO 007  - mudado para demanda 1(6meses)
//demanda2  - 12 meses
//nDe := Len(aMaiores)-6
//nDe := IIF(nDe < 1, 1, nDe)

//	For nX := 1/*:= nDe*/ To Len(aMaiores)
//	nD2 += aMaiores[nX]
//	Next nX

//ASORT(aMaiores,,,{ | x,y | x > y })

//	For nX := 1 To 6
//	nRet += aMaiores[nX]
//	Next nX

nposAtual := val(substr(dtos(ddatabase),5,2)) - 1
nposaux   := nposAtual+1

//Realiza o Cálculo das demandas
For nX := 1 to 12
	
	If nposAtual  == 0
		nposAtual := 12
	Endif
	
	//Ignora mes atual
	If nposAtual <> (nposaux)
		nD2 += aMaiores[nposAtual]
	Endif
	
	If nX <= 6
		nRet += aMaiores[nposAtual]
	Endif
	
	nposAtual--
	
Next nX

nD2 /= 11//6
nD2 *= nKit
nDemanda2 += nD2

nRet /= 6
nRet *= nKit

(_cAlias_)->(DbCloseArea())


Return nRet

Static Function C2RESIDUO(cProduto, nKit)

Local nRet := 0
Local cQuery := ""
Local _cAlias_ := GetNextAlias()

cQuery += "SELECT TOP (100) PERCENT SA1.A1_CTAREC AS MERCADO, CT1.CT1_DESC01 AS NOM_MERC, C5.C5_NUM, C5.C5_VEND1, SA3.A3_NOME AS NOM_VEND, "
cQuery += "	C5.C5_CLIENTE AS CODCLI, C5.C5_LOJACLI, SA1.A1_NOME AS NOME_CLI, CONVERT(DATETIME, C5.C5_EMISSAO, 103) AS C5_EMISSAO, CONVERT(DATETIME, "
cQuery += "	C5.C5_ENTREG, 103) AS C5_ENTREG, SA1.A1_EST, RTRIM(C6.C6_PRODUTO) AS 'PRODUTO', SB1.B1_DESC AS NOM_PROD, SZV.ZV_GRUPO, SZV.ZV_DESC, "
cQuery += "	C6.C6_QTDVEN - C6.C6_QTDENT AS QUANT, (C6.C6_QTDVEN - C6.C6_QTDENT) * C6.C6_PRCVEN AS VALOR "
cQuery += "FROM " + RetSqlName("SC6") + " AS C6 INNER JOIN "
cQuery += RetSqlName("SC5") + " AS C5 ON C5_FILIAL='"+xFilial("SC5")+"'  AND C6.C6_NUM = C5.C5_NUM AND C5.D_E_L_E_T_ <> '*' INNER JOIN "/// Correção Fabricio 21/11/2017
cQuery += RetSqlName("SA1") + " AS SA1 ON A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD = C5.C5_CLIENTE AND SA1.A1_LOJA = C5.C5_LOJACLI AND SA1.D_E_L_E_T_ <> '*' INNER JOIN " /// Correção Fabricio 21/11/2017
cQuery += RetSqlName("SA3") + " AS SA3 ON A3_FILIAL='"+xFilial("SA3")+"' AND SA3.A3_COD = C5.C5_VEND1 AND SA3.D_E_L_E_T_ <> '*' LEFT OUTER JOIN " /// Correção Fabricio 21/11/2017
cQuery += RetSqlName("CT1") + " AS CT1 ON CT1_FILIAL='"+xFilial("CT1")+"' AND SA1.A1_CTAREC = CT1.CT1_CONTA AND CT1.D_E_L_E_T_ <> '*' INNER JOIN " /// Correção Fabricio 21/11/2017
cQuery += RetSqlName("SB1") + " AS SB1 ON B1_FILIAL='"+xFilial("SB1")+"' AND  SB1.B1_COD = C6.C6_PRODUTO AND SB1.D_E_L_E_T_ <> '*' LEFT OUTER JOIN " /// Correção Fabricio 21/11/2017
cQuery += RetSqlName("SZV") + " AS SZV ON ZV_FILIAL='"+xFilial("SZV")+"' AND SZV.ZV_GRUPO = SB1.B1_GRVENDA AND SZV.D_E_L_E_T_ <> '*' " /// Correção Fabricio 21/11/2017
cQuery += "WHERE C6_FILIAL='"+xFilial("SC6")+"' AND C6_BLQ = ' ' AND (C6.C6_QTDVEN - C6.C6_QTDENT) > 0 AND C5_ENTREG BETWEEN '" + dToS(MV_PAR01) + "' AND '" + dToS(MV_PAR02) + "' And C6.C6_PRODUTO = '" + cProduto + "'" /// Correção Fabricio 21/11/2017

C2SQL(_cAlias_, cQuery)

While (_cAlias_)->(!EoF())
	
	nRet += (_cAlias_)->QUANT
	
	(_cAlias_)->(DbSkip())
	
EndDo

nRet *= nKit

(_cAlias_)->(DbCloseArea())

Return nRet

Static Function C2QRYPROD()

Local cRet:= ""
Local cGrupoDe:= ""
Local cGrupoAte:= ""
Local cTipoIn:=""
//cGrupo := alltrim(StrTran(MV_PAR03,",","','"))

cGrupoInic:= MV_PAR05
cGrupoFim:= MV_PAR06
cTipoIn:= FormatIn(alltrim(cValToChar(MV_PAR03)),",")

cRet += "SELECT B11.B1_COD B1_COD, B11.B1_GRVENDA, B11.B1_DESC B1_DESC, B11.B1_LM B1_LM,B11.B1_ESTSEG B1_ESTSEG,"
cRet += "     B11.B1_QE B1_QE, B11.B1_LE B1_LE, B11.B1_PE B1_PE, B11.B1_GRUPO B1_GRUPO, "
cRet += "     RTRIM(B11.B1_COD) PRODCOMP, "
cRet += "     RTRIM(B11.B1_DESC) DESCCOMP, "
//cRet += "     Coalesce(B21.B2_QATU, 0) SALDCOMP, " 
cRet += "     (SELECT Coalesce(SUM(B2A.B2_QATU), 0) FROM SB2010 B2A WHERE B2A.B2_COD = B11.B1_COD AND B2A.D_E_L_E_T_ = ' ' AND B2A.B2_FILIAL IN ('01','03') GROUP BY B2A.B2_COD) AS 'SALDOPI'," 
//cRet += "   Coalesce(B21.B2_QEMP, 0) EMPENHO, "
cRet += "     (SELECT Coalesce(SUM(B2B.B2_QEMP), 0) FROM SB2010 B2B WHERE B2B.B2_COD = B11.B1_COD AND B2B.D_E_L_E_T_ = ' ' AND B2B.B2_FILIAL IN ('01','03') GROUP BY B2B.B2_COD) AS 'EMPENHO'," 
//cRet += "     Coalesce(B21.B2_SALPEDI, 0) ENTRADA, "
cRet += "     (SELECT Coalesce(SUM(B2B.B2_SALPEDI), 0) FROM SB2010 B2B WHERE B2B.B2_COD = B11.B1_COD AND B2B.D_E_L_E_T_ = ' ' AND B2B.B2_FILIAL IN ('01','03') GROUP BY B2B.B2_COD) AS 'ENTRADA',"
cRet += "     Coalesce(B31.B3_MEDIA, 0) SAIDACOMP, "
cRet += "     RTRIM(Coalesce(B12.B1_COD,'')) PRODVEND, "
cRet += "     RTRIM(Coalesce(B12.B1_DESC,'')) DESCVEND, "
cRet += "     Coalesce(B22.B2_QATU, 0) SALDVEND, "
cRet += "     Coalesce(B22.B2_QPEDVEN, 0) PEDVEND2, "
//cRet += "     Coalesce(B22.B2_RESERVA, 0) EXPVEND, 
cRet += "     (SELECT Coalesce(SUM(B2B.B2_RESERVA), 0) FROM SB2010 B2B WHERE B2B.B2_COD = B11.B1_COD AND B2B.D_E_L_E_T_ = ' ' AND B2B.B2_FILIAL IN ('01','03') GROUP BY B2B.B2_COD) AS 'EXPVEND',"
cRet += "     Coalesce(G11.G1_QUANT, 0) 'PCKIT', "
cRet += "     Coalesce(B32.B3_MEDIA, 0) SAIDAVEND, "
cRet += "     Coalesce(ROUND((((B22.B2_QATU-B22.B2_QPEDVEN-B22.B2_RESERVA)*G11.G1_QUANT)+B21.B2_QATU),2), 0) AS 'STOTAL', "
//cRet += "     Coalesce(ROUND(B22.B2_QATU*G11.G1_QUANT,2), 0) AS 'SALDOPA', "     
//cRet += "     Coalesce(ROUND(B22.B2_QATU,2), 0) AS 'SALDOPA', "
cRet += "     (SELECT Coalesce(SUM(B2B.B2_QATU), 0) FROM SB2010 B2B WHERE B2B.B2_COD = B12.B1_COD AND B2B.D_E_L_E_T_ = ' ' AND B2B.B2_FILIAL IN ('01','03') GROUP BY B2B.B2_COD) AS 'SALDOPA',"
cRet += "     Coalesce(ROUND(B22.B2_QPEDVEN*G11.G1_QUANT,2), 0) AS 'PEDVEND', "
cRet += "     Coalesce(ROUND(B22.B2_RESERVA*G11.G1_QUANT,2), 0) AS 'RESERVADO', "
//cRet += "     , SUM((B31.B3_Q01)/2) B3_Q01,SUM((B31.B3_Q02)/2) B3_Q02, SUM((B31.B3_Q03)/2) B3_Q03, SUM((B31.B3_Q04)/2) B3_Q04, SUM((B31.B3_Q05)/2)  B3_Q05, SUM((B31.B3_Q06)/2) B3_Q06, SUM((B31.B3_Q07)/2) B3_Q07, SUM((B31.B3_Q08)/2) B3_Q08, SUM((B31.B3_Q09)/2) B3_Q09, SUM((B31.B3_Q10)/2) B3_Q10,SUM((B31.B3_Q11)/2) B3_Q11,SUM((B31.B3_Q12)/2) B3_Q12 "
    cRet += "(SELECT SUM(B3B.B3_Q01) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q01,"
    cRet += "(SELECT SUM(B3B.B3_Q02) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q02,"
    cRet += "(SELECT SUM(B3B.B3_Q03) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q03,"
    cRet += "(SELECT SUM(B3B.B3_Q04) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q04,"
    cRet += "(SELECT SUM(B3B.B3_Q05) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q05,"
    cRet += "(SELECT SUM(B3B.B3_Q06) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q06,"
    cRet += "(SELECT SUM(B3B.B3_Q07) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q07,"
    cRet += "(SELECT SUM(B3B.B3_Q08) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q08,"
    cRet += "(SELECT SUM(B3B.B3_Q09) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q09,"
    cRet += "(SELECT SUM(B3B.B3_Q10) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q10,"
    cRet += "(SELECT SUM(B3B.B3_Q11) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q11,"
    cRet += "(SELECT SUM(B3B.B3_Q12) FROM SB3010 B3B WHERE B3B.B3_COD = B12.B1_COD AND B3B.B3_FILIAL IN('01','03') AND B3B.D_E_L_E_T_ = ''  GROUP BY B3_COD) AS B3_Q12,"
cRet += " B22.B2_COD AS CODPA " //25/03/2015 - Leandro Spiller
cRet += "FROM " + RetSqlName("SB1") + " B11  "
cRet += "    Left JOIN " + RetSqlName("SG1") + " G11 ON B11.B1_COD = G11.G1_COMP  AND G11.G1_FILIAL = '" + xFilial("SG1") + "'  "
cRet += "    Left JOIN " + RetSqlName("SB1") + " B12 ON B12.B1_COD = G11.G1_COD  "
cRet += "    Left JOIN " + RetSqlName("SB3") + " B31 ON B31.B3_COD = G11.G1_COMP  "
cRet += "    Left JOIN " + RetSqlName("SB3") + " B32 ON B32.B3_COD = G11.G1_COD  "
cRet += "    Left JOIN " + RetSqlName("SB2") + " B21 ON B21.B2_COD = B11.B1_COD AND B21.B2_LOCAL = B11.B1_LOCPAD  "
cRet += "    Left JOIN " + RetSqlName("SB2") + " B22 ON B22.B2_COD = B12.B1_COD AND B22.B2_LOCAL = B12.B1_LOCPAD "
cRet += "WHERE B11.D_E_L_E_T_ = ''  "
cRet += "    AND G11.D_E_L_E_T_ = ''  "
cRet += "    AND B12.D_E_L_E_T_ = ''  "
cRet += "    AND B31.D_E_L_E_T_ = ''  "
cRet += "    AND B32.D_E_L_E_T_ = ''  "
cRet += "    AND B21.D_E_L_E_T_ = ''  "
cRet += "    AND B22.D_E_L_E_T_ = ''  "
cRet += "    AND B11.B1_FILIAL = '" + xFilial("SB1") + "'  "
cRet += "    AND B12.B1_FILIAL = '" + xFilial("SB1") + "'  "
cRet += "    AND B21.B2_FILIAL = '" + xFilial("SB2") + "'  "
cRet += "    AND B22.B2_FILIAL = '" + xFilial("SB2") + "'  "
cRet += "    AND B31.B3_FILIAL = '" + xFilial("SB3") + "'  "
cRet += "    AND B32.B3_FILIAL = '" + xFilial("SB3") + "'  "
cRet += "    AND B11.B1_TIPO NOT IN "+cTipoIn+" AND B11.B1_GRUPO BETWEEN '"+cValToChar(cGrupoInic)+"'AND '"+cValToChar(cGrupoFim)+"' "
cRet += "	 AND ((B11.B1_REVATU between G11.G1_REVINI and G11.G1_REVFIM) or B11.B1_REVATU = '')"

//If mv_par06==1  /// Considera saldos de produtos MEs (sem estrutura)
	
/*	cRet += " UNION ALL "
	
	cRet += "SELECT B11.B1_COD B1_COD, B11.B1_GRVENDA, B11.B1_DESC B1_DESC, 0  SALDOPI, B11.B1_LM B1_LM,B11.B1_ESTSEG B1_ESTSEG,"
	cRet += "     B11.B1_QE B1_QE, B11.B1_LE B1_LE, B11.B1_PE B1_PE, B11.B1_GRUPO B1_GRUPO, "
	cRet += "     RTRIM(B11.B1_COD) PRODCOMP, "
	cRet += "     RTRIM(B11.B1_DESC) DESCCOMP, "
	cRet += "     0 SALDCOMP, "
	cRet += "     0 EMPENHO, "
	cRet += "     Coalesce(B22.B2_SALPEDI, 0) AS ENTRADA, "
	cRet += "     0 SAIDACOMP, "
	cRet += "     B11.B1_COD PRODVEND, "
	cRet += "     B11.B1_DESC DESCVEND, "
	cRet += "     Coalesce(B22.B2_QATU, 0) SALDVEND, "
	cRet += "     Coalesce(B22.B2_QPEDVEN, 0) PEDVEND2, "
	cRet += "     Coalesce(B22.B2_RESERVA, 0) EXPVEND, "
	cRet += "     1 'PCKIT', "
	cRet += "     Coalesce(B32.B3_MEDIA, 0) SAIDAVEND, "
	cRet += "     Coalesce(ROUND((((B22.B2_QATU-B22.B2_QPEDVEN-B22.B2_RESERVA))),2), 0) AS 'STOTAL', "
	cRet += "     Coalesce(ROUND(B22.B2_QATU,2), 0) AS 'SALDOPA', "
	cRet += "     Coalesce(ROUND(B22.B2_QPEDVEN,2), 0) AS 'PEDVEND', "
	cRet += "     Coalesce(ROUND(B22.B2_RESERVA,2), 0) AS 'RESERVADO' "
	cRet += "     , B32.B3_Q01,B32.B3_Q02, B32.B3_Q03, B32.B3_Q04, B32.B3_Q05, B32.B3_Q06, B32.B3_Q07,B32.B3_Q08, B32.B3_Q09, B32.B3_Q10, B32.B3_Q11,B32.B3_Q12 "
	cRet += "     , B22.B2_COD AS CODPA " //25/03/2015 - Leandro Spiller
	cRet += "FROM " + RetSqlName("SB1") + " B11  "
	cRet += "    Left JOIN " + RetSqlName("SB3") + " B32 ON B32.B3_COD = B11.B1_COD  "
	cRet += "    Left JOIN " + RetSqlName("SB2") + " B22 ON B22.B2_COD = B11.B1_COD AND B22.B2_LOCAL = B11.B1_LOCPAD "
	cRet += "WHERE B11.D_E_L_E_T_ = ''  "
	cRet += "    AND B32.D_E_L_E_T_ = ''  "
	cRet += "    AND B22.D_E_L_E_T_ = ''  "
	cRet += "    AND B11.B1_FILIAL = '" + xFilial("SB1") + "'  "
	cRet += "    AND B22.B2_FILIAL = '" + xFilial("SB2") + "'  "
	cRet += "    AND B32.B3_FILIAL = '" + xFilial("SB3") + "'  "
	cRet += "    AND B11.B1_TIPO <> '" + MV_PAR04 + "' AND B11.B1_GRUPO in ('" + cGrupo + "') "
	cRet += "	 AND B11.B1_TIPO='ME' "
	
Endif */
//admin	cRet += "	and B11.B1_COD like('M9031043%')"
cRet += "ORDER BY B11.B1_COD"

Return cRet

Static Function C2SX1()

PutSx1(cPerg,"01","Data de"				,""	,""	,"mv_ch1","D",08,0,0,"G","",""		,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""},"")
PutSx1(cPerg,"02","Data ate"			,""	,""	,"mv_ch2","D",08,0,0,"G","",""		,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""},"")
PutSx1(cPerg,"03","Desconsiderar tipos"	,""	,""	,"mv_ch3","C",90,0,0,"G","","02"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""},"")
PutSx1(cPerg,"04","Qtde. Meses"			,""	,""	,"mv_ch4","N",12,0,0,"G","",""		,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""},"")
PutSx1(cPerg,"05","Grupo de"			,""	,""	,"mv_ch5","C",04,0,0,"G","",""		,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""},"")
PutSx1(cPerg,"06","Grupo ate"			,""	,""	,"mv_ch6","C",04,0,0,"G","",""		,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""},"")
//U_XPutSx1(cPerg,"06","Considera ME?"	,""	,""	,"mv_ch3","N",90,0,0,"C","",""		,"","","MV_PAR06","Sim","","","","Nao","","","","","","","","","","","",{""},{""},{""},"")

Return

Static Function C2SQL(_cAlias, _cQuery)

C2CLOSE(_cAlias)

_cQuery := ChangeQuery(_cQuery)

DbUseArea(.T.,'TOPCONN',TCGenQry(,,_cQuery),_cAlias,.T.,.F.)

Return

Static Function C2CLOSE(_cAlias)

If Select(_cAlias) > 0
	DbSelectArea(_cAlias)
	DbCloseArea()
EndIf

Return


//Função que busca os PA´S que
//utilizam o produto
Static Function BuscaPA(xProduto)

Local _cQuery  := ""
Local _aProdPA := {}
Local _cNivel := '01'

_cQuery += "SELECT * FROM "+RetSqlName('SG1')+" SG1 "
_cQuery += "INNER JOIN "+RetSqlName('SB1')+" SB1 ON(B1_COD = G1_COD AND "+RetSqlCond('SB1')+" ) "
_cQuery += "WHERE G1_COMP = '"+xProduto+"' "
_cQuery += "AND "+RetSqlCond('SG1')+" "

If ( SELECT("QBPA") ) > 0
	dbSelectArea("QBPA")
	QBPA->(dbCloseArea())
EndIf

_cQuery := ChangeQuery(_cQuery)
TCQUERY _cQuery NEW ALIAS "QBPA"

dbSelectArea("QBPA")
QBPA->(dbGoTop())

While QBPA->(!eof())
	
	If QBPA->G1_NIV == '01'
		AADD(_aProdPA,{QBPA->G1_COD,QBPA->B1_DESC} )
	Else
		
		_cComp := QBPA->G1_COD
		
		//Sobe Niveis
		While _cNivel == '01'
			
			_cQuery := "SELECT * FROM "+RetSqlName('SG1')+" SG1 "
			_cQuery += "INNER JOIN "+RetSqlName('SB1')+" SB1 ON(B1_COD = G1_COD AND "+RetSqlCond('SB1')+" ) "
			_cQuery += "WHERE G1_COMP = '"+_cComp+"' "
			_cQuery += "AND "+RetSqlCond('SG1')+" "
			
			If ( SELECT("QBPAB") ) > 0
				dbSelectArea("QBPAB")
				QBPAB->(dbCloseArea())
			EndIf
			
			_cQuery := ChangeQuery(_cQuery)
			TCQUERY _cQuery NEW ALIAS "QBPAB"
			
			dbSelectArea("QBPAB")
			QBPAB->(dbGoTop())
			
			_cComp  :=  QBPAB->G1_COD
			_cnivel :=  QBPAB->G1_NIV
			
		EndDo
		
		AADD(_aProdPA,{QBPA->G1_COD,QBPA->B1_DESC} )
	Endif
	QBPA->(Dbskip())
	
Enddo


Return _aProdPA

//REVISAO 007
//Traz a data da primeira compra do PI
Static Function SmsDtComp(xCodP)

Local cQry := ""
Local cPriData := ""

cQry += "SELECT D1_EMISSAO,D1_COD FROM "+Retsqlname('SD1')+" "
cQry += "INNER JOIN "+Retsqlname('SF1')+" SF1 ON (D1_DOC+D1_SERIE = F1_DOC+F1_SERIE AND "+RetSqlCond('SF1')+" ) "
cQry += "WHERE D1_COD = '"+xCodP+"' AND "+RetSqlCond('SF1')+" "
cQry += "ORDER BY D1_EMISSAO

If ( SELECT("DTCOMP") ) > 0
	dbSelectArea("DTCOMP")
	DTCOMP->(dbCloseArea())
EndIf

cQry := ChangeQuery(cQry)
TCQUERY cQry NEW ALIAS "DTCOMP"

dbSelectArea("DTCOMP")
DTCOMP->(dbGoTop())

If DTCOMP->(!eof())
	cPriData := DTCOMP->D1_EMISSAO
Endif

cPriData := substr(cPriData,7,2)+'/'+substr(cPriData,5,2)+'/'+substr(cPriData,1,4)
//2015 12 30

Return cPriData


//REVISAO 000 - C2 CONSULTORIA - 02/12/2013 - 'Criacao'
//REVISAO 001 - FABRICIO EDUARDO RECHE - 08/01/2014 - 'Adicionada coluna de demanda dos ultimos seis meses'
//REVISAO 002 - MARCELO TADEU -
//REVISAO 003 - FABRICIO EDUARDO RECHE - 17/01/2014 - 'Corrigido a quantidade de pedido de venda, pois não considerava o kit'
//REVISAO 004 - MARCELO TADEU - 15/09/2014 - 'inclusos 04 novos campos e alterado o filtro de grupos'
//REVISAO 005 - MARCELO TADEU - 22/01/2015 - inclusão do estoque de segurança
//REVISAO 006 - LEANDRO SPILLER - 18/03/2015 - inclusão de colunas referentes a demanda mensal e grupo vendas
//REVISAO 007 - LEANDRO SPILLER - 25/03/2015 - alteração de diversos dados conforme planilha enviada por
//Email
//REVISAO 008 - LEANDRO SPILLER - 13/04/2015 - Alterado calculo de demanda 6 meses para serem os meses posteriores
// a database e para que demanda de 12 meses desconsiderar o mes atual.

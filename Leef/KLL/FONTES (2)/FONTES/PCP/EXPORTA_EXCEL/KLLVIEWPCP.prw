#INCLUDE "PROTHEUS.CH"
#include "TOTVS.CH"
#INCLUDE 'PROTHEUS.CH'
#Include 'TopConn.ch'
#Include "FileIo.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "TBICONN.CH"

STATIC lPCPREVATU	:= FindFunction('PCPREVATU')  .AND.  SuperGetMv("MV_REVFIL",.F.,.F.)

User Function KLLOPCRT
	Local cVends     := ""
	Local nQtBloq     := 0
	Local nPos       := 0
	Local MV_PAR10   := (date() - 720)
	local MV_PAR11   := lastday(date()+180,0)
	LOCAL dEntreg    := dDataBase
	LOCAL nQtLib      := 0
	LOCAL nTotLocal  := 0
	LOCAL nValdesc   := 0
	LOCAL nTFat      := 0
	LOCAL nImpLinha     := 0
	LOCAL nQtdven    := 0
	LOCAL nQtdent    := 0
	LOCAL nPrcven    := 0
	Private cAliasSC5 := ''
	Private oTempTable := Nil
	Private nNivel 		:= 0
	Private aRetOpe	:= {}
	Private cRevAtu	:= ''
	Private cFamPai := 'Campo Familia Pai'
	PRivate cTipoPai:= ''
	Private cSepCol := ';'
	cAliasSC5 := GetNextAlias()
	cVends         := ""
	cItem          := ""
	cProduto       := ""
	cDescricao     := ""
	nTotLocal    := 0
	nQtdVen        := 0
	nQtdEnt        := 0
	nQtLib        := 0
	nQtBloq        := 0
	nValDesc    := 0
	nPrcVen        := 0
	cOP            := ""
	cDescTab    := ""
	nImpLinha    := 0
	nTFat        := 0
	dEntreg        := dDataBAse
	dbSelectArea("SC6")
	dbSetOrder(1)
	cQuery := " SELECT DISTINCT SC6.C6_PRODUTO,SB1.B1_TIPO,SB1.B1_DESC "
	cQuery += " FROM "+RetSqlName("SC5")+" SC5 ,"+RetSqlName("SC6")+" SC6 ,"+RetSqlName("SF4")+" SF4 ,"+RetSqlName("SB1")+" SB1  "
	cQuery += " WHERE SC5.C5_FILIAL = '"+xFilial("SC5")+"' AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += " AND SC6.C6_FILIAL ='"+xFilial("SC6")+"'  "
	cQuery += " AND SC6.C6_NUM  = SC5.C5_NUM  "
	cQuery += " AND (SC6.C6_QTDVEN-SC6.C6_QTDENT) > 0   "
	cQuery += " AND SC6.C6_BLQ <> 'R ' "
	cQuery += " AND SC6.C6_ENTREG  >= '" + dtos(mv_par10) + "'  "
	cQuery += " AND SC6.C6_ENTREG  <= '" + dtos(mv_par11) + "' "
	cQuery += " AND SC6.D_E_L_E_T_ = ' '  "
	cQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SC6.C6_PRODUTO AND SB1.D_E_L_E_T_ = ' '  "
	cQuery += " AND SF4.F4_FILIAL ='"+xFilial("SF4")+"' "
	cQuery += " AND SF4.F4_CODIGO = SC6.C6_TES  "
	cQuery += " AND SF4.F4_DUPLIC = 'S'  "
	cQuery += " AND SF4.D_E_L_E_T_ = ' '  "
	cQuery += " GROUP BY SC6.C6_PRODUTO,SB1.B1_TIPO,SB1.B1_DESC "
	cQuery += " ORDER BY SC6.C6_PRODUTO "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC5,.T.,.T.)
	MEMOWRITE( "C:\temp\Query_matr700.sql",cQuery )
	Private cOPStr:=''
	aJaFoi:={}
	(cAliasSC5)->(DbGotop())
	Private cLiItem := ''
	Private cCabIni := ''
	cCabIni := 'Item pai' + cSepCol
	cCabIni += 'Descrição pai' + cSepCol
	cCabIni += 'Tipo_pai' + cSepCol
	cCabIni += 'Familia de produto_pai' + cSepCol
	cCabIni += 'Nivel' + cSepCol
	cCabIni += 'Componente' + cSepCol
	cCabIni += 'Descrição_componente' + cSepCol
	cCabIni += 'Tipo_componente' + cSepCol
	cCabIni += 'Familia de produto_pai' + cSepCol
	cCabIni += 'Qtd.Estrutura' + cSepCol
	cCabIni += 'Qtd.Total' + cSepCol
	cCabIni += 'Operação' + cSepCol
	cCabIni += 'Descricao' + cSepCol
	cCabIni += 'Cod.Recurso' + cSepCol
	cCabIni += 'Setup' + cSepCol
	cCabIni += 'Tempo'
	nConta	:= 1 
	While !((cAliasSC5)->(Eof()))  .and. nConta <=10
		cCodPrd  := (cAliasSC5)->(C6_PRODUTO)
		cTipoPai := (cAliasSC5)->(B1_TIPO)
		cB1CodFam:= Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodPrd , "B5_CODFAM"))
        cFamPai  := Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
		nPos:= aScan( aJaFoi,{|x| x == cCodPrd } )
		if nPos == 0
			aadd(aJaFoi,cCodPrd)
			if (cTipoB1$"PA%PI")
				PrcPAPI(cCodPrd)
			else
				cLiItLo := cCodPrd + cSepCol                     // 'Item pai' + cSepCol
				cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      // 'Descrição pai' + cSepCol
				cLiItLo += cTipoPai + cSepCol                     // 'Tipo_pai' + cSepCol
				cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += '0' + cSepCol                     // 'Nivel' + cSepCol
				cLiItLo += cCodPrd + cSepCol                     // 'Componente' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Descrição_componente' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Tipo_componente' + cSepCol
				cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += '1' + cSepCol                     // 'Qtd.Estrutura' + cSepCol
				cLiItLo += '1' + cSepCol                     // 'Qtd.Total' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Operação' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Descricao' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Cod.Recurso' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Setup' + cSepCol
				cLiItLo += '' + CRLF                     // 'Tempo'
				cLiItem += cLiItLo
			endif
		endif
		nconta++
		((cAliasSC5)->(DbSkip()))
	enddo
	cCabIni += CRLF + cLiItem
	MEMOWRITE( "C:\temp\ViewrMrp"+FWTimeStamp(1)+".csv",cCabIni )
return

Static function PrcPAPI(cProduto)
	Local nQuant      := 1
	cRevAtu := IIF(lPCPREVATU , PCPREVATU(cProduto), Posicione("SB1",1,xFilial("SB1") + cProduto , "B1_REVATU"))
	nNivel := 0
	LFMkPA(cProduto,nQuant,nNivel,cRevAtu)
Return

static function LFMkPA(zcProduto,znQuant,znNivel,zcRevEst)
	Local aAreaGer:=GETAREA()
	Local cAliasTmp:=GetNextAlias()
	Local oTempTable := NIL
	Private nEstru := 0
	cAliasTmp:="EsTMP"
	Estrut2(zcProduto, znQuant, @cAliasTmp, @oTempTable,.T.,.F.,.T.)
	dbSelectArea(cAliasTmp)
	(cAliasTmp)->(dbGotop())
	(cAliasTmp)->(dbSetOrder(0))
	(cAliasTmp)->(dbGotop())
	LFXpld(cAliasTmp)
	FimEstrut2(cAliasTmp,oTempTable)
	restarea(aAreaGer)
return


Static Function LFXpld(cAliasTmp)
	Local nReg 		  	:= 0
	Local nQuantItem  	:= 0
	Local Knx			:= 0
	Local cTempRet		:= ''
	Local cOPStr		:= ''
	(cAliasTmp)->(dbGotop())
		While !((cAliasTmp)->(Eof()))
			cTempRet:=''
			SG1->(dbGoto((cAliasTmp)->REGISTRO))
			nReg       := SG1->(Recno())
			nQuantItem := ((cAliasTmp)->QUANT)
			SB1->(dbSetOrder(1))
			SB1->(DbSeek(xFilial('SB1')+SG1->G1_COMP))
			cCodIte		:=SG1->G1_COMP
			cDescComp	:=SB1->B1_DESC
			cTipoB1		:=SB1->B1_TIPO
			cB1CodFam	:=Alltrim(Posicione("SB5",1,xFilial("SB5") + SG1->G1_COMP , "B5_CODFAM"))
    		cFamIte  	:= Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
			aRetOpe     := {}
			cOPStr:=''
			nPos:= aScan( aJaFoi,{|x| x == cCodIte } )
			if (cTipoB1$"PA%PI")
				nPos:= aScan( aJaFoi,{|x| x == cCodIte } )
				aRetOpe := LGgtRet((cAliasTmp)->COMP,(cAliasTmp)->COMP/*SG1->G1_COD,SG1->G1_COMP*/)
			endif
			SG1->(DbGoto(nReg))
			if len(aRetOpe) >0
				For Knx:=1  to len(aRetOpe)
					cLiItLo := cCodPrd + cSepCol                     // 'Item pai' + cSepCol
					cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      // 'Descrição pai' + cSepCol
					cLiItLo += cTipoPai + cSepCol                     // 'Tipo_pai' + cSepCol
					cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
					cLiItLo += cvaltochar(((cAliasTmp)->NIVEL)) + cSepCol                     // 'Nivel' + cSepCol
					cLiItLo += SG1->G1_COMP + cSepCol                     // 'Componente' + cSepCol
					cLiItLo += cDescComp + cSepCol                     // 'Descrição_componente' + cSepCol
					cLiItLo += cTipoB1 + cSepCol                     // 'Tipo_componente' + cSepCol
					cLiItLo += cFamIte + cSepCol                     // 'Familia de produto_pai' + cSepCol
					cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol                     // 'Qtd.Estrutura' + cSepCol
					cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol                     // 'Qtd.Total' + cSepCol
					cLiItLo += aRetOpe[Knx,4] + cSepCol                     // 'Operação' + cSepCol
					cLiItLo += aRetOpe[Knx,5] + cSepCol                     // 'Descricao' + cSepCol
					cLiItLo += aRetOpe[Knx,1] + cSepCol                     // 'Cod.Recurso' + cSepCol
					cLiItLo += aRetOpe[Knx,2] + cSepCol                     // 'Setup' + cSepCol
					cLiItLo += aRetOpe[Knx,3] + CRLF                     // 'Tempo'
					cLiItem += cLiItLo
				Next Knx
			else
				cLiItLo := cCodPrd + cSepCol                     // 'Item pai' + cSepCol
				cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      // 'Descrição pai' + cSepCol
				cLiItLo += cTipoPai + cSepCol                     // 'Tipo_pai' + cSepCol
				cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += ((cAliasTmp)->NIVEL) + cSepCol                     // 'Nivel' + cSepCol
				cLiItLo += SG1->G1_COMP + cSepCol                     // 'Componente' + cSepCol
				cLiItLo += cDescComp + cSepCol                     // 'Descrição_componente' + cSepCol
				cLiItLo += cTipoB1 + cSepCol                     // 'Tipo_componente' + cSepCol
				cLiItLo += cFamIte + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol                     // 'Qtd.Estrutura' + cSepCol
				cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol                     // 'Qtd.Total' + cSepCol
				cLiItLo += ' '  + cSepCol                     // 'Operação' + cSepCol
				cLiItLo += ' '  + cSepCol                     // 'Descricao' + cSepCol
				cLiItLo += ' '  + cSepCol                     // 'Cod.Recurso' + cSepCol
				cLiItLo += ' '  + cSepCol                     // 'Setup' + cSepCol
				cLiItLo += ' '  + CRLF                     // 'Tempo'
				cLiItem += cLiItLo
			endif
			(cAliasTmp)->(dbSkip())
		EndDo
return


Static Function LGgtRet(cPai,cComp)
	Local lRet		:=.T.
	Local aRetuR := {}
	Local aAreFc 	:= GETAREA()
	Local cRoteiro 	:= ''
	SB1->(dbSetOrder(1))
	IF SB1->(dbSeek(xFilial('SB1')+cPai))
		cRoteiro := SB1->B1_OPERPAD
	EndIf
	SG2->(dbSetOrder(1))
	IF !SG2->(dbSeek(xFilial('SG2')+cPai+cRoteiro)) .Or. Empty(cRoteiro)
		lRet := .F.
	EndIf
	if lRet
		While SG2->(!Eof()) .And. SG2->(G2_FILIAL) == xFilial("SG2") .And. SG2->G2_PRODUTO == cPai .And. SG2->G2_CODIGO == cRoteiro
			// VERIFICAR o G2_ATIVADO
			aadd(aRetuR,{ SG2->G2_RECURSO , ;
				alltrim(cvaltochar(SG2->G2_SETUP)), ;
				alltrim(cvaltochar(SG2->G2_TEMORI)), ;
				alltrim(cvaltochar(SG2->G2_OPERAC)), ;
				Alltrim(SG2->G2_DESCRI) })
			SG2->(DbSkip())
		EndDo
		ASORT(aRetuR, , , { | x,y | x[4] > y[4] } )  // PAra colocar em orde mdecrescente por operação.
	Endif
	restarea(aAreFc)
return(aRetuR)


//  	SELECT SC6.C6_NUM, SC6.C6_PRODUTO,SB1.B1_TIPO,SUM((SC6.C6_QTDVEN-SC6.C6_QTDENT)) C6_QTDVEN 
//  	 FROM SC5010 SC5 ,SC6010 SC6 ,SF4010 SF4 ,SB1010 SB1 ,,SG1010 SG1 
//  	 WHERE SC5.C5_FILIAL = '0101' AND SC5.D_E_L_E_T_ = ' ' 
//  	 AND SC6.C6_FILIAL ='0101' AND SC6.C6_NUM  = SC5.C5_NUM 
//  	 AND (SC6.C6_QTDVEN-SC6.C6_QTDENT) > 0  AND SC6.D_E_L_E_T_ = ' ' 
//  	 AND SB1.B1_FILIAL = '01' AND SB1.B1_COD = SC6.C6_PRODUTO AND SB1.D_E_L_E_T_ = ' ' 
//  	 AND SF4.F4_FILIAL ='01'
//  	 AND SF4.F4_CODIGO = SC6.C6_TES 
//  	 AND SF4.F4_DUPLIC = 'S' 
//  	 AND SF4.D_E_L_E_T_ = ' ' 
//  	 GROUP BY SC6.C6_NUM,SC6.C6_PRODUTO,SB1.B1_TIPO
//  	 ORDER BY SC6.C6_PRODUTO
//  
//  
//  
//  
//  	SELECT DISTINCT SC6.C6_PRODUTO,SB1.B1_TIPO,SB1.B1_DESC
//  	FROM SC5010 SC5 ,SC6010 SC6 ,SF4010 SF4 ,SB1010 SB1 
//  	WHERE SC5.C5_FILIAL = '0101' AND SC5.D_E_L_E_T_ = ' '
//  	AND SC6.C6_FILIAL ='0101' 
//  	AND SC6.C6_NUM  = SC5.C5_NUM 
//  	AND (SC6.C6_QTDVEN-SC6.C6_QTDENT) > 0  
//  	AND SC6.C6_BLQ <> 'R '
//  	AND SC6.D_E_L_E_T_ = ' ' 
//  	AND SB1.B1_FILIAL = '01' AND SB1.B1_COD = SC6.C6_PRODUTO AND SB1.D_E_L_E_T_ = ' ' 
//  	AND SF4.F4_FILIAL ='01'
//  	AND SF4.F4_CODIGO = SC6.C6_TES 
//  	AND SF4.F4_DUPLIC = 'S' 
//  	AND SF4.D_E_L_E_T_ = ' ' 
//  	GROUP BY SC6.C6_NUM,SC6.C6_PRODUTO,SB1.B1_TIPO
//  	ORDER BY SC6.C6_PRODUTO
//  



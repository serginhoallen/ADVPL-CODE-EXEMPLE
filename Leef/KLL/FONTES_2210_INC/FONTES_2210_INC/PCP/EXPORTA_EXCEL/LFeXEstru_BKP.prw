#include "TOTVS.CH"
#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "FileIo.ch"
STATIC lPCPREVATU	:= FindFunction('PCPREVATU')  .AND.  SuperGetMv("MV_REVFIL",.F.,.F.)
User Function LFeXStr(cProAcab)
	Local  cPerg   	:= PADR(("MTR820"),10," ")
//	Private aEscFil	:=u_zCCHFil()
	Private cPosPer	:= ''
	Private aRet 	:= {}
	Private aPeriod := {}
	Private cArqLog	:= "C:\"
	Private cArquivo:= 'C:\TEMP\EstruturaX.xml'
	Private wsheet  := "OP"
	Private ctable   := "PA"
	Private cNomeArq    := ""
	Private cRetJson
	Private oExcel
	Private lNegEstr:=GETMV("MV_NEGESTR")
	Default cProAcab := "-NOPA-"
	if cProAcab == "-NOPA-"
		if !Pergunte(cPerg, .T.)
			Return
		endif
	endif
	MsAguarde({|| lfEstrX(cProAcab)}, "Aguarde...", "Processando Registros...")
return

static function lfEstrX(cProAc)
	Local nRegTmp :=0
	Local nNivel   	:= 0
	Local cB1DesPRD:=''
	Default cProAc := "-NOPA-"
	Private aArray      := {}
	Private lItemNeg := GetMv("MV_NEGESTR") .And. mv_par11 == 1
	if cProAc == "-NOPA-"
		dbSelectArea("SC2")
		cAliasTop := GetNextAlias()
		cQuery := "SELECT SC2.C2_FILIAL, SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_ITEMGRD, SC2.C2_DATPRF, "
		cQuery += "SC2.C2_DATRF, SC2.C2_PRODUTO, SC2.C2_DESTINA, SC2.C2_PEDIDO, SC2.C2_ROTEIRO, SC2.C2_QUJE, "
		cQuery += "SC2.C2_PERDA, SC2.C2_QUANT, SC2.C2_DATPRI, SC2.C2_CC, SC2.C2_DATAJI, SC2.C2_DATAJF,SC2.C2_EMISSAO,  "
		cQuery += "SC2.C2_STATUS, SC2.C2_OBS, SC2.C2_TPOP, "
		cQuery += "SC2.R_E_C_N_O_  SC2RECNO FROM "+RetSqlName("SC2")+" SC2 WHERE "
		cQuery += "SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_=' ' AND "
		If	Upper(TcGetDb()) $ 'ORACLE,DB2,POSTGRES,INFORMIX'
			cQuery += "SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN || SC2.C2_ITEMGRD >= '" + AllTrim(mv_par01) + "' AND "
			cQuery += "SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN || SC2.C2_ITEMGRD <= '" + AllTrim(mv_par02) + "' AND "
		Endif
		cQuery += "SC2.C2_DATPRF BETWEEN '" + Dtos(mv_par03) + "' AND '" + Dtos(mv_par04) + "' "
		If mv_par08 == 2
			cQuery += "AND SC2.C2_DATRF = ' '"
		Endif
		cQuery += "ORDER BY SC2.C2_FILIAL, SC2.C2_DATPRF"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTop,.T.,.T.)
		aEval(SC2->(dbStruct()), {|x| If(x[2] <> "C" .And. FieldPos(x[1]) > 0, TcSetField(cAliasTop,x[1],x[2],x[3],x[4]),Nil)})
		count to nRegTMP
		//SetRegua(nRegTMP)
		if nRegTmp>0
			oExcel:=FWMsExcelEx():New()
			nAtual:=1
			dbSelectArea(cAliasTop)
			dBgOTOP()
			While !((cAliasTop)->(Eof()))
				MsProcTxt("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nRegTMP) + "...")
				If (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) < xFilial( 'SC2' )+mv_par01 .or. (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) > xFilial( 'SC2' )+mv_par02
					(cAliasTop)->(dbSkip())
					Loop
				EndIf
				nAtual++
				cProduto    := (cAliasTop)->C2_PRODUTO
				nQuant      := aSC2Sld(cAliasTop)
				wsheet  	:= "OP : " + (cAliasTop)->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)
				SB1->(DbSetorder(1))
				SB1->(dbSeek(xFilial("SB1")+cProduto))
				cB1DesPRD	:=SB1->B1_DESC
				ctable  	:= alltrim(cProduto)+ '-' +alltrim(cB1DesPRD)
				cRevEst := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
				LFMkPA(cProduto,nQuant,wsheet,ctable,nNivel,cRevEst)
				(cAliasTop)->(DbSkip())
				nAtual++
			enddo
			oExcel:Activate()
			oExcel:GetXMLFile(cArquivo)
			If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
				oExcel:=MsExcel():New()
				oExcel:WorkBooks:Open(cArquivo)
				oExcel:SetVisible(.T.)
				oExcel:Destroy()
			else
				MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
			EndIf
			Freeobj(oExcel)
		endif
	else
		oExcel:=FWMsExcelEx():New()
		cProduto    := cProAc
		nQuant      := 1
		wsheet  	:= "PREVISAO QTD= 1"
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+cProduto)
		cB1DesPRD	:=SB1->B1_DESC
		ctable  	:= cProduto+ ' ' +alltrim(cB1DesPRD)
		cRevEst := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
		LFMkPA(cProduto,nQuant,wsheet,ctable,nNivel,cRevEst)
		oExcel:Activate()
		oExcel:GetXMLFile(cArquivo)
		If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
			oExcel:=MsExcel():New()
			oExcel:WorkBooks:Open(cArquivo)
			oExcel:SetVisible(.T.)
			oExcel:Destroy()
		else
			MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
		EndIf
		Freeobj(oExcel)
	endif
	(cAliasTop)->(dbCloseArea())
return(lret)


static function LFMkPA(zcProduto,znQuant,zwsheet,zctable,znNivel,zcRevEst)
	oExcel:AddworkSheet(wsheet)
	oExcel:AddTable(wsheet,ctable)
	oExcel:AddColumn(wsheet,ctable,'Componente'		,1,1)  // 1
	oExcel:AddColumn(wsheet,ctable,'Nivel'			,1,1)  // 2
	oExcel:AddColumn(wsheet,ctable,'Descrição'		,1,1)  // 2
	oExcel:AddColumn(wsheet,ctable,'Qtd.Estrutura'	,3,2)  // 3
	oExcel:AddColumn(wsheet,ctable,'Qtd.Total'		,3,2)  // 4
	oExcel:AddColumn(wsheet,ctable,'Estoque(SB2)'	,3,2)  // 6
	oExcel:AddColumn(wsheet,ctable,'A Endereçar'	,3,2)  // 7
	oExcel:AddColumn(wsheet,ctable,'Status'			,1,1)  // 7
	oExcel:SetCelBold(.T.)
	oExcel:SetCelFont('Arial')
	oExcel:SetCelUnderLine(.T.)
	oExcel:SetCelSizeFont(10)
	oExcel:SetCelFrColor("#FFFFFF")
	oExcel:SetCelBgColor("#008000")
	MR225ExplG(zcProduto,znQuant,znNivel,RetFldProd(SB1->B1_COD,"B1_OPC"),IIf(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),zcRevEst)
return

Static Function MR225ExplG(cProduto,nQuantPai,nNivel,cOpcionais,nQtdBase,cRevisao)
	Local nReg 		  := 0
	Local nQuantItem  := 0
	Local nPrintNivel := 0
	Local cAteNiv     := "999"
	Local cRevEst	  := ''
	SG1->(DbSetorder(1))
	SG1->(dbSeek(xFilial("SG1")+cProduto))
	While !(SG1->(Eof())) .And. SG1->(G1_FILIAL+G1_COD) == xFilial('SG1')+cProduto
		nReg       := SG1->(Recno())
		nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
		SB1->(dbSetOrder(1))
		SB1->(DbSeek(xFilial('SB1')+SG1->G1_COMP))
		cDescComp:=SB1->B1_DESC
		cRevEst := IIF(lPCPREVATU , PCPREVATU(SB1->B1_COD), SB1->B1_REVATU )
		dbSelectArea('SG1')
		If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
			If (lNegEstr .Or. (!lNegEstr .And. QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))
				nPrintNivel:=IIf(nNivel>17,17,nNivel-2)
				SG1->(DbSeek(xFilial('SG1')+SG1->(G1_COMP)))
				If Found()
					MR225ExplG(SG1->G1_COMP,nQuantItem,nNivel+1,cOpcionais,IIf(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),cRevEst)
				EndIf
				SG1->(dbGoto(nReg))
				aQTDB1:=SB1PST(SG1->G1_COMP)
				xColuna:={}
				aadd(xColuna,SG1->G1_COMP)
				aadd(xColuna,Space(nPrintNivel)+StrZero(nNivel,3))
				aadd(xColuna,cDescComp)
				aadd(xColuna,SG1->G1_QUANT)
				aadd(xColuna,nQuantItem)
				aadd(xColuna,aQTDB1[1,1])
				aadd(xColuna,aQTDB1[1,2])
				aadd(xColuna,aQTDB1[1,3])
				oExcel:AddRow(wsheet,ctable,xColuna)
			EndIf
		EndIf
		SG1->(dbSkip())
	EndDo
return

static  Function SB1PST(cCodB1,cCodLoc)
	Local lLocal   := .F.
	Local cStatus  := ''
	Local nQtdSB2  := 0
	Local nQtdSBK  := 0
	Local nQtdSBJ  := 0
	Local nQtdSDA  := 0
	Local aAreaSld := GetArea()
	Local aItemB1 :={}
	local nRegSB2 := 0 
	Default  cCodLoc := ''
	lLocal := iif(!Empty(cCodLoc),.T.,.F.)
	cAliasSB2 := GetNextAlias()
	cQuery := "SELECT SB2.*,SB2.R_E_C_N_O_ RECNOSB2 "
	cQuery +=   "FROM " + RetSqlName("SB2")	+ " SB2 (NOLOCK) "
	cQuery +=  "WHERE SB2.B2_FILIAL = '"	+ xFilial('SB2')	+ "' AND "
	cQuery +=       " SB2.B2_COD = '"		+ cCodB1		 	+ "' AND "
	if lLocal
		cQuery +=       " SB2.B2_LOCAL = '"	+ cCodLoc			+ "' AND "
	endif
	cQuery +=       " SB2.D_E_L_E_T_ = ' ' "
	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB2,.F.,.T.)
	aTamSB2 := TamSX3("B2_QATU")
	TcSetField( cAliasSB2, "B2_QATU","N", aTamSB2[1],aTamSB2[2] )
	aTamSB2 := TamSX3("B2_QFIM")
	TcSetField( cAliasSB2, "B2_QFIM","N", aTamSB2[1],aTamSB2[2] )
	
	(cAliasSB2)->(DbGotop())
	count to nRegSB2
	dbSelectArea(cAliasSB2)
	dBgOTOP()
	
	if nRegSB2<=0 
		aadd(aItemB1,{0,0,"Sem Estoque"})
	endif
	Do While !((cAliasSB2)->(Eof()))
		If (cAliasSB2)->B2_COD <> cCodB1
			(cAliasSB2)->(dbSkip())
			Loop
		EndIf
		// Processa somente produtos nos locais informados
		if lLocal
			If (cAliasSB2)->B2_LOCAL <> cCodLoc
				(cAliasSB2)->(dbSkip())
				Loop
			EndIf
		endif
		// Verificar se utiliza Rastro ou Localizacao
		lRastro   := Rastro((cAliasSB2)->B2_COD)
		lLocaliza := Localiza((cAliasSB2)->B2_COD)
		// Processa somente se o produto possuir controle de endereco ou lote
		//If !lLocaliza .And. !lRastro
		//	(cAliasSB2)->(dbSkip())
		//	Loop
		//EndIf
		// Nao processar produto Mao-de-Obra
		If IsProdMod((cAliasSB2)->B2_COD)
			(cAliasSB2)->(dbSkip())
			Loop
		EndIf
		nQtdSB2 :=  (cAliasSB2)->B2_QATU
		If lRastro
			dbSelectArea('SB8')
			dbSetOrder(3)
			lQuery    := .T.
			cAliasSB8 := GetNextAlias()
			cQuery := "SELECT B8_SALDO "
			cQuery +=   "FROM " + RetSqlName("SB8") + " SB8 (NOLOCK) "
			cQuery +=  "WHERE SB8.B8_FILIAL = '"      + xFilial('SB8') 			+ "' AND "
			cQuery +=       " SB8.B8_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
			cQuery +=       " SB8.B8_LOCAL = '"       + (cAliasSB2)->B2_LOCAL	+ "' AND "
			cQuery +=       " SB8.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSB8,.F.,.T.)
			TcSetField( cAliasSB8, "B8_SALDO","N", aTamSB8[1],aTamSB8[2] )
			dbSelectArea(cAliasSB8)
			Do While !Eof() .And. IIf(lQuery,.T.,B8_FILIAL + B8_PRODUTO + B8_LOCAL == cSeek)
				nQtdSBJ += (cAliasSB8)->B8_SALDO
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSB8)
				dbCloseArea()
			EndIf
		EndIf
		nQtdSDA:=0
		If lLocaliza
			dbSelectArea('SBF')
			dbSetOrder(2)
			lQuery    := .T.
			cAliasSBF := GetNextAlias()
			cQuery := "SELECT BF_QUANT "
			cQuery +=   "FROM " + RetSqlName("SBF") + " SBF (NOLOCK) "
			cQuery +=  "WHERE SBF.BF_FILIAL = '"      + xFilial('SBF') 			+ "' AND "
			cQuery +=       " SBF.BF_PRODUTO = '"     + (cAliasSB2)->B2_COD    + "' AND "
			cQuery +=       " SBF.BF_LOCAL = '"       + (cAliasSB2)->B2_LOCAL  + "' AND "
			cQuery +=       " SBF.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSBF,.F.,.T.)
			TcSetField( cAliasSBF, "BF_QUANT","N", aTamSBF[1],aTamSBF[2] )
			dbSelectArea(cAliasSBF)
			Do While !Eof() .And. IIf(lQuery,.T.,BF_FILIAL + BF_PRODUTO + BF_LOCAL == cSeek)
				nQtdSBK += (cAliasSBF)->BF_QUANT
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSBF)
				dbCloseArea()
			EndIf
			dbSelectArea('SDA')
			dbSetOrder(1)
			lQuery    := .T.
			cAliasSDA := GetNextAlias()
			cQuery := "SELECT DA_SALDO "
			cQuery +=   "FROM " + RetSqlName("SDA") + " SDA (NOLOCK) "
			cQuery +=  "WHERE SDA.DA_FILIAL = '"      + xFilial('SDA')			+ "' AND "
			cQuery +=       " SDA.DA_PRODUTO = '"     + (cAliasSB2)->B2_COD		+ "' AND "
			cQuery +=       " SDA.DA_LOCAL = '"       + (cAliasSB2)->B2_LOCAL	+ "' AND "
			cQuery +=       " SDA.D_E_L_E_T_ = ' ' "
			cQuery:=ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSDA,.F.,.T.)
			TcSetField( cAliasSDA, "DA_SALDO","N", aTamSDA[1],aTamSDA[2] )
			dbSelectArea(cAliasSDA)
			Do While !Eof() .And. IIf(lQuery,.T.,SDA->DA_FILIAL + SDA->DA_PRODUTO + SDA->DA_LOCAL == cSeek)
				If QtdComp((cAliasSDA)->DA_SALDO) > QtdComp(0)
					nQtdSDA += (cAliasSDA)->DA_SALDO
				EndIf
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSDA)
				dbCloseArea()
			EndIf
		EndIf
		// Posiciona na tabela SB1
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(xFilial('SB1')+(cAliasSB2)->B2_COD)
		// Verifica o Status da Conferencia de Saldos
		cStatus := 'OK'
		If lLocaliza .And. lRastro
			If QtdComp(nQtdSB2)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2)==QtdComp(nQtdSBJ) .And. QtdComp(nQtdSDA)==QtdComp(0)
				cStatus := 'OK'
			ElseIf QtdComp(nQtdSDA) > QtdComp(0)
				cStatus := 'SDA=PENDENTE'
			ElseIf QtdComp(nQtdSB2)<>QtdComp(nQtdSBK) .And. QtdComp(nQtdSB2)<>QtdComp(nQtdSBJ)
				cStatus := 'SB2xSBFxSB8'
			ElseIf QtdComp(nQtdSB2)<>QtdComp(nQtdSBK)
				cStatus := 'SB2xSBF'
			ElseIf QtdComp(nQtdSB2)<>QtdComp(nQtdSBJ)
				cStatus := 'SB2xSB8'
			EndIf
		ElseIf lLocaliza
			If QtdComp(nQtdSB2)==QtdComp(nQtdSBK) .And. QtdComp(nQtdSDA)==QtdComp(0)
				cStatus := 'OK'
			ElseIf QtdComp(nQtdSDA) > 0
				cStatus := 'SDA=PENDENTE'
			Else
				cStatus := 'SB2xSBF'
			EndIf
		ElseIf lRastro
			If nQtdSB2 == nQtdSBJ
				cStatus := 'OK'
			Else
				cStatus := 'SB2xSB8'
			EndIf
		EndIf

		// Impressao do item
		// aadd(aItemB1,{(cAliasSB2)->B2_COD,;
			// (cAliasSB2)->B2_LOCAL,;
			// IIf(RetFldProd(SB1->B1_COD,"B1_LOCALIZ")=='S',"SIM","NAO"),;
			// IIf(SB1->B1_RASTRO=='L',"LOTE",IIf(SB1->B1_RASTRO=='S',"SUBLOTE","NAO")),;
			// nQtdSB2,;
			// nQtdSB2,;
			// nQtdSDA,;
			// nQtdSBJ,;
			// cStatus)

		aadd(aItemB1,{nQtdSB2,nQtdSDA,cStatus})



		//" FL PRODUTO                                    | AMZ    | CONTROLE | CONTROLE     |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE |         QUANTIDADE | STATUS    "
		//"                                               |        | ENDERECO | LOTE/SUBLOTE |             FISICA |       POR ENDERECO |        A ENDERECAR |   POR LOTE/SUBLOTE |           "
		//  123456789012 | 123456789012345678901234567890 | 123456 | 12345678 | 1234567890   | 123456789012345678 | 123456789012345678 | 123456789012345678 | 123456789012345678 | 1234567890
		//  1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678
		//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17
		dbSelectArea(cAliasSB2)
		dbSkip()
	EndDo
	(cAliasSB2)->(dbCloseArea())
	restarea(aAreaSld)
REturn(aItemB1)

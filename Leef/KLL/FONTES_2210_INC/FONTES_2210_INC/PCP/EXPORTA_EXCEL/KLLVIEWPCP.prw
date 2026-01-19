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


User Function KLLOPCRT
	Local cVends     := ""
	Local nQtBloq     := 0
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
	Local aRet     := {}
	Local aParamBox   := {}
	Local oSay := NIL // CAIXA DE DIÁLOGO GERADA
	Private lPCPREVATU	:= FindFunction('PCPREVATU')  .AND.  SuperGetMv("MV_REVFIL",.F.,.F.)
	Private cAliasSC5 := ''
	Private oTempTable := Nil
	Private nNivel 		:= 0
	Private aRetOpe	:= {}
	Private cRevAtu	:= ''
	Private cFamPai := 'Campo Familia Pai'
	PRivate cTipoPai:= ''
	Private cSepCol := ';'
	Private lExpCsv := .F.
	Private nRegSC5 := 0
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
	aAdd(aParamBox ,{3,"Saida via :",1,{"CSV - Arquivo","VIEW - (tabela)'MRPKLL'"},70,"",.F.})
	If ParamBox(aParamBox ,"Saida de Dados" ,aRet)
		if  MV_PAR01 == 1
			lExpCsv := .T.
		endif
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
		count to nRegSC5
		(cAliasSC5)->(DbGotop())
		Private nConta := 0
		Private cLiItem := ''
		Private cCabIni := ''
		Private cAliasMRP := ''
		Private cTextPad := "Aguarde! Estruturas em PV, Gerando "+iif(lExpCsv,"Arquivo CSV","ViewTable MRPKLL")+" ...."
		// MsgRun("Aguarde! Estruturas em PV, Gerando "+iif(lExpCsv,"Arquivo CSV","ViewTable MRPKLL")+" ....", "Exporta Estruturas em Pedidos de Venda",{|| iif(lExpCsv,EXPCSV(),EXPTAB()) })
		// MsgRun("Aguarde! Estruturas em PV, Gerando "+iif(lExpCsv,"Arquivo CSV","ViewTable MRPKLL")+" ....", "Exporta Estruturas em Pedidos de Venda",{|| iif(lExpCsv,EXPCSV(),EXPTAB()) })
		// GERA A TELA DE PROCESSAMENTO
		FwMsgRun(NIL, {|oSay| RodaRot(oSay)}, "Exporta Estruturas em Pedidos de Venda", cTextPad)
		(cAliasSC5)->(DbCloseArea())
	EndIf
return


User Function SCHVW01(aParam)
	Local cVends     := ""
	Local nQtBloq     := 0
	Local MV_PAR10   := (date() - 720)
	local MV_PAR11   := lastday(date()+180,0)
	LOCAL dEntreg    := date()
	LOCAL nQtLib      := 0
	LOCAL nTotLocal  := 0
	LOCAL nValdesc   := 0
	LOCAL nTFat      := 0
	LOCAL nImpLinha     := 0
	LOCAL nQtdven    := 0
	LOCAL nQtdent    := 0
	LOCAL nPrcven    := 0
	Local aTabelas := { "SC5,SC6,SB1,SF4,SC2,SG1,SG2" }
	RPCSetType(3)  //Nao consome licensas
	RpcSetEnv( aParam[1], aParam[2], /*Usuário*/, /*Senha*/, "PCP", "SCHVW01", aTabelas )
	Private cAliasSC5 := ''
	Private lPCPREVATU	:= FindFunction('PCPREVATU')  .AND.  SuperGetMv("MV_REVFIL",.F.,.F.)
	Private oTempTable := Nil
	Private nNivel 		:= 0
	Private aRetOpe	:= {}
	Private cRevAtu	:= ''
	Private cFamPai := 'Campo Familia Pai'
	PRivate cTipoPai:= ''
	Private cSepCol := ';'
	Private lExpCsv := .F.
	Private nRegSC5 := 0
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
	dEntreg        := date()
	lExpCsv := .T.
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
	count to nRegSC5
	(cAliasSC5)->(DbGotop())
	Private nConta := 0
	Private cLiItem := ''
	Private cCabIni := ''
	Private cAliasMRP := ''
	Private cTextPad := ""
	RodaRot()
	(cAliasSC5)->(DbCloseArea())
	RpcClearEnv()
return




// FUNÇÃO PARA ALTERAÇÃO DA MENSAGEM
Static Function RodaRot(oSay)
	Default oSay := Nil
	if lExpCsv
		EXPCSV(@oSay)
	else
		EXPTAB(@oSay)
	endif
Return (NIL)

static function EXPTAB(oSay)
	Local nPos       := 0
	cAliasMRP := OPENMRPK()
	(cAliasMRP)->(DbGotop())
	nConta:=1
	While !((cAliasSC5)->(Eof())) //.and. nConta <=1
		cCodPrd  	:= (cAliasSC5)->(C6_PRODUTO)
		cTipoPai 	:= (cAliasSC5)->(B1_TIPO)

// 		cCodPrd  	:= padr('1099095X74', LEN(sb1->b1_cod))
// 		cTipoPai 	:= Posicione("SB1",1,xFilial("SB1") + cCodPrd , "B1_TIPO")

//		cB1CodFam	:= Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodPrd , "B5_CODFAM"))
//		cFamPai  	:= Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
		cFamPai:=''
		cB1CodFam:=''
		SB5->(Dbsetorder(1))
		if SB5->(Dbseek(xFilial("SB5") + cCodPrd))
			cB1CodFam:= SB5->B5_CODFAM
			// cB1CodFam	:=	Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodIte , "B5_CODFAM"))
			SX5->(Dbsetorder(1))
			if SX5->(Dbseek(xFilial("SX5") + '0B' + cB1CodFam))
				//cFamIte  	:= 	Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
				cFamPai  	:= 	SX5->X5_DESCRI
			endif
		endif

		nPos		:= aScan( aJaFoi,{|x| x == cCodPrd } )
		if !(Isblind())
			oSay:SetText("Estrutura : " +cCodPrd + " ( "+alltrim(cvaltochar(nConta))+"/"+alltrim(cvaltochar(nRegSC5))+") ") // ALTERA O TEXTO CORRETO
			ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
		endif
		if nPos == 0
			aadd(aJaFoi,cCodPrd)
			if (cTipoPai$"PA%PI")
				PrcPAPI(cCodPrd,cTipoPai,1)
			else
				if 	RecLock(cAliasMRP,.T.)
					(cAliasMRP)->(ITEPAI)  :=  cCodPrd                      // 'Item pai'
					(cAliasMRP)->(DESCPA)  :=  (cAliasSC5)->(B1_DESC)       // 'Descrição pai'
					(cAliasMRP)->(TIPPAI)  :=  cTipoPai                     // 'Tipo_pai'
					(cAliasMRP)->(FAMPAI)  :=  cFamPai                      // 'Familia de produto_pai'
					(cAliasMRP)->(NIVEL)   :=  '0000'                  	  	// 'Nivel'
					(cAliasMRP)->(ITEFIL)  :=  cCodPrd                      // 'Componente'
					(cAliasMRP)->(DESCFI)  :=  ''                      		// 'Descrição_componente'
					(cAliasMRP)->(TIPFIL)  :=  ''                      		// 'Tipo_componente'
					(cAliasMRP)->(FAMCMP)  :=  cFamPai                      // 'Familia de produto_pai'
					(cAliasMRP)->(QUANTE)  :=  1                      		// 'Qtd.Estrutura'
					(cAliasMRP)->(QUANTT)  :=  1                      		// 'Qtd.Total'
					MSUnlock()
				endif
			endif
		endif
		nConta++
		((cAliasSC5)->(DbSkip()))
	enddo
	(cAliasMRP)->(DbCloseArea())
return


static function EXPCSV(oSay)
	Local nPos       := 0
	cCabIni := 'Item pai' + cSepCol												// 01 'Item pai' + cSepCol
	cCabIni += 'Descrição pai' + cSepCol										// 02 'Descrição pai' + cSepCol
	cCabIni += 'Tipo_pai' + cSepCol												// 03 'Tipo_pai' + cSepCol
	cCabIni += 'Familia de produto_pai' + cSepCol								// 04 'Familia de produto_pai' + cSepCol
	cCabIni += 'Nivel' + cSepCol												// 05 'Nivel' + cSepCol
	cCabIni += 'Componente' + cSepCol											// 06 'Componente' + cSepCol
	cCabIni += 'Descrição_componente' + cSepCol									// 07 'Descrição_componente' + cSepCol
	cCabIni += 'Tipo_componente' + cSepCol										// 08 'Tipo_componente' + cSepCol
	cCabIni += 'Familia de produto_pai' + cSepCol								// 09 'Familia de produto_pai' + cSepCol
	cCabIni += 'Qtd.Estrutura' + cSepCol										// 10 'Qtd.Estrutura' + cSepCol
	cCabIni += 'Qtd.Total' + cSepCol											// 11 'Qtd.Total' + cSepCol
	cCabIni += 'Operação' + cSepCol												// 12 'Operação' + cSepCol
	cCabIni += 'Descricao' + cSepCol											// 13 'Descricao' + cSepCol
	cCabIni += 'Cod.Recurso' + cSepCol											// 14 'Cod.Recurso' + cSepCol
	cCabIni += 'Setup' + cSepCol												// 15 'Setup' + cSepCol
	cCabIni += 'Tempo'                                       					// 16 'Tempo'
	nConta	:= 1
	While !((cAliasSC5)->(Eof())) // .and. nConta <=1
		cCodPrd  := (cAliasSC5)->(C6_PRODUTO)
		cTipoPai := (cAliasSC5)->(B1_TIPO)
		// cCodPrd  	:= padr('1099095X74', LEN(sb1->b1_cod))
		// cTipoPai 	:= Posicione("SB1",1,xFilial("SB1") + cCodPrd , "B1_TIPO")

		// cB1CodFam:= Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodPrd , "B5_CODFAM"))
		// cFamPai  := Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
		cFamPai:=''
		cB1CodFam:=''
		SB5->(Dbsetorder(1))
		if SB5->(Dbseek(xFilial("SB5") + cCodPrd))
			cB1CodFam:= SB5->B5_CODFAM
			// cB1CodFam	:=	Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodIte , "B5_CODFAM"))
			SX5->(Dbsetorder(1))
			if SX5->(Dbseek(xFilial("SX5") +'0B' + cB1CodFam))
				//cFamIte  	:= 	Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
				cFamPai  	:= 	SX5->X5_DESCRI
			endif
		endif

		if !(Isblind())
			oSay:SetText("Estrutura : " +cCodPrd + " ( "+alltrim(cvaltochar(nConta))+"/"+alltrim(cvaltochar(nRegSC5))+") ") // ALTERA O TEXTO CORRETO
			ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
			else
				Conout("Estrutura : " +cCodPrd + " ( "+alltrim(cvaltochar(nConta))+"/"+alltrim(cvaltochar(nRegSC5))+") ")
		endif
		nPos:= aScan( aJaFoi,{|x| x == cCodPrd } )
		if nPos == 0
			aadd(aJaFoi,cCodPrd)
			if (cTipoPai$"PA%PI")
				PrcPAPI(cCodPrd,cTipoPai,1)
			else
				cLiItLo := cCodPrd + cSepCol                     // 'Item pai' + cSepCol
				cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      // 'Descrição pai' + cSepCol
				cLiItLo += cTipoPai + cSepCol                     // 'Tipo_pai' + cSepCol
				cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += '00000' + cSepCol                     // 'Nivel' + cSepCol
				cLiItLo += cCodPrd + cSepCol                     // 'Componente' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Descrição_componente' + cSepCol
				cLiItLo += '' + cSepCol                     // 'Tipo_componente' + cSepCol
				cLiItLo += cFamPai + cSepCol                     // 'Familia de produto_pai' + cSepCol
				cLiItLo += '1' + cSepCol                     // 'Qtd.Estrutura' + cSepCol
				cLiItLo += '1' + cSepCol                     // 'Qtd.Total' + cSepCol
				cLiItLo += ' ' + cSepCol                     // 'Operação' + cSepCol
				cLiItLo += ' ' + cSepCol                     // 'Descricao' + cSepCol
				cLiItLo += ' ' + cSepCol                     // 'Cod.Recurso' + cSepCol
				cLiItLo += ' ' + cSepCol                     // 'Setup' + cSepCol
				cLiItLo += ' ' + CRLF                     // 'Tempo'
				cLiItem += cLiItLo
			endif
		endif
		nconta++
		((cAliasSC5)->(DbSkip()))
	enddo
	cCabIni += CRLF + cLiItem
	cArqNoExt:= "ViewrMrp"+FWTimeStamp(1)
	cArqDest:= '\CPROVA\'+ cArqNoExt+".csv"
	cArqPasta:=   '\PCPSAF\'+ cArqNoExt+".csv"
	cNomZip := '\CPROVA\'+ cArqNoExt+".zip"
	MEMOWRITE(cArqPasta,cCabIni )
	if!(isBlind())
		// cArqDir := cGetFile(,"Selecione o Diretório para salvar o arquivo CSV",1,"C:\Temp\",.F.,nOR( GETF_LOCALHARD, GETF_RETDIRECTORY),.F.)
		MEMOWRITE(cArqDest,cCabIni )
		if !(empty(cArqDest)) .and. file(cArqDest)
			aDadosMail:= {}
			if (leefzip(cArqDest,cNomZip))
				aadd(aDadosMail,cNomZip)
			else
				aadd(aDadosMail,"Problemas ao gerar ZIP !")
			endif
			EnvMail( .T., '', aDadosMail )
		endif
	ENDIF
Return


Static function PrcPAPI(cProduto,cTipPrc,nQuant)
	default nQuant      := 1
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
		nReg       	:= ((cAliasTmp)->REGISTRO)
		SG1->(dbGoto(nReg))
		nQuantItem 	:= ((cAliasTmp)->QUANT)
		nQuantAnt 	:= ((cAliasTmp)->QUANT)
		cCodIte		:=	SG1->G1_COMP
		SB1->(dbSetOrder(1))
		SB1->(DbSeek(xFilial('SB1')+cCodIte))
		cDescComp	:=	SB1->B1_DESC
		cTipoB1		:=	SB1->B1_TIPO
		cFamIte:=''
		cB1CodFam:=''
		SB5->(Dbsetorder(1))
		if SB5->(Dbseek(xFilial("SB5") + cCodIte))
			cB1CodFam:= SB5->B5_CODFAM
			// cB1CodFam	:=	Alltrim(Posicione("SB5",1,xFilial("SB5") + cCodIte , "B5_CODFAM"))
			SX5->(Dbsetorder(1))
			if SX5->(Dbseek(xFilial("SX5") + '0B' +  cB1CodFam))
				//cFamIte  	:= 	Posicione("SX5",1,xFilial("SX5")+"0B"+cB1CodFam,"X5_DESCRI")
				cFamIte  	:= 	SX5->X5_DESCRI
			endif
		endif
		aRetOpe     := 	{}
		cOPStr:=''
		nPos:= aScan( aJaFoi,{|x| x == cCodIte } )
		if (cTipoB1$"PA%PI")
			nPos	:= aScan( aJaFoi,{|x| x == cCodIte } )
			aRetOpe := LGgtRet((cAliasTmp)->COMP,(cAliasTmp)->COMP/*SG1->G1_COD,cCodIte*/)
		endif
		if len(aRetOpe) >0
			For Knx:=1  to len(aRetOpe)
				IF lExpCsv
					cLiItLo := cCodPrd + cSepCol                     		// 01 'Item pai' + cSepCol
					cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      		// 02 'Descrição pai' + cSepCol
					cLiItLo += cTipoPai + cSepCol                     		// 03 'Tipo_pai' + cSepCol
					cLiItLo += cFamPai + cSepCol                     		// 04 'Familia de produto_pai' + cSepCol
					cLiItLo += cvaltochar(((cAliasTmp)->NIVEL)) + cSepCol   // 05  'Nivel' + cSepCol
					cLiItLo += SG1->G1_COMP + cSepCol                     	// 06 'Componente' + cSepCol
					cLiItLo += cDescComp + cSepCol                     		// 07 'Descrição_componente' + cSepCol
					cLiItLo += cTipoB1 + cSepCol                     		// 08 'Tipo_componente' + cSepCol
					cLiItLo += cFamIte + cSepCol                     		// 09 'Familia de produto_pai' + cSepCol
					IF kNX == 1
						cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol                     // 10 'Qtd.Estrutura' + cSepCol
						cLiItLo += alltrim(cvaltochar((cAliasTmp)->QUANT)) + cSepCol                // 11 'Qtd.Total' + cSepCol
					else
						cLiItLo += '' + cSepCol                     								// 10 'Qtd.Estrutura' + cSepCol
						cLiItLo += '' + cSepCol                     								// 11 'Qtd.Total' + cSepCol
					endif
					cLiItLo += aRetOpe[Knx,4] + cSepCol                     //  12  'Operação' + cSepCol
					cLiItLo += aRetOpe[Knx,5] + cSepCol                     //  13  'Descricao' + cSepCol
					cLiItLo += aRetOpe[Knx,1] + cSepCol                     //  14  'Cod.Recurso' + cSepCol
					cLiItLo += aRetOpe[Knx,2] + cSepCol                     //  15  'Setup' + cSepCol
					cLiItLo += aRetOpe[Knx,3] + CRLF                     	//  16  'Tempo'
					cLiItem += cLiItLo

				else
					if 	RecLock(cAliasMRP,.T.)
						(cAliasMRP)->(ITEPAI)  := cCodPrd
						(cAliasMRP)->(DESCPA)  := (cAliasSC5)->(B1_DESC)
						(cAliasMRP)->(TIPPAI)  := cTipoPai
						(cAliasMRP)->(FAMPAI)  := cFamPai
						(cAliasMRP)->(NIVEL)   := cvaltochar(((cAliasTmp)->NIVEL))
						(cAliasMRP)->(ITEFIL)  := SG1->G1_COMP
						(cAliasMRP)->(DESCFI)  := cDescComp
						(cAliasMRP)->(TIPFIL)  := cTipoB1
						(cAliasMRP)->(FAMCMP)  := cFamIte
						IF kNX == 1
							(cAliasMRP)->(QUANTE)  := SG1->G1_QUANT
//							(cAliasMRP)->(QUANTT)  := (SG1->G1_QUANT*nQuantItem)
							(cAliasMRP)->(QUANTT)  := ((cAliasTmp)->QUANT)
						ENDIF
						(cAliasMRP)->(OPERAC)  := aRetOpe[Knx,4]
						(cAliasMRP)->(DESCOP)  := aRetOpe[Knx,5]
						(cAliasMRP)->(RECURS)  := aRetOpe[Knx,1]
						(cAliasMRP)->(SETUP)   := val(aRetOpe[Knx,2])
						(cAliasMRP)->(TEMPO)   := val(aRetOpe[Knx,3])
						MSUnlock()
					endif
				endif
			Next Knx
		else
			if lExpCsv
				cLiItLo := cCodPrd + cSepCol                     				// 01 'Item pai' + cSepCol
				cLiItLo += (cAliasSC5)->(B1_DESC) + cSepCol      				// 02 'Descrição pai' + cSepCol
				cLiItLo += cTipoPai + cSepCol                    				// 03 'Tipo_pai' + cSepCol
				cLiItLo += cFamPai + cSepCol                     				// 04 'Familia de produto_pai' + cSepCol
				cLiItLo += ((cAliasTmp)->NIVEL) + cSepCol        				// 05 'Nivel' + cSepCol
				cLiItLo += SG1->G1_COMP + cSepCol                				// 06 'Componente' + cSepCol
				cLiItLo += cDescComp + cSepCol                   				// 07 'Descrição_componente' + cSepCol
				cLiItLo += cTipoB1 + cSepCol                     				// 08 'Tipo_componente' + cSepCol
				cLiItLo += cFamIte + cSepCol                     				// 09 'Familia de produto_pai' + cSepCol
				cLiItLo += alltrim(cvaltochar(SG1->G1_QUANT)) + cSepCol         // 10 'Qtd.Estrutura' + cSepCol
				cLiItLo += alltrim(cvaltochar((cAliasTmp)->QUANT)) + cSepCol    // 11 'Qtd.Total' + cSepCol
				cLiItLo += ' '  + cSepCol                     					// 12 'Operação' + cSepCol
				cLiItLo += ' '  + cSepCol                     					// 13 'Descricao' + cSepCol
				cLiItLo += ' '  + cSepCol                     					// 14 'Cod.Recurso' + cSepCol
				cLiItLo += ' '  + cSepCol                     					// 15 'Setup' + cSepCol
				cLiItLo += ' '  + CRLF                        					// 16 'Tempo'
				cLiItem += cLiItLo

			else
				if 	RecLock(cAliasMRP,.T.)
					(cAliasMRP)->(ITEPAI)  := cCodPrd
					(cAliasMRP)->(DESCPA)  := (cAliasSC5)->(B1_DESC)
					(cAliasMRP)->(TIPPAI)  := cTipoPai
					(cAliasMRP)->(FAMPAI)  := cFamPai
					(cAliasMRP)->(NIVEL)   := cvaltochar(((cAliasTmp)->NIVEL))
					(cAliasMRP)->(ITEFIL)  := SG1->G1_COMP
					(cAliasMRP)->(DESCFI)  := cDescComp
					(cAliasMRP)->(TIPFIL)  := cTipoB1
					(cAliasMRP)->(FAMCMP)  := cFamIte
					(cAliasMRP)->(QUANTE)  := SG1->G1_QUANT
					(cAliasMRP)->(QUANTT)  := ((cAliasTmp)->QUANT)
					MSUnlock()
				endif
			endif
		ENDIF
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





//       	???????????????????????????????????????
//       	???????????????????????????????????????
//       	??Fun?o   ?Estrut2  ?Autor ?Rodrigo de A. Sartorio?Data ?04/02/99 ??
//       	???????????????????????????????????????
//       	??Descri?o?Faz a explosao de uma estrutura a partir do SG1            ??
//       	???????????????????????????????????????
//       	??Sintaxe  ?Estrut(ExpC1,ExpN1,ExpC2,ExpC3)                            ??
//       	???????????????????????????????????????
//       	??arametros?ExpC1 = Codigo do produto a ser explodido                  ??
//       	??         ?ExpN1 = Quantidade a ser explodida                         ??
//       	??         ?ExpC2 = Alias do arquivo de trabalho                       ??
//       	??         ?ExpC3 = Nome do arquivo criado                             ??
//       	??         ?ExpL1 = Monta a Estrutura exatamente como se ve na tela    ??
//       	???????????????????????????????????????
//       	??bserva?o?Como e uma funcao recursiva precisa ser criada uma variavel??
//       	??         ?private nEstru com valor 0 antes da chamada da fun?o.     ??
//       	???????????????????????????????????????
//       	??Uso      ?GENERICO                                                   ??
//       	???????????????????????????????????????
//       	???????????????????????????????????????
//       */
//       Function Estrut2(cProduto,nQuant,cAliasEstru,oTempTable,lAsShow,lPreEstru,lVldData,lVldRev,lVlOpc)
//       	LOCAL nRegi:=0,nQuantItem:=0
//       	LOCAL aCampos:={},aTamSX3:={},lAdd:=.F.
//       	LOCAL nRecno
//       	LOCAL cCodigo,cComponente,cTrt,cGrOpc,cOpc
//       	DEFAULT lPreEstru  := .F.
//       	DEFAULT oTempTable := NIL
//       	DEFAULT lVldData   := .T.
//       	DEFAULT lVldRev    := .T.
//       	DEFAULT lVlOpc    := .T.
//       
//       	cAliasEstru:=IF(cAliasEstru == NIL,"ESTRUT",cAliasEstru)
//       	nQuant:=IF(nQuant == NIL,1,nQuant)
//       	lAsShow:=IF(lAsShow==NIL,.F.,lAsShow)
//       	nEstru++
//       	If nEstru == 1
//       		// Cria arquivo de Trabalho
//       		AADD(aCampos,{"NIVEL","C",6,0})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_COD","G1_COD"))
//       		AADD(aCampos,{"CODIGO","C",aTamSX3[1],0})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_COMP","G1_COMP"))
//       		AADD(aCampos,{"COMP","C",aTamSX3[1],0})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_QUANT","G1_QUANT"))
//       		AADD(aCampos,{"QUANT","N",Max(aTamSX3[1],18),aTamSX3[2]})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_TRT","G1_TRT"))
//       		AADD(aCampos,{"TRT","C",aTamSX3[1],0})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_GROPC","G1_GROPC"))
//       		AADD(aCampos,{"GROPC","C",aTamSX3[1],0})
//       		aTamSX3:=TamSX3(If(lPreEstru,"GG_OPC","G1_OPC"))
//       		AADD(aCampos,{"OPC","C",aTamSX3[1],0})
//       		// NUMERO DO REGISTRO ORIGINAL
//       		AADD(aCampos,{"REGISTRO","N",14,0})
//       
//       		oTempTable := FWTemporaryTable():New( cAliasEstru )
//       		oTempTable:SetFields( aCampos )
//       		oTempTable:AddIndex("INDICE1", {"NIVEL","CODIGO","COMP","TRT"} )
//       		oTempTable:Create()
//       	EndIf
//       
//       	dbSelectArea(If(lPreEstru,"SGG","SG1"))
//       	dbSetOrder(1)
//       	dbSeek(xFilial()+cProduto)
//       	While !Eof() .And. If(lPreEstru,GG_FILIAL+GG_COD,G1_FILIAL+G1_COD) == xFilial()+cProduto
//       		nRegi:=Recno()
//       		cCodigo    :=If(lPreEstru,GG_COD,G1_COD)
//       		cComponente:=If(lPreEstru,GG_COMP,G1_COMP)
//       		cTrt       :=If(lPreEstru,GG_TRT,G1_TRT)
//       		cGrOpc     :=If(lPreEstru,GG_GROPC,G1_GROPC)
//       		cOpc       :=If(lPreEstru,GG_OPC,G1_OPC)
//       		If cCodigo != cComponente
//       			lAdd:=.F.
//       			If !(&(cAliasEstru)->(dbSeek(StrZero(nEstru,6)+cCodigo+cComponente+cTrt))) .Or. (lAsShow)
//       				nQuantItem:=ExplEstr(nQuant,nil,nil,nil,nil,lPreEstru,,,,,,lVldData,lVlOpc,,lVldRev)
//       				IF nQuantItem != 0
//       					RecLock(cAliasEstru,.T.)
//       					Replace NIVEL    With StrZero(nEstru,6)
//       					Replace CODIGO   With cCodigo
//       					Replace COMP     With cComponente
//       					Replace QUANT    With nQuantItem
//       					Replace TRT      With cTrt
//       					Replace GROPC    With cGrOpc
//       					Replace OPC      With cOpc
//       					Replace REGISTRO With If(lPreEstru,SGG->(Recno()),SG1->(Recno()))
//       					MsUnlock()
//       					lAdd:=.T.
//       				EndIf
//       				dbSelectArea(If(lPreEstru,"SGG","SG1"))
//       			EndIf
//       			//??????????????????????????
//       			//?Verifica se existe sub-estrutura                ?
//       			//??????????????????????????
//       			nRecno:=Recno()
//       			IF dbSeek(xFilial()+cComponente)
//       				cCodigo:=If(lPreEstru,GG_COD,G1_COD)
//       				If nQuantItem != 0
//       					Estrut2(cCodigo,nQuantItem,cAliasEstru,@oTempTable,lAsShow,lPreEstru,lVldData,lVldRev,lVlOpc)
//       					nEstru --
//       				EndIf
//       			Else
//       				MsGoto(nRecno)
//       				If !(&(cAliasEstru)->(dbSeek(StrZero(nEstru,6)+cCodigo+cComponente+cTrt))) .Or. (lAsShow.And.!lAdd)
//       					nQuantItem:=ExplEstr(nQuant,nil,nil,nil,nil,lPreEstru,,,,,,lVldData,lVlOpc,,lVldRev)
//       					If nQuantItem != 0
//       						RecLock(cAliasEstru,.T.)
//       						Replace NIVEL    With StrZero(nEstru,6)
//       						Replace CODIGO   With cCodigo
//       						Replace COMP     With cComponente
//       						Replace QUANT    With nQuantItem
//       						Replace TRT      With cTrt
//       						Replace GROPC    With cGrOpc
//       						Replace OPC      With cOpc
//       						Replace REGISTRO With If(lPreEstru,SGG->(Recno()),SG1->(Recno()))
//       						MsUnlock()
//       					EndIf
//       					dbSelectArea(If(lPreEstru,"SGG","SG1"))
//       				EndIf
//       			Endif
//       		EndIf
//       		MsGoto(nRegi)
//       		dbSkip()
//       	Enddo
//       Return NIL
//       
//       /*
//       ???????????????????????????????????????
//       ???????????????????????????????????????
//       ??Fun?o   ?imEstrut2?Autor ?Rodrigo de A. Sartorio?Data ?04/02/99 ??
//       ???????????????????????????????????????
//       ??Descri?o?Encerra arquivo utilizado na explosao de uma estrutura     ??
//       ???????????????????????????????????????
//       ??Sintaxe  ?FimEstrut2(ExpC1,ExpC2)                                    ??
//       ???????????????????????????????????????
//       ??arametros?ExpC1 = Alias do Arquivo de Trabalho                       ??
//       ??         ?ExpC2 = Nome do Arquivo de Trabalho                        ??
//       ???????????????????????????????????????
//       ??Uso      ?GENERICO                                                   ??
//       ???????????????????????????????????????
//       ???????????????????????????????????????
//       */
//       Function FimEstrut2(cAliasEstru,oTempTable)
//       	cAliasEstru:=IF(cAliasEstru == NIL,"ESTRUT",cAliasEstru)
//       	dbSelectArea(cAliasEstru)
//       	If ValType(oTempTable) != Nil .And. ValType(oTempTable) != "U"
//       		oTempTable:Delete()
//       	EndIf
//       Return





Static Function OPENMRPK()
	Local 	cNewAlias 	:= 'MRPKLL'
	Local 	cTarget	 	:= 	'MRPKLL'
	Local	aStru		:=	{}
	Local 	lBack		:=.t.
	Local  nVez 		:= 	0
	Private aCampo 		:= 	{"B1_COD" ,"B1_DESC","B1_TIPO","B1_DESC","NIVEL","G1_COMP","B1_DESC","B1_TIPO","B1_DESC","G1_QUANT","G1_QUANT","G2_OPERAC","G2_DESCRI","G2_RECURSO","G2_SETUP","G2_TEMORI"}
	Private aNomeCmp	:= 	{"ITEPAI" ,"DESCPA" ,"TIPPAI" ,"FAMPAI" ,"NIVEL","ITEFIL" ,"DESCFI" ,"TIPFIL" ,"FAMCMP" ,"QUANTE"  ,"QUANTT"  ,"OPERAC"   ,"DESCOP"   ,"RECURS"    ,"SETUP"   ,"TEMPO"}
	Private aExtra 		:= 	{}
	Private aIndBoxK 	:= {}
	AADD(aExtra,{"NIVEL","C",6,0})
	If ! MsFile(cTarget)
		For nVez := 1 to len(aCampo)
			cCampo:=aCampo[nVez]
			cFieldX3 := GetSX3Cache(cCampo, "X3_CAMPO")
			If ! Empty(cFieldX3)
				cTipoX3    := GetSX3Cache(cFieldX3, "X3_TIPO")
				aTamX3     := TamSX3(cFieldX3)
				aAdd(aStru, {aNomeCmp[nVez],cTipoX3,aTamX3[1],aTamX3[2]})
			else
				nPos := aScan( aEXTRA,{|x| x[1] == cCampo } )
				if nPos >0
					aAdd(aStru, aEXTRA[nPos])
				endif
			endif
		Next
		If ( lBack := MsCreate(cTarget, aStru, 'TOPCONN' )) //  MSCreate( cTarget, aStru ))
			Conout("Arquivo "+cTarget+" criado.")
		EndIf
	EndIf
	dbUseArea( .T., 'TOPCONN', cTarget, cNewAlias, .F., .F. )
	//(cNewAlias)->(DbZap()) ??? Não funcionou
	(cNewAlias)->(__dbZap())   // 31/08/23
	dbSelectArea( cNewAlias )
// 	For nA := 1 To Len( aIndBoxK )
// 		INDEX ON &(aIndBoxK[nA]) TO (cNewAlias+StrZero(nA,2))
// 	Next nA
Return(cNewAlias)




Static Function EnvMail( lManual, cMsg, aDadosMail )

	Local oServer
	Local oMessage
	Local cPopAddr  := GETMV( "ES_POP3") 	    // Endereco do servidor POP3
	Local cSMTPAddr := GETMV( "ES_SMTP") 	    // Endereco do servidor SMTP
	Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
	Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
	Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
	Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
	Local lSSL      := GETMV( "MV_RELTLS")  	// Usa SSL
	Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
	Local lAuth     := GETMV( "MV_RELAUTH")     // Usa Autenticação SMTP
	Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
	Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
	Local cAssunto	:= "PCP - VIEW_PV_PA em "+dtoc(date())
	Local cDestin	:= 'daniel.ribas@safholland.com.br'
	Local cCopia	:= 'luiza.pessette@produttare.com.br'
	Local cBcc		:= "assis@leef.com.br"
	default lManual := !(isblind())
	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )
	oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)
	// Define o Timeout SMTP
	If oServer:SetSMTPTimeout(nSMTPTime) != 0
		IIF( lManual, Alert( "Não foi possível setar o timeout" ), NIL )
		Return( .F. )
	EndIf
	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
		IIF( lManual, Alert( "Erro na conexão no servidor" ), NIL )
		oServer:smtpDisconnect()
		Return( .F. )
	EndIf

	// Realiza autenticacao no servidor
	If lAuth
		nErr := oServer:smtpAuth(cUser, cPass)
		If nErr <> 0
			IIF( lManual, Alert( "Erro na Autenticação SMTP no servidor" ), NIL )
			oServer:smtpDisconnect()
			Return( .F. )
		EndIf
	EndIf
	cMsg:= MontaMsg( aDadosMail[1] )
	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsg
	If oMessage:AttachFile( aDadosMail[1] ) < 0
		IIF( lManual, Alert( "Não foi possível anexar o arquivo " + aDadosMail[ 1 ] ), NIL )
		//Return( .F. )
	EndIf

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	If nErr <> 0
		IIF( lManual, Alert( "Não foi possível enviar o e-mail." ), NIL )
		oServer:smtpDisconnect()
		Return( .F. )
	EndIf

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return( .T. )


Static Function MontaMsg( cArqEnv )

	Local cMensagem := ""
	cMensagem += '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> '
	cMensagem += '<html> '
	cMensagem += '<head> '
	cMensagem += '  <meta content="text/html; charset=ISO-8859-1" http-equiv="content-type"> '
	cMensagem += '  <title>PCP - Estruturas de PA em Pedidos de Venda</title> '
	cMensagem += '</head> '
	cMensagem += '<body> '
	cMensagem += '<br> '
	cMensagem += 'Email com a geração do arquivo CSV - View de Produção dos Pedidos de Vendas .'
	cMensagem += '<br> '
	cMensagem += 'Arquivo CSV-> <b>' + cArqEnv + ' </b> '
	cMensagem += '<br> '
	cMensagem += '<br> '
	cMensagem += '<br> '
	cMensagem += 'E-mail enviado automaticamente, favor não responder. <br> '
	cMensagem += '<br> '
	cMensagem += 'Processado em ' + DtoC( Date() ) + ' às ' + Time() + ' hr '
	cMensagem += '<br> '
	cMensagem += '</body> '
	cMensagem += '</html> '
Return(cMensagem)


static Function leefzip(aFileOri,cFileZip)
	local aFiles := {}
	Local lRet := .T.
	if Valtype(aFileOri)  == 'C'
		aadd(aFiles,aFileOri)
	elseif Valtype(aFileOri)  == 'A'
		aFiles :=aFileOri
	else
		lRet := .F.
	endif
	if lRet
		nret := FZip(cFileZip,afiles,'\CPROVA\')
		if nret!=0
			conout("Não foi possível criar o arquivo zip")
			lRet := .F.
		else
			conout("Arquivo zip criado com sucesso")
		endif
	endif
Return(lRet)

#Include 'Protheus.ch'
                       

//user function mac001
//   dbselectarea("SCR")
   //dbsetorder(1)
   //dbseek(xFilial("SCR")+"PC009942")
   //U_AprovPdfPcEMail()
   //alert("Fteito")
//return .t.   
   

User Function AprovPdfPcEMail

	Local lContinua := .F.
	Local cPedido   := alltrim(SCR->CR_NUM)
	// Alert("cPedido SCR = "+ cPedido + " Vindo da "+FUNNAME())
	if "MATA121" $ FUNNAME()
		// Alert("cPedido SC& = "+ cPedido + " Vindo da "+FUNNAME())
	   cPedido:= SC7->C7_NUM
	endif    
    //Alert("cPedido  = "+ cPedido)
	beginTran()
//		dbSelectArea('SCR')
//		dbSetOrder(1)
//
//		If dbSeek(xFilial('SCR') + 'PC' + cPedido)
//
//			While !SCR->(Eof()) .and. SCR->CR_TIPO = 'PC' .and. allTrim(SCR->CR_NUM) = cPedido
//
//				recLock('SCR',.F.)
//				SCR->CR_ENVMAIL := 'S'
//				msUnlock()
//
//				dbSelectArea('SCR')
//				dbSkip()
//
//			Enddo
//
//		Endif

	   /*	dbSelectArea('SX5')
		dbSetOrder(1)

		recLock('SX5',.T.)

		SX5->X5_FILIAL  := xFilial('SX5')
		SX5->X5_TABELA  := 'PO'
		SX5->X5_CHAVE   := cPedido
		SX5->X5_DESCRI  := 'Email de aprovacao do pedido enviado dia ' + dToC(Date())
		SX5->X5_DESCSPA := 'Email de aprovacao do pedido enviado dia ' + dToC(Date())
		SX5->X5_DESCENG := 'Email de aprovacao do pedido enviado dia ' + dToC(Date())

		msUnLock()         */    
		
		dbSelectArea('SC7')
		dbSetOrder(1)

		If dbSeek(xFilial('SC7') + cPedido)

			maFisEnd()
			IniFisPC(SC7->C7_NUM,,,'')

			maFisIniLoad(1)

			lContinua := MontaPDF()

			maFisEnd()

		Endif

		//If !lContinua
		//	disarmTransaction()
		//Endif

	endTran()

Return

Static Function IniFisPC(cPedido,cItem,cSequen,cFiltro)

	Local aArea    := getArea()
	Local aAreaSC7 := SC7->(getArea())
	Local cValid   := ''
	Local nPosRef  := 0
	Local nItem    := 0
	Local cItemDe  := IIf(cItem == Nil,'',cItem)
	Local cItemAte := IIf(cItem == Nil,Repl('Z',Len(SC7->C7_ITEM)),cItem)
	Local cRefCols := ''

	Default cSequen := ''
	Default cFiltro := ''

	dbSelectArea('SC7')
	dbSetOrder(1)

	If dbSeek(xFilial("SC7")+cPedido+cItemDe+Alltrim(cSequen))

		maFisEnd()

		maFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,'F','N','R',{})

		While !Eof() .AND. SC7->C7_FILIAL + SC7->C7_NUM == xFilial('SC7') + cPedido .and. SC7->C7_ITEM <= cItemAte .and. (Empty(cSequen) .or. cSequen == SC7->C7_SEQUEN)

			/* Nao processar os Impostos se o item possuir residuo eliminado */
			If &cFiltro
				dbSelectArea('SC7')
				dbSkip()
				Loop
			EndIf

			/* Inicia a Carga do item nas funcoes MATXFIS */
			nItem++

			maFisIniLoad(nItem)

			dbSelectArea('SX3')
			dbSetOrder(1)

			If dbSeek('SC7')

				While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == 'SC7'
                   IF (SX3->X3_CAMPO <> "C7_OPER")
   
					   cValid := strTran(Upper(SX3->X3_VALID),' ','')
					   cValid := strTran(cValid,"'",'"')

					   If 'MAFISREF' $ cValid

						   nPosRef  := aT('MAFISREF("',cValid) + 10
						   cRefCols := Substr(cValid,nPosRef,AT('","MT120",',cValid)-nPosRef )

						// Carrega os valores direto do SC7.
						   maFisLoad(cRefCols,&('SC7->'+ SX3->X3_CAMPO),nItem)

					   EndIf
                   Endif
				   dbSelectArea('SX3')
				   dbSkip()

				Enddo

			Endif

			maFisEndLoad(nItem,2)

			dbSelectArea('SC7')
			dbSkip()

		Enddo

	EndIf

	restArea(aAreaSC7)
	restArea(aArea)

Return

Static Function MontaPDF()

	Local aAreaSM0 := SM0->(GetArea())
	Local aAnexo   := {}
	Local cAnexo   := ''
	Local cArqLoc  := ''
	Local cSrvPdf  := '\pdf\'

	Private oPrint
	Private oFonte09
	Private oFonte10
	Private oFonte12
	Private oFonte12N
	Private cNomePdf  := 'PC_' + dToS(Date()) + '_' + strTran(time(),':','') + '.pdf'
	Private cObs      := ''
	Private nLin      := 0
	Private nLimEsq   := 0
	Private nLimRig   := 0
	Private nLimInf   := 0
	Private nTotal    := 0
	Private nTotMerc  := 0
	Private cPara     := ''  
	Private c7num     := SC7->C7_NUM
	Private cAssunto  := 'Pedido ' + SC7->C7_NUM + ' aprovado'
	Private cMsg      := 'Prezado fornecedor, você está recebendo no arquivo anexo o PDF do pedido de compra ' + SC7->C7_NUM + '.'

	makeDir(cSrvPdf)
	makeDir('c:/temp')

	/*           tFont():New(    cName,uPar2,nHeight,uPar4,lBold,uPar6,uPar7,uPar8,uPar9,lUnderline,lItalic) */
	oFonte09  := tFont():New('RaLEWAY',     ,      9,     ,  .F.,     ,     ,     ,     ,          ,       )
	oFonte10  := tFont():New('RaLEWAY',     ,     12,     ,  .F.,     ,     ,     ,     ,          ,       )
	oFonte12  := tFont():New('RaLEWAY',     ,     12,     ,  .F.,     ,     ,     ,     ,          ,       )
	oFonte12N := tFont():New('RaLEWAY',     ,     12,     ,  .T.,     ,     ,     ,     ,          ,       )

	/*        FWMsPrinter():New(cFilePrintert,nDevice,lAdjustToLegacy,cPathInServer,lDisabeSetup ,lTReport,oPrintSetup,cPrinter,lServer,lPDFAsPNG,lRaw,lViewPDF,nQtdCopy)*/
	oPrint := FWMSPrinter():New(     cNomePdf,      6,            .T.,      cSrvPdf,          .T.,        ,           ,        ,    .F.,      .F.,    ,     .F.,        )

	//oPrint:cPathPDF := cSrvPdf
	oPrint:cPathPDF := 'c:/temp/'
	oPrint:setLandscape() //Landscape = Paisagem, Portrait = Retrato
	oPrint:setPaperSize(9) //( 9 = a4 )
	oPrint:startPage()

	nLin    := 150
	nLimEsq := 100
	nLimRig := 2950
	nLimInf := oPrint:nPageHeight - 100

	/*     Box(nRow,   nCol,nBottom, nRight,cPixel)*/
	oPrint:Box(nLin,nLimEsq,nLimInf,nLimRig)

	Comprador()

	nLin := 150

	nLin := NumPedido()

	nLin := Fornecedor()

	nLin := CabecItem()

	nLin := Itens()

	If nlin >= 1601

		oPrint:EndPage()
		oPrint:startPage()

		nLin    := 150

		/*     Box(nRow,   nCol,nBottom, nRight,cPixel)*/
		oPrint:Box(nLin,nLimEsq,nLimInf,nLimRig)

		Comprador()

		nLin := 150

		nLin := NumPedido()

		nLin := Fornecedor()

	Endif

	nLin := Desconto()

	nLin := Entrega()

	nLin := DadosPedido()

	oPrint:EndPage()
	oPrint:Preview()

	cpyT2S(oPrint:cPathPdf + cNomePdf,cSrvPdf,.T.)

	cAnexo  := cSrvPdf + subStr(allTrim(oPrint:cFileName),1,Len(allTrim(oPrint:cFileName))-3) + 'pdf'

	aAdd(aAnexo,{cAnexo})

	/*EnvMail(cPara,cAssunto,cMsg,cCc,cCco,aAnexo,cDe)*/
	aRet := u_EnvMail(cPara,cAssunto,cMsg, '',  '',aAnexo)

	If !aRet[1]
		conout('PdfPcEMail - ' + aRet[2])
		Alert("Erro ao enviar E-mail " +chr(13)+chr(10)+ cPara + chr(13)+chr(10)+ aRet[2]) 
	else	
  	   aAreaSC7 := SC7->(getArea())
	   dbselectarea("SC7")
	   dbsetorder(1)
	   dbseek(xfilial("SC7")+c7num)
	   do while !eof() .and. c7num==sc7->c7_num
	      reclock("SC7",.f.)
	      sc7->c7_envmail:=.t.
	      msunlock()
          dbselectarea("SC7")
	      dbskip()
	   enddo
       restArea(aAreaSC7)
	Endif
	fErase(cAnexo)
	// fErase(cArqLoc)
	restArea(aAreaSM0)
Return aRet[1]

Static Function Comprador()

	Local cCepPict  := pesqPict('SA2','A2_CEP')
	Local cCgcPict  := pesqPict('SA2','A2_CGC')
	Local cEmpresa  :=  allTrim(SM0->M0_NOMECOM)
	Local cEndereco := allTrim(SM0->M0_ENDENT)
	Local cCep      := Transform(SM0->M0_CEPENT,cCepPict) + ' - ' + allTrim(SM0->M0_CIDENT) + ' - ' + allTrim(SM0->M0_ESTENT)
	Local cTel      := left(SM0->M0_TEL_PO,15)
	Local cFax      := left(SM0->M0_FAX_PO,15)
	Local cCGC      := Transform(SM0->M0_CGC,cCgcPict)
	Local cIE       := InscrEst()
	Local nLinIni := nLin

	nLin += 50

	oPrint:Say(nLin,0150,cEmpresa ,oFonte12)
	nLin += 50

	oPrint:Say(nLin,0150,cEndereco,oFonte12)
	nLin += 50

	oPrint:Say(nLin,0150,'CEP: ' + cCep,oFonte12)
	nLin += 50

	oPrint:Say(nLin,0150,'FONE: ' + cTel,oFonte12)
	oPrint:Say(nLin,0650,'FAX: ' + cFax ,oFonte12)
	nLin += 50

	oPrint:Say(nLin,0150,'CNPJ/CPF: ' + cCGC,oFonte12)
	oPrint:Say(nLin,0650,'I.E.: ' + cIE     ,oFonte12)
	nLin += 50

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)
	oPrint:Line(nLinIni,nLimRig/2,nLin,nLimRig/2)

Return

Static Function NumPedido()

	nLin += 40

	oPrint:Say(nLin,nLimRig/2 + 050,'PEDIDO DE COMPRAS',oFonte12N)

	oPrint:Say(nLin,nLimRig/2 + 500,c7num,oFonte12N)   // 14/4/20 - Assis -  era SC7->C7_NUM

	nLin += 40

	oPrint:Line(nLin,nLimRig/2,nLin,nLimRig)

Return nLin

Static Function Fornecedor()

	dbSelectArea('SA2')
	dbSetOrder(1)

	If dbSeek(xFilial('SA2') + SC7->C7_FORNECE + SC7->C7_LOJA)

		cPara := SA2->A2_EMAIL + ';' + usrRetMail(SC7->C7_USER)
        
		nLin += 40

		oPrint:Say(nLin,nLimRig/2 + 050,allTrim(SA2->A2_NOME) + ' - ' + SA2->A2_COD + ' - ' + SA2->A2_LOJA  + '    ' + 'I.E.: ' + SA2->A2_INSCR,oFonte12)
		nLin += 50

		oPrint:Say(nLin,nLimRig/2 + 050,allTrim(SA2->A2_END) + ' -  ' + SA2->A2_BAIRRO,oFonte12)
		nLin += 50

		oPrint:Say(nLin,nLimRig/2 + 050,allTrim(SA2->A2_MUN) + ' - ' + SA2->A2_EST + '   CEP: ' + SA2->A2_CEP,oFonte12)
		oPrint:Say(nLin,nLimRig/2 + 600,'CNPJ/CPF: ' + SA2->A2_CGC,oFonte12)
		nLin += 50

		oPrint:Say(nLin,nLimRig/2 + 050,'FONE: ' + SA2->A2_TEL,oFonte12)
		oPrint:Say(nLin,nLimRig/2 + 600,'FAX: '  + SA2->A2_FAX,oFonte12)
		nLin += 50

	Endif

Return nLin

Static Function CabecItem()

	nLin += 40

	GridCabec()

	oPrint:Say(nLin,0120,'Item',oFonte12N)
	oPrint:Say(nLin,0280,'Produto',oFonte12N)
	oPrint:Say(nLin,0590,'Descrição do Material',oFonte12N)
	oPrint:Say(nLin,1050,'NCM',oFonte12N)
	oPrint:Say(nLin,1230,'UM',oFonte12N)
	oPrint:Say(nLin,1400,'Quantidade',oFonte12N)
	oPrint:Say(nLin,1700,'Valor Unitário',oFonte12N)
	oPrint:Say(nLin,2000,'IPI%',oFonte12N)
	oPrint:Say(nLin,2180,'Valor Total',oFonte12N)
	oPrint:Say(nLin,2420,'Entrega',oFonte12N)
	//oPrint:Say(nLin,2480,'C.C.',oFonte12N)
	oPrint:Say(nLin,2750,'S.C.',oFonte12N)

	nLin += 40

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

Return nLin

Static Function Itens()

	Local cPictQuant := pesqPict('SC7','C7_QUANT')
	Local cPictPreco := pesqPict('SC7','C7_PRECO')
	Local cPictIpi   := pesqPict('SC7','C7_IPI')
	Local cPictTotal := pesqPict('SC7','C7_TOTAL')
	Local nPrd       := 0
	Local nInicio    := 0
	Local nLinPrd    := 0
	Local nCountReg  := 0
	Local aAreaSB1   := getarea()

	nInicio := nLin

	cCount := "select isnull(count(*),0) contagem from ( "

	cQuery := "select * from " + retSqlName('SC7') + " where C7_FILIAL = '" + xFilial('SC7') + "' and C7_NUM = '" + SC7->C7_NUM + "' and D_E_L_E_T_ <> '*'"

	memoWrite('c:/Temp/r1P1MontTrab_count.txt',cCount + cQuery + ' ) tmpcount')

	dbUseArea(.T.,'TOPCONN',tcGenQry(,,cCount + cQuery + ' ) tmpcount'),'TMPCNT',.T.,.T.)

	dbSelectArea('TMPCNT')

	If !TMPCNT->(Eof())
		nCountReg := TMPCNT->contagem
	Endif

	dbSelectArea('TMPCNT')
	dbCloseArea()

	memoWrit('c:/Temp/PdfPcEMail.txt',cQuery)

	dbUseArea(.T.,'TOPCONN',tcGenQry(,,cQuery),'TMPSC7',.T.,.T.)

	dbSelectArea('TMPSC7')
	dbGoTop()

	nItem := 0

	While !TMPSC7->(Eof())

		If nLin >= 2230

			oPrint:EndPage()
			oPrint:startPage()

			nLin    := 150

			/*     Box(nRow,   nCol,nBottom, nRight,cPixel)*/
			oPrint:Box(nLin,nLimEsq,nLimInf,nLimRig)

			Comprador()

			nLin := 150

			nLin := NumPedido()

			nLin := Fornecedor()

			nLin := CabecItem()

		Endif
		
		nTotal += TMPSC7->C7_TOTAL
		
		If	!(alltrim(TMPSC7->C7_OBS)	$	cObs)
			cObs	+=	Alltrim(TMPSC7->C7_OBS)	+	CRLF
		EndIf
		
		nItem++
		
		cDescProd := allTrim(TMPSC7->C7_DESCRI)
		
		nLin += 40

		aAreaSB1 := SB1->(getarea())
		dbSelectArea('SB1')
		dbSetOrder(1)
		If dbSeek(xFilial('SB1')+TMPSC7->C7_PRODUTO)
		   cNcm := SB1->B1_POSIPI
		EndIf
        restarea(aAreaSB1)

		If Len(cDescProd) > 30
			nLinPrd := nLin
			oPrint:Say(nLin,0120,TMPSC7->C7_ITEM,oFonte12)
			oPrint:Say(nLin,0220,TMPSC7->C7_PRODUTO,oFonte12) 
			For nPrd := 1 To mlCount(cDescProd,30,2,.T.)
				If Len(allTrim(memoLine(cDescProd,30,nPrd,2,.T.))) > 0
					oPrint:Say(nLinPrd,490,memoLine(cDescProd,30,nPrd,2,.T.),oFonte10)
					nLinPrd += 30
				Endif
			Next nPrd
			//
			oPrint:Say(nLin,1020,cNcm,oFonte12)
			oPrint:Say(nLin,1230,TMPSC7->C7_UM,oFonte12)
			oPrint:Say(nLin,1350,Transform(TMPSC7->C7_QUANT,cPictQuant),oFonte12)
			oPrint:Say(nLin,1680,Transform(TMPSC7->C7_PRECO,cPictPreco),oFonte12)
			oPrint:Say(nLin,1980,Transform(TMPSC7->C7_IPI,cPictIpi),oFonte12)
			oPrint:Say(nLin,2180,Transform(TMPSC7->C7_TOTAL,cPictTotal),oFonte12)
			oPrint:Say(nLin,2450,dToC(sToD(TMPSC7->C7_DATPRF)),oFonte12)
			//oPrint:Say(nLin,2460,TMPSC7->C7_CC,oFonte12)
			oPrint:Say(nLin,2680,TMPSC7->C7_NUMSC + '-' +  TMPSC7->C7_ITEMSC,oFonte12)
			nLin += 40 * (nPrd-2)
		Else
			oPrint:Say(nLin,0120,TMPSC7->C7_ITEM,oFonte12)
			oPrint:Say(nLin,0220,TMPSC7->C7_PRODUTO,oFonte12)
			//
			oPrint:Say(nLin,0490,cDescProd,oFonte12)
			//
			oPrint:Say(nLin,1020,cNcm,oFonte12)
			oPrint:Say(nLin,1230,TMPSC7->C7_UM,oFonte12)
			oPrint:Say(nLin,1350,Transform(TMPSC7->C7_QUANT,cPictQuant),oFonte12)
			oPrint:Say(nLin,1680,Transform(TMPSC7->C7_PRECO,cPictPreco),oFonte12)
			oPrint:Say(nLin,1980,Transform(TMPSC7->C7_IPI,cPictIpi),oFonte12)
			oPrint:Say(nLin,2180,Transform(TMPSC7->C7_TOTAL,cPictTotal),oFonte12)
			oPrint:Say(nLin,2450,dToC(sToD(TMPSC7->C7_DATPRF)),oFonte12)
			//oPrint:Say(nLin,2460,TMPSC7->C7_CC,oFonte12)   // Leef-Machado-Correcao da coluna (estava 246) 12/08/19
			oPrint:Say(nLin,2680,TMPSC7->C7_NUMSC + '-' +  TMPSC7->C7_ITEMSC,oFonte12)
			
			nLin += 40
			
		Endif

		If nItem = nCountReg
			nLin += 20
			oPrint:Line(nLin,nLimEsq,nLin,nLimRig)
		Else
            oPrint:Line(nLin,0120,nLin,0180)
			oPrint:Line(nLin,0220,nLin,0450)
			oPrint:Line(nLin,0490,nLin,0980)
			oPrint:Line(nLin,1020,nLin,1180)
			oPrint:Line(nLin,1220,nLin,1360)
			oPrint:Line(nLin,1400,nLin,1660)
			oPrint:Line(nLin,1700,nLin,1960)
			oPrint:Line(nLin,2000,nLin,2140)
			oPrint:Line(nLin,2180,nLin,2380)
			oPrint:Line(nLin,2420,nLin,2600)
			oPrint:Line(nLin,2640,nLin,2780)
			oPrint:Line(nLin,2820,nLin,nLimRig-20)


		Endif

		GridItens(nInicio,nLin)

		dbSelectArea('TMPSC7')
		dbSkip()

	Enddo

	dbSelectArea('TMPSC7')
	dbCloseArea()

	nTotMerc := maFisRet(,'NF_TOTAL')

Return nLin

Static Function GridCabec()

	oPrint:Line(nLin-60,0200,nLin + 40,0200)
	oPrint:Line(nLin-60,0470,nLin + 40,0470)
	oPrint:Line(nLin-60,1000,nLin + 40,1000)
	oPrint:Line(nLin-60,1200,nLin + 40,1200)
	oPrint:Line(nLin-60,1380,nLin + 40,1380)
	oPrint:Line(nLin-60,1680,nLin + 40,1680)
	oPrint:Line(nLin-60,1980,nLin + 40,1980)
	oPrint:Line(nLin-60,2160,nLin + 40,2160)
	oPrint:Line(nLin-60,2400,nLin + 40,2400)
	oPrint:Line(nLin-60,2620,nLin + 40,2620)

Return

Static Function GridItens(nInicio,nFim)

	oPrint:Line(nInicio,0200,nFim,0200)
	oPrint:Line(nInicio,0470,nFim,0470)
	oPrint:Line(nInicio,1000,nFim,1000)
	oPrint:Line(nInicio,1200,nFim,1200)
	oPrint:Line(nInicio,1380,nFim,1380)
	oPrint:Line(nInicio,1680,nFim,1680)
	oPrint:Line(nInicio,1980,nFim,1980)
	oPrint:Line(nInicio,2160,nFim,2160)
	oPrint:Line(nInicio,2400,nFim,2400)
	oPrint:Line(nInicio,2620,nFim,2620)

Return

Static Function Desconto()

	nLin := 1600

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

	nLin += 40

	oPrint:Say(nLin,300,'DESCONTOS ->',oFonte12N)
	oPrint:Say(nLin,500,Transform(SC7->C7_DESC1,'@e 999.99') ,oFonte12N)
	oPrint:Say(nLin,600,Transform(SC7->C7_DESC2,'@e 999.99') ,oFonte12N)
	oPrint:Say(nLin,700,Transform(SC7->C7_DESC3,'@e 999.99') ,oFonte12N)

	nLin += 30

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

Return nLin

Static Function Entrega()

	Local cEndCob := allTrim(SM0->M0_ENDCOB) + '   ' + allTrim(SM0->M0_CIDCOB) + '-' + allTrim(SM0->M0_ESTCOB)
	Local cEndEnt := allTrim(SM0->M0_ENDENT) + '   ' + allTrim(SM0->M0_CIDENT) + '-' + allTrim(SM0->M0_ESTENT)

	dbSelectArea('SM0')
	dbSetOrder(1)
	If dbSeek('01' + SC7->C7_FILENT)
		cEndEnt := allTrim(SM0->M0_ENDENT) + '   ' + allTrim(SM0->M0_CIDENT) + '-' + allTrim(SM0->M0_ESTENT)
	Endif

	nLin += 40

	oPrint:Say(nLin,0150,'Local de Entrega:',oFonte12)
	oPrint:Say(nLin,0430,cEndEnt,oFonte12)
	nLin += 40

	oPrint:Say(nLin,0150,'Local de Cobrança:',oFonte12)
	oPrint:Say(nLin,0430,cEndCob,oFonte12)

	nLin += 30

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

Return nLin

Static Function DadosPedido()

	Local cCond   := ''
	Local nInicio := 0
	Local nObs    := 0

	Local nTotIpi    := maFisRet(,'NF_VALIPI')
	Local nTotIcms   := maFisRet(,'NF_VALICM')
	Local nTotDesp   := maFisRet(,'NF_DESPESA')
	Local nTotFrete  := maFisRet(,'NF_FRETE')
	Local nTotalNF   := maFisRet(,'NF_TOTAL')
	Local nTotSeguro := maFisRet(,'NF_SEGURO')

	dbSelectArea('SE4')
	dbSetOrder(1)

	If dbSeek(xFilial('SE4') + SC7->C7_COND)
		cCond := SE4->E4_DESCRI
	Endif

	nInicio := nLin

	nLin += 40

	oPrint:Say(nLin,0150,'Condição de Pagto: ' + SC7->C7_COND ,oFonte12)
	oPrint:Say(nLin,1050,'Data de Emissão',oFonte12)
	oPrint:Say(nLin,1550,'Total das mercadorias: ',oFonte12)
	oPrint:Say(nLin,2000,Transform(xMoeda(nTotal,SC7->C7_MOEDA),'@e 999,999,999.99'),oFonte12)

	nLin += 40

	oPrint:Say(nLin,0150,cCond,oFonte12)
	oPrint:Say(nLin,1050,dToC(SC7->C7_EMISSAO),oFonte12)
	oPrint:Say(nLin,1550,'Total com impostos: ',oFonte12)
	oPrint:Say(nLin,2000,Transform(xMoeda(nTotMerc,SC7->C7_MOEDA),'@e 999,999,999.99'),oFonte12)

	nLin += 30

	oPrint:Line(nInicio,1000,nLin,1000)
	oPrint:Line(nInicio,1500,nLin,1500)

	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

	nInicio := nLin

	nLin += 40

	oPrint:Say(nLin,0150,'Reajuste: ' + Transform(SC7->C7_REAJUST,PesqPict('SC7','C7_REAJUST')) ,oFonte12)

	nLin += 40

	oPrint:Line(nLin,nLimEsq,nLin,1500)

	nLin += 40

	oPrint:Say(nLin,0150,'Observacoes: ',oFonte12)
	nLin += 30

	cObs := Replace(cObs,chr(10),'')
	cObs := Replace(cObs,chr(13),' | ')

	For nObs := 1 To mlCount(cObs,85,2,.T.)

		If Len(allTrim(memoLine(cObs,85,nObs,2,.T.))) > 0

			oPrint:Say(nLin,150,memoLine(cObs,85,nObs,2,.T.),oFonte10)
			nLin += 30

		Endif

		If nObs = 7
			Exit
		Endif

	Next nPrd

	nLin := 2240

	oPrint:Line(nInicio,1500,nLin,1500)
	oPrint:Line(nLin,nLimEsq,nLin,nLimRig)

	nLin := nInicio

	nLin += 40

	oPrint:Say(nLin,1550,'IPI: '                            ,oFonte12)
	oPrint:Say(nLin,1750,Transform(nTotIpi,'@e 999,999.99'),oFonte12)

	oPrint:Say(nLin,2200,'ICMS: '                            ,oFonte12)
	oPrint:Say(nLin,2350,Transform(nTotIcms,'@e 999,999.99'),oFonte12)

	nLin += 40

	oPrint:Say(nLin,1550,'Frete: ',oFonte12)
	oPrint:Say(nLin,1750,Transform(nTotFrete,'@e 999,999.99'),oFonte12)

	oPrint:Say(nLin,2200,'Despesas: ',oFonte12)
	oPrint:Say(nLin,2350,Transform(nTotDesp,'@e 999,999.99'),oFonte12)

	nLin += 40

	oPrint:Say(nLin,1550,'Grupo: ',oFonte12)
	oPrint:Say(nLin,2200,'Seguro: ',oFonte12)
	oPrint:Say(nLin,2350,Transform(nTotSeguro,'@e 999,999.99'),oFonte12)

	nLin += 40

	oPrint:Line(nLin,1500,nLin,nLimRig)

	nLin += 100

	oPrint:Say(nLin,1550,'Total Geral: ',oFonte12N)
	oPrint:Say(nLin,2200,Transform(nTotalNF,'@e 999,999.99'),oFonte12N)

	nLin += 120

//	oPrint:Say(nLin,0150,'NOTA: Prezado fornecedor, além dos valores e condição de pagamento corretos, é obrigatório informar na NF o número do pedido de compras e o código (Hiab) dos itens faturados. Toda NF deve ser encaminhada para nfe.br@hiab.com',oFonte09)
	oPrint:Say(nLin,0150,'É OBRIGATÓRIO INFORMAR NA NF O NÚMERO DO PEDIDO DE COMPRAS E O CÓDIGO (HIAB) DOS ITENS FATURADOS. TODA NF DEVE SER ENCAMINHADA PARA NFE.BR@HIAB.COM.',oFonte09)
    nLin += 15  
    oPrint:Say(nLin,0150,'TODOS OS PAGAMENTOS COM DATAS ENTRE 16/12/2021 E 07/01/2022 SERÃO EFETUADOS DE 10/01/2022 A 14/01/2022',oFonte09)
	
Return nLin


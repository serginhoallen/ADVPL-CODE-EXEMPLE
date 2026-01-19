#include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Original  ³ JMHR250  ³ Autor ³ Marllon Figueiredo    ³ Data ³09/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao do vale de consignados                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Jomhedica / Faturamento                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function JMHR250()
SetPrvt("cCliente, nTamCli, cPedido, cItemPV, w_Mes, w_MesRet, w_DataEmi, n_NVias, nLin, cCidade")
SetPrvt("TAMANHO,LIMITE,TITULO,CDESC1,CDESC2,CDESC3,CSTRING,ARETURN,NPOSD2,NPOSF2,W_NOREG")
SetPrvt("CPERG,NLASTKEY,LI,WNREL,WIMPRI,CSACADO,xCGC_EMP,xINSC_EMP,CCONVENIO,CSERIE,lLin")

Private cPerg := "JMHR250   "
Private oFont, oFont2, oFont3, oFont4, oFont5, oFont5b, oFont6, oFont7, oPrn
	//Local cIE         := SM0->M0_INSC
	//Local cIM         := SM0->M0_INSCM
Private cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
Private cNOME       := alltrim(SM0->M0_NOMECOM)
Private cENDERECO   := alltrim(FisGetEnd(SM0->M0_ENDENT)[1])+', '+FisGetEnd(SM0->M0_ENDENT)[3] + ' ' + FisGetEnd(SM0->M0_ENDENT)[4]
Private cUF         := SM0->M0_ESTENT
Private cCEP        := SM0->M0_CEPENT
Private cMUN        := alltrim(SM0->M0_CIDENT)
Private cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
Private cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
private nTotalnf  := 0.00
cCNPJ:=Transform(cCNPJ,"@R 99.999.999/9999-99")


nHeight10  := 10
nHeight12  := 12
nHeight15  := 15
lBold	   := .F.
lUnderLine := .F.

oFont	:= TFont():New( "Arial",,nheight15   ,,lBold ,,,,,lUnderLine )
oFont2  := TFont():New( "Arial",,nheight15+12,,!lBold,,,,,lUnderLine )
oFont3  := TFont():New( "Arial",,nheight15+10,,!lBold,,,,,lUnderLine )
oFont4  := TFont():New( "Arial",,nheight15   ,,!lBold,,,,,lUnderLine )
oFont5b := TFont():New( "Arial",,nheight12   ,,!lBold,,,,,lUnderLine )
oFont5  := TFont():New( "Arial",,nheight12   ,,lBold,,,,,lUnderLine )
oFont6  := TFont():New( "Arial",,nheight10   ,,!lBold,,,,,lUnderLine )
oFont7  := TFont():New( "Arial",,nheight10-2 ,,lBold ,,,,,lUnderLine )

DbSelectArea("SX1")
DBSETORDER(1)
IF !DBSEEK(cPerg+"01")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO    := cPerg
	SX1->X1_ORDEM    := "01"
	SX1->X1_PERGUNTA := "Da Nota        ?"
	SX1->X1_TIPO     := "C"
	SX1->X1_TAMANHO  := TamSXG("018")[1]
	SX1->X1_GSC      := "G"
	SX1->X1_VAR01    := "MV_PAR01"
	SX1->X1_VARIAVL  := "mv_ch1"
	MsUnlock()
EndIf	
IF !DBSEEK(cPerg+"02")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO    := cPerg
	SX1->X1_ORDEM    := "02"
	SX1->X1_PERGUNTA := "Ate Nota       ?"
	SX1->X1_TIPO     := "C"
	SX1->X1_TAMANHO  := TamSXG("018")[1]
	SX1->X1_GSC      := "G"
	SX1->X1_VAR01    := "MV_PAR02"
	SX1->X1_VARIAVL  := "mv_ch2"
	MsUnlock()
EndIf
IF !DBSEEK(cPerg+"03")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO    := cPerg
	SX1->X1_ORDEM    := "03"
	SX1->X1_PERGUNTA := "Da Serie       ?"
	SX1->X1_TIPO     := "C"
	SX1->X1_TAMANHO  := 03
	SX1->X1_GSC      := "G"
	SX1->X1_VAR01    := "MV_PAR03"
	SX1->X1_VARIAVL  := "mv_ch3"
	MsUnlock()
ENDIF

Pergunte(cPerg,.T.)

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Definicao do Tamanho da Nota fiscal       ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( {|| RptDetail() },"Imprimindo o Vale...","Aguarde....." )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³JMHVALE   ºAutor  ³Microsiga           º Data ³  05/30/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RptDetail()
	oPrn   := TMSPrinter():New('DOC ALTERNATIVO')
	// oPrn:Setup()
	nLin   := 5000
	nCol   := 50
	nIncr  := 50
	DbSelectArea("SM0")                   // * Contas a Receber
	dbSetOrder(1)
	cCidade := Alltrim(SM0->M0_CIDCOB)
	w_Mes   :=  Month(dDataBase)
	w_MesRet := MesExtenso(w_Mes)
	w_DataEmi :=  cCidade+", "+StrZero(Day(dDatabase),2)+" de "+w_MesRet+" de "+Subs(DToS(dDataBase),1,4)+"."
	cSerie    := MV_PAR03
	DbSelectArea("SF2")
	DbSetOrder(1)
	dbSeek(xFilial("SF2")+MV_PAR01+cSerie,.T.)
	DO WHILE  !(SF2->(EOF())) .AND. SF2->F2_FILIAL ==  xFilial("SF2") .AND. SF2->F2_DOC <=  MV_PAR02
		nTotalnf:= 00
		nPosF2    := RecNo()
		DbSelectArea("SD2")
		DbSetOrder(3)
		w_NoReg :=  Lastrec()
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE,.F.)
		nPosD2  := RecNo()
		If SD2->D2_SERIE # cSerie
			DbSelectArea("SF2")
			SF2->(DbGoTo(nPosF2))
			SF2->(DbSkip())
			Loop
		EndIf
		cPedido := SD2->D2_PEDIDO
		cItemPV := SD2->D2_ITEMPV
		DbSelectArea("SA1")
		DbSetOrder(1)
		dbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA,.F.)
		cCliente := SA1->A1_NOME
		cCodCli  := SD2->D2_CLIENTE
		nTamCli  := Len(cCliente)

		DbSelectArea("SB1")
		DbSetOrder(1)

		DbSelectArea("SC5")
		DbSetOrder(1)
		dbSeek(xFilial("SC5")+SD2->D2_PEDIDO,.F.)

		DbSelectArea("SC6")
		DbSetOrder(1)


		DbSelectArea("SD2")
		DbGoTo(nPosD2)
		nProdutos := 0
		nPag := 1

		// inicia novo vale
		ImpCabec()

		DO WHILE !(SD2->(EOF())) .AND. SD2->D2_FILIAL==xFilial("SD2") .AND. SD2->D2_DOC==SF2->F2_DOC .AND. SD2->D2_SERIE==SF2->F2_SERIE
			If nLin > 2620
				ImpCabec()
			EndIf
			nPosD2 := RecNo()
			If SD2->D2_SERIE # cSerie
				DbSelectArea("SD2")
				SD2->(DbSkip())
				Loop
			EndIf

			SC6->( DbSeek(xFilial("SC6")+ SD2->D2_Pedido + SD2->d2_ItemPv ) )
			SC5->( DbSeek(xFilial("SC5")+ SD2->D2_Pedido ) )

			If SC6->C6_IMPNF <> "1"
				DbSelectArea("SD2")
				SD2->(DbSkip())
				Loop
			EndIf

			DbSelectArea("SB1")
			DbSeek(xFilial("SB1")+SD2->D2_COD,.F.)

			DbSelectArea("SD2")
			DbGoTo(nPosD2)
			cCdPrd:=SD2->D2_COD
			If SC5->C5_CONVENI == '02' .and. SC5->C5_CLIENTE == '00019 '
				dbSelectArea("SA7")
				dbSetOrder(1)
				If SA7->( dbSeek(xFilial('SA7')+'CONVEN'+SC5->C5_CONVENI+SD2->D2_COD) ) .and. ! Empty(SA7->A7_PRODUTO)
					cCdPrd:= SA7->A7_CODCLI
				Endif
			EndIf
			oPrn:Say( nLin, nCol+0100, alltrim(Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_DESC")), oFont5, 200 )
			//+"("+cCdPrd+")"
			oPrn:Say( nLin, nCol+1000, "R$ "+ Transform(SD2->D2_TOTAL,"@E 999,999,999.99"), oFont5, 100 )
			nTotalnf += SD2->D2_TOTAL
			nLin += nIncr
			if !(Empty(SC6->C6_NUMSERI))
				oPrn:Say( nLin, nCol+0100, alltrim(SC6->C6_NUMSERI), oFont5, 100 )
				nLin += nIncr
			endif


			nProdutos++
			DbSelectArea("SD2")
			DbSkip()

		EndDo

		// finaliza o vale
		ImpRodape()

		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSkip()
	EndDo

	oPrn:EndPage()  // FECHAMENTO DA PAGINA
	oPrn:Preview()
//oPrn:Print()  // Visualiza antes de imprimi

Return


Static Function ImpCabec()
	nLin   := 50
	nCol   := 50
	nIncr  := 50
	cCliCGC:= iif(len(alltrim(SA1->A1_CGC)) > 11,"CNPJ: ","CPF: ")+TRansform(SA1->A1_CGC,iif(len(alltrim(SA1->A1_CGC)) > 11,"@R 99.999.999/9999-99","@r 999.999.999-99"))
	oPrn:EndPage()  // FECHAMENTO DA PAGINA
	oPrn:StartPage()   // Inicia uma nova página
	oPrn:Say( nLin, nCol+100, "RECIBO DE LOCAÇÃO  nº : "+SD2->D2_DOC, oFont5b, 100 )
	cBitMap := "lgjom.png"
	nLin   += 100
	oPrn:SayBitmap( nLin, nCol+100, cBitMap, 800, 208 )
	nLin += nIncr
	nLin += nIncr
	nLin += nIncr
	nLin += nIncr

// DADOS EMITENTE 
	oPrn:Say( nLin, nCol+100,cNOME + ' - CNPJ ' + cCNPJ, oFont5, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+100,cENDERECO, oFont5, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+100,cMUN + ', ' + cUF + ' '+ cCEP, oFont5, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+100,'('+cDDD+') ' + cFONE , oFont5, 100 )
	nLin += nIncr
	nLin += nIncr
	oPrn:Say( nLin, nCol+100, "DATA : " + dtoc(dDataBase) , oFont5b, 100 )
	nLin += nIncr
	nLin += nIncr

// DADOS CLIENTE 
	oPrn:Say( nLin, nCol+100, "COBRANÇA PARA" , oFont4, 100 )
	nLin += nIncr

	oPrn:Say( nLin, nCol+100,alltrim(SA1->A1_NOME), oFont5, 100 )
	nLin += nIncr

	oPrn:Say( nLin, nCol+100,cCliCGC, oFont5, 100 )
	nLin += nIncr

	oPrn:Say( nLin, nCol+100,alltrim(SA1->A1_END)+', '+SA1->A1_BAIRRO, oFont5, 100 )
	nLin += nIncr

	oPrn:Say( nLin, nCol+100,alltrim(SA1->A1_MUN)+', '+SA1->A1_EST+' '+TRANSFORM(SA1->A1_CEP,"@R 99999-999"), oFont5, 100 )
	nLin += nIncr
	nLin += nIncr
	oPrn:Line( nLin, nCol+100, nLin,nCol+1350 )    // Linha
	//             012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	oPrn:Say( nLin, nCol+100, "DETALHES", oFont5b, 100 )
	oPrn:Say( nLin, nCol+1100, "VALOR", oFont5b, 100 )
	nLin += nIncr

Return



Static Function ImpRodape()

	oPrn:Line( nLin, nCol+100, nLin,nCol+1350 )    // Linha
	nLin += nIncr
	oPrn:Say( nLin, nCol+750, "TOTAL", oFont5b, 100 )
	oPrn:Say( nLin, nCol+1000, "R$ "+ Transform(nTotalnf,"@E 999,999,999.99"), oFont5b, 100 )
	nLin += nIncr
	SE1->(DbsetOrder(1))
	if SE1->(dbseek(xFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC))
		nLin += nIncr
		oPrn:Say( nLin, nCol+750, "VENCIMENTO :       "+ DTOC(SE1->E1_VENCREA), oFont5b, 100 )
		nLin += nIncr
	ENDIF
	nLin += nIncr
	oPrn:Line( nLin, nCol+100, nLin,nCol+1350 )    // Linha
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Observação: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, Substr(SC5->C5_MENNOTA,1,43), oFont5b, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, " ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, Substr(SC5->C5_MENNOTA,44), oFont5b, 100 )
	nLin += nIncr
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Recibo emitido em conformidade com a lei 8846/94. ", oFont5, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Paciente: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, SC5->C5_PACIENT, oFont5b, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Data cirurgia: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, DToC(SC5->C5_DTCIRUG), oFont5b, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Convênio: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, SC5->C5_DESCCON, oFont5b, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Cirurgião: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, SC5->C5_CRMNOM, oFont5b, 100 )
	nLin += nIncr
	oPrn:Say( nLin, nCol+0100, "Representante: ", oFont5, 100 )
	oPrn:Say( nLin, nCol+0500, "("+SC5->C5_VEND1+")", oFont5b, 100 )
	nLin += nIncr
	//oPrn:Say( nLin, nCol+0100, "* Favor nos devolver a 1a. via assinada", oFont5, 100 )
	nLin += nIncr

Return

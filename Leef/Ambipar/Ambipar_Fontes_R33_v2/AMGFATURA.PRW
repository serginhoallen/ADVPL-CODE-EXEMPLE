#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMGFATURA

Rotina que recebe por parâmetros para gerar fatura que será retornada no gestor de boletos

@author    Joaquim Novaes Jr
@version   12
@since     27/08/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMGFATURA(cDirPdf)

	Local cFilePDF := "fatura_"+AllTrim(SE1->E1_NUM)+AllTrim(AllTrim(SE1->E1_PREFIXO))+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"

	GERA_FATURA(AllTrim(cDirPDF),cFilePDF)

	cFilePDF := AllTrim(cDirPDF)+cFilePDF

Return(cFilePDF)



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GERA_FATURA

Cria a fatura no formato PDF

@author    Joaquim Novaes Jr
@version   12
@since     27/08/2021
/*/
//------------------------------------------------------------------------------------------

Static Function GERA_FATURA(cDirPDF,cFilePDF)

	Local cSession  	:= GetPrinterSession()
	local cBarra		:= ""
	local nX 			:= 0
	Local   cEmissao  := ''
	Local   nValBru   := 0
	Local   nValDes   := SE1->E1_DECRESC + SumAbatRec( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_MOEDA, "V" )
	Local   aMesExt   := {'Janeiro'  ,;
		'Fevereiro',;
		'Março'    ,;
		'Abril'    ,;
		'Maio'     ,;
		'Junho'    ,;
		'Julho'    ,;
		'Agosto'   ,;
		'Setembro' ,;
		'Outubro'  ,;
		'Novembro' ,;
		'Dezembro'  }

	Local   oPrint    := {}
	Local   oFont1    := {}
	Local   oFont2    := {}
	Local   oFont3    := {}
	Local   oFontD    := {}
	Local   oFontE
	Local   aExtenso  := Array(3)
	Local   cExtenso  := {}
	Local   nCnt      := 0
	Local   nTam      := 0
	Local   nRet      := 0
	Local   xRet      := ''
	Local   cMsMM     := ''
	Local   nTamExt   := 72
	Local   cNomeCom  := AllTrim(SM0->M0_NOMECOM)
	Local   cCidCob   := ''
	Local   cMens1    := GetMv('ES_MSG1FAT',,'')
	Local   cMens2    := GetMv('ES_MSG2FAT',,'')
	Local   cMensDep  := GetMv('ES_MSGIDEP',,'')
	Local   cMensCob  := ''
	Local   cIdeDepo  := ''
	Local   li        := 0
	Local   cMailEmp  := GetMv('ES_MAILEMP',,'')
	Local   cMenNot2  := ''
	Local   aParFat   := {}
	Local aAreaSE1 := SE1->(GetArea())
	Local cNumero := SE1->E1_NUM
	Local cPrefixo := SE1->E1_PREFIXO
	Local cParcela := SE1->E1_PARCELA
	Local cTipo := SE1->E1_TIPO

	Private nLin      := 0
	Private cSel_Local := ""
	Private aFilBrw     := {}
	Private nVertSize:= 0
	Private nHorzSize:= 0

	oFont1 := TFont():New("Arial"      ,,08,,.F.)
	oFont2 := TFont():New("Arial"      ,,13,,.T.)
	oFont3 := TFont():New("Arial"      ,,08,,.T.,,,,,,.T.)
	oFontD := TFont():New("Courier New",,10,,.T.)
	oFontE := TFont():New("Courier New",,12,,.T.)
	oFont4 := TFont():New("Arial"      ,,15,,.T.)

	SE1->(dbSetOrder(1))
	SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))
	While !SE1->(Eof()) .AND. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo
		nValBru := Iif(SE1->E1_VLCRUZ > 0 .And. SA1->A1_TIPO <> 'X',SE1->E1_VLCRUZ,SE1->E1_VALOR)
		
		Aadd(aParFat,{ SE1->E1_VENCTO, nValBru })

		SE1->(dbSkip())
	End

	RestArea(aAreaSE1)

	nLocal       	:= If(fwGetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
	nOrientation 	:= If(fwGetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
	cDevice     	:= If(Empty(fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.)),"PDF",fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.))

	cBarra := "\"
	If IsSrvUnix()
		cBarra := "/"
	EndIf

	If !empty(cDirPDF) .and. !ExistDir(cDirPDF)
		aDir := StrTokArr(cDirPDF, cBarra)
		cDirPDF := ""
		For nX := 1 To len(aDir)
			cDirPDF += aDir[nX] + cBarra
			If !ExistDir(cDirPDF)
				MakeDir(cDirPDF)
			EndIf
		next nX
	EndIf

	lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
	
	oPrint := FWMSPrinter():New(cFilePDF, IMP_PDF, lAdjustToLegacy, cDirPDF, .T. )

	oPrint:lServer 	:= 	.T.
	oPrint:lInJob 	:= 	.T.
	oPrint:lViewPDF	:= 	.F.
	
	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	
	/*
	oPdf := LibPdfObj():newLibPdfObj(cFilePDF, cDirPdf)
	oPrint := oPdf:getFwMsPrinter()
	*/
	oPrint:SetResolution(78) //Tamanho estipulado para a Danfe
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(60,60,60,60)

	fwWriteProfString( cSession, "LOCAL"      , "SERVER"	, .T. )
	fwWriteProfString( cSession, "PRINTTYPE"  , "PDF"		, .T. )
	fwWriteProfString( cSession, "ORIENTATION", "LANDSCAPE"	, .T. )
	
	// Configura o objeto de impressão com o que foi configurado na interface.
	//oPrint:setCopies( val( if( lAutomato, "1", oSetup:cQtdCopia )) )
	oPrint:setCopies( 1 )
	
	nVertSize:= oPrint:nVertSize()
	nHorzSize:= oPrint:nHorzSize()-30

	//-- Inicia Página
	oPrint:StartPage()
	nLin := 0

	//-- Imprime folha de rosto
	ImpRosto(oPrint,oFont1,oFont2,oFont3,oFont4,cNomeCom, Iif(SA1->A1_TIPO == 'X',SE1->E1_MOEDA,1))

	//-- Informações para cobrança
	cMensCob := GetMv('ES_MSGICOB',,'')
	cMensCob := &(cMensCob)

	cCidCob  := Posicione('SM0',1,cEmpAnt+cFilAnt,'M0_CIDCOB')
	cEmissao := AllTrim(cCidCob)+', '+;
   	         AllTrim(Str(Day(SE1->E1_EMISSAO)))+' de '+;
      	      AllTrim(aMesExt[Month(SE1->E1_EMISSAO)])+' de '+AllTrim(Str(Year(SE1->E1_EMISSAO)))
	
	cIdeDepo := GetMv('ES_IDEDEPO',,'')
	cIdeDepo := &(cIdeDepo)

	SD2->(dbSetOrder(3)) //-- D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	SC5->(dbSetOrder(1))
   	If SD2->(dbSeek(SE1->(E1_FILORIG+E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA))) .AND. SC5->(dbSeek(SD2->(D2_FILIAL+D2_PEDIDO)))
   		cMenNot2 := SC5->C5_MENNOT2+IIF(!Empty(SC5->C5_MENNOT2),Chr(13)+Chr(10),"")+SC5->C5_ZZMENN3
	EndIf
	
	//-- Dados da transportadora
	oPrint:Say( nLin+0055, 0195, Transform(Posicione('SM0',1,cEmpAnt+SE1->E1_FILORIG,'M0_CGC'),'@R 99.999.999/9999-99'), oFontD )
	oPrint:Say( nLin+0055, 0380, SM0->M0_INSC              , oFontD )
	oPrint:Say( nLin+0065, 0195, SM0->M0_FILIAL            , oFontD )
	oPrint:Say( nLin+0075, 0195, AllTrim(SM0->M0_ENDCOB)+' '+SM0->M0_CIDCOB, oFontD )
	oPrint:Say( nLin+0085, 0195, AllTrim(SM0->M0_TEL_IMP)  , oFontD )
	oPrint:Say( nLin+0085, 0400, cMailEmp                  , oFontD )
	oPrint:Say( nLin+0095, 0195, cMens1                    , oFont3 )
	oPrint:Say( nLin+0095, 0315, cMens2                    , oFont3 )
	
	//-- Data de emissão
	oPrint:Say( nLin+0124, 0167, cEmissao, oFontD )
	
	//-- Parcelas da Fatura
	If Len(aParFat) == 1
		oPrint:Say( nLin+0138, 0025, '*** PARCELA UNICA ***', oFontE )
	Else
		li := nLin+0138
		For nCnt := 1 To Len(aParFat)
			oPrint:Say( li, 0015, Dtoc(aParFat[nCnt,1]), oFontD )
			oPrint:Say( li, 0085, Transform(aParFat[nCnt,2],'@E 999,999,999.99'), oFontD )
			li += 10
		Next nCnt
	EndIf

	//-- Dados do documento
	oPrint:Say( nLin+0158, 0152, Transform(nValBru,PesqPict('SE1','E1_VALOR'  )), oFontD )
	oPrint:Say( nLin+0158, 0252, Transform(nValDes,PesqPict('SE1','E1_DECRESC')), oFontD )
	oPrint:Say( nLin+0158, 0352, Transform((nValBru - nValDes),PesqPict('SE1','E1_VALOR'  )), oFontD )

	//-- Dados da duplicata
	oPrint:Say( nLin+0208, 0192, SE1->E1_NUM      , oFontD )
	oPrint:Say( nLin+0208, 0252, Transform((nValBru - nValDes),PesqPict('SE1','E1_VALOR'  )), oFontD )

	If Len(aParFat) == 1
		oPrint:Say( nLin+0208, 0395, Dtoc(SE1->E1_VENCTO), oFontD )
	Else
		oPrint:Say( nLin+0208, 0395, 'VIDE PARCELAS', oFontD )
	EndIf

	//-- Informações para cobrança
	oPrint:Say( nLin+0233, 0165, cMensCob  , oFontD )

	//-- Informações para depósito
	oPrint:Say( nLin+0250, 0165, 'Informações para Depósito', oFont3 )
	oPrint:Say( nLin+0260, 0165, cMensDep                 , oFont1 )
	oPrint:Say( nLin+0270, 0165, 'Depósito identificado:' , oFont1 )
	oPrint:Say( nLin+0270, 0240, cIdeDepo  , oFontD )

	//-- Valor por extenso
	If SA1->A1_TIPO == 'X'
		cExtenso := Extenso((nValBru - nValDes),,SE1->E1_MOEDA)
	Else
		cExtenso := Extenso((nValBru - nValDes))
	EndIf

	li   := nLin+0290
	nTam := 1
	Afill(aExtenso,Replicate('*',nTamExt))
	For nCnt := 1 To Len(aExtenso)
		If !Empty(cExtenso)
			aExtenso[nCnt] := Padr(AllTrim(Substr(cExtenso,1,nTamExt)),nTamExt,'*')
			nTam     += nTamExt
			cExtenso := Substr(cExtenso,nTam)
		EndIf
		oPrint:Say( li, 0167, aExtenso[nCnt], oFontD )
		li += 10
	Next nCnt

	//-- Dados do sacado
	oPrint:Say( nLin+0358, 0045, SA1->A1_NOME  , oFontD )
	oPrint:Say( nLin+0358, 0295, Transform(SA1->A1_CGC,PesqPict('SA1','A1_CGC')), oFontD )
	oPrint:Say( nLin+0358, 0418, SA1->A1_TEL  , oFontD )

	oPrint:Say( nLin+0373, 0055, IIF(!Empty(SA1->A1_ENDCOB),SA1->A1_ENDCOB ,SA1->A1_END )  , oFontD )

	oPrint:Say( nLin+0388, 0035, Transform(IIF(!Empty(SA1->A1_CEPC),SA1->A1_CEPC,SA1->A1_CEP),PesqPict('SA1','A1_CEP')), oFontD )
	oPrint:Say( nLin+0388, 0160, IIF(!Empty(SA1->A1_MUNC),SA1->A1_MUNC,SA1->A1_MUN)  , oFontD )
	oPrint:Say( nLin+0388, 0312, IIF(!Empty(SA1->A1_ESTC),SA1->A1_ESTC,SA1->A1_EST)   , oFontD )
	oPrint:Say( nLin+0388, 0450, SA1->A1_INSCR  , oFontD )

	//-- Dados da Mercadoria
	li    := nLin+0453
	xRet  := ''
	cMsMM := cMenNot2
	For nRet := 1 To Len(cMsMM)
		If Substr(cMsMM,nRet,1) == Chr(13) .Or. Substr(cMsMM,nRet,1) == Chr(10)
			oPrint:Say(li, 0005, xRet, oFontD)
			nRet += IIf(Substr(cMsMM,nRet,1) == Chr(13), 2, 1)
			xRet := ''
			li   += 10
		EndIf
		xRet += Substr(cMsMM,nRet,1)
	Next nRet
	If !Empty(xRet)
		oPrint:Say( li, 0005, xRet, oFontD )
	EndIf

	//-- Atualiza SE1
	//If mv_par07 == 1 //-- Faturas não impressas
	If SE1->E1_SITFAT <> '2'
		RecLock('SE1',.F.)
		SE1->E1_SITFAT := '2' //-- Fatura Impressa
		MsUnLock()
	EndIf
	
	//-- Finaliza Página
	oPrint:EndPage()

	oPrint:cPathPDF:= AllTrim(cDirPDF)
	
	oPrint:Preview()//Visualiza antes de imprimir

	oPrint := Nil
	oSetup := Nil
	/*
	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf
	*/

Return()


Static Function ImpRosto(oPrint,oFont1,oFont2,oFont3,oFont4,cNomeCom,nMoeda)

Local cStartPath := GetSrvProfString("Startpath","")
Local cLogoFat   := cStartPath + "logoCte" + Substr(cFilAnt,1,2) + ".bmp" //Insira o caminho do Logo da empresa logada, na variavel cLogoTp. 
Local oBrush     := TBrush():New( , CLR_HGRAY )


// Fco. C. Dantas - 31/05/2021 - Logo especifico da Filial se existir
If FIle(cStartPath + "logoCte" + Alltrim(cFilAnt) + ".bmp") 
	cLogoFat := cStartPath + "logoCte" + Alltrim(cFilAnt) + ".bmp"
EndIf 


//oPrint:StartPage() // Inicia uma nova página

//-- Lado esquerdo
oPrint:Box( nLin+0030, 0000, nLin+0100, 160 )
//--        At  , Lg  , At,   Lg

If !File(cLogoFat)
	oPrint:Say( nLin+0070, 0040, "Coloque seu Logo", oFont2 )
Else
	oPrint:SayBitmap( nLin+0031, 0005, cLogoFat, 0145, 0065 ) 
EndIf	

oPrint:Box( nLin+0030, 162, nLin+0100, nHorzSize )
oPrint:Say( nLin+0045, 0165, cNomeCom                  , oFont4 )
oPrint:Say( nLin+0055, 0165, 'CNPJ:'                   , oFont1 )
oPrint:Say( nLin+0055, 0330, 'INSCR.EST:'              , oFont1 )
oPrint:Say( nLin+0065, 0165, 'FILIAL:'                 , oFont1 )
oPrint:Say( nLin+0085, 0165, 'FONE:'                   , oFont1 )
oPrint:Say( nLin+0085, 0370, 'E-MAIL:'                 , oFont1 )

oPrint:Box( nLin+0108, 0000, nLin+0118, 0160 )
oPrint:Box( nLin+0118, 0000, nLin+0128, 0080 )
oPrint:Box( nLin+0118, 0080, nLin+0128, 0160 )
oPrint:Say( nLin+0115, 0050, 'Parcelas da Fatura'      , oFont1 )
oPrint:Say( nLin+0125, 0020, 'Vencimento'              , oFont1 )
oPrint:Say( nLin+0125, 0100, 'Valor '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))     , oFont1 )

//-- Local e data de emissão
oPrint:Box( nLin+0108, 0162, nLin+0128, nHorzSize )
oPrint:Say( nLin+0115, 0320, 'Local e data de emissão' , oFont1 )

oPrint:Box( nLin+0128, 0000, nLin+0338, 0080 )
oPrint:Box( nLin+0128, 0080, nLin+0338, 0160 )

//-- Valor bruto, Valor Desconto, Valor Líquido
oPrint:Box( nLin+0133, 0162, nLin+0143, nHorzSize-100 )
oPrint:Box( nLin+0143, 0162, nLin+0168, nHorzSize-100 )
oPrint:Line( nLin+0133, 0262, nLin+0168, 0262 )
oPrint:Line( nLin+0133, 0362, nLin+0168, 0362 )
oPrint:Say( nLin+0140, 0192, 'Valor Bruto '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)), oFont1 )
oPrint:Say( nLin+0140, 0292, 'Valor Desconto', oFont1 )
oPrint:Say( nLin+0140, 0392, 'Valor Líquido '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)), oFont1 )

//-- Fatura Duplicata
oPrint:Box( nLin+0173, 0162, nLin+0183, nHorzSize-100 )
oPrint:Say( nLin+0180, 0292, 'Fatura Duplicata'        , oFont1 )
oPrint:Box( nLin+0183, 0162, nLin+0193, nHorzSize-100 )
oPrint:Box( nLin+0193, 0162, nLin+0218, nHorzSize-100 )
oPrint:Line( nLin+0183, 0262, nLin+0218, 0262 )
oPrint:Line( nLin+0183, 0362, nLin+0218, 0362 )
oPrint:FillRect( {nLin+0194, 0263, nLin+0217, 361}, oBrush )
oPrint:FillRect( {nLin+0194, 0363, nLin+0217, nHorzSize-101}, oBrush )
oPrint:Say( nLin+0190, 0202, 'Número', oFont1 )
oPrint:Say( nLin+0190, 0302, 'Valor '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)), oFont1 )
oPrint:Say( nLin+0190, 0398, 'Vencimento', oFont1 )

oPrint:Box( nLin+0133, nHorzSize-95, nLin+0238, nHorzSize )
oPrint:Say( nLin+0180, nHorzSize-70, 'FATURA'                  , oFont2 )

//-- Informações para depósito
oPrint:Box( nLin+0243, 0162, nLin+0273, nHorzSize )
oPrint:Say( nLin+0250, 0165, 'Informações para Depósito', oFont3 )

//-- Valor por extenso
oPrint:Box( nLin+0273, 0162, nLin+0313, nHorzSize )
oPrint:FillRect( {nLin+0274, 0163, nLin+0312, nHorzSize-1}, oBrush )
oPrint:Say( nLin+0280, 0325, 'Valor por Extenso'       , oFont1 )

//-- Rodape
oPrint:Say( nLin+0320, 0165, 'Devem a '+cNomeCom+', a importância acima referente a prestação de serviços ', oFont1 )
oPrint:Say( nLin+0327, 0165, 'conforme a relação dos conhecimentos de transporte rodoviário de carga, para cuja cobertura emitimos a duplicata ', oFont1 )
oPrint:Say( nLin+0334, 0165, 'de igual número e valor.', oFont1 )

//-- Dados do sacado
oPrint:Box( nLin+0343, 0000, nLin+0398, nHorzSize )
oPrint:Say( nLin+0358, 0005, 'SACADO:'                 , oFont1 )
oPrint:Say( nLin+0358, 0262, 'CNPJ:'                   , oFont1 )
oPrint:Say( nLin+0358, 0398, 'TEL:'                    , oFont1 )
oPrint:Say( nLin+0373, 0005, 'ENDEREÇO:'               , oFont1 )
oPrint:Say( nLin+0388, 0005, 'CEP:'                    , oFont1 )
oPrint:Say( nLin+0388, 0110, 'MUNICÍPIO:'              , oFont1 )
oPrint:Say( nLin+0388, 0292, 'UF:'                     , oFont1 )
oPrint:Say( nLin+0388, 0398, 'INSCR.EST:'              , oFont1 )

oPrint:Box( nLin+0408, 0000, nLin+0433, nHorzSize )
oPrint:Say( nLin+0423, 0258, 'DESCRIÇÃO'               , oFont2 )
oPrint:Box( nLin+0433, 0000, nLin+0713, nHorzSize )

Return


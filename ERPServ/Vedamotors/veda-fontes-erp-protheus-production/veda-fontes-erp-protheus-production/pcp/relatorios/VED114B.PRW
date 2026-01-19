#Include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 01/08/00
#Include "topconn.ch"
#Include "colors.ch"
//#Include "barra.ch"
#include "protheus.ch"
#INCLUDE "FWPRINTSETUP.CH"
#Include "RPTDEF.CH"

User Function VED114B()     // incluido pelo assistente de conversao do AP5 IDE em 01/08/00
Local lRet:=.F.
SetPrvt("AAC,ACRA,CNOMEREL,CFILE,CSAVSCR1,CSAVCUR1")
SetPrvt("CSAVROW1,CSAVCOL1,CSAVCOR1,ANOTA,CALIAS,CSAVSCR3")
SetPrvt("MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,MV_PAR08,MV_PAR09,CCOLOR")
SetPrvt("CTELA,AFILE,CSAVSCR,I,CSAVCOR,NOPCFILE")
SetPrvt("NOPCA,NTREGS,NMULT,NANT,NATU,NCNT")
SetPrvt("NTOTPORCEN,CSAV20,CSAV7,NDIA,CBARRA,CLINHA,cBarraImp,cBarraFim")
SetPrvt("NDIGITO,CCAMPO,NCONT,NVAL,instr1,instr2,cBarraImp4,X,NOSSONUM,cCondicao,cPagina")


/**********************************************************************************************************************************************************
Data...........: 22.12.2005
DescricaoÖ: PROGRAMA PARA IMPRESSAO DE  ORDEM DE PRODUCAO
***********************************************************************************************************************************************************/

nLastKey     := 0
cPerguntas   := .F.
Public oFont, cCode, cBarraFim
cBarraImp := space(50)
nHeight:=15
lBold:= .F.
lUnderLine:= .F.
lPixel:= .T.
lPrint:=.F.
nSedex := 1
MsgInstr01      := " "
MsgInstr02      := " "
//MsgInstr03    := " "
MsgInstr04      := " "
nAjuste 		  := 0380
cLocFisSG1	  := ""
cCompSG1	  := ""
nQuantSG1	  := 0
cSuspSG1		  := ""
cLn			:= ""
cLn2		:= ""
nPag:=0 //Crio variavel que vai ser o n˙mero da pagina por fase.

oFont1 := TFont():New( "Times New Roman",,08,,.t.,,,,,.f. )
oFont2 := TFont():New( "Times New Roman",,10,,.t.,,,,,.f. )
oFont3 := TFont():New( "Times New Roman",,12,,.t.,,,,,.f. )
oFont4 := TFont():New( "Times New Roman",,14,,.t.,,,,,.f. )
oFont5 := TFont():New( "Times New Roman",,16,,.t.,,,,,.f. )

oFont6 := TFont():New( "HAETTENSCHWEILLER",,10,,.t.,,,,,.f. )

oFont8    := TFont():New( "Free 3 of 9" ,,44,,.t.,,,,,.f. )
oFont9    := TFont():New( "Arial"       ,,09,,.f.,,,,,.f. )
oFont92   := TFont():New( "Arial"       ,,09,,.t.,,,,,.f. )
oFont10  := TFont():New( "Arial" 		,,10,,.t.,,,,,.f. )


oFont11:= TFont():New( "Courier New" 	,,10,,.t.,,,,,.f. )
oFont12:= TFont():New( "Arial" 			,,12,,.t.,,,,,.f. )
oFont13:= TFont():New( "Arial"       	,,13,,.t.,,,,,.f. )
oFont14:= TFont():New( "Arial"       	,,14,,.t.,,,,,.f. )
oFont15:= TFont():New( "Arial"       	,,10,,.t.,,,,,.f. )
oFont16:= TFont():New( "Arial"       	,,12,,.f.,,,,,.f. )
oFont17:= TFont():New( "Arial"       	,,13,,.T.,,,,,.f. )
oFont18:= TFont():New( "Arial"       	,,09,,.T.,,,,,.f. )
oFont19:= TFont():New( "Arial"       	,,22,,.t.,,,,,.f. )
oFont20:= TFont():New( "Arial Black" 	,,16,,.t.,,,,,.f. )
oFont21:= TFont():New( "Arial"       	,,18,,.t.,,,,,.f. )
oFont22:= TFont():New( "Times New Roman",,15.5,,.t.,,,,,.f. )
oFont23:= TFont():New( "Arial Black" 	,,15.7,,.t.,,,,,.f. )
oFont24:= TFont():New( "Arial"       	,,07,,.T.,,,,,.f. )
oFont25:= TFont():New( "Arial"       	,,48,,.T.,,,,,.f. )
oFont26:= TFont():New( "Arial"       	,,12,,.T.,,,,,.f. )
oFont27:= TFont():New( "Arial"       	,,16,,.T.,,,,,.f. )


If FunName()=="VED170".or.FunName()=="VED789".or.FunName()=="VED175".or.FunName()=="VED198".or.FunName()=="VED331"
	Pergunte("VED903",.F.)
    lRet:=.T.
Else 
	lRet:=Pergunte("VED903",.T.)
Endif

If lRet
	ImprimeOrdem()
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED114B   ∫Autor  Willian Wamser Rosa  ∫ Data ≥  06/09/2019 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc: Rotina copiada do fonte VED114B.PRW, alterado para criar         ∫±±
±±∫      uma segunda p·gina caso ter mais de 8     itens para Servitec    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function ImprimeOrdem()

Local lSegundo 	:= .F.
Local cOPDe		:=MV_PAR01
Local cOPAte	:=MV_PAR02
Local nOP170	:=1
Local p			:=1
Local cSetup	:=.F.
//Local cPVD331REC:=0

Private lRetrabalho := .F.
Private lReprocesso := .F.
Private aImpressos  := {} //Array que armazena OP's de reprocesso e/ou retrabalho que j· foram impressas
Private cIdioma := ""
//oPrn:= TMSPrinter():New()

oPrn := FWMSPrinter():New("Vedamotors OP.rel",,,, .T.)

//oPrint:SetResolution(72)
oPrn:SetPortrait()
oPrn:SetPaperSize(DMPAPER_A4)
oPrn:SetParm("-RFS")
oPrn:Setup()

//Se o usu·rio clicou em cancelar eu aborto a impress„o.
If !(oPrn:nModalResult == PD_OK)
	Return
End

oPrn:EndPage()

If FunName()=="VED170".or.FunName()=="VED789" .or.FunName()=="VED175" .or.FunName()=="VED198" .or.FunName()=="VED331"

	cOPDe	:=Subs(aVD171OPS[nOP170],3,11)  //// Chamada rotina de an·lise de pedido do PCP 
    

	If FunName()=="VED175".or.FunName()=="VED198" .or.FunName()=="VED331"
		cOPAte	:=Subs(aVD171OPS[len(aVD171OPS)],3,11)
	ELse
		cOPAte	:=Subs(aVD171OPS[nOP170],3,11)
	Endif	
Endif

DbSelectArea("SC2")
DbGotop()
DbSetOrder(1)
DbSeek(xFilial("SC2")+cOPDe)
 
While  IIF(FunName()=="VED331",(p<=len(aVD171OPS)),(!Eof() .and.SC2->C2_NUM<= cOPAte .and. SC2->C2_FILIAL==xFilial("SC2")))  
	
	IF(FunName()=="VED331")
		  		  
		DbSelectArea("SC2")
		DbGotop()
		DbSetOrder(1)

		DbSeek(aVD171OPS[p])
		
	EndIf

	//** BUSCANDO DADOS PARA IMPRESSAO DO CABECALHO
	
	If(FunName()!="VED331" .or. (FunName()=="VED331" .and. lVD331OpIm) .or. (FunName()=="VED331" .and. SC2->C2_IMPRESS=0))

		cNum		:= SC2->C2_NUM
		cProduto	:= SC2->C2_PRODUTO
		cItem		:= SC2->C2_ITEM
		cSequen   	:= SC2->C2_SEQUEN
		nQuant		:= SC2->C2_QUANT
		cUm			:= SC2->C2_UM
		cCliente	:= SC2->C2_NOMCLI
		dEmissao	:= SC2->C2_EMISSAO
		cRoteiro	:= iif(empty(SC2->C2_ROTEIRO), '01', SC2->C2_ROTEIRO)
		cRevisao	:= SC2->C2_REVISAO
		lSegundo 	:= .F.
		cIdioma		:=" "

		Reclock("SC2",.f.)
		SC2->C2_IMPRESS+=1
		SC2->(MSUnlock())
		
		If !Empty(SC2->C2_CLIENTE)  //// Cliente indicado na OP
			SA1->(DBSetOrder(1))
			If SA1->(DBSeek(xFilial("SA1")+SC2->(C2_CLIENTE+C2_LOJA))) .and. !Empty(SA1->A1_IDIOMA)
				cIdioma:=fIdioma()	     
			Endif
		ElseIf !Empty(SC2->C2_CLIENT2)  //// Cliente indicado na OP
			SA1->(DBSetOrder(1))
			If SA1->(DBSeek(xFilial("SA1")+SC2->C2_CLIENT2)) .and. !Empty(SA1->A1_IDIOMA)
				cIdioma:=fIdioma()	     
			Endif
		ElseIf !Empty(SC2->C2_PEDIDO) /// Cliente do pedido
			SA1->(DBSetOrder(1))
			SC5->(DBSetOrder(1))
			If SC5->(DBSeek(xFilial("SC5")+SC2->C2_PEDIDO))
				If SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)) .and. !Empty(SA1->A1_IDIOMA)
					cIdioma:=fIdioma()	     
				Endif
			Endif
		Endif
		
		lReprocesso := SC2->C2_TIPOOP == "R"
		lRetrabalho := SC2->C2_TIPOOP == "T"
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+SC2->C2_PRODUTO)
		cDesc 		:= SB1->B1_DESC
		nQe		    := SB1->B1_QE
		cLocfis		:= SB1->B1_LOCFIS
		cCrit	  	:= SB1->B1_CRIT
		cGrupo 		:= SB1->B1_GRUPO
		cTipoPro	:= SB1->B1_TIPO
		
		if SB1->B1_SUSP == "S"
			cSusp		:= "SUSPENSA"
		else
			cSusp		:= ""
		endif
		
		cLn  := ""
		cLn2 := ""
		if SB1->B1_LN == "S"
			cLn		:= "PRODUTO DEVE SER LIBERADO PELO PCP, PRODUTO CONSIDERADO INATIVO"
		else
			if SB1->B1_LN == "Q"
				cLn		:= "PRODUTO ENCONTRA-SE EM QUARENTENA PARA CONFER NCIA ESTOQUE - MANTER SEPARADO"
			endif
		endif
		
		if SB1->B1_RESIDUO == "1"
			cLn2		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA ATERRO COMO RESÕDUO CLASSE 1"
		else
			if SB1->B1_RESIDUO == "2"
				cLn2		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA ATERRO COMO RESÕDUO CLASSE 2"
			else
				if SB1->B1_RESIDUO == "3"
					cLn2 		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA SUCATA (RECICLAGEM) "
				endif
			endif
		endif
		
		//** BUSCANDO DADOS PARA IMPRESSAO DAS FASES

		oPrn:StartPage() //inicia a pagina de impressao   <--------------------
		
		ImprimeCabecalho()

		lPri:=.T.

		DbSelectArea("SG2")
		DbGotop()
		DbSetOrder(1)
		DbSeek(xFilial("SG2")+cProduto+cRoteiro,.T.)
		nOrderOP:=1
		While !EOF() .AND. SG2->G2_FILIAL == xFilial('SG2') .and. SG2->G2_PRODUTO == cProduto .and. SG2->G2_CODIGO == cRoteiro

			If (lSegundo .And. ( lReprocesso)) .or. (SG2->G2_MSBLQL=='1')
///			If (lSegundo .And. (lRetrabalho .Or. lReprocesso)) .or. (SG2->G2_MSBLQL=='1')
				SG2->(DbSkip())
				Loop
			EndIf
			
			//Se for retrabalho/reprocesso, ent„o verifica se j· n„o foi impresso
			If aScan(aImpressos, cNum + cItem + cSequen) > 0
				SG2->(DbSkip())
			EndIf

			If !lPri
				oPrn:StartPage() //inicia a pagina de impressao   <--------------------
				
				ImprimeCabecalho()
			Endif

			lPri:=.F.

			cOperac 		:= SG2->G2_OPERAC
			cDescri  		:= subs(SG2->G2_DESCRI,1,15)
			cRecurso		:= SG2->G2_RECURSO
			cFerram			:= SG2->G2_FERRAM
			cFicha			:= SG2->G2_FICHA
			cCritVis		:= SG2->G2_CRITVIS
			nTempoProd		:= SG2->G2_TEMPAD / SG2->G2_LOTEPAD * nQuant
			nProdutiv		:= SG2->G2_LOTEPAD/G2_TEMPAD
			cObs			:= SG2->G2_OBS
			cObs2			:= SG2->G2_OBS2
			cObs3			:= SG2->G2_OBS3
			cMat01			:= SG2->G2_MAT01; cMp1 := SG2->G2_MP1
			cMat02			:= SG2->G2_MAT02; cMp2 := SG2->G2_MP2
			cMat03			:= SG2->G2_MAT03; cMp3 := SG2->G2_MP3
			cMat04			:= SG2->G2_MAT04; cMp4 := SG2->G2_MP4
			cMat05			:= SG2->G2_MAT05; cMp5 := SG2->G2_MP5
			cMat06			:= SG2->G2_MAT06; cMp6 := SG2->G2_MP6
			cMat07			:= SG2->G2_MAT07; cMp7 := SG2->G2_MP7
			cMat08			:= SG2->G2_MAT08; cMp8 := SG2->G2_MP8

			cMat09:= SG2->G2_MAT09;cMp9 := SG2->G2_MP9
			cMat10:= SG2->G2_MAT10;cMp10 := SG2->G2_MP10
			cMat11:= SG2->G2_MAT11;cMp11 := SG2->G2_MP11
			cMat12:= SG2->G2_MAT12;cMp12 := SG2->G2_MP12
			cMat13:= SG2->G2_MAT13;cMp13 := SG2->G2_MP13
			cMat14:= SG2->G2_MAT14;cMp14 := SG2->G2_MP14
			cMat15:= SG2->G2_MAT15;cMp15 := SG2->G2_MP15
			cMat16:= SG2->G2_MAT16;cMp16 := SG2->G2_MP16
			cMat17:= SG2->G2_MAT17;cMp17 := SG2->G2_MP17
			cMat18:= SG2->G2_MAT18;cMp18 := SG2->G2_MP18
			cMat19:= SG2->G2_MAT19;cMp19 := SG2->G2_MP19
			cMat20:= SG2->G2_MAT20;cMp20 := SG2->G2_MP20
			cMat21:= SG2->G2_MAT21;cMp21 := SG2->G2_MP21
			cMat22:= SG2->G2_MAT22;cMp22 := SG2->G2_MP22
			cMat23:= SG2->G2_MAT23;cMp23 := SG2->G2_MP23
			cMat24:= SG2->G2_MAT24;cMp24 := SG2->G2_MP24
			cMat25:= SG2->G2_MAT25;cMp25 := SG2->G2_MP25
			cMat26:= SG2->G2_MAT26;cMp26 := SG2->G2_MP26
			cMat27:= SG2->G2_MAT27;cMp27 := SG2->G2_MP27
			cMat28:= SG2->G2_MAT28;cMp28 := SG2->G2_MP28
			cMat29:= SG2->G2_MAT29;cMp29 := SG2->G2_MP29
			cMat30:= SG2->G2_MAT30;cMp30 := SG2->G2_MP30
			cMat31:= SG2->G2_MAT31;cMp31 := SG2->G2_MP31
			cMat32:= SG2->G2_MAT32;cMp32 := SG2->G2_MP32
			cMat33:= SG2->G2_MAT33;cMp33 := SG2->G2_MP33
			cMat34:= SG2->G2_MAT34;cMp34 := SG2->G2_MP34
			cMat35:= SG2->G2_MAT35;cMp35 := SG2->G2_MP35
			cMat36:= SG2->G2_MAT36;cMp36 := SG2->G2_MP36
			cMat37:= SG2->G2_MAT37;cMp37 := SG2->G2_MP37
			cMat38:= SG2->G2_MAT38;cMp38 := SG2->G2_MP38
			cMat39:= SG2->G2_MAT39;cMp39 := SG2->G2_MP39
			cMat40:= SG2->G2_MAT40;cMp40 := SG2->G2_MP40
			cMat41:= SG2->G2_MAT41;cMp41 := SG2->G2_MP41
			cMat42:= SG2->G2_MAT42;cMp42 := SG2->G2_MP42
			cMat43:= SG2->G2_MAT43;cMp43 := SG2->G2_MP43
			cMat44:= SG2->G2_MAT44;cMp44 := SG2->G2_MP44
			cMat45:= SG2->G2_MAT45;cMp45 := SG2->G2_MP45
			cMat46:= SG2->G2_MAT46;cMp46 := SG2->G2_MP46
			cMat47:= SG2->G2_MAT47;cMp47 := SG2->G2_MP47
			cMat48:= SG2->G2_MAT48;cMp48 := SG2->G2_MP48
			cMat49:= SG2->G2_MAT49;cMp49 := SG2->G2_MP49
			cMat50:= SG2->G2_MAT50;cMp50 := SG2->G2_MP50
			cMat51:= SG2->G2_MAT51;cMp51 := SG2->G2_MP51
			cMat52:= SG2->G2_MAT52;cMp52 := SG2->G2_MP52
			cMat53:= SG2->G2_MAT53;cMp53 := SG2->G2_MP53
			cMat54:= SG2->G2_MAT54;cMp54 := SG2->G2_MP54
			cMat55:= SG2->G2_MAT55;cMp55 := SG2->G2_MP55
			cMat56:= SG2->G2_MAT56;cMp56 := SG2->G2_MP56
			cMat57:= SG2->G2_MAT57;cMp57 := SG2->G2_MP57
			cMat58:= SG2->G2_MAT58;cMp58 := SG2->G2_MP58
			cMat59:= SG2->G2_MAT59;cMp59 := SG2->G2_MP59
			cMat60:= SG2->G2_MAT60;cMp60 := SG2->G2_MP60
			cMat61:= SG2->G2_MAT61;cMp61 := SG2->G2_MP61
			cMat62:= SG2->G2_MAT62;cMp62 := SG2->G2_MP62
			cMat63:= SG2->G2_MAT63;cMp63 := SG2->G2_MP63

			cCipa			:= SG2->G2_CIPA
			
			if SG2->G2_CEP == "S"
				cCep		:= "An·lise Dimensional de 03 peÁas"
			else
				cCep		:= ""
			endif
			
			DbSelectArea("SH1")
			DbGotop()
			DbSetOrder(1)
			DbSeek(xFilial("SH1")+cRecurso)
			cRecurso += "  " + subs(SH1->H1_DESCRI,1,15)
			cCustoRecurso := alltrim(SH1->H1_CCUSTO)
			
			DbSelectArea("SH4")
			DbGotop()
			DbSetOrder(1)
			if	DbSeek(xFilial("SH4")+cFerram)
				//cFerram += "  " + alltrim(SH4->H4_DESCRI) + " / " + alltrim(SH4->H4_LOCAL)
				/* C2 Consultoria - 13/06 - Ajustar a ordem dos campos a serem impressos */
				cFerram += iif(!empty(SH4->H4_LOCAL),"/"+alltrim(SH4->H4_LOCAL), "") + "  " + alltrim(substr(SH4->H4_DESCRI,1,15))
				/* Fim */
				cPAGINA := ALLTRIM(SH4->H4_PAGINA)
			endif
			
			//*********************************** ENVIA CABECALHO E FASES PARA IMPRESSAO ***********************************
			
			//Se n„o for retrabalho ou reprocesso
	///		If !lRetrabalho .And. !lReprocesso
			If !lReprocesso
				ImprimeFases(nOrderOP,lSegundo)
			EndIf
			
			if (!Empty(cMat49).or. !Empty(cMat50).or. !Empty(cMat51).or. !Empty(cMat52) .or. !Empty(cMat53) .or. !Empty(cMat54) .or. !Empty(cMat55) .or. !Empty(cMat56) .or. !Empty(cMat57) .or. !Empty(cMat58) .or. !Empty(cMat59) .or. !Empty(cMat60) .or. !Empty(cMat61) .or. !Empty(cMat62) .or. !Empty(cMat63))
				oPrn:Say( 0120, 2100,"P·g. 1/3",oFont12,100 ) //imprime pagina por fase.
			elseif (!Empty(cMat17) .or. !Empty(cMat18) .or. !Empty(cMat19) .or. !Empty(cMat20) .or. !Empty(cMat21) .or. !Empty(cMat22) .or. !Empty(cMat23) .or. !Empty(cMat24) .or. !Empty(cMat25) .or. !Empty(cMat26) .or. !Empty(cMat27) .or. !Empty(cMat28) .or. !Empty(cMat29) .or. !Empty(cMat30) .or. !Empty(cMat31) .or. !Empty(cMat32) .or. !Empty(cMat33) .or. !Empty(cMat34) .or. !Empty(cMat35) .or. !Empty(cMat36) .or. !Empty(cMat37) .or. !Empty(cMat38) .or. !Empty(cMat39) .or. !Empty(cMat40) .or. !Empty(cMat41) .or. !Empty(cMat42) .or. !Empty(cMat43) .or. !Empty(cMat44).or. !Empty(cMat45).or. !Empty(cMat46).or. !Empty(cMat47).or. !Empty(cMat48))
				oPrn:Say( 0120, 2100,"P·g. 1/2",oFont12,100 ) //imprime pagina por fase.
			else
				oPrn:Say( 0120, 2100,"P·g. 1/1",oFont12,100 ) //imprime pagina por fase.
			endIf

			//*************************************************************************************************************************************
			
			//*********************************** ENVIA MATERIAIS PARA IMPRESSAO *************************************************
			/*If !Empty(cObs2)
				oPrn:FillRect( {nAjuste+110, 50 , nAjuste+135, 2345}, oBrush1 )
			Endif*/
			
			if cUM <> "JG"	// SOMENTE IMPRIME PARA MPs QUANDO UM FOR DIF. DE JOGO
				InspecaoNormal()
				fDadosRec(AllTrim(SH1->H1_CODIGO))
				if !Empty(cMat01)
					nAjuste +=  80
					BuscaDadosMP(cMat01,cMp1)
					if !Empty(cMat02)
						nAjuste += 70
						BuscaDadosMP(cMat02,cMp2)
					EndIf
					if !Empty(cMat03)
						nAjuste += 70
						BuscaDadosMP(cMat03,cMp3)
					EndIf
					if !Empty(cMat04)
						nAjuste += 70
						BuscaDadosMP(cMat04,cMp4)
					EndIf
					if !Empty(cMat05)
						nAjuste += 70
						BuscaDadosMP(cMat05,cMp5)
					endif
					
					if !Empty(cMat06)
						nAjuste += 70
						BuscaDadosMP(cMat06,cMp6)
					endif
					
					if !Empty(cMat07)
						nAjuste += 70
						BuscaDadosMP(cMat07,cMp7)
					endif
					if !Empty(cMat08)
						nAjuste += 70
						BuscaDadosMP(cMat08,cMp8)
					endif

					if !Empty(cMat09)
						nAjuste += 70
						BuscaDadosMP(cMat09,cMp9)
					endif
					if !Empty(cMat10)
							nAjuste += 70
							BuscaDadosMP(cMat10,cMp10)
					endif
					if !Empty(cMat11)
							nAjuste += 70
							BuscaDadosMP(cMat11,cMp11)
					endif
					if !Empty(cMat12)
							nAjuste += 70
							BuscaDadosMP(cMat12,cMp12)
					endif
					if !Empty(cMat13)
							nAjuste += 70
							BuscaDadosMP(cMat13,cMp13)
					endif
					if !Empty(cMat14)
							nAjuste += 70
							BuscaDadosMP(cMat14,cMp14)
					endif
					if !Empty(cMat15)
							nAjuste += 70
							BuscaDadosMP(cMat15,cMp15)
					endif
					if !Empty(cMat16)
							nAjuste += 70
							BuscaDadosMP(cMat16,cMp16)
					endif
								
					If !lRetrabalho .And. !lReprocesso
						ImprimeMPU()
					EndIf
				endif
			endif //
			//*************************************************************************************************************************************
			
			
			//**** ENVIA APROVEITAMENTOS PARA IMPRESSAO
			if cUM <> "JG"	// SOMENTE IMPRIME PARA MPs QUANDO UM FOR DIF. DE JOGO
				BuscaAPR()
			endif
			
			if cUM == "JG"
				InspecaoJG()
				BuscaSG1()
			endif
			
			//**** ENVIA CIPA PARA IMPRESSAO
			
			if cUM <> "JG" .AND. !Empty(cCipa)
				ImprimeCIPA()
			endif
			
			If lRetrabalho .Or. lReprocesso
				LinhasCodQuant(5)
				nAjuste := 380
			Else
				ImprimeRodape()
			EndIf

			If  lReprocesso
///			If lRetrabalho .Or. lReprocesso
				AADD(aImpressos, cNum + cItem + cSequen)
			EndIf

			oPrn:EndPage() //finaliza a pagina de impressao <--------------------
			
		/****************************************************************************************************************************************************************************************
			Data...........: 06.09.2019
			Autor: Willian Wamser Rosa
			DescricaoÖ: Apartir daqui criei uma segunda e terceira p·gina para que a empresa Servitec tenha mais de 8 itens na impress„o da OP gere mais duas folhas com o restante dos materiais para impress„o.
			*****************************************************************************************************************************************************************************************/
			
			IF(!EMPTY(SG2->G2_MAT17).Or. !EMPTY(SG2->G2_MAT18).Or. !EMPTY(SG2->G2_MAT19).Or. !EMPTY(SG2->G2_MAT20).Or. !EMPTY(SG2->G2_MAT21).Or. !EMPTY(SG2->G2_MAT22).Or. !EMPTY(SG2->G2_MAT23).Or. !EMPTY(SG2->G2_MAT24).Or. !EMPTY(SG2->G2_MAT25).Or. !EMPTY(SG2->G2_MAT26).Or. !EMPTY(SG2->G2_MAT27).Or. !EMPTY(SG2->G2_MAT28).Or. !EMPTY(SG2->G2_MAT29).Or. !EMPTY(SG2->G2_MAT30).Or. !EMPTY(SG2->G2_MAT31).Or. !EMPTY(SG2->G2_MAT32).Or. !EMPTY(SG2->G2_MAT33).Or. !EMPTY(SG2->G2_MAT34).Or. !EMPTY(SG2->G2_MAT35).Or. !EMPTY(SG2->G2_MAT36) .Or. !EMPTY(SG2->G2_MAT37).Or. !EMPTY(SG2->G2_MAT38).Or. !EMPTY(SG2->G2_MAT39).Or. !EMPTY(SG2->G2_MAT40).Or. !EMPTY(SG2->G2_MAT41).Or. !EMPTY(SG2->G2_MAT42).Or. !EMPTY(SG2->G2_MAT43).Or. !EMPTY(SG2->G2_MAT44).Or. !EMPTY(SG2->G2_MAT45).Or. !EMPTY(SG2->G2_MAT46).Or. !EMPTY(SG2->G2_MAT47).Or. !EMPTY(SG2->G2_MAT48))
										
				oPrn:StartPage() //inicia a pagina de impressao   <--------------------
				
				ImprimeCabecalho()
///				If !lRetrabalho .And. !lReprocesso
				If !lReprocesso
					ImprimeFases(nOrderOP,lSegundo)
				EndIf
				
				if (!Empty(cMat49) .or. !Empty(cMat50) .or. !Empty(cMat51) .or. !Empty(cMat52) .or. !Empty(cMat53) .or. !Empty(cMat54) .or. !Empty(cMat55) .or. !Empty(cMat56) .or. !Empty(cMat57) .or. !Empty(cMat58) .or. !Empty(cMat59) .or. !Empty(cMat60) .or. !Empty(cMat61) .or. !Empty(cMat62) .or. !Empty(cMat63))
					oPrn:Say( 0120, 2100,"P·g. 2/3",oFont12,100 ) //imprime pagina por fase.
				
				elseif (!Empty(cMat17) .or. !Empty(cMat18) .or. !Empty(cMat19) .or. !Empty(cMat20) .or. !Empty(cMat21) .or. !Empty(cMat22) .or. !Empty(cMat23) .or. !Empty(cMat24) .or. !Empty(cMat25) .or. !Empty(cMat26) .or. !Empty(cMat27) .or. !Empty(cMat28) .or. !Empty(cMat29) .or. !Empty(cMat30) .or. !Empty(cMat31) .or. !Empty(cMat32) .or. !Empty(cMat33) .or. !Empty(cMat34) .or. !Empty(cMat35) .or. !Empty(cMat36) .or. !Empty(cMat37) .or. !Empty(cMat38) .or. !Empty(cMat39) .or. !Empty(cMat40) .or. !Empty(cMat41) .or. !Empty(cMat42) .or. !Empty(cMat43) .or. !Empty(cMat44) .or. !Empty(cMat45) .or. !Empty(cMat46) .or. !Empty(cMat47) .or. !Empty(cMat48))
					oPrn:Say( 0120, 2100,"P·g. 2/2",oFont12,100 ) //imprime pagina por fase.
				endIf
				

				nAjuste += IIF(lRetrabalho .Or. lReprocesso, 100, 210)



			
				if !Empty(cMat17)
						nAjuste += 70
						BuscaDadosMP(cMat17,cMp17)
				endif
				if !Empty(cMat18)
						nAjuste += 70
						BuscaDadosMP(cMat18,cMp18)
				endif
				if !Empty(cMat19)
						nAjuste += 70
						BuscaDadosMP(cMat19,cMp19)
				endif
				if !Empty(cMat20)
						nAjuste += 70
						BuscaDadosMP(cMat20,cMp20)
				endif
				if !Empty(cMat21)
						nAjuste += 70
						BuscaDadosMP(cMat21,cMp21)
				endif
				if !Empty(cMat22)
						nAjuste += 70
						BuscaDadosMP(cMat22,cMp22)
				endif
				if !Empty(cMat23)
						nAjuste += 70
						BuscaDadosMP(cMat23,cMp23)
				endif
				if !Empty(cMat24)
						nAjuste += 70
						BuscaDadosMP(cMat24,cMp24)
				endif
				if !Empty(cMat25)
						nAjuste += 70
						BuscaDadosMP(cMat25,cMp25)
				endif
				if !Empty(cMat26)
						nAjuste += 70
						BuscaDadosMP(cMat26,cMp26)
				endif
				if !Empty(cMat27)
						nAjuste += 70
						BuscaDadosMP(cMat27,cMp27)
				endif
				if !Empty(cMat28)
						nAjuste += 70
						BuscaDadosMP(cMat28,cMp28)
				endif
				if !Empty(cMat29)
						nAjuste += 70
						BuscaDadosMP(cMat29,cMp29)
				endif
				if !Empty(cMat30)
						nAjuste += 70
						BuscaDadosMP(cMat30,cMp30)
				endif
				if !Empty(cMat31)
						nAjuste += 70
						BuscaDadosMP(cMat31,cMp31)
				endif
				if !Empty(cMat32)
						nAjuste += 70
						BuscaDadosMP(cMat32,cMp32)
				endif
				if !Empty(cMat33)
						nAjuste += 70
						BuscaDadosMP(cMat33,cMp33)
				endif
				if !Empty(cMat34)
						nAjuste += 70
						BuscaDadosMP(cMat34,cMp34)
				endif
				if !Empty(cMat35)
						nAjuste += 70
						BuscaDadosMP(cMat35,cMp35)
				endif
				if !Empty(cMat36)
						nAjuste += 70
						BuscaDadosMP(cMat36,cMp36)
				endif
				if !Empty(cMat37)
						nAjuste += 70
						BuscaDadosMP(cMat37,cMp37)
				endif
				if !Empty(cMat38)
						nAjuste += 70
						BuscaDadosMP(cMat38,cMp38)
				endif
				if !Empty(cMat39)
						nAjuste += 70
						BuscaDadosMP(cMat39,cMp39)
				endif
				if !Empty(cMat40)
						nAjuste += 70
						BuscaDadosMP(cMat40,cMp40)
				endif
				if !Empty(cMat41)
						nAjuste += 70
						BuscaDadosMP(cMat41,cMp41)
				endif
				if !Empty(cMat42)
						nAjuste += 70
						BuscaDadosMP(cMat42,cMp42)
				endif
				if !Empty(cMat43)
						nAjuste += 70
						BuscaDadosMP(cMat43,cMp43)
				endif
				if !Empty(cMat44)
						nAjuste += 70
						BuscaDadosMP(cMat44,cMp44)
				endif
				if !Empty(cMat45)
						nAjuste += 70
						BuscaDadosMP(cMat45,cMp45)
				endif
				if !Empty(cMat46)
						nAjuste += 70
						BuscaDadosMP(cMat46,cMp46)
				endif
				if !Empty(cMat47)
						nAjuste += 70
						BuscaDadosMP(cMat47,cMp47)
				endif
				if !Empty(cMat48)
						nAjuste += 70
						BuscaDadosMP(cMat48,cMp48)
				endif
			

				oPrn:EndPage() //finaliza a pagina de impressao   <--------------------
			
			endIf
			
			//INICIAR TERCEIRA PAGINA
			IF(!EMPTY(SG2->G2_MAT49).Or.!EMPTY(SG2->G2_MAT50).Or.!EMPTY(SG2->G2_MAT51).Or.!EMPTY(SG2->G2_MAT52).Or.!EMPTY(SG2->G2_MAT53).Or. !EMPTY(SG2->G2_MAT54).Or. !EMPTY(SG2->G2_MAT55).Or. !EMPTY(SG2->G2_MAT56).Or. !EMPTY(SG2->G2_MAT57).Or. !EMPTY(SG2->G2_MAT58).Or. !EMPTY(SG2->G2_MAT59).Or. !EMPTY(SG2->G2_MAT60).Or. !EMPTY(SG2->G2_MAT61).Or. !EMPTY(SG2->G2_MAT62).Or. !EMPTY(SG2->G2_MAT63))
										
				oPrn:StartPage() //inicia a pagina de impressao   <--------------------
				
				ImprimeCabecalho()
///				If !lRetrabalho .And. !lReprocesso
				If !lReprocesso
					ImprimeFases(nOrderOP,lSegundo)
				EndIf
				
				if (!Empty(cMat49) .or.!Empty(cMat50) .or.!Empty(cMat51) .or.!Empty(cMat52) .or. !Empty(cMat53) .or. !Empty(cMat54) .or. !Empty(cMat55) .or. !Empty(cMat56) .or. !Empty(cMat57) .or. !Empty(cMat58) .or. !Empty(cMat59) .or. !Empty(cMat60) .or. !Empty(cMat61) .or. !Empty(cMat62) .or. !Empty(cMat63))
					oPrn:Say( 0120, 2100,"P·g. 3/3",oFont12,100 ) //imprime pagina por fase.
				endIf

				nAjuste += IIF(lRetrabalho .Or. lReprocesso, 100, 210)

			
				if !Empty(cMat49)
						nAjuste += 70
						BuscaDadosMP(cMat49,cMp49)
				endif
				if !Empty(cMat50)
						nAjuste += 70
						BuscaDadosMP(cMat50,cMp50)
				endif
				if !Empty(cMat51)
						nAjuste += 70
						BuscaDadosMP(cMat51,cMp51)
				endif
				if !Empty(cMat52)
						nAjuste += 70
						BuscaDadosMP(cMat52,cMp52)
				endif
				if !Empty(cMat53)
						nAjuste += 70
						BuscaDadosMP(cMat53,cMp53)
				endif
				if !Empty(cMat54)
						nAjuste += 70
						BuscaDadosMP(cMat54,cMp54)
				endif
				if !Empty(cMat55)
						nAjuste += 70
						BuscaDadosMP(cMat55,cMp55)
				endif
				if !Empty(cMat56)
						nAjuste += 70
						BuscaDadosMP(cMat56,cMp56)
				endif
				if !Empty(cMat57)
						nAjuste += 70
						BuscaDadosMP(cMat57,cMp57)
				endif
				if !Empty(cMat58)
						nAjuste += 70
						BuscaDadosMP(cMat58,cMp58)
				endif
				if !Empty(cMat59)
						nAjuste += 70
						BuscaDadosMP(cMat59,cMp59)
				endif
				if !Empty(cMat60)
						nAjuste += 70
						BuscaDadosMP(cMat60,cMp60)
				endif
				if !Empty(cMat61)
						nAjuste += 70
						BuscaDadosMP(cMat61,cMp61)
				endif
				if !Empty(cMat62)
						nAjuste += 70
						BuscaDadosMP(cMat62,cMp62)
				endif
				if !Empty(cMat63)
						nAjuste += 70
						BuscaDadosMP(cMat63,cMp63)
				endif
				
			oPrn:EndPage() //finaliza a pagina de impressao   <--------------------
			
			endIf

			//*** proxima Fase
			DbSelectArea("SG2")
			DbSkip()
			nOrderOP++
			lSegundo := .T.


		End
		//*** proxima OP

		
		If FunName()=="VED170" .or.FunName()=="VED175".or.FunName()=="VED198".or.FunName()=="VED331"

			lProx:=.T.

			If FunName()=="VED175".or.FunName()=="VED198".or.FunName()=="VED331"
				cOPItem:=SC2->C2_NUM+SC2->C2_ITEM
		
				If(FunName()<>"VED331")
					DbSelectArea("SC2")
					DbSkip()
				Else
					DBCloseArea()
					p:=p+1
				EndIf
				
				If cOPItem==SC2->C2_NUM+SC2->C2_ITEM
					lProx:=.F.
				Endif

			Endif
			
			If lProx
				nOP170++
				If nOP170<=Len(aVD171OPS)
					cOPDe	:=Subs(aVD171OPS[nOP170],3,11)  //// Chamada rotina de an·lise de pedido do PCP 
					cOPAte	:=Subs(aVD171OPS[nOP170],3,11)
					SC2->(DbSeek(xFilial("SC2")+cOPDe))
				Else
					cOPAte:=""
				Endif
		
			Endif
		Else
			DbSelectArea("SC2")
			DbSkip()
		Endif
	ElseIf(!FunName()=="VED331")
			DbSelectArea("SC2")
			DbSkip()
	Else
		p:=p+1
	EndIf

EndDo

if MV_PAR05 == 1
	oPrn:Preview()
else
	oPrn:Print()
endif
MS_Flush()

Return

Static Function ImprimeCabecalho()

Local cTipoOp		:= IIF(lRetrabalho, "Retrabalho de Estoque", IIF(lReprocesso, "Retrabalho OP em aberto", ""))

oBrush1 := TBrush():New( , CLR_BLACK )
///oPrn:FillRect( {52, 1550, 100, 2040}, oBrush1 )

///oPrn:FillRect( {100, 10, 200, 200}, oBrush1 )


//Montando a parte superior
//        lin   col   lin   col
oPrn:Box (0050, 0050, 0475, 2270) // caixa

oPrn:Say( 0077, 0054,"VEDAMOTORS  O.P.:",oFont10,100)
oPrn:Say( 0077, 0420,cNum + "  " + cItem + "  " + cSequen,oFont10,100 ) //impressao nr. da OP

oPrn:Say( 0077, 0700,"Produto:",oFont10,100 ) //impressao codigo do produto
oPrn:Say( 0077, 0858,cProduto,oFont10,100 ) //impressao codigo do produto

oPrn:Say( 0077, 1107,"Grupo/Tipo: ",oFont10,100 ) //impressao GROUP/TIPO do produto
oPrn:Say( 0077, 1317,alltrim(cGrupo)+"/"+cTipoPro,oFont10,100 ) //impressao GROUP/TIPO do produto
//oPrn:Say( 0077, 1180,"Grupo/Tipo: ",oFont10,100 ) //impressao GROUP/TIPO do produto
//oPrn:Say( 0077, 1390,alltrim(cGrupo)+"/"+cTipoPro,oFont10,100 ) //impressao GROUP/TIPO do produto


oPrn:FillRect( {52, 1464, 100, 1960}, oBrush1 )
oPrn:Say( 0077, 1464,"Quant.:",oFont12,100, CLR_WHITE  ) //impressao da quantidade
oPrn:Say( 0077, 1614,TRANSF(nQuant,"@E 999,999.99"),oFont12,100, CLR_WHITE ) //impressao da quantidade
/*oPrn:FillRect( {52, 1550, 100, 2040}, oBrush1 )
oPrn:Say( 0077, 1550,"Quant.:",oFont12,100, CLR_WHITE  ) //impressao da quantidade
oPrn:Say( 0077, 1710,TRANSF(nQuant,"@E 999,999.99"),oFont12,100, CLR_WHITE ) //impressao da quantidade*/

///oPrint:Say( 10,10,"Texto para visualizaÁ„o",oFont1,1400,CLR_HRED )

oPrn:Say( 0077, 1809,"UN.:",oFont12,100, CLR_WHITE ) //impressao da unidade
oPrn:Say( 0077, 1899,cUm,oFont12,100, CLR_WHITE ) //impressao da unidade
/*oPrn:Say( 0077, 1920,"UN.:",oFont12,100, CLR_WHITE ) //impressao da unidade
oPrn:Say( 0077, 1990,cUm,oFont12,100, CLR_WHITE ) //impressao da unidade*/

oPrn:Say( 0077, 1962,"Emissao:" + Dtoc(dEmissao),oFont10,100 ) //impressao da emissao
/*oPrn:Say( 0077, 2050,"Emissao:" + Dtoc(dEmissao),oFont10,100 ) //impressao da emissao*/

oPrn:Say( 0147, 0490,substr(cDesc,1,80),oFont9,100 ) //impressao descricao do produto

oPrn:FillRect( {0162, 0490, 0210, 1000}, oBrush1 )
oPrn:Say( 0197, 0490,"Qtd Pad.:",oFont16,100, CLR_WHITE ) //impressao Qtd Pad
oPrn:Say( 0197, 0750,TRANSF(nQe,"@E 999,999.99"),oFont16,100, CLR_WHITE ) //impressao B1_QE
If cFilant<>"03"
	oPrn:Say( 0197, 1100,"Localizacao: ",oFont10,100 ) //impressao Localizacao
	oPrn:Say( 0197, 1400,cLocFis,oFont10,100 ) //impressao B1_LOCFIS
Else
   	Z08->(DBSetOrder(5))   ///Z08_FILIAL+Z08_FILDES+Z08_OPDEST                                                                                                                                
	oPrn:Say( 0197, 1100,"Sequencia: ",oFont10,100 ) //impressao da sequencia
    If Z08->(DBSeek(xFilial("Z08")+cFilant+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)))     
		oPrn:Say( 0197, 1400,Z08->Z08_SEQ,oFont10,100 ) 
    Endif
Endif

cSusp := ""
oPrn:Say( 0197, 1800,"P.C.P:",oFont10,100 ) //impressao Localizacao
oPrn:Say( 0197, 1950,Dtoc(SC2->C2_DTPRO),oFont14,100 ) //impressao BASEADO EM B1_SUSP
////oPrn:Say( 0197, 1950,cSusp,oFont10,100 ) //impressao BASEADO EM B1_SUSP

oPrn:Say( 0247, 0490,"Cliente:",oFont10,100 ) //impressao CLIENTE
oPrn:Say( 0247, 0750,cCliente,oFont10,100 ) //impressao BASEADO EM C2_CLIENT2 E C2_NOMCLI

oPrn:Say( 0247, 0490,"Cliente:",oFont10,100 ) //impressao CLIENTE
oPrn:Say( 0247, 0750,cCliente,oFont10,100 ) //impressao BASEADO EM C2_CLIENT2 E C2_NOMCLI

oPrn:Say( 0247, 1800,"Idioma :",oFont10,100 ) //impressao Localizacao
oPrn:Say( 0247, 1950,cIdioma,oFont14,100 ) //impressao BASEADO EM B1_SUSP


if cLn <> ""
	oPrn:Say( 0317, 0054,cLn,oFont13,100 ) //impressao MENSAGEM
endif

if cLn2 <> ""
	oPrn:Say( 0317, 0054,cLn2,oFont12,100 ) //impressao MENSAGEM
endif

If !Empty(cTipoOp)
	
	cTipoOp += ": " + AllTrim(Posicione("SC2",1,xFilial("SC2")+cNum+cItem+cSequen,"C2_MOTIRET"))
	
	oPrn:Say(0400, 0054, cTipoOp, oFont14, 100)
Else
	ImprimeDemandas()
EndIf

//IMPRESSAO DA ORDEM EM CODIGO DE BARRAS
cOrdem := cNum+cItem+cSequen
//MSBAR("CODE128", 1.5 , 1 ,ALLTRIM(cOrdem),oPrn,.f.,NIL,.T.,0.03,1.5,NIL,oFont13,NIL,.F.) //0.012
oPrn:Code128(0140, 0070, cOrdem,0.9,48,,oFont)
//*************

//Linhas de descriÁ„o do serviÁo para retrabalho/reprocesso
If lRetrabalho .Or. lReprocesso
	
	nAjuste+=170
	
	oPrn:Say(nAjuste, 0054,"ServiÁo Realizado",oFont14,100)
	
	nAjuste+= 140
	oPrn:Line(nAjuste,050,nAjuste,2270)
	nAjuste+= 70
	oPrn:Line(nAjuste,050,nAjuste,2270)
	nAjuste+= 70
	oPrn:Line(nAjuste,050,nAjuste,2270)
	
EndIf
//---------------------------------

Return

Static Function ImprimeFases(nOrderOP,lSegundo)
Local aRecAlt:={}
//** IMPRESSAO DAS FASES

nAjuste 		  := 0480 //ALTERADO - IVAN (09/02/2011)

oPrn:Box( nAjuste, 0050, nAjuste+210,2270) // caixa
If !lSegundo
	oPrn:Box( nAjuste, 0660, nAjuste+210,2270) // caixa
	aRecAlt:=fBuscaAlt(nOrderOP)
Endif

oPrn:Say( nAjuste+40, 0054,"Fase:",oFont12,100 ) //impressao FASE
///oPrn:Say( nAjuste+40, 0460,cOperac + "  " + cDescri,oFont10,100 ) //impressao Z1_DESCRIC
oPrn:Say( nAjuste+40, 200,cOperac + "  " + cDescri,oFont10,100 ) //impressao Z1_DESCRIC
If !lSegundo
	oPrn:Say( nAjuste+40, 0670,"Recursos Alternativos:",oFont12,100 ) //impressao FASE
Endif
////MSBAR("CODE128", 4.8 , 1.9 ,ALLTRIM("0"+cOperac),oPrn,.f.,NIL,.T.,0.0250,1.3,NIL,oFont13,NIL,.F.) //0.012

oPrn:Box (nAjuste, 1270, nAjuste+70,1700) // caixa
oPrn:Say(nAjuste+40, 1274,"Produtividade PÁs/Hora:",oFont92,100) //impressao Ficha de Seguranca
//oPrn:Say(nAjuste+40, 1630,TRANSF(nProdutiv,"@E 99,999.99"),oFont92,100) //impressao Ficha de Seguranca

oPrn:Box (nAjuste, 1700, nAjuste+210,1985) // caixa
oPrn:Say(nAjuste+40, 1704,"Total Produzido",oFont10,100) //impressao Qtd Produzida

oPrn:Say(nAjuste+40, 1989,"Qtd.Perda",oFont10,100) //impressao Qtd Produzida

nAjuste += 70

oPrn:Box (nAjuste, 1270, nAjuste+70,1700) // caixa
//oPrn:Say(nAjuste+40, 1354,"Produtiv.Real:",oFont92,100) //impressao Produtividade
oPrn:Say(nAjuste+40, 1295,TRANSF(nProdutiv,"@E 99,999.99"),oFont92,100) //impressao Ficha de Seguranca

oPrn:Say( nAjuste-5, 0054,"Recurso:",oFont92,100 ) //impressao RECURSO
///oPrn:Say( nAjuste-5, 0640,cRecurso,oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
oPrn:Say( nAjuste-5, 0200,cRecurso,oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
If !lSegundo
	oPrn:Say( nAjuste-5, 0670,substr(aRecAlt[1],1,31),oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif
oPrn:Say( nAjuste+40, 0054,"Centro Custo:",oFont92,100 ) //impressao CC RECURSO
///oPrn:Say( nAjuste+40, 0700,cCustoRecurso,oFont92,100 ) //impressao CC RECURSO
oPrn:Say( nAjuste+40, 0260,cCustoRecurso,oFont92,100 ) //impressao CC RECURSO
If !lSegundo
	oPrn:Say( nAjuste+40, 0670,aRecAlt[2],oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif
nAjuste += 70

oPrn:Say( nAjuste+40, 0054,"Fer:",oFont92,100 ) //impressao ferramenta
///oPrn:Say( nAjuste+40, 0660,cFerram,oFont92,100 ) //impressao H4_DESCRI + H4_LOCAL
oPrn:Say( nAjuste+40, 0160,cFerram,oFont92,100 ) //impressao H4_DESCRI + H4_LOCAL
If !lSegundo
	oPrn:Say( nAjuste+40, 0670,aRecAlt[3],oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif
oPrn:Box (nAjuste, 1270, nAjuste+210,1700) // caixa
oPrn:Say(nAjuste+38, 1274,"Tempo Prod:",oFont92,100) //impressao tempo producao

cTempoProd := Trim(Str(Int(nTempoProd))) + ":" + Trim(Str(Round((nTempoProd-Int(nTempoProd))*60,0)))
//oPrn:Say(nAjuste+40, 1620,TRANSF(nTempoProd,"@E 999.99"),oFont92,100) //impressao tempo producao
if (nTempoProd-Int(nTempoProd))*60 < 10
	oPrn:Say(nAjuste+38, 1620,TRANSF(Int(nTempoProd),"@E99")+":"+"0"+TRANSF(Round((nTempoProd-Int(nTempoProd))*60,0),"@E09"),oFont92,100) //impressao tempo producao
else
	oPrn:Say(nAjuste+38, 1620,TRANSF(Int(nTempoProd),"@E99")+":"+TRANSF(Round((nTempoProd-Int(nTempoProd))*60,0),"@E09"),oFont92,100) //impressao tempo producao
endif

nAjuste  += 71 // incrementar o ajuste

oPrn:Box (nAjuste, 0050, nAjuste+70,0600) // caixa
oPrn:Say( nAjuste+40, 0054,"Recurso Utilizado:",oFont92,100 ) //impressao RECURSO UTILIZADO

oPrn:Box (nAjuste, 0600, nAjuste+70,1100) // caixa
oPrn:Say( nAjuste+40, 0604,"Set-Up Inicio:",oFont92,100 ) //impressao setup inicio

oPrn:Box (nAjuste, 1100, nAjuste+70,1600) // caixa
oPrn:Say( nAjuste+40, 1104,"Set-Up Fim:",oFont92,100 ) //impressao setup fim

oPrn:Box (nAjuste, 1600, nAjuste+70,2265) // caixa
oPrn:Say( nAjuste+40, 1604,"Data de Conclusao:",oFont92,100 ) //impressao data de conclusao

nAjuste += 70
/*oPrn:Box (nAjuste, 0050, nAjuste+70,0650) // caixa
oPrn:Say( nAjuste+40, 0054,"N. Lote:",oFont92,100 ) //impressao nr. lote*/

//oPrn:Box (nAjuste, 0600, nAjuste+70,2270) // caixa
//oPrn:Say( nAjuste+40, 0604,"PI.: " + cCep,oFont92,100 ) //impressao nr. lote
oPrn:Box (nAjuste, 0050, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+40, 0054,"PI.: " + cCep,oFont92,100 ) //impressao nr. lote

/*oPrn:Box (nAjuste, 1300, nAjuste+70,1800) // caixa
oPrn:Say(nAjuste+40, 1304,"Ficha Seguranca:",oFont92,100) //impressao Ficha de Seguranca
oPrn:Say(nAjuste+40, 4090,cFicha,oFont92,100) //impressao Ficha de Seguranca*/

oPrn:Box (nAjuste, 1300, nAjuste+70,1800) // caixa
oPrn:Say(nAjuste+40, 1304,"P·g. CritÈrio Visual:",oFont92,100) //impressao CritÈrio visual embalagem
oPrn:Say(nAjuste+40, 1620,cCritVis,oFont92,100) //impressao CritÈrio visual embalagem

If Empty(cPagina)
	cPagina	:= ""
EndIf                    

oPrn:Box (nAjuste, 1800, nAjuste+70,2268) // caixa
oPrn:Say(nAjuste+40, 1804,"Pagina:",oFont92,100) //impressao Criterio
oPrn:Say(nAjuste+40, 1940,cPAGINA,oFont17,100) //impressao H4_PAGINA

nAjuste  += 70 //incrementar o ajuste

oPrn:Box (nAjuste, 0050, nAjuste+70,2270) // caixa
oPrn:Box (nAjuste+70, 0050, nAjuste+140,2270) // caixa
oPrn:Box (nAjuste+140, 0050, nAjuste+210,2270) // caixa


oBrush1 := TBrush():New( , CLR_BLACK )
//cObs2:=" ABC DEF "
//cObs3:=" ABC DEF "
If !Empty(cObs)
	oPrn:FillRect( {nAjuste+20, 50 , nAjuste+68, 2265}, oBrush1 )
Endif

If !Empty(cObs2)
	oPrn:FillRect( {nAjuste+85, 50 , nAjuste+135, 2265}, oBrush1 )
Endif

If !Empty(cObs3)
	oPrn:FillRect( {nAjuste+155, 50 , nAjuste+208, 2265}, oBrush1 )
Endif

oPrn:Say( nAjuste+ 40, 0054,cObs,oFont10,100, CLR_WHITE ) //obs
oPrn:Say( nAjuste+ 85, 0054,cObs2,oFont10,100, CLR_WHITE ) //obs 2
oPrn:Say( nAjuste+405, 0054,cObs3,oFont10,100, CLR_WHITE ) //obs 3¥

//*****************************************************************************************************
return

Static Function InspecaoNormal()
//Imprimindo Inspecao
nAjuste += IIF(lRetrabalho .Or. lReprocesso, 100, 210)

oPrn:Box (nAjuste, 0050, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+40, 1075,"Registro de Inspecao",oFont12,100 ) //impressao Registro de Inspecao

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Insp Inicial:",oFont10,100 ) //impressao insp inicial
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Insp Inicial:",oFont10,100 ) //impressao insp inicial
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Data Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Hora Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Data Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Hora Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Operador:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Insp Final:",oFont10,100 ) //impressao insp final
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Insp Final:",oFont10,100 ) //impressao insp final
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Quant. Produzida:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Pecas Mortas:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  VED114B    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥  13/07/21∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥FunÁ„o para criar molduras conforme o recurso da OP.        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function fDadosRec(cRecurso)

	Local cSetorProd:=""

	DbSelectArea("SH1")
	DbSetOrder(1)
	DbSeek(xFilial("SH1")+cRecurso)

	cSetorProd:=SH1->H1_SETPROD

	If(cSetorProd=='001') //Corte Vinco
		
		nAjuste += 80
		
		oPrn:Box (nAjuste, 0050, nAjuste+140,0350) // caixa
		oPrn:Say( nAjuste+75, 0054,"Corte Vinco",oFont10,100 ) 

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+140,0850) // caixa
		oPrn:Box (nAjuste, 0350, nAjuste+70,0600) // caixa
		oPrn:Say( nAjuste+40, 354,"AvanÁo",oFont10,100 ) 
						
		// 2 COLUNA
		oPrn:Box (nAjuste, 0600, nAjuste+70,0850) // caixa
		
		// 3 coluna
		oPrn:Box (nAjuste, 0850, nAjuste+70,1350) // caixa
		oPrn:Say( nAjuste+40, 854,"Qtde. PÁ p/ AvanÁo",oFont10,100 ) 
		oPrn:Box (nAjuste+70, 0850, nAjuste+140,1350) // caixa
		oPrn:Say( nAjuste+110, 0854,"Qtde. PÁ p/ Folha",oFont10,100 ) 

		// 4 COLUNA
		oPrn:Box (nAjuste, 1350, nAjuste+70,1600) // caixa
		oPrn:Box (nAjuste+70, 1350, nAjuste+140,1600) // caixa

		// 5 COLUNA
		oPrn:Box (nAjuste, 1600, nAjuste+140,1850) // caixa
		oPrn:Say( nAjuste+75, 1604,"Lote",oFont10,100 ) 
		
		// 6 COLUNA
		oPrn:Box (nAjuste, 1850, nAjuste+140,2270) // caixa
						
		nAjuste += 70
	ElseIf(cSetorProd=='002') //Balancim
		
		nAjuste += 80
		
		oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
		oPrn:Say( nAjuste+40, 0054,"Balancim",oFont10,100 )

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+70,0600) // caixa
		oPrn:Say( nAjuste+40, 354,"Peso",oFont10,100 ) 
								
		// 2 COLUNA
		oPrn:Box (nAjuste, 0600, nAjuste+70,0850) // caixa
		
		//3 coluna
		oPrn:Box (nAjuste, 0850, nAjuste+70,1350) // caixa
		oPrn:Say( nAjuste+40, 854,"Qtde. PÁ p/ Chapa",oFont10,100 )
		
		// 4 COLUNA
		oPrn:Box (nAjuste, 1350, nAjuste+70,1600) // caixa
		
		// 5 COLUNA
		oPrn:Box (nAjuste, 1600, nAjuste+70,1850) // caixa
		oPrn:Say( nAjuste+40, 1604,"Lote",oFont10,100 ) 
		
		// 6 COLUNA
		oPrn:Box (nAjuste, 1850, nAjuste+70,2270) // caixa
						
	ElseIf(cSetorProd=='003') //ESTAMPO
		
		nAjuste += 80
		
		oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
		oPrn:Say( nAjuste+40, 0054,"Estampo",oFont10,100 ) //

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+70,0600) // caixa
		oPrn:Say( nAjuste+40, 354,"Peso",oFont10,100 ) 
								
		// 2 COLUNA
		oPrn:Box (nAjuste, 0600, nAjuste+70,1600) // caixa
		
		// 3 COLUNA		
		oPrn:Box (nAjuste, 1600, nAjuste+70,1850) // caixa
		oPrn:Say( nAjuste+40, 1604,"Lote",oFont10,100 ) 

		// 4 COLUNA
		oPrn:Box (nAjuste, 1850, nAjuste+70,2270) // caixa
				
	ElseIf(cSetorProd=='004')//Laser
		
		nAjuste += 80

		oPrn:Box (nAjuste, 0050, nAjuste+210,0350) // caixa
		oPrn:Say( nAjuste+110, 0054,"Laser",oFont10,100 ) 

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+70,0600) // caixa
		oPrn:Say( nAjuste+40, 354,"Largura",oFont10,100 ) 
		oPrn:Box (nAjuste, 0350, nAjuste+140,0600) // caixa
		oPrn:Say( nAjuste+110, 0354,"Comprimento",oFont10,100 ) 
		oPrn:Box (nAjuste, 0350, nAjuste+210,0600) // caixa
		oPrn:Say( nAjuste+405, 0354,"Peso Esp.",oFont10,100 ) 
		
		// 2 COLUNA
		oPrn:Box (nAjuste, 0600, nAjuste+70,0850) // caixa
		oPrn:Box (nAjuste, 0600, nAjuste+140,0850) // caixa
		oPrn:Box (nAjuste, 0600, nAjuste+210,0850) // caixa

		// 3 COLUNA
		oPrn:Box (nAjuste, 0850, nAjuste+210,1100) // caixa
		oPrn:Say( nAjuste+110, 0854,"Qtde. Chapa",oFont10,100 ) 
		
		// 4 COLUNA
		oPrn:Box (nAjuste, 1100, nAjuste+210,1600) // caixa		

		// 5 COLUNA
		oPrn:Box (nAjuste, 1600, nAjuste+210,1850) // caixa
		oPrn:Say( nAjuste+110, 1604,"Lote",oFont10,100 ) 
		
		// 6 COLUNA
		oPrn:Box (nAjuste, 1850, nAjuste+210,2270) // caixa
		
		nAjuste += 140
	ElseIf(cSetorProd=='005') //ELASTOMEROS
		
		nAjuste += 80

		oPrn:Box (nAjuste, 0050, nAjuste+210,0350) // caixa
		oPrn:Say( nAjuste+110, 0054,"Elastomeros",oFont10,100 ) 

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+210,0850) // caixa
		oPrn:Say( nAjuste+110, 354,"Peso Borracha",oFont10,100 ) 
				
		// 2 COLUNA
		oPrn:Box (nAjuste, 0850, nAjuste+210,1350) // caixa
		
		// 3 COLUNA
		oPrn:Box (nAjuste, 1350, nAjuste+70,1850) // caixa
		oPrn:Say( nAjuste+40, 1354,"Lote Borracha",oFont10,100 ) 
		oPrn:Box (nAjuste, 1350, nAjuste+140,1850) // caixa
		oPrn:Say( nAjuste+110, 1354,"Lote Inserto",oFont10,100 ) 
		oPrn:Box (nAjuste, 1350, nAjuste+210,1850) // caixa
		oPrn:Say( nAjuste+405, 1354,"Lote Mola",oFont10,100 ) 
		
		// 4 COLUNA
		oPrn:Box (nAjuste, 1850, nAjuste+70,2270) // caixa
		oPrn:Box (nAjuste, 1850, nAjuste+140,2270) // caixa
		oPrn:Box (nAjuste, 1850, nAjuste+210,2270) // caixa		
		
		nAjuste += 140
	
	ElseIf(cSetorProd=='006') //Aisa
			
		nAjuste += 80

		oPrn:Box (nAjuste, 0050, nAjuste+140,0350) // caixa
		oPrn:Say( nAjuste+75, 0054,"AISA",oFont10,100 ) 

		// 1 COLUNA
		oPrn:Box (nAjuste, 0350, nAjuste+70,0600) // caixa
		oPrn:Say( nAjuste+40, 354,"Peso",oFont10,100 ) 
		oPrn:Box (nAjuste, 0350, nAjuste+140,0600) // caixa
		oPrn:Say( nAjuste+110, 0354,"Peso",oFont10,100 ) 
				
		// 2 COLUNA
		oPrn:Box (nAjuste, 0600, nAjuste+70,1600) // caixa
		oPrn:Box (nAjuste, 0600, nAjuste+140,1600) // caixa
		
		oPrn:Box (nAjuste, 1600, nAjuste+140,1850) // caixa
		oPrn:Say( nAjuste+75, 1604,"Lote",oFont10,100 ) 
		
		oPrn:Box (nAjuste, 1850, nAjuste+70,2270) // caixa
		oPrn:Box (nAjuste, 1850, nAjuste+140,2270) // caixa
		
		nAjuste += 70

	EndIf

Return

Static Function InspecaoJG()
//Imprimindo Inspecao
nAjuste += 210

oPrn:Box (nAjuste, 0050, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+40, 1075,"Registro de Inspecao",oFont12,100 ) //impressao Registro de Inspecao

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Resultado:",oFont10,100 ) //impressao resultado
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Hora Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Data Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Hora Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Data Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Operador:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Quant. Produzida:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+40, 0054,"Pecas Mortas:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

Return


Static Function PreencheQuadros(linha)
Local i
if cUM <> "JG"
	nCol := 310
	for i:=1 to 8 //8 para 10 --Toni em 15/04/11
		oPrn:Box (linha, nCol, linha+70,nCol+244.5) // caixa
		nCol += 244.5
	next i
ElseIf cUM == "JG"
	nCol := 310
	for i:=1 to 8
		oPrn:Box (linha, nCol, linha+70,nCol+244.5) // caixa
		nCol += 244.5
	next i
endif
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED114B   ∫Autor  ≥Microsiga           ∫ Data ≥  12/08/15   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Busca dados da MP usada conforma estrutura x SG2           ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function BuscaDadosMP(produtoMP,tipo)
********************************************
Local nQtdRevi:=0

if tipo = "P"
	cTipo := "Princ."
else
	cTipo := "Alter."
endif

cProdutoMP := produtoMP

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+produtoMP)
cUmMP 		:= SB1->B1_UM
cTipoProMP	:= SB1->B1_TIPO
nPesoMP		:= SB1->B1_PESO
cDescMP 	:= SB1->B1_DESC
cLocFisMP	:= SB1->B1_LOCFIS
cSegUM		:= SB1->B1_SEGUM

if SB1->B1_SUSP == "S"
	cSuspMP		:= "SUSP"
else
	cSuspMP		:= ""
endif

//BUSCANDO DADOS EM SG1 PARA CALCULO DO PESO DA MP
//if cTipoProMP <> "AP"
	SG1->(DbSetOrder(1))
	SG1->(DbSeek(xFilial("SG1")+cProduto+produtoMP))
	While SG1->(!Eof()).and. xFilial("SG1")==SG1->G1_FILIAL.and.SG1->(G1_COD+G1_COMP)==cProduto+produtoMP
		If  SG1->G1_REVINI<=SC2->C2_REVISAO .and. SG1->G1_REVFIM>=SC2->C2_REVISAO
			nQtdRevi+=(SG1->G1_QUANT/(1-(SG1->G1_PERDA/100)))
		Endif
		SG1->(DBSkip())
	End
	nQuantMP := nQtdRevi * nQuant
/*else
	nQuantMP := nQuant * nPesoMP
endif*/

// calculo do valor da 2a. UM convertido
nUmConv		:= 0.00
if !Empty(SB1->B1_SEGUM)
	if SB1->B1_TIPCONV == "M"
		nUmConv := nQuantMP * SB1->B1_CONV
	else
		if SB1->B1_TIPCONV == "D"
			nUmConv := nQuantMP / SB1->B1_CONV
		endif
	endif
endif

//
//**** ENVIANDO MPs PARA IMPRESSAO
ImprimeMP()
//*************************************************
return

Static Function ImprimeMP()

If lRetrabalho .Or. lReprocesso
	Return
EndIf

oPrn:Box (nAjuste, 0050, nAjuste+70,0200) // caixa
oPrn:Say( nAjuste+40, 0054,cTipo,oFont9,100 ) //impressao TIPO Princ. ou Alter.

oPrn:Box (nAjuste, 0200, nAjuste+70,0400) // caixa
oPrn:Say( nAjuste+40, 0204,TRANSF(nQuantMP,"@E 999,999.99"),oFont92,100 ) //PESO

oPrn:Box (nAjuste, 0400, nAjuste+70,0470) // caixa
oPrn:Say( nAjuste+40, 0404,cUmMP,oFont9,100 ) //impressao UM MP

oPrn:Box (nAjuste, 0470, nAjuste+70,1850) // caixa
//oPrn:Say( nAjuste+40, 0474,Left(alltrim(cProdutoMP)+ " " +alltrim(cDescMP), 90),oFont9,100 ) // descricao matÈria prima
oPrn:Say( nAjuste+40, 0474,Left(alltrim(cProdutoMP)+ " " +alltrim(cDescMP), 70),oFont9,100 ) // descricao matÈria prima

oPrn:Box (nAjuste, 1850, nAjuste+70,2100) // caixa
oPrn:Say( nAjuste+40, 1854,cLocFisMP,oFont9,100 ) //impressao LOCFIS

oPrn:Box (nAjuste, 2100, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+40, 2104,cSuspMP + TRANSF(nUmConv,"@E 999,999") + " " + cSegUM,oFont9,100 ) //impressao SUSP

Return

Static Function BuscaAPR()

DbSelectArea("SZ5")
DbSetOrder(1)
if DbSeek(xFilial("SZ5")+cProduto) //VERIFICA SE EXISTE APROVEITAMENTO PARA cProduto
	
	//*****BUSCANDO INFORMACOES DE APROVEITAMENTO
	nAjuste += 10
	While !EOF() .AND. SZ5->Z5_COD == cProduto
		cSitAPR		:= SZ5->Z5_SIT
		cDescAPR    := SZ5->Z5_DESCR
		cAPRG01		:= SZ5->Z5_APRG01
		cAPRG02		:= SZ5->Z5_APRG02
		cAPRG03		:= SZ5->Z5_APRG03
		cAPRG04		:= SZ5->Z5_APRG04
		ImprimeAPR()
		DbSelectArea("SZ5")
		DbSkip()
	end
	//********************************************************************
else
	Return
endif

Return

Static Function ImprimeAPR()

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0080) // caixa

oPrn:Box (nAjuste, 0080, nAjuste+70,0110) // caixa
oPrn:Say( nAjuste+40, 0084,cSitAPR,oFont9,100 ) //impressao Z5_SIT

oPrn:Box (nAjuste, 0110, nAjuste+70,1150) // caixa
oPrn:Say( nAjuste+40, 0114,alltrim(cDescAPR),oFont9,100 ) //impressao Z5_DESCR

oPrn:Box (nAjuste, 1150, nAjuste+70,1450) // caixa
oPrn:Say( nAjuste+40, 1154,alltrim(cAPRG01),oFont9,100 ) //impressao Z5_APRG01

oPrn:Box (nAjuste, 1450, nAjuste+70,1750) // caixa
oPrn:Say( nAjuste+40, 1454,alltrim(cAPRG02),oFont9,100 ) //impressao Z5_APRG02

oPrn:Box (nAjuste, 1750, nAjuste+70,2050) // caixa
oPrn:Say( nAjuste+40, 1754,alltrim(cAPRG03),oFont9,100 ) //impressao Z5_APRG03

oPrn:Box (nAjuste, 2050, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+40, 2054,alltrim(cAPRG04),oFont9,100 ) //impressao Z5_APRG04

Return

Static Function ImprimeRodape()
Local i
//oPrn:Box (2600, 0050, 2760, 2270) // caixa

/*
oPrn:Say( 2602, 0054,"VEDAMOTORS  O.P.:",oFont10,100)
oPrn:Say( 2602, 0420,cNum + "  " + cItem + "  " + cSequen,oFont10,100 ) //impressao nr. da OP

oPrn:Say( 2602, 0730,"Produto: ",oFont10,100 ) //impressao codigo do produto
oPrn:Say( 2602, 0890,cProduto,oFont10,100 ) //impressao codigo do produto

oPrn:Say( 2602, 1280,"Quant.:",oFont10,100 ) //impressao da quantidade
oPrn:Say( 2602, 1410,"_____________",oFont10,100 ) //impressao da quantidade

oPrn:Say( 2602, 1700,"UN.:",oFont10,100 ) //impressao da unidade
oPrn:Say( 2602, 1770,cUm,oFont10,100 ) //impressao da unidade


oPrn:Say( 2602, 2000,"Qtd Pad.:",oFont10,100 ) //impressao Qtd Pad
oPrn:Say( 2602, 2100,TRANSF(nQe,"@E 999,999.99"),oFont10,100 ) //impressao B1_QE

oPrn:Say( 2652, 0050,"Localizacao: ",oFont10,100 ) //impressao Localizacao
oPrn:Say( 2652, 0270,cLocFis,oFont10,100 ) //impressao B1_LOCFIS

oPrn:Say( 2652, 0600,cDesc,oFont92,100 ) //impressao descricao do produto

oPrn:Say( 2702, 0050,"Cliente:",oFont10,100 ) //impressao CLIENTE

//MSCBSAYBAR(2702,0230,AllTrim(cnum+citem+csequen),"N","E",12,.F.,.F.,,,2,1.5,.F.)
cTypeBar 	,nRow 	,nCol 	,cCode 			,oPrint ,lCheck ,Color 	,lHorz 	,nWidth  	,nHeigth 	,lBanner ,cFont3 ,cMode ,lPrint ,npfWhidth ,nphHeigth

MsBar("EAN13"	,10		,0.9,	"7895053201541" ,oPrint	,.F.	, 		, 		,0.018		,0.8		,		 ,		 ,		,.F.)
MSBAR("CODE128", 22 	, 1 	,(cnum+citem+csequen),oPrn,.F.  ,NIL	,.T.	,0.03		,1.5		,NIL	 ,oFont13,NIL	,LPRINT)


MsBar("EAN13",20,0.9,"2222222222222",oPrint,.F.,,,0.018,0.8,,,,.F.)
MsBar("EAN13",30,0.9,"3333333333333",oPrint,.F.,,,0.018,0.8,,,,.F.)
MsBar("EAN13",40,0.9,"4444444444444",oPrint,.F.,,,0.018,0.8,,,,.T.)


*/


//oPrn:Say( 2702, 0230,cCliente,oFont10,100 ) //impressao BASEADO EM C2_CLIENT2 E C2_NOMCLI

//oPrn:Say( 2702, 1900,"Data: _____/_____ /_____",oFont10,100 ) //impressao da emissao

//oPrn:Box (2800, 0050, 3200, 2270) // caixa
									/*MSBAR("CODE128", 23 ,01.1 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012 -- cnum+citem+csequen  / oFont13
									MSBAR("CODE128", 23 ,05.9 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012
									MSBAR("CODE128", 23 ,10.8 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012
									MSBAR("CODE128", 23 ,15.7 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,LPRINT) //0.012*/
nColROD := 0050
for i:=1 to 4
									//oPrn:Box (2650, nColROD, 3261, nColROD + 575) // caixa
	/*
	oPrn:Say( 3106, nColROD+4,"PECA: " + cProduto,oFont13,100 )
	oPrn:Say( 3182, nColROD+4,"LOC.FIS: " + cLocFis,oFont13,100 )
	oPrn:Say( 2802, nColROD+4,"OP.: " + cNum + "  " + cItem + "  " + cSequen,oFont13,100 )
	oPrn:Say( 2878, nColROD+4,"MP: " +Alltrim(cMat01),oFont13,100 )
	oPrn:Say( 2954, nColROD+4,"ALT1: "+Alltrim(cMat02),oFont13,100 )
	oPrn:Say( 3030, nColROD+4,"ALT2: "+Alltrim(cMat03),oFont13,100 )
	*/
									/*oPrn:Say( 2802, nColROD+4,"Cod. " + cProduto,oFont14,100 )
									oPrn:Say( 2878, nColROD+4,"Loc. " + cLocFis,oFont14,100 )
									oPrn:Say( 2954, nColROD+4,"OP. " + cNum +cItem +cSequen,oFont14,100 )
									oPrn:Say( 3030, nColROD+4,"MP. " +Alltrim(cMat01),oFont12,100 )
									oPrn:Say( 3106, nColROD+4,"Alt.1  "+Alltrim(cMat02),oFont12,100 )
									oPrn:Say( 3182, nColROD+4,"Alt.2  "+Alltrim(cMat03),oFont12,100 )*/
	
	
	/*oPrn:Say( 3002, nColROD+4,"Cod.: " + cProduto,oFont13,100 ) //impressao da produto
	oPrn:Say( 3081, nColROD+4,"OP.: " + cNum + "  " + cItem + "  " + cSequen,oFont13,100 ) //impressao da OP
	oPrn:Say( 3160, nColROD+4,"Loc.: " + cLocFis,oFont13,100 ) //impressao da locfis
	oPrn:Say( 3239, nColROD+4,"Lote: ",oFont13,100 ) //impressao da lote
	oPrn:Say( 3318, nColROD+4,"Quant.: ",oFont13,100 ) //impressao da quant
	*/
	
	nColROD += 575
	
Next i

Return

Static Function ImprimeMPU()
Local i
for i:=1 to 2
	nAjuste += 70
	
	oPrn:Box (nAjuste, 0050, nAjuste+70,0200) // caixa
	oPrn:Say( nAjuste+40, 0054,"MP Usada",oFont1,100 ) //impressao TIPO Princ. ou Alter.
	
	oPrn:Box (nAjuste, 0200, nAjuste+70,0400) // caixa
	oPrn:Box (nAjuste, 0400, nAjuste+70,0470) // caixa
	oPrn:Box (nAjuste, 0470, nAjuste+70,1850) // caixa
	
	oPrn:Box (nAjuste, 1850, nAjuste+70,2270) // caixa
	oPrn:Say( nAjuste+40, 1854,"Rubrica:",oFont9,100 ) //impressao LOCFIS
Next i

Return

Static Function BuscaSG1()

cQry := ""
cQry += "SELECT B1_LOCFIS, G1_COMP, G1_QUANT, B1_SUSP FROM SG1010, SB1010 "
cQry += "WHERE SG1010.D_E_L_E_T_ <> '*' AND SB1010.D_E_L_E_T_ <> '*' "
cQry += "AND G1_COD = '" + cProduto + "' "
cQry += "AND B1_FILIAL = '"+xFilial("SB1")+"' " /// CorreÁ„o Fabricio 21/11/2017
cQry += "AND G1_FILIAL = '"+xFilial("SG1")+"' "/// CorreÁ„o Fabricio 21/11/2017
cQry += "AND G1_COMP = B1_COD "
cQry += "AND B1_TIPO IN('PI','ME','XE', 'MX', 'PA','MP') " //habilitado filtro PA em 23/01/12 - Olandir
/* Sensus - Crele Cristina - 02/09/2014 - Tratar revisao da ordem de producao */
cQry += "AND '"+cRevisao+"' BETWEEN G1_REVINI AND G1_REVFIM "
/* Fim */
cQry += "ORDER BY B1_LOCFIS "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY"

//**** imprime cabecalho do SG1
ImprimeComp()
//

DbSelectArea("QRY")
nContComp := 0
While !EOF()
	cLocFisSG1	:= QRY->B1_LOCFIS
	cCompSG1	:= QRY->G1_COMP
	nQuantSG1	:= QRY->G1_QUANT
	cSuspSG1		:= QRY->B1_SUSP
	nContComp += 1
	
	//**  EXECUTA A QUEBRA QUANDO JG MAIOR QUE 20 COMPONENTES
	if cUM <> "JG"
		if nContComp <= 12 //12 TONI
			ImprimeSG1()
		else
			If !lReprocesso .And. !lRetrabalho
				ImprimeRodape()
			EndIf
			nAjuste := 380
			oPrn:EndPage()
			oPrn:StartPage()
			ImprimeCabecalho()
			ImprimeComp()
			ImprimeSG1()
			nContComp := 0
		endif
		DbSelectArea("QRY")
		DbSkip()
	ElseIf cUM == "JG"
		if nContComp <= 12    // 10 TONI
			ImprimeSG1()
		else
			If !lReprocesso .And. !lRetrabalho
				ImprimeRodape()
			EndIf
			nAjuste := 380
			oPrn:EndPage()
			oPrn:StartPage()
			ImprimeCabecalho()
			ImprimeComp()
			ImprimeSG1()
			nContComp := 0
		endif
	endif
	DbSelectArea("QRY")
	DbSkip()
	
End

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

Return

Static Function ImprimeSG1()

If lReprocesso .Or. lRetrabalho
	Return
EndIf

nAjuste += 70

oPrn:Box (nAjuste, 0050, nAjuste+70,0361) // caixa
oPrn:Say( nAjuste+35, 0054,cLocFisSG1,oFont10,100 )

oPrn:Box (nAjuste, 0360, nAjuste+70,0685) // caixa
oPrn:Say( nAjuste+35, 0360,cCompSG1,oFont10,100 )

oPrn:Box (nAjuste, 0685, nAjuste+70,0885) // caixa
oPrn:Say( nAjuste+35, 0689,TRANSF(nQuantSG1,"@E 999,999.999"),oFont10,100 )

oPrn:Box (nAjuste, 0885, nAjuste+70,1560) // caixa

oPrn:Box (nAjuste, 1360, nAjuste+70,1960) // caixa

oPrn:Box (nAjuste, 1960, nAjuste+70,2160) // caixa

oPrn:Box (nAjuste, 2160, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+35, 2164,cSuspSG1,oFont10,100 )

Return

Static Function ImprimeCIPA()

oPrn:Box (2600,0050, 2780,2270) // caixa
oPrn:Say( 2605,0054,substr(cCipa,1,70),oFont12,100 )
oPrn:Say( 2660,0054,substr(cCipa,71,140),oFont12,100 )
oPrn:Say( 2715,0054,substr(cCipa,141,200),oFont12,100 )

Return

Static Function ImprimeComp()

If lReprocesso .Or. lRetrabalho
	Return
EndIf

//**** MONTANDO CABECALHO PARA IMPRESSAO DE SG1 PARA PRODUTOS JOGOS
nAjuste += 80
oPrn:Box (nAjuste, 0050, nAjuste+70,0361) // caixa
oPrn:Say( nAjuste+35, 0054,"Localizacao",oFont10,100 )

oPrn:Box (nAjuste, 0360, nAjuste+70,0685) // caixa
oPrn:Say( nAjuste+35, 0364,"Componente",oFont10,100 )

oPrn:Box (nAjuste, 0685, nAjuste+70,0885) // caixa
oPrn:Say( nAjuste+35, 0689,"Quantidade",oFont10,100 )

oPrn:Box (nAjuste, 0885, nAjuste+70,1560) // caixa
oPrn:Say( nAjuste+35, 0889,"Ordem de ProduÁ„o",oFont10,100 )

oPrn:Box (nAjuste, 1360, nAjuste+70,1960) // caixa
oPrn:Say( nAjuste+35, 1364,"Assinatura",oFont10,100 )

oPrn:Box (nAjuste, 1960, nAjuste+70,2160) // caixa
oPrn:Say( nAjuste+35, 1964,"PÁs Mortas",oFont10,100 )

oPrn:Box (nAjuste, 2160, nAjuste+70,2270) // caixa
oPrn:Say( nAjuste+35, 2164,"Susp.",oFont10,100 )
//********************************************************************************************************

Return

Static Function ImprimeDemandas()
Local cQuery:=""

cQuery += "SELECT B3_COD, SUM(B3_Q01) B3_Q01, SUM(B3_Q02) B3_Q02, SUM(B3_Q03) B3_Q03, SUM(B3_Q04) B3_Q04, SUM(B3_Q05) B3_Q05, SUM(B3_Q06) B3_Q06, SUM(B3_Q07) B3_Q07, SUM(B3_Q08) B3_Q08, SUM(B3_Q09) B3_Q09, SUM(B3_Q10) B3_Q10, SUM(B3_Q11) B3_Q11, SUM(B3_Q12) B3_Q12 "
cQuery += "FROM " + RetSqlName("SB3") + " SB3 "
cQuery += "WHERE B3_FILIAL IN ('01','03')  And B3_COD = '" + cProduto + "' AND D_E_L_E_T_='' GROUP BY B3_COD "

If Select("QSB3") <> 0
	QSB3->(dbCloseArea())
End
DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSB3",.T.,.F.)

oPrn:Say(0392, 0054,"Demandas:",oFont92,100 )

If QSB3->(!Eof())
	oPrn:Say(0392, 0200,"|Janeiro:   " + TRANSF(QSB3->B3_Q01,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 0500,"|Fevereiro: " + TRANSF(QSB3->B3_Q02,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 0800,"|MarÁo:     " + TRANSF(QSB3->B3_Q03,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 1200,"|Abril:     " + TRANSF(QSB3->B3_Q04,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 1600,"|Maio:      " + TRANSF(QSB3->B3_Q05,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 2000,"|Junho:     " + TRANSF(QSB3->B3_Q06,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0200,"|Julho:     " + TRANSF(QSB3->B3_Q07,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0500,"|Agosto:    " + TRANSF(QSB3->B3_Q08,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0800,"|Setembro:  " + TRANSF(QSB3->B3_Q09,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 1200,"|Outubro:   " + TRANSF(QSB3->B3_Q10,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 1600,"|Novembro:  " + TRANSF(QSB3->B3_Q11,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 2000,"|Dezembro:  " + TRANSF(QSB3->B3_Q12,"@E 99,999.99"),oFont92,100 )
Else
	oPrn:Say(0392, 0200,"|Janeiro:   " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 0500,"|Fevereiro: " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 0800,"|MarÁo:     " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 1200,"|Abril:     " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 1600,"|Maio:      " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0392, 2000,"|Junho:     " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0200,"|Julho:     " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0500,"|Agosto:    " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 0800,"|Setembro:  " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 1200,"|Outubro:   " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 1600,"|Novembro:  " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
	oPrn:Say(0442, 2000,"|Dezembro:  " + TRANSF(0,"@E 99,999.99"),oFont92,100 )
Endif

Return

Static Function LinhasCodQuant(nVezes)

Local nX := 0

nAjuste+= 100

oPrn:Say(nAjuste, 275, "CÛdigo"		, oFont10,450,,,2)
oPrn:Say(nAjuste, 775, "Quantidade"	, oFont10,500,,,2)

For nX := 1 To nVezes
	nAjuste+=70
	oPrn:Line(nAjuste,050,nAjuste,0500)
	oPrn:Line(nAjuste,550,nAjuste,1050)
Next nX

Return

Return(.t.)


Static Function fBuscaAlt(nOrderOP)
***********************************
Local cQuery
Local aRecAlt:={"","",""}
Local nCont  :=1
Local axRecAlt:={}

cQuery:=" SELECT DISTINCT G2_CODIGO FROM "+RetSqlTab("SG2")+", "+RetSqlTab("SH1")
cQuery+=" WHERE "+RetSqlCond("SG2")+" AND "+ RetSqlCond("SH1")
cQuery+="     AND G2_RECURSO=H1_CODIGO "
cQuery+="     AND G2_PRODUTO='"+SG2->G2_PRODUTO+"'"
cQuery+="     AND G2_CODIGO<>'"+SG2->G2_CODIGO+"'"
cQuery+="     AND G2_MSBLQL<>'1' "
cQuery+="  ORDER BY G2_CODIGO "

if Select("ALTER")<>0
	DbSelectArea("ALTER")
	DbCloseArea("ALTER")
endif

TCQUERY cQuery NEW ALIAS "ALTER"

While ALTER->(!Eof()).and.nCont<4   //// EspaÁo apenas para 3 opÁıes de alternativos (3 linhas disponiveis)
	
	cQuery:=" SELECT ROWNUM, G2_RECURSO, H1_DESCRI
	cQuery+=" FROM (
	cQuery+=" SELECT ROW_NUMBER() OVER (ORDER BY G2_OPERAC) AS ROWNUM , G2_RECURSO, H1_DESCRI FROM "+RetSqlTab("SG2")+", "+RetSqlTab("SH1")
	cQuery+=" WHERE "+RetSqlCond("SG2")+" AND "+ RetSqlCond("SH1")
	cQuery+="     AND G2_RECURSO=H1_CODIGO "
	cQuery+="     AND G2_PRODUTO='"+SG2->G2_PRODUTO+"'"
	cQuery+="     AND G2_CODIGO='"+ALTER->G2_CODIGO+"') MY_VIEWSG2 "
	cQuery+="  WHERE ROWNUM="+STR(nOrderOP,5,0)
	
	if Select("ALTER2")<>0
		DbSelectArea("ALTER2")
		DbCloseArea("ALTER2")
	endif
	
	TCQUERY cQuery NEW ALIAS "ALTER2"
	
	
	If ALTER2->(!Eof()).and. ALTER2->G2_RECURSO<>SG2->G2_RECURSO .and. ASCAN(axRecAlt,ALTER2->G2_RECURSO)==0
		aRecAlt[nCont]:="("+ALTER->G2_CODIGO+") "+ALTER2->G2_RECURSO+" "+ALTER2->H1_DESCRI
		aadd(axRecAlt,ALTER2->G2_RECURSO)
		nCont++
	Endif
	ALTER->(DBSkip())
End

Return aRecAlt


Static function fIdioma()
*************************
Local	c_idioma := ''

if SA1->A1_IDIOMA == "1"
	c_idioma := "PORTUGU S"
elseif SA1->A1_IDIOMA == "2"
	c_idioma := "INGL S"
elseif SA1->A1_IDIOMA == "3"
	c_idioma := "ESPANHOL"
elseif SA1->A1_IDIOMA == "4"
	c_idioma := "ITALIANO"
endif


Return c_idioma

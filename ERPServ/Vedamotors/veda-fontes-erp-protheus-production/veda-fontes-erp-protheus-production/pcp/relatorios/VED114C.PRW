#Include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 01/08/00
#Include "topconn.ch"

User Function VED114C()     // incluido pelo assistente de conversao do AP5 IDE em 01/08/00

SetPrvt("AAC,ACRA,CNOMEREL,CFILE,CSAVSCR1,CSAVCUR1")
SetPrvt("CSAVROW1,CSAVCOL1,CSAVCOR1,ANOTA,CALIAS,CSAVSCR3")
SetPrvt("MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,MV_PAR08,MV_PAR09,CCOLOR")
SetPrvt("CTELA,AFILE,CSAVSCR,I,CSAVCOR,NOPCFILE")
SetPrvt("NOPCA,NTREGS,NMULT,NANT,NATU,NCNT")
SetPrvt("NTOTPORCEN,CSAV20,CSAV7,NDIA,CBARRA,CLINHA,cBarraImp,cBarraFim")
SetPrvt("NDIGITO,CCAMPO,NCONT,NVAL,instr1,instr2,cBarraImp4,X,NOSSONUM,cCondicao,cPagina")


/**********************************************************************************************************************************************************
Data...........: 22.12.2005
Descricao…: PROGRAMA PARA IMPRESSAO DE  ORDEM DE PRODUCAO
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

If Pergunte("VED903",.T.)
	ImprimeOrdem()
EndIf

Return

Static Function ImprimeOrdem()                                                                          

Local lSegundo := .F.

Private lRetrabalho := .F.
Private lReprocesso := .F.
Private aImpressos  := {} //Array que armazena OP's de reprocesso e/ou retrabalho que já foram impressas

oPrn:= TMSPrinter():New()
oPrn:Setup()
oPrn:EndPage()



DbSelectArea("SC2")
DbGotop()
DbSetOrder(1)
DbSeek(xFilial("SC2")+MV_PAR01)
While !Eof()  .AND. SC2->C2_NUM <= MV_PAR02
	
	//** BUSCANDO DADOS PARA IMPRESSAO DO CABECALHO
    cOP			:= Padr(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,TamSx3("D4_OP")[1])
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
		    cLn		:= "PRODUTO ENCONTRA-SE EM QUARENTENA PARA CONFERÊNCIA ESTOQUE - MANTER SEPARADO"	
		endif  
	endif         

	if SB1->B1_RESIDUO == "1"
	  	cLn2		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA ATERRO COMO RESÍDUO CLASSE 1"
	  else
	    if SB1->B1_RESIDUO == "2"
		    cLn2		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA ATERRO COMO RESÍDUO CLASSE 2"	
		  else  
		  	if SB1->B1_RESIDUO == "3"
		    	cLn2 		:= "SOBRAS DO PRODUTO DEVEM SER SEPARADAS PARA SUCATA (RECICLAGEM) " 
		    endif
		endif  
	endif       

	//** BUSCANDO DADOS PARA IMPRESSAO DAS FASES
	DbSelectArea("SG2")
	DbGotop()
	DbSetOrder(1)
	DbSeek(xFilial("SG2")+cProduto+cRoteiro,.T.)
	nOrderOP:=1
	While !EOF() .AND. SG2->G2_FILIAL == xFilial('SG2') .and. SG2->G2_PRODUTO == cProduto .and. SG2->G2_CODIGO == cRoteiro
	
		If lSegundo .And. (lRetrabalho .Or. lReprocesso)
			SG2->(DbSkip())
			Loop
		EndIf
	
		//Se for retrabalho/reprocesso, então verifica se já não foi impresso
		If aScan(aImpressos, cNum + cItem + cSequen) > 0
			SG2->(DbSkip())
		EndIf
		
		cOperac 		:= SG2->G2_OPERAC
		cDescri  		:= subs(SG2->G2_DESCRI,1,15)
		cRecurso		:= SG2->G2_RECURSO
		cFerram			:= SG2->G2_FERRAM
		cFicha			:= SG2->G2_FICHA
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
		cCipa			:= SG2->G2_CIPA
		
		if SG2->G2_CEP == "S"
			cCep		:= "Análise Dimensional de 03 peças"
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
	 		cFerram += iif(!empty(SH4->H4_LOCAL)," / "+alltrim(SH4->H4_LOCAL), "") + "  " + alltrim(substr(SH4->H4_DESCRI,1,15))
	 		/* Fim */
			cPAGINA := ALLTRIM(SH4->H4_PAGINA)
		endif		            

		//*********************************** ENVIA CABECALHO E FASES PARA IMPRESSAO ***********************************
		oPrn:StartPage() //inicia a pagina de impressao   <--------------------
		
		ImprimeCabecalho()	

		//Se não for retrabalho ou reprocesso
		If !lRetrabalho .And. !lReprocesso
			ImprimeFases(nOrderOP,lSegundo)			
		EndIf
		
		//*************************************************************************************************************************************

		//*********************************** ENVIA MATERIAIS PARA IMPRESSAO *************************************************
		if cUM <> "JG"	// SOMENTE IMPRIME PARA MPs QUANDO UM FOR DIF. DE JOGO
			InspecaoNormal()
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
		
		oPrn:EndPage() //finaliza a pagina de impressao <--------------------
		
		If lRetrabalho .Or. lReprocesso
			AADD(aImpressos, cNum + cItem + cSequen)
		EndIf
		
		//*** proxima Fase    
		DbSelectArea("SG2")
		DbSkip()     
		nOrderOP++
		lSegundo := .T.
	End
	//*** proxima OP
	DbSelectArea("SC2")
	DbSkip()
End

if MV_PAR05 == 1
	oPrn:Preview()
  else	
	oPrn:Print()
endif
MS_Flush()

Return                  

Static Function ImprimeCabecalho()

Local cTipoOp		:= IIF(lRetrabalho, "Retrabalho de Estoque", IIF(lReprocesso, "Retrabalho OP em aberto", ""))

//Montando a parte superior
	//        lin   col   lin   col
oPrn:Box (0050, 0050, 0475, 2350) // caixa

oPrn:Say( 0052, 0054,"VEDAMOTORS  O.P.:",oFont10,100) 
oPrn:Say( 0052, 0420,cNum + "  " + cItem + "  " + cSequen,oFont10,100 ) //impressao nr. da OP

oPrn:Say( 0052, 0700,"Produto: ",oFont10,100 ) //impressao codigo do produto
oPrn:Say( 0052, 0860,cProduto,oFont10,100 ) //impressao codigo do produto

oPrn:Say( 0052, 1180,"Grupo/Tipo: ",oFont10,100 ) //impressao GROUP/TIPO do produto
oPrn:Say( 0052, 1390,alltrim(cGrupo)+"/"+cTipoPro,oFont10,100 ) //impressao GROUP/TIPO do produto

oPrn:Say( 0052, 1550,"Quant.:",oFont10,100 ) //impressao da quantidade
oPrn:Say( 0052, 1710,TRANSF(nQuant,"@E 999,999.99"),oFont10,100 ) //impressao da quantidade        

oPrn:Say( 0052, 1920,"UN.:",oFont10,100 ) //impressao da unidade
oPrn:Say( 0052, 1990,cUm,oFont10,100 ) //impressao da unidade   

oPrn:Say( 0052, 2050,"Emissao:" + Dtoc(dEmissao),oFont10,100 ) //impressao da emissao

oPrn:Say( 0122, 0570,cDesc,oFont9,100 ) //impressao descricao do produto

oPrn:Say( 0172, 0570,"Qtd Pad.:",oFont10,100 ) //impressao Qtd Pad
oPrn:Say( 0172, 0750,TRANSF(nQe,"@E 999,999.99"),oFont10,100 ) //impressao B1_QE

oPrn:Say( 0172, 1100,"Localizacao: ",oFont10,100 ) //impressao Localizacao
oPrn:Say( 0172, 1400,cLocFis,oFont10,100 ) //impressao B1_LOCFIS
cSusp := ""
oPrn:Say( 0172, 1800,"P.C.P:",oFont10,100 ) //impressao Localizacao
oPrn:Say( 0172, 1950,cSusp,oFont10,100 ) //impressao BASEADO EM B1_SUSP

oPrn:Say( 0222, 0570,"Cliente:",oFont10,100 ) //impressao CLIENTE
oPrn:Say( 0222, 0750,cCliente,oFont10,100 ) //impressao BASEADO EM C2_CLIENT2 E C2_NOMCLI

if cLn <> ""
	oPrn:Say( 0272, 0054,cLn,oFont13,100 ) //impressao MENSAGEM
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
MSBAR("CODE128", 1.5 , 1 ,ALLTRIM(cOrdem),oPrn,.f.,NIL,.T.,0.03,1.5,NIL,oFont13,NIL,.F.) //0.012
//*************

//Linhas de descrição do serviço para retrabalho/reprocesso
If lRetrabalho .Or. lReprocesso

	nAjuste+=170

	oPrn:Say(nAjuste, 0054,"Serviço Realizado",oFont14,100)
	
	nAjuste+= 140
	oPrn:Line(nAjuste,050,nAjuste,2350)
	nAjuste+= 70
	oPrn:Line(nAjuste,050,nAjuste,2350)
	nAjuste+= 70
	oPrn:Line(nAjuste,050,nAjuste,2350)

EndIf
//---------------------------------

Return

Static Function ImprimeFases(nOrderOP,lSegundo)
Local aRecAlt:={}
//** IMPRESSAO DAS FASES        

nAjuste 		  := 0480 //ALTERADO - IVAN (09/02/2011)

oPrn:Box( nAjuste, 0050, nAjuste+210,2350) // caixa
If !lSegundo
	oPrn:Box( nAjuste, 0700, nAjuste+210,2350) // caixa
	aRecAlt:=fBuscaAlt(nOrderOP)
Endif
oPrn:Say( nAjuste+15, 0054,"Fase:",oFont12,100 ) //impressao FASE     
///oPrn:Say( nAjuste+15, 0460,cOperac + "  " + cDescri,oFont10,100 ) //impressao Z1_DESCRIC     
oPrn:Say( nAjuste+15, 200,cOperac + "  " + cDescri,oFont10,100 ) //impressao Z1_DESCRIC     
If !lSegundo
	oPrn:Say( nAjuste+15, 0710,"Recursos Alternativos:",oFont12,100 ) //impressao FASE     
Endif
////MSBAR("CODE128", 4.8 , 1.9 ,ALLTRIM("0"+cOperac),oPrn,.f.,NIL,.T.,0.0250,1.3,NIL,oFont13,NIL,.F.) //0.012
 
oPrn:Box (nAjuste, 1350, nAjuste+70,1780) // caixa
oPrn:Say(nAjuste+15, 1354,"Produtividade Pçs/Hora:",oFont92,100) //impressao Ficha de Seguranca
//oPrn:Say(nAjuste+15, 1630,TRANSF(nProdutiv,"@E 99,999.99"),oFont92,100) //impressao Ficha de Seguranca

oPrn:Box (nAjuste, 1780, nAjuste+210,2065) // caixa
oPrn:Say(nAjuste+15, 1784,"Qtd.Produzida",oFont10,100) //impressao Qtd Produzida

oPrn:Say(nAjuste+15, 2069,"Qtd.Perda",oFont10,100) //impressao Qtd Produzida
                                                  
nAjuste += 70

oPrn:Box (nAjuste, 1350, nAjuste+70,1780) // caixa
//oPrn:Say(nAjuste+15, 1354,"Produtiv.Real:",oFont92,100) //impressao Produtividade
oPrn:Say(nAjuste+15, 1375,TRANSF(nProdutiv,"@E 99,999.99"),oFont92,100) //impressao Ficha de Seguranca

oPrn:Say( nAjuste-5, 0054,"Recurso:",oFont92,100 ) //impressao RECURSO
///oPrn:Say( nAjuste-5, 0640,cRecurso,oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
oPrn:Say( nAjuste-5, 0200,cRecurso,oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
If !lSegundo
	oPrn:Say( nAjuste-5, 0710,aRecAlt[1],oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif
oPrn:Say( nAjuste+40, 0054,"Centro Custo:",oFont92,100 ) //impressao CC RECURSO
///oPrn:Say( nAjuste+40, 0700,cCustoRecurso,oFont92,100 ) //impressao CC RECURSO
oPrn:Say( nAjuste+40, 0260,cCustoRecurso,oFont92,100 ) //impressao CC RECURSO
If !lSegundo
	oPrn:Say( nAjuste+40, 0710,aRecAlt[2],oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif
nAjuste += 70 

oPrn:Say( nAjuste+15, 0054,"Ferramenta:",oFont92,100 ) //impressao ferramenta     
///oPrn:Say( nAjuste+15, 0660,cFerram,oFont92,100 ) //impressao H4_DESCRI + H4_LOCAL
oPrn:Say( nAjuste+15, 0220,cFerram,oFont92,100 ) //impressao H4_DESCRI + H4_LOCAL
If !lSegundo
	oPrn:Say( nAjuste+15, 0710,aRecAlt[3],oFont92,100 ) //impressao H1_CODIGO + H1_DESCRI
Endif  
oPrn:Box (nAjuste, 1350, nAjuste+70,1780) // caixa
oPrn:Say(nAjuste+13, 1354,"Tempo Prod:",oFont92,100) //impressao tempo producao

cTempoProd := Trim(Str(Int(nTempoProd))) + ":" + Trim(Str(Round((nTempoProd-Int(nTempoProd))*60,0)))
//oPrn:Say(nAjuste+15, 1620,TRANSF(nTempoProd,"@E 999.99"),oFont92,100) //impressao tempo producao
if (nTempoProd-Int(nTempoProd))*60 < 10 
	oPrn:Say(nAjuste+13, 1620,TRANSF(Int(nTempoProd),"@E99")+":"+"0"+TRANSF(Round((nTempoProd-Int(nTempoProd))*60,0),"@E09"),oFont92,100) //impressao tempo producao	
  else	
	oPrn:Say(nAjuste+13, 1620,TRANSF(Int(nTempoProd),"@E99")+":"+TRANSF(Round((nTempoProd-Int(nTempoProd))*60,0),"@E09"),oFont92,100) //impressao tempo producao
endif

nAjuste  += 71 // incrementar o ajuste

oPrn:Box (nAjuste, 0050, nAjuste+70,0600) // caixa
oPrn:Say( nAjuste+15, 0054,"Recurso Utilizado:",oFont92,100 ) //impressao RECURSO UTILIZADO

oPrn:Box (nAjuste, 0600, nAjuste+70,1100) // caixa
oPrn:Say( nAjuste+15, 0604,"Set-Up Inicio:",oFont92,100 ) //impressao setup inicio

oPrn:Box (nAjuste, 1100, nAjuste+70,1600) // caixa
oPrn:Say( nAjuste+15, 1104,"Set-Up Fim:",oFont92,100 ) //impressao setup fim

oPrn:Box (nAjuste, 1600, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+15, 1604,"Data de Conclusao:",oFont92,100 ) //impressao data de conclusao

nAjuste += 70
oPrn:Box (nAjuste, 0050, nAjuste+70,0650) // caixa
oPrn:Say( nAjuste+15, 0054,"N. Lote:",oFont92,100 ) //impressao nr. lote

oPrn:Box (nAjuste, 0600, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+15, 0604,"PI.: " + cCep,oFont92,100 ) //impressao nr. lote

oPrn:Box (nAjuste, 1300, nAjuste+70,1800) // caixa
oPrn:Say(nAjuste+15, 1304,"Ficha Seguranca:",oFont92,100) //impressao Ficha de Seguranca
oPrn:Say(nAjuste+15, 1590,cFicha,oFont92,100) //impressao Ficha de Seguranca

If Empty(cPagina)
	cPagina	:= ""
EndIf
oPrn:Box (nAjuste, 1800, nAjuste+70,2350) // caixa
oPrn:Say(nAjuste+15, 1804,"Pagina:",oFont92,100) //impressao Criterio
oPrn:Say(nAjuste+15, 1940,cPAGINA,oFont17,100) //impressao H4_PAGINA

nAjuste  += 70 //incrementar o ajuste

oPrn:Box (nAjuste, 0050, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+ 15, 0054,cObs,oFont10,100 ) //obs

oPrn:Box (nAjuste, 0050, nAjuste+140,2350) // caixa
oPrn:Say( nAjuste+ 85, 0054,cObs2,oFont10,100 ) //obs 2

oPrn:Box (nAjuste, 0050, nAjuste+210,2350) // caixa
oPrn:Say( nAjuste+155, 0054,cObs3,oFont10,100 ) //obs 3
//*****************************************************************************************************
return

Static Function InspecaoNormal()
//Imprimindo Inspecao
nAjuste += IIF(lRetrabalho .Or. lReprocesso, 100, 210)

oPrn:Box (nAjuste, 0050, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+15, 1075,"Registro de Inspecao",oFont12,100 ) //impressao Registro de Inspecao

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Insp Inicial:",oFont10,100 ) //impressao insp inicial
PreencheQuadros(nAjuste) 

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Insp Inicial:",oFont10,100 ) //impressao insp inicial
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Data Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Hora Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Data Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Hora Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Operador:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Insp Final:",oFont10,100 ) //impressao insp final
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Insp Final:",oFont10,100 ) //impressao insp final
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Quant. Conforme:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Pecas Mortas:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)   

Return  

Static Function InspecaoJG()
//Imprimindo Inspecao
nAjuste += 210

oPrn:Box (nAjuste, 0050, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+15, 1075,"Registro de Inspecao",oFont12,100 ) //impressao Registro de Inspecao

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Resultado:",oFont10,100 ) //impressao resultado
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Hora Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Data Inicial:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Hora Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Data Fim:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Operador:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Quant. Conforme:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)

nAjuste += 70   
oPrn:Box (nAjuste, 0050, nAjuste+70,0350) // caixa
oPrn:Say( nAjuste+15, 0054,"Pecas Mortas:",oFont10,100 ) //impressao hora
PreencheQuadros(nAjuste)   

Return 


Static Function PreencheQuadros(linha)
Local i
if cUM <> "JG" 
	nCol := 350
	for i:=1 to 8 //8 para 10 --Toni em 15/04/11
		oPrn:Box (linha, nCol, linha+70,nCol+250) // caixa
		nCol += 250
	next i
ElseIf cUM == "JG"
	nCol := 350
	for i:=1 to 8
		oPrn:Box (linha, nCol, linha+70,nCol+250) // caixa
		nCol += 250
	next i
endif	
Return        

Static Function BuscaDadosMP(produtoMP,tipo)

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
	nQuantMP	:=0
	if SB1->B1_SUSP == "S"
		cSuspMP		:= "SUSP"
	  else
	  	cSuspMP		:= ""
	endif	
	
	//BUSCANDO DADOS EM SG1 PARA CALCULO DO PESO DA MP
	if cTipoProMP <> "AP"
       SD4->(DBSetOrder(2))
       If SD4->(DBSeek(xFilial("SD4")+cOP+produtoMP))
       		nQuantMP:=SD4->D4_QTDEORI
       Endif
       /*
		DbSelectArea("SG1")
		DbSetOrder(1)
		DbSeek(xFilial("SG1")+cProduto+produtoMP)
		nQuantMP := SG1->G1_QUANT * nQuant
		*/
	  else
	    nQuantMP := nQuant * nPesoMP
	endif	
	 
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
oPrn:Say( nAjuste+15, 0054,cTipo,oFont9,100 ) //impressao TIPO Princ. ou Alter.     

oPrn:Box (nAjuste, 0200, nAjuste+70,0400) // caixa
oPrn:Say( nAjuste+15, 0204,TRANSF(nQuantMP,"@E 999,999.99"),oFont92,100 ) //PESO

oPrn:Box (nAjuste, 0400, nAjuste+70,0470) // caixa
oPrn:Say( nAjuste+15, 0404,cUmMP,oFont9,100 ) //impressao UM MP

oPrn:Box (nAjuste, 0470, nAjuste+70,1850) // caixa
//oPrn:Say( nAjuste+15, 0474,Left(alltrim(cProdutoMP)+ " " +alltrim(cDescMP), 90),oFont9,100 ) // descricao matéria prima
oPrn:Say( nAjuste+15, 0474,Left(alltrim(cProdutoMP)+ " " +alltrim(cDescMP), 75),oFont9,100 ) // descricao matéria prima

oPrn:Box (nAjuste, 1850, nAjuste+70,2100) // caixa
oPrn:Say( nAjuste+15, 1854,cLocFisMP,oFont9,100 ) //impressao LOCFIS

oPrn:Box (nAjuste, 2100, nAjuste+70,2350) // caixa
oPrn:Say( nAjuste+15, 2104,cSuspMP + TRANSF(nUmConv,"@E 999,999") + " " + cSegUM,oFont9,100 ) //impressao SUSP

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
	oPrn:Say( nAjuste+15, 0084,cSitAPR,oFont9,100 ) //impressao Z5_SIT	
	
	oPrn:Box (nAjuste, 0110, nAjuste+70,1150) // caixa	
	oPrn:Say( nAjuste+15, 0114,alltrim(cDescAPR),oFont9,100 ) //impressao Z5_DESCR

	oPrn:Box (nAjuste, 1150, nAjuste+70,1450) // caixa	
	oPrn:Say( nAjuste+15, 1154,alltrim(cAPRG01),oFont9,100 ) //impressao Z5_APRG01
	
	oPrn:Box (nAjuste, 1450, nAjuste+70,1750) // caixa	
	oPrn:Say( nAjuste+15, 1454,alltrim(cAPRG02),oFont9,100 ) //impressao Z5_APRG02
	
	oPrn:Box (nAjuste, 1750, nAjuste+70,2050) // caixa		
	oPrn:Say( nAjuste+15, 1754,alltrim(cAPRG03),oFont9,100 ) //impressao Z5_APRG03
	
	oPrn:Box (nAjuste, 2050, nAjuste+70,2350) // caixa	
	oPrn:Say( nAjuste+15, 2054,alltrim(cAPRG04),oFont9,100 ) //impressao Z5_APRG04	
		
Return        
           
Static Function ImprimeRodape()
Local i
//oPrn:Box (2600, 0050, 2760, 2350) // caixa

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
oPrn:Say( 2602, 2180,TRANSF(nQe,"@E 999,999.99"),oFont10,100 ) //impressao B1_QE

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

//oPrn:Box (2800, 0050, 3200, 2350) // caixa
MSBAR("CODE128", 23 ,01.1 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012 -- cnum+citem+csequen  / oFont13
MSBAR("CODE128", 23 ,05.9 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012
MSBAR("CODE128", 23 ,10.8 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,.F.) //0.012
MSBAR("CODE128", 23 ,15.7 	,ALLTRIM(cProduto),oPrn,.F.,NIL,NIL,0.023,0.8,NIL,oFont18,NIL,LPRINT) //0.012
nColROD := 0050
for i:=1 to 4
	oPrn:Box (2650, nColROD, 3261, nColROD + 575) // caixa
/*	
	oPrn:Say( 3106, nColROD+4,"PECA: " + cProduto,oFont13,100 )
	oPrn:Say( 3182, nColROD+4,"LOC.FIS: " + cLocFis,oFont13,100 )
	oPrn:Say( 2802, nColROD+4,"OP.: " + cNum + "  " + cItem + "  " + cSequen,oFont13,100 ) 
	oPrn:Say( 2878, nColROD+4,"MP: " +Alltrim(cMat01),oFont13,100 ) 
	oPrn:Say( 2954, nColROD+4,"ALT1: "+Alltrim(cMat02),oFont13,100 ) 
	oPrn:Say( 3030, nColROD+4,"ALT2: "+Alltrim(cMat03),oFont13,100 ) 
*/
	oPrn:Say( 2802, nColROD+4,"Cod. " + cProduto,oFont14,100 )
	oPrn:Say( 2878, nColROD+4,"Loc. " + cLocFis,oFont14,100 )
	oPrn:Say( 2954, nColROD+4,"OP. " + cNum +cItem +cSequen,oFont14,100 ) 
	oPrn:Say( 3030, nColROD+4,"MP. " +Alltrim(cMat01),oFont12,100 ) 
	oPrn:Say( 3106, nColROD+4,"Alt.1  "+Alltrim(cMat02),oFont12,100 ) 
	oPrn:Say( 3182, nColROD+4,"Alt.2  "+Alltrim(cMat03),oFont12,100 ) 

	                              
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
	oPrn:Say( nAjuste+15, 0054,"MP Usada",oFont9,100 ) //impressao TIPO Princ. ou Alter.     
	
	oPrn:Box (nAjuste, 0200, nAjuste+70,0400) // caixa
	oPrn:Box (nAjuste, 0400, nAjuste+70,0470) // caixa
	oPrn:Box (nAjuste, 0470, nAjuste+70,1850) // caixa

	oPrn:Box (nAjuste, 1850, nAjuste+70,2350) // caixa
	oPrn:Say( nAjuste+15, 1854,"Rubrica:",oFont9,100 ) //impressao LOCFIS	
Next i

Return        

Static Function BuscaSG1()

	/*
	cQry := ""
	cQry += "SELECT B1_LOCFIS, G1_COMP, G1_QUANT, B1_SUSP FROM SG1010, SB1010 "
	cQry += "WHERE SG1010.D_E_L_E_T_ <> '*' AND SB1010.D_E_L_E_T_ <> '*' "
	cQry += "AND G1_COD = '" + cProduto + "' "
////	cQry += "AND B1_FILIAL = '01' "
	cQry += "AND G1_COMP = B1_COD "
	cQry += "AND B1_TIPO IN('PI','ME','XE', 'MX', 'PA') " //habilitado filtro PA em 23/01/12 - Olandir
	/* Sensus - Crele Cristina - 02/09/2014 - Tratar revisao da ordem de producao */
	///cQry += "AND '"+cRevisao+"' BETWEEN G1_REVINI AND G1_REVFIM "
	/* Fim */
	///cQry += "ORDER BY B1_LOCFIS "

	cQry := ""
	cQry += " SELECT B1_LOCFIS, D4_COD, D4_QTDEORI, B1_SUSP FROM "+RetSqlTab("SD4")+", "+RetSqlTab("SB1")
	cQry += " WHERE "
	cQry +=  RetSqlFil("SD4")+" AND "+RetSqlFil("SB1")
	cQry += " AND D4_OP = '" + cOp + "' "
	cQry += " AND B1_COD = D4_COD "
	cQry += " AND B1_TIPO IN('PI','ME','XE', 'MX', 'PA') " 
	cQry += " AND SD4.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' "
	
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
    	cCompSG1	:= QRY->D4_COD
    	nQuantSG1	:= QRY->D4_QTDEORI/nQuant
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

	oPrn:Box (nAjuste, 0050, nAjuste+70,0400) // caixa	
	oPrn:Say( nAjuste+10, 0054,cLocFisSG1,oFont10,100 ) 

	oPrn:Box (nAjuste, 0400, nAjuste+70,0725) // caixa	
	oPrn:Say( nAjuste+10, 0404,cCompSG1,oFont10,100 )

	oPrn:Box (nAjuste, 0725, nAjuste+70,0925) // caixa	
	oPrn:Say( nAjuste+10, 0729,TRANSF(nQuantSG1,"@E 999,999.99"),oFont10,100 )	

	oPrn:Box (nAjuste, 0925, nAjuste+70,1600) // caixa	
	
	oPrn:Box (nAjuste, 1400, nAjuste+70,2000) // caixa	  
	
	oPrn:Box (nAjuste, 2000, nAjuste+70,2200) // caixa	

	oPrn:Box (nAjuste, 2200, nAjuste+70,2350) // caixa	
	oPrn:Say( nAjuste+10, 2204,cSuspSG1,oFont10,100 )

Return
                  
Static Function ImprimeCIPA()

	oPrn:Box (2600,0050, 2780,2350) // caixa	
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
	oPrn:Box (nAjuste, 0050, nAjuste+70,0400) // caixa	
	oPrn:Say( nAjuste+10, 0054,"Localizacao",oFont10,100 )
	
	oPrn:Box (nAjuste, 0400, nAjuste+70,0725) // caixa	
	oPrn:Say( nAjuste+10, 0404,"Componente",oFont10,100 )

	oPrn:Box (nAjuste, 0725, nAjuste+70,0925) // caixa	
	oPrn:Say( nAjuste+10, 0729,"Quantidade",oFont10,100 )	

	oPrn:Box (nAjuste, 0925, nAjuste+70,1600) // caixa	
	oPrn:Say( nAjuste+10, 0929,"Ordem de Produção",oFont10,100 )
	
	oPrn:Box (nAjuste, 1400, nAjuste+70,2000) // caixa	
	oPrn:Say( nAjuste+10, 1404,"Assinatura",oFont10,100 )   
	
	oPrn:Box (nAjuste, 2000, nAjuste+70,2200) // caixa	
	oPrn:Say( nAjuste+10, 2004,"Pçs Mortas",oFont10,100 )

	oPrn:Box (nAjuste, 2200, nAjuste+70,2350) // caixa	
	oPrn:Say( nAjuste+10, 2204,"Susp.",oFont10,100 )
	//********************************************************************************************************	    

Return     

Static Function ImprimeDemandas()       	
	
	oPrn:Say(0367, 0054,"Demandas:",oFont92,100 )

	//Posicionando em SB3
	DbSelectArea("SB3")
	if DbSeek(xFilial("SB3")+cProduto)                             
		oPrn:Say(0367, 0200,"|Janeiro:   " + TRANSF(SB3->B3_Q01,"@E 99,999.99"),oFont92,100 )  
		oPrn:Say(0367, 0500,"|Fevereiro: " + TRANSF(SB3->B3_Q02,"@E 99,999.99"),oFont92,100 )                      
		oPrn:Say(0367, 0800,"|Março:     " + TRANSF(SB3->B3_Q03,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0367, 1200,"|Abril:     " + TRANSF(SB3->B3_Q04,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0367, 1600,"|Maio:      " + TRANSF(SB3->B3_Q05,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0367, 2000,"|Junho:     " + TRANSF(SB3->B3_Q06,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0417, 0200,"|Julho:     " + TRANSF(SB3->B3_Q07,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0417, 0500,"|Agosto:    " + TRANSF(SB3->B3_Q08,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0417, 0800,"|Setembro:  " + TRANSF(SB3->B3_Q09,"@E 99,999.99"),oFont92,100 )
		oPrn:Say(0417, 1200,"|Outubro:   " + TRANSF(SB3->B3_Q10,"@E 99,999.99"),oFont92,100 )		
		oPrn:Say(0417, 1600,"|Novembro:  " + TRANSF(SB3->B3_Q11,"@E 99,999.99"),oFont92,100 )				
		oPrn:Say(0417, 2000,"|Dezembro:  " + TRANSF(SB3->B3_Q12,"@E 99,999.99"),oFont92,100 )				
	endif
Return

Static Function LinhasCodQuant(nVezes)

	Local nX := 0
	
	nAjuste+= 100
	
	oPrn:Say(nAjuste, 275, "Código"		, oFont10,450,,,2)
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
cQuery+="     AND G2_CODIGO<>'"+SG2->G2_CODIGO+"' " 
cQuery+="     AND G2_MSBLQL<>'1' " 
cQuery+="  ORDER BY G2_CODIGO " 

if Select("ALTER")<>0
   DbSelectArea("ALTER")
   DbCloseArea("ALTER")
endif

TCQUERY cQuery NEW ALIAS "ALTER"    

While ALTER->(!Eof()).and.nCont<4   //// Espaço apenas para 3 opções de alternativos (3 linhas disponiveis)
	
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
		aRecAlt[nCont]:="("+ALTER->G2_CODIGO+") "+ALTER2->G2_RECURSO+" "+SUBS(ALTER2->H1_DESCRI,1,15)
	    aadd(axRecAlt,ALTER2->G2_RECURSO)
		nCont++
	Endif
	ALTER->(DBSkip())
End

Return aRecAlt


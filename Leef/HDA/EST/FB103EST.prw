#include 'totvs.ch'

/*/{Protheus.doc} FB103EST
Rotina que prepara os dados para impressao etiquetas do produto acabado.
Esse fonte é chamado pelo PS101EST (Apontamentos HDA).
E chama o fonte responsável peça impressao da etiquta (FB101EST).
Quando a variavel cCodProd vier em branco, chama tela para seleção da etiqueta (CB0).
@type function
@author Bruno Silva
@since 02/12/2016
@version 1.0
@param cCodProd, character, Código do produto
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
//User Function FB103EST(cOp,cCodProd,cLocal,cLoteCtl,cNumLote)
User Function FB103EST(_cOP,cCodProd, cOperac, cSeq, dDtIni,cHrIni,dDtFin,cHrFin,_nRecNoH6)
	Local aDadEtq  := {}
	Local lClose   := .F.
	Local _cTitulo := "Etiq. Produto"
	Local cCodEti  := ""
	Local lSair := .F.
	Private cPerg  := PADR("FB103EST", LEN(SX1->X1_GRUPO), " ")
	Private _cOpEti
	Default _cOP := ""
	
	_cOpEti := _cOP
				
	dbSelectArea("CB0")
	CB0->(dbSetOrder(1))	
	
	//cCodProd := "90101090101010208030101       "
			
	ValidPerg()
	If Empty(cCodProd)
		While ! lSair 
		lSair := fTelaEtq()//Tela de reimpressão, chamada ate o usuario sair
		/*
		aDadEtq := {}				
			If CB0->(dbSeek(xFilial("CB0") + MV_PAR01))	
				aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
				// Chama rotina de impressão de Etiqueta			
				Processa({ || U_FB101EST(aDadEtq,2)}, "Aguarde...", "Imprimindo" )
			EndIf
		*/			
		EndDo	
	Else			
		// Gerar CB0
		//cCodEti := fGeraCB0(cOp,cCodProd,cLocal,cLoteCtl,cNumLote)
		cCodEti := fGeraCB0(_cOP,cCodProd, cOperac, cSeq, dDtIni,cHrIni,dDtFin,cHrFin,_nRecNoH6)
		//Alert(cCodEti)
		If CB0->(dbSeek(xFilial("CB0") + cCodEti))	
			aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
			// Chama rotina de impressão de Etiqueta
			If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA"
				Processa({ || U_FB101EST(aDadEtq,2,CB0->CB0_CODETI)}, "Aguarde...", "Imprimindo PA" )
			Else			
				Processa({ || U_FB101EST(aDadEtq,3)}, "Aguarde...", "Imprimindo" )
			EndIf
		EndIf	
	EndIf	
Return


/*/{Protheus.doc} fTelaEtq
Chama tela para impressão Etiqueta Produto Acabado.
@type function
@author bruno.silva
@since 26/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fTelaEtq()

	Local aAreaAnt := GETAREA()	
	Local oCodBar
	Local cCodBar    := Space(Len(CB0->CB0_CODETI))	
	Local lSair := .F.	
	Local nlin
	Local nDist:= 15	
	
	_oTDlg := nil
	nlin := 8
	
	DEFINE MSDIALOG _oTDlg TITLE "Impressão Etiqueta" STYLE DS_MODALFRAME FROM 000,000 TO 170,520 PIXEL
						
	@ nlin,010 Say "Impressão da Etiqueta: "	Size 150,008 PIXEL OF _oTDlg
	nlin += nDist
	@ nlin,010 Say "Código de Barras: "      Size 053,008 PIXEL OF _oTDlg
	If Empty(_cOpEti)
		@ nlin,065 MsGet oCodBar Var cCodBar     Size 070,009 WHEN .T. PICTURE "@!" PIXEL OF _oTDlg F3 "CB0" VALID fImpCB0(cCodBar)
	Else	
		@ nlin,065 MsGet oCodBar Var cCodBar     Size 070,009 WHEN .T. PICTURE "@!" PIXEL OF _oTDlg F3 "CB0FOP" VALID fImpCB0(cCodBar)
	EndIf	  				
		
	nlin += nDist * 2
	@ nlin,175 Button "Sair"                   	Size 040,015 PIXEL OF _oTDlg Action ( lSair := .T. , _oTDlg:End() )
				
	ACTIVATE MSDIALOG _oTDlg CENTERED				
	
	RestArea(aAreaAnt)
Return lSair

/*/{Protheus.doc} fImpCB0
Faz a impressão da Etiqueta e fecha o DLG.
@type function
@author Bruno Silva
@since 26/12/2016
@version 1.0
@param cCodEti, character, Codigo da Etiqueta.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fImpCB0(cCodEti)
	Local aDadEtq := {}	
	dbSelectArea("CB0")
	CB0->(dbSetOrder(1))
	If CB0->(dbSeek(xFilial("CB0") + cCodEti)) .And. ! Empty(cCodEti)
		aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
		// Chama rotina de impressão de Etiqueta
				
		If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA"
			Processa({ || U_FB101EST(aDadEtq,2,CB0->CB0_CODETI)}, "Aguarde...", "Imprimindo PA" )
		Else			
			Processa({ || U_FB101EST(aDadEtq,3)}, "Aguarde...", "Imprimindo" )
		EndIf
		
		//Processa({ || U_FB101EST(aDadEtq,2)}, "Aguarde...", "Imprimindo" )
		_oTDlg:End()
	Else
		If ! Empty(cCodEti)
			MsgStop("O código da etiqueta não foi encontrado.", "ATENÇÃO")
			_oTDlg:End()			
		EndIf			
	EndIf		
	
	//MV_PAR01 := Len(CB0->CB0_CODETI)			
Return		

/*/{Protheus.doc} fGeraCB0
Gera o registro na tabela CB0.
@type function
@author Bruno Silva
@since 02/12/2016
@version 1.0
@param cOp, character, (Descrição do parâmetro)
@param cCodProd, character, (Descrição do parâmetro)
@param cLocal, character, (Descrição do parâmetro)
@param cLoteCtl, character, (Descrição do parâmetro)
@param cNumLote, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fGeraCB0(_cOP,cCodProd, cOperac, cSeq, dDtIni,cHrIni,dDtFin,cHrFin,_nRecNoH6)

	Local aSD3Area := SD3->(GetArea()) 
	Local aConteudo := {}
	Local cTipo := "01"
	Local cCodEti := ""	
	/*
	_cOP := "00049701002  "
	cCodProd := "90101090101010208030101       "
	cOperac := "10"
	cSeq := "  "
	dDtIni := dDatabase
	cHrIni := "13:55"
	dDtFin := dDatabase
	cHrFin := "13:56"
	*/
	dbSelectArea("SH6")
	SH6->(dbSetOrder(1))
	SH6->(dbGoto(_nRecNoH6))
	If _nRecNoH6 == SH6->(RecNo())
	//If SH6->(dbSeek(xFilial("SH6") + _cOP + cCodProd + cOperac + cSeq + dtos(dDtIni) + cHrIni + dtos(dDtFin) + cHrFin))
		//While ! SD3->(EOF()) .and. SD3->(D3_FILIAL + D3_OP + D3_COD + D3_LOCAL) == xFilial("SD3") + PadR(cOp,TamSX3("D3_OP")[01]) + cCodProd + cLocal		
			//If Alltrim(SD3->D3_LOTECTL) + Alltrim(SD3->D3_NUMLOTE)  ==  Alltrim(cLoteCtl) + Alltrim(cNumLote)		
			//If Alltrim(SD3->D3_LOTECTL)  ==  Alltrim(cLoteCtl) 
				aAdd(aConteudo, SH6->H6_PRODUTO)//CB0_CODPRO
				aAdd(aConteudo, SH6->H6_QTDPROD) //CB0_QTDE
				aAdd(aConteudo, "") //CB0_USUARIO
				aAdd(aConteudo, "") //CB0_NFENT
				aAdd(aConteudo, "") //CB0_SERIEE
				aAdd(aConteudo, "") //CB0_FORNEC
				aAdd(aConteudo, "") //CB0_LOJAFO
				aAdd(aConteudo, "") //CB0_PEDCOM
				aAdd(aConteudo, "") //CB0_LOCALI,
				aAdd(aConteudo, SH6->H6_LOCAL) //CB0_LOCAL,
				aAdd(aConteudo, SH6->H6_OP)  //CB0_OP,
				aAdd(aConteudo, "") //CB0_NUMSEQ,
				aAdd(aConteudo, "") //CB0_NFSAI,
				aAdd(aConteudo, "") //CB0_SERIES,
				aAdd(aConteudo, "") //CB0_CODET2,
				aAdd(aConteudo, SH6->H6_LOTECTL) //CB0_LOTE,
				aAdd(aConteudo, SH6->H6_NUMLOTE) //CB0_SLOTE,
				aAdd(aConteudo, STOD("")) //CB0_DTVLD
				aAdd(aConteudo, "") //CB0_CC
				aAdd(aConteudo, "") //CB0_LOCORI
				aAdd(aConteudo, "") //CB0_PALLET
				aAdd(aConteudo, "") //CB0_OPREQ
				aAdd(aConteudo, "") //CB0_NUMSER
				aAdd(aConteudo, "") //CB0_ORIGEM
				/*
				CB0->CB0_CODPRO := CBChk(aConteudo,1,CB0_CODPRO)
				CB0->CB0_QTDE   := CBChk(aConteudo,2,CB0_QTDE)
				CB0->CB0_USUARIO:= CBChk(aConteudo,3,CB0_USUARIO)
				CB0->CB0_NFENT  := CBChk(aConteudo,4,CB0_NFENT)
				CB0->CB0_SERIEE := CBChk(aConteudo,5,CB0_SERIEE)
				CB0->CB0_FORNEC := CBChk(aConteudo,6,CB0_FORNEC)
				CB0->CB0_LOJAFO := CBChk(aConteudo,7,CB0_LOJAFO)
				CB0->CB0_PEDCOM := CBChk(aConteudo,8,CB0_PEDCOM)
				CB0->CB0_LOCALI := CBChk(aConteudo,9,CB0_LOCALI)
				CB0->CB0_LOCAL  := CBChk(aConteudo,10,CB0_LOCAL)
				CB0->CB0_OP     := CBChk(aConteudo,11,CB0_OP)
				CB0->CB0_NUMSEQ := CBChk(aConteudo,12,CB0_NUMSEQ)
				CB0->CB0_NFSAI  := CBChk(aConteudo,13,CB0_NFSAI)
				CB0->CB0_SERIES := CBChk(aConteudo,14,CB0_SERIES)
				CB0->CB0_CODET2 := CBChk(aConteudo,15,CB0_CODET2)
				CB0->CB0_LOTE   := CBChk(aConteudo,16,CB0_LOTE)
				CB0->CB0_SLOTE  := CBChk(aConteudo,17,CB0_SLOTE)
				CB0->CB0_DTVLD  := CBChk(aConteudo,18,CB0_DTVLD)
				CB0->CB0_CC     := CBChk(aConteudo,19,CB0_CC)
				CB0->CB0_LOCORI := CBChk(aConteudo,20,CB0_LOCORI)
				CB0->CB0_PALLET := CBChk(aConteudo,21,CB0_PALLET)
				CB0->CB0_OPREQ  := CBChk(aConteudo,22,CB0_OPREQ)
				CB0->CB0_NUMSER := CBChk(aConteudo,23,CB0_NUMSER)
				CB0->CB0_ORIGEM := CBChk(aConteudo,24,CB0_ORIGEM)
				*/
			
				cCodEti := CBGrvEti(cTipo,aConteudo)
				CB0->(CBLog("01",{CB0_CODPRO,CB0_QTDE,CB0_LOTE,CB0_SLOTE,CB0_LOCAL,CB0_LOCALI,CB0_NUMSEQ,"",CB0_CODETI,""}))
	Else
		Alert("Nao encontrado SH6.")	
		Alert(_nRecNoH6)
	//		EndIf
		//	SD3->(dbSkip())
		//EndDo	
	EndIf	
	
	RestArea(aSD3Area)
Return cCodEti


/*/{Protheus.doc} ValidPerg
Manutenção das perguntas SX1.
@type function
@author Bruno Silva
@since 02/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	Local i
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME	
	AADD (_aRegs, {cPerg, "01"  , "Código de Barras "  , "", "",  "mv_ch1", "C", Len(CB0->CB0_CODETI)       ,  0,    0,  "C", "Iif( ExistBlock('_103EST'), U__103EST(),Nil)" ,  "mv_par01",  "",  "",     "",  "",  "",    "",  "",      "",      "", "",      "",   "",      "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","CB0"    , ""})		
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe o código de barra do produto.   ", "                                        ", "                                        "}})	

	SX1->(DbSetOrder(1))

	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return
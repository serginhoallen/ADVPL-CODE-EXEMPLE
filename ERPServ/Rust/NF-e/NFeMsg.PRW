#include "rwmake.ch"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ NFeMsg       ³ Por: Mauricio Junior            ³ Data ³28.01.2009³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Retorna mensagens configuradas para a geracao do XML e impressao ³±±
//±±³          ³ do DANFE com dados e legendas das embalagens dos produtos no     ³±±
//±±³          ³ espaco de dados adicionais.                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico RESINAR                                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function NFeMsg(cTipo) 

Local _aAreaItem
Local _cNFD				:= ""				//variavel auxiliar na montagem das notas fiscais de devolucao na variavel _cnfdevol
Local _aiCST			:= {}
Local _aiMSG			:= ""				//Variavel texto para msg da NF
Local _aiMSG2			:= ""				//Variavel texto para Obs da NF
Local _niBCICMSUB		:= 0
Local _ciTIPONF			:= 0
Local _ciNFCompl		:= ""				//variavel para armazenar numero / serie e data de notas complementares
Local _ciNFDevol		:= ""				//armazena numero/serie e data da nota original
Local _ciPedCli			:= ""
Local _aiTes			:= {}
Local _ciTES			:= ""
Local _ciEst			:= ""
Local _ciEndEnt			:= ""
Local lMsg1				:= .F.
Local _niValICMS40		:= 0
Local _niValPIS			:= 0
Local _niValCOFINS		:= 0
Local _niDescZFR		:= 0
Local nI
Local _aiNFDevol		:= {0,0,0,0}		//armazena Vl.ICMS, Base ST, Val.ICMR e Val.IPI da nota original em notas de devolucao
Local _ciSUFRAMA		:= ""
Local _ciPTA			:= ""
Local _cShrink			:= ""
Local _cObs				:= ""
Local _niAliPIS			:= GetMV("MV_TXPIS")/100
Local _niAliCOFINS		:= GetMV("MV_TXCOFIN")/100
Local _ciHAWB       	:= ""
Local _ciDOC			:= ""
Local _niCIF        	:= 0
Local _niII         	:= 0
Local nCont       		:= 0
Local _ciTotContain 	:= ""
Local _cicTotInvoice 	:= ""
Local _ciZ1Msg01 		:= ""
Local _ciZ1Msg02 		:= ""
Local _ciZ1Msg03 		:= ""
Local _ciZ1Msg04 		:= ""
Local _ciZ1Msg05 		:= ""
Local _ciZ1Msg06 		:= ""
Local _ciZ1Msg07 		:= ""
Local _ciZ1Msg08 		:= ""
Local _ciZ1Msg09 		:= ""
Local _ciZ1Msg10 		:= ""
Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSF4	:= SF4->(GetArea()) 
Local _CSEQUEN  := ""

//Setando as ordens das tabelas a serem utilizadas na nota fiscal
dbSelectArea("SA1")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SB1")
dbSetOrder(1)
dbselectarea("SC5")
dbSetOrder(1)
dbselectarea("SC6")
dbSetOrder(1)
dbselectarea("SD1")
dbsetorder(1)
dbselectarea("SD2")
dbsetorder(3)
dbSelectArea("SF4")
dbSetOrder(1)
dbSelectArea("SF1")
dbSetOrder(1)

if  cTipo == "1"   // saida
	
	xCERTIF := {}
	I := 0
	nLin := 0
	NCOL := 0
	_ciTIPONF	:= SF2->F2_TIPO
	_niBCICMSUB	:= iif(SF2->F2_TIPO="D",0,SF2->F2_ICMSRET)
	_ciEST		:= SA1->A1_EST
	_NOTA := SF2->F2_DOC + SF2->F2_SERIE
	
	dbSelectArea("SC6")
	DBSETORDER(4)
	DBSEEK(XFILIAL("SC6")+_NOTA)
	_NUMOP  := SC6->C6_NUMOP
	_ITEMOP := SC6->C6_ITEMOP
	_CPRODUTO := SC6->C6_PRODUTO
	_NUMPED   := SC6->C6_NUM
	WHILE _NOTA == SC6->C6_NOTA+SC6->C6_SERIE
		IF _NOTA == SC6->C6_NOTA+SC6->C6_SERIE .AND. (SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05")   // George 05/12/13   --17/11/2016
			_UN  := SC6->C6_EMBL
			_UN2 := SC6->C6_EMBL2
			dbSelectArea("SX5")
			DBSEEK(XFILIAL("SX5")+"ZU"+_UN)
			_DESCUM := _UN + " = "  +  Alltrim(SUBSTRING(X5_DESCRI,18,39))
			DBSEEK(XFILIAL("SX5")+"ZU"+_UN2)
			If !empty(alltrim(_UN2))
				_DESCUM2 := _UN2 + " = " + alltrim(SUBSTRING(X5_DESCRI,18,39))
				_cObs += alltrim(_DESCUM) + " /*/ "+alltrim(_DESCUM2)
			Else
				_cObs += alltrim(_DESCUM) + " /*/ "
			Endif
			
			Dbselectarea("SC6")
			Dbskip()
		Else
			Dbselectarea("SC6")
			dbskip()
		Endif
	End
	IF SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"                // George 06/12/13   -- 17/11/2016
		dbselectarea("SC2")
		DBSETORDER(9)
		DBSEEK(XFILIAL("SC2")+_NUMOP+_ITEMOP+_CPRODUTO)
		If _NUMOP == SC2->C2_NUM
			_CSEQUEN  := SC2->C2_SEQUEN
		ENDIF
		
		certificados := "Certificados : "
		dbselectarea("SZ2")
		dbsetorder(1)
		DBSEEK(XFILIAL("SZ2")+_NUMOP+_ITEMOP+_CSEQUEN+_CPRODUTO)
		If _NUMOP == SZ2->Z2_NUM
			certificados += SZ2->Z2_LOTE + " /*/ "
		Endif
	ENDIF
	/*
	DBSELECTAREA("SZ2")
	For I:=1 to len(xCERTIF)
	IF xCERTIF[I] = '1'
	DBSEEK(XFILIAL("SZ2")+_NUMOP)
	while xOP[I] = SZ2->(Z2_NUM + Z2_ITEM) .and. .not. eof()
	certificados += SZ2->Z2_LOTE + "/"
	dbskip()
	end
	ENDIF
	Next
	*/
	
	Dbselectarea("SC5")
	dbsetorder(1)
	Dbseek(XFILIAL("SC5")+_NUMPED)
	If !empty (alltrim(SC5->C5_MENNOTA))
		_cObs += Alltrim(SC5->C5_MENNOTA)+ " /*/ "
	Endif
	//     GEORGE - 26/07/16
	If alltrim(SC5->C5_TIPO)="N" .OR. alltrim(SC5->C5_TIPO)="D"
		//_cObs += Alltrim("Declaramos que os produtos encontram-se adequadamente acondicionados para suportar os riscos normais das etapas necessarias a uma operacao de transporte e que atendem a regulamentacao em vigor. / ")	
		_cObs += Alltrim("Declaro que os produtos perigosos estao adequadamente classificados, embalados, identificados, e estivados para suportar os riscos das operacoes de transporte e que atendem as exigencias da regulamentacao. / ")			
	Endif 
	//
	IF SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"       // 10/01/14 george
	 If !empty (alltrim(certificados))
	   	_cobs += alltrim (certificados) + " /*/ "
	 Endif
	endif 
	
else        // NF DE ENTRADA OU DE DEVOLUCAO DE VENDAS
	
	_niBCICMSUB		:= SF1->F1_BRICMS
	_ciTIPONF		:= SF1->F1_TIPO
	_ciDOC			:= SF1->F1_DOC
	_SERIE          := SF1->F1_SERIE
	_FORNECE        := SF1->F1_FORNECE
	_LOJA           := SF1->F1_LOJA
	
	Dbselectarea("SD1")
	dbsetorder(1)
	//Dbseek(XFILIAL("SD1")+_ciDOC+_SERIE+_FORNECE+_LOJA)
	/* george 21/03/2012
	//armazenando em _ciNFDevol as notas fiscais, series e dt.emissao originais
	if !empty(SD1->D1_NFORI) .and. SD1->D1_TIPO$"BD"
	SD2->(dbSeek(xFilial("SD2")+SD1->(D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEMORI)))
	_cNFD := " Nota Fiscal Original Nr. " + AllTrim(SD1->D1_NFORI)+"/"+AllTrim(SD1->D1_SERIORI)+" de "+dtoc(SD1->D1_EMISSAO)
	Endif
	*/
	Dbseek(XFILIAL("SD1")+_ciDOC+_SERIE+_FORNECE+_LOJA)
	While _ciDOC == SD1->D1_DOC       								      	// GEORGE 03/12/14  -> .AND. _SERIE == SD1->D1_SERIE
		If !empty (alltrim(SD1->D1_MENSAGE)) .and. _ciDOC == SD1->D1_DOC    // GEORGE 03/12/14  -> .AND. _SERIE == SD1->D1_SERIE
			_cObs += Alltrim(SD1->D1_MENSAGE) + " /*/ "
			dBSKIP()
			Loop
		Else
			exit	//   george 21/03/2012
		Endif
	End
	
	//armazenando em _ciNFDevol as notas fiscais, series e dt.emissao originais
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da preparacao da variavel de mensagens                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !empty (alltrim(_aiMSG))
	_cObs += Alltrim (_aiMSG)+ " /*/ "
Endif

If !empty (alltrim(_aiMSG2))
	_cObs += Alltrim (_aiMSG2)+ " /*/ "
Endif

//If !empty (alltrim(certificados))
//		_cObs += alltrim(certificados)+ " / * / "
//Endif

//Mensagens de substituicao tributaria
if cTipo="1" .and. _niBCICMSUB > 0 .and. _ciTIPONF = 'N'
	//	If _ciEST = "SP"
	//		_cObs += " Emit termo art 313A e 313H RICMS-SP/2000: O dest. devera, com relação as oper. c/ merc. ou prest de serv recebidas c/ imp ret,escriturar o doc fiscal nos termos do art. 278 do RICMS. BC reduz. conf. Art 34 inc. VI,VII, IX do anexo II do RICMS-SP." + " / * / "
	//	ElseIf _ciEST = "CE"
	//		_cObs += "Subst.Tributaria conf.Protocolo nr: 13/2008 /*/ "
	//	ElseIf _ciEST = "MT"
	//		_cObs += "Subst.Tributaria conf.Protocolo nr: 10/2008 /*/ "
	//	EndIf
endif

//Mensagens especificas para DEVOLUCAO
if _ciTIPONF $ "BD"
	if !empty (alltrim(_cNFD))
		_cObs += alltrim(_cNFD)
	endif
Endif

RestArea(aAreaSD2)
RestArea(aAreaSD1)
RestArea(aAreaSA1)
RestArea(aAreaSA2)
RestArea(aAreaSB1)
RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSF4)
RestArea(aArea)

Return(_cObs)


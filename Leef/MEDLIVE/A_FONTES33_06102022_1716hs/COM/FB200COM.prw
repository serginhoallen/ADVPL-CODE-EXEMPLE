#Include 'Protheus.ch'
#INCLUDE "topconn.ch"
#INCLUDE "TbiConn.ch"
#INCLUDE "totvs.ch"

User Function FB200COM()

	Local aRet    := {}
	Private cTit  := "Geração de arquivo"
	 
	aRet := TelaPar()
	If aRet[1] 
		Processa( {|| GeraArq(aRet) }, "Aguarde...", "Processando...",.F.)
		
	EndIf
	
Return


Static Function GeraArq(aParam)
	Local cFile := aParam[4]
	Local nH
	Local _cFim := chr(13)+chr(10)
	Local cQry  := ""
	Local nCount := 0
	Local sDataDe  := DTOS(aParam[2])
	Local sDataAte := DTOS(aParam[3])
	Local cLocal := Alltrim(aParam[4])
	Local _cLin := ""
	Local cFile
	Local cNumPC := ""
	Local aParc := {}

	cQry := " SELECT * FROM "
	cQry += RetSQLName("SC7") + " SC7 "
	cQry += " WHERE SC7.D_E_L_E_T_ = '' "
	cQry += " AND C7_FILIAL = '"+xFilial("SC7")+"' "
	cQry += " AND C7_EMISSAO BETWEEN '" + sDataDe + "' AND '" + sDataAte + "' "
	cQry += " AND C7_FORNECE = '00009' " // Apenas para fornecedores Bectron
	cQry += " ORDER BY C7_NUM, C7_ITEM "

//Memowrite('c:\temp\FB903COM.txt',cQry)

	dbUseArea(.T., "TOPCONN", TcGenQry(,,cQry), "TRBSC7", .F., .T.)

	dbSelectArea("TRBSC7")
	Count To nCount
	TRBSC7->(dbGoTop())

	ProcRegua(nCount)

	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))

	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))

	While ! TRBSC7->(EOF())

	//Posiciona Produto
		SB1->(dbSeek( xFilial("SB1") + TRBSC7->C7_PRODUTO ))
	
		If cNumPC != TRBSC7->C7_NUM
	
		// Cria Arquivo
			fClose(nH)
			cFile := cLocal + Alltrim(TRBSC7->C7_NUM) + ".txt"
			nH := fCreate(cFile)
			If nH == -1
				MsgStop("Falha ao criar arquivo: "+Str(ferror()))
				Return
			Endif
		
		//Posiciona Fornecedor
			SA2->(dbSeek( xFilial("SA2") + TRBSC7->C7_FORNECE + TRBSC7->C7_LOJA ))
		
		// Registro 00 - Cabeçalho do Arquivo - INICIO
		
		//1)      identificação caixa postal remetente BD MEDLIVE
		//2)      identificação caixa postal destinatária 21551379000874
		
			_cLin := "00"                 // 1 - Fixo "00" - x(14)
			_cLin += PadL(TRBSC7->C7_NUM,14)            // 2 - Identificação Intercambio - x(14)
			_cLin += PadL("BD MEDLIVE",35)            // 3 - Identificação Caixa Postal Remetente - x(35)
			_cLin += PadL("21551379000874",35)            // 4 - Identificação Caixa Postal Destinatario - x(35)
			_cLin += Alltrim(SM0->M0_CGC) // 5 - CNPJ - Local de Faturamento Produto - x(14)
			_cLin += Space(400)           // 6 - Brancos 400
		
			fWrite(nH, _cLin + _cFim )
			
		
		// Registro 01 - Cabeçalho do Pedido Compra INICIO
		
			_cLin := "01"                          // 1 - Tipo do Registro Fixo 01 - x(2)
			_cLin += PadL(TRBSC7->C7_NUM,15)       // 2 - Numero do pedido de compra da emissora - x(15)
			_cLin += Space(8)                      // 3 - Data Entrega - 8 "AAAMMDD"
			_cLin += Space(8)                      // 4 - Data Entrega Mais Tarde - 8 "AAAMMDD"
			_cLin += Space(8)                      // 5 - Data Entrega Mais Cedo - 8 "AAAMMDD"
			_cLin += TRBSC7->C7_EMISSAO            // 6 - Data Emissao do Pedido - 8 "AAAMMDD"
			_cLin += Space(3)                      // 7 - Tipo do Pedido - x(3)
			_cLin += Space(20)                     // 8 - Numero da lista de preços - x(20)
			_cLin += Space(13)                     // 9 - Numero EAN Basico Cliente x(13)
			_cLin += PadR(Alltrim(SA2->A2_CGC),14) // 10 - CGC Basico Cliente
			_cLin += Space(13)                     // 11 - Numero EAN do local de entrega x(13)
			_cLin += PadR(Alltrim(SA2->A2_NOME),35)              // 12 - Razao social do local de entrega x(35)
			_cLin += PadR(Alltrim(SA2->A2_END),35)               // 13 - Logradouro do local de entrega x(35)
			_cLin += PadR(Alltrim(SA2->A2_BAIRRO),35)            // 14 - Bairro do local de entrega x(35)
			_cLin += PadR(Alltrim(SA2->A2_MUN),35)               // 15 - Municipio do local de entrega x(35)
			_cLin += PadR(Alltrim(SA2->A2_EST),2)                // 16 - Estado do local de entrega x(2)
			_cLin += PadR(Alltrim(SA2->A2_CEP),9)                // 17 - CEP do local de entrega x(9)
			_cLin += PadR(Alltrim(SA2->A2_CGC),14)               // 18 - CGC do local de entrega x(14)
			_cLin += PadR(Alltrim(SA2->A2_INSCR),20)             // 19 - IE do local de entrega x(20)
			_cLin += Space(13)                                   // 20 - Numero EAN do local para faturamento x(13)
			_cLin += PadL(Alltrim(SA2->A2_CGC),14)               // 21 - CGC do Destinatario x(14)
			_cLin += Space(13)                                   // 22 - EAN do fornecedor x(13)
			_cLin += Space(14)                                   // 23 - CGC do fornecedor x(14)
			_cLin += Space(3)                                    // 24 - Condições de entrega x(3) - CIF ou FOB
		// Busca o valor percentual e valor de desconto do pedido
			aInfoPed := InfoPedido(TRBSC7->C7_NUM)
			nVlDesc  := aInfoPed[1]
			nPerDesc := aInfoPed[2]
			nTotFre  := aInfoPed[4]
			_cLin += PadL(StrTran(Alltrim(STR(nPerDesc,,2)),'.',''),10,'0')   // 25 - % de desconto no pedido 9(8)v99
			_cLin += PadL(StrTran(Alltrim(STR(nTotFre,,2)),'.',''),18,'0') // 26 - Valor dos encargos do frete 9(16)v99
			_cLin += Space(3)               // 27 - Tipo do Uso da mercadoria x(3)
			_cLin += Space(25)              // 28 - Numero do contrato x(25)
			_cLin += "220"               // 29 - Tipo do pedido x(3)
			_cLin += PadL(Alltrim(SA2->A2_CGC),14)     // 30 - CNPJ do local do destino x(14)
			_cLin += TRBSC7->C7_EMISSAO                // 31 - Data do Faturamento "AAAAMMDD"
				
			_cLin += PadL(StrTran(Alltrim(STR(nPerDesc,,2)),'.',''),5,'0')   // 32 - % Encargo financeito. Percentual de desconto todo pedido 9(3)
			_cLin += PadL(StrTran(Alltrim(STR(nVlDesc,,2)),'.',''),18,'0')    // 33 - Valor Encargo financeito 9(16)
			_cLin += Space(42)     // 34 - Brancos x(42)
		
			fWrite(nH, _cLin + _cFim )
					
		// Registro 02 - Registro de condições de pagamento do Pedido				
			aParc := Condicao(aInfoPed[3],TRBSC7->C7_COND,TRBSC7->C7_IPI,dDataBase)
		// Valor = aParc[1,1] Venc = aParc[1,2]
		
			_cLin := "02"               // 1 - Tipo do Registro Fixo 02 - x(2)
			_cLin += PADR(Len(aParc),2) // 2 - Numero de parcelas do pagamento x(2)
			_cLin += "5  "              // 3 - Evento de referencia, utilizado para iniciar a contagem do prazo do pagameto x(3)
			_cLin += Space(3)           // 4 - Referencia de tempo x(3)
			_cLin += "000"              // 5 - Numero de dias para pagamento 9(3)
			_cLin += "0000000000"       // 6 - Percentual de pagamento da fatura 9(8)v99
			_cLin += Space(477)         // 7 - Brancos x(477)
		
			fWrite(nH, _cLin + _cFim )
		EndIf
	
	// Registro 03 - Registro dos itens do Pedido INICIO
		_cLin := "03"                        // 1 - Tipo do Registro Fixo 03 - x(2)
		_cLin += PadL(TRBSC7->C7_ITEM,6,"0") // 2 - Numero da linha do item 9(6)
		_cLin += PadR(SB1->B1_CODBAR, 14)    // 3 - Codigo de barra do Item/produto x(14)
		_cLin += "EN "                       // 4 - Tipo do codigo do item. EN ou UP - x(3)
		_cLin += PadL(StrTran(Alltrim(STR(TRBSC7->C7_QUANT,,0)),'.',''),15,'0')    // 5 - Quantidade pedida do Item. 9(15)
		_cLin += PadR(TRBSC7->C7_UM, 3)      // 6 - Unidade de medida da quantidade do item x(3)
		_cLin += Space(3)                    // 7 - Tipo do Pedido do Item x(3)
		_cLin += PadL(StrTran(Alltrim(STR(TRBSC7->C7_PRECO,,3)),'.',''),15,'0')   // 8 - Preco bruto unitario do item 9(12)v999
		_cLin += "000000000"     // 9 - Base do preco bruto unitario 9(9)
		_cLin += Space(3)        // 10 - Unidade de medida do preco do item x(3)
		_cLin += PadL(StrTran(Alltrim(STR(TRBSC7->C7_PRECO,,2)),'.',''),10,'0')     // 11 - % Desconto no item 9(8)v99
		_cLin += Space(3)                  // 12 - Tipo do uso da mercadoria x(3)
		_cLin += TRBSC7->C7_DATPRF         // 14 - Data de entrega do item
		_cLin += Space(406)                // 15 - Brancos x(406)
	
		fWrite(nH, _cLin + _cFim )
	
	//fClose(nH)	
	
		cNumPC := TRBSC7->C7_NUM
		IncProc("Processando Pedido " + cNumPC)
		TRBSC7->(dbSkip())
	EndDo
	fClose(nH)
	TRBSC7->(dbCloseArea())
	If nCount > 0
		MsgInfo("Arquivo gerado com sucesso! Gravado em : " + cLocal, cTit)
	Else
		MsgAlert("Nenhum pedido de compra foi localizado, verifique os parametros informados. " , cTit)
	EndIf
Return

// Busca informacoes de desconto o pedido de compra
Static Function InfoPedido(cNumPed)
	Local aDesc   := {0,0,0,0}
	Local nDesc   := 0
	Local nPDesc  := 0
	Local nValTot := 0
	Local nTotFre := 0

	dbSelectArea("SC7")
	SC7->(dbSetOrder(1))
	If SC7->(dbSeek( xFilial("SC7") + cNumPed ))
		While ! SC7->(EOF()) .and. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7") +  cNumPed
			nDesc   += SC7->C7_VLDESC
			nPDesc  += SC7->C7_DESC
			nValTot += SC7->C7_TOTAL
			nTotFre += SC7->C7_FRETE
			SC7->(dbSkip())
		EndDo
	EndIf
	aDesc[1] := nDesc
	aDesc[2] := nPDesc
	aDesc[3] := nValTot
	aDesc[4] := nTotFre

Return aDesc

// Tela de parametros
Static Function TelaPar()

	Local oDlg
	Local oGetLocal
	Local cLocal := PadR(GetMv("MV_XLTIVIT"),100)
	Local cCodTivit
	Local oGetDataDe
	Local oGetDataAte
	Local dDataDe  := Date() // CTOD("19/10/2015")
	Local dDataAte := Date() // CTOD("19/10/2015")
	Local aRetorno := {}
	//Private cCodTivit := PadR(GetMv("MV_XNTIVIT"),8) 

	DEFINE DIALOG oDlg TITLE cTit FROM 0,0 TO 207,521 PIXEL STYLE DS_MODALFRAME
	oDlg:lEscClose := .F.
	
	@ 007,005 Say "Data De:" Size 030,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 005,030 MSGET oGetDataDe VAR dDataDe SIZE 40,9 PIXEL OF oDlg
	
	@ 007,080 Say "Data Ate:" Size 030,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 005,106 MSGET oGetDataAte VAR dDataAte SIZE 40,9 PIXEL PICTURE "@E 99/99/9999" OF oDlg
	
	@ 022,005 Say "Local:" Size 030,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 020,030 MSGET oGetLocal VAR cLocal SIZE 180,9 PIXEL OF oDlg
	
	@ 020,214 BUTTON oButnPesq PROMPT "Pesquisar" SIZE 031, 011 OF oDlg PIXEL ACTION (cLocal := Padr(cGetFile(  , 'Local', 1, 'C:\', .F., nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY ),.T., .T. ),100),oGetLocal:Refresh())
	
	@ 065,080 BUTTON oBtnCancelar PROMPT "Cancelar" SIZE 050, 012 OF odlg PIXEL ACTION ( AAdd(aRetorno, .T. ,dDataDe, dDataAte, cLocal ), oDlg:End())
	@ 065,135 BUTTON oBtnOK PROMPT "Ok" SIZE 050, 012 OF odlg PIXEL ACTION ( oDlg:End())
	
	ACTIVATE DIALOG odlg CENTERED
	
	If Len(aRetorno) > 0
		aRetorno := {.F.,"","",""}
	Else
		aRetorno := {.T.,dDataDe,dDataAte,cLocal}
	EndIf
	
Return aRetorno

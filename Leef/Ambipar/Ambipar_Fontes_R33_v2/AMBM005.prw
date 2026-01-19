#Include 'Protheus.ch'  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBM005   ºAutor  ³ Experfite          º Data ³  04/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica contratos com periodo de reajuste de preço a      º±±
±±º          ³ vencer e envia um e-mail para o vendedor do cliente        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBM005()

Local aSays		 := {}
Local aButtons	 := {}
Local nOpca     := 0      
Local cCadastro := 'Contratos com necessidade de reajuste de preço'

If IsBlind()
	ConOut(">> AMBM005 "+cCadastro+" - Filial "+cFilAnt+" - "+Dtoc(Date())+" "+Time())  // "Faturamento Automatico via Schedule"

	BatchProcess(cCadastro, 'Verificando...', "AMBM005", { || U_AMM05Prc() } , { || .F. } )  

	ConOut("<< AMBM005 "+cCadastro+" - Filial "+cFilAnt+" - "+Dtoc(Date())+" "+Time())  // "Faturamento Automatico via Schedule"
Else
	Aadd( aSays, "Este programa tem como objetivo, enviar e-mail para os vendedores " )
	Aadd( aSays, "responsáveis pelos contratos de clientes com período de reajuste  " )
	Aadd( aSays, "de preço a vencer. "                                                )
		
	Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End() } } )
	Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
		
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1   
		MsgRun( 'Verificando contratos que necessitam de reajuste de preço', 'Aguarde...', {|| U_AMM05Prc() } ) 
	EndIf 
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ProcMail ºAutor  ³Experfite           º Data ³  04/09/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processa o envio do e-mail                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBM005                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMM05Prc()

Local cQuery   := ''
Local nDiasRea := SuperGetMv('ES_DIASREA',,1)
Local cTmp	   := GetNextAlias()
Local aDestE   := {}
Local aDestI   := {}
Local cSubject := 'Contrato(s) com necessidade de reajuste de preço'
Local cBody    := ''    
Local lEditMsg := .F.
Local cMsgErr  := ''
Local dPerGCT  := Ctod('') 
Local nDiasAtu := 0 
Local aArea    := GetArea()
Local lEnvOk   := .F.  

cBody  := 'Prezado Vendedor,'+Chr(13)+Chr(10) 
cBody  += Chr(13)+Chr(10)   
cBody  += Chr(13)+Chr(10)   
cBody  += 'Os contratos abaixo relacionados necessitam de reajuste de preço:'+Chr(13)+Chr(10)
cBody  += Chr(13)+Chr(10)   

cQuery := "SELECT CN9_NUMERO, CN9_XPEREA, A1_NREDUZ, A3_COD, A3_EMAIL FROM "
cQuery += RetSqlName("CN9")+" CN9, "
cQuery += RetSqlName("SA1")+" SA1, "
cQuery += RetSqlName("SA3")+" SA3  "
cQuery += " WHERE CN9.CN9_FILIAL  = '"+xFilial("CN9")+"'"
cQuery += "   AND CN9.CN9_SITUAC  = '05' " //-- Contrato Vigente
cQuery += "   AND CN9.D_E_L_E_T_  = ' '
cQuery += "   AND SA1.A1_FILIAL   = '"+xFilial("SA1")+"'"
cQuery += "   AND SA1.A1_COD      = CN9_CLIENT"
cQuery += "   AND SA1.A1_LOJA     = CN9_LOJACL"
cQuery += "   AND SA1.A1_VEND    <> ' '"
cQuery += "   AND SA1.D_E_L_E_T_  = ' '"
cQuery += "   AND SA3.A3_FILIAL   = '"+xFilial("SA3")+"'"
cQuery += "   AND SA3.A3_COD      = A1_VEND"
cQuery += "   AND SA3.A3_EMAIL   <> ' '"     
cQuery += "   AND SA3.D_E_L_E_T_  = ' '"
cQuery += " ORDER BY A3_COD, A1_NREDUZ"   
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
While (cTmp)->(!Eof())
	cCodVen := (cTmp)->A3_COD
	aDestE  := {}
	lMail   := .F.
	Aadd(aDestE, (cTmp)->A3_EMAIL )
	While (cTmp)->(!Eof()) .And. (cTmp)->A3_COD == cCodVen
		dPerGCT := Stod(Str(Year(dDataBase),4)+Substr((cTmp)->CN9_XPEREA,3,2)+Substr((cTmp)->CN9_XPEREA,1,2))
		nDiasAtu:= (dPerGCT - dDataBase)
		If nDiasAtu < 0 .Or. nDiasAtu >= nDiasRea 
			lMail := .T.
			cBody += "No.Contrato"+Chr(13)+Chr(10)
			cBody += (cTmp)->CN9_NUMERO+Chr(13)+Chr(10)
			cBody += Chr(13)+Chr(10)
			cBody += "Dia/Mes Reajuste"+Chr(13)+Chr(10)
			cBody += Transform((cTmp)->CN9_XPEREA,'@R 99/99')+Chr(13)+Chr(10)
			cBody += Chr(13)+Chr(10)
			cBody += "Cliente"+Chr(13)+Chr(10)
			cBody += (cTmp)->A1_NREDUZ+Chr(13)+Chr(10)
		EndIf
		(cTmp)->(dbSkip())
	EndDo
	If lMail
		lSendMail := TMSMAIL( aDestE, aDestI, cSubject, cBody, lEditMsg, '3', @cMsgErr, .F. )
		lEnvOk    := .T.
		If !lSendMail .And. !Empty(cMsgErr)
			Help(' ', 1, 'TMSA36081',,cMsgErr,2,11)  //-- Ocorreu um problema no envio do e-mail:
			Exit
		EndIf                
	EndIf	
EndDo	

(cTmp)->(dbCloseArea())

RestArea(aArea)

If !lEnvOk 
	If IsBlind()    
		ConOut(">> AMBM005 Não foram localizados contratos com período a vencer") 
	Else
		MsgAlert('Não foram localizados contratos com período a vencer','ATENÇÃO')
	EndIf
EndIf	

Return

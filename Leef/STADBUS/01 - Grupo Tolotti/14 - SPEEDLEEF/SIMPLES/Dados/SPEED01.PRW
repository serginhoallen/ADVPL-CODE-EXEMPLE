#include "protheus.ch"
#Include "aarray.ch"
#Include "json.ch"

#Define  CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED01.PRW                                                         ##
// Parâmetros: nModelo, [cSPEEDPort], [cSPEEDAge], [cSPEEDCont]                    ##
// ..........: > nModelo   : Tipo Transmissão (4=Transmite; 6=Transmite e Imprime) ##
// ..........: > cSPEEDPort: Portador para Transmissão                             ##
// ..........: > cSPEEDAge : Agencia para Transmissão                              ##
// ..........: > cSPEEDCont: Conta para Transmissão                                ##
// Retorno...: String com descrição do erro ou Array com situação título           ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Programa responsavel por incluir boleto no SPEEDLEEF. Chamadas      ##
//           : nos PEs FA60BDE, M460FIM, e                                         ##
//           : Tela SPEED02 (Imprimir Boleto).                                     ##
//           : > A area de trabalho SE1 precisa estar ativa                        ##
// ##################################################################################

User function SPEED01(nModelo, cSPEEDPort, cSPEEDAge, cSPEEDCont)
	Local aRet         := Nil
	Local aRetEnv      := Nil
	Local aPostPar 	   := {}
	Local aSacado	   := {}
	Local aConta	   := {}
	Local aBasicos	   := {}
	Local aDesconto	   := {}
	Local aJurus	   := {}
	Local aMulta	   := {}
	Local aProtesto	   := {}
	Local aBaixa	   := {}
	Local aMensagens   := {}
	Local aAvalista	   := {}
	Local aOutros	   := {}
	Local cFunCham     := ProcName(1)
	Local cMsgRet      := ""
	Local lEnvia       := .T.

	Private cDataVenc  := ""
	Private cCNPJ      := SM0->M0_CGC
	
	Default cSPEEDPort := SE1->E1_PORTADO
	Default cSPEEDAge  := SE1->E1_AGEDEP
	Default cSPEEDCont := SE1->E1_CONTA

	cHoraInicio := TIME()
   	
	ConOut( "[INFO][SPEEDLEEF][SPEED01][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + SPEEDMS() + "] EXECUTANDO")
	
	If !Empty(cMsgRet := cVldDados(cSPEEDPort, cSPEEDAge, cSPEEDCont))
		ConOut( "[INFO][SPEEDLEEF][SPEED01][" + cFunCham + "] - " + cMsgRet)
		Return cMsgRet
	EndIf
	aRetEnv := U_SPEEDJA(cSeekSE1())
	If ValType(aRetEnv) == "A" // ## Verifica se Título já foi enviado
	    Alert("Titulo Já enviado ao Speed Leef !")
		cArquivo := YA1->YA1_URLBOL
		nRet := ShellExecute("open", cArquivo, "", "", 1)
		lEnvia := .F.
		/*
		aRet := U_SPEEDENV({aRetEnv[2]}, 52, aRetEnv[1])   // Função no SPEEDFUN.PRW e la chamado ITSGET que esta no ITSGET.PRW
		If ValType(aRet) <> "A" // ## Pesquisa situação título
			lEnvia := .F.
		ElseIf Empty(aRet[1][3]) // ## Título não encontrado
		
			U_SPEEDDEL(aRetEnv[1])
		ElseIf !(AllTrim(aRet[1][3]) $ "S9|S5|S10") // ## REMESSA/REGISTRADO
		    Alert( "Lina 70 vai entrar no SPEEDUPF com ->" +aRetEnv[1] )
			U_SPEEDUPF(aRetEnv[1], .T.)
			lEnvia := .F.
		EndIf
		*/
	EndIf
	
	If lEnvia
		cDataVenc := DTOC(SE1->E1_VENCREA)

		If ValType(aSacado   := aDatoSacad()) == "C"; Return "Dados do Sacador         " + CRLF + aSacado   ; EndIf // --- Dados Sacador
		If ValType(aConta    := aDadoConta()) == "C"; Return "Dados da Conta           " + CRLF + aConta    ; EndIf // --- Dados Banco cedente
		If ValType(aBasicos  := aDadoBasic()) == "C"; Return "Dados Basicos            " + CRLF + aBasicos  ; EndIf // --- Dados Boleto
		If ValType(aDesconto := aDadosDesc()) == "C"; Return "Dados de Desconto        " + CRLF + aDesconto ; EndIf // --- Descontos
		If ValType(aJurus    := aDadoJuros()) == "C"; Return "Dados de Juro            " + CRLF + aJurus    ; EndIf // --- Juros
		If ValType(aMulta    := aDadosMult()) == "C"; Return "Dados de Multa           " + CRLF + aMulta    ; EndIf // --- Multa
		If ValType(aProtesto := aDadoProte()) == "C"; Return "Dados de Protesto        " + CRLF + aProtesto ; EndIf // --- Protesto
		If ValType(aBaixa    := aDadoBaixa()) == "C"; Return "Dados de Baixa Automatica" + CRLF + aBaixa    ; EndIf // --- Baixa Automatica Boleto
		If ValType(aMensagens:= aDadosMsg() ) == "C"; Return "Dados de Mensagens       " + CRLF + aMensagens; EndIf // --- Campos de Mensagens
		If ValType(aAvalista := aDadosAval()) == "C"; Return "Dados do Sacador/Avalista" + CRLF + Avalista  ; EndIf // --- Campos para Sacador/Avalista
		If ValType(aOutros   := aDadoOutro()) == "C"; Return "Dados de Outros Campos   " + CRLF + aOutros   ; EndIf // --- Outros Campos
		aadd(aPostPar, {aSacado,aConta,aBasicos,aDesconto,aJurus,aMulta,aProtesto,aBaixa,aMensagens,aAvalista,aOutros})
		If ValType(aRet := U_ITSPost(aPostPar, nModelo, cCNPJ)) != "A" .Or. Len(aRet) <= 0
			U_SPEEDDEL(aBasicos[9])
			Return { {cSeekSE1(), "Array Speed Leef Nulo!",'S4', .F., .F.} }
		EndIf
		If AllTrim(aRet[1][1]) == "ERRO:"
			U_SPEEDDEL(aBasicos[9])
			Return { {cSeekSE1(), aRet[1][2] ,'S4', .F., .F.} }
		EndIf

		If AT("ERRO:", aRet[1][2]) > 0
			U_SPEEDDEL(aBasicos[9])
			Return { {cSeekSE1(), aRet[1][2], 'S4', .F., .F.} }
		EndIf
		U_SPEEDUPF(aBasicos[9], .T.) // Grava ID Speed e Situação na tabela SE1
	EndIf
	ConOut( "[INFO][SPEEDLEEF][SPEED01][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + SPEEDMS() + "] - Tempo: " + ElapTime( cHoraInicio, TIME() ) )
Return aRet

// Valida Dados para a transmissão do Boleto. Retorna String com a mensagem do problema
Static Function cVldDados(cSPEEDPort, cSPEEDAge, cSPEEDCont)
	Local cRet := ""

	If !Empty(SE1->E1_IDSPEED)
		Return "Título: " + AllTrim(SE1->E1_NUM) + " já possuí código Speed Leef"
	EndIf

	dbSelectArea("SA1")
	dbSetOrder(1)

	If !dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
		Return "Cliente: " + AllTrim(SE1->E1_CLIENTE) + " " +AllTrim(SE1->E1_LOJA) + " não encontrado"
	EndIf

	If Empty(SA1->A1_CGC)
		cRet := "Cliente: " + AllTrim(SE1->E1_CLIENTE) + " " +AllTrim(SE1->E1_LOJA) + " sem " 
		cRet += iIf (SA1->A1_PESSOA == "J", "CNPJ", "CPF") + " cadastrado."
		
		Return cRet
	EndIf

	dbSelectArea("SA6")
	dbSetOrder(1)
	
	If !dbSeek(xFilial("SA6")+cSPEEDPort+cSPEEDAge+cSPEEDCont)
		Return "Cadastro Bancario não encontrado. " + cSPEEDPort+cSPEEDAge+cSPEEDCont
	EndIf

	dbSelectArea("SEE")
	dbSetOrder(1)

	If !DbSeek(xFilial("SEE")+cSPEEDPort+cSPEEDAge+cSPEEDCont)
		Return "Parametros Bancarios não encontrados. " + cSPEEDPort+cSPEEDAge+cSPEEDCont
	EndIf

Return cRet

//Retorna array dos campos referentes ao Sacado (responsável pelo pagamento do boleto)
Static Function aDatoSacad()
	Local aRetorno := {}
	aadd(aRetorno,	SA1->A1_CGC					) //SacadoCPFCNPJ           	1
	aadd(aRetorno,	AllTrim(SA1->A1_NOME)		) //SacadoNome					2
	aadd(aRetorno,	iif(len(AllTrim(SA1->A1_ENDCOB))>0,AllTrim(SA1->A1_ENDCOB),AllTrim(SA1->A1_END))		) //SacadoEnderecoLogradouro	3
	aadd(aRetorno,	''							) //SacadoEnderecoNumero		4
	aadd(aRetorno,	iif(len(AllTrim(SA1->A1_BAIRROC))>0,AllTrim(SA1->A1_BAIRROC),AllTrim(SA1->A1_BAIRRO))	) //SacadoEnderecoBairro		5
	aadd(aRetorno,	iif(len(alltrim(SA1->A1_CEPC))>0,SA1->A1_CEPC,SA1->A1_CEP)			) //SacadoEnderecoCep			6
	aadd(aRetorno,	iif(len(AllTrim(SA1->A1_MUNC))>0,AllTrim(SA1->A1_MUNC),AllTrim(SA1->A1_MUN)) 		) //SacadoEnderecoCidade		7
	aadd(aRetorno,	''							) //SacadoEnderecoComplemento	8
	aadd(aRetorno,	''							) //SacadoEnderecoPais			9
	aadd(aRetorno,	iif(len(AllTrim(SA1->A1_ESTC))>0,SA1->A1_ESTC,SA1->A1_EST)  				) //SacadoEnderecoUf			10
	aadd(aRetorno,	iif(len(AllTrim(SA1->A1_EMAIL))>10 .and. '@'$AllTrim(SA1->A1_EMAIL),AllTrim(SA1->A1_EMAIL),'')   	) //SacadoEmail
	aadd(aRetorno,	AllTrim(SA1->A1_TEL)        ) //SacadoTelefone
	aadd(aRetorno,	''							) //SacadoCelular
Return aRetorno

// Retorna array com campos para referenciar a conta/convênio do Cedente (responsável pela emissão do boleto)
Static Function aDadoConta()
	Local aRetorno := {}
	
	aadd(aRetorno,	AllTrim(SA6->A6_COD)	) //CedenteContaCodigoBanco
	aadd(aRetorno,	AllTrim(SA6->A6_NUMCON)	) //CedenteContaNumero
	aadd(aRetorno,	AllTrim(SA6->A6_DVCTA)	) //CedenteContaNumeroDV
	aadd(aRetorno,	AllTrim(SA6->A6_CODCED)	) //CedenteConvenioNumero
	
Return aRetorno

// Retorna array com campos básicos de Inclusão do boleto
Static Function aDadoBasic()
	Local aRetorno   := {}
	Local nProximoNN := 0
	Local nIndDoc    := 0
	
	nProximoNN := AllTrim(STR(VAL(SEE->EE_FAXATU) + 1))
	
	If !RecLock("SEE",.F.)
		Return "Não foi possível atualizar o nosso número na tabela parametros bancários"
	EndIf
	
	SEE->EE_FAXATU := nProximoNN
	MsUnLock()
	
	If (nIndDoc := U_SPEEDREG(nProximoNN)) <= 0
		Return "Não foi possível gravar dados na tabela Speed Leef"
	EndIf

	aadd(aRetorno,	nProximoNN                                              ) //TituloNossoNumero
	aadd(aRetorno,	SE1->E1_VALOR                                           ) //TituloValor
	aadd(aRetorno,	alltrim(SE1->E1_NUM)) //TituloNumeroDocumento  +"/"+alltrim(SE1->E1_PARCELA)
	aadd(aRetorno,	transform(DTOS(SE1->E1_EMISSAO),'@R 9999-99-99')) //TituloDataEmissao
	aadd(aRetorno,	transform(DTOS(SE1->E1_VENCREA),'@R 9999-99-99')) //TituloDataVencimento
	aadd(aRetorno,	'N'					  ) //TituloAceite
	aadd(aRetorno,	'01'				  ) //TituloDocEspecie (36 - NF)
	aadd(aRetorno,	''                    ) //TituloLocalPagamento
	aadd(aRetorno,	strzero(nIndDoc,10)   ) // 

Return aRetorno

// Retorna array com campos de Desconto
Static Function aDadosDesc()
	Local aRetorno := {'','','','','',''}

	If !Empty(SE1->E1_DECRESC)
		aadd(aRetorno,	'1'						      ) //TituloCodDesconto
		aadd(aRetorno,	transform(DTOS(SE1->E1_VENCREA),'@R 9999-99-99')				      ) //TituloDataDesconto
		aadd(aRetorno,	SE1->E1_DECRESC ) //TituloValorDescontoTaxa
		aadd(aRetorno,	''							  ) //TituloCodDesconto2
		aadd(aRetorno,	''                            ) //TituloDataDesconto2
		aadd(aRetorno,	''                            ) //TituloValorDescontoTaxa2
	EndIf
Return aRetorno

// Retorna array com campos de Juros
Static Function aDadoJuros()
	Local aRetorno := {'','',''}

	If !Empty(SE1->E1_PORCJUR)
		aadd(aRetorno, '1'						     ) //TituloCodigoJuros
		aadd(aRetorno, AllTrim(STR(SE1->E1_PORCJUR)) ) //TituloDataJuros
		aadd(aRetorno, DTOC(DaySum(CTOD(cDataVenc),1))) //TituloValorJuros
	EndIf
Return aRetorno

// Retorna array com campos de Multa
Static Function aDadosMult()
	Local aRetorno := {'','',''}

	If !Empty(SE1->E1_ACRESC)
		aadd(aRetorno,  '1'				) //TituloCodigoMulta
		aadd(aRetorno,  ''				) //TituloDataMulta
		aadd(aRetorno, SE1->E1_ACRESC	) //TituloValorMultaTaxa
	EndIf
Return aRetorno

// Retorna array com campos de Protesto Automático
Static Function aDadoProte()
	Local aRetorno := {}
	
	aadd(aRetorno,	  '') //TituloCodProtesto
	aadd(aRetorno,	  '') //TituloPrazoProtesto
Return aRetorno

// Retorna array com campos de Baixa Automática
Static Function aDadoBaixa()
	Local aRetorno := {}

	aadd(aRetorno,	 '' ) // TituloCodBaixaDevolucao
	aadd(aRetorno,	 '' ) // TituloPrazoBaixa

Return aRetorno

// Retorna array com campos de Mensagens para a impressão do boleto
Static Function aDadosMsg()
	Local aRetorno := {}

	aadd(aRetorno, Iif(Empty(SEE->EE_FORMEN1), '', Eval(&(SEE->EE_FORMEN1)) ) )
	aadd(aRetorno, Iif(Empty(SEE->EE_FORMEN2), '', Eval(&(SEE->EE_FORMEN2)) ) )
	aadd(aRetorno, Iif(Empty(SEE->EE_FOREXT1), '', Eval(&(SEE->EE_FOREXT1)) ) )
	aadd(aRetorno, Iif(Empty(SEE->EE_FOREXT2), '', Eval(&(SEE->EE_FOREXT2)) ) )
	aadd(aRetorno,	''	)
	aadd(aRetorno,	''	)
	aadd(aRetorno,	''	)
	aadd(aRetorno,	''	)
	aadd(aRetorno,	''	)

Return aRetorno

// Retorna array com campos para Sacador/Avalista
Static Function aDadosAval()
	Local aRetorno := {}

	aadd(aRetorno,	''			) //TituloSacadorAvalista
	aadd(aRetorno,	''	        ) //TituloSacadorAvalistaEndereco
	aadd(aRetorno,	''			) //TituloSacadorAvalistaCidade
	aadd(aRetorno,	''			) //TituloSacadorAvalistaCEP
	aadd(aRetorno,	'' 			) //TituloSacadorAvalistaUF
	aadd(aRetorno,	''			) //TituloInscricaoSacadorAvalista

Return aRetorno

// Retorna array com campos referentes a outras informações
Static Function aDadoOutro()
	Local aRetorno := {}

	aadd(aRetorno,		''		) //TituloEmissaoBoleto (A - Impressão pelo banco / B - Impressão pelo beneficiário)
	aadd(aRetorno,		''		) //TituloCategoria (1 - Sem registro / 2 - Com registro / 3 - Impressão pelo banco)
	aadd(aRetorno,		''		) //TituloPostagemBoleto (1 - Banco Emite / 2 - Cliente Emite / 
								    //3 - Banco Pré-emite e Cliente Complementa  / 4 - Banco Reemite / 5 - Banco Não Reemite / 
									//7 - Banco Emitente - Aberta / 8 - Banco Emitente - Auto-envelopável )
	aadd(aRetorno,		''		) //TituloCodEmissaoBloqueto ('1' = Banco Distribui / '2' = Cliente Distribui
								    //'3' = Banco envia e-mail / '4' = Banco envia SMS)
	aadd(aRetorno,		''		) //TituloCodDistribuicaoBloqueto
	aadd(aRetorno,		''		) //TituloOutrosAcrescimos
	aadd(aRetorno,		''		) //TituloInformacoesAdicionais
	aadd(aRetorno,		''		) //TituloInstrucoes
	aadd(aRetorno,		''		) //TituloParcela
	aadd(aRetorno,		''		) //TituloVariacaoCarteira
	aadd(aRetorno,		''		) //TituloCodigoReferencia
	aadd(aRetorno,		''		) //TituloTipoCobranca
Return aRetorno

Static Function SPEEDMS() 
	Local nHH, nMM , nSS, nMS := seconds()

	nHH := int(nMS/3600) 
	nMS -= (nHH*3600) 
	nMM := int(nMS/60) 
	nMS -= (nMM*60) 
	nSS := int(nMS) 
	nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)

Static Function cSeekSE1()
Return SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO

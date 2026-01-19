#INCLUDE "Protheus.Ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "colors.ch"
#INCLUDE "Totvs.ch"
#INCLUDE "Tbiconn.ch"
#INCLUDE "Topconn.ch"
#INCLUDE "TbiCode.ch"
#Include 'RwMake.ch'
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH" 


/*/{Protheus.doc} BOLSOL
Impressao de boletos bancarios com codigo de barras.
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function BOLSOL()

	Local   lPrimVez   := .T.
	Local 	aDadosEmp  := {}
	Local   nFaixaAtu	:= 0
	Local	nB			:= 0
	Local	nA			:= 0
	Local	nC			:= 0
	Private oPrint
	Private lGravaNn   := .F.
	Private lPrint     := .F.
	Private cPerg      := "BOLSOL"+SPACE(4)
	Private nPagNum    := 0
	Private nTaxaDia   := 0
	Private nTaxaMul   := 0
	Private nVlAtraso  := 0
	Private xBanco     := ""
	Private xNumBanco  := ""
	Private xNomeBanco := ""
	Private xAgencia   := ""
	Private xConta     := ""
	Private xDvConta   := ""
	Private xCartCob   := ""
	Private xCodCedente:= ""
	Private yNumBanco  := ""
	Private yAgencia   := ""
	Private yConta     := ""
	Private xNossoNum  := ""
	Private yNossoNum  := ""
	Private _cNossoNum := ""
	Private xDvNossoNum:= ""
	Private xMsg1      := ""
	Private xMsg2      := ""
	Private cCartNnDvDv:= ""
	Private cCodCli    := ""
	Private xEmailTo   := ""
	Private cTabParc   := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	Private cDMDS	   := ""
	Private aTamSX3	   := {}
	Private _cMensPro  := ""
	Private cAgConta   := ""
	
	If cEmpAnt == "01"
		// Sofisa Sullab
		cAgConta := "1248095521"
	Else
		// Sofisa Diex
		cAgConta := "1248095539"
	EndIf

	aTamSX3 := TamSX3("A6_COD")
	nB := aTamSX3[1]
	aTamSX3 := TamSX3("A6_AGENCIA")
	nA := aTamSX3[1]
	amSX3 := TamSX3("A6_NUMCON")
	nC := aTamSX3[1]

	ValidPerg()

	If !Pergunte(cPerg,.T.)
		Return
	EndIf

	SM0->(DbSeek(cEmpAnt+cFilAnt))
	aDadosEmp  := {	SM0->M0_NOMECOM,;							//[1]Nome da empresa.
	SM0->M0_ENDCOB,; 											//[2]Endereco cobranca.
	AllTrim(SM0->M0_BAIRCOB) + ", " + ;                     	//[3]Bairro cobranca.
	AllTrim(SM0->M0_CIDCOB)  + ", " + ;                     	//[4]Cidade cobranca.
	SM0->M0_ESTCOB,; 								        	//[5]UF cobranca.
	"CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),; 		//[6]CEP.
	"PABX/FAX: " + SM0->M0_TEL,; 								//[7]Telefones.
	Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),; 			//[8]CNPJ.
	"I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999"),;	//[9]Insc. estadual.
	SM0->M0_ENDENT,; 											//[10]Endereco.
	SM0->M0_CIDENT,; 											//[11]Cidade.
	SM0->M0_ESTENT}  											//[12]Estado.


	cQuery := " SELECT E1_FILIAL, E1_TIPO, E1_SALDO, E1_ACRESC, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_PARCELA, E1_EMISSAO, E1_VENCREA, " + chr(13)
	cQuery += " E1_NUMBCO, E1_PORTADO, E1_IRRF, E1_ISS, E1_INSS, E1_PIS, E1_COFINS, E1_CSLL, E1_PORCJUR , E1_NUMBOR" + chr(13)
	cQuery += " FROM " + RetSqlName("SE1") + " SE1 " + chr(13)
	cQuery += " INNER JOIN " + RetSqlName("SED") + " SED ON SED.ED_FILIAL = '" + xFilial("SED") + "' AND SED.D_E_L_E_T_ = '' AND SED.ED_CODIGO = SE1.E1_NATUREZ AND SED.ED_XBOL = 'S' " + chr(13)
	cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' " + chr(13)
	//cQuery += " WHERE E1_FILIAL BETWEEN '" + MV_PAR14 + "' AND  '" + MV_PAR14 + "' " + chr(13)
	cQuery += " AND E1_PREFIXO BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR07 +"' " + chr(13)
	cQuery += " AND E1_NUM BETWEEN '"+ MV_PAR04 +"' AND '"+ MV_PAR08  +"' " + chr(13)
	cQuery += " AND E1_PARCELA BETWEEN '"+ MV_PAR05 +"' AND '"+ MV_PAR09 +"' " + chr(13)
	cQuery += " AND E1_TIPO BETWEEN '" + MV_PAR06 +"' AND '"+ MV_PAR10 +"' " + chr(13)
	cQuery += " AND E1_CLIENTE + E1_LOJA BETWEEN '" + MV_PAR14 + MV_PAR16 +"' AND '"+ MV_PAR15 + MV_PAR17 +"' " + chr(13)
	cQuery += " AND E1_VENCREA BETWEEN '"+ DtoS(MV_PAR01) +"' AND '"+ DtoS(MV_PAR02) +"' " + chr(13)
	cQuery += " AND   SE1.D_E_L_E_T_ = ' '  "
	cQuery += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)

	TCSetField("T_SE1","E1_EMISSAO","D",08,00)
	TCSetField("T_SE1","E1_VENCREA","D",08,00)
	TCSetField("T_SE1","E1_IRRF"   ,"N",14,02)
	TCSetField("T_SE1","E1_ISS"    ,"N",14,02)
	TCSetField("T_SE1","E1_INSS"   ,"N",14,02)
	TCSetField("T_SE1","E1_PIS"    ,"N",14,02)
	TCSetField("T_SE1","E1_COFINS" ,"N",14,02)
	TCSetField("T_SE1","E1_CSLL"   ,"N",14,02)
	TCSetField("T_SE1","E1_SALDO"  ,"N",14,02)
	TCSetField("T_SE1","E1_ACRESC" ,"N",14,02)

	DbSelectArea("T_SE1")
	DbGoTop()

	Do While !EOF()

		DbSelectArea("SA1")
		DbSetOrder(1)
		If !DbSeek(xFilial("SA1")+T_SE1->E1_CLIENTE+T_SE1->E1_LOJA)
			DbSelectArea("T_SE1")
			T_SE1->( dbSkip() )
			Loop
		EndIf

		//Chamado #4482 - Nao permitir que seja impresso boleto caso a condicao de pagamento seja "pagamento antecipado".
		//Posiciona o SF2 (Cabecalho da NF) para ver se a condicao de pagamento e 'pagamento antecipado'.
		ChkFile('SF2') // Abertura da tabela.
		ChkFile('SE4') // Abertura da tabela.
		cCond := ""
		cCond := Posicione( "SF2", 2, xFilial("SF2") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA + T_SE1->E1_NUM + T_SE1->E1_PREFIXO, "F2_COND" )
		//cCond := Posicione( "SF2", 2, T_SE1->E1_FILIAL + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA + T_SE1->E1_NUM + T_SE1->E1_PREFIXO, "F2_COND" )
		cCond := Posicione( "SE4", 1, xFilial("SE4") + cCond, "E4_CTRADT" )

		If cCond == "1" //Se for pagamento antecipado, nao imprime o boleto.
			Aviso("Atencao", "O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" nao sera impresso, pois a condicao de pagamento e 'Pagamento Antecipado'!", {"OK"}, 3 )
			T_SE1->( dbSkip() )
			Loop
		EndIf

		aDatSacado := {}
		cCodCli    := AllTrim(SA1->A1_COD) + AllTrim(SA1->A1_LOJA)

		If !Empty(SA1->A1_ENDCOB)
			aDatSacado := {AllTrim(SA1->A1_NOME),;							// [1]Razao social.
			AllTrim(SA1->A1_COD) + "-" + SA1->A1_LOJA,;						// [2]Codigo.
			AllTrim(SA1->A1_ENDCOB) + " - " + AllTrim(SA1->A1_BAIRROC),;	// [3]Endereco.
			AllTrim(SA1->A1_MUNC),;											// [4]Cidade.
			SA1->A1_ESTC,;													// [5]Estado.
			SA1->A1_CEPC,;													// [6]CEP.
			SA1->A1_CGC}													// [7]CGC.
		Else
			aDatSacado := {AllTrim(SA1->A1_NOME),;							// [1]Razao social.
			AllTrim(SA1->A1_COD ) + "-" + SA1->A1_LOJA,;					// [2]Codigo.
			AllTrim(SA1->A1_END ) + " - " + AllTrim(SA1->A1_BAIRRO),;		// [3]Endereco.
			AllTrim(SA1->A1_MUN ),;											// [4]Cidade.
			SA1->A1_EST,;													// [5]Estado.
			SA1->A1_CEP,;													// [6]CEP.
			SA1->A1_CGC}													// [7]CGC.
		EndIf

		If !Empty(MV_PAR11) .And. !Empty(MV_PAR12) .And. !Empty(MV_PAR13)

			xBanco     := MV_PAR11

			DbSelectArea("SA6")
			DbSetOrder(1)

			If DbSeek( xFilial("SA6") + xBanco + MV_PAR12 + MV_PAR13  )

				If xBanco = "237"
					xNomeBanco  := SA6->A6_NOME
					xNumBanco   := "2372"
					xCartCob    := "09"
					xAgencia    := SA6->A6_AGENCIA
					xDVAgencia  := ""
					xConta      := SA6->A6_NUMCON
					xDVConta    := SA6->A6_DVCTA
					xCodCedente := StrZero(Val(SA6->A6_NUMCON),7)
					nTaxaDia    := 0.1
				ElseIf (xBanco == "341" .Or. xBanco == "637")
					xNomeBanco  := "BANCO ITAU"//SA6->A6_NOME 
					xNumBanco   := "3417"        
					xAgencia    := SA6->A6_AGENCIA
					xDVAgencia  := ""
					xCodCedente := ""
					xConta      := SA6->A6_NUMCON
					xDVConta    := SA6->A6_DVCTA
					xCartCob    := Posicione( "SEE",1, xFilial("SEE") + xBanco + xAgencia + xConta, "EE_CODCART" ) //"109"
				Else
					MsgAlert("Banco "+ xBanco +" nao configurado para impressao de boleto!")
					DbSelectArea("T_SE1")
					T_SE1->(DBSKIP())
					Loop
				EndIf
			Else
				MsgAlert("Banco "+ xBanco +" nao cadastrado!")
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop
			Endif

		Else

			Alert("Informe o Banco/Agencia/Conta de cobranca!")
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return()

		EndIf

		xEmailTo   := SA1->A1_EMAIL
		yNumBanco  := SA6->A6_COD
		yAgencia   := SA6->A6_AGENCIA
		yConta     := SA6->A6_NUMCON

		If xBanco == "237"
			xMsg1		:= "PAGAVEL PREFERENCIALMENTE NA REDE BRADESCO, "
			xMsg2		:= "OU BRADESCO EXPRESSO."
		ElseIf xBanco == "341"
			xMsg1		:= "ATE  O VENCIMENTO PAGUE PREFERENCIALMENTE NO ITAÚ"
			xMsg2		:= "APOS O VENCIMENTO PAGUE SOMENTE NO ITAÚ"
		Else
			xMsg1		:= "PAGAVEL EM QUALQUER BANCO ATE O VENCIMENTO"
			xMsg2		:= "APOS O VENCIMENTO, SOMENTE NO " + xNomeBanco + ""
		EndIf

		xMensg1    := ""
		xMensg2    := ""

		DbSelectArea("SEE")
		DbSetOrder(1)
		//If !DbSeek( T_SE1->E1_FILIAL + yNumBanco + yAgencia + yConta ) 
		If !DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )
			Alert("Conta cobranca sem parametros!")
			Set Century Off
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return
		EndIf
		nFaixaAtu	:= AllTrim( SEE->EE_FAXATU )

		aDadosBanco  := {   xNumBanco,;	// [1]Numero do banco.
		xNomeBanco,;					// [2]Nome do banco.
		xAgencia,;						// [3]Agencia.
		xConta,;						// [4]Conta corrente.
		xDvConta,;						// [5]Digito da conta corrente.
		xCartCob,;						// [6]Codigo da carteira.
		xCodCedente }					// [7]Codigo do cedente.

		// Verifica se e reimpressao carrega o mesmo conteudo para o Nosso Numero.
		lGravaNn := .T.

		DbSelectArea("T_SE1")

		If Empty( T_SE1->E1_NUMBCO )

			xNossoNum := nFaixaAtu
			yNossoNum := _cNossoNum := xNossoNum

		Else

			If Empty( T_SE1->E1_PORTADO ) .Or. T_SE1->E1_PORTADO == xBanco

				If MsgYesNo("O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" ja foi impresso. Deseja reimprimi-lo?")

					If xBanco == "237"

						xNossoNum := Left(T_SE1->E1_NUMBCO, 11 )

					ElseIf xBanco == "341"

						xNossoNum := substr(T_SE1->E1_NUMBCO, 4,8)

					ElseIf xBanco == "637"

						xNossoNum := substr(T_SE1->E1_NUMBCO, 1,8)

					EndIf

					yNossoNum := _cNossoNum := xNossoNum
					lGravaNn := .F.

				Else

					DbSelectArea("T_SE1")
					T_SE1->(DBSKIP())
					Loop

				EndIf

			Else

				Alert("Titulo ja possui cobranca em outro portador ("+ T_SE1->E1_PORTADO +")!")
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop

			EndIf

		EndIf

		If lPrimVez
			lPrimVez := .F.
			/*
			If ( "FINA740" $ FunName() .or. "FINA040" $ FunName() )
				oPrint:= FWMSPrinter():New(T_SE1->E1_PREFIXO+T_SE1->E1_NUM , IMP_PDF, .F., GetTempPath() , .T.)
				//oPrint:=TMSPrinter():New( "Boleto Bancario" )
			ElseIf ( "DANFEII" $ FunName() )
				oPrint:= FWMSPrinter():New(T_SE1->E1_PREFIXO+T_SE1->E1_NUM , IMP_PDF, .F., GetTempPath() , .T.)
			EndIf
			*/
			oPrint:= FWMSPrinter():New(T_SE1->E1_PREFIXO+T_SE1->E1_NUM , IMP_PDF, .F., GetTempPath() , .T.)
			oPrint:SetPortrait()
			
		EndIf

		DbSelectArea("T_SE1")
		cDMDS := "DM"

		_nVlrAbat := SomaAbat(T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,"R",1,,T_SE1->E1_CLIENTE,T_SE1->E1_LOJA)

		//								Codigo Banco         Agencia	C.Corrente     Digito C/C    Carteira      Nosso Numero   Valor com abatimento e acrescimo
		CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum, T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC )


		///////////////////////////////// 
		////cobranca PMI - ITAU
		If (cEmpAnt == "01" .and. Empty(T_SE1->E1_NUMBOR) .and. SEE->EE_CODIGO + Alltrim(SEE->EE_AGENCIA) + Alltrim(SEE->EE_CONTA) == "341" + "0392" + "12280" )
			dbSelectArea("ZE8")
			If ( SEE->EE_CODIGO + SEE->EE_AGENCIA + SEE->EE_CONTA == ZE8->ZE8_BANCO + ZE8->ZE8_AGENC + ZE8->ZE8_NUMCON )   //.and. Empty(T_SE1->E1_NUMBCO) 
				//chama funcionalidade PMI ITAU
				_aAssina := {}
				_aAssina := u_xWSTIT(T_SE1->E1_CLIENTE,T_SE1->E1_LOJA,T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,T_SE1->E1_TIPO,_cNossoNum,CB_RN_NN[1],(T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC))
				If ( _aAssina[1] == .F. )
					//MsgAlert("Não transmitido título: " + T_SE1->E1_PREFIXO + "-" + T_SE1->E1_NUM + "-" +  T_SE1->E1_PARCELA + "-" + T_SE1->E1_TIPO, "# PMI - ITAU" )
					If (_aAssina[4] <> 0)
						If(MsgYesNo("Falha na transmissão: " + T_SE1->E1_PREFIXO + "-" + T_SE1->E1_NUM + "-" +  T_SE1->E1_PARCELA + "-" + T_SE1->E1_TIPO + ". Deseja consultar o Log?","Falha na transmissão no boleto"))
							cCadastro := "ZE9 - Logs transmissões PMI - ITAU"
							AXVISUAL("ZE9",_aAssina[4] ,2)
						EndIf
					Else
						MsgAlert("Falha na transmissão PMI - ITAU: " + T_SE1->E1_PREFIXO + "-" + T_SE1->E1_NUM + "-" +  T_SE1->E1_PARCELA + "-" + T_SE1->E1_TIPO + ".","Falha na transmissão no boleto")
					EndIf
					DbSelectArea("T_SE1")
					T_SE1->(DBSKIP())
					loop
				EndIf
			EndIf
		EndIf
		//////////////////////////

		aDadosTit    := {	" " + AllTrim(T_SE1->E1_NUM) + " " + AllTrim(T_SE1->E1_PARCELA),;	// [1] Numero do titulo.
		T_SE1->E1_EMISSAO,;																		// [2] Data da emissao do titulo.
		Date(),;																				// [3] Data da emissao do boleto.
		T_SE1->E1_VENCREA,;																		// [4] Data do vencimento.
		T_SE1->E1_SALDO,;																		// [5] Valor do titulo.
		CB_RN_NN[3],;																			// [6] Nosso numero (Ver formula para calculo).
		T_SE1->E1_PREFIXO,;																		// [7] Prefixo da NF.
		T_SE1->E1_TIPO,;																		// [8] Tipo do titulo.
		T_SE1->E1_IRRF,;																		// [9] IRRF.
		T_SE1->E1_ISS,;																			// [10] ISS.
		T_SE1->E1_INSS,;																		// [11] INSS.
		T_SE1->E1_PIS,;																			// [12] PIS.
		T_SE1->E1_COFINS,;																		// [13] COFINS.
		T_SE1->E1_CSLL,;																		// [14] CSLL.
		_nVlrAbat,;																				// [15] Abatimentos.
		T_SE1->E1_ACRESC}																		// [16] Acrescimos.


		/*aBolText  := {;
		" MULTA 10,0% + JUROS 1,0% AO MES APOS O VENCIMENTO. ",;	//[1]
		xMensg1,;													//[2]
		xMensg2,;													//[3]
		"",;														//[4]
		"",;														//[5]
		"" }														//[4]*/

		//mensagens boleto
		_cProtesto := Posicione("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA,"A1_PROTESTO")
		If _cProtesto == "1" 
			_cMensPro := "O BOLETO SERÁ PROTESTADO EM 7 DIAS APÓS O VENCIMENTO."
		Else
			_cMensPro := ""
		EndIf
		aBolText  := {;
		Alltrim(SEE->EE_FORMEN1),;									//[1]
		Alltrim(_cMensPro),; 										//[2]
		Alltrim(SEE->EE_FORMEN2),;									//[3]
		Alltrim(SEE->EE_FOREXT1),;									//[4]
		"",;														//[5]
		"" }														//[4]

		If lGravaNn
			DbSelectArea("SE1")
			DbSetOrder(1)

			//If DbSeek( T_SE1->E1_FILIAL + T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA + T_SE1->E1_TIPO ) 
			If DbSeek( xFilial("SE1") + T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA + T_SE1->E1_TIPO )
				RecLock("SE1",.F.)

				If xBanco $ "341/237/637"
					SE1->E1_PORTADO := xBanco

					If xBanco == "341"
						SE1->E1_NUMBCO := xCartCob + xNossoNum + xDvNossoNum
					Else
						SE1->E1_NUMBCO  := xNossoNum + xDvNossoNum
					EndIf

					MsUnLock()

					DbSelectArea("SEE")
					DbSetOrder(1)

					If xBanco == "237"

						DbSelectArea("SEE")
						DbSetOrder(1)
						DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta ) 

						RecLock( "SEE", .F. )
						yNossoNum := SOMA1( yNossoNum )
						SEE->EE_FAXATU := yNossoNum

						MsUnLock()

					Else

						//If ( DbSeek( T_SE1->E1_FILIAL + yNumBanco + yAgencia + yConta )) // + "000") ) //
						If ( DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )) // + "000") )

							RecLock("SEE",.F.)
							yNossoNum := Soma1( yNossoNum )
							SEE->EE_FAXATU := yNossoNum


							MsUnLock()

						EndIf

					EndIf

				EndIf

			EndIf

		EndIf


		//If ( "FINA740" $ FunName() .or. "FINA040" $ FunName() )
			Impress2( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )
		//Else
			//Impress2( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )
		//EndIf
		
		DbSelectArea("T_SE1")
		lPrint := .T.
		T_SE1->(DBSKIP())

	EndDo

	DbSelectArea("T_SE1")
	DbCloseArea()

	If lPrint

		oPrint:Setup()
		//File2Printer( oPrint:cFilePrint , "PDF" )
		oPrint:Preview()

	EndIf


Return()


/*/{Protheus.doc} Impress
Impressao do boleto grafico com codigo de barras.
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param oPrint, objeto, (Descricao do parametro)
@param aDadosEmp, array, (Descricao do parametro)
@param aDadosTit, array, (Descricao do parametro)
@param aDadosBanco, array, (Descricao do parametro)
@param aDatSacado, array, (Descricao do parametro)
@param aBolText, array, (Descricao do parametro)
@param CB_RN_NN, ${param_type}, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Impress( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )

	Local oFont6  := TFont():New("Arial"      ,9,6 ,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont6b := TFont():New("Arial"      ,9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont8a := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont8c := TFont():New("Courier New",9,8 ,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont18c:= TFont():New("Courier New",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont10 := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont10N:= TFont():New("Arial"      ,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont16 := TFont():New("Arial"      ,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont16n:= TFont():New("Arial"      ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont24 := TFont():New("Arial"      ,9,24,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFontW  := TFont():New("Wingdings"  ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	Local i       := 0
	Local nInd    := 0

	nPagNum++

	oPrint:StartPage()

	nInd   := 0
	nLinha := 130
	nCol   := 45

	For nInd := 1 To 2

		oPrint:Line (nLinha + 0000,0100,nLinha + 0000,2300)
		oPrint:Line (nLinha + 0000,0550,nLinha - 0070,0550)
		oPrint:Line (nLinha + 0000,0800,nLinha - 0070,0800)

		If xBanco = "341" .Or. xBanco = "637"
			oPrint:SayBitmap(nLinha - 0085,0120,"341.bmp",310,80)	// Logotipo do banco.
		ElseIf xBanco = "237"
			oPrint:SayBitmap(nLinha - 0085,0100,"237.bmp",380,83)	// Logotipo do banco.
		Else
			oPrint:Say  (nLinha - 0066,0100,aDadosBanco[2],oFont16)	// [2] Nome do banco.
		EndIf

		oPrint:Say  (nLinha - 0088,0567,Left( aDadosBanco[1], 3 ) +"-"+ Right( aDadosBanco[1], 1 ), oFont24)	// [1] Numero do banco.
		oPrint:Line (nLinha + 0100,0100,nLinha + 0100,2300)
		oPrint:Line (nLinha + 0200,0100,nLinha + 0200,2300)
		oPrint:Line (nLinha + 0270,0100,nLinha + 0270,2300)
		oPrint:Line (nLinha + 0340,0100,nLinha + 0340,2300)

		oPrint:Line (nLinha + 0200,0500,nLinha + 0340,0500)
		oPrint:Line (nLinha + 0270,0750,nLinha + 0340,0750)
		oPrint:Line (nLinha + 0200,1000,nLinha + 0340,1000)
		oPrint:Line (nLinha + 0200,1350,nLinha + 0270,1350)
		oPrint:Line (nLinha + 0200,1550,nLinha + 0340,1550)

		oPrint:Say  (nLinha + 0000,0100,"Local Pagamento"												,oFont8c)
		oPrint:Say  (nLinha + 0020,0400,xMsg1															,oFont8a)
		oPrint:Say  (nLinha + 0060,0400,xMsg2															,oFont8a)
		oPrint:Say  (nLinha + 0000,1910,"Vencimento"													,oFont6)
		oPrint:Say  (nLinha + 0040,2280,PadL(DTOC(aDadosTit[4]),20)									,oFont8a,50,,,1)

		If xBanco <> "237"
			oPrint:Say  (nLinha + 0100,0100,"Beneficiario"												,oFont6)
		Else
			oPrint:Say  (nLinha + 0100,0100,"Nome do Beneficiario/CNPJ/CPF/Endereco"					,oFont6)
		EndIf

		If xBanco <> "237"
			oPrint:Say  (nLinha + 0100,1355,"CNPJ"														,oFont6)
		EndIf

		oPrint:Say  (nLinha + 0100,1910,"Agencia/Codigo Beneficiario"									,oFont6)
		oPrint:Say  (nLinha + 0200,0100,"Data do Documento"												,oFont6)
		oPrint:Say  (nLinha + 0230,0100,DTOC(aDadosTit[2])												,oFont8a) // Emissao do titulo (E1_EMISSAO).
		oPrint:Say  (nLinha + 0200,0505,"Nro.Documento"													,oFont6)
		oPrint:Say  (nLinha + 0230,0605,aDadosTit[7]+aDadosTit[1]										,oFont8a) // Prefixo+Numero+Parcela.
		oPrint:Say  (nLinha + 0200,1005,"Especie Doc."													,oFont6)
		oPrint:Say  (nLinha + 0230,1050,cDMDS															,oFont8a) // Tipo do titulo.
		oPrint:Say  (nLinha + 0200,1355,"Aceite"														,oFont6)
		oPrint:Say  (nLinha + 0230,1455,"N"																,oFont8a)
		oPrint:Say  (nLinha + 0200,1555,"Data do Processamento"											,oFont6)
		oPrint:Say  (nLinha + 0230,1655,DTOC(aDadosTit[3])												,oFont8a) // Data da impressao.
		oPrint:Say  (nLinha + 0200,1910,"Nosso Numero"													,oFont6)

		If xBanco = "237"

			oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			oPrint:Say  (nLinha + 0140,1960,PadL(xAgencia+"-"+xDvAgencia+"/"+StrZero(Val(xConta),7)+"-"+xDvConta,20),oFont8a)
			oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
			oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]												,oFont8a) //CNPJ

		ElseIf xBanco = "341"

			oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			oPrint:Say  (nLinha + 0140,1980,PadL(Alltrim(xAgencia)+"/"+Alltrim(xConta)+"-"+xDvConta,20)	,oFont8a)
			oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
			oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont6b) //CNPJ
		
		ElseIf xBanco = "637"

			oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			//cAgConta := "1248095521"
			oPrint:Say  (nLinha + 0140,1980,PadL( Substr(cAgConta,1,4) + "/" + Substr(cAgConta,5,5) + "-" + Right(cAgConta,1) ,20)	,oFont8a)
			oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
			oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont6b) //CNPJ

		EndIf

		oPrint:Say  (nLinha + 0160,0100,RTRIM(aDadosEmp[8]) +SPACE(2)+ "-" +SPACE(2)+ RTRIM(aDadosEmp[9]) +SPACE(2)+ "-" +SPACE(2)+ aDadosEmp[10] ,oFont6b) // Endereco 21/03/12 - adicionado endereco para cumprimento da Lei 12039 - Rodolpho
		oPrint:Say  (nLinha + 0270,0100,"Uso do Banco"													,oFont6)
		oPrint:Say  (nLinha + 0270,0505,"Carteira"														,oFont6)
		oPrint:Say  (nLinha + 0300,0555,aDadosBanco[6]													,oFont8a)
		oPrint:Say  (nLinha + 0270,0755,"Especie"														,oFont6)
		oPrint:Say  (nLinha + 0300,0805,"R$"															,oFont8a)
		oPrint:Say  (nLinha + 0270,1005,"Quantidade"													,oFont6)
		oPrint:Say  (nLinha + 0270,1555,"Valor"															,oFont6)
		oPrint:Say  (nLinha + 0270,1910,"Valor do Documento"											,oFont6)
		oPrint:Say  (nLinha + 0300,2280,Padl(AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")),20)		,oFont8a,50,,,1)
		oPrint:Say  (nLinha + 0340,0100,"Instrucoes (Todas informacoes deste bloqueto sao de exclusiva responsabilidade do beneficiario)"	,oFont6)
		oPrint:Say  (nLinha + 0390,0100,aBolText[1]														,oFont8a)
		oPrint:Say  (nLinha + 0440,0100,aBolText[2]														,oFont8a)
		oPrint:Say  (nLinha + 0490,0100,aBolText[3]														,oFont8a)
		oPrint:Say  (nLinha + 0540,0100,aBolText[4]														,oFont8a)
		oPrint:Say  (nLinha + 0590,0100,aBolText[5]														,oFont8a)
		oPrint:Say  (nLinha + 0490,1400,aBolText[6]														,oFont8a)

		oPrint:Say  (nLinha + 0340,1910,"(-)Desconto/Abatimento"										,oFont6)
		If xBanco <> "237"
			oPrint:Say  (nLinha + 0650,2280,Padl(AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")),20),oFont8a,50,,,1)
		EndIf
		oPrint:Say  (nLinha + 0410,1910,"(-)Outras Deducoes"											,oFont6)
		oPrint:Say  (nLinha + 0480,1910,"(+)Mora/Multa"													,oFont6)
		oPrint:Say  (nLinha + 0550,1910,"(+)Outros Acrescimos"											,oFont6)
		oPrint:Say  (nLinha + 0620,1910,"(=)Valor Cobrado"												,oFont6)

		oPrint:Say  (nLinha + 0690,0100,"Pagador"														,oFont6)
		oPrint:Say  (nLinha + 0700,0300,aDatSacado[1]+" ("+aDatSacado[2]+") - " + ;
		IIf( Len(Alltrim(aDatSacado[7]))==14,TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),TRANSFORM(aDatSacado[7],"@R 999.999.999-99"));
		,oFont8a)
		oPrint:Say  (nLinha + 0735,0300,aDatSacado[3]													,oFont8a)
		oPrint:Say  (nLinha + 0770,0300,Transform(aDatSacado[6],"@R 99.999-999")+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont8a) // CEP+Cidade+Estado.

		oPrint:Say  (nLinha + 0818,0100,"Pagador/Avalista"												,oFont6)

		oPrint:Line (nLinha + 0000,1900,nLinha + 0690,1900)
		oPrint:Line (nLinha + 0410,1900,nLinha + 0410,2300)

		oPrint:Line (nLinha + 0480,1900,nLinha + 0480,2300)
		oPrint:Line (nLinha + 0550,1900,nLinha + 0550,2300)
		oPrint:Line (nLinha + 0620,1900,nLinha + 0620,2300)

		oPrint:Line (nLinha + 0690,0100,nLinha + 0690,2300)
		oPrint:Line (nLinha + 0840,0100,nLinha + 0840,2300)

		If nInd = 1
			oPrint:Say  (nLinha - 0070,2000,"Recibo do Pagador"											,oFont10)
			oPrint:Say  (nLinha + 0850,1500,"Autenticacao Mecanica"										,oFont8a)
			nLinha += 1065
		Else
			oPrint:Say  (nLinha - 0140,0100,"#",oFontW)
			For i := 100 to 2300 step 10
				oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
			Next i
			oPrint:Say  (nLinha - 0066,0820,CB_RN_NN[2]													,oFont16n)	// Linha digitavel do codigo de barras.
			oPrint:Say  (nLinha + 0850,1500,"Autenticacao Mecanica - Ficha de Compensacao"				,oFont8a)
		EndIf

	Next

	MSBAR3("INT25",17.4,0.8,CB_RN_NN[1],oPrint,.F.,,,,1.5,,,,.F.)

	oPrint:EndPage()


Return()



/*/{Protheus.doc} Ret_cBarra
Retorna a linha digitavel, linha do codigo barras e nossonumero.
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param cBanco, character, (Descricao do parametro)
@param cAgencia, character, (Descricao do parametro)
@param cConta, character, (Descricao do parametro)
@param cDacCC, character, (Descricao do parametro)
@param cCarteira, character, (Descricao do parametro)
@param cNroDoc, character, (Descricao do parametro)
@param nValor, numÃ©rico, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

	Local bldocnufinal	:= IIf(xBanco == '033',Strzero( Val(_cNossoNum), 12), AllTrim(_cNossoNum) )
	Local blvalorfinal	:= StrZero( nValor * 100, 10 )
	Local dvnn			:= 0
	Local dvcb			:= 0
	Local dv			:= 0
	Local srn			:= 0
	Local NN			:= ''
	Local RN			:= ''
	Local CB			:= ''
	Local dDtBase		:= ctod("07/10/1997")
	Local cFatorVencto	:= ""
	
	// Calculo do fator de vencimento do titulo.
	cFatorVencto := Str( T_SE1->E1_VENCREA - dDtBase, 4 )

	// Montagem do Nosso Numero.
	If	xBanco = "341"

		snn  := Alltrim(xAgencia) + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero.
		dvnn := modulo10(snn)    // Digito verificador no Nosso Numero.

		NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))

	ElseIf xBanco = "637"

		snn  := Substr(cAgConta,1,9) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero.

		dvnn := modulo10(snn)    // Digito verificador no Nosso Numero.

		NN   := BlDocNuFinal + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))

	ElseIf	xBanco = "237"

		snn  := bldocnufinal  // Nosso Numero.
		dvnn := ModSaf(cCarteira + snn)  // Digito verificador no Nosso Numero.
		NN   := cCarteira + BlDocNuFinal + AllTrim(dvnn)
		xDvNossoNum := AllTrim(dvnn)

	EndIf

	// Montagem dos dados para o codigo de barras.
	If 	xBanco = "341" // Itau

		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + Alltrim(cAgencia) + Alltrim(cConta) + cDacCC + "000"
		dvcb := mod11CB(scb)	// Digito verificador do codigo de barras.
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
		
	ElseIf xBanco = "637" // Sofisa
		srn		:= Substr(cAgConta,1,9) //Alltrim(cAgencia) + Alltrim(cConta)
		dv		:= Alltrim(Str(modulo10(srn)))
		scb 	:= cBanco + "9" + cFatorVencto + blvalorfinal + cCarteira + NN + Substr(cAgConta,1,9) + dv + "000"
		dvcb	:= mod11CB(scb)	// Digito verificador do codigo de barras.
		CB		:= SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)

	ElseIf 	xBanco = "237" // Bradesco.

		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + Strzero(Val(cAgencia),4) + cCarteira + _cNossoNum + xCodCedente + "0"
		dvcb := mod11CB(scb)	// Digito verificador do codigo de barras.
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)

	EndIf

	// Montagem da linha digitavel.
	If 	xBanco = "341" // Itau

		srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
		
		srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(Alltrim(cAgencia),1,3) // Posicao 6 a 15 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		
		srn := SubsTr(cAgencia,4,1) + Alltrim(cConta) + cDacCC + "000" // Posicao 16 a 25 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)
		
	ElseIf 	xBanco = "637"// Sofisa
	
		srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
		
		srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(Alltrim(cAgConta),1,3) // Posicao 6 a 15 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		
		srn := SubsTr(cAgConta,4,1) + SubsTr(cAgConta,5,5) + SubsTr(cAgConta,10,1) + "000" // Posicao 16 a 25 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + blvalorfinal // StrZero((nValor * 100),10)

	ElseIf 	xBanco = "237" // Bradesco.

		campo1 := SubStr(CB,1,4) + SubStr(CB,20,5)
		dv1 := AllTrim( Str( modulo10( campo1 ) ) )
		
		campo2 := SubStr( CB, 25, 10 )
		dv2 := AllTrim( Str( modulo10( campo2 ) ) )
		
		campo3 := SubStr( CB, 35, 10 )
		dv3 := AllTrim( Str( modulo10( campo3 ) ) )
		
		Campo1 := Left( Campo1, 5 ) +"."+ SubStr( Campo1, 6, 4 ) + dv1
		Campo2 := Left( Campo2, 5 ) +"."+ SubStr( Campo2, 6, 5 ) + dv2
		Campo3 := Left( Campo3, 5 ) +"."+ SubStr( Campo3, 6, 5 ) + dv3
		Campo4 := AllTrim( Str( dvcb ) ) +"  "+ cFatorVencto + StrZero( ( nValor * 100 ), 10 )
		RN := Campo1 + " " + Campo2 + " " + Campo3 + "  " + Campo4

	EndIf


Return({CB,RN,NN})


/*/{Protheus.doc} Modulo10
Calculo do modulo 10.
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Modulo10( cData )

	Local L, D, P, N := 0

	L := Len( cData )
	D := 0
	P := 2
	N := 0

	Do While L > 0
		N := ( Val( SubStr( cData, L, 1 ) ) * P )
		If N > 9
			D := D + ( N - 9 )
		Else
			D := D + N
		Endif
		If P = 2
			P := 1
		Elseif P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo

	D := Mod( D, 10 )
	D := 10 - D

	If D == 10
		D := 0
	Endif


Return( D )


/*/{Protheus.doc} ModSaf
Modulo 11 com base 7.
@type function
@author Celso Rene
@since 29/042019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function ModSaf(cData)

	Local L, D, P := 0

	L := Len(AllTrim(cdata))
	D := 0
	P := 1
	DV:= " "
	nResto := 0

	Do While L > 0

		P := P + 1
		D := D + (Val(SubStr(cData, L, 1)) * P)
		If P = 7  // Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
			P := 1
		End
		L := L - 1
	EndDo

	nResto := mod(D,11)  // Resto da divisao.

	If 		nResto = 0
		DV := "0"
	ElseIf	nResto = 1
		DV := "P"
	Else
		DV := (11 - nResto)
		DV := AllTrim(Str(DV))
	EndIf


Return(DV)


/*/{Protheus.doc} Mod11CB_033
Calculo do modulo 11 com base 9 (para o codigo de barras do Santander).
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Mod11CB_033( cData )

	Local nPosStr := Len( cData ) // O tamanho total da string e a ultima posicao dela.
	Local nSoma   := 0
	Local nFator  := 1
	Local cDV     := " "
	Local n11     := 11

	Do While nPosStr > 0

		nFator++

		nSoma := nSoma + ( Val( SubStr( cData, nPosStr, 1 ) ) * nFator )

		If nFator = 9 // Quando o fator de multiplicao chegar a 9, volta para dois (no loop sempre soma +1 ).
			nFator := 1
		End

		nPosStr-- // A posicao da string comeca na ultima e vou retrocedendo em uma unidade ate a primeira.

	EndDo

	nDV := Mod( nSoma * 10, n11 )

	If nDV == 0 .Or. nDV == 10
		nDV := 1
	EndIf


Return(nDV)


/*/{Protheus.doc} Mod11_033
Modulo 11 com base 9 para o banco Santander (nossonumero).
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Mod11_033( cData )

	Local nPosStr := Len( cData ) // O tamanho total da string e a ultima posicao dela.
	Local nSoma   := 0
	Local nFator  := 1
	Local cDV     := " "
	local n11     := 11

	Do While nPosStr > 0

		nFator++

		nSoma := nSoma + ( Val( SubStr( cData, nPosStr, 1 ) ) * nFator )

		If nFator = 9 // Quando o fator de multiplicao chegar a 9, volta para dois (no loop sempre soma +1 ).
			nFator := 1
		End

		nPosStr-- // A posicao da string comeca na ultima e vou retrocedendo em uma unidade ate a primeira.

	EndDo

	nDV := Mod( nSoma, n11 ) // Resto da divisao por 11.

	If nDV == 10
		nDV := 1
	ElseIf nDV == 1 .Or. nDV == 0
		nDV := 0
	Else
		nDV := ( n11 - nDV )
	EndIf


Return( nDV )


/*/{Protheus.doc} Mod11CB
Modulo 11 com base 9 (codigo de barras Itau).
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Mod11CB(cData)

	Local CBL, CBD, CBP := 0

	CBL := Len(cdata)
	CBD := 0
	CBP := 1

	Do While CBL > 0
		CBP := CBP + 1
		CBD := CBD + ( Val( SubStr( cData, CBL, 1 ) ) * CBP )
		If CBP = 9
			CBP := 1
		End
		CBL := CBL - 1
	EndDo

	_nCBResto := mod( CBD, 11 )  //Resto da divisao.

	CBD := 11 - _nCBResto
	If ( CBD == 0 .Or. CBD == 1 .Or. CBD == 10 .Or. CBD == 11 )
		CBD := 1
	End


Return(CBD)


/*/{Protheus.doc} ValidPerg
(long_description)
@type function
@author Celso Rene
@since 29/04/0291
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function ValidPerg()
	
	/*Local j := 0
	dbSelectArea("SX1")
	dbSetORDER(1)
	aRegs :={}

	AADD(aRegs,{cPerg,"01","Do vencimento?"		,"","","mv_ch1","D",08,0,0	,"G","","mv_par01","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"02","Ate o vencimento?"	,"","","mv_ch2","D",08,0,0	,"G","","mv_par02","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"03","Do prefixo?"		,"","","mv_ch3","C",03,0,0	,"G","","mv_par03","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"04","Do titulo?"			,"","","mv_ch4","C",09,0,0	,"G","","mv_par04","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","SE1","","","","",""})
	AADD(aRegs,{cPerg,"05","Da parcela?"		,"","","mv_ch5","C",02,0,0	,"G","","mv_par05","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"06","Do tipo?"			,"","","mv_ch6","C",03,0,0	,"G","","mv_par06","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"07","Ate o prefixo?"		,"","","mv_ch7","C",03,0,0	,"G","","mv_par07","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"08","Ate o titulo?"		,"","","mv_ch8","C",09,0,0	,"G","","mv_par08","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","SE1","","","","",""})
	AADD(aRegs,{cPerg,"09","Ate a parcela?"		,"","","mv_ch9","C",02,0,0	,"G","","mv_par09","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"10","Ate tipo?"			,"","","mv_cha","C",03,0,0	,"G","","mv_par10","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"11","Banco?"				,"","","mv_chb","C",03,0,0	,"G","","mv_par11","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","SA6","","","","",""})
	AADD(aRegs,{cPerg,"12","Agencia?"			,"","","mv_chc","C",05,0,0	,"G","","mv_par12","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"13","Conta?"				,"","","mv_chd","C",10,0,0	,"G","","mv_par13","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","   ","","","","",""})
	AADD(aRegs,{cPerg,"14","Cliente de?"		,"","","mv_che","C",6,0,0	,"G","","mv_par14","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","SA1","","","","",""})
	AADD(aRegs,{cPerg,"15","Cliente ate?"		,"","","mv_chf","C",6,0,0	,"G","","mv_par15","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","SA1","","","","",""})
	AADD(aRegs,{cPerg,"16","Loja de?"			,"","","mv_chg","C",4,0,0	,"G","","mv_par16","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"17","Loja ate?"			,"","","mv_chh","C",4,0,0	,"G","","mv_par17","" ,"","","","" ,"","","","",""	,"","","","","","","","","","","","","","","","","","","",""})

	For i:= 1 to Len(aRegs)
		If !dbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j := 1 to FCount()
				FieldPut(j,aRegs[i,j])
			Next
			MsUnlock()
		Endif
	Next*/

Return()



/*/{Protheus.doc} BOLSOLD
//Boleto - chamada pela Danfe
@author Celso Rene
@since 02/05/2019
@version 1.0
@type function
/*/
User Function BOLSOLD(_aTitBol,_aBcoBol,_oDanfe)

	Local 	aAreaB     := GetArea()
	Local   lPrimVez   := .T.
	Local 	aDadosEmp  := {}
	Local   nFaixaAtu	:= 0
	Local	nB			:= 0
	Local	nA			:= 0
	Local	nC			:= 0
	Private oPrint      := _oDanfe
	Private lGravaNn   := .F.
	Private lPrint     := .F.
	Private cPerg      := "BOLSOL"+SPACE(4)
	Private nPagNum    := 0
	Private nTaxaDia   := 0
	Private nTaxaMul   := 0
	Private nVlAtraso  := 0
	Private xBanco     := ""
	Private xNumBanco  := ""
	Private xNomeBanco := ""
	Private xAgencia   := ""
	Private xConta     := ""
	Private xDvConta   := ""
	Private xCartCob   := ""
	Private xCodCedente:= ""
	Private yNumBanco  := ""
	Private yAgencia   := ""
	Private yConta     := ""
	Private xNossoNum  := ""
	Private yNossoNum  := ""
	Private _cNossoNum := ""
	Private xDvNossoNum:= ""
	Private xMsg1      := ""
	Private xMsg2      := ""
	Private cCartNnDvDv:= ""
	Private cCodCli    := ""
	Private xEmailTo   := ""
	Private cTabParc   := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	Private cDMDS	   := ""
	Private aTamSX3	   := {}
	Private _cMensPro  := ""

	aTamSX3 := TamSX3("A6_COD")
	nB := aTamSX3[1]
	aTamSX3 := TamSX3("A6_AGENCIA")
	nA := aTamSX3[1]
	amSX3 := TamSX3("A6_NUMCON")
	nC := aTamSX3[1]

	//ValidPerg()

	//Pergunte(cPerg,.F.)

	//salvando informacoes do boleto - danfe
	_mv_par01 := _aTitBol[11] //do vencimento
	_mv_par02 := _aTitBol[12] //ate o vencimento
	_mv_par03 := _aTitBol[01] //do prefixo
	_mv_par04 := _aTitBol[03] //do titulo
	_mv_par05 := _aTitBol[05] //da parcela
	_mv_par06 := _aTitBol[07] //do tipo
	_mv_par07 := _aTitBol[02] //ate prefixo
	_mv_par08 := _aTitBol[04] //ate titulo
	_mv_par09 := _aTitBol[06] //ate parcela
	_mv_par10 := _aTitBol[08] //ate tipo

	_mv_par11 := _aBcoBol[1] //banco
	_mv_par12 := _aBcoBol[2] //agencia
	_mv_par13 := _aBcoBol[3] //conta

	_mv_par14 := _aTitBol[15]  //cliente de
	_mv_par15 := _aTitBol[16] //cliente ate
	_mv_par16 := _aTitBol[17] //Loja de
	_mv_par17 := _aTitBol[18] //Loja ate


	SM0->(DbSeek(cEmpAnt+cFilAnt))
	aDadosEmp  := {	SM0->M0_NOMECOM,;							//[1]Nome da empresa.
	SM0->M0_ENDCOB,; 											//[2]Endereco cobranca.
	AllTrim(SM0->M0_BAIRCOB) + ", " + ;                     	//[3]Bairro cobranca.
	AllTrim(SM0->M0_CIDCOB)  + ", " + ;                     	//[4]Cidade cobranca.
	SM0->M0_ESTCOB,; 								        	//[5]UF cobranca.
	"CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),; 		//[6]CEP.
	"PABX/FAX: " + SM0->M0_TEL,; 								//[7]Telefones.
	Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),; 			//[8]CNPJ.
	"I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999"),;	//[9]Insc. estadual.
	SM0->M0_ENDENT,; 											//[10]Endereco.
	SM0->M0_CIDENT,; 											//[11]Cidade.
	SM0->M0_ESTENT}  											//[12]Estado.


	cQuery := " SELECT E1_FILIAL,E1_TIPO, E1_SALDO, E1_ACRESC, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_PARCELA, E1_EMISSAO, E1_VENCREA, "
	cQuery += " E1_NUMBCO, E1_PORTADO, E1_IRRF, E1_ISS, E1_INSS, E1_PIS, E1_COFINS, E1_CSLL, E1_PORCJUR , E1_NUMBOR"
	cQuery += " FROM " + RetSqlName("SE1") + " SE1 " + chr(13)
	cQuery += " INNER JOIN " + RetSqlName("SED") + " SED ON SED.ED_FILIAL = '" + xFilial("SED") + "' AND SED.D_E_L_E_T_ = '' AND SED.ED_CODIGO = SE1.E1_NATUREZ AND SED.ED_XBOL = 'S' " + chr(13)
	cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' " + chr(13)
	//cQuery += " WHERE E1_FILIAL BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR14 + "' " + chr(13)
	cQuery += " AND E1_PREFIXO BETWEEN '"+ _MV_PAR03 +"' AND '"+ _MV_PAR07 +"' "  + chr(13)
	cQuery += " AND E1_NUM BETWEEN '"+ _MV_PAR04 +"' AND '"+ _MV_PAR08  +"' "  + chr(13)
	cQuery += " AND E1_PARCELA BETWEEN '"+ _MV_PAR05 +"' AND '"+ _MV_PAR09 +"' "  + chr(13)
	cQuery += " AND E1_TIPO BETWEEN '" + _MV_PAR06 +"' AND '"+ _MV_PAR10 +"' "  + chr(13)
	cQuery += " AND E1_VENCREA BETWEEN '"+ DtoS(_MV_PAR01) +"' AND '"+ DtoS(_MV_PAR02) +"' "  + chr(13)
	cQuery += " AND E1_CLIENTE + E1_LOJA BETWEEN '" + _MV_PAR14 + _MV_PAR16 +"' AND '"+ _MV_PAR15 + _MV_PAR17 +"' " + chr(13)
	cQuery += " AND SE1.D_E_L_E_T_ = ' '  "  + chr(13)
	cQuery += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "  

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)

	TCSetField("T_SE1","E1_EMISSAO","D",08,00)
	TCSetField("T_SE1","E1_VENCREA","D",08,00)
	TCSetField("T_SE1","E1_IRRF"   ,"N",14,02)
	TCSetField("T_SE1","E1_ISS"    ,"N",14,02)
	TCSetField("T_SE1","E1_INSS"   ,"N",14,02)
	TCSetField("T_SE1","E1_PIS"    ,"N",14,02)
	TCSetField("T_SE1","E1_COFINS" ,"N",14,02)
	TCSetField("T_SE1","E1_CSLL"   ,"N",14,02)
	TCSetField("T_SE1","E1_SALDO"  ,"N",14,02)
	TCSetField("T_SE1","E1_ACRESC" ,"N",14,02)

	DbSelectArea("T_SE1")
	DbGoTop()

	Do While !EOF()

		DbSelectArea("SA1")
		DbSetOrder(1)
		If !DbSeek(xFilial("SA1")+T_SE1->E1_CLIENTE+T_SE1->E1_LOJA)
			DbSelectArea("T_SE1")
			T_SE1->( dbSkip() )
			Loop
		EndIf

		//Chamado #4482 - Nao permitir que seja impresso boleto caso a condicao de pagamento seja "pagamento antecipado".
		//Posiciona o SF2 (Cabecalho da NF) para ver se a condicao de pagamento e 'pagamento antecipado'.
		ChkFile('SF2') // Abertura da tabela.
		ChkFile('SE4') // Abertura da tabela.
		cCond := ""
		cCond := Posicione( "SF2", 2, xFilial("SF2") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA + T_SE1->E1_NUM + T_SE1->E1_PREFIXO, "F2_COND" )
		cCond := Posicione( "SE4", 1, xFilial("SE4") + cCond, "E4_CTRADT" )

		If cCond == "1" //Se for pagamento antecipado, nao imprime o boleto.
			Aviso("Atencao", "O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" nao sera impresso, pois a condicao de pagamento e 'Pagamento Antecipado'!", {"OK"}, 3 )
			T_SE1->( dbSkip() )
			Loop
		EndIf

		aDatSacado := {}
		cCodCli    := AllTrim(SA1->A1_COD) + AllTrim(SA1->A1_LOJA)

		If !Empty(SA1->A1_ENDCOB)
			aDatSacado := {AllTrim(SA1->A1_NOME),;							// [1]Razao social.
			AllTrim(SA1->A1_COD) + "-" + SA1->A1_LOJA,;						// [2]Codigo.
			AllTrim(SA1->A1_ENDCOB) + " - " + AllTrim(SA1->A1_BAIRROC),;	// [3]Endereco.
			AllTrim(SA1->A1_MUNC),;											// [4]Cidade.
			SA1->A1_ESTC,;													// [5]Estado.
			SA1->A1_CEPC,;													// [6]CEP.
			SA1->A1_CGC}													// [7]CGC.
		Else
			aDatSacado := {AllTrim(SA1->A1_NOME),;							// [1]Razao social.
			AllTrim(SA1->A1_COD ) + "-" + SA1->A1_LOJA,;					// [2]Codigo.
			AllTrim(SA1->A1_END ) + " - " + AllTrim(SA1->A1_BAIRRO),;		// [3]Endereco.
			AllTrim(SA1->A1_MUN ),;											// [4]Cidade.
			SA1->A1_EST,;													// [5]Estado.
			SA1->A1_CEP,;													// [6]CEP.
			SA1->A1_CGC}													// [7]CGC.
		EndIf

		If !Empty(_MV_PAR11) .And. !Empty(_MV_PAR12) .And. !Empty(_MV_PAR13)

			xBanco     := _MV_PAR11

			DbSelectArea("SA6")
			DbSetOrder(1)

			If DbSeek( xFilial("SA6") + xBanco + _MV_PAR12 + _MV_PAR13  )

				If xBanco = "237"
					xNomeBanco  := SA6->A6_NOME
					xNumBanco   := "2372"
					xCartCob    := "09"
					xAgencia    := SA6->A6_AGENCIA
					xDVAgencia  := ""
					xConta      := SA6->A6_NUMCON
					xDVConta    := SA6->A6_DVCTA
					xCodCedente := ""
					nTaxaDia    := 0.1
				ElseIf xBanco == "341"
					xNomeBanco  := SA6->A6_NOME 
					xNumBanco   := "3417"        
					xAgencia    := SA6->A6_AGENCIA
					xDVAgencia  := ""
					xCodCedente := ""
					xConta      := SA6->A6_NUMCON
					xDVConta    := SA6->A6_DVCTA
					xCartCob    := Posicione( "SEE",1, xFilial("SEE") + xBanco + xAgencia + xConta, "EE_CODCART" ) //"109"
				Else
					MsgAlert("Banco "+ xBanco +" nao configurado para impressao de boleto!")
					DbSelectArea("T_SE1")
					T_SE1->(DBSKIP())
					Loop
				EndIf
			Else
				MsgAlert("Banco "+ xBanco +" nao cadastrado!")
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop
			Endif

		Else

			Alert("Informe o Banco/Agencia/Conta de cobranca!")
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return(oPrint)

		EndIf

		xEmailTo   := SA1->A1_EMAIL
		yNumBanco  := SA6->A6_COD
		yAgencia   := SA6->A6_AGENCIA
		yConta     := SA6->A6_NUMCON

		If xBanco == "237"
			xMsg1		:= "PAGAVEL PREFERENCIALMENTE NA REDE BRADESCO, "
			xMsg2		:= "OU BRADESCO EXPRESSO."
		ElseIf xBanco == "341"
			xMsg1		:= "ATE  O VENCIMENTO PAGUE PREFERENCIALMENTE NO ITAÚ"
			xMsg2		:= "APOS O VENCIMENTO PAGUE SOMENTE NO ITAÚ"
		Else
			xMsg1		:= "PAGAVEL EM QUALQUER BANCO ATE O VENCIMENTO"
			xMsg2		:= "APOS O VENCIMENTO, SOMENTE NO " + xNomeBanco + ""
		EndIf

		xMensg1    := ""
		xMensg2    := ""

		DbSelectArea("SEE")
		DbSetOrder(1)
		SEE->(dbGoTop())
		DbSeek( xFilial("SEE") + Padr( yNumBanco   , TamSx3("EE_CODIGO")[1] ) + Padr( yAgencia  ,TamSx3("EE_AGENCIA")[1] )  + Padr( yConta ,TamSx3("EE_CONTA")[1] )   )
		If ! Found()
			Alert("Conta cobranca sem parametros!")
			Set Century Off
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return(oPrint)
		EndIf
		nFaixaAtu := AllTrim( SEE->EE_FAXATU )

		aDadosBanco  := {   xNumBanco,;	// [1]Numero do banco.
		xNomeBanco,;					// [2]Nome do banco.
		xAgencia,;						// [3]Agencia.
		xConta,;						// [4]Conta corrente.
		xDvConta,;						// [5]Digito da conta corrente.
		xCartCob,;						// [6]Codigo da carteira.
		xCodCedente }					// [7]Codigo do cedente.

		// Verifica se e reimpressao carrega o mesmo conteudo para o Nosso Numero.
		lGravaNn := .T.

		DbSelectArea("T_SE1")

		If Empty( T_SE1->E1_NUMBCO )

			xNossoNum := nFaixaAtu
			yNossoNum := _cNossoNum := xNossoNum

		Else

			If Empty( T_SE1->E1_PORTADO ) .Or. T_SE1->E1_PORTADO == xBanco

				  //If MsgYesNo("O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" ja foi impresso. Deseja reimprimi-lo?")

					If xBanco == "237"

						xNossoNum := Left(T_SE1->E1_NUMBCO, 11 )

					ElseIf xBanco == "341"

						xNossoNum := substr(T_SE1->E1_NUMBCO, 4,8)

					EndIf

					yNossoNum := _cNossoNum := xNossoNum
					lGravaNn := .F.

				//Else

					//DbSelectArea("T_SE1")
					//T_SE1->(DBSKIP())
					//Loop

				//EndIf

			Else

				Alert("Titulo ja possui cobranca em outro portador ("+ T_SE1->E1_PORTADO +")!")
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop

			EndIf

		EndIf

		If lPrimVez
			lPrimVez := .F.
			///////oPrint:=TMSPrinter():New( "Boleto Bancario" )
			//////oPrint:= FWMSPrinter():New(T_SE1->E1_PREFIXO+T_SE1->E1_NUM , IMP_PDF, .T., "c:\rel\" , .T.)
			//oPrint:SetPortrait()
		EndIf

		DbSelectArea("T_SE1")
		cDMDS := "DM"

		_nVlrAbat := SomaAbat(T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,"R",1,,T_SE1->E1_CLIENTE,T_SE1->E1_LOJA)

		//								Codigo Banco         Agencia	C.Corrente     Digito C/C    Carteira      Nosso Numero   Valor com abatimento e acrescimo
		CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum, T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC )

		If xBanco == "341" // Colocado para testar apenas Bradesco. Para notas de serviço. Mauro.
			///////////////////////////////// 
			////cobranca PMI - ITAU
			If (cEmpAnt == "01" .and. Empty(T_SE1->E1_NUMBOR) .and. SEE->EE_CODIGO + Alltrim(SEE->EE_AGENCIA) + Alltrim(SEE->EE_CONTA) == "341" + "0392" + "12280" )
				dbSelectArea("ZE8")
				If ( ZE8->ZE8_DANFBO == "S" .and. SEE->EE_CODIGO + SEE->EE_AGENCIA + SEE->EE_CONTA == ZE8->ZE8_BANCO + ZE8->ZE8_AGENC + ZE8->ZE8_NUMCON )   //.and. Empty(T_SE1->E1_NUMBCO) 
					//chama funcionalidade PMI ITAU
					_aAssina := {}
					//_aAssina := u_xWSTIT(T_SE1->E1_CLIENTE,T_SE1->E1_LOJA,T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,T_SE1->E1_TIPO,_cNossoNum,CB_RN_NN[1],(T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC))
					_aAssina := u_xWSTIT(T_SE1->E1_CLIENTE,T_SE1->E1_LOJA,T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,T_SE1->E1_TIPO,_cNossoNum,CB_RN_NN[1],(T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC))
					If ( _aAssina[1] == .F. )
						//MsgAlert("Não transmitido título: " + T_SE1->E1_PREFIXO + "-" + T_SE1->E1_NUM + "-" +  T_SE1->E1_PARCELA + "-" + T_SE1->E1_TIPO, "# PMI - ITAU" )
						If(MsgYesNo("Falha na transmissão:" + T_SE1->E1_PREFIXO + "-" + T_SE1->E1_NUM + "-" +  T_SE1->E1_PARCELA + "-" + T_SE1->E1_TIPO + ". Deseja consultar o Log?","Boleto Transmitido com Falha"))
							cCadastro := "ZE9 - Logs transmissões PMI - ITAU"
							AXVISUAL("ZE9",_aAssina[4] ,2)
						EndIf
						DbSelectArea("T_SE1")
						T_SE1->(DBSKIP())
						loop
					EndIf
				EndIf
			EndIf
			//////////////////////////
		EndIf
		

		aDadosTit    := {	" " + AllTrim(T_SE1->E1_NUM) + " " + AllTrim(T_SE1->E1_PARCELA),;	// [1] Numero do titulo.
		T_SE1->E1_EMISSAO,;																		// [2] Data da emissao do titulo.
		Date(),;																				// [3] Data da emissao do boleto.
		T_SE1->E1_VENCREA,;																		// [4] Data do vencimento.
		T_SE1->E1_SALDO,;																		// [5] Valor do titulo.
		CB_RN_NN[3],;																			// [6] Nosso numero (Ver formula para calculo).
		T_SE1->E1_PREFIXO,;																		// [7] Prefixo da NF.
		T_SE1->E1_TIPO,;																		// [8] Tipo do titulo.
		T_SE1->E1_IRRF,;																		// [9] IRRF.
		T_SE1->E1_ISS,;																			// [10] ISS.
		T_SE1->E1_INSS,;																		// [11] INSS.
		T_SE1->E1_PIS,;																			// [12] PIS.
		T_SE1->E1_COFINS,;																		// [13] COFINS.
		T_SE1->E1_CSLL,;																		// [14] CSLL.
		_nVlrAbat,;																				// [15] Abatimentos.
		T_SE1->E1_ACRESC}																		// [16] Acrescimos.


		//mensagens boleto
		_cProtesto := Posicione("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA,"A1_PROTESTO")
		If _cProtesto == "1" 
			_cMensPro := "O BOLETO SERÁ PROTESTADO EM 7 DIAS APÓS O VENCIMENTO."
		Else
			_cMensPro := ""
		EndIf
			
		aBolText  := {;
		Alltrim(SEE->EE_FORMEN1),;									//[1]
		Alltrim(_cMensPro),; 										//[2]
		Alltrim(SEE->EE_FORMEN2),;									//[3]
		Alltrim(SEE->EE_FOREXT1),;									//[4]
		"",;														//[5]
		"" }														//[4]

		If lGravaNn
			DbSelectArea("SE1")
			DbSetOrder(1)

			If DbSeek( xFilial("SE1") + T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA + T_SE1->E1_TIPO )

				RecLock("SE1",.F.)

				If xBanco $ "341/237"
					SE1->E1_PORTADO := xBanco

					If xBanco == "341"
						SE1->E1_NUMBCO := xCartCob + xNossoNum + xDvNossoNum
					Else
						SE1->E1_NUMBCO  := xNossoNum + xDvNossoNum
					EndIf

					MsUnLock()

					DbSelectArea("SEE")
					DbSetOrder(1)

					If xBanco == "237"

						DbSelectArea("SEE")
						DbSetOrder(1)
						DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )

						RecLock( "SEE", .F. )
						yNossoNum := SOMA1( yNossoNum )
						SEE->EE_FAXATU := yNossoNum

						MsUnLock()

					Else

						If( DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )) // + "000") )

							RecLock("SEE",.F.)
							yNossoNum := Soma1( yNossoNum )
							SEE->EE_FAXATU := yNossoNum


							MsUnLock()

						EndIf

					EndIf

				EndIf

			EndIf

		EndIf

		Impress2( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )

		DbSelectArea("T_SE1")
		lPrint := .T.
		T_SE1->(DBSKIP())

	EndDo

	DbSelectArea("T_SE1")
	DbCloseArea()

	If lPrint

		//oPrint:Setup()
		//////////////////oPrint:Preview()

	EndIf
RestArea(aAreaB)

Return(oPrint)


/*/{Protheus.doc} Impress2
Impressao do boleto grafico com codigo de barras.
@type function
@author Celso Rene
@since 29/04/2019
@version 1.0
@param oPrint, objeto, (Descricao do parametro)
@param aDadosEmp, array, (Descricao do parametro)
@param aDadosTit, array, (Descricao do parametro)
@param aDadosBanco, array, (Descricao do parametro)
@param aDatSacado, array, (Descricao do parametro)
@param aBolText, array, (Descricao do parametro)
@param CB_RN_NN, ${param_type}, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/


Static Function Impress2( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )
	
	Local   i		:= 0
	Local   nInd	:= 0	
	private oFont6  := TFont():New("Arial"      ,9,6 ,.T.,.F.,5,.T.,5,.T.,.F.)
	private oFont6b := TFont():New("Arial"      ,9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)
	private oFont8a := TFont():New("Arial"      ,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
	private oFont8c := TFont():New("Courier New",9,10 ,.T.,.T.,5,.T.,5,.T.,.F.)
	private oFont8d := TFont():New("Courier New",9,10 ,.F.,.T.,5,.T.,5,.T.,.F.)
	private oFont18c:= TFont():New("Courier New",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
	private oFont10 := TFont():New("Arial"      ,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
	private oFont10N:= TFont():New("Arial"      ,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
	private oFont16 := TFont():New("Arial"      ,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
	private oFont16n:= TFont():New("Arial"      ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	private oFont24 := TFont():New("Arial"      ,9,24,.T.,.T.,5,.T.,5,.T.,.F.)
	private oFontW  := TFont():New("Wingdings"  ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	private i       := 0
	
	oPrint:LADJUSTTOLEGACY := .T. //transformando para adaptar com o TMSprinter

	nPagNum++

	oPrint:StartPage()

	nInd   := 0
	nLinha := 120
	nCol   := 45

	For nInd := 1 To 2

		oPrint:Line (nLinha + 0000,0100,nLinha + 0000,2300)
		oPrint:Line (nLinha + 0000,0550,nLinha - 0070,0550)
		oPrint:Line (nLinha + 0000,0800,nLinha - 0070,0800)

		If xBanco = "341"
			oPrint:SayBitmap(nLinha - 0100,0105,"\system\341.bmp",310,80)	// Logotipo do banco.
		ElseIf xBanco = "237"
			oPrint:SayBitmap(nLinha - 0100,0100,"\system\237.bmp",380,83)	// Logotipo do banco.
		Else
			oPrint:Say  (nLinha - 0066,0100,aDadosBanco[2],oFont16)	// [2] Nome do banco.
		EndIf

		oPrint:Say  (nLinha - 0020 ,0580,Left( aDadosBanco[1], 3 ) +"-"+ Right( aDadosBanco[1], 1 ), oFont24)	// [1] Numero do banco.
		oPrint:Line (nLinha + 0100,0100,nLinha + 0100,2300)
		oPrint:Line (nLinha + 0200,0100,nLinha + 0200,2300)
		oPrint:Line (nLinha + 0270,0100,nLinha + 0270,2300)
		oPrint:Line (nLinha + 0340,0100,nLinha + 0340,2300)

		oPrint:Line (nLinha + 0200,0500,nLinha + 0340,0500)
		oPrint:Line (nLinha + 0270,0750,nLinha + 0340,0750)
		oPrint:Line (nLinha + 0200,1000,nLinha + 0340,1000)
		oPrint:Line (nLinha + 0200,1350,nLinha + 0270,1350)
		oPrint:Line (nLinha + 0200,1550,nLinha + 0340,1550)

		oPrint:Say  (nLinha + 0025,0100,"Local Pagamento"												,oFont8c)
		oPrint:Say  (nLinha + 0050,0400,xMsg1															,oFont8a)
		oPrint:Say  (nLinha + 0085,0400,xMsg2															,oFont8a)
		oPrint:Say  (nLinha + 0020,1910,"Vencimento"													,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0085,2000 ,DTOC(aDadosTit[4])												,oFont8a)
		

		If xBanco <> "237"
			oPrint:Say  (nLinha + 0100 + 20 ,0100,"Beneficiario"											,oFont8c)//oFont6
		Else
			oPrint:Say  (nLinha + 0100 + 20 ,0100,"Nome do Beneficiario/CNPJ/CPF/Endereco"					,oFont8c)//oFont6
		EndIf

		If xBanco <> "237"
			oPrint:Say  (nLinha + 0100 + 20 ,1300,"CNPJ"													,oFont8c)//oFont6
		EndIf

		oPrint:Say  (nLinha + 0100 + 20,1910,"Agencia/Cod. Benefic."										,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0200 + 20,0100,"Data do Documento"											,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0230 + 25,0100,DTOC(aDadosTit[2])												,oFont8a) // Emissao do titulo (E1_EMISSAO).
		oPrint:Say  (nLinha + 0200 + 20,0505,"Nro.Documento"												,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0230 + 25,0605,aDadosTit[7]+aDadosTit[1]										,oFont8a) // Prefixo+Numero+Parcela.
		oPrint:Say  (nLinha + 0200 + 20,1005,"Especie Doc."													,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0230 + 25,1050,cDMDS															,oFont8a) // Tipo do titulo.
		oPrint:Say  (nLinha + 0200 + 20,1355,"Aceite"														,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0230 + 25,1455,"N"															,oFont8a)
		oPrint:Say  (nLinha + 0200 + 20,1555,"Data do Processam."											,oFont8c)//oFont6
		oPrint:Say  (nLinha + 0230 + 25,1655,DTOC(aDadosTit[3])												,oFont8a) // Data da impressao.
		oPrint:Say  (nLinha + 0200 + 20,1910,"Nosso Numero"													,oFont8c)//oFont6

		If xBanco = "237"

			oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			oPrint:Say  (nLinha + 0140,1960,PadL(xAgencia+"-"+xDvAgencia+"/"+StrZero(Val(xConta),7)+"-"+xDvConta,20),oFont8a)
			oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
			oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]												,oFont8a) //CNPJ

		ElseIf xBanco = "341"

			oPrint:Say  (nLinha + 0250,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			oPrint:Say  (nLinha + 0160,1980,PadL(Alltrim(xAgencia)+"/"+Alltrim(xConta)+"-"+xDvConta,20)	,oFont8a)
			oPrint:Say  (nLinha + 0150,0100,aDadosEmp[1]												,oFont8c) //Nome
			oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont8c) //CNPJ
		
		ElseIf xBanco = "637"

			oPrint:Say  (nLinha + 0250,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
			oPrint:Say  (nLinha + 0160,1980,PadL( Substr(cAgConta,1,4) + "/" + Substr(cAgConta,5,5) + "-" + Right(cAgConta,1) ,20)	,oFont8a)
			oPrint:Say  (nLinha + 0150,0100,aDadosEmp[1]												,oFont8c) //Nome
			oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont8c) //CNPJ

		EndIf

		oPrint:Say  (nLinha + 0160 + 25,0100,RTRIM(aDadosEmp[8]) +SPACE(2)+ "-" +SPACE(2)+ RTRIM(aDadosEmp[9]) +SPACE(2)+ "-" +SPACE(2)+ aDadosEmp[10] ,oFont8c) //oFont6b // Endereco 21/03/12 - adicionado endereco para cumprimento da Lei 12039 
		oPrint:Say  (nLinha + 0270 + 20,0100,"Uso do Banco"													,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0270 + 20,0505,"Carteira"														,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0300 + 25,0555,aDadosBanco[6]													,oFont8a)
		oPrint:Say  (nLinha + 0270 + 20,0755,"Especie"														,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0300 + 20,0805,"R$"															,oFont8a)
		oPrint:Say  (nLinha + 0270 + 20,1005,"Quantidade"													,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0270 + 20,1555,"Valor"														,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0270 + 20,1910,"Valor do Documento"											,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0300 + 25,2150,AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99"))		,oFont8a,10,,,1)
		oPrint:Say  (nLinha + 0340 + 30,0100,"Instrucoes (Todas informacoes deste bloqueto sao de exclusiva responsabilidade do beneficiario)"	,oFont8d) //oFont6
		oPrint:Say  (nLinha + 0390 + 25,0100,aBolText[1]														,oFont8a)
		oPrint:Say  (nLinha + 0440 + 15,0100,aBolText[2]														,oFont8a)
		oPrint:Say  (nLinha + 0490 + 15,0100,aBolText[3]														,oFont8a)
		oPrint:Say  (nLinha + 0540 + 15,0100,aBolText[4]														,oFont8a)
		oPrint:Say  (nLinha + 0590 + 15,0100,aBolText[5]														,oFont8a)
		oPrint:Say  (nLinha + 0490 + 15,1400,aBolText[6]														,oFont8a)

		oPrint:Say  (nLinha + 0340 + 20,1910,"(-)Desconto/Abatimento"										,oFont8c) //oFont6
		If xBanco <> "237"
			oPrint:Say  (nLinha + 0650 + 25,2150,AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")) ,oFont8a,10,,,1)
		EndIf
		oPrint:Say  (nLinha + 0410 + 20,1910,"(-)Outras Deducoes"											,oFont8c) //oFont6 
		oPrint:Say  (nLinha + 0480 + 20,1910,"(+)Mora/Multa"												,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0550 + 20,1910,"(+)Outros Acrescimos"											,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0620 + 20,1910,"(=)Valor Cobrado"												,oFont8c) //oFont6

		oPrint:Say  (nLinha + 0690 + 20,0100,"Pagador"														,oFont8c) //oFont6
		oPrint:Say  (nLinha + 0700 + 20,0300,aDatSacado[1]+" ("+aDatSacado[2]+") - " + ;
		IIf( Len(Alltrim(aDatSacado[7]))==14,TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),TRANSFORM(aDatSacado[7],"@R 999.999.999-99"));
		,oFont8a)
		oPrint:Say  (nLinha + 0735 + 20,0300,aDatSacado[3]													,oFont8a)
		oPrint:Say  (nLinha + 0770 + 20,0300,Transform(aDatSacado[6],"@R 99.999-999")+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont8a,10,,,1) // CEP+Cidade+Estado.

		oPrint:Say  (nLinha + 0818 + 10,0100,"Pagador/Avalista"												,oFont8c) //oFont6

		oPrint:Line (nLinha + 0000 ,1900,nLinha + 0690,1900)
		oPrint:Line (nLinha + 0410 ,1900,nLinha + 0410,2300)

		oPrint:Line (nLinha + 0480 ,1900,nLinha + 0480,2300)
		oPrint:Line (nLinha + 0550 ,1900,nLinha + 0550,2300)
		oPrint:Line (nLinha + 0620 ,1900,nLinha + 0620,2300)

		oPrint:Line (nLinha + 0690 ,0100,nLinha + 0690,2300)
		oPrint:Line (nLinha + 0840 ,0100,nLinha + 0840,2300)

		If nInd = 1
			oPrint:Say  (nLinha - 0070 + 20,2000,"Recibo do Pagador"										,oFont10)
			oPrint:Say  (nLinha + 0850 + 20,1500,"Autenticacao Mecanica"									,oFont8a)
			nLinha += 1065
		Else
			oPrint:Say  (nLinha - 0140 + 20,0100,"#",oFontW)
			For i := 100 to 2300 step 10
				oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
			Next i
			oPrint:Say  (nLinha - 0086 + 60,0820,CB_RN_NN[2]												,oFont16n)	// Linha digitavel do codigo de barras.
			oPrint:Say  (nLinha + 0850 + 20,1500,"Autenticacao Mecanica - Ficha de Compensacao"				,oFont8a)
		EndIf

	Next

	//MSBAR3("INT25",17.4,0.8,CB_RN_NN[1],oPrint,.F.,,,,1.5,,,,.F.)
	oPrint:FWMSBAR("INT25",49,2.1 ,CB_RN_NN[1] ,oPrint , .F. ,,,,1.5,,,,.F. )
 

	oPrint:EndPage()


Return()




/*/{Protheus.doc} xVImpBOL
//Rotina para verificar se o documento e gerado boleto
@author celso.junior
@since 07/06/2019
@version 1.0
@type function
/*/
User Function xVImpBOL(_cSerie_,_cNota_) 

Local _lRet 	:= .F.
Local _aArea 	:= GetArea()

	DbSelectArea("SE1")
	DbSetOrder(1)
	//dbSeek(xFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC )
	dbSeek(xFilial("SE1") + _cSerie_ + _cNota_ )
	Do While !SE1->(EOF()) .and. SE1->E1_PREFIXO + SE1->E1_NUM == SF2->F2_SERIE + SF2->F2_DOC
		If (SE1->E1_CLIENTE + SE1->E1_LOJA == SF2->F2_CLIENTE+SF2->F2_LOJA ;
		.and. Alltrim(SE1->E1_TIPO) == "NF" .and. SE1->E1_SALDO > 0 ) 
			
			dbSelectArea("SED")
			dbSetOrder(1)
			dbSeek(xFilial("SED") + SE1->E1_NATUREZ )
			If ( Found() .and. SED->ED_XBOL == "S" )
				_lRet := .T.
				Exit
			EndIf

		EndIf

		DbSelectArea("SE1")
		SE1->(DbSkip())
	EndDo


RestArea(_aArea)


Return(_lRet)


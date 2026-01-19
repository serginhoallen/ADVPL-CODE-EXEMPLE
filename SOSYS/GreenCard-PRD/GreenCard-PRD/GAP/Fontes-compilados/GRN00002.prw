#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


#DEFINE PASTAPDF "\PDFEMAIL\"

/*/{Protheus.doc} GRN00002
	
	Processa a geração do boleto

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function GRN00002(cPrefDe, cPrefAte, cNumDe, cNumAte, cParcDe, cParcAte, cTipoDe, cTipoAte,;
		dEmisDe, dEmisAte, cBco, cAgencia, cConta, cSubCta, lJob, lImpPdf, cPedido, cVencrea)

	Local aArea 			:= GetArea()
	Local aRet				:= {}

	Default cPrefDe		:= ""
	Default cPrefAte	:= ""
	Default cNumDe		:= ""
	Default cNumAte		:= ""
	Default cParcDe		:= ""
	Default cParcAte	:= ""
	Default cTipoDe		:= ""
	Default cTipoAte	:= ""
	Default dEmisDe		:= CTOD('')
	Default dEmisAte	:= CTOD('')
	Default cBco		:= ""
	Default cAgencia	:= ""
	Default cConta		:= ""
	Default cSubCta		:= ""
	Default lJob		:= .T.
	Default lImpPdf		:= .T.
	Default cPedido		:= ""

	If Alltrim(cBco) $ '341|237'//Itau|Bradesco

		If lJob//Envia o boleto por e-mail
			aRet := RunBlJob(cPrefDe, cPrefAte, cNumDe, cNumAte, cParcDe, cParcAte, cTipoDe, cTipoAte,;
				dEmisDe, dEmisAte, cBco, cAgencia, cConta, cSubCta, lJob, .F., cPedido, cVencrea)
		EndIf

		If lImpPdf//Imprime o boleto em tela
			RunBlTela(cPrefDe, cPrefAte, cNumDe, cNumAte, cParcDe, cParcAte, cTipoDe, cTipoAte,;
				dEmisDe, dEmisAte, cBco, cAgencia, cConta, cSubCta, .F., lImpPdf, cPedido, cVencrea)
		EndIf
	Else
		Aviso("Atenção","Banco não habilitado para impressão de boleto.",{"Ok"},2)
	EndIf


	RestArea(aArea)
Return aRet

/*/{Protheus.doc} RunBlJob
	
	Processa a geração do boleto em job

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function RunBlJob(cPrefDe, cPrefAte, cNumDe, cNumAte, cParcDe, cParcAte, cTipoDe, cTipoAte,;
		dEmisDe, dEmisAte, cBco, cAgencia, cConta, cSubCta, lJob, lImpPdf, cPedido, cVencrea)

	Local aArea 			:= GetArea()
	Local cArqTmp   		:= GetNextAlias()
	Local cNomeArq 			:= "Boleto_"+dtos(MsDate())+"_"+SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)
	Local cPathCli			:= ""
	Local cCodBar			:= ""
	Local cCodBDig			:= ""
	Local aAnexos			:= {}
	Local cCliLjAux			:= ""
	Local cCarteira			:= "109"
	Local nX				:= 0
	Local cAnexos			:= ""
	Local lImp				:= .F.
	Local cChvNfe			:= ""
	Local cNomBco			:= ""
	Local cImgBco			:= ""
	Local cCodBco			:= ""
	Local cNumBco			:= ""
	Local aObs1 			:= {}
	Local aObs2 			:= {}
	Local lUpdFTP   		:= FWIsInCallStack("U_JOB001UPD") //RunBlJob
	Local nTamNumBco 		:= 0
	Local cDvNN				:= ""

	Default cPrefDe		:= ""
	Default cPrefAte	:= ""
	Default cNumDe		:= ""
	Default cNumAte		:= ""
	Default cParcDe		:= ""
	Default cParcAte	:= ""
	Default cTipoDe		:= ""
	Default cTipoAte	:= ""
	Default dEmisDe		:= CTOD('')
	Default dEmisAte	:= CTOD('')
	Default cBco		:= ""
	Default cAgencia	:= ""
	Default cConta		:= ""
	Default cSubCta		:= ""
	Default lJob	:= .T.
	Default lImpPdf		:= .F.

	//RunBlJob
	If lUpdFTP // StrTran(DTOC(cVencrea),"/","-")
		If !Empty(AllTrim(cParcDe))
			cNomeArq := AllTrim(cPedido)+"_"+AllTrim(cParcDe)+"_"+substr(DTOS(cVencrea),7,2)+"-"+substr(DTOS(cVencrea),5,2)+"-"+substr(DTOS(cVencrea),1,4)
		else
			cNomeArq := AllTrim(cPedido) //AllTrim(cPrefDe)+AllTrim(cNumDe)+AllTrim(cParcDe)
		EndIf
	EndIf
	If Alltrim(cBco) == "341"
		cNomBco			:= "ITAÚ S.A"
		cImgBco			:= "logoitau.jpg"
		cCodBco			:= "341-7"
		cCarteira		:= "109"
		nTamNumBco		:= 8
	ElseIf Alltrim(cBco) == "237"
		cNomBco			:= "BRADESCO"
		cImgBco			:= "logobradesco.jpeg"
		cCodBco			:= "237-2"
		cCarteira		:= "09"
		nTamNumBco		:= 11
	Endif

	//Criação do diretorio para gravação do arquivo em pdf
	MakeDir(AllTrim(PASTAPDF))
	cPathCli := AllTrim(PASTAPDF)

	BeginSql Alias cArqTmp

	SELECT

		E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_SALDO, E1_EMISSAO, E1_VENCTO, E1_NUMBCO, SE1.R_E_C_N_O_ RECSE1, 
		E1_DESCONT, E1_MULTA, E1_VALOR, E1_CODBAR, E1_CODDIG, E1_NATUREZ, E1_CLIENTE, E1_LOJA, E1_ACRESC, E1_NFELETR, 
		A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_CGC, A1_END, A1_CEP, A1_BAIRRO, A1_MUN, A1_EST, A1_EMAIL, A1_PESSOA, A1_XDPROTE, A1_XJBOLET,
		A1_XTBOLET, A1_XDBOLET,
		EA_PORTADO, EA_AGEDEP, EA_NUMCON,
		A6_COD, A6_AGENCIA, A6_DVAGE, A6_NUMCON, A6_DVCTA

		FROM %Table:SE1% SE1

		INNER JOIN %Table:SA1% SA1
		ON SA1.A1_FILIAL = %xFilial:SA1%
		AND SA1.A1_COD = SE1.E1_CLIENTE
		AND SA1.A1_LOJA = SE1.E1_LOJA
		AND SA1.%notdel% 

		INNER JOIN %Table:SEA% SEA
		ON SEA.EA_PREFIXO = SE1.E1_PREFIXO
		AND SEA.EA_NUM = SE1.E1_NUM
		AND SEA.EA_PARCELA = SE1.E1_PARCELA
		AND SEA.EA_TIPO = SE1.E1_TIPO
		AND SEA.EA_NUMBOR = SE1.E1_NUMBOR
		AND SEA.EA_PORTADO = %Exp:cBco%
		AND SEA.%notdel% 

		
		INNER JOIN %Table:SA6% SA6
		ON SA6.A6_FILIAL= %xFilial:SA6%
		AND SA6.A6_COD = SEA.EA_PORTADO
		AND SA6.A6_AGENCIA = SEA.EA_AGEDEP
		AND SA6.A6_NUMCON = SEA.EA_NUMCON
		AND SA6.%notdel%

		WHERE SE1.E1_FILIAL = %xFilial:SE1%
		AND SE1.E1_PREFIXO BETWEEN %Exp:cPrefDe% AND %Exp:cPrefAte%
		AND SE1.E1_NUM BETWEEN %Exp:cNumDe% AND %Exp:cNumAte%
		AND SE1.E1_PARCELA BETWEEN %Exp:cParcDe% AND %Exp:cParcAte%
		AND SE1.E1_TIPO BETWEEN %Exp:cTipoDe% AND %Exp:cTipoAte%
		AND SE1.E1_EMISSAO BETWEEN %Exp:dtos(dEmisDe)% AND %Exp:dtos(dEmisAte)%
		AND SE1.E1_NUMBOR != ''
		AND SE1.%notdel% 
		ORDER BY E1_CLIENTE, E1_LOJA, E1_NUM, E1_PARCELA

	EndSql


	While (cArqTmp)->(!Eof())

		If ((cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM $ cChvNfe)

			If Empty(cChvNfe) .Or. !((cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM $ cChvNfe)
				cChvNfe += (cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM+"|"
			EndIf

			(cArqTmp)->(DbSkip());loop
		EndIf

		If Empty(cCliLjAux)
			lImp				:= .T.
			If lUpdFTP //RunBlJob
				cNomeArq+=".pdf"
				If File(cPathCli+cNomeArq)
					Ferase(cPathCli+cNomeArq)
				EndIf
			Else
				cNomeArq  := "Boleto_"+Alltrim((cArqTmp)->E1_NUM) + Alltrim((cArqTmp)->E1_PARCELA)+"_"+dtos(MsDate())+"_"+SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)+".pdf"
			EndIf
			Aadd(aAnexos,cPathCli+cNomeArq)

		ElseIf cCliLjAux != (cArqTmp)->(A1_COD+A1_LOJA)

			cAnexos := ""
			For nX := 1  To Len(aAnexos)
				If nX == 1
					cAnexos += aAnexos[nX]
				Else
					cAnexos += ";"+aAnexos[nX]
				Endif
			Next

			//Inicia o novo cliente
			aAnexos := {}
			cNomeArq  := "Boleto_"+Alltrim((cArqTmp)->E1_NUM) + Alltrim((cArqTmp)->E1_PARCELA)+"_"+dtos(MsDate())+"_"+SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)+".pdf"
			Aadd(aAnexos,cPathCli+cNomeArq)

		else
			//Adiciona o anexo para o mesmo cliente
			cNomeArq  := "Boleto_"+Alltrim((cArqTmp)->E1_NUM) + Alltrim((cArqTmp)->E1_PARCELA)+"_"+dtos(MsDate())+"_"+SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)+".pdf"
			Aadd(aAnexos,cPathCli+cNomeArq)

		EndIf

		cNumBco			:= ""
		If Empty((cArqTmp)->E1_NUMBCO)
			cNumBco			:= F591NNUM((cArqTmp)->A6_COD, (cArqTmp)->A6_AGENCIA, (cArqTmp)->A6_NUMCON, cSubCta, nTamNumBco)
		else
			cNumBco			:= (cArqTmp)->E1_NUMBCO
		EndIf

		SE1->(DbGoTo((cArqTmp)->RECSE1))
		nSaldo := SaldoTit((cArqTmp)->E1_PREFIXO,(cArqTmp)->E1_NUM,(cArqTmp)->E1_PARCELA,(cArqTmp)->E1_TIPO,(cArqTmp)->E1_NATUREZ,"R",;
							(cArqTmp)->E1_CLIENTE,1,,,(cArqTmp)->E1_LOJA,,0/*nTxMoeda*/)

		aObs1 := {}
		aObs2 := {} //RunBlJob
		//Preenchimento das observações
		If !Empty(SuperGetMv( "MV_XMSG1", .F., "Maiores informações no site www.grupogreencard.com.br" ))
			aAdd(aObs1, SuperGetMv( "MV_XMSG1", .F., "Maiores informações no site www.grupogreencard.com.br" ) )
		Endif

		If !Empty((cArqTmp)->E1_NFELETR)
			If !Empty((cArqTmp)->E1_PARCELA)
				aAdd(aObs2, "Nota Fiscal Eletronica de Serviço: "+Alltrim((cArqTmp)->E1_NFELETR)+"/ Parcela: "+Alltrim((cArqTmp)->E1_PARCELA) )
			Else
				aAdd(aObs2, "Nota Fiscal Eletronica de Serviço: "+Alltrim((cArqTmp)->E1_NFELETR) )
			EndIf
		EndIf
		
		If !Empty((cArqTmp)->A1_XDPROTE)
			aAdd(aObs2, "Protestar após "+Alltrim((cArqTmp)->A1_XDPROTE)+" dias do vencimento" )
		EndIf

		If !Empty(SuperGetMv( "MV_XMSG2", .F., "Valor em Reais" ))
			aAdd(aObs2, SuperGetMv( "MV_XMSG2", .F., "Maiores informações no site www.grupogreencard.com.br" ) )
		Endif

		If (cArqTmp)->A1_XJBOLET > 0
			aAdd(aObs2, "Após vencimento cobrar juros diários de R$ "+ Alltrim(Transform( ((cArqTmp)->E1_VALOR*((cArqTmp)->A1_XJBOLET/100))/30, X3PICTURE("E1_VALOR"))) )
		Endif

		//If (cArqTmp)->A1_XTBOLET > 0
		If (cArqTmp)->E1_ACRESC > 0 
			aAdd(aObs2, "Tarifa bancária de R$ "+ Alltrim(Transform((cArqTmp)->E1_ACRESC, X3PICTURE("E1_VALOR")))+ " já inclusa no valor do boleto"  )
		Endif

		If (cArqTmp)->A1_XDBOLET != 0
			aAdd(aObs2, "Conceder desconto de R$ "+Alltrim(Transform((cArqTmp)->E1_VALOR*(cArqTmp)->A1_XDBOLET/100, X3PICTURE("E1_VALOR")))+" até o Vencimento, sobre o valor do Boleto."  )
		Endif


		//Codigo de barras
		cCodBar := u_GRN00004(1,;//Opção do codigo de barras (1-Codigo de barras / 2-Codigo de barras digitavel)
		cCarteira,;//Carteira
		Alltrim((cArqTmp)->A6_COD),; //Banco
		Alltrim((cArqTmp)->A6_AGENCIA),; //Agencia
		Alltrim((cArqTmp)->A6_DVAGE),; //Digito da agencia
		Alltrim((cArqTmp)->A6_NUMCON),; //Numero da conta
		Alltrim((cArqTmp)->A6_DVCTA),; //Digito da conta
		Alltrim(cNumBco),; //Nosso numero
		STOD((cArqTmp)->E1_VENCTO),; //Data de vencimento
		nSaldo) //Valor


		//Codigo de barras digitavel
		cCodBDig := u_GRN00004(2,;//Opção do codigo de barras (1-Codigo de barras / 2-Codigo de barras digitavel)
		cCarteira,;//Carteira
		Alltrim((cArqTmp)->A6_COD),; //Banco
		Alltrim((cArqTmp)->A6_AGENCIA),; //Agencia
		Alltrim((cArqTmp)->A6_DVAGE),; //Digito da agencia
		Alltrim((cArqTmp)->A6_NUMCON),; //Numero da conta
		Alltrim((cArqTmp)->A6_DVCTA),; //Digito da conta
		Alltrim(cNumBco),; //Nosso numero
		STOD((cArqTmp)->E1_VENCTO),; //Data de vencimento
		nSaldo) //Valor

		SE1->(DbGoTo((cArqTmp)->RECSE1))
		Reclock("SE1",.F.)

		If Empty(SE1->E1_NUMBCO)
			SE1->E1_NUMBCO := cNumBco
		Endif

		SE1->E1_CODBAR := cCodBar
		SE1->E1_CODDIG := cCodBDig
		SE1->(MsUnLock())

		//Digito verificador do nosso numero
		If Alltrim(cBco) == "237"
			cDvNN := U_DvNN237(cCarteira, cNumBco)
		ElseIf Alltrim(cBco) == "341"
			cDvNN := U_DvNN341(Alltrim((cArqTmp)->A6_AGENCIA), Alltrim((cArqTmp)->A6_NUMCON), cCarteira, cNumBco)
		EndIf

		//aObs := GetObsBol((cArqTmp)->RECSE1)
		//RunBlJob
		U_GRN00001(cNomeArq,;
			cPathCli,;
			cCodBar,;
			cCodBDig,;
			Alltrim(SM0->M0_NOMECOM),;
			cCarteira+"/"+Alltrim(cNumBco)+Iif(!Empty(cDvNN), "-"+cDvNN,"" ),;
			STOD((cArqTmp)->E1_VENCTO),;
			STOD((cArqTmp)->E1_EMISSAO),;
			SUBSTR((cArqTmp)->E1_NUM,2,Len(SE1->E1_NUM))+(cArqTmp)->E1_PARCELA /*Alltrim((cArqTmp)->E1_NFELETR)*/,;
			cCarteira,;
			Alltrim((cArqTmp)->A6_AGENCIA),;
			Alltrim((cArqTmp)->A6_NUMCON)+"-"+Alltrim((cArqTmp)->A6_DVCTA),;
			nSaldo,;
			(cArqTmp)->A1_NOME,;
			(cArqTmp)->A1_CGC,;
			"R$",;
			"NAO",;
			STOD((cArqTmp)->E1_EMISSAO),;
			STOD((cArqTmp)->E1_EMISSAO),;
			"",;
			"DM",;
			Alltrim(SM0->M0_CGC),;
			aObs1,;//Obs1
			aObs2,;//Obs2
			Alltrim((cArqTmp)->A1_END)+" - "+Alltrim((cArqTmp)->A1_BAIRRO)+" - "+Alltrim((cArqTmp)->A1_MUN)+"/"+Alltrim((cArqTmp)->A1_EST)+" - Cep: "+Alltrim((cArqTmp)->A1_CEP),;
			.F.,;
			Alltrim((cArqTmp)->A1_PESSOA)=="J",;
			cCodBco,;
			cNomBco,;
			(cArqTmp)->E1_DESCONT,;
			(cArqTmp)->E1_MULTA,;
							"Até o vencimento preferencialmente no "+Alltrim(cNomBco)+", apos vencimento somente no "+Alltrim(cNomBco),;
			cImgBco,;
			lImpPdf,;
			Nil;
			)

		(cArqTmp)->(DbSkip())
	EndDo


	cAnexos := ""
	For nX := 1  To Len(aAnexos)
		If nX == 1
			cAnexos += aAnexos[nX]
		Else
			cAnexos += ";"+aAnexos[nX]
		Endif
	Next

	If Select(cArqTmp) > 0
		(cArqTmp)->(DbCloseArea())
	EndIf

	RestArea(aArea)
Return aAnexos


/*/{Protheus.doc} RunBlTela
	
	Processa a geração do boleto e apresenta na tela

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
Static Function RunBlTela(cPrefDe, cPrefAte, cNumDe, cNumAte, cParcDe, cParcAte, cTipoDe, cTipoAte,;
		dEmisDe, dEmisAte, cBco, cAgencia, cConta, cSubCta, lJob, lImpPdf, cPedido, cVencrea)

	Local aArea 			:= GetArea()
	Local cArqTmp   		:= GetNextAlias()
	Local cNomeArq 			:= "Boleto_"+dtos(MsDate())+"_"+SUBSTR(TIME(),1,2)+SUBSTR(TIME(),4,2)+SUBSTR(TIME(),7,2)
	Local cPathCli			:= ""
	Local cCodBar			:= ""
	Local cCodBDig			:= ""
	Local cCarteira			:= "109"
	Local lImp				:= .F.
	Local oPrint			:= Nil
	Local cChvNfe			:= ""
	Local cNomBco			:= ""
	Local cImgBco			:= ""
	Local cCodBco			:= ""
	Local aObs1				:= {}
	Local aObs2				:= {}
	Local cNumBco			:= ""
	Local nTamNumBco 		:= 0
	Local cDvNN				:= ""

	Default cPrefDe		:= ""
	Default cPrefAte	:= ""
	Default cNumDe		:= ""
	Default cNumAte		:= ""
	Default cParcDe		:= ""
	Default cParcAte	:= ""
	Default cTipoDe		:= ""
	Default cTipoAte	:= ""
	Default dEmisDe		:= CTOD('')
	Default dEmisAte	:= CTOD('')
	Default cBco		:= ""
	Default cAgencia	:= ""
	Default cConta		:= ""
	Default cSubCta		:= ""
	Default lJob	:= .T.
	Default lImpPdf		:= .T.

	//Criação do diretorio para gravação do arquivo em pdf
	MakeDir(AllTrim(PASTAPDF))
	cPathCli := AllTrim(PASTAPDF)


	If Alltrim(cBco) == "341"
		cNomBco			:= "ITAÚ S.A"
		cImgBco			:= "logoitau.jpg"
		cCodBco			:= "341-7"
		cCarteira		:= "109"
		nTamNumBco		:= 8
	ElseIf Alltrim(cBco) == "237"
		cNomBco			:= "BRADESCO"
		cImgBco			:= "logobradesco.jpeg"
		cCodBco			:= "237-2"
		cCarteira		:= "09"
		nTamNumBco		:= 11
	Endif

	BeginSql Alias cArqTmp

	SELECT

		E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_SALDO, E1_EMISSAO, E1_VENCTO, E1_NUMBCO, SE1.R_E_C_N_O_ RECSE1, 
		E1_DESCONT, E1_MULTA, E1_VALOR, E1_CODBAR, E1_CODDIG, E1_NATUREZ, E1_CLIENTE, E1_LOJA, E1_ACRESC, E1_NFELETR, 
		A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_CGC, A1_END, A1_CEP, A1_BAIRRO, A1_MUN, A1_EST, A1_EMAIL, A1_PESSOA, A1_XDPROTE, A1_XJBOLET,
		A1_XTBOLET, A1_XDBOLET,
		EA_PORTADO, EA_AGEDEP, EA_NUMCON,
		A6_COD, A6_AGENCIA, A6_DVAGE, A6_NUMCON, A6_DVCTA

		FROM %Table:SE1% SE1

		INNER JOIN %Table:SA1% SA1
		ON SA1.A1_FILIAL = %xFilial:SA1%
		AND SA1.A1_COD = SE1.E1_CLIENTE
		AND SA1.A1_LOJA = SE1.E1_LOJA
		AND SA1.%notdel% 

		INNER JOIN %Table:SEA% SEA
		ON SEA.EA_FILIAL = SE1.E1_FILIAL
		AND SEA.EA_PREFIXO = SE1.E1_PREFIXO
		AND SEA.EA_NUM = SE1.E1_NUM
		AND SEA.EA_PARCELA = SE1.E1_PARCELA
		AND SEA.EA_TIPO = SE1.E1_TIPO
		AND SEA.EA_NUMBOR = SE1.E1_NUMBOR
		AND SEA.EA_PORTADO = %Exp:cBco%
		AND SEA.%notdel% 

		INNER JOIN %Table:SA6% SA6
		ON SA6.A6_FILIAL= %xFilial:SA6%
		AND SA6.A6_COD = SEA.EA_PORTADO
		AND SA6.A6_AGENCIA = SEA.EA_AGEDEP
		AND SA6.A6_NUMCON = SEA.EA_NUMCON
		AND SA6.%notdel%

		WHERE SE1.E1_FILIAL = %xFilial:SE1%
		AND SE1.E1_PREFIXO BETWEEN %Exp:cPrefDe% AND %Exp:cPrefAte%
		AND SE1.E1_NUM BETWEEN %Exp:cNumDe% AND %Exp:cNumAte%
		AND SE1.E1_PARCELA BETWEEN %Exp:cParcDe% AND %Exp:cParcAte%
		AND SE1.E1_TIPO BETWEEN %Exp:cTipoDe% AND %Exp:cTipoAte%
		AND SE1.E1_EMISSAO BETWEEN %Exp:dtos(dEmisDe)% AND %Exp:dtos(dEmisAte)%
		AND SE1.E1_NUMBOR != ''
		AND SE1.%notdel% 
		ORDER BY E1_CLIENTE, E1_LOJA, E1_NUM, E1_PARCELA

	EndSql

	//Criação do objeto do boleto
	//RunBlTela
	oPrint 	:= FWMSPrinter():New(cNomeArq, IMP_PDF,.F. ,Iif(lImpPdf, "",AllTrim(cPathCli)),.T.,,,,,.F.,,lImpPdf/*Não  apresenta o pdf*/)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(10,10,10,10)

	//Envia boletos por e-mail
	While (cArqTmp)->(!Eof())

		If ((cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM $ cChvNfe)

			If Empty(cChvNfe) .Or. !((cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM $ cChvNfe)
				cChvNfe += (cArqTmp)->E1_PREFIXO+(cArqTmp)->E1_NUM+"|"
			EndIf

			(cArqTmp)->(DbSkip());loop
		EndIf

		SE1->(DbGoTo((cArqTmp)->RECSE1))
		nSaldo := SaldoTit((cArqTmp)->E1_PREFIXO,(cArqTmp)->E1_NUM,(cArqTmp)->E1_PARCELA,(cArqTmp)->E1_TIPO,(cArqTmp)->E1_NATUREZ,"R",;
							(cArqTmp)->E1_CLIENTE,1,,,(cArqTmp)->E1_LOJA,,0/*nTxMoeda*/)

		lImp := .T.

		aObs1 := {}
		aObs2 := {} //RunBlTela
		//Preenchimento das observações
		If !Empty(SuperGetMv( "MV_XMSG1", .F., "Maiores informações no site www.grupogreencard.com.br" ))
			aAdd(aObs1, SuperGetMv( "MV_XMSG1", .F., "Maiores informações no site www.grupogreencard.com.br" ) )
		Endif

		If !Empty((cArqTmp)->E1_NFELETR)
			If !Empty((cArqTmp)->E1_PARCELA)
				aAdd(aObs2, "Nota Fiscal Eletronica de Serviço: "+Alltrim((cArqTmp)->E1_NFELETR)+"/ Parcela: "+Alltrim((cArqTmp)->E1_PARCELA) )
			Else
				aAdd(aObs2, "Nota Fiscal Eletronica de Serviço: "+Alltrim((cArqTmp)->E1_NFELETR) )
			EndIf
		EndIf

		If !Empty((cArqTmp)->A1_XDPROTE)
			aAdd(aObs2, "Protestar após "+Alltrim((cArqTmp)->A1_XDPROTE)+" dias do vencimento" )
		EndIf

		If !Empty(SuperGetMv( "MV_XMSG2", .F., "Valor em Reais" ))
			aAdd(aObs2, SuperGetMv( "MV_XMSG2", .F., "Maiores informações no site www.grupogreencard.com.br" ) )
		Endif

		If (cArqTmp)->A1_XJBOLET > 0
			aAdd(aObs2, "Após vencimento cobrar juros diários de R$ "+ Alltrim(Transform( ((cArqTmp)->E1_VALOR*((cArqTmp)->A1_XJBOLET/100))/30, X3PICTURE("E1_VALOR"))) )
		Endif

		//If (cArqTmp)->A1_XTBOLET > 0
		If (cArqTmp)->E1_ACRESC > 0 
			aAdd(aObs2, "Tarifa bancária de R$ "+ Alltrim(Transform((cArqTmp)->E1_ACRESC, X3PICTURE("E1_VALOR")))+ " já inclusa no valor do boleto"  )
		Endif

		If (cArqTmp)->A1_XDBOLET != 0
			aAdd(aObs2, "Conceder desconto de R$ "+Alltrim(Transform((cArqTmp)->E1_VALOR*(cArqTmp)->A1_XDBOLET/100, X3PICTURE("E1_VALOR")))+" até o Vencimento, sobre o valor do Boleto."  )
		Endif


		cNumBco			:= ""
		If Empty((cArqTmp)->E1_NUMBCO)
			cNumBco			:= F591NNUM((cArqTmp)->A6_COD, (cArqTmp)->A6_AGENCIA, (cArqTmp)->A6_NUMCON, cSubCta, nTamNumBco)
		else
			cNumBco			:= (cArqTmp)->E1_NUMBCO
		EndIf



		//Codigo de barras
		cCodBar := u_GRN00004(1,;//Opção do codigo de barras (1-Codigo de barras / 2-Codigo de barras digitavel)
		cCarteira,;//Carteira
		Alltrim((cArqTmp)->A6_COD),; //Banco
		Alltrim((cArqTmp)->A6_AGENCIA),; //Agencia
		Alltrim((cArqTmp)->A6_DVAGE),; //Digito da agencia
		Alltrim((cArqTmp)->A6_NUMCON),; //Numero da conta
		Alltrim((cArqTmp)->A6_DVCTA),; //Digito da conta
		Alltrim(cNumBco),; //Nosso numero
		STOD((cArqTmp)->E1_VENCTO),; //Data de vencimento
		nSaldo) //Valor


		//Codigo de barras digitavel
		cCodBDig := u_GRN00004(2,;//Opção do codigo de barras (1-Codigo de barras / 2-Codigo de barras digitavel)
		cCarteira,;//Carteira
		Alltrim((cArqTmp)->A6_COD),; //Banco
		Alltrim((cArqTmp)->A6_AGENCIA),; //Agencia
		Alltrim((cArqTmp)->A6_DVAGE),; //Digito da agencia
		Alltrim((cArqTmp)->A6_NUMCON),; //Numero da conta
		Alltrim((cArqTmp)->A6_DVCTA),; //Digito da conta
		Alltrim(cNumBco),; //Nosso numero
		STOD((cArqTmp)->E1_VENCTO),; //Data de vencimento
		nSaldo) //Valor

		SE1->(DbGoTo((cArqTmp)->RECSE1))
		Reclock("SE1",.F.)

		If Empty(SE1->E1_NUMBCO)
			SE1->E1_NUMBCO := cNumBco
		Endif

		SE1->E1_CODBAR := cCodBar
		SE1->E1_CODDIG := cCodBDig
		SE1->(MsUnLock())

		//Digito verificador do nosso numero
		If Alltrim(cBco) == "237"
			cDvNN := U_DvNN237(cCarteira, cNumBco)
		ElseIf Alltrim(cBco) == "341"
			cDvNN := U_DvNN341(Alltrim((cArqTmp)->A6_AGENCIA), Alltrim((cArqTmp)->A6_NUMCON), cCarteira, cNumBco)			
		EndIf

		//aObs := GetObsBol((cArqTmp)->RECSE1)
		//RunBlTela
		U_GRN00001(cNomeArq,;
			cPathCli,;
			cCodBar,;
			cCodBDig,;
			Alltrim(SM0->M0_NOMECOM),;
			cCarteira+"/"+Alltrim(cNumBco)+Iif(!Empty(cDvNN), "-"+cDvNN,"" ),;
			STOD((cArqTmp)->E1_VENCTO),;
			STOD((cArqTmp)->E1_EMISSAO),;
			Alltrim((cArqTmp)->E1_NFELETR) /*SUBSTR((cArqTmp)->E1_NUM,2,Len(SE1->E1_NUM))+(cArqTmp)->E1_PARCELA*/,;
			cCarteira,;
			Alltrim((cArqTmp)->A6_AGENCIA),;
			Alltrim((cArqTmp)->A6_NUMCON)+"-"+Alltrim((cArqTmp)->A6_DVCTA),;
			nSaldo,;
			(cArqTmp)->A1_NOME,;
			(cArqTmp)->A1_CGC,;
			"R$",;
			"NAO",;
			STOD((cArqTmp)->E1_EMISSAO),;
			STOD((cArqTmp)->E1_EMISSAO),;
			"",;
			"DM",;
			Alltrim(SM0->M0_CGC),;
			aObs1,;//Obs1
			aObs2,;//Obs2
			Alltrim((cArqTmp)->A1_END)+" - "+Alltrim((cArqTmp)->A1_BAIRRO)+" - "+Alltrim((cArqTmp)->A1_MUN)+"/"+Alltrim((cArqTmp)->A1_EST)+" - Cep: "+Alltrim((cArqTmp)->A1_CEP),;
			.F.,;
			Alltrim((cArqTmp)->A1_PESSOA)=="J",;
			cCodBco,;
			cNomBco,;
			(cArqTmp)->E1_DESCONT,;
			(cArqTmp)->E1_MULTA,;
			"Até o vencimento preferencialmente no "+Alltrim(cNomBco)+", apos vencimento somente no "+Alltrim(cNomBco),;
			cImgBco,;
			lImpPdf,;
			oPrint;
			)

		(cArqTmp)->(DbSkip())
	EndDo

	//Envia e-mail para o cliente
	If lImp
		oPrint:Preview()
	Else
		Aviso("Atenção","Nenhum boleto encontrado para o banco '"+Alltrim(cBco)+"'  agencia '"+Alltrim(cAgencia)+"' e Conta '"+Alltrim(cConta)+"' ",{"Ok"},2)
	EndIf

	If Select(cArqTmp) > 0
		(cArqTmp)->(DbCloseArea())
	EndIf

	RestArea(aArea)
Return



/*/{Protheus.doc} GetObsMail
	
	Retorna a observação do e-mail

	@type function
    @author TOTVS
    @since 07/07/2022
    @version 1.0
/*/
Static Function GetObsBol(nRecSe1)

	Local aArea := GetArea()
	Local aRet 	:= {}

	Default nRecSe1 := 0

	If nRecSe1 != 0
		DbSelectArea("SE1")
		DbSetorder(1)
		SE1->(DbGoTo(nRecSe1))

		Aadd(aRet, "Após vencimento cobrar mora de R$ "+Alltrim(Transform(((IIf(SE1->E1_PREFIXO<>"RPS",SE1->E1_SALDO,SE1->E1_SALDO-(SE1->E1_CSLL +SE1->E1_COFINS +SE1->E1_PIS +SE1->E1_IRRF +SE1->E1_INSS))*1)/100)/30,"@E 99,999,999.99"))+ " ao dia")
		Aadd(aRet, "Após "+DTOC(SE1->E1_VENCTO)+" cobrar multa de R$ "+Alltrim(Transform(((IIf(SE1->E1_PREFIXO<>"RPS",SE1->E1_SALDO,SE1->E1_SALDO-(SE1->E1_CSLL +SE1->E1_COFINS +SE1->E1_PIS +SE1->E1_IRRF +SE1->E1_INSS))*2)/100),"@E 99,999,999.99")))

		DbSelectArea("SEE")
		Dbsetorder(1) // EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA
		If SEE->(DbSeek(FwXFilial("SEE") + SE1->E1_PORTADO ))
			Aadd(aRet, "Protestar dia " + cValtoChar(SE1->E1_VENCTO+VAL(SEE->EE_DIASPRT))+"." )

		EndIf
	Endif


	RestArea(aArea)
Return aRet


/*/{Protheus.doc} F591NNUM
	
	Retorna o numero a ser ravado no campo E1_NUMBCO

	@type function
    @author TOTVS
    @since 07/07/2022
    @version 1.0
/*/
Static Function F591NNUM(cBanco, cAgencia, cConta, cSubConta, nTam)

	Local cNumero := ""

	Default nTam 		:= 9//TamSx3("EE_FAXATU")[1]
	Default cBanco		:= ""
	Default cAgencia	:= ""
	Default cConta		:= ""
	Default cSubConta	:= ""

	DbSelectArea("SEE")
	DbSetOrder(1)

	If SEE->(DbSeek(FWxFilial("SEE");
			+PadR(cBanco, TAMSX3("EE_CODIGO")[1] ) ;
			+PadR(cAgencia, TAMSX3("EE_AGENCIA")[1] );
			+PadR(cConta, TAMSX3("EE_CONTA")[1] );
			+PadR(cSubConta, TAMSX3("EE_SUBCTA")[1] );
			))

		// Enquanto nao conseguir criar o semaforo, indica que outro usuario
		// esta tentando gerar o nosso numero.
		cNumero := StrZero(Val(SEE->EE_FAXATU),nTam)

		While !MayIUseCode( SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))  //verifica se esta na memoria, sendo usado
			cNumero := Soma1(cNumero)										// busca o proximo numero disponivel

		EndDo

		RecLock("SEE",.F.)
		SEE->EE_FAXATU := Soma1(cNumero, nTam)
		SEE->( MsUnlock() )

		Leave1Code(SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))
	EndIf

Return cNumero

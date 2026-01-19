#include "topconn.ch"
#include "rwmake.ch"
#Include 'protheus.ch'
#INCLUDE "XMLXFUN.CH"
#INCLUDE "SHELL.CH"
#INCLUDE "fivewin.CH"
#INCLUDE "tbiconn.CH"
#INCLUDE "colors.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "totvs.CH"
#INCLUDE "FWPrintSetup.ch"

/*/{Protheus.doc} DWPFIN101

	Copia do fonte FB101FIN
	Tem o objetivo de gerar o boelto em PDF 

	TODO
		[ X ] - LOG CV8
		[ ] - Segregar em funÁıes
		[ ] - Parametro onde vai copiar o boleto no servidor
		[ ] - Parametro para remover arquivo  PDF no servidor
		[ ] - Imagem no BODY
		[ X ] - Disponibilizar em " Outras AÁoes "  pela rotina FINA040
		[ ] - Abrir uma tela para digitar um e-mail secudario ao enviar pelo FINA040
		[ ] - Envio de e-mail pelo  WorkFlow - exemplo pelo fonte  DW_TITVENC.prw

@type function
@version  
@author LSSOUZA
@since 01/11/2022
@param lDanfe, logical, param_description
@return variant, return_description
/*/
User Function DWPFIN101( lDanfe, lFINA040, cIdNfe )
	Local aArea     := FWGetArea()
	//Local lRetorno  := .T.
	Local lDanfe    := PARAMIXB[1]
	Local lFINA040  := PARAMIXB[2]
	Local cIdNfe    := PARAMIXB[3]

	Local cProcesso := FunName()
	Local cIdCV8    := ""
	Local lCopySrv  := .T.

	Private Exec     := .F.
	Private _Convbb  := '3184803'

	DEFAULT lDanfe   := .F.
	DEFAULT cArqPDF  := ""
	DEFAULT lFINA040 := .F.

	// -- Se for chamado pela rotina para gerar em PDF de forma  em  backgroud e n„o apresentar a tela na rotina " padr„o "
	If !lDanfe
		DWEmTela()
	Else
		DWPelaDanfe( lDanfe, @cArqPDF, lFINA040, cIdNfe )
		
		// -- Workaround  caso alguma ocorrencia na geraÁ„o do arquivo fisico em PDF
		_cArqPDF := cArqPDF
		cArqPD_  := GetTempPath() + cArqPDF + ".PD_"
		cArqPDF  := GetTempPath() + cArqPDF + ".PDF"

		ProcLogAtu( "MENSAGEM", "Iniciando Workaround", "Variavel cArqPD_: " + cArqPD_ + " Variavel cArqPDF: " + cArqPDF + " Enviroment: " + GetEnvServer() + " ", "DWPFIN101", .T. )
		If File( cArqPDF )
			oFile := FWFileReader():New( cArqPDF )
			If oFile:Open()
				nTamanho := oFile:GetFileSize()
				oFile:Close()
			EndIf
			FreeObj( oFile )
			
			// -- Se o arquivo PDF gerar " zerado ",  efetua uma saida contorno
			If nTamanho == 0

				ProcLogAtu( "ALERTA", "Arquivo Boleto PDF ZERADO" + cValToChar( nTamanho ),, "DWPFIN101", .T. )
				FErase( cArqPDF )				
				FRenameEx( cArqPD_, cArqPDF )				
			EndIf

			// -- Copia o arquivo que esta no computador local para o servidor
			lCopySrv := CpyT2S( cArqPDF, "\Temp\", .T. )

			If !lCopySrv
				ProcLogAtu( "ERRO", "N„o foi possÌvel copiar o arquivo para o SERVIDOR",, "DWPFIN101", .T. )
			EndIf

			// -- Remove o arquivo gravado na pasta temporaria do computador do usuario
			FErase( cArqPDF )

			If lCopySrv
				cArqPDF := "\Temp\" + _cArqPDF + ".PDF"
			EndIf
			ProcLogAtu( "MENSAGEM", "Finalicado Workaround", "Variavel cArqPD_: " + cArqPD_ + " Variavel cArqPDF: " + cArqPDF + " Enviroment: " + GetEnvServer() + " ", "DWPFIN101", .T. )			

			If lFINA040
				ProcLogIni( {}, cProcesso, , @cIdCV8 )
				ProcLogAtu( "INICIO", "Boleto em PDF gerado com sucesso e enviando e-mail",,, .T. ) 

				// Se enviou e-mail com sucesso
				If !EnviaBoletoEmail( cArqPDF )

					ProcLogAtu( "ERRO", "Envio do boleto por e-mail n„o foi possivel ser enviado.",,, .T. )
					//FwAlertError( "", "Envio do boleto por e-mail n„o foi possivel ser enviado." + CRLF + CRLF + "Favor verificar com o time da TI" )
				Else
								
					ProcLogAtu( "MENSAGEM", "Gerado e enviado por e-mail  com sucesso o PDF do boleto: " + SE1->E1_NUM + " pela rotina DWPFIN101",,, .T. )
				EndIf
				ProcLogAtu( "FIM", "Finalizado geracao de boleto em PDF e envio por e-mail",,, .T. ) 			
			EndIf
		EndIf
	Endif

FWRestArea( aArea )
Return cArqPDF


Static Function DWEmTela()
	//Local aMarked     := {}
	Local aCampos     := {}
	//Local _lVisualiza := .t.

	aAdd(aCampos, {"E1_FILIAL"  , "Filial"     , "@!"              })
	aAdd(aCampos, {"E1_NOMCLI"  , "Cliente"    , "@!"              })
	aAdd(aCampos, {"E1_PREFIXO" , "Prefixo"    , "@!"              })
	aAdd(aCampos, {"E1_NUM"     , "Titulo"     , "@!"              })
	aAdd(aCampos, {"E1_PARCELA" , "Parcela"    , "@!"              })
	aAdd(aCampos, {"E1_VALOR"   , "Valor"      , "@E 9,999,999.99" })
	aAdd(aCampos, {"E1_VENCTO"  , "Vencimento" ,                   })


	cPerg := PADR(("FB101FIN"+ cFilAnt),LEN(SX1->X1_GRUPO)," ")

	ValidPerg()
	Pergunte(cPerg,.F.)

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Variaveis utilizadas para parametros                         ≥
	//≥ mv_par01           // Prefixo De                             ≥
	//≥ mv_par02           // Prefixo Ate                            ≥
	//≥ mv_par03           // Titulo De                              ≥
	//≥ mv_par04           // Titulo Ate                             ≥
	//≥ mv_par05           // Banco p/ Emissao                       ≥
	//≥ mv_par06           // Agencia                                ≥
	//≥ mv_par07           // Conta                                  ≥
	//≥ mv_par08           // Sub-Conta                              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

	DbSelectArea("SE1")
	If Pergunte (cPerg,.T.)
		
		_aBancos := {}
		aAdd(_aBancos,'001')	// Banco do Brasil
		aAdd(_aBancos,'341')	// Banco Itau - 20180928
		//aAdd(_aBancos,'041')	// Banco Banrisul
		//aAdd(_aBancos,'399')	// Banco HSBC
		//aAdd(_aBancos,'237')	// Banco BRADESCO
		
		If aScan(_aBancos,mv_par05) == 0
			MsgBox('Banco ainda nao liberado','ATENCAO!!!','STOP')
			Return
		EndIf
		
		cIndexName := Criatrab(Nil,.F.)
		cIndexKey  := "E1_PREFIXO + E1_NUM + E1_PARCELA"
		cFilter    := "E1_PREFIXO >= '" + mv_par01 + "' .and. "
		cFilter    += "E1_PREFIXO <= '" + mv_par02 + "' .and. "
		cFilter    += "E1_NUM >= '" + mv_par03 + "' .and. "
		cFilter    += "E1_NUM <= '" + mv_par04 + "' .and. "
		cFilter    += "E1_SALDO > 0  .and. "
		cFilter    += "E1_BOLETO <> '2'  .and. " //20201005 - Marchi - IntegraÁ„o B2B - Duplicadas de pedidos ‡ vista/cart„o n„o devem gerar boleto para o cliente
		cFilter    += "E1_FILIAL = '"+xFilial('SE1')+"' "
		
		IndRegua("SE1", cIndexName, cIndexKey,, cFilter, "Aguarde. Selecionando Registros....")
		DbSelectArea("SE1")
		
		DbGoTop()
		cMarca    := getmark()
		linverte  := .T.
		cCadastro := "Emissao de Titulos"
		aRotina   := MenuDef()
		
		aCores := {}
		aAdd(aCores, {"E1_BOLIMP == 'N'",'BR_AZUL'})
		aAdd(aCores, {"E1_BOLIMP == 'C'",'DISABLE'})
		aAdd(aCores, {"E1_BOLIMP == 'S'",'BR_VERDE'})
		Markbrow("SE1","E1_OK",,,@linverte,@cmarca,,aCores)
		
		DbSelectArea("SE1")
		DbCloseArea()
		ChkFile('SE1')
	EndIf

Return


Static Function DWPelaDanfe( lDanfe, cArqPDF, lFINA040, cIdNfe )
	Local lRetorno := .T.
	Local aArea    := FWGetArea()

	cPerg := PADR(("FB101FIN"+ cFilAnt),LEN(SX1->X1_GRUPO)," ")
	Pergunte(cPerg,.F.)

	If !lFINA040
		MV_PAR01 := Subs( cIdNfe, 1, 3 ) // SF2->F2_SERIE   // Prefixo De      
		MV_PAR02 := Subs( cIdNfe, 1, 3 ) // SF2->F2_SERIE   // Prefixo Ate     
		MV_PAR03 := Subs( cIdNfe, 4, 9 ) // SF2->F2_DOC     // Titulo De       
		MV_PAR04 := Subs( cIdNfe, 4, 9 ) // SF2->F2_DOC     // Titulo Ate      
	Else
		MV_PAR01 := SE1->E1_PREFIXO   // Prefixo De      
		MV_PAR02 := SE1->E1_PREFIXO   // Prefixo Ate     
		MV_PAR03 := SE1->E1_NUM     // Titulo De       
		MV_PAR04 := SE1->E1_NUM     // Titulo Ate      
	EndIf

	MV_PAR05 := "001"          	// Banco p/ Emissao
	MV_PAR06 := "34126"         // Agencia         
	MV_PAR07 := "45489     "    // Conta           
	MV_PAR08 := "000"          	// Sub-Conta       

	FIN101MontaRel( lDanfe, @cArqPDF, lFINA040 )

	FWRestArea( aArea )
Return lRetorno

Static Function FIN101MontaRel( lDanfe, cArqPDF, lFINA040 )
	Local aArea         := FWGetArea()
	Local i             := 1
	Local n             := 0
	Local aBitmap
	//Local a3
	//Local aDadosBanco - 20181001 - Alterada para private
	Local aDatSacado
	Local aBolText
	Local aDadosEmp     := {}
	Private aDadosBanco := {}

	DEFAULT lDanfe      := .F.
	DEFAULT cArqPDF     := ""
	DEFAULT lFINA040    := .F.

	SetPrvt("_WDFIN,_WDIAS,_WPERJUR,_WDTDES,_WVALDFIN")

	//Objetos para tamanho e tipo das fontes
	oFont8   := TFont():New("Times New Roman",,8 ,,.F.,,,,,.F.)
	oFont9  := TFont():New("Times New Roman",,9,,.T.,,,,,.F.)
	oFont10CN:= TFont():New("Courier New",,10,,.T.,,,,,.F.)
	oFont10  := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
	oFont12  := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
	oFont16  := TFont():New("Times New Roman",,16,,.T.,,,,,.F.)
	oFont18  := TFont():New("Times New Roman",,18,,.T.,,,,,.F.)
	oFont16n := TFont():New("Times New Roman",,15,,.T.,,,,,.F.)
	oFont24  := TFont():New("Times New Roman",,20,,.T.,,,,,.F.)
	oFont20CN:= TFont():New("Courier New",,20,,.T.,,,,,.F.)

	// -- Se for geraÁ„o de boleto em tela, ainda usa a funÁ„o  " antiga "  
	If !lDanfe

		oPrn:=TAVPrinter():New("Boleto Divibom")
		oPrn:Setup()           // Impressora Padr„o
		oPrn:SetPortrait()     // ou SetLanscape()
	Else

		nAddBco := 40
		nAddLin := 50
		nAddSay := 70
		nFatorH := 0.9
		nFatorV := 0.8
		nResol  := 72

		cArqPDF := "BOLETO-KIBON-" + MV_PAR03

		Private oPrn := FWMSPrinter():New( cArqPDF, 6, .T.,, .T. ) //FWMSPrinter():New(cFatura,IMP_PDF,.T.,cDirTmpFat,.T.,,@oPrint,,.T.,,,.F.)
		oPrn:SetResolution(nResol)
		oPrn:SetPortrait()
		oPrn:cPathPDF := AllTrim( GetTempPath() )
		oPrn:SetPaperSize(DMPAPER_A4)
		oPrn:SetMargin(60,60,60,60)
		oPrn:SetViewPDF(.F.)
	EndIf

	DbSelectArea("SA6")
	DbSetOrder(1)
	//If !DbSeek(xFilial("SA6")+mv_par05 + mv_par06 + mv_par07,.t.) - 20181001
	If DbSeek(xFilial("SA6")+mv_par05 + mv_par06 + mv_par07)
		// Numero do Banco
		aAdd(aDadosBanco, SA6->A6_COD)						       
		// Nome do Banco
		aAdd(aDadosBanco, SA6->A6_NREDUZ)
	Else //20181001 
		MsgBox("Banco / Agencia / Conta nao cadastrados" + chr(13) + mv_par05 + ' / ' + mv_par06 + ' / ' + mv_par07 ,"ATENCAO!!!","STOP")
		Return
	Endif

	aAdd(aDadosEmp, SM0->M0_NOMECOM)															// Nome da Empresa
	aAdd(aDadosEmp, SM0->M0_ENDCOB)																// EndereÁo
	aAdd(aDadosEmp, AllTrim(SM0->M0_BAIRCOB)+",  "+AllTrim(SM0->M0_CIDCOB)+", "+SM0->M0_ESTCOB)	// Complemento
	aAdd(aDadosEmp, "CEP: "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3))				// CEP
	aAdd(aDadosEmp, "FONE: " + SM0->M0_TEL)														// Telefones
	aAdd(aDadosEmp, "CNPJ: " + tran(SM0->M0_CGC, '@R 99.999.999/9999-99'))						// CNPJ
	aAdd(aDadosEmp, "I.E.: " + ALLTRIM(SM0->M0_INSC))												// Inscricao Estadual

	_aTit:= {}

	//DbSelectArea("SE1")
	DbGoTop()
	_nLinIni   := 0//_nLinIni   := 100   // linha inicial para alterar o tamanho da margem inicial de impressao //2013 - problema nao testado base teste

	// -- DWT - Luciano Souza - 20221018
	cChaveSE1 := FWxFilial("SE1") + mv_par01 + mv_par03
	SE1->(dbSetOrder(1))
	SE1->(DbSeek( cChaveSE1 ))

	Do While !Eof() .and. 	SE1->E1_PREFIXO >= mv_par01 .and. SE1->E1_PREFIXO <= mv_par02 .and. SE1->E1_NUM >= mv_par03 .and. ;
		SE1->E1_NUM <= mv_par04 .and. SE1->E1_SALDO > 0  .and. SE1->E1_FILIAL = xFilial("SE1")
		// Guarda Parametros Originais
		_xSlvpar05 := mv_par05
		_xSlvpar06 := mv_par06
		_xSlvpar07 := mv_par07
		_xSlvpar08 := mv_par08
		_aAreaSA6  := SA6->(GetArea())
		_aAreaSEE  := SEE->(GetArea())

		If !lDanfe  .and.  !Marked("E1_OK")
			DbSkip()
			Loop
		EndIf
		
		/*	If Alltrim(FBUSCACPO("SC5",1,xFilial("SC5")+SE1->E1_PEDIDO,"C5_INSTCOB")) == "ANTECIPADO"
		
		MsgBox("InstruÁ„o de CobranÁa = ANTECIPADO, TÌtulo n„o processado: "+SE1->E1_NUM ,"ATENCAO!!!","STOP")
		
		DbSelectArea("SE1")
		DbSkip()
		Loop
		EndIF
		*/
		If SE1->E1_TIPO #"NF" .And. SE1->E1_TIPO # "DP" .And. SE1->E1_TIPO # "FT"
			DbSelectArea("SE1")
			DbSkip()
			Loop
		EndIF
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		If !DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,.T.)
			MsgBox("Cliente " + SE1->E1_CLIENTE + "/" + SE1->E1_LOJA + " nao Cadastrado." ,"ATENCAO!!!","STOP")
			DbSelectArea("SE1")
			DbSkip()
			Loop
		else
			//_wDFIN  := SA1->A1_DESCFIN
			//_wDIAS  := SA1->A1_DIADESC
			//_wPERJUR:= SA1->A1_PERJUR
			//If _wDIAS>0
			//	_wDTDES:=SE1->E1_VENCTO-_wDIAS
			//Else
			_wDTDES:=SE1->E1_VENCTO
			//EndIF
			_wVALDFIN:=0
			
		Endif
		
		If SA1->A1_BOLETO <> 'S'
			DbSelectArea("SE1")
			DbSkip()
			Loop
		EndIf
		
		
		_cBkFil := cFilAnt
		_nBolIni := 0
		_nBolFim := 0
		_nrecno  := 0
		//por ter o mesmo banco em v·rias filiais foi convencionado que deveria ser pego sempre da filial 00
		
		cFilAnt := '00'
		DbSelectArea("SEE")
		DbSetOrder(1)
		If DbSeek(xFilial("SEE") + mv_par05 + mv_par06 + mv_par07 + mv_par08,.f.)
			//_nNumBco := val(SEE->EE_FAXATU)//SEE->EE_BOLATU
			//_nBolIni := val(SEE->EE_FAXINI)//SEE->EE_BOLINI
			//_nBolFim := val(SEE->EE_FAXFIM)//SEE->EE_BOLFIN
			//_nNumBco := val(SEE->EE_BOLATU)
			//_nBolIni := val(SEE->EE_BOLINI)
			//_nBolFim := val(SEE->EE_BOLFIN)		
			_nNumBco := SEE->EE_BOLATU
			_nBolIni := SEE->EE_BOLINI
			_nBolFim := SEE->EE_BOLFIN

			_nRecno  :=	SEE->(RECNO())
		Else
			MsgBox("Nao Econtrado Dados Param. Bancos na Filial '00'.", "ATENCAO!!!","STOP")
			DbSelectArea("SE1")
			exit
		Endif
		
		cFilAnt := _cBkFil
		
		
		DbSelectArea("SEE")
		DbSetOrder(1)
		If DbSeek(xFilial("SEE") + mv_par05 + mv_par06 + mv_par07 + mv_par08,.f.)
			_cBcoBol := SEE->EE_CODIGO
			_cAgeBol := SEE->EE_AGENCIA
			_cDigAge	:= SEE->EE_DVAGE//SEE->EE_VDIGAGE
			_cDigCon	:= SEE->EE_DVCTA //SEE->EE_VDIGCON
			_cCtaBol := SEE->EE_CONTA
		Else
			MsgBox("Nao Econtrado Dados Param. Bancos / Agencia / Conta / Sub-Conta CNAB " + chr(13) + mv_par05 + ' / ' + mv_par06 + ' / ' + mv_par07 + ' / ' + mv_par08, "ATENCAO!!!","STOP")
			DbSelectArea("SE1")
			exit
			
		EndIf
		
		If _nNumBco < _nBolIni .Or. _nNumBco > _nBolFim
			MsgBox("Intervalo Seq. Boleto Invalida Banco " + _cBcoBol,"ATENCAO!!!","STOP")
			DbSelectArea("SE1")
			DbSkip()
			Loop
		EndIF
		
		nOpc := 0
		If SE1->E1_BOLIMP == "S" .and. !(EMPTY(SE1->E1_NUMBCO))
			If SE1->E1_PORTADO == mv_par05
				//20131205 - retirado por solicitado do Diogo
				_nNumBco := SE1->E1_NUMBCO
				nOpc := 1
				/*If MsgBox("Boleto " + AllTrim(SE1->E1_NUMBCO) + " Titulo " + SE1->E1_NUM + " ja impresso","Confirma re-impressao??","YESNO")
					_nNumBco := SE1->E1_NUMBCO
					nOpc := 1
				Else
					nOpc := 3
					DbSelectArea("SE1")
					DbSkip()
					Loop
				Endif*/
			Else
				_cTexto := "Boleto " + AllTrim(SE1->E1_NUMBCO) + " Titulo " + SE1->E1_NUM + " ja impresso no Banco " + SE1->E1_PORTADO + chr(13)
				_cTexto += "Este boleto nao sera re-impresso"
				MsgBox(_cTexto, " ATENCAO!!!","STOP")
				nOpc := 3
				DbSelectArea("SE1")
				DbSkip()
				Loop
			Endif
		EndIf
		
		If nOpc == 0
			DbSelectArea("SE1")
			Reclock("SE1",.F.)
			SE1->E1_PORTADO := _cBcoBol
			MsUnlock()
			NossoNumero()
			_nNumBco := SE1->E1_NUMBCO
			if _cBcoBol == '399' .and. substr(alltrim(_nNumBco),6,5) >= '99000'
				Alert("Sequencial do banco chegando ao fim: "+substr(alltrim(_nNumBco),6,5)+". Favor contate o administrador.")
			Endif
		Endif
		
		aBitMap := {}
		aAdd(aBitMap, alltrim (GetSrvProfString("StartPath",""))+"banco"+mv_par05+".bmp")					   // logo do banco
		aAdd(aBitMap, alltrim (GetSrvProfString("StartPath",""))+"lgrl01.bmp"  )   				   // Logo da Empresa
		
		aDadosTit   := {}
		aAdd(aDadosTit, IIF(!EMPTY(SE1->E1_PREFIXO),SE1->E1_PREFIXO+" ","")+alltrim(SE1->E1_NUM)+alltrim(SE1->E1_PARCELA))           // N˙mero do tÌtulo
		aAdd(aDadosTit, SE1->E1_EMISSAO)						   // Data da emiss„o do tÌtulo
		aAdd(aDadosTit, Date())									   // Data da emiss„o do boleto
		aAdd(aDadosTit, SE1->E1_VENCTO)   						   // Data do vencimento
		aAdd(aDadosTit, SE1->E1_VALOR)							   // Valor do tÌtulo
		
		
		aadd(aDadosTit,ALLTRIM(SE1->E1_NUMBCO))
		
		
		aAdd(aDadosTit, DDATABASE)								   // Data do Processamento
		aAdd(aDadosTit, SE1->E1_DECRESC)								   // Data do Processamento
		aAdd(aDadosTit, SE1->(recno()))								   // RECNO para posicionar novamente no titulo depois
		
		/*20181001 - Movido o preenchimento das primeiras posiÁıes do array
		aDadosBanco := {}
		aAdd(aDadosBanco, SA6->A6_COD)						       // Numero do Banco
		
		// Nome do Banco
		aAdd(aDadosBanco, SA6->A6_NREDUZ)*/
		
		//AGENCIA
		aadd(aDadosBanco,ALLTRIM(SEE->EE_AGENCIA)+IIF(!EMPTY(SEE->EE_DVAGE),"-"+ALLTRIM(SEE->EE_DVAGE),""))
		
		//CONTA
		aadd(aDadosBanco,ALLTRIM(SEE->EE_CONTA)+IIF(!EMPTY(SEE->EE_DVCTA),"-"+ALLTRIM(SEE->EE_DVCTA),""))
		
		//cedente
		aadd(aDadosBanco,ALLTRIM(SEE->EE_CODEMP))
		
		_xCGCCPF    := IIf(Len(AllTrim(SA1->A1_CGC))<>14,Transform(SA1->A1_CGC,"@R 999.999.999-99"),Transform(SA1->A1_CGC,"@R 99.999.999/9999-99"))
		
		aDatSacado  := {}
		aAdd(aDatSacado, AllTrim(SA1->A1_NOME))									// Raz„o Social
		aAdd(aDatSacado, AllTrim(SA1->A1_COD))  // CÛdigo
		If !Empty(SA1->A1_ENDCOB)
			aAdd(aDatSacado, AllTrim(SA1->A1_ENDCOB )+" "+SA1->A1_BAIRROC)		// EndereÁo
		Else
			aAdd(aDatSacado, AllTrim(SA1->A1_END )+" "+SA1->A1_BAIRRO)		// EndereÁo
		EndIf
		If !Empty(SA1->A1_MUNC)
			aAdd(aDatSacado, AllTrim(SA1->A1_MUNC))									// Cidade
	/*	ElseIf !Empty(SA1->A1_MUNC)
			aAdd(aDatSacado, AllTrim(SA1->A1_MUNC))                                                                 // Cidade
	*/	Else
			aAdd(aDatSacado, AllTrim(SA1->A1_MUN))									// Cidade
		EndIf        
		
		If !Empty(SA1->A1_ESTC)
			aAdd(aDatSacado, SA1->A1_ESTC)												// Estado
		/*ElseIf !Empty(SA1->A1_ESTCOBR)
			aAdd(aDatSacado, SA1->A1_ESTCOBR)  */                                                                                        // Estado
		Else
			aAdd(aDatSacado, SA1->A1_EST)												// Estado
		EndIf
		_xCEPBANRI:=SA1->A1_CEP
		
		If !Empty(SA1->A1_CEPC)
			aAdd(aDatSacado, LEFT(SA1->A1_CEPC,5)+"-"+RIGHT(SA1->A1_CEPC,3))	// CEP
			_xCEPBANRI:=SA1->A1_CEPC
		Else
			aAdd(aDatSacado, LEFT(SA1->A1_CEP,5)+"-"+RIGHT(SA1->A1_CEP,3))	// CEP
			_xCEPBANRI:=SA1->A1_CEP
		EndIf
		aAdd(aDatSacado, _xCGCCPF)														// CNPJ
		
		AADD(_aTit, {oPrn,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText, n + 1, recno()})

		//Impress(oPrn,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText, n + 1)
		
		_nLinIni := 0	//_nLinIni := 100		//iif(_nLinIni == 100, 1830,100)
		++n
		
		// Retorna Parametros Originais
		RestArea(_aAreaSA6)
		RestArea(_aAreaSEE)
		mv_par05   := _xSlvpar05
		mv_par06   := _xSlvpar06
		mv_par07   := _xSlvpar07
		mv_par08   := _xSlvpar08
		
		DbSelectArea("SE1")
		dbSkip()
		++i
	Enddo
	_nMeio:= 0
	_nMeio:= IIF((Len(_aTit)/2)-Int(Len(_aTit)/2) == 0, Int(Len(_aTit)/2), Int(Len(_aTit)/2)+1)
	_nAux:= _nMeio
	_nx:= 0
	For i:= 1 To _nMeio
		_nLinIni := 0
		_nx++
		dbSelectArea("SE1")
		dbGoTo(_aTit[i, 9])            
		Impress(_aTit[i, 1], _aTit[i, 2], _aTit[i, 3], _aTit[i, 4], _aTit[i, 5], _aTit[i, 6], _aTit[i, 7], _nx)
		
		_nLinIni := 0
		_nAux++
		_nx++
		If _nAux <= Len(_aTit)  
			dbSelectArea("SE1")
			dbGoTo(_aTit[_nAux, 9])                        
			Impress(_aTit[_nAux, 1], _aTit[_nAux, 2], _aTit[_nAux, 3], _aTit[_nAux, 4], _aTit[_nAux, 5], _aTit[_nAux, 6], _aTit[_nAux, 7], _nx)
		EndIf
		_nLinIni := 0
	Next i

	If !lDanfe  .and.  _lVisualiza
		oPrn:Preview()       // Visualiza antes de imprimir
	Else

		// -- So imprimi se tem E1_SALDO > 0
		If Len( _aTit )  > 0
		
			oPrn:Print()
		EndIf
	EndIf

	/*
	oPrn:SaveAllAsJpeg( "\temp\1",1000, 1320, 150 )
	oPrn:SaveAllAsJpeg( "\temp\2",1000, 1320, 140 )
	oPrn:SaveAllAsJpeg( "\temp\3",1000, 1320, 140, 100 )
	oPrn:SaveAllAsJpeg( "\temp\4",1000, 1320, 150, 100 )
	oPrn:SaveAllAsJpeg( "\temp\5",1260, 1800, 200, 100 )
	*/

	//
	//oPrn:End()

	If !lDanfe

		EnviaBoletoEmail( cArqPDF )
	EndIf

	FWFreeObj( oPrn )
	oPrn := NIL

FWRestArea( aArea )	
Return


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Chamada da Funcao Impress()                                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function Impress(oPrn,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText, y)

/*STR_NUM[99] //20200821 klaus era DECLARE STR_NUM[99]
_XXA[5]	  //20200821 klaus era DECLARE _XXA[5]
_XXB[5]     //20200821 klaus era DECLARE _XXB[5] 

n := 0
aCoords1 := {2100,1900,2200,2300}
aCoords2 := {2370,1900,2440,2300}

AFILL(STR_NUM,0)

AFILL(_XXA,"A")
AFILL(_XXB,"A")
*/
//STR_NUM[99] //DECLARE
Local i
private STR_NUM := ARRAY(99)
private _XXA := ARRAY(5)
private _XXB := ARRAY(5)
AFILL(STR_NUM,0)
AFILL(_XXA,"A")
AFILL(_XXB,"A")

aCoords1 := {2100,1900,2200,2300}
aCoords2 := {2370,1900,2440,2300}
n := 0


//Ezequiel - Reposiciono a SE1 para gerar novamente o codigo de barras
dbSelectArea("SE1")
dbGoTo(aDadosTit[9])


CB_RN := CODIGOBARRAS()


if Mod(y, 2) == 0
	//oPrn:StartPage()       // Inicia uma Nova P·gina
	//_nLinIni -= 450
	// _nLinIni -= 460
	_nLinIni := 1250
else
	_nLinIni += -480
endif

o_Line(_nLinIni+0550 , 100 ,_nLinIni+0550 , 2300)
o_Line(_nLinIni+0470 , 550 ,_nLinIni+0550 , 0550)
o_Line(_nLinIni+0470 , 800 ,_nLinIni+0550 , 0800)

o_SayBitMap(_nLinIni+0440,100,aBitmap[1], 350, 90)

if mv_par05=='001'
	o_Say(_nLinIni+0470 , 0600, '001-9' ,oFont24 )
elseif mv_par05=='341'
	o_Say(_nLinIni+0470 , 0600, '341-7' ,oFont24 )
elseif mv_par05=='041'
	o_Say(_nLinIni+0470 , 0600, '041-8' ,oFont24 )
elseif mv_par05=='399'
	o_Say(_nLinIni+0470 , 0600, '399-9' ,oFont24 )
elseif _cBcoBol=='237'
	o_Say(_nLinIni+0470 , 0600, '237-2' ,oFont24 )
else
	o_Say(_nLinIni+0470 , 0600,_cBcoBol ,oFont24 )
endif

o_Say(_nLinIni+0490 ,850 ,CB_RN[2]    ,oFont12)
If mv_par05 == "341" .OR. mv_par05 == "001" //20181003
	o_Say(_nLinIni+0450 ,2055 ,"Recibo do Pagador"    ,oFont9)
Else
	o_Say(_nLinIni+0450 ,2055 ,"Recibo do Sacado"    ,oFont9)
EndIf

_nLinIni -= 90


o_Line(_nLinIni+0710 , 0100 , _nLinIni+0710 , 2300)
o_Line(_nLinIni+0780 , 0100 , _nLinIni+0780 , 2300)
o_Line(_nLinIni+0850 , 0100 , _nLinIni+0850 , 2300)

o_Line(_nLinIni+0710 , 0500 , _nLinIni+0850 , 0500)
o_Line(_nLinIni+0780 , 0750 , _nLinIni+0850 , 0750)
o_Line(_nLinIni+0710 , 1000 , _nLinIni+0850 , 1000)
o_Line(_nLinIni+0710 , 1350 , _nLinIni+0780 , 1350)
o_Line(_nLinIni+0630 , 1550 , _nLinIni+0850 , 1550)

o_Say(_nLinIni+0635 , 1555 ,"Vencimento"                                 ,oFont8 )

o_Say(_nLinIni+0665 , 1655 ,substr(Dtos(aDadosTit[4]),7,2)+"/"+substr(Dtos(aDadosTit[4]),5,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)

If mv_par05 == "341" .or. mv_par05=="001" //20181003
	o_Say(_nLinIni+0635 , 0100 ,"Benefici·rio"								,oFont8 )
Else
	o_Say(_nLinIni+0635 , 0100 ,"Cedente"                                   	,oFont8 )
EndIf	
//NOME DO BANCO ???

//o_Say(_nLinIni+0665 , 0100 ,aDadosEmp[1]                             ,oFont10)

If mv_par05=="001"
  //o_Say(_nLinIni+0665 , 0100 ,aDadosEmp[1]                             ,oFont10)
  o_Say(_nLinIni+0640 , 0245 ,alltrim(aDadosEmp[1]) + ' ' + alltrim(aDadosEmp[6]) ,oFont8)
  o_Say(_nLinIni+0672 , 0100 , ' END.:' + alltrim(aDadosEmp[2]) + ' ' + alltrim(aDadosEmp[3]) + ' ' + alltrim(aDadosEmp[4])       ,oFont8)  
Else
  o_Say(_nLinIni+0665 , 0100 ,aDadosEmp[1]                             ,oFont10)
EndIf

//o_Say(_nLinIni+0635 , 1910 ,"AgÍncia/CÛdigo Cedente"                    	,oFont8)
//o_Say(_nLinIni+0665 , 2010 ,aDadosBanco[3]+"/"+IIF(aDadosBanco[1]=='041',aDadosBanco[5],aDadosBanco[4]) 			,oFont10)

//o_Say(_nLinIni+0635 , 1910 ,"Nosso N˙mero"                              	,oFont8 )
o_Say(_nLinIni+0635 , 1910 ,"N˙mero do documento"                              	,oFont8 )
o_Say(_nLinIni+0665 , 2010 ,aDadosTit[1]                                	,oFont10)

/*If(aDadosBanco[1]=='341')
	o_Say(_nLinIni+0665 , 2010 ,left(aDadosTit[6],3)+'/'+substr(aDadosTit[6],4),oFont10)
Elseif(aDadosBanco[1]=='237')
	o_Say(_nLinIni+0665 , 2010 ,PADL(left(aDadosTit[6],1),2,"0")+'/'+substr(aDadosTit[6],1),oFont10)
else
	o_Say(_nLinIni+0665 , 2010 ,aDadosTit[6],oFont10)
Endif*/


o_Say(_nLinIni+0715 , 0100 ,"Data do Documento"                         	,oFont8 )

o_Say(_nLinIni+0745 , 0100 ,substr(Dtos(aDadosTit[2]),7,2)+"/"+substr(Dtos(aDadosTit[2]),5,2)+"/"+substr(Dtos(aDadosTit[2]),1,4)                        		,oFont10)


o_Say(_nLinIni+0715 , 0505 ,"Nro.Documento"                             	,oFont8 )
o_Say(_nLinIni+0745 , 0605 ,aDadosTit[1]                                	,oFont10)

o_Say(_nLinIni+0715 , 1005 ,"EspÈcie Doc."                              	,oFont8 )

o_Say(_nLinIni+0745 , 1105 ,'DM'		                                	,oFont10)

o_Say(_nLinIni+0715 , 1355 ,"Aceite"                                    	,oFont8 )

o_Say(_nLinIni+0745 , 1480 ,"N"                                       ,oFont10) //Aqui


o_Say(_nLinIni+0715 , 1555 ,"Data do Processamento"                     	,oFont8 )
o_Say(_nLinIni+0745 , 1655 ,substr(Dtos(aDadosTit[7]),7,2)+"/"+substr(Dtos(aDadosTit[7]),5,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)

If mv_par05=="341" .or. mv_par05=="001" //20181001
	o_Say(_nLinIni+0715  , 1910 ,"AgÍncia/CÛdigo Benefici·rio"                    	,oFont8)
	o_Say(_nLinIni+0745 , 2010 ,aDadosBanco[3]+"/"+"0" + SubStr(aDadosBanco[4],1,4) + "-" + SubStr(aDadosBanco[4],5,1) 			,oFont10)
Else
	o_Say(_nLinIni+0715  , 1910 ,"AgÍncia/CÛdigo Cedente"                    	,oFont8)
	o_Say(_nLinIni+0745 , 2010 ,aDadosBanco[3]+"/"+IIF(aDadosBanco[1]=='041',aDadosBanco[5],aDadosBanco[4]) 			,oFont10)
EndIf


o_Say(_nLinIni+0785 , 0100 ,"Uso do Banco"                              	,oFont8 )

DbSelectArea("SEE")
DbSeek(xFilial("SEE") + mv_par05 + mv_par06 + mv_par07 + mv_par08)
o_Say(_nLinIni+0785 , 0505 ,"Carteira"                                  	,oFont8 )
o_Say(_nLinIni+0815 , 0555 ,SEE->EE_CARTEIR                          ,oFont10)

o_Say(_nLinIni+0785 , 0755 ,"EspÈcie"                                   	,oFont8 )
o_Say(_nLinIni+0815 , 0805 ,"R$"                                        	,oFont10)

o_Say(_nLinIni+0785 , 1005 ,"Quantidade"                                	,oFont8 )
o_Say(_nLinIni+0785 , 1555 ,"Valor"                                     	,oFont8 )

o_Say(_nLinIni+0785 , 1910 ,"(=)Valor do Documento"                     	,oFont8 )
o_Say(_nLinIni+0815 , 2010 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)

o_Line(_nLinIni+0640 , 1900 ,_nLinIni+920 , 1900)
o_Line(_nLinIni+0920 , 1900 ,_nLinIni+0920 , 2300)


o_Say(_nLinIni+0855 , 1910 ,"(=)Valor Cobrado"                          ,oFont8 )

o_Line(_nLinIni+0920 , 0100 ,_nLinIni+0920 , 2300)

If mv_par05 == "341" .or. mv_par05=="001" //20181003 
	o_Say(_nLinIni+0855 , 0100 , "Pagador"                                                    ,oFont8 )
Else
	o_Say(_nLinIni+0855 , 0100 , "Sacado"                                                    ,oFont8 )
EndIf
o_Say(_nLinIni+0855 , 0350 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
o_Say(_nLinIni+925  , 1580 ,"AutenticaÁ„o Mec‚nica"                     ,oFont8 )

// --- INICIO DO RECIBO 2 ---
_nLinIni += 550

For i := 100 to 2300 step 50
	o_Line(_nLinIni+0420 ,i ,_nLinIni+0420 ,i+30)
Next i

o_Line(_nLinIni+0550 , 100 ,_nLinIni+0550 , 2300)
o_Line(_nLinIni+0470 , 550 ,_nLinIni+0550 , 0550)
o_Line(_nLinIni+0470 , 800 ,_nLinIni+0550 , 0800)

o_SayBitMap(_nLinIni+0440,100,aBitmap[1], 350, 90)

if mv_par05=='001'
	o_Say(_nLinIni+0470 , 0600, '001-9' ,oFont24 )
elseif mv_par05=='341'
	o_Say(_nLinIni+0470 , 0600, '341-7' ,oFont24 )
elseif mv_par05=='041'
	o_Say(_nLinIni+0470 , 0600, '041-8' ,oFont24 )
elseif mv_par05=='399'
	o_Say(_nLinIni+0470 , 0600, '399-9' ,oFont24 )
elseif _cBcoBol=='237'
	o_Say(_nLinIni+0470 , 0600, '237-2' ,oFont24 )
else
	o_Say(_nLinIni+0470 , 0600,_cBcoBol ,oFont24 )
endif

o_Say(_nLinIni+0490 ,850 ,CB_RN[2]    ,oFont12)

o_Line(_nLinIni+0630 , 0100 , _nLinIni+0630 , 2300)
o_Line(_nLinIni+0710 , 0100 , _nLinIni+0710 , 2300)
o_Line(_nLinIni+0780 , 0100 , _nLinIni+0780 , 2300)
o_Line(_nLinIni+0850 , 0100 , _nLinIni+0850 , 2300)

o_Line(_nLinIni+0710 , 0500 , _nLinIni+0850 , 0500)
o_Line(_nLinIni+0780 , 0750 , _nLinIni+0850 , 0750)
o_Line(_nLinIni+0710 , 1000 , _nLinIni+0850 , 1000)
o_Line(_nLinIni+0710 , 1350 , _nLinIni+0780 , 1350)
o_Line(_nLinIni+0710 , 1550 , _nLinIni+0850 , 1550)

o_Say(_nLinIni+0555 , 0100 ,"Local de Pagamento"                         ,oFont8 )

if _cBcoBol == '041'
	o_Say(_nLinIni+0585 , 0100 ,_CepBR(_xCEPBANRI),oFont10)
Elseif _cBcoBol == '399'
	o_Say(_nLinIni+0585 , 0100 ,"Pagar preferencialmente em agencias HSBC" 	,oFont10)
Elseif  _cBcoBol == '237'
	o_Say(_nLinIni+0585 , 0100 ,"Pag·vel preferencialmente nas agencias BRADESCO"   ,oFont10)
ElseIf _cBcoBol == "341" //20181003	
	o_Say(_nLinIni+0585 , 0100 ,"AtÈ o vencimento, preferencialmente no Ita˙. ApÛs o vencimento, somente no Ita˙"   ,oFont10)  
else
	o_Say(_nLinIni+0585 , 0100 ,"Pag·vel em Qualquer Banco" 	,oFont10)
endif

o_Say(_nLinIni+0555 , 1910 ,"Vencimento"                                 ,oFont8 )

o_Say(_nLinIni+0585 , 2010 ,substr(Dtos(aDadosTit[4]),7,2)+"/"+substr(Dtos(aDadosTit[4]),5,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)

If mv_par05 == "341" .or. mv_par05=="001" //20181003
	o_Say(_nLinIni+0635 , 0100 ,"Benefici·rio"								,oFont8 )
Else
	o_Say(_nLinIni+0635 , 0100 ,"Cedente"                                   	,oFont8 )
EndIf
//NOME DO BANCO ???
//o_Say(_nLinIni+0665 , 0100 ,aDadosEmp[1]                             ,oFont10)

o_Say(_nLinIni+0665 , 0100 ,aDadosEmp[1]                             ,oFont10)

If mv_par05=="341" .or.  mv_par05=="001" //20181001
	o_Say(_nLinIni+0635 , 1910 ,"AgÍncia/CÛdigo Benefici·rio"                    	,oFont8)
	o_Say(_nLinIni+0665 , 2010 ,aDadosBanco[3]+"/"+"0"+SubStr(aDadosBanco[4],1,4) + "-" + SubStr(aDadosBanco[4],5,1) ,oFont10)
Else
	o_Say(_nLinIni+0635 , 1910 ,"AgÍncia/CÛdigo Cedente"                    	,oFont8)
	o_Say(_nLinIni+0665 , 2010 ,aDadosBanco[3]+"/"+IIF(aDadosBanco[1]=='041',aDadosBanco[5],aDadosBanco[4]) 			,oFont10)
EndIf
//o_Say(_nLinIni+0665 , 2010 ,aDadosBanco[3]+"/"+aDadosBanco[4] 			,oFont10)

o_Say(_nLinIni+0715 , 0100 ,"Data do Documento"                         	,oFont8 )

o_Say(_nLinIni+0745 , 0100 ,substr(Dtos(aDadosTit[2]),7,2)+"/"+substr(Dtos(aDadosTit[2]),5,2)+"/"+substr(Dtos(aDadosTit[2]),1,4)                        		,oFont10)


o_Say(_nLinIni+0715 , 0505 ,"Nro.Documento"                             	,oFont8 )
o_Say(_nLinIni+0745 , 0605 ,aDadosTit[1]                                	,oFont10)

o_Say(_nLinIni+0715 , 1005 ,"EspÈcie Doc."                              	,oFont8 )

o_Say(_nLinIni+0745 , 1105 ,'DM'		                                	,oFont10)

o_Say(_nLinIni+0715 , 1355 ,"Aceite"                                    	,oFont8 )

o_Say(_nLinIni+0745 , 1480 ,"N"                                       ,oFont10) //Aqui


o_Say(_nLinIni+0715 , 1555 ,"Data do Processamento"                     	,oFont8 )
o_Say(_nLinIni+0745 , 1655 ,substr(Dtos(aDadosTit[7]),7,2)+"/"+substr(Dtos(aDadosTit[7]),5,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)

o_Say(_nLinIni+0715 , 1910 ,"Nosso N˙mero"                              	,oFont8 )

If(aDadosBanco[1]=='341')
	//o_Say(_nLinIni+0745 , 2010 ,left(aDadosTit[6],3)+'/'+substr(aDadosTit[6],4),oFont10) - 20181001
	o_Say(_nLinIni+0745 , 2010 ,'109/'+aDadosTit[6],oFont10)
Elseif(aDadosBanco[1]=='237')
	o_Say(_nLinIni+0745 , 2011 ,PADL(left(aDadosTit[6],1),2,"0")+'/'+substr(aDadosTit[6],1),oFont10)
else
	o_Say(_nLinIni+0745 , 2010 ,aDadosTit[6],oFont10)
Endif

o_Say(_nLinIni+0785 , 0100 ,"Uso do Banco"                              	,oFont8 )

o_Say(_nLinIni+0785 , 0505 ,"Carteira"                                  	,oFont8 )
o_Say(_nLinIni+0815 , 0555 ,SEE->EE_CARTEIR                                ,oFont10)

o_Say(_nLinIni+0785 , 0755 ,"EspÈcie"                                   	,oFont8 )
o_Say(_nLinIni+0815 , 0805 ,"R$"                                        	,oFont10)

o_Say(_nLinIni+0785 , 1005 ,"Quantidade"                                	,oFont8 )
o_Say(_nLinIni+0785 , 1555 ,"Valor"                                     	,oFont8 )

o_Say(_nLinIni+0785 , 1910 ,"(=)Valor do Documento"                     	,oFont8 )
o_Say(_nLinIni+0815 , 2010 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)

If mv_par05 == "341" .or. mv_par05=="001" //20181003
	o_Say(_nLinIni+0855 , 0100 ,"InstruÁıes de responsabilidade do benefici·rio. Qualquer d˙vida sobre este boleto, contate o benefici·rio" ,oFont8 )
Else
	o_Say(_nLinIni+0855 , 0100 ,"InstruÁıes/Texto de responsabilidade do cedente" ,oFont8 )
EndIf

o_Say(_nLinIni+0900 , 0100 ,SEE->EE_INSTRU1                         	,oFont8)

o_Say(_nLinIni+0960 , 0100 ,SEE->EE_INSTRU2                                 	,oFont8)
If mv_par05 == "341"
	o_Say(_nLinIni+1000 , 0100 ,"MULTA DE R$ " + Transform(((SE1->E1_VALOR*2)/100) ,"@E 9,999.99") + " APOS VENCIMENTO "	,oFont8)								   
Else
	o_Say(_nLinIni+1000 , 0100 ,SEE->EE_INSTRU3                                 	,oFont8)
EndIf
If mv_par05 == "341" //20181001 - Tratamento para o banco Ita˙
	o_Say(_nLinIni+1040 , 0100 ,"JUROS POR ATRASO: R$"+ Transform((SE1->E1_VALOR*0.0010),"@E 9,999,999.99")+" AO DIA"    	,oFont8)
ElseIf mv_par05 == "001" //20181001 - Tratamento para o banco Ita˙
	o_Say(_nLinIni+1040 , 0100 ,"JUROS POR ATRASO: R$"+ Transform((SE1->E1_VALOR*0.0020),"@E 9,999,999.99")+" AO DIA"    	,oFont8) 
Else 
	o_Say(_nLinIni+1040 , 0100 ,"JUROS POR ATRASO: R$"+ Transform(SE1->E1_VALJUR,"@E 9,999,999.99")+" AO DIA"    	,oFont8)
EndIf
If mv_par05 == "341" //20181001 - Tratamento para o banco Ita˙
	o_Say(_nLinIni+1080 , 0100 , "SUJEITO A NEGATIVA«√O AP”S O VENCIMENTO"      	,oFont8)
Else
	o_Say(_nLinIni+1080 , 0100 , mv_par09       	,oFont8)
EndIf

_nLinIni += 60
_nAjuste:= -60

o_Line(_nLinIni+0550+_nAjuste , 1900 ,_nLinIni+1200+_nAjuste , 1900)
o_Line(_nLinIni+0920+_nAjuste-13 , 1900 ,_nLinIni+0920+_nAjuste-13 , 2300)
o_Line(_nLinIni+0990+_nAjuste-23 , 1900 ,_nLinIni+0990+_nAjuste-23 , 2300)
o_Line(_nLinIni+1060+_nAjuste-33 , 1900 ,_nLinIni+1060+_nAjuste-33 , 2300)
o_Line(_nLinIni+1130+_nAjuste-43 , 1900 ,_nLinIni+1130+_nAjuste-43 , 2300)

o_Say(_nLinIni+0855+_nAjuste , 1910 ,"(-)Desconto/Abatimento"                    ,oFont8 )
o_Say(_nLinIni+0885+_nAjuste-10 , 2010 ,IIF(aDadosTit[8]>0,Transform(aDadosTit[8],"@E 9,999,999.99"),'')   	,oFont8)
o_Say(_nLinIni+0925+_nAjuste-20 , 1910 ,"(-)Outras DeduÁıes"                        ,oFont8 )
o_Say(_nLinIni+0995+_nAjuste-30 , 1910 ,"(+)Mora/Multa"                             ,oFont8 )
o_Say(_nLinIni+1065+_nAjuste-40 , 1910 ,"(+)Outros AcrÈscimos"                      ,oFont8 )
o_Say(_nLinIni+1135+_nAjuste-50 , 1910 ,"(=)Valor Cobrado"                          ,oFont8 )

o_Line(_nLinIni+1200+_nAjuste-53 , 0100 ,_nLinIni+1200+_nAjuste-53 , 2300)

If mv_par05 == "341" .or. mv_par05=="001" //20181003	
	o_Say(_nLinIni+1205+_nAjuste-60 , 0100 , "Pagador"                                                    ,oFont8 )
Else
	o_Say(_nLinIni+1205+_nAjuste-60 , 0100 , "Sacado"                                                    ,oFont8 )
EndIf
o_Say(_nLinIni+1205+_nAjuste-60 , 0350 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont8)
o_Say(_nLinIni+1245+_nAjuste-70 , 0350 ,aDatSacado[3]                                                ,oFont8)
o_Say(_nLinIni+1285+_nAjuste-80 , 0350 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont8)
o_Say(_nLinIni+1325+_nAjuste-90 , 0350 ,aDatSacado[6]                                                ,oFont8)

o_Say(_nLinIni+1360+_nAjuste-100 , 0100 ,"Sacador/Avalista"                          ,oFont8 )

o_Line(_nLinIni+1400+_nAjuste-105 , 0100 ,_nLinIni+1400+_nAjuste-105 , 2300)

o_Say(_nLinIni+1400+_nAjuste-110 , 1580 ,"AutenticaÁ„o Mec‚nica"                     ,oFont8 )
o_Say(_nLinIni+1400+_nAjuste-110 , 1910 ,"Ficha de CompensaÁ„o"                      ,oFont10)

// --- FIM DO RECIBO 2 ---

if Mod(y, 2) == 0 

	//MSBAR("INT25", 12.0, 1.5, CB_RN[1], oPrn,.F.,,,0.0253, 0.9,,,,.F.)   //Codigo de Barras
	oPrn:FWMSBAR("INT25", 60, 1.5, CB_RN[1], @oPrn,.F.,,,0.0253, 0.9,.F.,"Arial",NIL,.F.,,,.F.)
	oPrn:EndPage()       // Finaliza a p·gina

else
	//MSBAR("INT25", 26.5, 1.5, CB_RN[1], oPrn,.F.,,,0.0253, 0.9,,,,.F.)   //Codigo de Barras
	//MSBAR("INT25", 27.9, 1.3, CB_RN[1], oPrn,.F.,,,0.0250, 1.3,,,,.F.)	
	//oPrn:EndPage()       // Finaliza a p·gina

	//oPrn:FWMSBAR("INT25" ,65  ,4.1,CB_RN[1], oPrn,,.F.,,.T.,0.02 ,0.8,.F.   ,"Arial",NIL,.F.,1,1,.F.)

	
	//Private PixelX := oPrn:nLogPixelX()
	//Private PixelY := oPrn:nLogPixelY()
	//oPrn:FWMSBAR("INT25",35.7*(300/PixelY),1*(700/PixelX), CB_RN[1]/*cCode*/,@oPrn/*oPrint*/,.F./*lCheck*/,/*Color*/,.T./*lHorz*/,/*nWidth*/,1/*nHeigth*/,.F./*lBanner*/,"Arial"/*cFont*/,NIL/*cMode*/,.F./*lPrint*/,/*nPFWidth*/,/*nPFHeigth*/,.F./*lCmtr2Pix*/)


	//oPrn:FWMSBAR("INT25", 60, 1.5, CB_RN[1], @oPrn,.F.,,,0.0253, 0.9,.F.,"Arial",NIL,.F.,,,.F.)
	oPrn:FWMSBAR("INT25", 25, 1.5, CB_RN[1], @oPrn,.F.,,,0.0253, 0.9,.F.,"Arial",NIL,.F.,,,.F.)
	//MSBAR("INT25", 26.5, 1.5, CB_RN[1], oPrn,.F.,,,0.0253, 0.9,,,,.F.)
endif


Return


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Chamada da Funcao Modulo10()                                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function Modulo10(cData)

Local L,D,P := 0
Local B     := .F.
L := Len(cData)
B := .T.
D := 0
While L > 0
	P := Val(SubStr(cData, L, 1))
	If (B)
		P := P * 2
		If P > 9
			P := P - 9
		Endif
	Endif
	D := D + P
	L := L - 1
	B := !B
Enddo
D := 10 - (Mod(D,10))
If D = 10
	D := 0
Endif

Return(D)


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Chamada da Funcao CODIGOBARRAS()                                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function CODIGOBARRAS()
	Local I
_xCodbar := ""
_ccodbar := ""
DO CASE
	CASE SE1->E1_PORTADO == "001"   // Banco Do Brasil
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=0
		STR_NUM[2]:=0
		STR_NUM[3]:=1
		STR_NUM[4]:=9    && MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[20]:=0
		STR_NUM[21]:=0
		STR_NUM[22]:=0
		STR_NUM[23]:=0
		STR_NUM[24]:=0
		STR_NUM[25]:=0
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,17)
		STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,15,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,16,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,17,1))
		STR_NUM[43]:=1
		STR_NUM[44]:=7
		
		*---------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(0*2)+(0*1)+(1*2)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		*----------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		*----------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '0019' + substr(_cCodBar,20,5)  	+ _DvDigit('0019' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
	CASE SE1->E1_PORTADO $ "237"
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=2
		STR_NUM[2]:=3
		STR_NUM[3]:=7
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX:=ALLTRIM(SEE->EE_AGENCIA)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		
		_XX:=ALLTRIM(SEE->EE_CARTEIR)
		
		STR_NUM[24]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,2,1))
		
		_XX:=left(SE1->E1_NUMBCO,11)
		
		STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,11,1))
		
		_XX:=(SEE->EE_CONTA)
		
		STR_NUM[37]:=VAL(SUBSTR(_XX,7,1))
		//Alert(STR_NUM[37]:=VAL(SUBSTR(_XX,1,1)))
		STR_NUM[38]:=VAL(SUBSTR(_XX,6,1))
		//Alert(STR_NUM[38]:=VAL(SUBSTR(_XX,2,1)))
		STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
		//Alert(STR_NUM[39]:=VAL(SUBSTR(_XX,3,1)))
		STR_NUM[40]:=VAL(SUBSTR(_XX,1,1))
		//Alert(STR_NUM[40]:=VAL(SUBSTR(_XX,4,1)))
		STR_NUM[41]:=VAL(SUBSTR(_XX,2,1))
		//	Alert(STR_NUM[41]:=VAL(SUBSTR(_XX,5,1)))
		STR_NUM[42]:=VAL(SUBSTR(_XX,3,1))
		//	Alert(STR_NUM[42]:=VAL(SUBSTR(_XX,6,1)))
		STR_NUM[43]:=VAL(SUBSTR(_XX,4,1))
		//	Alert(STR_NUM[43]:=VAL(SUBSTR(_XX,7,1)))
		STR_NUM[44]:=0
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '2379' + substr(_cCodBar,20,5)  	+ _DvDigit('2379' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + substr(_cCodBar,10,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999 99999.999999 99999.999999 9 99999999999999')
		
		MEMOWRITE("C:\TEMP\TESTEBRADE.TXT", _xCodbar + chr(13) + _ccodbar)
		
		/*
		i:=1
		Do While i<= 44
		STR_NUM[i] := 0
		i:=i+1
		Enddo
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[1]:=2
		STR_NUM[2]:=3
		STR_NUM[3]:=7
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		_XX:=SEE->EE_AGENCIA
		_XX:=SEE->EE_AGENCIA
		If SE1->E1_PORTADO == "237"
		_XX:="4130"
		Endif
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		_xx:= '07'
		STR_NUM[24]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,2,1))
		
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,11)
		
		_XX:=SUBSTR(SE1->E1_NUMBCO,3,11)
		
		STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,11,1))
		
		STR_NUM[37]:=0
		_XX:="006767"
		
		STR_NUM[38]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[43]:=VAL(SUBSTR(_XX,6,1))
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
		if _yy>9
		_YY:=2
		Endif
		IF _XX==5
		_XX:=_XX-1
		ENDIF
		_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
		_YY:=_YY+1
		_XX:=_XX-1
		enddo
		IF _ZZ<11
		_DIG5:=_ZZ
		ELSE
		_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
		_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
		_DIG5:=1
		ENDIF
		IF _DIG5==11
		_DIG5:=1
		ENDIF
		IF _DIG5==0
		_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
		_YY:=_XX
		ELSE
		_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
		_XX:=0
		ELSE
		_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
		IF STR_NUM[_AA1]*_BB1>9
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
		_YY:=_XX1
		ELSE
		_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
		_XX1:=0
		ELSE
		_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
		IF STR_NUM[_AA1]*_BB1>9
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
		_YY:=_XX2
		ELSE
		_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
		_XX2:=0
		ELSE
		_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
		_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '2379' + substr(_cCodBar,20,5)  	+ _DvDigit('2379' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
		*/
		
	CASE SE1->E1_PORTADO == "041"  // Banrisul
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[1]:=0
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[20]:=2
		STR_NUM[21]:=1
		_XX:=substr(SEE->EE_CODEMP,1,3)
		STR_NUM[22]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,3,1))
		_XX:=substr(SEE->EE_CODEMP,4,7)
		STR_NUM[25]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,7,1))
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,8)
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[40]:=0
		STR_NUM[41]:=4
		STR_NUM[42]:=1
		//-------------------------------------------- DIG MOD 10
		_AA1:=20
		_XX1:=0
		_BB1:=2
		DO WHILE _AA1<=42
			_XX1:=_XX1+(STR_NUM[_AA1]*_BB1-IIF(STR_NUM[_AA1]*_BB1>9,9,0))
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		STR_NUM[43]:=_XX1
		//-------------------------------------------- DIG MOD 11
		_xx:=43
		_yy:=2
		_ZZ:=0
		do while _XX>=20
			if _yy>7
				_YY:=2
			Endif
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_XX2:=_ZZ
		ELSE
			_XX2:=MOD(_ZZ,11)
		ENDIF
		IF _XX2==1
			IF STR_NUM[43]+1==10
				STR_NUM[43]:=0
			ELSE
				STR_NUM[43]:=STR_NUM[43]+1
			ENDIF
			_xx:=43
			_yy:=2
			_ZZ:=0
			do while _XX>=20
				if _yy>7
					_YY:=2
				Endif
				_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
				_YY:=_YY+1
				_XX:=_XX-1
			enddo
			IF _ZZ<11
				_XX2:=_ZZ
			ELSE
				_XX2:=MOD(_ZZ,11)
			ENDIF
		ENDIF
		IF _XX2<>0
			_XX2:=11-_XX2
		ENDIF
		STR_NUM[44]:=_XX2
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//---------------------------------- DIGITO VERIFICADOR 1
		_XX:=(0*2)+(4*1)+(1*2)+(9*1)+(2*2)+(1*1)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,1,1))*2-IIF(VAL(SUBS(SEE->EE_AGENCIA,1,1))*2>9,9,0)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,2,1))*1-IIF(VAL(SUBS(SEE->EE_AGENCIA,2,1))*1>9,9,0)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,3,1))*2-IIF(VAL(SUBS(SEE->EE_AGENCIA,3,1))*2>9,9,0)
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_XX1:=     VAL(SUBS(SEE->EE_CODEMP,4,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,4,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,5,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,5,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,6,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,6,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,7,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,7,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,8,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,8,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,9,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,9,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,10,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,10,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),1,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),1,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),2,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),2,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),3,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),3,1))*2>9,9,0)
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_XX2:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),4,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),4,1))*1>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),5,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),5,1))*2>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),6,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),6,1))*1>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),7,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),7,1))*2>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),8,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),8,1))*1>9,9,0)
		_XX2:=_XX2+(0*2)+(4*1)+(1*2)
		_XX2:=_XX2+STR_NUM[43]*1-IIF(STR_NUM[43]*1>9,9,0)
		_XX2:=_XX2+STR_NUM[44]*2-IIF(STR_NUM[44]*2>9,9,0)
		
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '0419' + substr(_cCodBar,20,5)  	+ _DvDigit('0419' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
		
	CASE SE1->E1_PORTADO == "341"   // Itau
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=3
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		//_XX:=left(SE1->E1_NUMBCO,11)  + right(alltrim(SE1->E1_NUMBCO),1)
		//20181001 - Alterado o nosso n˙mero incluindo a carteira
		_XX:="109" + SubStr(SE1->E1_NUMBCO,1,8) + SubStr(SE1->E1_NUMBCO,10,1)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,12,1))
		//_XX:=substr(SEE->EE_AGENCIA,1,4) - 20181001
		_XX:=substr(aDadosBanco[3],1,4) 
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		//_XX:=substr(SEE->EE_CONTA,1,6) - 20181001
		_XX:="0" + SubStr(aDadosBanco[4],1,5)
		STR_NUM[36]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,6,1)) //VAL(SEE->EE_DVCTA)
		STR_NUM[42]:=0 //20181001
		STR_NUM[43]:=0 //20181001
		STR_NUM[44]:=0 //20181001
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '3419' + substr(_cCodBar,20,5)  	+ _DvDigit('3419' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999 99999.999999 99999.999999 9 99999999999999')
		
		//20181003
		//MEMOWRITE("C:\TEMP\TESTEITAU.TXT", _xCodbar + " - " + _ccodbar)
		DbSelectArea("SE1")
		RecLock("SE1",.F.)
		SE1->E1_CODBAR := _ccodbar		// GRAVA CODIGO DE BARRAS CALCULADO NO TITULO
		SE1->E1_CODDIG := _xCodBar		// GRAVA LINHA DIGITAVEL CALCULADA NO TITULO
		MsUnlock()		
		
		/*
		i:=1
		Do While i<= 44
		STR_NUM[i] := 0
		i:=i+1
		Enddo
		
		STR_NUM[1]:=3
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX:=left(SE1->E1_NUMBCO,11)  + right(alltrim(SE1->E1_NUMBCO),1)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,12,1))
		_XX:=substr(SEE->EE_AGENCIA,1,4)
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CONTA,1,6)
		STR_NUM[36]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,6,1))
		//--------------------------------- CALCULO DIGITO POS. 5
		
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
		
		if _yy>9
		_YY:=2
		Endif
		
		IF _XX==5
		_XX:=_XX-1
		ENDIF
		
		_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
		_YY:=_YY+1
		_XX:=_XX-1
		
		enddo
		
		IF _ZZ<11
		_DIG5:=_ZZ
		ELSE
		_DIG5:=MOD(_ZZ,11)
		ENDIF
		
		IF _DIG5<>0
		_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
		_DIG5:=1
		ENDIF
		IF _DIG5==11
		_DIG5:=1
		ENDIF
		IF _DIG5==0
		_DIG5:=1
		ENDIF
		
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
		_YY:=_XX
		ELSE
		_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
		_XX:=0
		ELSE
		_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
		IF STR_NUM[_AA1]*_BB1>9
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
		_YY:=_XX1
		ELSE
		_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
		_XX1:=0
		ELSE
		_XX1:=10-_YY
		ENDIF
		
		STR_NUM[31]:=_XX1
		
		//---------------------------------- DIGITO VERIFICADOR 3
		
		_AA1:=35
		_XX2:=0
		_BB1:=1
		
		DO WHILE _AA1<=44
		
		IF STR_NUM[_AA1]*_BB1 > 9
		
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		
		ELSE
		_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
		ENDIF
		
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		
		_AA1:=_AA1+1
		
		ENDDO
		
		IF _XX2<10
		_YY:=_XX2
		ELSE
		_YY:=mod(_XX2,10)
		ENDIF
		
		IF _YY==0
		_XX2:=0
		ELSE
		_XX2:=10-_YY
		ENDIF
		
		STR_NUM[41]:=_XX2
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
		_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '3419' + substr(_cCodBar,20,5)  	+ _DvDigit('3419' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		//MEMOWRITE( "C:\TEMP\TESTE.TXT", _ccodbar )
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		*/
	CASE SE1->E1_PORTADO == "399"   // HSBC
		/*
		i:=1
		Do While i<= 44
		STR_NUM[i] := 0
		i:=i+1
		Enddo
		
		STR_NUM[1]:=3
		STR_NUM[2]:=9
		STR_NUM[3]:=9
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX:=left(SE1->E1_NUMBCO,11)  + right(alltrim(SE1->E1_NUMBCO),1)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,12,1))
		_XX:=substr(SEE->EE_AGENCIA,1,4)
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CONTA,1,6)
		STR_NUM[36]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[41]:=VAL(SEE->EE_VDIGCON)
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
		if _yy>9
		_YY:=2
		Endif
		IF _XX==5
		_XX:=_XX-1
		ENDIF
		_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
		_YY:=_YY+1
		_XX:=_XX-1
		enddo
		IF _ZZ<11
		_DIG5:=_ZZ
		ELSE
		_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
		_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
		_DIG5:=1
		ENDIF
		IF _DIG5==11
		_DIG5:=1
		ENDIF
		IF _DIG5==0
		_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
		_wY1:=LEFT(STR(_wX1,2,0),1)
		_wY2:=RIGHT(STR(_wX1,2,0),1)
		_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
		_YY:=_XX
		ELSE
		_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
		_XX:=0
		ELSE
		_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
		IF STR_NUM[_AA1]*_BB1>9
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
		_YY:=_XX1
		ELSE
		_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
		_XX1:=0
		ELSE
		_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
		IF STR_NUM[_AA1]*_BB1>9
		_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
		_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		ELSE
		_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
		ENDIF
		IF _BB1==1
		_BB1:=2
		ELSE
		_BB1:=1
		ENDIF
		_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
		_YY:=_XX2
		ELSE
		_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
		_XX2:=0
		ELSE
		_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
		_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '3999' + substr(_cCodBar,20,5)  	+ _DvDigit('3999' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999 99999.999999 99999.999999 9 99999999999999')
		
		//	MEMOWRITE("C:\TEMP\HSBCTESTE.TXT", _xCodbar + chr(13) + _ccodbar)
		*/
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=3
		STR_NUM[2]:=9
		STR_NUM[3]:=9
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		
		_XX:=left(SE1->E1_NUMBCO,10)  + right(alltrim(SE1->E1_NUMBCO),1)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		
		_XX:=alltrim(SEE->EE_CODEMP)
		STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[42]:=0
		STR_NUM[43]:=0
		STR_NUM[44]:=1
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(3*2)+(8*1)+(9)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '3999' + substr(_cCodBar,20,5)  	+ _DvDigit('3999' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do cÛdigo de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(SE1->E1_VALOR*100,10)	// valor
		
		MEMOWRITE("C:\TEMP\TESTEHSBC.TXT", _xCodbar + chr(13) + _ccodbar)
		
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
		
	OTHERWISE
		If SE1->E1_PORTADO <> "099"           
			MsgBox("Banco / Tipo Formulario Nao Disponivel!","ATENCAO!!!","STOP")
		Endif
ENDCASE

		//20211207 Klaus - Salvar Linha Digit·vel
		DbSelectArea("SE1")
		RecLock("SE1",.F.)
		SE1->E1_CODBAR := _ccodbar					 // GRAVA CODIGO DE BARRAS CALCULADO NO TITULO
		SE1->E1_CODDIG := _xCodBar	// GRAVA LINHA DIGITAVEL CALCULADA NO TITULO
		MsUnlock()	
		//Fim 20211207

		DbSelectArea("SE1")

Return({_ccodbar,_xCODBAR})


Static Function _DvDigit(_cCampo)	// calcula o digito verificador da linha digitavel
	Local _cRet := ' '
	Local _nI := 0
	Local _nJ := 0

	If SE1->E1_PORTADO == '001' .or. SE1->E1_PORTADO == '341'.or. SE1->E1_PORTADO == '041' .or. SE1->E1_PORTADO == '399' .OR. SE1->E1_PORTADO == '237'
		_nSoma  := 0
		_nFator := 2
		For _nI := len(_cCampo) to 1 step -1
			_nMult := _nFator * val(substr(_cCampo,_nI,1))
			If _nMult > 9
				_nMult := 0
				For _nJ := 1 to 2
					_nMult += val(substr(strzero(_nFator * val(substr(_cCampo,_nI,1)),2),_nJ,1))
				Next
			EndIf
			_nSoma += _nMult
			_nFator := iif(_nFator == 1,2,1)
		Next
		_cRet  := str(mod((_nSoma * 9), 10),1)
	Endif

Return(_cRet)



Static Function NOSSONUMERO()

	DbSelectArea("SE1")
	//_cBolImp := SE1->E1_BOLIMP
	_cBolImp := "" 					//para gerar numero do banco mesmo se o boleto ja tiver sido impresso
	RecLock("SE1",.F.)
	DO CASE
		CASE SE1->E1_PORTADO=="001"
			//Trocado para modelo convenio 7
			//_char2:=StrZero(_nNumBco,11,0)
			//Z_DVBCO()
			SE1->E1_NUMBCO := _Convbb + StrZero(_nNumBco,10,0)
			SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
			_nNumBco := _nNumBco + 1
			
		CASE SE1->E1_PORTADO == "041"
			_char2 := StrZero(_nNumBco,08,0)
			Z_DVBCO()
			SE1->E1_NUMBCO := StrZero(_nNumBco,08,0)+"-"+_char2
			_nNumBco := _nNumBco + 1
		CASE SE1->E1_PORTADO == "237"            // Bradesco
			
			_char2:=StrZero(_nNumBco,11,0)
			Z_DVBCO()
			SE1->E1_NUMBCO:=StrZero(_nNumBco,11,0)+"-"+_char2
			SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
			_nNumBco := _nNumBco + 1
			
		CASE SE1->E1_PORTADO == "341"         //Ita˙
			
			//_char2:=LEFT(SEE->EE_AGENCIA,4)+LEFT(STR(_nNumBco,11,0),3)+RIGHT(STR(_nNumBco,11,0),8) //20180928
			_char2:=LEFT(SEE->EE_AGENCIA,4)+"0"+SubStr(SEE->EE_CONTA,1,4)+AllTrim(SEE->EE_CARTEIR)+StrZero(_nNumBco,8,0)
			Z_DVBCO()
			//SE1->E1_NUMBCO:=StrZero(_nNumBco,11,0)+"-"+_char2 //20180928
			SE1->E1_NUMBCO:=StrZero(_nNumBco,8,0)+"-"+_char2
			SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
			_nNumBco:=_nNumBco+1
			
		CASE SE1->E1_PORTADO == "399"		// hsbc
			
			_char2:=StrZero(_nNumBco,10,0)
			Z_DVBCO()
			SE1->E1_NUMBCO:=StrZero(_nNumBco,10,0)+_char2//+"-"+_char2
			SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
			
			_nNumBco:=_nNumBco+1
	ENDCASE
	SE1->E1_BOLIMP :="S"
	MsUnLock()

	If empty(_cBolImp) .or. EMPTY(SE1->E1_NUMBCO)
		TcSqlExec("UPDATE "+RetSqlName('SEE')+" set EE_BOLATU = "+ALLTRIM(STR(_nNumBco))+" WHERE R_E_C_N_O_ = "+ALLTRIM(STR(_nRecno)))
	EndIf

Return


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Chamada da Funcao Z_DVBCO()                                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
// Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
// Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
Static FUNCTION Z_DVBCO()
* Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
* Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
do case
	case mv_par05=="237"
		
		_num3 :=(val(subs(_char2,1,1)) * 6) + (val(subs(_char2,2,1)) * 5) +;
		(val(subs(_char2,3,1)) * 4) + (val(subs(_char2,4,1)) * 3) +;
		(val(subs(_char2,5,1)) * 2) + (val(subs(_char2,6,1)) * 7)
		_num3:=_num3+  (val(subs(_char2,7,1)) * 6) + (val(subs(_char2,8,1)) * 5) +;
		(val(subs(_char2,9,1)) * 4) + (val(subs(_char2,10,1)) * 3) +;
		(val(subs(_char2,11,1)) * 2) + 63
		_num2  := mod(_num3,11)
		if (_num2 == 0) .or. (_num2 == 1)
			if (_num2 == 0)
				_char2 := "0"
			else
				_char2 := "P"
			endif
		else
			_num4  := 11 - _num2
			_char2 := str(_num4,1)
		endif
		
	case mv_par05=="001"  && P/ BANCO DO BRASIL
		
		//Trocado para modelo convenio 7
//		_num3 := (val(subs(_char2,1,1)) * 7) +;
//		(val(subs(_char2,2,1)) * 8) + (val(subs(_char2,3,1)) * 9) +;
//		(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 3) +;
//		(val(subs(_char2,6,1)) * 4) + (val(subs(_char2,7,1)) * 5)
//		_num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 7) +;
//		(val(subs(_char2,10,1)) * 8) + (val(subs(_char2,11,1)) * 9)
//		_num2  := mod(_num3,11)
//		if _num2==10
//			_char2:="X"
//		else
//			_char2:=str(_num2,1)
//		endif

	case mv_par05=="041"    && P/ BANRISUL
		_num3 := (val(subs(_char2,1,1)) * 1) - iif(val(subs(_char2,1,1)) * 1 >9,9,0) +;
		(val(subs(_char2,2,1)) * 2) - iif(val(subs(_char2,2,1)) * 2 >9,9,0) +;
		(val(subs(_char2,3,1)) * 1) - iif(val(subs(_char2,3,1)) * 1 >9,9,0) +;
		(val(subs(_char2,4,1)) * 2) - iif(val(subs(_char2,4,1)) * 2 >9,9,0) +;
		(val(subs(_char2,5,1)) * 1) - iif(val(subs(_char2,5,1)) * 1 >9,9,0)
		_num3:=_num3+ (val(subs(_char2,6,1)) * 2) - iif(val(subs(_char2,6,1)) * 2 >9,9,0) +;
		(val(subs(_char2,7,1)) * 1) - iif(val(subs(_char2,7,1)) * 1 >9,9,0) +;
		(val(subs(_char2,8,1)) * 2) - iif(val(subs(_char2,8,1)) * 2 >9,9,0)
		if _num3<10
			_num2:=_num3
		else
			_num2 := mod(_num3,10)
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 10 - _num2
		endif
		_char2 := _char2+str(_num4,1)
		_num3 := (val(subs(_char2,1,1)) * 4) +;
		(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
		(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
		(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
		(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
		if _num3<11
			_num2:=_num3
		else
			_num2 := mod(_num3,11)
		endif
		if _num2 == 1
			IF VAL(RIGHT(_CHAR2,1))+1==10
				_CHAR2:=LEFT(_CHAR2,8)+"0"
			ELSE
				_CHAR2:=LEFT(_CHAR2,8)+STR(VAL(RIGHT(_CHAR2,1))+1,1)
			ENDIF
			_num3 := (val(subs(_char2,1,1)) * 4) +;
			(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
			(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
			(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
			(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
			if _num3<11
				_num2:=_num3
			else
				_num2 := mod(_num3,11)
			endif
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		_char2 := right(_char2,1)+str(_num4,1)
		
	case mv_par05=="399"  && P/ HSBC Bamerindus
		_num3 := (val(subs(_char2,1,1)) * 5) +;
		(val(subs(_char2,2,1)) * 4) + (val(subs(_char2,3,1)) * 3) +;
		(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 7) +;
		(val(subs(_char2,6,1)) * 6) + (val(subs(_char2,7,1)) * 5)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 4) + (val(subs(_char2,9,1)) * 3) +;
		(val(subs(_char2,10,1)) * 2)
		_num2  := Mod(_num3,11)
		if _num2==0 .or. _num2==1
			_char2:="0"
		else
			_char2:=str(11-_num2,1)
		endif
		
	case mv_par05=="341"  && P/ ITAU
		
		_num3 :=  iif((val(subs(_char2,01,1)) * 1)<9,(val(subs(_char2,01,1)) * 1),val(substr(str((val(subs(_char2,01,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,01,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,02,1)) * 2)<9,(val(subs(_char2,02,1)) * 2),val(substr(str((val(subs(_char2,02,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,02,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,03,1)) * 1)<9,(val(subs(_char2,03,1)) * 1),val(substr(str((val(subs(_char2,03,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,03,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,04,1)) * 2)<9,(val(subs(_char2,04,1)) * 2),val(substr(str((val(subs(_char2,04,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,04,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,05,1)) * 1)<9,(val(subs(_char2,05,1)) * 1),val(substr(str((val(subs(_char2,05,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,05,1)) * 1),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,06,1)) * 2)<9,(val(subs(_char2,06,1)) * 2),val(substr(str((val(subs(_char2,06,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,06,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,07,1)) * 1)<9,(val(subs(_char2,07,1)) * 1),val(substr(str((val(subs(_char2,07,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,07,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,08,1)) * 2)<9,(val(subs(_char2,08,1)) * 2),val(substr(str((val(subs(_char2,08,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,08,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,09,1)) * 1)<9,(val(subs(_char2,09,1)) * 1),val(substr(str((val(subs(_char2,09,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,09,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,10,1)) * 2)<9,(val(subs(_char2,10,1)) * 2),val(substr(str((val(subs(_char2,10,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,10,1)) * 2),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,11,1)) * 1)<9,(val(subs(_char2,11,1)) * 1),val(substr(str((val(subs(_char2,11,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,11,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,12,1)) * 2)<9,(val(subs(_char2,12,1)) * 2),val(substr(str((val(subs(_char2,12,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,12,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,13,1)) * 1)<9,(val(subs(_char2,13,1)) * 1),val(substr(str((val(subs(_char2,13,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,13,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,14,1)) * 2)<9,(val(subs(_char2,14,1)) * 2),val(substr(str((val(subs(_char2,14,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,14,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,15,1)) * 1)<9,(val(subs(_char2,15,1)) * 1),val(substr(str((val(subs(_char2,15,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,15,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,16,1)) * 2)<9,(val(subs(_char2,16,1)) * 2),val(substr(str((val(subs(_char2,16,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,16,1)) * 2),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,17,1)) * 1)<9,(val(subs(_char2,17,1)) * 1),val(substr(str((val(subs(_char2,17,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,17,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,18,1)) * 2)<9,(val(subs(_char2,18,1)) * 2),val(substr(str((val(subs(_char2,18,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,18,1)) * 2),2,0),2,1))) +;
		iif((val(subs(_char2,19,1)) * 1)<9,(val(subs(_char2,19,1)) * 1),val(substr(str((val(subs(_char2,19,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,19,1)) * 1),2,0),2,1))) +;
		iif((val(subs(_char2,20,1)) * 2)<9,(val(subs(_char2,20,1)) * 2),val(substr(str((val(subs(_char2,20,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,20,1)) * 2),2,0),2,1)))
		
		_num2  := (_num3/10)
		_num4  := (_num2-int(_num2))*10
		if _num4==0
			_char2 := "0"
		else
			_char2 := STR(10-_num4,1)
		endif
endcase
return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥_CepBANRI  ≥ Autor≥ Claudio H. Ferreira   ≥ Data ≥  JUL/2011  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina que Verifica se o CEP e Valido Para o Banco BANRISUL  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
STATIC Function _CepBR(_xCEP)

Local _aArea   := GetArea()
Local _aAreaSX5:= SX5->(GetArea())
Local _lRet    := "ATE O VENCIMENTO PAGAR NA REDE BANCARIA"
Local _xCEPINI := ""
Local _xCEPFIN := ""

DbSelectArea("SX5")
DbSetOrder(1)
DbSeek(xFilial("SX5")+"ZC",.T.)
Do While !Eof() .And. SX5->X5_FILIAL==xFilial("SX5") .And. SX5->X5_TABELA == "ZC"
	_xCEPINI :=SubStr(SX5->X5_DESCRI,1,8)
	_xCEPFIN :=SubStr(SX5->X5_DESCRI,1,8)
	
	// Verifica Se eh Valido
	If left(_xCEP,5) = left(_xCEPINI,5)  // .And. _xCEP <= _xCEPFIN
		_lRet  :=SubStr(SX5->X5_DESCRI,10,20)
		Exit
	Endif
	
	DbSelectArea("SX5")
	DbSkip()
Enddo

RestArea(_aAreaSX5)
RestArea(_aArea)
Return(_lRet)


Static Function MenuDef()
Private aRotina := { { OemToAnsi("Pesquisar")     ,"AxPesqui"    , 0 , 1 , 0 , .F. } ,;
				     { OemToAnsi("Visualizar")    ,"U_V102FINX()" , 0 , 2 , 0 , NIL } ,;
				     { OemToAnsi("Imprimir")      ,"U_P102FINX()" , 0 , 6 , 0 , NIL } }

Return aRotina



/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ VALIDPERG ≥ Autor ≥ Claudio H. Ferreira  ≥ Data ≥28/07/2011≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ≥±±
±±≥          ≥ Se houver mais perguntas no SX1 do que as definidas aqui,  ≥±±
±±≥          ≥ deleta as excedentes do SX1.                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
AADD(_aRegs,{cPerg, "01", "Prefixo de:                   ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "02", "Prefixo atÈ:                  ", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "03", "TÌtulo de:                    ", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "04", "TÌtulo atÈ:                   ", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "05", "Banco p/ Emiss„o:             ", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",           "mv_par05", "",					  "",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "A62",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "06", "AgÍncia:                      ", "",    "",    "mv_ch6", "C", 05, 0,  0,     "G", "",           "mv_par06", "",              	  "",                 "",                 "",   "",   "",             	 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "07", "Conta:                        ", "",    "",    "mv_ch7", "C", 10, 0,  0,     "G", "",           "mv_par07", "",           		  "",                 "",                 "",   "",   "",    			    "",                "",                "",   "",   "",	  "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "08", "Sub-Conta:                    ", "",    "",    "mv_ch8", "C", 03, 0,  0,     "G", "",           "mv_par08", "",              	  "",                 "",                 "",   "",   "",         	    "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
AADD(_aRegs,{cPerg, "09", "Mensagem Extra:               ", "",    "",    "mv_ch9", "C", 60, 0,  0,     "G", "",           "mv_par09", "",                 "",                 "",                 "",   "",   "",   	          "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return


/*/{Protheus.doc} 

	FunÁıes auxiliares para tratar a nova funÁ„o de impress„o

@type function
@version  
@author LSSOUZA
@since 01/11/2022
/*/
Static Function o_Say(xPar1,xPar2,xPar3,xPar4,xPar5)
	oPrn:Say( nAddSay+(xPar1*nFatorV) , xPar2*nFatorH , xPar3, xPar4, xPar5 )
Return

Static Function o_Line(xPar1,xPar2,xPar3,xPar4)
	oPrn:Line( nAddLin+(xPar1*nFatorV) , xPar2*nFatorH , nAddLin+(xPar3*nFatorV) , xPar4*nFatorH )
Return

Static Function o_SayBitMap(xPar1,xPar2,xPar3,xPar4,xPar5)
	oPrn:SayBitMap( 40+(xPar1*nFatorV) , xPar2*nFatorH , xPar3 , xPar4 , xPar5 )
Return


// - FunÁıes origianis da rotina padr„o
User Function V102FinX()

	_lVisualiza := .t.
	FIN101MontaRel()

Return

User Function P102FINX()

	_lVisualiza := .f.
	FIN101MontaRel()

Return


// - DWT Luciano 20221014 - TEMPORARIO
Static Function EnviaBoletoEmail( cArqPDF ) AS BOOLEAN
	Local lRetorno  AS BOOLEAN 
	//Local oProcess  AS BOOLEAN
	Local cMensagem AS CHAR
	Local cComCopia AS CHAR 
	Local cSubject  AS CHAR
	Local cToEmail  AS CHAR
	Local cDetalhes AS CHAR
	Local cDrive, cDir, cNome, cExt
	DEFAULT cArqPDF := ""

	lRetorno  := .T.
	cComCopia := SuperGetMV( "DW_BOLPDFCC", .F., "financeiro01@diwibom.com.br;ti@diwibom.com.br;janete@diwibom.com.br;luciano.souza@dwtti.com.br" )
	cSubject  := SuperGetMV( "DW_BOLSUBJE", .F., "[DIWIBOM] - Envio de Boleto" )
	cToEmail  := SA1->A1_EMAIL

	cMensagem := GeraBodyHTML( SA1->A1_COD, SA1->A1_NOME, SE1->E1_PREFIXO, SE1->E1_NUM )

	// -- Para testes quando do uso do ambiente DESENV
	If AllTrim( GetEnvServer() ) == "DESENV" 

		cToEmail := "luciano.souza@dwtti.com.br"
		cSubject := cSubject + " - Email enviado como  TESTE - Desconsiderar"
	EndIf

	SplitPath( cArqPDF, @cDrive, @cDir, @cNome, @cExt )    

	__ArqPDF := "\Temp\" + cNome + cExt		

	// TSendMail(_cDest, _cCC, _cAssunto,_cMens,_nPorta, _cAnexo) 
	lRetorno := U_TSendMail( cToEmail, ;
	                         cComCopia, ;
							 cSubject,  ;
	                         cMensagem, ;
							 NIL,       ;
							 __ArqPDF )

	cDetalhes := "TO: " + cToEmail + " Com Copia: " + cComCopia + " Assunto: " + cSubject + ;
	             " Cliente: " + SA1->A1_COD + " - " + SA1->A1_NOME + " Titulo: " + SF2->F2_SERIE + " - " + SF2->F2_DOC + " Nome arquivo PDF enviado: " + cArqPDF
	ProcLogAtu( "MENSAGEM", "Dados de envio de e-mail", cDetalhes,, .T. )	

	/*
		oProcess            := TWFProcess():New("BOLPDFEMAIL", "Envio de Boleto por Email")

		oProcess:cSubject   := "[DIWIBOM] - TESTE - Envio de E-mail"
		//oProcess:cFromName  := "Luciano Souza"
		//oProcess:cFromAddr  := "luciano.souza@dwtti.com.br"
		oProcess:cTo        := "luciano.souza@dwtti.com.br"
		//oProcess:cCC        := "tiago@dwtti.com.br;fiscal@diwibom.com.br;ti@diwibom.com.br"
		oProcess:cBCC       := "luciano.de.souza@gmail.com"
		oProcess:cBody      := "Enviando o boleto"

		
		oProcess:NewTask("BOLPDFEMAIL", "\workflow\fontes\BoletoPDFEMail.html") 
		oProcess:oHTML:ValByName( "p.codcli" , "XXX" )


		oProcess:AttachFile("\temp\cfatura.pdf")


		oProcess:Start()
		//oProcess:Free()
		oProcess:Finish()
	*/

Return lRetorno

/*/{Protheus.doc} GeraBodyHTML
description
@type function
@version  
@author LSSOUZA
@since 27/10/2022
@return variant, return_description
/*/
Static Function GeraBodyHTML( cCodigoCliente, cNomeCliente, cSerieNF, cNumeroNF ) AS CHARACTER
	Local lReturn        AS BOOLEAN
	Local cBodyHTML      AS CHARACTER
	//Local cCodigoCliente AS CHARACTER 
	//Local cNomeCliente   AS CHARACTER 
	//Local cSerieNF       AS CHARACTER 
	//Local cNumeroNF      AS CHARACTER 

	DEFAULT cCodigoCliente := ""
	DEFAULT cNomeCliente   := ""
	DEFAULT cSerieNF       := ""
	DEFAULT cNumeroNF      := ""

	lReturn := .T.
	cBodyHTML := ""
	

	cBodyHTML := '<html xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:w="urn:schemas-microsoft-com:office:word" xmlns:m="http://schemas.microsoft.com/office/2004/12/omml" xmlns="http://www.w3.org/TR/REC-html40"><head>'
	cBodyHTML += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cBodyHTML += '<meta name="Generator" content="Microsoft Word 15 (filtered medium)">'
	cBodyHTML += '<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'o\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'w\:* {behavior:url(#default#VML);}'
	cBodyHTML += '.shape {behavior:url(#default#VML);}'
	cBodyHTML += '</style><![endif]--><style><!--'
	cBodyHTML += '/* Font Definitions */'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Wingdings;'
	cBodyHTML += '	panose-1:5 0 0 0 0 0 0 0 0 0;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:"Cambria Math";'
	cBodyHTML += '	panose-1:2 4 5 3 5 4 6 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Calibri;'
	cBodyHTML += '	panose-1:2 15 5 2 2 2 4 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Verdana;'
	cBodyHTML += '	panose-1:2 11 6 4 3 5 4 4 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:inherit;}'
	cBodyHTML += '/* Style Definitions */'
	cBodyHTML += 'p.MsoNormal, li.MsoNormal, div.MsoNormal'
	cBodyHTML += '	{margin:0cm;'
	cBodyHTML += '	font-size:11.0pt;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;}'
	cBodyHTML += 'a:link, span.MsoHyperlink'
	cBodyHTML += '	{mso-style-priority:99;'
	cBodyHTML += '	color:#0563C1;'
	cBodyHTML += '	text-decoration:underline;}'
	cBodyHTML += 'span.EstiloDeEmail22'
	cBodyHTML += '	{mso-style-type:personal-reply;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;'
	cBodyHTML += '	color:windowtext;}'
	cBodyHTML += '.MsoChpDefault'
	cBodyHTML += '	{mso-style-type:export-only;'
	cBodyHTML += '	font-size:10.0pt;}'
	cBodyHTML += '@page WordSection1'
	cBodyHTML += '	{size:612.0pt 792.0pt;'
	cBodyHTML += '	margin:70.85pt 3.0cm 70.85pt 3.0cm;}'
	cBodyHTML += 'div.WordSection1'
	cBodyHTML += '	{page:WordSection1;}'
	cBodyHTML += '--></style><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapedefaults v:ext="edit" spidmax="1026" />'
	cBodyHTML += '</xml><![endif]--><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapelayout v:ext="edit">'
	cBodyHTML += '<o:idmap v:ext="edit" data="1" />'
	cBodyHTML += '</o:shapelayout></xml><![endif]-->'
	cBodyHTML += '</head>'

	cBodyHTML += '<body lang="PT-BR" link="#0563C1" vlink="#954F72" style="word-wrap:break-word">'
	cBodyHTML += '<div class="WordSection1">'
	cBodyHTML += '<p class="MsoNormal"><o:p>&nbsp;</o:p></p>'
	cBodyHTML += '<p>Prezado cliente <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cCodigoCliente + " - " + cNomeCliente
	cBodyHTML += '</span></strong><o:p></o:p></p>'
	cBodyHTML += '<p>Estamos lhe enviando o boleto referente a nota fiscal de n˙mero <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cSerieNF + " " + cNumeroNF + " "
	cBodyHTML += '</span></strong> enviada anteriormente.<o:p></o:p></p>'
	cBodyHTML += '<p>Atenciosamente<o:p></o:p></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US">Em caso de d˙vidas entrar em contato:<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">DIWIBOM - Distrib. de Prod. Alim. Ltda<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">('
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 3218-3300<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">)'
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 99118-5503<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">+</span><span style="font-size:10.0pt;color:red">&nbsp;&nbsp;&nbsp;'
	cBodyHTML += '<a href="mailto:xxxxxxxxxxxxxxx@diwibom.com.br">financeiro@diwibom.com.br</a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">Site: <a href="http://www.diwibom.com.br/">'
	cBodyHTML += '<span style="color:red">www.diwibom.com.br</span></a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><img border="0" width="110" height="76" style="width:1.1458in;height:.7916in" id="Imagem_x0020_4" src="cid:/workflow/image002.jpg@01D8E3A3.81D73A10">&nbsp;</span><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif">'
	cBodyHTML += '<span style="color:#1F497D">&nbsp;<img border="0" width="92" height="76" style="width:.9583in;height:.7916in" id="Imagem_x0020_2" src="cid:\workflow\image003.jpg@01D8E3A3.81D73A10"></span>&nbsp;<span style="color:#1F497D">&nbsp;&nbsp;<img border="0" width="76" height="76" style="width:.7916in;height:.7916in" id="Imagem_x0020_3" src="cid:image004.png@01D8E3A3.81D73A10"><o:p></o:p></span></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="background:white"><b><span style="font-size:9.0pt;color:#323130;border:none windowtext 1.0pt;padding:0cm">Aviso legal!</span></b><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="text-align:justify;background:white"><span style="font-size:9.0pt;font-family:inherit;color:#323130;border:none windowtext 1.0pt;padding:0cm">Este e-mail e quaisquer arquivos em anexos transmitidos, de uso exclusivo do destinat·rio'
	cBodyHTML += 'pretendido, podem conter informaÁıes sigilosas, confidenciais, reservadas ou privilegiadas. Se vocÍ recebeu este e-mail e/ou qualquer arquivo anexo indevidamente, por favor, avise-nos imediatamente, eliminando-os em seguida de todos os seus bancos de dados.'
	cBodyHTML += 'A utilizaÁ„o indevida desta mensagem e arquivos caracteriza desvio de finalidade terminantemente proibido, sendo vedadas suas reproduÁıes, cÛpias, transmissıes, encaminhamentos, disseminaÁıes, publicaÁıes, modificaÁıes ou quaisquer outros tipos de utilizaÁ„o'
	cBodyHTML += 'sem a prÈvia e cabÌvel autorizaÁ„o expressa, caso em que o remetente n„o assume responsabilidade. O desvio de finalidade implica ilÌcito e/ou uso abusivo, com previsıes de garantia do direito do remetente e responsabilidades para o infrator previstas na legislaÁ„o'
	cBodyHTML += 'brasileira vigente, em especial na CF 5∫ XII e na LGPD 3∫ e 5∫ X.</span><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '</div>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<div style="border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0cm 0cm 0cm">'
	cBodyHTML += '</div>'
	cBodyHTML += '</div>'
	cBodyHTML += '</body>'
	cBodyHTML += '</html>''

Return cBodyHTML



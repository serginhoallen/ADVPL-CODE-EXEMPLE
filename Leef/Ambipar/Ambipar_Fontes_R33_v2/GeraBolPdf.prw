#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch"
#Include "RwMake.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"

#Define COLUNA_1		540
#Define COLUNA_2		880
#Define COLUNA_3		1130
#Define COLUNA_4		1380
#Define COLUNA_5		1850
#Define ALTURA_CABEC	80
#Define ALTURA_CAMPOS	80
#Define ALTURA_SACADO	210
#Define LARG_PONT		20
#Define ESP_PONT		20
#Define ALIN_ESQ		0
#Define ALIN_DIR		1
#Define ALIN_CEN		2
#Define MARGEM_ESQ		50
#Define MARGEM_DIR	 	2300
#Define PIC_DATAS		"dd/mm/yyyy"


/*/{Protheus.doc} GeraBolPdf
Geração dos Boletos em PDF
	
@author 	Victor Hugo
@since 		29/07/2014

@param 		oBolObj, BoletosProtheus, Objeto de Geração de Boletos
@param 		cDirPdf, String, Diretório para geração dos PDFs

@return		Array Lista dos PDFs Gerados

@obs		Atualização 2019.06.03. Eurai Rapelli - #23556 - Alteracao em texto fixo do BOLETO. Banco safra homologação
@obs		Atualização 2021.09.03. Anderson Fernandes - Logitink - Gera primeiro a NFS-e
																	5 Tentativas para gerar a NFS-e
																	Verifica se o status da nota F2_FIMP
/*/
user function GeraBolPdf(oBolObj, cDirPdf)

	local nI 		 := 0
	local nTotTit	 := 0
	local nTitAtu	 := 0
	local cPrefixo	 := ""
	local cNumero	 := ""
	local cParcela	 := ""
	local cTipo		 := ""
	local cPdf		 := ""
	local aPdfs		 := {}
	local aTitulos	 := {}
	Local lImpNFSE   := GetMV("GB_IMPNFSE",,.F.)  // EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	Local cFilNFSE   := GetMV("GB_FILNFSE",,"")	// EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	Local cFileXML   := ""
	Local aAreaSF2   := SF2->(GetArea())
	Local cDirXML   := "\NOTA_SERVICO\"  // EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	Local cFilGPS   := GetMV("GB_FILGPS",,"")	// EOB - Logithink - 30/09/2020 - tratamento para impressão de GPS
	Local cFilDrfIR := GetMV("GB_FDRFIR",,"")	// EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - IR
	Local cFilDrfPCC := GetMV("GB_FDRFPCC",,"")	  // EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - PCC
	Local aAreaSE1  := SE1->(GetArea())
	Local aAreaSED  := SED->(GetArea())
	Local aAreaSA1  := SA1->(GetArea())
	Local nScan		:= 0
	Local nPdf
	Local lTemXML	:= .F.
	Local lDanfe_Imprime := SuperGetMv("AM_LIIMPDA",.F.,.F.)
	Local lFatura_Imprime := SuperGetMv("AM_LIIMPFA",.F.,.F.)
	Local cSerie_Fatura := AllTrim(SuperGetMv("AM_SERFATU",.F.,"F/"))

	private oBol	 := oBolObj
	private oPrint	 := nil
	private aErros   := {}

	If !lIsDir(cDirXML)
		MontaDir(cDirXML)
	Endif
	SF2->(dbSetOrder(1))
	SE1->(dbSetOrder(1))
	SED->(dbSetOrder(1))
	SA1->(dbSetOrder(1))

	if !chkTitulos(@oBol)
		return
	endIf

	aTitulos := oBol:aTitulos
	nTotTit  := Len(aTitulos)

	if oBol:lProcBar
		ProcRegua(nTotTit)
	endIf

	for nI := 1 to nTotTit

		cPrefixo	:= aTitulos[nI,1]
		cNumero 	:= aTitulos[nI,2]
		cParcela 	:= aTitulos[nI,3]
		cTipo	 	:= aTitulos[nI,4]

		/****************/
		//Verifica se a nota esta autorizada, antes de gerar os boletos
		//Anderson Fernandes - Logithink - 03/09/2021
		If ALLTRIM(cTipo) == "NF"
			SF2->(dbSeek(xFilial("SF2") + cNumero + cPrefixo))
			If lImpNFSE .AND. AllTrim(SF2->F2_ESPECIE) == 'RPS'
				If SF2->F2_FIMP <> "S"
					XMLNFSE(@cFileXML)
					SLEEP(1000)
					If !Empty(cFileXML)
						lTemXML:= .T.
					Else
						nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })
						aLogbol[nScan][24]	:= "NOTA FISCAL NÃO MONITORADA, O BOLETO NÃO SERÁ GERADO."
						LOOP

					EndIf

				EndIf
			EndIf
		EndIf
		/****************/		

		// EOB - 22/09/2020 - Tratamento para impressão da NFS-e
		//2021.09.03. Anderson Fernandes - Tentativas de gerar o pdf da NFS-e
		//If ALLTRIM(cPrefixo) == "RPS" .AND. ALLTRIM(cTipo) == "NF"
		If ALLTRIM(cTipo) == "NF"  // Alteracao para atender filiais que as NF não tem o Prefixo é igual a RPS(54,51,etc)
			SF2->(dbSeek(xFilial("SF2") + cNumero + cPrefixo))
			If AllTrim(SF2->F2_ESPECIE) == 'RPS'
				IF  lImpNFSE .AND. ALLTRIM(cFilAnt) $ cFilNFSE
					// Checar se a NFS-e está autorizada
					//SF2->(dbSeek(xFilial("SF2") + cNumero + cPrefixo))
					If SF2->F2_FIMP == "S" .OR. lTemXML
						If !lTemXML
							// Recupera XML da NFS-e
							Processa({|| XMLNFSE(@cFileXML)},"Recuperando XML da NFS-e: " + ALLTRIM(cNumero)+'-'+ALLTRIM(cPrefixo))
							SLEEP(1000)
						EndIf
						If !Empty(cFileXML)
							// Imprime a NFS-e conforme xml recuperado
							cPdfNFSe := criaPdfNFSe(ALLTRIM(cDirPdf), cFileXML)
							SLEEP(1000)
							If File(cPdfNFSe)
								aAdd(aPdfs, cPdfNFSe)

								nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
									AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

								If 	nScan > 0

									aLogbol[nScan][29]	:= "SIM"
									aLogbol[nScan][25]	:= cPdfNFSe

								Endif

							Else
								//Tentativa de gerar novamente o PDF da NFS-e
								For nPdf:= 1 to 5
									// Imprime a NFS-e conforme xml recuperado
									cPdfNFSe := criaPdfNFSe(ALLTRIM(cDirPdf), cFileXML)
									SLEEP(1000)

									If File(cPdfNFSe)
										aAdd(aPdfs, cPdfNFSe)

										nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
											AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

										If 	nScan > 0

											aLogbol[nScan][29]	:= "SIM"
											aLogbol[nScan][25]	:= cPdfNFSe

										Endif
										Exit
									EndIf
								Next

//								If 	AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
//									AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) == aLogbol[nI][28]
								If !File(cPdfNFSe)
									nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
										AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

									If 	nScan > 0
										aLogbol[nScan][24]	:= "ERRO AO GERAR PDF DA NFS-e, BOLETO NÃO SERÁ ENVIADO."
										aLogbol[nScan][29]	:= "NAO"
									Endif

									LOOP
								EndIf

							Endif

						Else

//							If 	AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
//							AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) == aLogbol[nI][28]

							nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
								AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

							If 	nScan > 0

								aLogbol[nScan][24]	:= "NAO RECUPEROU NFSe NA PREFEITURA"
								aLogbol[nScan][29]	:= "NAO"

							Endif

						EndIf

					Else

						AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Nota de serviço não autorizada pela prefeitura.')

						nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
							AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

						If 	nScan > 0

							aLogbol[nScan][24]	:= "NOTA DE SERVIÇO NÃO AUTORIZADA PELA PREFEITURA"
							aLogbol[nScan][29]	:= "NAO"

						Endif

					EndIf

				EndIf

				// Posiciona no Título e cliente
				SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))
				SA1->(dbSeek(xFilial("SA1")+SE1->(E1_CLIENTE + E1_LOJA)))
				// EOB - 30/09/2020 - Tratamento para impressão da Guia de INSS
				If ALLTRIM(cFilAnt) $ cFilGPS
					// Verifica se tem INSS e se há o título de abatimento do INSS
					If SE1->E1_INSS > 0 .AND. AchouAbat("INSS", cPrefixo, cNumero)
						cPdfGPS := PrintGPS(ALLTRIM(cDirPdf))
						If File(cPdfGPS)
							aAdd(aPdfs, cPdfGPS)
						EndIf
					EndIf
				EndIf

				// EOB - 06/10/2020 - Tratamento para impressão da Darf - IR
				If ALLTRIM(cFilAnt) $ cFilDrfIR
					// Verifica se tem IR e se há o título de abatimento de IR
					If SE1->E1_IRRF > 0 .AND. AchouAbat("IR", cPrefixo, cNumero)
						cPdfDarf := PrintDarf(ALLTRIM(cDirPdf),"IR")
						If !EMPTY(cPdfDarf) .AND. File(cPdfDarf)
							aAdd(aPdfs, cPdfDarf)
						EndIf
					EndIf
				EndIf

				// EOB - 09/10/2020 - Tratamento para impressão da Darf - PCC
				If ALLTRIM(cFilAnt) $ cFilDrfPCC
					// Verifica se tem IR e se há o título de abatimento de IR
					If (SE1->E1_PIS > 0 .AND. AchouAbat("PIS", cPrefixo, cNumero)) .OR.;
							(SE1->E1_COFINS > 0 .AND. AchouAbat("COFINS", cPrefixo, cNumero)) .OR.;
							(SE1->E1_CSLL > 0 .AND. AchouAbat("CSLL", cPrefixo, cNumero))
						cPdfDarf := PrintDarf(ALLTRIM(cDirPdf),"PCC")
						If !EMPTY(cPdfDarf) .AND. File(cPdfDarf)
							aAdd(aPdfs, cPdfDarf)
						EndIf
					EndIf
				EndIf
			ElseIf AllTrim(SF2->F2_ESPECIE) == 'SPED' .AND. SF2->F2_FIMP == "S" .AND. lDanfe_Imprime
				cFilePDF := U_AMGDANFE(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,AllTrim(cDirPdf))
				If File(cFilePDF)
					aAdd(aPdfs, cFilePDF)
				Else
					Alert("NAO ACHOU")
				EndIf
			ElseIf lFatura_Imprime .AND. AllTrim(SF2->F2_SERIE) $ Upper(cSerie_Fatura)
				// Posiciona no Título e cliente
				SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))
				SA1->(dbSeek(xFilial("SA1")+SE1->(E1_CLIENTE + E1_LOJA)))

				cFilePDF := U_AMGFATURA(cDirPdf)
				If File(cFilePDF)
					aAdd(aPdfs, cFilePDF)
				EndIf
			EndIf
		EndIf

		//Tratativa Específica Ambipar - Valida geração de boletos para contratos com forma de pagamento BOLETO
		If VALIDA_CONTRATO(cPrefixo, cNumero, cParcela, cTipo)
			cPdf 		:= criaPdfBoleto(cDirPdf, cPrefixo, cNumero, cParcela, cTipo)
			SLEEP(1000)
			if File(cPdf)
				aAdd(aPdfs, cPdf)
				//--------------------// Moisés - Jul/2021--------------------------
				nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
					AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

				If 	nScan > 0

					aLogbol[nScan][22]	:= "SIM"
					aLogbol[nScan][24]		:= cPdf
					nScan := 0

				Endif

			else

				If 	AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
						AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) == aLogbol[nI][28]

					aLogbol[nScan][24]	:= "NAO GEROU PDF"

				Endif

			Endif
//--------------------------------------Fim Inclusão //  Moisés - Jul/2021--------------------------
		Else

			nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
				AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

			If 	nScan > 0

//				If 	AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
//					AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) == aLogbol[nI][28]

				If !EMPTY(ALLTRIM(aLogbol[nScan][20]))

					aLogbol[nScan][24]	:= "FORMA DE PAGTO NAO GERA BOLETO"

				Else

					aLogbol[nScan][24]	:= "NAO GEROU PDF - FORMA DE PAGTO NAO INFORMADO"

				EndIf

			Endif

		Endif

		if oBol:lProcBar
			IncProc("Título "+AllTrim(Str(++nTitAtu))+" de "+AllTrim(Str(nTotTit))+" ...")
		endIf

	next nI
	// EOB - 23/09/2020 - Apresenta os erros encontrados na geração das NFS-e
	/*---Exibição de erros inibido por solicitação de Gabriella Silva e Diego Portugal --------\\																							  
	If Len(aErros) > 0
		U_ERRNFSE()
	EndIf
	------------------------------------------------------------------------------------------*/																							 

	RestArea(aAreaSF2)
	RestArea(aAreaSE1)
	RestArea(aAreaSED)
	RestArea(aAreaSA1)
return aPdfs

/**
 * Criação do PDF de um Boleto
 */
static function criaPdfBoleto(cDirPdf, cPrefixo, cNumero, cParcela, cTipo)

	local cPdf		:= ""
	local cNomePdf	:= oBol:getIdPdf(cPrefixo, cNumero, cParcela, cTipo)
	local oPdf   	:= LibPdfObj():newLibPdfObj(cNomePdf, cDirPdf)
	local nI		:= 0

	private nOpcao	:= 0
	private nInico	:= 0

	oPrint := oPdf:getFwMsPrinter()

	oPrint:startPage()

	for nI := 1 to 2

		nOpcao	:= nI
		nInicio	:= if(nOpcao == 1, 50, 1550)

		fImpDados(cPrefixo, cNumero, cParcela, cTipo)

	next nI

	oPrint:endPage()

	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf

return cPdf

/**
 * Funcao		:	fImpLayout
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Impressao do Layout dos Boletos
 */
Static Function fImpLayout()

	Local nI		:= 0
	Local nLinha	:= 0
	Local nQtdPont  := 0
	Local nPosPont  := 0
	Local nLargBox  := 2500
	Local nLinhaBox := if(nOpcao == 1, 1060, 2560)

	// Box Agrupador
	oPrint:Box((nInicio + ALTURA_CABEC), MARGEM_ESQ, nLinhaBox, nLargBox)

	// Pontilhado caso esteja Imprimindo a Via com o Codigo de Barras
	If (nOpcao == 2)
		nLinha 	 	:= (nInicio - 200)
		nPosPont	:= MARGEM_ESQ
		nQtdPont 	:= (MARGEM_DIR - MARGEM_ESQ) / (LARG_PONT + ESP_PONT)
		For nI := 1 To nQtdPont
			oPrint:Line(nLinha, nPosPont, nLinha, (nPosPont + LARG_PONT))
			nPosPont += (LARG_PONT + ESP_PONT)
		Next nI
	EndIf

	// Linhas Verticais do Cabecalho
	oPrint:Line(nInicio, COLUNA_1, nInicio + ALTURA_CABEC, COLUNA_1)
	oPrint:Line(nInicio, COLUNA_2, nInicio + ALTURA_CABEC, COLUNA_2)

	// Segunda a Sexta Linha Horizontal
	nLinha := (nInicio + ALTURA_CABEC)
	For nI := 2 To 6
		nLinha += ALTURA_CAMPOS
		oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)
	Next nI

	// Linhas Verticais dos Dados dos Titulos
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 3)
	oPrint:Line(nLinha, COLUNA_1, nLinha + (ALTURA_CAMPOS * 2), COLUNA_1)
	oPrint:Line(nLinha, COLUNA_2, nLinha + (ALTURA_CAMPOS * 2), COLUNA_2)
	oPrint:Line(nLinha, COLUNA_3, nLinha + (ALTURA_CAMPOS * 2), COLUNA_3)
	oPrint:Line(nLinha, COLUNA_4, nLinha + (ALTURA_CAMPOS * 2), COLUNA_4)

	// Quinta Linha Vertical
	nLinha := (nInicio + ALTURA_CABEC)
	oPrint:Line(nLinha, COLUNA_5, nLinha + (ALTURA_CAMPOS * 9) + ALTURA_SACADO, COLUNA_5)

	// Linhas Horizontais dos Campos a Direita do Quadro de Instrucoes de Cobranca
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 4)
	For nI := 1 To 5
		oPrint:Line(nLinha, COLUNA_5, nLinha, nLargBox)
		nLinha += ALTURA_CAMPOS
	Next nI

	// Linhas Horizontais do Quadro Pagador
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 9)
	oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)
	nLinha += ALTURA_SACADO
	oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)

Return

/**
 * Funcao		:	fImpDados
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Impressao dos Dados dos Boletos
 *
 * Parametros	:	cPrefixo 	- Prefixo do Titulo          
 *					cNumero		- Numero do Titulo
 *					cParcela	- Parcela do Titulo
 *					cTipo		- Tipo do Titulo
 *					oBol 		- Objeto Gerenciador da Impressao de Boletos 
 */
Static Function fImpDados(cPrefixo, cNumero, cParcela, cTipo)

	Local oFun			:= AdvplFun():New()
	Local cBanco		:= ""
	Local cDigBco		:= ""
	Local cImpBanco		:= ""
	Local cNomeBanco	:= ""
	Local cLogotipo		:= ""
	Local cLocalPag		:= ""
	Local cCedente		:= ""
	Local cEndCedente	:= ""
	Local cAgencia		:= ""
	Local cCodCedente	:= ""
	Local cNumDoc		:= ""
	Local cEspDoc		:= ""
	Local cAceite		:= ""
	Local cNossoNum		:= ""
	Local cDvNossoNum	:= ""
	Local cImpNossoNum	:= ""
	Local cUsoBanco		:= ""
	Local cCarteira		:= ""
	Local cEspecie		:= ""
	Local cQuantidade	:= ""
	Local cValor		:= ""
	Local cLin1Sacado 	:= ""
	Local cLin2Sacado 	:= ""
	Local cLin3Sacado 	:= ""
	Local cConvenio		:= ""
	Local cCodBaixa		:= ""
	Local cTxtAutent  	:= ""
	Local cCodBarras	:= ""
	Local cTpCodBar		:= ""
	Local cPicValores	:= PesqPict("SE1", "E1_VALOR")

	Local nI			:= 0
	Local nLinha		:= 0
	Local nSavLinha		:= 0
	Local nLin1Logo 	:= 0
	Local nLin2Logo 	:= 0
	Local nColLogo		:= 0
	Local nLargLogo		:= 0
	Local nAltLogo		:= 0
	Local nValorDoc		:= 0
	Local nDescAbat		:= 0
	Local nOutrasDed	:= 0
	Local nMoraMulta	:= 0
	Local nOutrosAcre 	:= 0
	Local nVlrCobrado	:= 0
	Local nColCodBar	:= 0
	Local nLinCodBar	:= 0
	Local nLargCodBar	:= 0
	Local nAltCodBar	:= 0
	Local nIncLin1		:= 35
	Local nIncLin2		:= 46
	Local nIncTitCol	:= 15
	Local nIncCposCol	:= 20
	Local nColTit1		:= (MARGEM_ESQ + nIncTitCol)
	Local nColCpo1		:= (nColTit1 + nIncCposCol)
	Local nColTit2		:= (COLUNA_1 + nIncTitCol)
	Local nColCpo2		:= (nColTit2 + nIncCposCol)
	Local nColTit3		:= (COLUNA_2 + nIncTitCol)
	Local nColCpo3		:= (nColTit3 + nIncCposCol)
	Local nColTit4		:= (COLUNA_3 + nIncTitCol)
	Local nColCpo4		:= (nColTit4 + nIncCposCol)
	Local nColTit5		:= (COLUNA_4 + nIncTitCol)
	Local nColCpo5		:= (nColTit5 + nIncCposCol)
	Local nColTit6		:= (COLUNA_5 + nIncTitCol)
	Local nColCpo6		:= (MARGEM_DIR - 145)
	Local dVencto		:= CtoD("")
	Local dDataDoc		:= CtoD("")
	Local dDtProc		:= CtoD("")
	Local oArial07		:= TFont():New("Arial", 09, 09, , .F., , , , , .F.)
	Local oArial08N		:= TFont():New("Arial", 10, 10, , .T., , , , , .F.)
	Local oArial10N		:= TFont():New("Arial", 12, 12, , .T., , , , , .F.)
	Local oArial12N		:= TFont():New("Arial", 14, 14, , .T., , , , , .F.)
	Local oArial20N		:= TFont():New("Arial", 22, 22, , .T., , , , , .F.)
	//Local oFontCodBar 	:= TFont():New("Courier new", nil, -16, .T.)
	Local aInstrucoes	:= {}
	local aTxtRecibo	:= {}
	Local aArea			:= getArea()
	Local aAreaSEE		:= SEE->(getArea())
	Local aAreaSE1		:= SE1->(getArea())
	Local aAreaSA1		:= SA1->(getArea())
	Local aAreaSA6		:= SA6->(getArea())
	Local aAreaZB1		:= ZB1->(getArea())
	Local aAreaZB2		:= ZB2->(getArea())
	Local aAreaZB3		:= ZB3->(getArea())

	// Posiciona todas as tabelas necessarias
	oBol:posicionaTabelas(cPrefixo, cNumero, cParcela, cTipo)

	// Consiste o Nosso Numero
	if !Empty(ZB1->ZB1_GRVNN) .AND. !Empty(SE1->E1_ZZDVNN) .and. Empty(SE1->E1_NUMBCO)
		if (Type("oMainWnd") == "O")
			oFun:showHelp("Título Iconsistente", "Não é possível gerar Boleto para o Título "+cPrefixo+cNumero+cParcela+cTipo+;
				" pois o mesmo possui DV do Nosso Número mas não possui Nosso Número.", "Execute a Rotina de Restauração de Boletos")
		endIf
		return .F.
	endIf

	fImpLayout()

	// Coleta os Dados da Configuracao do Boleto
	cBanco 		:= ZB1->ZB1_BANCO
	cDigBco		:= ZB1->ZB1_DIGBCO
	if ZB1->(FieldPos("ZB1_IMPBCO") > 0)
		cImpBanco := ZB1->ZB1_IMPBCO
	endIf
	cLocalPag	:= AllTrim(&(ZB1->ZB1_LOCPAG))
	dVencto		:= &(ZB1->ZB1_VENCTO)
	cCedente	:= AllTrim(&(ZB1->ZB1_CEDENTE))
	if ZB1->(FieldPos("ZB1_ENDCED") > 0)
		cEndCedente	:= AllTrim(&(ZB1->ZB1_ENDCED))
	endIf
	cAgencia	:= AllTrim(&(ZB1->ZB1_AGEIMP))
	cCodCedente	:= AllTrim(&(ZB1->ZB1_CODCED))
	dDataDoc	:= &(ZB1->ZB1_DTDOC)
	cNumDoc		:= AllTrim(&(ZB1->ZB1_NUMDOC))
	cEspDoc		:= AllTrim(&(ZB1->ZB1_ESPDOC))
	cAceite		:= AllTrim(&(ZB1->ZB1_ACEITE))
	dDtProc		:= &(ZB1->ZB1_DTPROC)
	cNossoNum	:= AllTrim(&(ZB1->ZB1_NOSSON))
	cDvNossoNum	:= AllTrim(&(ZB1->ZB1_DVNNUM))
	cImpNossoNum:= cNossoNum + If(ZB1->ZB1_IMPDV <> "N", "-"+cDvNossoNum, "")
	cUsoBanco	:= AllTrim(&(ZB1->ZB1_USOBCO))
	cCarteira	:= AllTrim(&(ZB1->ZB1_CARTEI))
	cEspecie	:= AllTrim(&(ZB1->ZB1_ESPECI))
	cQuantidade	:= AllTrim(&(ZB1->ZB1_QUANTI))
	cValor		:= AllTrim(&(ZB1->ZB1_VALOR))
	nValorDoc	:= &(ZB1->ZB1_VLDOC)
	nDescAbat	:= &(ZB1->ZB1_DESABA)
	nOutrasDed	:= &(ZB1->ZB1_OUTDED)
	nMoraMulta	:= &(ZB1->ZB1_MORMUL)
	nOutrosAcre := &(ZB1->ZB1_OUTACR)
	cLin1Sacado := AllTrim(&(ZB1->ZB1_SACAD1))
	cLin2Sacado := AllTrim(&(ZB1->ZB1_SACAD2))
	cLin3Sacado := AllTrim(&(ZB1->ZB1_SACAD3))
	cCodBaixa	:= AllTrim(&(ZB1->ZB1_CODBX))
	cConvenio	:= AllTrim(&(ZB1->ZB1_CONVEN))
	nLin1Logo	:= ZB1->ZB1_LI1LOG
	nLin2Logo	:= ZB1->ZB1_LI2LOG
	nColLogo	:= ZB1->ZB1_COLLOG
	nLargLogo	:= ZB1->ZB1_LARLOG
	nAltLogo	:= ZB1->ZB1_ALTLOG
	cLogotipo	:= AllTrim(ZB1->ZB1_LOGO)
	cNomeBanco	:= AllTrim(ZB1->ZB1_NOME)
	cTpCodBar	:= AllTrim(ZB1->ZB1_TPBAR)
	nLinCodBar	:= ZB1->ZB1_LINBAR
	nColCodBar	:= ZB1->ZB1_COLBAR
	nLargCodBar	:= ZB1->ZB1_LARBAR
	nAltCodBar	:= ZB1->ZB1_ALTBAR

	// EOB - 22/10/2020
	IF cBanco == '341'
		cImpNossoNum:= cCarteira + " / " + cNossoNum + If(ZB1->ZB1_IMPDV <> "N", "-"+cDvNossoNum, "")
	ENDIF

	// Calcula o Valor Cobrado
	If (ZB1->ZB1_IMPVLC == "S")
		nVlrCobrado := nValorDoc
		nVlrCobrado -= nDescAbat
		nVlrCobrado -= nOutrasDed
		nVlrCobrado += nMoraMulta
		nVlrCobrado += nOutrosAcre
	EndIf

	// Impressao do Logotipo ou Nome do Banco
	If !Empty(cLogotipo) .AND. File(cLogotipo)
		nLinha := If(nOpcao == 1, nLin1Logo, nLin2Logo)
		oPrint:sayBitmap(nLinha, nColLogo, cLogotipo, nLargLogo, nAltLogo)
	Else
		nLinha := (nInicio + ALTURA_CABEC) - 65
		oPrint:Say(nLinha, nColTit1, cNomeBanco, oArial12N)
	EndIf

	// Codigo do Banco na Camara de Compensacao
	nLinha := (nInicio + ALTURA_CABEC) - 20
	if Empty(cImpBanco)
		cImpBanco := cBanco+"-"+cDigBco
	endIf
	oPrint:Say(nLinha+5, nColTit2+80, cImpBanco, oArial20N)

	// Coleta a String do Codigo de Barras
	cCodBarras := oBol:getStrCodBarras()

	//MemoWrite("Y:\Desktop\boleto.txt", "cCodBarras: " + cCodBarras + CRLF+CRLF + "oBol:getStrLinDig(cCodBarras): " + oBol:getStrLinDig(cCodBarras))

	// Impressao da Linha Digitavel
	oPrint:Say(nLinha+8, nColTit3+60, oBol:getStrLinDig(cCodBarras), oArial10N)

	// Texto Recibo do Sacado
	if (nOpcao == 1)
		oPrint:Say(nLinha+12, (MARGEM_DIR - 35), "Recibo do Pagador", oArial07, , , , ALIN_DIR)
	endIf

	// Primeira Linha de Dados - Local de Pagamento e Vencimento
	nLinha := (nInicio + ALTURA_CABEC) + 25
	oPrint:Say(nLinha, nColTit1, "Local de Pagamento", oArial07)
	oPrint:Say(nLinha, nColTit6, "Vencimento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cLocalPag, oArial08N)
	oPrint:Say(nLinha, nColCpo6, oFun:StrData(dVencto), oArial08N, , , , ALIN_DIR)

	// Segunda Linha de Dados - Beneficiario e Agencia/Codigo do Beneficiario
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Beneficiário", oArial07)
	oPrint:Say(nLinha, nColTit6, "Agência/Código do Beneficiário", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cCedente, oArial08N)
	if (cBanco == "748")
		oPrint:Say(nLinha, nColCpo6, AllTrim(cAgencia)+"."+cCodCedente, oArial08N, , , , ALIN_DIR)
	else
		oPrint:Say(nLinha, nColCpo6, AllTrim(cAgencia)+" / "+cCodCedente, oArial08N, , , , ALIN_DIR)
	endIf

	// Terceira Linha de Dados - Endereço do Beneficiario e Nosso Numero
	nLinha += (nIncLin2 - 5)
	oPrint:Say(nLinha, nColTit1, "Endereço Beneficiário / Beneficiário Avalista", oArial07)
	oPrint:Say(nLinha, nColTit6, "Nosso Número", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cEndCedente, oArial08N)
	oPrint:Say(nLinha, nColCpo6, cImpNossoNum, oArial08N, , , , ALIN_DIR)

	// Quarta Linha de Dados - Data do Documento, Numero do Documento, Especie Doc., Aceite, Data do Proc. e Valor do Documento
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Data do Documento", oArial07)
	oPrint:Say(nLinha, nColTit2, "Número do Documento", oArial07)
	oPrint:Say(nLinha, nColTit3, "Espécie Doc.", oArial07)
	oPrint:Say(nLinha, nColTit4, "Aceite", oArial07)
	oPrint:Say(nLinha, nColTit5, "Data de Processamento", oArial07)
	oPrint:Say(nLinha, nColTit6, "(=) Valor do Documento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1+140, oFun:StrData(dDataDoc), oArial08N)
	oPrint:Say(nLinha, nColCpo2+30, cNumDoc, oArial08N)
	oPrint:Say(nLinha, nColCpo3+80, cEspDoc, oArial08N)
	oPrint:Say(nLinha, nColCpo4+80, cAceite, oArial08N)
	oPrint:Say(nLinha, nColCpo5+140, oFun:StrData(dDtProc), oArial08N)
	oPrint:Say(nLinha, nColCpo6, AllTrim(Transform(nValorDoc, cPicValores)), oArial08N, , , , ALIN_DIR)

	// Quinta Linha de Dados - Uso do Banco, Carteira, Especie, Quantidade, Valor e Desconto/Abatimento
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Uso do Banco", oArial07)
	oPrint:Say(nLinha, nColTit2, "Carteira", oArial07)
	oPrint:Say(nLinha, nColTit3, "Espécie", oArial07)
	oPrint:Say(nLinha, nColTit4, "Quantidade", oArial07)
	oPrint:Say(nLinha, nColTit5, "Valor", oArial07)
	oPrint:Say(nLinha, nColTit6, "(-) Desconto/Abatimento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1+140, cUsoBanco, oArial08N)
	oPrint:Say(nLinha, nColCpo2+100, cCarteira, oArial08N)
	oPrint:Say(nLinha, nColCpo3+80, cEspecie, oArial08N)
	oPrint:Say(nLinha, nColCpo4+80, cQuantidade, oArial08N)
	oPrint:Say(nLinha, nColCpo5+140, cValor, oArial08N)
	If (nDescAbat > 0)
		oPrint:Say(nLinha, nColCpo6, AllTrim(Transform(nDescAbat, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf

	// Instrucoes de Cobranca
	nLinha += nIncLin2
	nSavLinha := nLinha
	oPrint:Say(nLinha, nColTit1, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do beneficiário)", oArial07)
	nLinha += (nIncLin1 + 10)

	aInstrucoes := oBol:getInstrucoes()

	For nI := 1 To Len(aInstrucoes)
		oPrint:Say(nLinha, nColCpo1, aInstrucoes[nI], oArial08N)
		nLinha += nIncLin2
	Next nI

	// Demais Valores do Titulo
	nLinha := nSavLinha
	oPrint:Say(nLinha, nColTit6, "(-) Outras Deduções", oArial07)
	nLinha += nIncLin2
	If (nOutrasDed > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nOutrasDed, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(+) Mora/Multa", oArial07)
	nLinha += nIncLin2
	If (nMoraMulta > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nMoraMulta, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(+) Outros Acréscimos", oArial07)
	nLinha += nIncLin2
	If (nOutrosAcre > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nOutrosAcre, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(=) Valor Cobrado", oArial07)
	nLinha += nIncLin2
	If (nVlrCobrado > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nVlrCobrado, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	nSavLinha := (nLinha - 5)
	oPrint:Say(nLinha, nColTit6, "Codigo de Baixa", oArial07)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo6, cCodBaixa, oArial08N, , , , ALIN_DIR)
	nLinha += nIncLin1

	// Dados do Pagador
	nLinha := nSavLinha
	oPrint:Say(nLinha, nColTit1, "Pagador", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cLin1Sacado, oArial08N)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo1, cLin2Sacado, oArial08N)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo1, cLin3Sacado, oArial08N)
	nLinha += nIncLin2
	If cBanco == "422"	//Atualização 2019.06.03. Eurai Rapelli - #23556 - Alteracao em texto fixo do BOLETO. Banco safra homologação
		oPrint:Say(nLinha, nColTit1, "Sacador / Avalista:", oArial07)
	Else
		oPrint:Say(nLinha, nColTit1, "Pagador / Avalista:", oArial07)
	Endif
	If (ZB1->(FieldPos("ZB1_PAGAVA") > 0) .and. !Empty(ZB1->ZB1_PAGAVA))
		oPrint:Say(nLinha-2, nColCpo1+220, &(ZB1->ZB1_PAGAVA), oArial08N)
	EndIf

	// Codigo de Barras
	If (nOpcao == 2)
//		oPrint:int25(nLinCodBar, nColCodBar, cCodBarras, nLargCodBar, nAltCodBar, .F., .F., oFontCodBar)		
//					 cTypeBar  nRow 		nCol  		cCode             lCheck   lHorz nWidth 	  nHeigth          cFont
		oPrint:FWMSBAR("INT25", nLinCodBar, nColCodBar, cCodBarras, oPrint, .F., , .T.,  nLargCodBar, nAltCodBar, .F., "Arial", NIL, .F., 2, 2,.F.)
		if (Len(cCodBarras) != 44)
			oPrint:Say(nLinCodBar + 250, nColCodBar + 10, "A string do código de barras deve possuir 44 posições. Valor obtido: "+cCodBarras, oArial08N)
		endIf
	EndIf

	// Textos Recibo do Sacado / Autenticacao Mecanica / Ficha de Compensacao
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 9) + ALTURA_SACADO + 15

	if (nOpcao == 1)
		nSavLinha := nLinha
		aTxtRecibo := oBol:getTxtRecibo()
		for nI := 1 to Len(aTxtRecibo)
			if (nI <= 5)
				oPrint:Say(nLinha, nColCpo1, aTxtRecibo[nI], oArial07)
				nLinha += nIncLin1
			endIf
		next nI
		nLinha := nSavLinha
	endIf

	cTxtAutent := "Autenticação Mecânica"
	If (nOpcao == 2)
		cTxtAutent += " / Ficha de Compensação"
	EndIf
	oPrint:Say(nLinha+8, nColTit6-65, cTxtAutent, oArial07)

	// Gravacao dos Dados do Boleto no Titulo
	SE1->(RecLock("SE1", .F.))
	SE1->E1_PORTADO := oBol:cBanco
	SE1->E1_AGEDEP	:= oBol:cAgencia
	SE1->E1_CONTA	:= oBol:cConta
	SE1->E1_ZZSUBCO := oBol:cSubConta
	SE1->E1_ZZDVNN	:= cDvNossoNum
	If !Empty(ZB1->ZB1_GRVNN)
		SE1->E1_NUMBCO := &(ZB1->ZB1_GRVNN)
	EndIf
	SE1->(MsUnlock())

	oBol:gravaBoleto()

	RestArea(aAreaSEE)
	RestArea(aAreaSE1)
	RestArea(aAreaSA1)
	RestArea(aAreaSA6)
	RestArea(aAreaZB1)
	RestArea(aAreaZB2)
	RestArea(aAreaZB3)
	RestArea(aArea)

Return .T.

/**
 * Verifica se todos os Titulos estao ok
 */
static function chkTitulos(oBol)

	local nI 		:= 0
	local cPrefixo	:= ""
	local cNumero	:= ""
	local cParcela	:= ""
	local cTipo		:= ""
	local aOk		:= {}
	local cFunMenu	:= Upper(AllTrim(FunName()))

	if (cFunMenu == "MANBOLETOS")
		return .T.
	endIf

	for nI := 1 to Len(oBol:aTitulos)

		cPrefixo	:= oBol:aTitulos[nI,1]
		cNumero 	:= oBol:aTitulos[nI,2]
		cParcela 	:= oBol:aTitulos[nI,3]
		cTipo	 	:= oBol:aTitulos[nI,4]

		if oBol:vldImpressao(cPrefixo, cNumero, cParcela, cTipo)
			aAdd(aOk, oBol:aTitulos[nI])
		EndIf

	next nI

	oBol:aTitulos := aClone(aOk)

return (Len(aOk) > 0)


/**
 * Rotina XMLNFSE - Recupera XML da NFS-e
 * Elizabete de Oliveira Brito (EOB) - Logithink - 22/09/2020
 */
Static Function XMLNFSE(cFile)
	Local cDirXML   := "\NOTA_SERVICO\"
	Local cNmBDTSS  := GETMV("GB_NMBDTSS",,'')
	Local cIPBDTSS  := GETMV("GB_IPBDTSS",,'')
	Local nPoBDTSS  := GETMV("GB_POBDTSS",,0)
	Local nConTSS   := 0
	Local cQuery    := "", cXml := ""
	Local cAlias    := "QTSS"
	Local cIdent    := ""

//Pega o IDENT da empresa
	cIdent := RetIdEnti()

	nConTSS:= TCLink(AllTrim(cNmBDTSS),AllTrim(cIPBDTSS),nPoBDTSS)
	If nConTSS > 0
		cQuery := "SELECT CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_TSS)) XML_TSS"
		cQuery += " FROM SPED051"
		cQuery += " WHERE"
		cQuery += " ID_ENT = '"+cIdent+"' AND STATUSCANC = '0' AND "
		cQuery += " NFSE_ID = '"+SF2->(F2_SERIE+F2_DOC)+"' "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
		If !(cAlias)->(Eof())
			cXml := (cAlias)->XML_TSS
			If !Empty(cXml)
				cFile:= cDirXml + "NFSe_" + Alltrim(SF2->F2_DOC) + '_' + AllTrim(SF2->F2_SERIE) + ".XML"
				If File(cFile)
					Ferase(cFile)
				EndIf
				MemoWrite(cFile,cXml)
			Else
				AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Erro na recuperação do XML (Tabela SPED051).')
			EndIf
		Else
			AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Nota de serviço não encontrada na tabela SPED051.')
		EndIf
		(cAlias)->(dbCloseArea())
	Else
		AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Problemas na conexão ao banco de dados do TSS. (Parâmetros: GB_NMBDTSS, GB_IPBDTSS e GB_POBDTSS)')
	EndIf
	TcUnLink(nConTSS)
Return


/**
 * Rotina criaPdfNFSe - Criação do PDF da NFS-e
 * Elizabete de Oliveira Brito (EOB) - Logithink - 22/09/2020
 */
static function criaPdfNFSe(cDirPdf, cFileXml)
	Local cError := "", cWarning := "", cFilePDF := ""
	Local oNFSe
	Local cNota := SF2->F2_DOC
	Local cSerie := SF2->F2_SERIE
	Local cFuncao := AllTrim(SuperGetMv("AM_IMPNFSE",.F.,""))

	oNFSe := XmlParserFile(cFileXML,"_",@cError,@cWarning)
	If !Empty(cError)
		AADD(aErros, Alltrim(cNota)+'-'+Alltrim(cSerie) + ' -> Erro no Parse do XML da NFSe: ' + Alltrim(cError))
	Else
		If !Empty(cFuncao) .AND. ExistBlock(cFuncao)
			cFuncao := "U_"+cFuncao+"(cDirPdf, @cFilePDF, oNFSe)"
			&cFuncao
		Else
			PrintNFSE(cDirPdf, @cFilePDF, oNFSe)
		EndIf
	EndIf


return cFilePDF


/**
 * Rotina PrintNFSE - Impressão da NFS-e
 * Elizabete de Oliveira Brito (EOB) - Logithink - 22/09/2020
 */
Static Function PrintNFSE(cDirPdf,cFilePDF,oNFSe)
	Local nColIni := 0, nColFim := 0
	Local nLinFim := 0
	Local nPula := 30
	Local nI := 0, nL := 0
	Local cData := "", cHora := ""
	Local cPrefNFSe := "Pref_" + ALLTRIM(cFilAnt) + ".JPG"
	Local cLogEmp := "LgEmp_"+ ALLTRIM(cFilAnt) + ".JPG"

	Private nLin     := 0
	Private oFont09b 	:= 	TFont():New("Arial Black",09,09,,.T.,,,,.T.,.F.)
	Private oFont10a 	:= 	TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
	Private oFont10b 	:= 	TFont():New("Arial Black",10,10,,.T.,,,,.T.,.F.)
	Private oFont12a 	:= 	TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
	Private oFont12b 	:= 	TFont():New("Arial Black",12,12,,.T.,,,,.T.,.F.)
	Private oFont14b 	:= 	TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
	Private oFont16b 	:= 	TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
	Private oFont20b 	:= 	TFont():New("Arial",20,20,,.T.,,,,.T.,.F.)

	If !File(cPrefNFSe) .or. !File(cLogEmp)
		If !File(cPrefNFSe)
			AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Não foi encontrado o brasão da prefeitura para impressão da NFSe. ' )
		Else
			AADD(aErros, Alltrim(SF2->F2_DOC)+'-'+Alltrim(SF2->F2_SERIE) + ' -> Não foi encontrado o logo da empresa para impressão da NFSe. ' )
		EndIf
		Return
	EndIf

	cFilePDF := 'NFSE_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"
	If File(cDirPDF + cFilePDF)
		Ferase(cDirPDF + cFilePDF)
	EndIf

	oPdf := LibPdfObj():newLibPdfObj(cFilePDF, cDirPdf)
	oPrint := oPdf:getFwMsPrinter()
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(40,40,40,40)

	cFilePDF := cDirPDF + 'NFSE_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"

	nColFim := oPrint:nHorzRes() - 100
	nLinFim := oPrint:nVertRes() - 268

	oPrint:StartPage()
	nLin := nPula*2

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*9), nColFim-50 )
	oPrint:Line(nLin, nColFim-600, nLin+(nPula*9), nColFim-600) //Vertical
	oPrint:Line(nLin+(nPula*3), nColFim-600, nLin+(nPula*3), nColFim-50) //Horizontal
	oPrint:Line(nLin+(nPula*6), nColFim-600, nLin+(nPula*6), nColFim-50) //Horizontal

	oPrint:SayBitmap(nLin+(nPula*2),nColIni+80,cPrefNFSe,220,190)
	oPrint:Say(nLin+(nPula*3),nColIni+0350,"PREFEITURA DO MUNICÍPIO DE " + AllTrim(oNFSe:_RPS:_PRESTADOR:_CIDADE:TEXT),oFont20b)
	oPrint:Say(nLin+(nPula*5),nColIni+0620,"SECRETARIA MUNICIPAL DA FAZENDA"	,oFont14b)
	oPrint:Say(nLin+(nPula*7),nColIni+0470,"NOTA FISCAL DE SERVIÇOS ELETRÔNICA - NFS-e"	,oFont16b)

	oPrint:Say(nLin+(nPula),nColFim-595,"Número da Nota"	,oFont10a)
	oPrint:Say(nLin+(nPula*2.5),nColFim-395,SF2->F2_NFELETR	,oFont12b)

	oPrint:Say(nLin+(nPula*4),nColFim-595,"Data e Hora de Emissão"	,oFont10a)
	cData := Dtoc(Stod(StrTran(SubStr(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_DTHREMISSAO:TEXT),1,10),"-","")))
	cHora := AllTrim(SubStr(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_DTHREMISSAO:TEXT),12))
	oPrint:Say(nLin+(nPula*5.5),nColFim-500,cData+" "+cHora	,oFont12b)

	oPrint:Say(nLin+(nPula*7),nColFim-595,"Código de Verificação"	,oFont10a)
	cCodigo_Ver := SF2->F2_CODNFE
	oPrint:Say(nLin+(nPula*8.5),nColFim-395,cCodigo_Ver	,oFont12b)
	nLin += (nPula*9)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*9), nColFim-50 )

	oPrint:Say(nLin+(nPula),850,"PRESTADOR DE SERVIÇOS", oFont14b)

	oPrint:SayBitmap(nLin+(nPula*2.5),nColIni+70,cLogEmp,210,190)

	oPrint:Say(nLin+(nPula*2.5),nColIni+350,"CPF/CNPJ:", oFont10a)
	cCnpj := AllTrim(oNFSe:_RPS:_PRESTADOR:_CPFCNPJ:TEXT)
	cCnpj := SubStr(cCnpj,1,2)+'.'+SubStr(cCnpj,3,3)+'.'+SubStr(cCnpj,6,3)+'/'+SubStr(cCnpj,9,4)+'-'+SubStr(cCnpj,13)
	oPrint:Say(nLin+(nPula*2.5),nColIni+500,cCnpj, oFont12b)
	oPrint:Say(nLin+(nPula*2.5),nColIni+1050,"Inscrição Municipal:", oFont10a)
	oPrint:Say(nLin+(nPula*2.5),nColIni+1300,AllTrim(oNFSe:_RPS:_PRESTADOR:_INSCMUN:TEXT), oFont12b)

	oPrint:Say(nLin+(nPula*4),nColIni+350,"Nome/Razão Social:", oFont10a)
	oPrint:Say(nLin+(nPula*4),nColIni+600,AllTrim(oNFSe:_RPS:_PRESTADOR:_RAZAO:TEXT), oFont12b)

	oPrint:Say(nLin+(nPula*5.5),nColIni+350,"Endereço:"	,oFont10a)
	cEndereco := AllTrim(oNFSe:_RPS:_PRESTADOR:_LOGRADOURO:TEXT)+', '
	cEndereco += IIF(AllTrim(oNFSe:_RPS:_PRESTADOR:_NUMEND:TEXT) <> 'SN','No ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_NUMEND:TEXT)
	If Type("oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT") <> 'U'
		cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT)),' - ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_COMPLEEND:TEXT)
	EndIf
	cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_PRESTADOR:_BAIRRO:TEXT)),' - BAIRRO ','')+AllTrim(oNFSe:_RPS:_PRESTADOR:_BAIRRO:TEXT)
	oPrint:Say(nLin+(nPula*5.5),nColIni+500,cEndereco	,oFont12b)
	cCEP := AllTrim(oNFSe:_RPS:_PRESTADOR:_CEP:TEXT)
	cCEP := SubStr(cCEP,1,5)+'-'+SubStr(cCEP,6)
	oPrint:Say(nLin+(nPula*6.5),nColIni+500,'CEP: '+cCEP	,oFont12b)

	oPrint:Say(nLin+(nPula*8.5),nColIni+350,"Município:"	,oFont10a)
	oPrint:Say(nLin+(nPula*8.5),nColIni+500,AllTrim(oNFSe:_RPS:_PRESTADOR:_CIDADE:TEXT)	,oFont12b)
	oPrint:Say(nLin+(nPula*8.5),nColIni+1100,"UF:"	,oFont10a)
	oPrint:Say(nLin+(nPula*8.5),nColIni+1150,AllTrim(oNFSe:_RPS:_PRESTADOR:_UF:TEXT)	,oFont12b)
	oPrint:Say(nLin+(nPula*8.5),nColIni+1550,"Telefone:"	,oFont10a)
	oPrint:Say(nLin+(nPula*8.5),nColIni+1690,"("+AllTrim(oNFSe:_RPS:_PRESTADOR:_DDD:TEXT)+") "+AllTrim(oNFSe:_RPS:_PRESTADOR:_TELEFONE:TEXT)	,oFont12b)

	nLin += (nPula*9)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*7), nColFim-50 )
	oPrint:Say(nLin+(nPula),860,"TOMADOR DE SERVIÇOS"	,oFont14b)
	oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Nome/Razão Social:"	,oFont10a)
	oPrint:Say(nLin+(nPula*2.5),nColIni+310,AllTrim(oNFSe:_RPS:_TOMADOR:_RAZAO:TEXT)	,oFont12b)

	oPrint:Say(nLin+(nPula*3.5),nColIni+60,"CPF/CNPJ:"	,oFont10a)
	cCnpj := AllTrim(oNFSe:_RPS:_TOMADOR:_CPFCNPJ:TEXT)
	cCnpj := SubStr(cCnpj,1,2)+'.'+SubStr(cCnpj,3,3)+'.'+SubStr(cCnpj,6,3)+'/'+SubStr(cCnpj,9,4)+'-'+SubStr(cCnpj,13)
	oPrint:Say(nLin+(nPula*3.5),nColIni+210,cCnpj	,oFont12b)
	oPrint:Say(nLin+(nPula*3.5),nColIni+760,"Inscrição Municipal:"	,oFont10a)
	oPrint:Say(nLin+(nPula*3.5),nColIni+1000,IIF(Empty(AllTrim(oNFSe:_RPS:_TOMADOR:_INSCMUN:TEXT)),StrZero(0,9),AllTrim(oNFSe:_RPS:_TOMADOR:_INSCMUN:TEXT))	,oFont12b)

	oPrint:Say(nLin+(nPula*4.5),nColIni+60,"Endereço:"	,oFont10a)
	cEndereco := AllTrim(oNFSe:_RPS:_TOMADOR:_LOGRADOURO:TEXT)+', '
	cEndereco += IIF(AllTrim(oNFSe:_RPS:_TOMADOR:_NUMEND:TEXT) <> 'SN','No ','')+AllTrim(oNFSe:_RPS:_TOMADOR:_NUMEND:TEXT)
	cEndereco += IIF(!Empty(AllTrim(oNFSe:_RPS:_TOMADOR:_BAIRRO:TEXT)),' - BAIRRO ','')+AllTrim(oNFSe:_RPS:_TOMADOR:_BAIRRO:TEXT)
	oPrint:Say(nLin+(nPula*4.5),nColIni+210,cEndereco	,oFont12b)
	cCEP := AllTrim(oNFSe:_RPS:_TOMADOR:_CEP:TEXT)
	cCEP := SubStr(cCEP,1,5)+'-'+SubStr(cCEP,6)
	oPrint:Say(nLin+(nPula*5.5),nColIni+210,'CEP: '+cCEP	,oFont12b)

	oPrint:Say(nLin+(nPula*6.5),nColIni+60,"Município:"	,oFont10a)
	oPrint:Say(nLin+(nPula*6.5),nColIni+210,AllTrim(oNFSe:_RPS:_TOMADOR:_CIDADE:TEXT)	,oFont12b)
	oPrint:Say(nLin+(nPula*6.5),nColIni+780,"UF:"	,oFont10a)
	oPrint:Say(nLin+(nPula*6.5),nColIni+830,AllTrim(oNFSe:_RPS:_TOMADOR:_UF:TEXT)	,oFont12b)
	oPrint:Say(nLin+(nPula*6.5),nColIni+950,"E-mail:"	,oFont10a)
	cEmail_Cli := AllTrim(oNFSe:_RPS:_TOMADOR:_EMAIL:TEXT)
	oPrint:Say(nLin+(nPula*6.5),nColIni+1050,cEmail_Cli	,oFont12b)
	oPrint:Say(nLin+(nPula*6.5),nColIni+1800,"Telefone:"	,oFont10a)
	oPrint:Say(nLin+(nPula*6.5),nColIni+1920,"("+AllTrim(oNFSe:_RPS:_TOMADOR:_DDD:TEXT)+") "+AllTrim(oNFSe:_RPS:_TOMADOR:_TELEFONE:TEXT)	,oFont12b)

	nLin += (nPula*7)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*9), nColFim-50 )
	oPrint:Say(nLin+(nPula),830,"DISCRIMINAÇÃO DOS SERVIÇOS"	,oFont14b)

	oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Descrição:"	,oFont10b)
	cDescServ := AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT)
	nLinhas := MlCount(AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT),120)
	For nI := 1 To nLinhas
		oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+230,MemoLine(AllTrim(oNFSe:_RPS:_INFCOMPL:_DESCRICAO:TEXT),120,nI)	,oFont12a)
	Next nI

	nLin += (nPula*9)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*27), nColFim-50 )
//oPrint:Line(nLin, nColIni+220, nLin+(nPula*27), nColIni+220) //Vertical
	oPrint:Line(nLin, nColIni+1490, nLin+(nPula*27), nColIni+1490) //Vertical
	oPrint:Line(nLin, nColIni+1670, nLin+(nPula*27), nColIni+1670) //Vertical
	oPrint:Line(nLin, nColIni+1940, nLin+(nPula*27), nColIni+1940) //Vertical
//oPrint:Say(nLin+(nPula),60,"Tributável"	,oFont09b)
	oPrint:Say(nLin+(nPula),60,"Item"	,oFont09b)
	oPrint:Say(nLin+(nPula),1500,"Qtde"	,oFont09b)
	oPrint:Say(nLin+(nPula),1680,"Unitário R$"	,oFont09b)
	oPrint:Say(nLin+(nPula),1950,"Total R$"	,oFont09b)

	nISSDed := 0
	nISSBC  := 0
	cCnae   := ""
	IF VALTYPE(oNFSe:_RPS:_SERVICOS:_SERVICO) == "A"
		aServico := aClone(oNFSe:_RPS:_SERVICOS:_SERVICO)
		FOR nL := 1 TO LEN(aServico)
			nISSDed += VAL(aServico[nL]:_VALDEDU:TEXT)
			nISSBC  += VAL(aServico[nL]:_BASECALC:TEXT)
			nLinhas := MlCount(AllTrim(aServico[nL]:_DISCR:TEXT),100)
			For nI := 1 To nLinhas
				If nI == 1
					oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,aServico[nL]:_CODIGO:TEXT + " - " + MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),100,nI)	,oFont09b)
					oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1500,Transform(Val(AllTrim(aServico[nL]:_QUANT:TEXT)),"@E 9,999.99")	,oFont09b)
					oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1680,Transform(Val(AllTrim(aServico[nL]:_VALUNIT:TEXT)),"@E 9,999,999.99")	,oFont09b)
					oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1950,Transform(Val(AllTrim(aServico[nL]:_VALTOTAL:TEXT)),"@E 999,999,999.99")	,oFont09b)
					cCnae := aServico[nL]:_CNAE:TEXT
				Else
					oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,MemoLine(AllTrim(aServico[nL]:_DISCR:TEXT),100,nI)	,oFont09b)
				EndIf
			Next nI
			nLin += nPula
		Next
		nLin += nPula*(27-Len(aServico))
	Else
		nISSDed += VAL(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALDEDU:TEXT)
		nISSBC  += VAL(oNFSe:_RPS:_SERVICOS:_SERVICO:_BASECALC:TEXT)
		cCnae := oNFSe:_RPS:_SERVICOS:_SERVICO:_CNAE:TEXT
		nLinhas := MlCount(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT),100)
		For nI := 1 To nLinhas
			If nI == 1
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,oNFSe:_RPS:_SERVICOS:_SERVICO:_CODIGO:TEXT + " - " + MemoLine(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT),100,nI)	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1500,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_QUANT:TEXT)),"@E 9,999.99")	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1680,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALUNIT:TEXT)),"@E 9,999,999.99")	,oFont09b)
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+1950,Transform(Val(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_VALTOTAL:TEXT)),"@E 999,999,999.99")	,oFont09b)
			Else
				oPrint:Say(nLin+(nPula*(1.5+nI)),nColIni+60,MemoLine(AllTrim(oNFSe:_RPS:_SERVICOS:_SERVICO:_DISCR:TEXT),100,nI)	,oFont09b)
			EndIf
		Next nI
		nLin += (nPula*27)






	EndIf

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*3), nColFim-50 )
	oPrint:Line(nLin, nColIni+490, nLin+(nPula*3), nColIni+490) //Vertical
	oPrint:Line(nLin, nColIni+930, nLin+(nPula*3), nColIni+930) //Vertical
	oPrint:Line(nLin, nColIni+1370, nLin+(nPula*3), nColIni+1370) //Vertical
	oPrint:Line(nLin, nColIni+1810, nLin+(nPula*3), nColIni+1810) //Vertical

	oPrint:Say(nLin+(nPula),150,"PIS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQPIS:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
	oPrint:Say(nLin+(nPula),560,"COFINS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQCOF:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
	oPrint:Say(nLin+(nPula),1000,"INSS ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQINSS:TEXT)),"@E 99.9999")+"%)"	,oFont12a)
	oPrint:Say(nLin+(nPula),1470,"IR ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQIR:TEXT)),"@E 9.9999")+"%)"	,oFont12a)
	oPrint:Say(nLin+(nPula),1870,"CSLL ("+Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQCSLL:TEXT)),"@E 9.9999")+"%)"	,oFont12a)

	oPrint:Say(nLin+(nPula*2.5),150,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_PIS:TEXT)),"@E 999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),560,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_COFINS:TEXT)),"@E 999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),1000,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_INSS:TEXT)),"@E 999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),1470,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_IR:TEXT)),"@E 999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),1870,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_CSLL:TEXT)),"@E 999,999.99"))	,oFont12b)

	nLin += (nPula*3)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*2), nColFim-50 )
	oPrint:Say(nLin+(nPula*1.5),nColIni+710,"VALOR TOTAL DO SERVIÇO = R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_VALTOTDOC:TEXT)),"@E 999,999,999.99"))	,oFont14b)

	nLin += (nPula*2)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*3), nColFim-50 )
	oPrint:Line(nLin, nColIni+600, nLin+(nPula*3), nColIni+600) //Vertical
	oPrint:Line(nLin, nColIni+1150, nLin+(nPula*3), nColIni+1150) //Vertical
	oPrint:Line(nLin, nColIni+1700, nLin+(nPula*3), nColIni+1700) //Vertical

	oPrint:Say(nLin+(nPula),nColIni+60,"Dedução do ISSQN:"	,oFont12a)
	oPrint:Say(nLin+(nPula),nColIni+610,"Base de Cálculo do ISSQN:"	,oFont12a)
	oPrint:Say(nLin+(nPula),nColIni+1160,"Alíquota do ISSQN:"	,oFont12a)
	oPrint:Say(nLin+(nPula),nColIni+1710,"ISSQN Devido:"	,oFont12a)

	oPrint:Say(nLin+(nPula*2.5),100,"R$ "+AllTrim(Transform(nISSDed,"@E 999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),650,"R$ "+AllTrim(Transform(nISSBC,"@E 999,999,999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),1220,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ALIQISS:TEXT)),"@E 999.99"))	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),1760,"R$ "+AllTrim(Transform(Val(AllTrim(oNFSe:_RPS:_VALORES:_ISSRET:TEXT)),"@E 999,999.99"))	,oFont12b)

	nLin += (nPula*3)

	oPrint:Box( nLin, nColIni+50, nLin+(nPula*8), nColFim-50 )
	oPrint:Say(nLin+(nPula),950,"OUTRAS INFORMAÇÕES"	,oFont12b)
	oPrint:Say(nLin+(nPula*2.5),nColIni+60,"Mês de Competência da Nota Fiscal: "+SubStr(cData,4)	,oFont12a)
	oPrint:Say(nLin+(nPula*2.5),nColIni+1160,"Local da Prestação do Serviço: "+AllTrim(oNFSe:_RPS:_PRESTACAO:_MUNICIPIO:TEXT)	,oFont12a)
	oPrint:Say(nLin+(nPula*3.5),nColIni+60,"Recolhimento: "+IIF(AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_TIPORECOLHE:TEXT) == '1','ISS A RECOLHER PELO PRESTADOR','ISS A RECOLHER PELO TOMADOR')	,oFont12a)
//oPrint:Say(nLin+(nPula*3.5),nColIni+1160,"Tributação: TRIBUTÁVEL"	,oFont12a)
	oPrint:Say(nLin+(nPula*4.5),nColIni+60,"RPS "+AllTrim(oNFSe:_RPS:_IDENTIFICACAO:_NUMERORPS:TEXT)+" SÉRIE "+AllTrim(oNFSe:_RPS:_PRESTACAO:_SERIEPREST:TEXT)+", convertido em NFSe EM "+cData	,oFont12a)
	oPrint:Say(nLin+(nPula*5.5),nColIni+60,"CNAE: "+AllTrim(cCnae),oFont12a)
	oPrint:Say(nLin+(nPula*5.5),nColIni+1160,"Descrição da Atividade: "	,oFont12a)
	nAnoISS := Year(Ctod(cData))
	nMesISS := Month(Ctod(cData))+1
	If nMesISS > 12
		nMesISS := 1
		nAnoISS += 1
	EndIf
	cDT_Venc_ISS := "10/"+StrZero(nMesISS,2)+'/'+AllTrim(Str(nAnoISS))
	oPrint:Say(nLin+(nPula*6.5),nColIni+60,"Data de vencimento do ISSQN referente à esta NFSe: "+cDT_Venc_ISS	,oFont12a)

	oPrint:EndPage()

	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf

Return


 /**
 * Rotina ERRNFSE - Apresenta tela com os erros encontrados na geração das NFS-e
 * Elizabete de Oliveira Brito (EOB) - Logithink - 23/09/2020
 */
USER FUNCTION ERRNFSE()
	Local oDlgErr, oBrwErr
	Local aColsErr := { } //{"Mensagem de Erro", } }

	AADD(aColsErr, FWBrwColumn():New())
	aColsErr[1]:SetData({||oBrwErr:oData:aArray[oBrwErr:At()]})
	aColsErr[1]:SetTitle("Erro")
	aColsErr[1]:SetType("C")
	aColsErr[1]:SetSize(80)
	aColsErr[1]:SetDecimal(0)

	DEFINE MSDIALOG oDlgErr TITLE "Erros - Geração NFS-e"  FROM oMainWnd:nTop+150,oMainWnd:nLeft+200 TO oMainWnd:nBottom-150,oMainWnd:nRight-200 OF oMainWnd PIXEL
	oBrwErr:= FWBrowse():New()
	oBrwErr:SetOwner(oDlgErr)
	oBrwErr:SetDataArray(.T.)
	oBrwErr:SetArray(aErros)
	oBrwErr:SetColumns(aColsErr)
	oBrwErr:DisableFilter()
	oBrwErr:DisableConfig()
	oBrwErr:DisableReport()
	oBrwErr:DisableSeek()

	// Ativação do Browse
	oBrwErr:Activate()

	ACTIVATE MSDIALOG oDlgErr CENTERED
Return


/**
 * Rotina PrintGPS - Impressão da Guia de INSS
 * Elizabete de Oliveira Brito (EOB) - Logithink - 30/09/2020
 */
Static Function PrintGPS(cDirPdf)
	Local cBmp 		 := ""
	Local cStartPath := GetSrvProfString("StartPath","")
	Local nX         := 120
	Local nY         := 0
	Local oFont10    := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
	Local oFont10n   := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
	Local oFont12    := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
	Local oFont12n   := TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
	Local oFont15    := TFont():New("Arial",15,15,,.F.,,,,.T.,.F.)
	Local cCgc       := PadR(Transform(SM0->M0_CGC,"@R ##.###.###/####-##"),18)
	Local cRazao     := PadR(SM0->M0_NOMECOM,40)
	Local cEndereco  := PadR(SM0->M0_ENDCOB,30)
	Local cBairro    := PadR(SM0->M0_BAIRCOB,20)
	Local cCep       := PadR(SM0->M0_CEPCOB,2)
	Local cMunicipio := PadR(SM0->M0_CIDCOB,20)
	Local cUf        := PadR(SM0->M0_ESTCOB,2)
	//Local cFone		 := PadR(ALLTRIM(SM0->M0_TEL),14)

	cFilePDF := 'GPS_'+AllTrim(SE1->E1_NUM)+"_"+AllTrim(SE1->E1_PREFIXO)+".pdf"

	If SF2->(dbSeek(xFilial("SF2") + SE1->E1_NUM + SE1->E1_PREFIXO)) .AND. !EMPTY(SF2->F2_NFELETR)
		cFilePDF := 'GPS_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"
	EndIf

	If File(cDirPDF + cFilePDF)
		Ferase(cDirPDF + cFilePDF)
	EndIf

	oPdf := LibPdfObj():newLibPdfObj(cFilePDF, cDirPdf)
	oPrint := oPdf:getFwMsPrinter()
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetMargin(10,40,40,40)

	cFilePDF := cDirPDF + cFilePDF

	cBmp := cStartPath + "GPS.BMP" //Logo da Receita Federal
	oPrint:StartPage()

/*
cCodBarSDv := "858" + StrZero((aGps[GPS_VALOR]+mv_par06)*100,11)+"0270"+MV_PAR05+StrTran(StrTran(StrTran(cCgc,".",""),"/",""),"-","")+Right(mv_par04,4)+Left(mv_par04,2) + "7"
cCodBarCDv := Left(cCodBarSDv, 3) + Modulo11( cCodBarSDv,2,9 ) + SubStr(cCodBarSDv,4)

cCampo1 := Left(cCodBarCDv,11)
cCampo1 := cCampo1 + "-" +  Modulo11(cCampo1,2,9)

cCampo2 := SubStr(cCodBarCdv,12,11)
cCampo2 := cCampo2 + "-" +  Modulo11(cCampo2,2,9)

cCampo3 := SubStr(cCodBarCdv,23,11)
cCampo3 := cCampo3 + "-" + Modulo11(cCampo3,2,9)

cCampo4 := SubStr(cCodBarCdv,34,11)
cCampo4 := cCampo4 + "-" +  Modulo11(cCampo4,2,9)
*/
	For nY := 1 To 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Box grafico                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Box(nX,0030,nX+1100,2350)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao do logotipo do Ministerio da Fazenda                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cBmp)
			oPrint:SayBitmap(nX+10,040,cBmp,300,180)
		EndIf
		oPrint:Say(nX+050,340,"MINISTÉRIO DA PREVIDÊNCIA E ASSISTÊNCIA SOCIAL - MPAS",oFont12)
		oPrint:Say(nX+120,390,"INSTITUTO NACIONAL DO SEGURO SOCIAL - INSS",oFont12)
		oPrint:Say(nX+200,410,"GUIA DA PREVIDÊNCIA SOCIAL - GPS",oFont15)

		oPrint:Line(nX,1300,nX+1100,1300)
		oPrint:Line(nX,1800,nX+810,1800)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 01                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+270,030,nX+270,1300)
		oPrint:Say(nX+320,040,"1 - ",oFont12)
		oPrint:Say(nX+300,110,"NOME OU RAZÃO SOCIAL / ENDEREÇO / TELEFONE",oFont12)
		oPrint:Say(nX+345,110,cRazao + "/",oFont12n)
		oPrint:Say(nX+380,110,cEndereco + " - " + cBairro,oFont12n)
		oPrint:Say(nX+415,110,cCep + " - " + Alltrim(cMunicipio) + " - " + cUf,oFont12n)
		oPrint:Say(nX+465,110,ALLTRIM(SA1->A1_NOME) + " - Nota: " + SE1->E1_NUM,oFont12)

		oPrint:Say(nX+535,040,"2 - VENCIMENTO",oFont12)
		oPrint:Say(nX+565,040,"(Uso exclusivo do INSS)",oFont10)

		//Calculo do Vencto do INSS
		dVencto := F050VIMP("INSS",SE1->E1_EMISSAO,SE1->E1_EMISSAO,SE1->E1_EMISSAO)

		oPrint:Say(nX+565,900,Transform(dVencto,""),oFont12)
		oPrint:Line(nX+490,450,nX+630,450)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 03                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+490,030,nX+490,1300)
		oPrint:Line(nX+630,030,nX+630,1300)
		oPrint:Say(nX+050,1315,"3 - CÓDIGO DE PAGAMENTO",oFont12)
		oPrint:Say(nX+050,2200,"2631",oFont12n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 04                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+090,1300,nX+90,2350)
		oPrint:Say(nX+150,1315,"4 - COMPETÊNCIA",oFont12)
		oPrint:Say(nX+150,2150,STRZERO(MONTH(SE1->E1_EMISSAO),2)+'/'+ALLTRIM(STR(YEAR(SE1->E1_EMISSAO))),oFont12n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 05                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+180,1300,nX+180,2350)
		oPrint:Say(nX+230,1315,"5 - IDENTIFICADOR",oFont12)
		oPrint:Say(nX+230,2010,cCgc,oFont12n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 06                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+270,1300,nX+270,2350)
		oPrint:Say(nX+320,1315,"6 - VALOR DO INSS",oFont12)
		oPrint:Say(nX+320,2080,Transform(SE1->E1_INSS,"@E 9,999,999,999.99"),oFont12n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 07                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+360,1300,nX+360,2350)
		oPrint:Say(nX+410,1315,"7 -",oFont12)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 08                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+450,1300,nX+450,2350)
		oPrint:Say(nX+500,1315,"8 - ",oFont12)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 09                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+ 540,1300,nX+540,2350)
		oPrint:Say(nX+582,1315,"9 - VALOR DE OUTRAS",oFont12)
		oPrint:Say(nX+612,1360,"ENTIDADES",oFont12)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 10                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+630,1300,nX+630,2350)
		oPrint:Say(nX+670,1315,"10 - ATM/MULTA E JUROSmk",oFont12)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 11                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+720,1300,nX+720,2350)
		oPrint:Say(nX+760,1315,"11 - VALOR TOTAL",oFont12)
		oPrint:Say(nX+760,2080,Transform(SE1->E1_INSS,"@E 9,999,999,999.99"),oFont12n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 12                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+810,030,nX+810,2350)
		oPrint:Say(nX+860,1315,"12",oFont10)
		oPrint:Say(nX+860,1375,"AUTENTICAÇÃO BANCÁRIA (SOMENTE NAS 1 E 2 VIAS)",oFont10n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro de aviso                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Say(nX+0670,040,"ATENÇÃO: É vedada a utilização de GPS  para recolhimento de receita de valor inferior ao",oFont10)
		oPrint:Say(nX+0705,040,"estipulado em  Resolução  publicada  pelo INSS.  A receita  que resultar valor  inferior,",oFont10)
		oPrint:Say(nX+0740,040,"deverá ser adicionada a contribuição ou importância correspondente nos meses subsequentes,",oFont10)
		oPrint:Say(nX+0775,040,"até que o total seja igual ou superior ao valor mínimo fixado.",oFont10)

		oPrint:Say(nX+1030,040,"GPS Manual - Imposto INSS",oFont10n)
		oPrint:Say(nX+1065,040,"Emitido por :" + ALLTRIM(cRazao) + Space(05) + cCgc ,oFont10n)

//	oPrint:Say(nX+1110,290,cCampo1 + " " + cCampo2 + " " + cCampo3 + " " + cCampo4,oFont10n)
//	MSBAR("INT25",If(nY==1,10.7,23.8),1,AllTrim(StrTran(SubStr(cCampo1,1,len(cCampo1)-1)+SubStr(cCampo2,1,len(cCampo2)-1)+SubStr(cCampo3,1,len(cCampo3)-1)+SubStr(cCampo4,1,len(cCampo4)-1),"-","")),oPrint,.F.,Nil,Nil,0.025,1.5,Nil,Nil,"A",.F.)

		If nY == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Definicao do picote                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(nX+1410,000,Replicate("__  ",05),oFont15)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Segunda via do Darf                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nX := 1580
		EndIf
	Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a pagina                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:EndPage()

	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf
Return cFilePDF

/**
 * Rotina AchouAbat - Filtra título de abatimento, conforme parâmetros
 * Elizabete de Oliveira Brito (EOB) - Logithink - 06/10/2020
 */
STATIC FUNCTION AchouAbat(cImp, cPrefixo, cTitulo)
	Local cQryAbat := "", cTipTit := ""
	Local cAlias := 'QABAT'
	Local lAbat := .F.

	IF cImp == 'INSS'
		cTipTit := "IN-"
	ELSEIF cImp == 'IR'
		cTipTit := "IR-"
	ELSEIF cImp == 'PIS'
		cTipTit := "PI-"
	ELSEIF cImp == 'COFINS'
		cTipTit := "CF-"
	ELSEIF cImp == 'CSLL'
		cTipTit := "CS-"
	ENDIF
	cQryAbat := "SELECT * FROM " + RetSqlName("SE1")
	cQryAbat += " WHERE E1_FILIAL = '" + xfilial("SE1") + "' AND"
	cQryAbat += " E1_PREFIXO = '" + cPrefixo + "' AND E1_NUM = '" + cTitulo + "' AND"
	cQryAbat += " E1_TIPO = '" + cTipTit + "' AND D_E_L_E_T_ = ' '"

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryAbat), cAlias, .F., .T.)
	If !(cAlias)->(Eof())
		lAbat := .T.
	EndIf
	(cAlias)->(dbCloseArea())
RETURN lAbat

/**
 * Rotina PrintDarf - Impressão da Darf de impostos
 * Elizabete de Oliveira Brito (EOB) - Logithink - 06/10/2020
 */
Static Function PrintDarf(cDirPdf, cImp)
	Local nVlminIR 	 := SuperGetMv("MV_VLRETIR", .T., 10)
	Local cBmp 		 := "Receita.BMP"
	Local cStartPath := GetSrvProfString("StartPath","")
	Local nX         := 070
	Local nY         := 0
	Local oFont07    := TFont():New("Arial",07,10,,.F.,,,,.T.,.F.)
	Local oFont10    := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
	Local oFont11    := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
	Local oFont14n   := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
	Local oFont15    := TFont():New("Arial",15,15,,.F.,,,,.T.,.F.)
	Local oFont18n   := TFont():New("Arial",18,18,,.T.,,,,.T.,.F.)
	Local oPrint
	Local cFilePDF   := ""

	Set(_SET_DATEFORMAT,"dd/mm/yyyy")

	bBlocoIf := {|| .T.}
	IF cImp == 'IR'
		bBlocoIf := {|| SE1->E1_IRRF > nVlminIR}
		bCpoVal := {|| SE1->E1_IRRF}
	ELSEIF cImp == 'PCC'
		bBlocoIf := {|| (SE1->(E1_PIS + E1_COFINS + E1_CSLL)) > nVlminIR}
		bCpoVal := {|| (SE1->(E1_PIS + E1_COFINS + E1_CSLL))}
	ENDIF

	IF !Eval(bBlocoIf)
		RETURN cFilePDF
	ENDIF

	cFilePDF := 'DARF_'+ cImp + "_" + AllTrim(SE1->E1_NUM)+"_"+AllTrim(SE1->E1_PREFIXO)+".pdf"
	If SF2->(dbSeek(xFilial("SF2") + SE1->E1_NUM + SE1->E1_PREFIXO)) .AND. !EMPTY(SF2->F2_NFELETR)
		cFilePDF := 'DARF_'+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"
	EndIf
	If File(cDirPDF + cFilePDF)
		Ferase(cDirPDF + cFilePDF)
	EndIf

	oPdf := LibPdfObj():newLibPdfObj(cFilePDF, cDirPdf)
	oPrint := oPdf:getFwMsPrinter()
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetMargin(10,40,40,40)

	cFilePDF := cDirPDF + cFilePDF

	cBmp := cStartPath + "Receita.BMP" //Logo da Receita Federal

	oPrint:StartPage()

	For nY := 1 To 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Box grafico                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Box(nX,0030,nX+1100,2350)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao do logotipo do Ministerio da Fazenda                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cBmp)
			oPrint:SayBitmap(nX+10,040,cBmp,250,200)
		EndIf
		oPrint:Say(nX+050,320,"MINISTÉRIO DA FAZENDA",oFont15)
		oPrint:Say(nX+100,320,"SECRETARIA DA RECEITA FEDERAL")
		oPrint:Say(nX+170,320,"Documento de Arrecadação de Receitas Federais",oFont10)
		oPrint:Say(nX+250,320,"DARF",oFont18n)
		oPrint:Line(nX,1300,nX+1100,1300)
		oPrint:Line(nX,1800,nX+810,1800)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 01                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+270,030,nX+270,1300)
		oPrint:Say(nX+300,040,"01 - NOME / TELEFONE",oFont10)
		oPrint:Say(nX+380,110,ALLTRIM(SA1->A1_NOME) + " - Nota : " + AllTrim(SE1->E1_NUM), oFont10)
//	oPrint:Say(nX+380,110,aInfo[nW][1][2],oFont10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 02                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+450,030,nX+450,1300)
		oPrint:Say(nX+580,110,"Imposto: " + IIF(cImp='IR', "IRRF", "PIS/COFINS/CSLL"),oFont14n)

		oPrint:Line(nX+630,030,nX+630,1300)
		oPrint:Say(nX+040,1305,"02 - PERíODO DE APURACAO",oFont10)
		oPrint:Say(nX+040,2150,Dtoc(SE1->E1_EMISSAO),oFont14n)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 03                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+090,1300,nX+90,2350)
		oPrint:Say(nX+120,1305,"03 - NÚMERO DO CPF OU CNPJ",oFont10)
		oPrint:Say(nX+120,2010,PadR(Transform(SA1->A1_CGC,"@R ##.###.###/####-##"),18),oFont14n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 04                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+180,1300,nX+180,2350)
		oPrint:Say(nX+220,1305,"04 - CODIGO DA RECEITA",oFont10)
		oPrint:Say(nX+220,2230,IIF(cImp == 'IR', '1708', '5952'),oFont14n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 05                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+270,1300,nX+270,2350)
		oPrint:Say(nX+300,1305,"05 - NÚMERO DE REFERÊNCIA",oFont10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 06                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+360,1300,nX+360,2350)
		oPrint:Say(nX+400,1305,"06 - DATA DE VENCIMENTO",oFont10)

		IF cImp == 'IR'
			//Calculo do Vencto do IR
			dVencto := F050VIMP("IRRF",SE1->E1_EMISSAO,SE1->E1_EMISSAO,SE1->E1_EMISSAO, '1708')
		ELSEIF cImp == 'PCC'
			//Calculo do Vencto do PCC
			dVencto := F050VIMP("PCC",SE1->E1_EMISSAO,SE1->E1_EMISSAO,SE1->E1_EMISSAO, '5952')
		ENDIF

		oPrint:Say(nX+400,2150,Dtoc(dVencto),oFont14n)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 07                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+450,1300,nX+450,2350)
		oPrint:Say(nX+490,1305,"07 - VALOR DO PRINCIPAL",oFont10)
		oPrint:Say(nX+490,2120,Transform(EVAL(bCpoVal),"@E 9,999,999,999.99"),oFont14n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 08                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+ 540,1300,nX+540,2350)
		oPrint:Say(nX+580,1305,"08 - VALOR DA MULTA",oFont10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 09                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+630,1300,nX+630,2350)
		oPrint:Say(nX+660,1305,"09 - VALOR DOS JUROS E / OU",oFont10)
		oPrint:Say(nX+690,1370,"ENCARGOS DL 1025/69",oFont10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 10                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+720,1300,nX+720,2350)
		oPrint:Say(nX+760,1305,"10 - VALOR TOTAL",oFont10)
		oPrint:Say(nX+760,2120,Transform(EVAL(bCpoVal),"@E 9,999,999,999.99"),oFont14n)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro 11                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line(nX+810,1300,nX+810,2350)
		oPrint:Say(nX+830,1305,"11 - AUTENTICAÇÃO BANCÁRIA (SOMENTE NAS 1 E 2 VIAS)",oFont10)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Quadro de aviso                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Say(nX+0680,600,"ATENÇÃO",oFont10)
		oPrint:Say(nX+0740,040,"É vedado o recolhimento de  tributos e contribuições  administrados pela Secretaria da",oFont07)
		oPrint:Say(nX+0780,040,"Receita Federal cujo valor seja  inferior a R$ 10,00. Ocorrendo tal situação, adicione",oFont07)
		oPrint:Say(nX+0820,040,"esse valor ao tributo/contribuição de mesmo código de períodos subsequentes, até que o",oFont07)
		oPrint:Say(nX+0860,040,"total seja igual ou superior a R$10,00.",oFont07)
		oPrint:Say(nX+0920,040,"Valores expressos em reais",oFont07)

		oPrint:Say(nX+0980,040,"Darf válido para pagamento até: ",oFont07)
		oPrint:Say(nX+0980,700,Dtoc(dVencto),oFont14n)

		oPrint:Say(nX+1030,040,"DARF Manual",oFont07)
		oPrint:Say(nX+1070,040,"Emitido por:",oFont07)
		oPrint:Say(nX+1070,200,SM0->M0_NOMECOM,oFont14n)
		oPrint:Say(nX+1070,800,PadR(Transform(SM0->M0_CGC,"@R ##.###.###/####-##"),18),oFont14n)

		If nY == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Definicao do picote                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say(nX+1250,000,Replicate("__  ",38),oFont11)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Segunda via do Darf                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nX := 1480
		EndIf
	Next nY
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a pagina                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:EndPage()
	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf
Return cFilePDF


//-------------------------------------------------------------------
/*/{Protheus.doc} VALIDA_CONTRATO

Função que irá pesquisar se cliente possui contrato e buscar na
última revisão qual a forma de pagamento.
Se possuir contrato e forma de pagamento for diferente de BOL,
retorna .F. para não gerar boleto.

@author	Joaquim Novaes Junior
@since	09/02/2021
@version P12

/*/
//-------------------------------------------------------------------

Static Function VALIDA_CONTRATO(cPrefixo, cNumero, cParcela, cTipo)

	Local lRet := .T.
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local aArea := GetArea()
	Local aAreaSE1 := SE1->(GetArea())

	SE1->(dbSetOrder(1))
	SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))

	cQuery := "SELECT LEFT(CN9_ZZFPAG,3) AS FORMPG "+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("CN9")+" CN9"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " CN9_FILIAL = '"+xFilial("CN9")+"' AND"+Chr(13)+Chr(10)
	cQuery += " CN9_CLIENT = '"+SE1->E1_CLIENTE+"' AND"+Chr(13)+Chr(10)
	cQuery += " CN9_LOJACL = '"+SE1->E1_LOJA+"' AND"+Chr(13)+Chr(10)
	cQuery += " CN9_SITUAC = '05' AND"+Chr(13)+Chr(10)
	cQuery += " CN9.D_E_L_E_T_ = '' "+Chr(13)+Chr(10)
	cQuery += "UNION ALL "
	cQuery += " SELECT LEFT(C5_ZZFPAG,3) AS FORMPG "+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("SC5")+" SC5"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND"+Chr(13)+Chr(10)
	cQuery += " C5_NOTA = '"+SE1->E1_NUM+"' AND"+Chr(13)+Chr(10)
	cQuery += " C5_SERIE = '"+SE1->E1_PREFIXO+"' AND"+Chr(13)+Chr(10)
	cQuery += " SC5.D_E_L_E_T_ = '' AND "+Chr(13)+Chr(10)
	cQuery += " ( NOT EXISTS ( SELECT NULL FROM " + RetSqlName("CN9") + " CTR "+Chr(13)+Chr(10)
	cQuery += "   WHERE CTR.CN9_FILIAL = '" + SE1->E1_FILIAL + "' AND CTR.CN9_CLIENT = '" + SE1->E1_CLIENTE + "' AND"+Chr(13)+Chr(10)
	cQuery += "   CTR.CN9_LOJACL = '" + SE1->E1_LOJA + "' AND CTR.CN9_SITUAC = '05' AND CTR.D_E_L_E_T_=' ') ) "
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cAlias , .F., .T.)
	If !(cAlias)->(Eof()) .AND. AllTrim((cAlias)->FORMPG) <> 'BOL'
		lRet := .F.
	EndIf
	(cAlias)->(dbCloseArea())

	RestArea(aArea)
	RestArea(aAreaSE1)

Return(lRet)

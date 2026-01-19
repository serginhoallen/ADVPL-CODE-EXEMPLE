#include 'totvs.ch'
#include 'restful.ch'
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FILEIO.CH"

#DEFINE PADRAO_SISGR                "S"
#DEFINE PADRAO_VISION               "V"
#DEFINE PADRAO_AMBITO               "A"
#DEFINE NOTA_ATIVA                  "A"
#DEFINE NOTA_CANCELADA              "C"


/*/{Protheus.doc} AMINFSISGR
Função para integrar dados da nota fiscal com o SISGR.

@author		Joaquim Novaes Junior
@since		04/05/2021

@obs    	Atualização 2022.03.07. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS
@obs    	Atualização 2022.03.14. Eurai Rapelli - #79343 - wTMH Ambipar: ERRO RETORNO CANCELAMENTO NFSe (No 20220304794024) 05:20:00	
@obs    	Atualização 2023.01.05. Eurai Rapelli - #92644 - AJUSTE INTEGRACAO - PROTHEUS x VISION (No 202301041005366
@obs     	Atualização 2023.08.18. Eurai Rapelli - #105078 - wTMH Ambipar: RETORNO DA INTEGRAC?A?O PROTHEUS/ VISION (No 202308111197221
@obs     	Atualização 2023.10.24. Eurai Rapelli - #107854 - wTMH Ambipar: Problemas envio de notas para Vision e Sisgr (No 202310241270637
@obs     	Atualização 2023.12.27. Eurai Rapelli - #110327 - wTMH Ambipar: NFSe sem retorno para o Vision (No 202312271340225
@obs     	Atualização 2024.01.25. Eurai Rapelli - #111473 - wTMH Ambipar: NFSe CANCELADA NAO RETORNA PRO VISION CONTROLLER (No 202401251369875
/*/
User Function AMINFSISGR(aParams)
	Local lIntSISGR_NF  := .F.
	Local lIntVISION_NF := .F.

	Private oUDLOGFONTE := UDLOGFONTE():New('AMINFSISGR', .F.)
	Private lJob        := IIF(Select("SX6") == 0,.T.,.F.)

	Private cCRLF       := CRLF

	// Default aParams := {'00','68001'}
	Default aParams := {'00','32001'}

	oUDLOGFONTE:Create()

	If lJob

		RpcClearEnv()
		RpcSetEnv(aParams[1],aParams[2])

		oUDLOGFONTE:Write("Emp/Filial logados: "+aParams[1]+"/"+aParams[2])

		lIntSISGR_NF 	:= SuperGetMv("ZZ_INFSISG",.F.,.F.)
		lIntVISION_NF 	:= SuperGetMv("ZZ_INFVISI",.F.,.F.)

		oUDLOGFONTE:Write("Início do processamento em "+Dtoc(Date())+" - "+Time())

		If lIntSISGR_NF
			oUDLOGFONTE:Write("Início da Integração SISGR")
			NFSISGR_INTEG(.T.)
			oUDLOGFONTE:Write("Final da Integração SISGR")
		ElseIf lIntVISION_NF
			oUDLOGFONTE:Write("Início da Integração VISION")
			NFVISION_INTEG(.T.)
			oUDLOGFONTE:Write("Final da Integração VISION")
		/*
		ElseIf lIntAmbito_NF
			oUDLOGFONTE:Write("Início da Integração ÂMBITO")
			NFAMBITO_INTEG(.T.)
			oUDLOGFONTE:Write("Final da Integração ÂMBITO")
		*/
		EndIf
		
		//Integração Âmbito pode ocorrer em qualquer filial
		oUDLOGFONTE:Write("Início da Integração ÂMBITO")
		NFAMBITO_INTEG(.T.)
		oUDLOGFONTE:Write("Final da Integração ÂMBITO")

		RpcClearEnv()

		oUDLOGFONTE:Write("Final do processamento em "+Dtoc(Date())+" - "+Time())
	Else
		lIntSISGR_NF := SuperGetMv("ZZ_INFSISG",.F.,.F.)
		lIntVISION_NF := SuperGetMv("ZZ_INFVISI",.F.,.F.)

		If lIntSISGR_NF
			Processa({|| NFSISGR_INTEG(.F.)},"Realiza integração de Notas Fiscais com SISGR...")
		ElseIf lIntVISION_NF
			Processa({|| NFVISION_INTEG(.F.)},"Realiza integração de Notas Fiscais com VISION...")
		/*
		ElseIf lIntAmbito_NF
			Processa({|| NFAMBITO_INTEG(.F.)},"Realiza integração de Notas Fiscais com ÂMBITO...")
		Else
			Aviso("Atenção!!!","Filial não está habilitada para realizar integração de NF outros sistemas!!!",{"Ok"})
		*/
		EndIf

		//Integração Âmbito pode ocorrer em qualquer filial
		Processa({|| NFAMBITO_INTEG(.F.)},"Realiza integração de Notas Fiscais com ÂMBITO...")
	EndIf

	oUDLOGFONTE:Close()

Return( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} NFSISGR_INTEG

Função que seleciona as NFs e integra com SISGR.

@author	Joaquim Novaes Junior
@since	04/05/2021
@version P12

/*/
//-------------------------------------------------------------------

Static Function NFSISGR_INTEG(lJob)
	Local cQuery        := ""
	Local cAlias        := GetNextAlias()
	Local cAlias_TSS    := GetNextAlias()
	Local cBanco_TSS    := AllTrim(SuperGetMv("AM_BANCTSS",.F.,"DATA_SPED_12125"))
	Local nPorta_TSS    := SuperGetMv("AM_PORTTSS",.F.,7892)
	Local cServ_TSS     := AllTrim(SuperGetMv("GB_IPBDTSS",.F.,"172.19.1.7"))
	Local nTotal        := 0
	Local aArea         := GetArea()
	Local aReqHead      := {}
	Local cURL          := AllTrim(SuperGetMv("AM_URLSISG" ,.F.,"https://afc.sisgr.com/api"))
	Local cEndPoint     := AllTrim(SuperGetMv("AM_PATSISG" ,.F.,"/v1/nfse"))
	Local cSerie_Fatura := AllTrim(SuperGetMv("AM_SERFATU",.F.,"F/"))
	Local aTSS          := {}

	Private nConn         := 0

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: Bearer REgUP3h64IdKT0xj7IrYpvW10CDazkx1wWz1ITx5K6UWTRa240G2zT91F5i9NlCP')
	//Aadd(aReqHead, "Content-Encoding: gzip")
	/*
	AAdd(aReqHead, "Content-Type: application/json; charset=UTF-8")
    AAdd(aReqHead, "Accept: application/json")
	AAdd(aReqHead, "User-Agent: Chrome/65.0 (compatible; Protheus " + GetBuild() + ")")
	*/

	SZD->(dbSetOrder(1))
	SZE->(dbSetOrder(2))
	SD2->(dbSetOrder(3))
	SF2->(dbSetOrder(1))
	SC6->(dbSetOrder(1))

	cQuery := RET_QUERY(PADRAO_SISGR,NOTA_ATIVA)
	dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)

	If !lJob
		Count To nTotal
		ProcRegua(nTotal)

		(cAlias)->(dbGoTop())
	EndIf

	While !(cAlias)->(Eof())
		If !lJob
			IncProc()
		EndIf

		If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
			nConn := TCLink("MSSQL/"+cBanco_TSS,cServ_TSS,nPorta_TSS)
		EndIf

		If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
			cQuery := "SELECT DOC_ID NF_SRV,NFE_PROT VALIDATION_CODE,DATE_NFE DATA_SPED,TIME_NFE HORA_SPED" + cCRLF
			cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED050 SPED" + cCRLF
			cQuery += " WHERE" + cCRLF
			cQuery += " SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND" + cCRLF
			cQuery += " SPED.CNPJDEST = '"+(cAlias)->A1_CGC+"' AND" + cCRLF
			cQuery += " STATUS = 6"
		ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
			cQuery := "SELECT NFSE NF_SRV,NFSE_PROT VALIDATION_CODE,DATE_NFSE DATA_SPED,TIME_NFSE HORA_SPED" + cCRLF
			cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED051 RPS" + cCRLF
			cQuery += " WHERE" + cCRLF
			cQuery += " RPS.NFSE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND" + cCRLF
			cQuery += " RPS.DATE_EMIS = '"+(cAlias)->F2_DTLANC+"' AND" + cCRLF
			cQuery += " SUBSTRING(RPS.TIME_EMIS,1,5) = '"+(cAlias)->F2_HORA+"' AND" + cCRLF
			cQuery += " STATUS = 6"
		ElseIf AllTrim((cAlias)->F2_SERIE) $ cSerie_Fatura
			cQuery := "SELECT F2_DOC NF_SRV,F2_DOC VALIDATION_CODE,F2_EMISSAO DATA_SPED,F2_HORA+':00' HORA_SPED" + cCRLF
			cQuery += " FROM "+RetSqlName("SF2")+" SF2" + cCRLF
			cQuery += " WHERE" + cCRLF
			cQuery += " F2_FILIAL = '"+(cAlias)->F2_FILIAL+"' AND" + cCRLF
			cQuery += " F2_DOC = '"+(cAlias)->F2_DOC+"' AND" + cCRLF
			cQuery += " F2_SERIE = '"+(cAlias)->F2_SERIE+"' AND" + cCRLF
			cQuery += " SF2.D_E_L_E_T_ = ''"
		EndIf
		dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias_TSS,.F.,.T.)

		If !(cAlias_TSS)->(Eof())
			//SZD->(dbSeek(xFilial("SZD")+(cAlias)->C5_ZZCODIN))
			SZD->(dbGoTo((cAlias)->SZDRECNO))

			aTSS := {}
			AADD(aTSS,{(cAlias_TSS)->DATA_SPED,; //1
			(cAlias_TSS)->HORA_SPED,;            //2
			(cAlias_TSS)->NF_SRV,;               //3
			(cAlias_TSS)->VALIDATION_CODE,;      //4
			"",;           //5
			""})               //6

			INTEGRA_NF(lJob,cAlias,cAlias_TSS,aReqHead,cURL,cEndPoint,PADRAO_SISGR,aTSS)
		EndIf

		(cAlias_TSS)->(dbCloseArea())
		If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
			TcUnLink(nConn)
		EndIf

		(cAlias)->(dbSkip())
	End

	(cAlias)->(dbCloseArea())

	RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} NFVISION_INTEG

Função que seleciona as NFs e integra com SISGR.

@author	Joaquim Novaes Junior
@since	04/05/2021
@version P12
/*/
Static Function NFVISION_INTEG(lJob)
	Local cQuery         := ""
	Local cAlias         := GetNextAlias()
	Local cAlias_TSS     := GetNextAlias()
	Local cBanco_TSS     := AllTrim(SuperGetMv("AM_BANCTSS",.F.,"DATA_SPED_12125"))
	Local nPorta_TSS     := SuperGetMv("AM_PORTTSS",.F.,7892)
	Local cServ_TSS      := AllTrim(SuperGetMv("GB_IPBDTSS",.F.,"172.19.1.7"))
	Local lPref_Ret_Canc := SuperGetMv("AM_PRERCAN",.F.,.T.)
	Local nTotal         := 0
	Local aArea          := GetArea()
	Local aReqHead       := {}
	Local cURL           := AllTrim(SuperGetMv("AM_URLVISI" ,.F.,"http://138.118.3.8:8090/ControllerAPITeste"))
	Local cEndPoint      := AllTrim(SuperGetMv("AM_INFVISI",.F.,"/api/pedido/nfse/autorizacao"))
	Local cErro          := ""
	Local cFile_XML      := ""
	Local cXML           := ""
	Local cXml_Danfe     := ""
	Local cPDF_Danfe     := ""
	Local cPDF_Boleto    := ""
	Local aPDF_Boleto    := {}
	Local cToken         := U_AMGET_TOKEN(cURL,PADRAO_VISION,@cErro)
	Local cDir_File      := SuperGetMv("AM_DIRVISI",.F.,"\VISION\")
	Local nI             := 0
	Local aTSS           := {}
	Local cIdEnt		:= RetIdEnti()

	Private oFun		:= AdvplFun():New()
	Private oBol 		:= BoletosProtheus():New()
	Private nConn       := 0

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: Bearer '+cToken)

	If !lIsDir(cDir_File)
		MakeDir(cDir_File,,.F.)
	EndIf

	If !Empty(cToken)

		SZD->(dbSetOrder(1))
		SZE->(dbSetOrder(2))
		SD2->(dbSetOrder(3))
		SF2->(dbSetOrder(1))
		SC6->(dbSetOrder(1))

		cQuery := RET_QUERY(PADRAO_VISION,NOTA_ATIVA)
		dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)

		If !lJob
			Count To nTotal
			ProcRegua(nTotal)

			(cAlias)->(dbGoTop())
		EndIf

		While !(cAlias)->(Eof())
			If !lJob
				IncProc()
			EndIf

			If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
				nConn := TCLink("MSSQL/"+cBanco_TSS,cServ_TSS,nPorta_TSS)

				aPDF_Boleto := {}

				// If cF2FILIAL != (cAlias)->F2_FILIAL
				// 	SM0->( dbSetOrder( 1 ) )
				// 	SM0->( dbSeek( cEmpAnt + (cAlias)->F2_FILIAL ) )
				// 	cFilAnt 	:= AllTrim( SM0->M0_CODFIL )
				// 	cF2FILIAL 	:= (cAlias)->F2_FILIAL
				// 	cIdEnt      := RetIdEnti()
				// Endif

				If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
					cQuery := "SELECT DOC_ID NF_SRV,NFE_PROT VALIDATION_CODE,DATE_NFE DATA_SPED,TIME_NFE HORA_SPED," + cCRLF
					cQuery += " CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_TSS)) XML_TSS, '' NUMERO_NFSE,MODELO"
					cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED050 SPED" + cCRLF
					cQuery += " WHERE" + cCRLF
					cQuery += " ID_ENT = '"+cIdEnt+"' "
					cQuery += " AND SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' " + cCRLF
					// cQuery += " SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND" + cCRLF
					// cQuery += " SPED.CNPJDEST = '"+(cAlias)->A1_CGC+"' AND" + cCRLF
					cQuery += " AND STATUS = 6"
				ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
					cQuery := "SELECT NFSE NF_SRV,NFSE_PROT VALIDATION_CODE,DATE_NFSE DATA_SPED,TIME_NFSE HORA_SPED," + cCRLF
					cQuery += " CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_TSS)) XML_TSS, NFSE NUMERO_NFSE,MODELO"
					cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED051 RPS" + cCRLF
					cQuery += " WHERE" + cCRLF
					cQuery += " ID_ENT = '"+cIdEnt+"' "
					cQuery += " AND RPS.NFSE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' " + cCRLF
					// cQuery += " AND RPS.DATE_EMIS = '"+(cAlias)->F2_DTLANC+"' " + cCRLF
					// cQuery += " AND DATE_NFSE = '"+Dtos(SF2->F2_EMISSAO)+"' "
					// cQuery += " AND SUBSTRING(RPS.TIME_EMIS,1,5) = '"+(cAlias)->F2_HORA+"' " + cCRLF
					cQuery += " AND STATUS = 6"
				EndIf

				dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias_TSS,.F.,.T.)

				If !(cAlias_TSS)->(Eof())

					oUDLOGFONTE:Write("Iniciando integração da NF: "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" => "+TIME())
					SZD->(dbGoTo((cAlias)->SZDRECNO))

					aTSS := {}
					AADD(aTSS,{(cAlias_TSS)->DATA_SPED,; //1
					(cAlias_TSS)->HORA_SPED,;            //2
					(cAlias_TSS)->NF_SRV,;               //3
					(cAlias_TSS)->VALIDATION_CODE,;      //4
					IIF(AllTrim((cAlias)->F2_ESPECIE) == 'SPED',(cAlias)->F2_DOC,(cAlias_TSS)->NUMERO_NFSE),;           //5
					(cAlias_TSS)->MODELO})               //6

					If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'


						(cAlias_TSS)->(dbCloseArea())
						TcUnLink(nConn)

						//Gera XML
						cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))

						(cAlias_TSS)->(dbCloseArea())
						TcUnLink(nConn)

						oUDLOGFONTE:Write("Criado SPED XML: "+AllTrim(cFile_XML)+" => "+TIME())
						//Gera PDF da nota
						SF2->(dbSetOrder(1))
						If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
							cPDF_Danfe := U_AMGDANFE(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,AllTrim(cDir_File))
							oUDLOGFONTE:Write("Criado SPED DANFE: "+AllTrim(cPDF_Danfe)+" => "+TIME())
						EndIf

					ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
						//Gera XML para Envio ao Vision
						cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))

						oUDLOGFONTE:Write("Criado RPS XML: "+AllTrim(cFile_XML)+" => "+TIME())

						//Gera XML para criar PDF da NF
						cXml := (cAlias_TSS)->XML_TSS
						If !Empty(cXml)
							cXml_Danfe :=  cDir_File + "NFSe_" + Alltrim((cAlias)->F2_DOC) + '_' + AllTrim((cAlias)->F2_SERIE) + ".XML"
							If File(cXml_Danfe)
								Ferase(cXml_Danfe)
							EndIf
							MemoWrite(cXml_Danfe,cXml)

							//Else
							//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Erro na recuperação do XML (Tabela SPED051).')
						EndIf
						(cAlias_TSS)->(dbCloseArea())
						TcUnLink(nConn)

						//Gera PDF da nota
						SF2->(dbSetOrder(1))
						If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
							//cXML := U_AMXMLNFSE(cDir_File,(cAlias)->F2_DOC,(cAlias)->F2_SERIE)
							If File(cXml_Danfe)
								cPDF_Danfe := U_AMPDFNFSE(cDir_File, cXml_Danfe)
								SLEEP(1000)
								oUDLOGFONTE:Write("Criado RPS NOTA: "+AllTrim(cPDF_Danfe)+" => "+TIME())
							EndIf
						EndIf
					EndIf

					//Gera PDFs das Parcelas
					ZB5->(dbSetOrder(1))
					If ZB5->(dbSeek(xFilial("ZB5"))) .AND. oBol:chkLicenca()

						oBol:setConfiguracao(ZB5->ZB5_BANCO, ZB5->ZB5_AGENCI, ZB5->ZB5_CONTA, ZB5->ZB5_SUBCON)

						SE1->(dbSetOrder(1))
						SE1->(dbSeek(xFilial("SE1")+(cAlias)->(F2_SERIE+F2_DOC)))
						Do While !SE1->(Eof()) .AND. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM) == xFilial("SE1")+(cAlias)->(F2_SERIE+F2_DOC)
							If AllTrim(SE1->E1_TIPO) == "NF"
								cPDF_Boleto := U_AMPDFBOLETO(cDir_File, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO)
								SLEEP(1000)
								oUDLOGFONTE:Write("Criado BOLETO PARCELA "+AllTrim(SE1->E1_PARCELA)+": "+AllTrim(cPDF_Boleto)+" => "+TIME())
								If File(cPDF_Boleto)
									AADD(aPDF_Boleto,{cPDF_Boleto,IIF(SE1->E1_ZVALBOL <> 0,SE1->E1_ZVALBOL,SE1->E1_VALOR)})
								EndIf
							EndIf

							SE1->(dbSkip())
						EndDo

					EndIf

					If Empty(aPDF_Boleto)
						SE1->(dbSetOrder(1))
						SE1->(dbSeek(xFilial("SE1")+(cAlias)->(F2_SERIE+F2_DOC)))
						Do While !SE1->(Eof()) .AND. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM) == xFilial("SE1")+(cAlias)->(F2_SERIE+F2_DOC)
							If AllTrim(SE1->E1_TIPO) == "NF"
								oUDLOGFONTE:Write("Criado BOLETO PARCELA "+AllTrim(SE1->E1_PARCELA)+": "+AllTrim(cPDF_Boleto)+" => "+TIME())
								AADD(aPDF_Boleto,{"\VISION\vision_branco.pdf",IIF(SE1->E1_ZVALBOL <> 0,SE1->E1_ZVALBOL,SE1->E1_VALOR)})
							EndIf

							SE1->(dbSkip())
						EndDo
					Endif


					//Função que realiza integração de informações com sistema VISION
					INTEGRA_NF(lJob,cAlias,cAlias_TSS,aReqHead,cURL,cEndPoint,PADRAO_VISION,aTSS,cFile_XML,cPDF_Danfe,aPDF_Boleto)

					//Apaga arquivos gerados
					Ferase(cFile_XML)
					Ferase(cXml_Danfe)
					Ferase(cPDF_Danfe)
					For nI := 1 To Len(aPDF_Boleto)
						If At('vision_branco',aPDF_Boleto[nI,1]) == 0
							Ferase(aPDF_Boleto[nI,1])
						Endif
					Next nI
				Else
					If Select(cAlias_TSS) > 0
						(cAlias_TSS)->(dbCloseArea())
					Endif
					TcUnLink(nConn)
				EndIf
			EndIf

			(cAlias)->(dbSkip())
		End

		(cAlias)->(dbCloseArea())

		//Notas canceladas
		cEndPoint 	:= AllTrim(SuperGetMv("AM_ICNFVIS",.F.,"/api/pedido/nota/cancelamento"))
		cQuery 		:= RET_QUERY(PADRAO_VISION,NOTA_CANCELADA)
		dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)

		If !lJob
			Count To nTotal
			ProcRegua(nTotal)

			(cAlias)->(dbGoTop())
		EndIf

		Do While !(cAlias)->(Eof())
			If !lJob
				IncProc()
			EndIf



			If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
				nConn := TCLink("MSSQL/"+cBanco_TSS,cServ_TSS,nPorta_TSS)
			EndIf

			aPDF_Boleto := {}

			If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
				cQuery := "SELECT 'CANCELAMENTO AUTOMATICO' MOTIVO_CANC,NFE_PROT VALIDATION_CODE," + cCRLF
				cQuery += " CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_SIGCAN)) XML_TSS,'' RPS, MODELO,DATE_NFE DATE_NFSE,TIME_NFE TIME_NFSE"
				cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED050 SPED" + cCRLF
				cQuery += " WHERE" +  cCRLF
				cQuery += " 	ID_ENT = '"+cIdEnt+"' "
				cQuery += " 	AND SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' " + cCRLF
				// cQuery += " SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND" + cCRLF
				// cQuery += " SPED.CNPJDEST = '"+(cAlias)->A1_CGC+"' AND" + cCRLF
				cQuery += "	 	AND STATUS = 7 AND STATUSCANC = 2"
			ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
				cQuery := "SELECT MOTCANC MOTIVO_CANC,NFSE_PROT VALIDATION_CODE," + cCRLF
				cQuery += " CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_CANC)) XML_TSS,RPS,MODELO,DATE_NFSE,TIME_NFSE"
				cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED051 RPS" + cCRLF
				cQuery += " WHERE" + cCRLF
				cQuery += " 	ID_ENT = '"+cIdEnt+"' "
				cQuery += " 	AND RPS.NFSE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' " + cCRLF
				// cQuery += " RPS.DATE_EMIS = '"+(cAlias)->F2_DTLANC+"' AND" + cCRLF
				// cQuery += " RPS.DATE_EMIS = '"+(cAlias)->F2_EMISSAO+"' AND" + cCRLF //Atualização 2022.03.07. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS
				// cQuery += " SUBSTRING(RPS.TIME_EMIS,1,5) = '"+(cAlias)->F2_HORA+"' AND" + cCRLF
				If lPref_Ret_Canc
					//Se prefeitura retorna cancelamento, considera parametros completos
					cQuery += " STATUS = 7 AND STATUSCANC = 2"
				Else
					//Se prefeitura não retorna cancelamento, basta a nota estar flegada 
					//como cancelamento transmitido no protheus
					cQuery += " STATUS = 7"
				EndIf
			EndIf

			dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias_TSS,.F.,.T.)

			If !(cAlias_TSS)->(Eof())

				SZD->(dbGoTo((cAlias)->SZDRECNO))

				aTSS := {}
				AADD(aTSS,{(cAlias_TSS)->MOTIVO_CANC,; //1
				(cAlias_TSS)->VALIDATION_CODE,;
				(cAlias_TSS)->RPS,;
				(cAlias_TSS)->MODELO,;
				(cAlias_TSS)->DATE_NFSE,;
				(cAlias_TSS)->TIME_NFSE})               //6

				If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
					//Gera XML
					//cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))
					//Gera XML para criar PDF da NF
					cXml := (cAlias_TSS)->XML_TSS
					If !Empty(cXml)
						cXml_Danfe :=  cDir_File + "NFe_" + Alltrim((cAlias)->F2_DOC) + '_' + AllTrim((cAlias)->F2_SERIE) + ".XML"
						If File(cXml_Danfe)
							Ferase(cXml_Danfe)
						EndIf
						MemoWrite(cXml_Danfe,cXml)
						//Else
						//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Erro na recuperação do XML (Tabela SPED051).')
					EndIf

					(cAlias_TSS)->(dbCloseArea())
					TcUnLink(nConn)

					/*
					//Gera PDF da nota
					SF2->(dbSetOrder(1))
					If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
						cPDF_Danfe := U_AMGDANFE(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,AllTrim(cDir_File))
					EndIf
					*/
				ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
					//Gera XML para Envio ao Vision
					//cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))

					//Gera XML para criar PDF da NF
					cXml := (cAlias_TSS)->XML_TSS
					If !Empty(cXml)
						cXml_Danfe :=  cDir_File + "NFSe_" + Alltrim((cAlias)->F2_DOC) + '_' + AllTrim((cAlias)->F2_SERIE) + ".XML"
						If File(cXml_Danfe)
							Ferase(cXml_Danfe)
						EndIf
						MemoWrite(cXml_Danfe,cXml)
						//Else
						//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Erro na recuperação do XML (Tabela SPED051).')
					EndIf

					(cAlias_TSS)->(dbCloseArea())
					TcUnLink(nConn)

					/*
					//Gera PDF da nota
					SF2->(dbSetOrder(1))
					If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
						//cXML := U_AMXMLNFSE(cDir_File,(cAlias)->F2_DOC,(cAlias)->F2_SERIE)
						If File(cXml_Danfe)
							cPDF_Danfe := U_AMPDFNFSE(cDir_File, cXml_Danfe)
							SLEEP(1000)
						EndIf
					EndIf
					*/
				EndIf

				//Função que realiza integração de informações com sistema VISION
				INT_CAN_NF(lJob,cAlias,aReqHead,cURL,cEndPoint,PADRAO_VISION,aTSS,cXml_Danfe)
				TcUnLink(nConn)
				//Apaga arquivos gerados
				Ferase(cFile_XML)
				//Ferase(cXml_Danfe)
				Ferase(cPDF_Danfe)
			Else
				// MemoWrite( 'C:\Temp\carregamento_nf_'+(cAlias)->(F2_SERIE+F2_DOC)+'.txt', (cAlias)->(F2_SERIE+F2_DOC) )
				TcUnLink(nConn)
				If Select(cAlias_TSS) > 0
					(cAlias_TSS)->(dbCloseArea())
				Endif
			EndIf

			(cAlias)->(dbSkip())
		End

		(cAlias)->(dbCloseArea())

	ElseIf !lJob
		// Aviso("Atenção!!!",cErro,{"Ok"})
		MsgInfo(cErro,'AMINFSISGR')
	EndIf

	RestArea(aArea)
Return( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} NFAMBITO_INTEG

Função que seleciona as NFs e integra com ÂMBITO.

@author	Joaquim Novaes Junior
@since	22/09/2022
@version P12

/*/
//-------------------------------------------------------------------

Static Function NFAMBITO_INTEG(lJob)
	Local cQuery        := ""
	Local cAlias        := GetNextAlias()
	Local cAlias_TSS    := GetNextAlias()
	Local cBanco_TSS    := AllTrim(SuperGetMv("AM_BANCTSS",.F.,"DATA_SPED_12125"))
	Local nPorta_TSS    := SuperGetMv("AM_PORTTSS",.F.,7892)
	Local cServ_TSS     := AllTrim(SuperGetMv("GB_IPBDTSS",.F.,"172.19.1.7"))
	Local nTotal        := 0
	Local aArea         := GetArea()
	Local aReqHead      := {}
	Local cURL          := AllTrim(SuperGetMv("AM_URLAMBI" ,.F.,"https://api.ambito.com.br/api/monitor"))
	Local cEndPoint     := AllTrim(SuperGetMv("AM_ENPAMBI" ,.F.,"/danfeprotheus"))
	Local cDir_File      := SuperGetMv("AM_DIRVISI",.F.,"\VISION\")
	//Local cSerie_Fatura := AllTrim(SuperGetMv("AM_SERFATU",.F.,"F/"))
	Local aTSS          := {}

	Private nConn         := 0

	//AAdd(aReqHead, 'Content-Type: application/json')
	//AAdd(aReqHead, 'Authorization: Bearer REgUP3h64IdKT0xj7IrYpvW10CDazkx1wWz1ITx5K6UWTRa240G2zT91F5i9NlCP')

	/*
	AAdd(aReqHead, "Content-Type: application/json; charset=UTF-8")
    AAdd(aReqHead, "Accept: application/json")
	AAdd(aReqHead, "User-Agent: Chrome/65.0 (compatible; Protheus " + GetBuild() + ")")
	*/

	SZD->(dbSetOrder(1))
	SZE->(dbSetOrder(2))
	SD2->(dbSetOrder(3))
	SF2->(dbSetOrder(1))
	SC6->(dbSetOrder(1))

	cQuery := RET_QUERY(PADRAO_AMBITO,NOTA_ATIVA)
	dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)

	If !lJob
		Count To nTotal
		ProcRegua(nTotal)

		(cAlias)->(dbGoTop())
	EndIf

	While !(cAlias)->(Eof())
		If !lJob
			IncProc()
		EndIf

		If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
			nConn := TCLink("MSSQL/"+cBanco_TSS,cServ_TSS,nPorta_TSS)
		EndIf

		If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
			cQuery := "SELECT DOC_ID NF_SRV,NFE_PROT VALIDATION_CODE,DATE_NFE DATA_SPED,TIME_NFE HORA_SPED, '' NUMERO_NFSE,MODELO"+Chr(13)+Chr(10)
			cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED050 SPED"+Chr(13)+Chr(10)
			cQuery += " WHERE"+Chr(13)+Chr(10)
			cQuery += " SPED.NFE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND"+Chr(13)+Chr(10)
			cQuery += " SPED.CNPJDEST = '"+(cAlias)->A1_CGC+"' AND"+Chr(13)+Chr(10)
			cQuery += " STATUS = 6"
		ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
			cQuery := "SELECT NFSE NF_SRV,NFSE_PROT VALIDATION_CODE,DATE_NFSE DATA_SPED,TIME_NFSE HORA_SPED, NFSE NUMERO_NFSE,MODELO"+Chr(13)+Chr(10)
			cQuery += " FROM ["+cBanco_TSS+"].dbo.SPED051 RPS"+Chr(13)+Chr(10)
			cQuery += " WHERE"+Chr(13)+Chr(10)
			cQuery += " RPS.NFSE_ID = '"+(cAlias)->(F2_SERIE+F2_DOC)+"' AND"+Chr(13)+Chr(10)
			cQuery += " RPS.DATE_EMIS = '"+(cAlias)->F2_DTLANC+"' AND"+Chr(13)+Chr(10)
			cQuery += " SUBSTRING(RPS.TIME_EMIS,1,5) = '"+(cAlias)->F2_HORA+"' AND"+Chr(13)+Chr(10)
			cQuery += " STATUS = 6"
		EndIf
		dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias_TSS,.F.,.T.)

		If !(cAlias_TSS)->(Eof())
			//SZD->(dbSeek(xFilial("SZD")+(cAlias)->C5_ZZCODIN))
			SZD->(dbGoTo((cAlias)->SZDRECNO))

			aTSS := {}
			AADD(aTSS,{(cAlias_TSS)->DATA_SPED,; //1
			(cAlias_TSS)->HORA_SPED,;            //2
			(cAlias_TSS)->NF_SRV,;               //3
			(cAlias_TSS)->VALIDATION_CODE,;      //4
			IIF(AllTrim((cAlias)->F2_ESPECIE) == 'SPED',(cAlias)->F2_DOC,(cAlias_TSS)->NUMERO_NFSE),;           //5
			(cAlias_TSS)->MODELO})               //6

			If AllTrim((cAlias)->F2_ESPECIE) == 'SPED'
				//Gera XML
				cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))

				(cAlias_TSS)->(dbCloseArea())
				TcUnLink(nConn)

				oUDLOGFONTE:Write("Criado SPED XML: "+AllTrim(cFile_XML)+" => "+TIME())
				//Gera PDF da nota
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
					cPDF_Danfe := U_AMGDANFE(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA,AllTrim(cDir_File))
					oUDLOGFONTE:Write("Criado SPED DANFE: "+AllTrim(cPDF_Danfe)+" => "+TIME())
				EndIf

			ElseIf AllTrim((cAlias)->F2_ESPECIE) == 'RPS'
				//Gera XML para Envio ao Vision
				cFile_XML := U_AMNFEGXML((cAlias)->F2_DOC,(cAlias)->F2_SERIE,(cAlias)->A1_CGC,cDir_File,AllTrim((cAlias)->F2_ESPECIE))

				oUDLOGFONTE:Write("Criado RPS XML: "+AllTrim(cFile_XML)+" => "+TIME())

				//Gera XML para criar PDF da NF
				cXml := (cAlias_TSS)->XML_TSS
				If !Empty(cXml)
					cXml_Danfe :=  cDir_File + "NFSe_" + Alltrim((cAlias)->F2_DOC) + '_' + AllTrim((cAlias)->F2_SERIE) + ".XML"
					If File(cXml_Danfe)
						Ferase(cXml_Danfe)
					EndIf
					MemoWrite(cXml_Danfe,cXml)

					//Else
					//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Erro na recuperação do XML (Tabela SPED051).')
				EndIf

				(cAlias_TSS)->(dbCloseArea())
				TcUnLink(nConn)

				//Gera PDF da nota
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE)))
					//cXML := U_AMXMLNFSE(cDir_File,(cAlias)->F2_DOC,(cAlias)->F2_SERIE)
					If File(cXml_Danfe)
						cPDF_Danfe := U_AMPDFNFSE(cDir_File, cXml_Danfe)
						SLEEP(1000)
						oUDLOGFONTE:Write("Criado RPS NOTA: "+AllTrim(cPDF_Danfe)+" => "+TIME())
					EndIf
				EndIf
			EndIf              //6

			aReqHead      := {}

			INTEGRA_NF(lJob,cAlias,cAlias_TSS,aReqHead,cURL,cEndPoint,PADRAO_AMBITO,aTSS,cFile_XML,cPDF_Danfe)
		Else
			(cAlias_TSS)->(dbCloseArea())
		EndIf

		If AllTrim((cAlias)->F2_ESPECIE) $ 'SPED/RPS'
			TcUnLink(nConn)
		EndIf

		(cAlias)->(dbSkip())
	End

	(cAlias)->(dbCloseArea())

	RestArea(aArea)

Return


/*/{Protheus.doc} INTEGRA_NF
Função genérica que realiza integração das NFs

@author		Joaquim Novaes Junior
@since		04/05/2021
@version 	P12
/*/
Static Function INTEGRA_NF(lJob,cAlias,cAlias_TSS,aReqHead,cURL,cEndPoint,cPadrao_Integra,aTSS,cFile_XML,cPDF_Danfe,aPDF_Boleto)
	//Local oJson
	Local cJSONSend     := ""
	//Local bObject := {|| JsonObject():New()}
	//Local oRetorno   := Eval(bObject)
	Local cDescription  := ""
	Local aAreaSM0      := SM0->(GetArea())
	Local cCnpj_Emit    := ""
	Local nI            := 0
	Local oRet          := NIL
	Local cRet_Json     := ""
	Local nMVNUMPARC	:= GetMV('MV_NUMPARC',.F.,4)
	Local cParcela 		:= "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0"

	Default cFile_XML   := ""
	Default cPDF_Danfe  := ""
	Default aPDF_Boleto := {}

	If cPadrao_Integra == PADRAO_SISGR
		SM0->(dbSetOrder(1))
		If SM0->(dbSeek(cEmpAnt+cFilAnt))
			cCnpj_Emit := SM0->M0_CGC
		EndIf
		RestArea(aAreaSM0)

		SD2->(dbSeek(xFilial("SD2")+(cAlias)->(F2_DOC+F2_SERIE)))
		Do While !SD2->(Eof()) .AND. SD2->(D2_FILIAL+D2_DOC+D2_SERIE) == xFilial("SD2")+(cAlias)->(F2_DOC+F2_SERIE)
			SC6->(dbSeek(xFilial("SC6")+SD2->(D2_PEDIDO+D2_ITEMPV)))

			cDescription += IIF(Empty(cDescription),""," - ")+AllTrim(Transform(SD2->D2_QUANT,PesqPict("SD2","D2_QUANT")))+" "+AllTrim(SC6->C6_DESCRI)+"  R$ "+AllTrim(Transform(SD2->D2_TOTAL,PesqPict("SD2","D2_TOTAL")))

			SD2->(dbSkip())
		End

		cJSONSend := '{'
		cJSONSend += '"billing_id": '+AllTrim(SZD->ZD_IDSISGR)+','
		cJSONSend += '"type": '
		If SZD->ZD_TIPODOC == "S"
			cJSONSend += '"nfse",'
		ElseIf SZD->ZD_TIPODOC == "M"
			cJSONSend += '"nfe",'
		ElseIf SZD->ZD_TIPODOC == "F"
			cJSONSend += '"fatura",'
		Else
			cJSONSend += '"",'
		EndIf
		//AADD(aTSS,{(cAlias_TSS)->DATA_SPED,; 1
		//(cAlias_TSS)->HORA_SPED,;            2
		//(cAlias_TSS)->NF_SRV,;               3
		//(cAlias_TSS)->VALIDATION_CODE,;      4
		//(cAlias_TSS)->NUMERO_RPS,;           5
		//(cAlias_TSS)->MODELO}                6
		cJSONSend += '"provider": {'
		cJSONSend += '"cnpj": "'+cCnpj_Emit+'"'
		cJSONSend += '},'
		cJSONSend += '"nf_id": "'+AllTrim((cAlias)->F2_IDNF)+'",'
		cJSONSend += '"registed_at": "'+U_Format_Date(aTSS[1,1])+' '+aTSS[1,2]+'",'  //cJSONSend += '"registed_at": "'+U_Format_Date((cAlias_TSS)->DATA_SPED)+' '+(cAlias_TSS)->HORA_SPED+'",'
		cJSONSend += '"authorized_at": "'+U_Format_Date(aTSS[1,1])+' '+aTSS[1,2]+'",' //cJSONSend += '"authorized_at": "'+U_Format_Date((cAlias_TSS)->DATA_SPED)+' '+(cAlias_TSS)->HORA_SPED+'",'
		cJSONSend += '"status": "Autorizada",'
		cJSONSend += '"number": '+AllTrim(Str(Val(aTSS[1,3])))+',' //cJSONSend += '"number": '+AllTrim(Str(Val((cAlias_TSS)->NF_SRV)))+','
		cJSONSend += '"validation_code": "'+AllTrim(aTSS[1,4])+'",'
		cJSONSend += '"rps_number": '+AllTrim(Str(Val((cAlias)->F2_DOC)))+','
		cJSONSend += '"rps_serie": "'+AllTrim((cAlias)->F2_SERIE)+'",'
		cJSONSend += '"value": '+AllTrim(Str((cAlias)->F2_VALBRUT))+','
		cJSONSend += '"description": "'+cDescription+'",'
		cJSONSend += '"aliquot_iss": '+AllTrim(Str(Round(((cAlias)->F2_VALISS/(cAlias)->F2_BASEISS)*100,1)))+','
		cJSONSend += '"aliquot_ir": '+AllTrim(Str(Round(((cAlias)->F2_VALIRRF/(cAlias)->F2_BASEIRR)*100,1)))+','
		cJSONSend += '"aliquot_pis": '+AllTrim(Str(Round(((cAlias)->F2_VALPIS/(cAlias)->F2_BASPIS)*100,1)))+','
		cJSONSend += '"aliquot_inss": '+AllTrim(Str(Round(((cAlias)->F2_VALINSS/(cAlias)->F2_BASEINS)*100,1)))+','
		cJSONSend += '"aliquot_cofins": '+AllTrim(Str(Round(((cAlias)->F2_VALCOFI/(cAlias)->F2_BASCOFI)*100,1)))+','
		cJSONSend += '"aliquot_csll": '+AllTrim(Str(Round(((cAlias)->F2_VALCSLL/(cAlias)->F2_BASCSLL)*100,1)))+','

		cJSONSend += '"aliquot_ipi": '+AllTrim(Str(Round(((cAlias)->F2_VALIPI/(cAlias)->F2_BASEIPI)*100,1)))+','
		cJSONSend += '"aliquot_icms": '+AllTrim(Str(Round(((cAlias)->F2_VALICM/(cAlias)->F2_BASEICM)*100,1)))+','

		cJSONSend += '"value_iss": '+AllTrim(Str(Round((cAlias)->F2_VALISS,2)))+','
		cJSONSend += '"value_ir": '+AllTrim(Str(Round((cAlias)->F2_VALIRRF,2)))+','
		cJSONSend += '"value_pis": '+AllTrim(Str(Round((cAlias)->F2_VALPIS,2)))+','
		cJSONSend += '"value_inss": '+AllTrim(Str(Round((cAlias)->F2_VALINSS,2)))+','
		cJSONSend += '"value_cofins": '+AllTrim(Str(Round((cAlias)->F2_VALCOFI,2)))+','

		cJSONSend += '"value_ipi": '+AllTrim(Str(Round((cAlias)->F2_VALIPI,2)))+','
		cJSONSend += '"value_icms": '+AllTrim(Str(Round((cAlias)->F2_VALICM,2)))+','

		cJSONSend += '"value_csll": '+AllTrim(Str(Round((cAlias)->F2_VALCSLL,2)))+','
		cJSONSend += '"retention_ir": '+AllTrim(Str(IIF((cAlias)->F2_VALIRRF > 0,1,0)))+','
		cJSONSend += '"retention_iss": '+AllTrim(Str(IIF((cAlias)->F2_VALISS > 0,1,0)))+','
		cJSONSend += '"retention_inss": '+AllTrim(Str(IIF((cAlias)->F2_VALINSS > 0,1,0)))+','
		cJSONSend += '"retention_pis_cofins_csll": '+AllTrim(Str(IIF((cAlias)->(F2_VALPIS+F2_VALCOFI+F2_VALCSLL) > 0,1,0)))+','
		cJSONSend += '"url_pdf": "https://teste.com.br/sdsdsdsd.pdf",'
		cJSONSend += '"url_xml": "https://teste.com.br/sdsdsdsd.xml"'
		cJSONSend += '}'
	ElseIf cPadrao_Integra == PADRAO_VISION
		//AADD(aTSS,{(cAlias_TSS)->DATA_SPED,; 1
		//(cAlias_TSS)->HORA_SPED,;            2
		//(cAlias_TSS)->NF_SRV,;               3
		//(cAlias_TSS)->VALIDATION_CODE,;      4
		//(cAlias_TSS)->NUMERO_RPS,;           5
		//(cAlias_TSS)->MODELO}                6
		//Atualização 2023.01.05. Eurai Rapelli - #92644 - AJUSTE INTEGRACAO - PROTHEUS x VISION (No 202301041005366) //ZD_IDSISGR == 22646 F2_DOC == 000009393 (3 parcelas SE1, uma parcela no credits do JSON vision)
		cJSONSend := '{'
		cJSONSend += '	"codigoPedido": '+AllTrim(SZD->ZD_IDSISGR)+','
		If SZD->ZD_TIPODOC == 'S'
			cJSONSend += '  "tipo": "NFSe",'
		ElseIf SZD->ZD_TIPODOC == 'M'
			cJSONSend += '  "tipo": "NFe",'
		Else
			cJSONSend += '  "tipo": "FATURA",'
		EndIf
		cJSONSend += '	"numeroProtocoloAutorizacao": "'+AllTrim(aTSS[1,4])+'",'
		cJSONSend += '	"numeroNotaFiscal": "'+AllTrim(aTSS[1,5])+'",'
		cJSONSend += '	"numeroRPS": "'+AllTrim((cAlias)->F2_DOC)+'",'
		cJSONSend += '	"modeloNotaFiscal": "'+AllTrim(aTSS[1,6])+'",'
		cJSONSend += '	"serieNotaFiscal": "'+AllTrim((cAlias)->F2_SERIE)+'",'
		cJSONSend += '	"especieNotaFiscal": "'+AllTrim((cAlias)->F2_ESPECIE)+'",'
		cJSONSend += '	"chaveAcesso": "'+AllTrim(aTSS[1,4])+'",'
		cJSONSend += '	"dataAutorizacao": "'+U_Format_Date(aTSS[1,1])+' '+aTSS[1,2]+'",'
		cJSONSend += '	"pdfNotaBase64": "'+RET_BASE64(cPDF_Danfe)+'",' //cJSONSend += '	"pdfNotaBase64": "{{ _.pdfNotaExemplo }}",'
		SLEEP(1000)
		oUDLOGFONTE:Write("Convertido PDF nota para BASE64 => "+TIME())
		cJSONSend += '	"xmlNotaBase64": "'+RET_BASE64(cFile_XML)+'",' //cJSONSend += '	"xmlNotaBase64": "{{ _.xmlNotaExemplo }}",'
		SLEEP(1000)
		oUDLOGFONTE:Write("Convertido XML nota para BASE64 => "+TIME())
		cJSONSend += '	"parcelas": ['
		// For nI := 1 To Len(aPDF_Boleto)
		For nI := 1 To Len(aPDF_Boleto)
			If nI > nMVNUMPARC
				Loop
			Endif
			cCampo_Par := "SZD->ZD_IDPARC" + SubStr(cParcela,nI,01)
			// cCampo_Par := "SZD->ZD_IDPARC"+AllTrim(Str(nI))
			// If ValType(&cCampo_Par) == 'U'
			// Endif
			cJSONSend += IIF(nI > 1,",","")
			cJSONSend += '		{'
			cJSONSend += '			"codigoParcela": '+AllTrim(&cCampo_Par)+','
			If !Empty(aPDF_Boleto[nI,1])
				cJSONSend += '			"pdfBoletoBase64": "'+RET_BASE64(aPDF_Boleto[nI,1])+'",' //cJSONSend += '			"pdfBoletoBase64": "{{ _.parcelas[0] }}"'
			Endif
			cJSONSend += '			"valorParcela": '+AllTrim(Str(aPDF_Boleto[nI,2]))
			cJSONSend += '		}'
			// SLEEP(1000)
			oUDLOGFONTE:Write("Convertido BOLETO PARCELA "+AllTrim(&cCampo_Par)+" para BASE64 => "+TIME())
		Next nI
		cJSONSend += '	],'
		cJSONSend += '	"codigoIntegracao": 1'
		cJSONSend += '}'
	ElseIf cPadrao_Integra == PADRAO_AMBITO
		AAdd(aReqHead, 'x-danfe-monitor-key: '+AllTrim(SZD->ZD_IDSISGR)+AllTrim(cCnpj_Emit)+AllTrim(SZD->ZD_CGC)+"_danfe")
		AAdd(aReqHead, 'x-ambito-mtrid: '+AllTrim(SZD->ZD_IDSISGR))
		AAdd(aReqHead, 'Content-Type: application/json')

		cJSONSend := '{'
   		cJSONSend += '	"numeroNf": "'+AllTrim(SF2->F2_DOC)+'",'
   		cJSONSend += '	"dataNf": "'+U_Format_Date(Dtos(SF2->F2_EMISSAO),"AMD")+'",'
   		cJSONSend += '	"pdf": "'+RET_BASE64(cPDF_Danfe)+'"'
		SLEEP(1000)
		oUDLOGFONTE:Write("Convertido PDF nota para BASE64 => "+TIME())
		cJSONSend += '}'
	EndIf

	cJSONSend := FWNoAccent(cJSONSend)
	//cJSONSend := EncodeUTF8(cJSONSend, "cp1252")
	cHeaderRet	:= ''
	cRespJSON   := HTTPQuote(cURL + cEndPoint , 'POST', "", EncodeUTF8(cJSONSend), , aReqHead, @cHeaderRet)
	cRespJSON	:= DecodeUTF8(cRespJSON)


	TCSetConn(0)
	If At('200 OK',cHeaderRet) > 0 .OR. At('201',cHeaderRet) > 0 .OR. At('204',cHeaderRet) > 0

		//Atualiza
		Begin Transaction
			If RecLock("SZD",.F.)
				SZD->ZD_DTATUNF := dDataBase
				SZD->ZD_STINTEG := "N"
				SZD->ZD_MSGINTE := "Data Integra: "+Dtoc(Date()) + cCRLF+"Nota fiscal "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" integrada com sistema SISGR"+IIF(!Empty(SZD->ZD_MSGINTE), cCRLF + cCRLF+Replicate("=",20) + cCRLF,"")+AllTrim(SZD->ZD_MSGINTE)
				SZD->( MsUnlock() )
			Endif

			SD2->(dbSeek(xFilial("SD2")+(cAlias)->(F2_DOC+F2_SERIE)))
			Do While !SD2->(Eof()) .AND. SD2->(D2_FILIAL+D2_DOC+D2_SERIE) == xFilial("SD2")+(cAlias)->(F2_DOC+F2_SERIE)

				If SZE->( dbSeek( xFilial("SZE")+SD2->(D2_PEDIDO+D2_ITEMPV)+SZD->ZD_CODINTE ) ) .AND. RecLock("SZE",.F.)
					SZE->ZE_DOC    := SD2->D2_DOC
					SZE->ZE_SERIE  := SD2->D2_SERIE
					SZE->ZE_ITEMNF := SD2->D2_ITEM
					SZE->( MsUnlock() )
				Else
					oUDLOGFONTE:Write( '[ENVIO_OK] Não encontrado SZE / Não locked' + xFilial("SZE")+SD2->(D2_PEDIDO+D2_ITEMPV)+SZD->ZD_CODINTE  + ' ' + SZE->( IndexKey() ) )
				Endif

				SD2->(dbSkip())
			EndDo

			oUDLOGFONTE:Write( '[ENVIO_OK] ' + (cAlias)->F2_DOC + ' | ' + (cAlias)->F2_SERIE + ' [EndPoint] ' + cURL + cEndPoint  + cCRLF + cRespJSON  + cCRLF + cJSONSend )

			SF2->(dbSetOrder(1))
			If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE))) .AND. RecLock("SF2",.F.)
				SF2->F2_ZZISISG := "S"
				SF2->( MsUnlock() )
			Else
				oUDLOGFONTE:Write( '[ENVIO_OK] Não encontrado SF2 / Não locked' + xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE) + ' ' + SF2->( IndexKey() ) )
			Endif
		End Transaction

	Else

		jBody		:= JsonObject():New()
		cRet 		:= jBody:fromJson(cRespJSON)
		cLog 		:= ''
		If ValType( cRet ) != 'U'
			cLog := 'JSON INVALIDO DA API'
		Else
			// cLog := "Falha ao tentar integrar Cancelamento da Nota fiscal "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" com sistema "+IIF(cPadrao_Integra == PADRAO_SISGR,"SISGR","VISION")+". Motivo detalhado abaixo: "  + cCRLF+ jBody['message'] + IIF(!Empty(SZD->ZD_MSGINTE),cCRLF+cCRLF+Replicate("=",20)+cCRLF,"")+AllTrim(SZD->ZD_MSGINTE)
			cLog := "Falha ao tentar integrar Cancelamento da Nota fiscal "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" com sistema "+IIF(cPadrao_Integra == PADRAO_SISGR,"SISGR","VISION")+". Motivo: " + jBody['message']
			If cPadrao_Integra == PADRAO_SISGR
				cLog += ' ' + cRespJSON
				// If ValType(jBody['errors']['nf_id']) == 'A' .AND. ValType(jBody['errors']['nf_id'][1]) == 'C' //erros é array
				// 	If jBody['errors']['nf_id'][1] == 'The nf id has already been taken.'
				// 		cLog += ' ' + jBody['errors']['nf_id'][1]
				// 	Endif
				// Endif
			Endif
		Endif	

		Begin Transaction
		//Atualiza base com erros
		If RecLock("SZD",.F.)
			SZD->ZD_MSGINTE := cLog
			SZD->( MsUnlock() )
		Endif

		oUDLOGFONTE:Write( '[ENVIO_ERR] ' + (cAlias)->F2_DOC + ' | ' + (cAlias)->F2_SERIE + ' [EndPoint] ' + cURL + cEndPoint  + cCRLF + cRespJSON  + cCRLF + cJSONSend )

		If cPadrao_Integra == PADRAO_VISION
			If jBody['message'] == "O Pedido não está Pendente."
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE))) .AND. RecLock("SF2",.F.)
					SF2->F2_ZZISISG := "S"
					SF2->( MsUnlock() )
				Else
					oUDLOGFONTE:Write( '[ENVIO_ERR] Não encontrado SF2 / Não locked: ' + xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE) + ' ' + SF2->( IndexKey() ) )
				Endif
			EndIf
		Else
			If ValType(jBody['errors']) == 'J' .AND.  ValType(jBody['errors']['nf_id']) == 'A' .AND. ValType(jBody['errors']['nf_id'][1]) == 'C' //erros é array
				If jBody['errors']['nf_id'][1] == 'The nf id has already been taken.'
					SF2->(dbSetOrder(1))
					If SF2->(dbSeek(xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE))) .AND. RecLock("SF2",.F.)
						SF2->F2_ZZISISG := "S"
						SF2->( MsUnlock() )
					Else
						oUDLOGFONTE:Write( '[ENVIO_ERR] Não encontrado SF2 / Não locked' + xFilial("SF2")+(cAlias)->(F2_DOC+F2_SERIE) + ' ' + SF2->( IndexKey() ) )
					Endif				
				Endif
			Endif
		EndIf

		End Transaction

	EndIf

	oUDLOGFONTE:Write("Final de processo de integração da NF "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" => "+TIME())
Return


/*/{Protheus.doc} INT_CAN_NF
Função genérica que realiza integração de cancelamento das NFs

@author		Joaquim Novaes Junior
@since		04/05/2021
@version 	P12
/*/
Static Function INT_CAN_NF(lJob,cAlias,aReqHead,cURL,cEndPoint,cPadrao_Integra,aTSS,cXml_Danfe)
	Local cJSONSend    := ""
	//Local bObject := {|| JsonObject():New()}
	//Local oRetorno   := Eval(bObject)
	//Local cDescription := ""
	//Local aAreaSM0 := SM0->(GetArea())
	//Local cCnpj_Emit := ""
	//Local nI := 0
	Local cQuery       := ""

	Default cXML       := ""
	Default cPDF_Danfe := ""



	If cPadrao_Integra == PADRAO_VISION
		cJSONSend := '{'
		cJSONSend += '	"codigoPedido": '+AllTrim(SZD->ZD_IDSISGR)+','
		If SZD->ZD_TIPODOC == 'S'
			cJSONSend += '  "tipo": "NFSe",'
		ElseIf SZD->ZD_TIPODOC == 'M'
			cJSONSend += '  "tipo": "NFe",'
		Else
			cJSONSend += '  "tipo": "FATURA",'
		EndIf
		cJSONSend += '	"justificativaCancelamento": "'+AllTrim(aTSS[1,1])+'",'
		cJSONSend += '	"protocoloCancelamento": "'+AllTrim(aTSS[1,2])+'",'
		//cJSONSend += '	"pdfNotaBase64": "'+RET_BASE64(cPDF_Danfe)+'",' //cJSONSend += '	"pdfNotaBase64": "{{ _.pdfNotaExemplo }}",'
		//SLEEP(1000)
		cJSONSend += '	"xmlCancelamentoBase64": "'+RET_BASE64(cXml_Danfe)+'",' //cJSONSend += '	"xmlNotaBase64": "{{ _.xmlNotaExemplo }}",'
		SLEEP(1000)
		cJSONSend += '	"codigoIntegracao": 1,'
		cJSONSend += '	"numeroProtocoloAutorizacao": "'+AllTrim(aTSS[1,2])+'",'
		cJSONSend += '	"numeroNotaFiscal": "'+(cAlias)->F2_DOC+'",'
		cJSONSend += '	"numeroRPS": "'+AllTrim(aTSS[1,3])+'",'
		cJSONSend += '	"modeloNotaFiscal": "'+AllTrim(aTSS[1,4])+'",'
		cJSONSend += '	"serieNotaFiscal": "'+(cAlias)->F2_SERIE+'",'
		cJSONSend += '	"especieNotaFiscal": "NF",'
		cJSONSend += '	"chaveAcesso": "'+AllTrim(aTSS[1,2])+'",'
		cJSONSend += '	"dataAutorizacao": "'+U_Format_Date(aTSS[1,5])+'T'+aTSS[1,6]+'"'
		cJSONSend += '}'
	EndIf

	cJSONSend := FWNoAccent(cJSONSend)
	//cJSONSend := EncodeUTF8(cJSONSend, "cp1252")
	cHeaderRet	:= ''
	cRespJSON   := HTTPQuote(cURL + cEndPoint , 'POST', "", EncodeUTF8(cJSONSend), , aReqHead, @cHeaderRet)
	cRespJSON	:= DecodeUTF8(cRespJSON)
	
	// oJson := FWRest():New(cURL)
	// oJson:SetPath(cEndPoint) //("/v2/groups")
	// oJson:SetPostParams(cJSONSend)

	//Atualização 2022.03.07. Eurai Rapelli - #79101 - ERRO INTEGRACAO PEDIDO VISION X PROTHEUS
	TCSetConn(0)
	If At('200 OK',cHeaderRet) > 0 .OR. At('201',cHeaderRet) > 0 .OR. At('204',cHeaderRet) > 0
		//Atualiza
		Begin Transaction

			cQuery := "UPDATE SF2 SET F2_ZZISISG = 'C'"
			cQuery += " FROM "+RetSqlName("SF2")+" SF2"
			cQuery += " WHERE"
			cQuery += " F2_FILIAL = '"+xFilial("SF2")+"' AND"
			cQuery += " F2_DOC = '"+(cAlias)->F2_DOC+"' AND"
			cQuery += " F2_SERIE = '"+(cAlias)->F2_SERIE+"' AND"
			cQuery += " SF2.D_E_L_E_T_ = '*'"
			//cQuery += " SF2.R_E_C_N_O_ = "+AllTrim(Str((cAlias)->RECNOSF2))

			TcSqlExec(cQuery)

		End Transaction

		
		oUDLOGFONTE:Write( '[CANC_OK] ' + (cAlias)->F2_DOC + ' | ' + (cAlias)->F2_SERIE + ' [EndPoint] ' + cURL + cEndPoint  + cCRLF + cRespJSON )

		If RecLock("SZD",.F.)
			SZD->ZD_MSGINTE := ''
			SZD->( MsUnlock() )
		Endif

	Else

		jBody		:= JsonObject():New()
		cRet 		:= jBody:fromJson(cRespJSON)
		cLog 		:= ''
		If ValType( cRet ) != 'U'
			cLog := 'JSON INVALIDO DA API'
		Else
			// cLog := "Falha ao tentar integrar Cancelamento da Nota fiscal "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" com sistema "+IIF(cPadrao_Integra == PADRAO_SISGR,"SISGR","VISION")+". Motivo detalhado abaixo: "  + cCRLF+ jBody['message'] + IIF(!Empty(SZD->ZD_MSGINTE),cCRLF+cCRLF+Replicate("=",20)+cCRLF,"")+AllTrim(SZD->ZD_MSGINTE)
			cLog := "Falha ao tentar integrar Cancelamento da Nota fiscal "+(cAlias)->F2_DOC+"/"+(cAlias)->F2_SERIE+" com sistema "+IIF(cPadrao_Integra == PADRAO_SISGR,"SISGR","VISION")+". Motivo: " + jBody['message']
		Endif	
		oUDLOGFONTE:Write( '[CANC_ERRO] ' + (cAlias)->F2_DOC + ' | ' + (cAlias)->F2_SERIE + ' [EndPoint] ' + cURL + cEndPoint  + cCRLF + cRespJSON )

		//Atualiza base com erros
		If RecLock("SZD",.F.)
			SZD->ZD_MSGINTE := cLog
			SZD->( MsUnlock() )
		Endif

		If jBody['message'] == 'O Pedido já está cancelado.'
		
			oUDLOGFONTE:Write( '[CANC_ERRO/JA CANCELADO] ' + ' ATUALIZADO SF2' )
		
			cQuery := "UPDATE SF2 SET F2_ZZISISG = 'C'"
			cQuery += " FROM "+RetSqlName("SF2")+" SF2"
			cQuery += " WHERE"
			cQuery += " 	F2_FILIAL = '"+xFilial("SF2")+"' AND"
			cQuery += " 	F2_DOC = '"+(cAlias)->F2_DOC+"' AND"
			cQuery += " 	F2_SERIE = '"+(cAlias)->F2_SERIE+"' AND"
			cQuery += " 	SF2.D_E_L_E_T_ = '*'"

			If TcSqlExec(cQuery) < 0
				oUDLOGFONTE:Write( '[CANC_ERRO/ERRO SQL] ' + TCSQLError() )
			Endif
			
		Endif

	EndIf
Return


Static Function ChkRet(cVal)
	Default cVal := ""
Return cVal


//-------------------------------------------------------------------
/*/{Protheus.doc} Format_Date

Retorna data no formato AAAA-MM-DD

@author	Joaquim Novaes Junior
@since	04/05/2021
@version P12

/*/
//-------------------------------------------------------------------

User Function Format_Date(cData)

	Local cData_Ret := SubStr(cData,1,4)+"-"+SubStr(cData,5,2)+"-"+SubStr(cData,7,2)
	Default cFormato := "AMD"
	If cFormato == "AMD"
		cData_Ret := SubStr(cData,1,4)+"-"+SubStr(cData,5,2)+"-"+SubStr(cData,7,2)
	ElseIf cFormato == "DMA"
		cData_Ret := SubStr(cData,7,2)+"-"+SubStr(cData,5,2)+"-"+SubStr(cData,1,4)
	Else
		cData_Ret := SubStr(cData,5,2)+"-"+SubStr(cData,7,2)+"-"+SubStr(cData,1,4)
	EndIf

Return(cData_Ret)


/*/{Protheus.doc} RET_QUERY
Função genérica que retorna string da query principal de seleção de
NFs

@author		Joaquim Novaes Junior
@since		07/10/2021
@version 	P12
/*/
Static Function RET_QUERY(cPadrao_Integra,cStatus_NF)
	Local cQuery := ""

	If cStatus_NF == NOTA_ATIVA
		cQuery := "SELECT DISTINCT F2_FILIAL,F2_ESPECIE,F2_DTLANC,F2_HORA,F2_DOC,F2_SERIE,F2_IDNF,F2_VALISS,F2_BASEISS,F2_VALPIS,F2_BASPIS,A1_CGC,"+Chr(13)+Chr(10)
		cQuery += " F2_VALCOFI,F2_BASCOFI,F2_VALCSLL,F2_BASCSLL,F2_VALIRRF,F2_BASEIRR,F2_VALINSS,F2_BASEINS,C5_ZZCODIN,F2_VALBRUT,F2_VALIPI,F2_BASEIPI,F2_VALICM,F2_BASEICM,ZD_CODINTE,SZD.R_E_C_N_O_ SZDRECNO"+Chr(13)+Chr(10)
		cQuery += " FROM "+RetSqlName("SF2")+" SF2 (NOLOCK)"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " D2_FILIAL = '"+xFilial("SD2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " D2_DOC = F2_DOC AND"+Chr(13)+Chr(10)
		cQuery += " D2_SERIE = F2_SERIE AND"+Chr(13)+Chr(10)
		cQuery += " D2_CLIENTE = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " D2_LOJA = F2_LOJA AND"+Chr(13)+Chr(10)
		cQuery += " SD2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " A1_FILIAL = '"+xFilial("SA1")+"' AND"+Chr(13)+Chr(10)
		cQuery += " A1_COD = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " A1_LOJA = F2_LOJA AND"+Chr(13)+Chr(10)
		cQuery += " SA1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND"+Chr(13)+Chr(10)
		cQuery += " C5_NUM = D2_PEDIDO AND"+Chr(13)+Chr(10)
		cQuery += " C5_ZZCODIN <> '' AND"+Chr(13)+Chr(10)
		cQuery += " SC5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SZD")+" SZD (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " ZD_FILIAL = '"+xFilial("SZD")+"' AND"+Chr(13)+Chr(10)
		cQuery += " ZD_CODINTE = C5_ZZCODIN AND"+Chr(13)+Chr(10)
		If cPadrao_Integra == PADRAO_SISGR
			cQuery += " ZD_SYSTEM IN ('','S') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_VISION
			cQuery += " ZD_SYSTEM IN ('','V') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_AMBITO
			cQuery += " ZD_SYSTEM IN ('A') AND"+Chr(13)+Chr(10)
		EndIf
		cQuery += " SZD.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " WHERE"+Chr(13)+Chr(10)
		cQuery += " F2_FILIAL = '"+xFilial("SF2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " F2_ZZISISG = '' AND"+Chr(13)+Chr(10)
		cQuery += " F2_ESPECIE = 'SPED' AND"+Chr(13)+Chr(10)
		cQuery += " SF2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " UNION"+Chr(13)+Chr(10)
		cQuery += " SELECT DISTINCT F2_FILIAL,F2_ESPECIE,CASE WHEN F2_DTLANC = '' THEN F2_EMINFE ELSE F2_DTLANC END F2_DTLANC,F2_HORA,F2_DOC,F2_SERIE,F2_IDNF,F2_VALISS,F2_BASEISS,F2_VALPIS,F2_BASPIS,'' A1_CGC,"+Chr(13)+Chr(10)
		cQuery += " F2_VALCOFI,F2_BASCOFI,F2_VALCSLL,F2_BASCSLL,F2_VALIRRF,F2_BASEIRR,F2_VALINSS,F2_BASEINS,C5_ZZCODIN,F2_VALBRUT,F2_VALIPI,F2_BASEIPI,F2_VALICM,F2_BASEICM,ZD_CODINTE,SZD.R_E_C_N_O_ SZDRECNO"+Chr(13)+Chr(10)
		cQuery += " FROM "+RetSqlName("SF2")+" SF2 (NOLOCK)"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " D2_FILIAL = '"+xFilial("SD2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " D2_DOC = F2_DOC AND"+Chr(13)+Chr(10)
		cQuery += " D2_SERIE = F2_SERIE AND"+Chr(13)+Chr(10)
		cQuery += " D2_CLIENTE = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " D2_LOJA = F2_LOJA AND"+Chr(13)+Chr(10)
		cQuery += " SD2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND"+Chr(13)+Chr(10)
		cQuery += " C5_NUM = D2_PEDIDO AND"+Chr(13)+Chr(10)
		cQuery += " C5_ZZCODIN <> '' AND"+Chr(13)+Chr(10)
		cQuery += " SC5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SZD")+" SZD (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " ZD_FILIAL = '"+xFilial("SZD")+"' AND"+Chr(13)+Chr(10)
		cQuery += " ZD_CODINTE = C5_ZZCODIN AND"+Chr(13)+Chr(10)
		If cPadrao_Integra == PADRAO_SISGR
			cQuery += " ZD_SYSTEM IN ('','S') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_VISION
			cQuery += " ZD_SYSTEM IN ('','V') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_AMBITO
			cQuery += " ZD_SYSTEM IN ('A') AND"+Chr(13)+Chr(10)
		EndIf
		cQuery += " SZD.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " WHERE"+Chr(13)+Chr(10)
		cQuery += " F2_FILIAL = '"+xFilial("SF2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " F2_ZZISISG = '' AND"+Chr(13)+Chr(10)
		cQuery += " F2_ESPECIE = 'RPS' AND"+Chr(13)+Chr(10)
		cQuery += " SF2.D_E_L_E_T_ = ''"
		If cPadrao_Integra == PADRAO_SISGR
			cQuery += " UNION" + cCRLF
			cQuery += " SELECT DISTINCT F2_FILIAL,F2_ESPECIE,F2_DTLANC,F2_HORA,F2_DOC,F2_SERIE,F2_IDNF,F2_VALISS,F2_BASEISS,F2_VALPIS,F2_BASPIS,A1_CGC," + cCRLF
			cQuery += " F2_VALCOFI,F2_BASCOFI,F2_VALCSLL,F2_BASCSLL,F2_VALIRRF,F2_BASEIRR,F2_VALINSS,F2_BASEINS,C5_ZZCODIN,F2_VALBRUT,F2_VALIPI,F2_BASEIPI,F2_VALICM,F2_BASEICM,ZD_CODINTE,SZD.R_E_C_N_O_ SZDRECNO" + cCRLF
			cQuery += " FROM "+RetSqlName("SF2")+" SF2 (NOLOCK)" + cCRLF
			cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 (NOLOCK) ON" + cCRLF
			cQuery += " D2_FILIAL = '"+xFilial("SD2")+"' AND" + cCRLF
			cQuery += " D2_DOC = F2_DOC AND" + cCRLF
			cQuery += " D2_SERIE = F2_SERIE AND" + cCRLF
			cQuery += " D2_CLIENTE = F2_CLIENTE AND" + cCRLF
			cQuery += " D2_LOJA = F2_LOJA AND" + cCRLF
			cQuery += " SD2.D_E_L_E_T_ = ''" + cCRLF
			cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 (NOLOCK) ON" + cCRLF
			cQuery += " A1_FILIAL = '"+xFilial("SA1")+"' AND" + cCRLF
			cQuery += " A1_COD = F2_CLIENTE AND" + cCRLF
			cQuery += " A1_LOJA = F2_LOJA AND" + cCRLF
			cQuery += " SA1.D_E_L_E_T_ = ''" + cCRLF
			cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK) ON" + cCRLF
			cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND" + cCRLF
			cQuery += " C5_NUM = D2_PEDIDO AND" + cCRLF
			cQuery += " C5_ZZCODIN <> '' AND" + cCRLF
			cQuery += " SC5.D_E_L_E_T_ = ''" + cCRLF
			cQuery += " INNER JOIN "+RetSqlName("SZD")+" SZD (NOLOCK) ON" + cCRLF
			cQuery += " ZD_FILIAL = '"+xFilial("SZD")+"' AND" + cCRLF
			cQuery += " ZD_CODINTE = C5_ZZCODIN AND" + cCRLF
			cQuery += " SZD.D_E_L_E_T_ = ''" + cCRLF
			cQuery += " WHERE" + cCRLF
			cQuery += " F2_FILIAL = '"+xFilial("SF2")+"' AND" + cCRLF
			cQuery += " F2_ZZISISG = '' AND" + cCRLF
			cQuery += " F2_SERIE = 'F' AND" + cCRLF
			// cQuery += " F2_DOC = '000000638' AND" + cCRLF //HACk
			cQuery += " SF2.D_E_L_E_T_ = ''" + cCRLF
		EndIf
	Else
		cQuery += " SELECT DISTINCT F2_DOC,F2_SERIE,F2_TIPO,F2_EMISSAO,F2_HORA,F2_ESPECIE,A1_CGC,"+Chr(13)+Chr(10)
		cQuery += " SF2.R_E_C_N_O_ RECNOSF2,SZD.R_E_C_N_O_ SZDRECNO"+Chr(13)+Chr(10)
		cQuery += " FROM "+RetSqlName("SF2")+" SF2 (NOLOCK)"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " A1_FILIAL = '"+xFilial("SA1")+"' AND"+Chr(13)+Chr(10)
		cQuery += " A1_COD = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " A1_LOJA = F2_LOJA "+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SD2")+" SD2 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " D2_FILIAL = '"+xFilial("SD2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " D2_DOC = F2_DOC AND"+Chr(13)+Chr(10)
		cQuery += " D2_SERIE = F2_SERIE AND"+Chr(13)+Chr(10)
		cQuery += " D2_CLIENTE = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " D2_LOJA = F2_LOJA AND"+Chr(13)+Chr(10)
		cQuery += " SD2.D_E_L_E_T_ = '*'"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " C5_FILIAL = '"+xFilial("SC5")+"' AND"+Chr(13)+Chr(10)
		cQuery += " C5_NUM = D2_PEDIDO AND"+Chr(13)+Chr(10)
		cQuery += " C5_ZZCODIN <> '' AND"+Chr(13)+Chr(10)
		cQuery += " C5_NUM NOT IN ("+Chr(13)+Chr(10)
		cQuery += " 	SELECT D2_PEDIDO"+Chr(13)+Chr(10)
		cQuery += " 	FROM "+RetSqlName("SD2")+" SD2 (NOLOCK)"+Chr(13)+Chr(10)
		cQuery += " 	WHERE"+Chr(13)+Chr(10)
		cQuery += " 	D2_FILIAL = '"+xFilial("SD2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " 	D2_PEDIDO = C5_NUM AND"+Chr(13)+Chr(10)
		cQuery += " 	D2_CLIENTE = F2_CLIENTE AND"+Chr(13)+Chr(10)
		cQuery += " 	D2_LOJA     = F2_LOJA AND"+Chr(13)+Chr(10)
		cQuery += " 	SD2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " ) "+Chr(13)+Chr(10)
		//cQuery += " SC5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " INNER JOIN "+RetSqlName("SZD")+" SZD (NOLOCK) ON"+Chr(13)+Chr(10)
		cQuery += " ZD_FILIAL = '"+xFilial("SZD")+"' AND"+Chr(13)+Chr(10)
		If cPadrao_Integra == PADRAO_SISGR
			cQuery += " ZD_SYSTEM IN ('','S') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_VISION
			cQuery += " ZD_SYSTEM IN ('','V') AND"+Chr(13)+Chr(10)
		ElseIf cPadrao_Integra == PADRAO_AMBITO
			cQuery += " ZD_SYSTEM IN ('A') AND"+Chr(13)+Chr(10)
		EndIf
		cQuery += " ZD_CODINTE = C5_ZZCODIN"+Chr(13)+Chr(10)
		//cQuery += " SZD.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += " WHERE"+Chr(13)+Chr(10)
		cQuery += " F2_FILIAL = '"+xFilial("SF2")+"' AND"+Chr(13)+Chr(10)
		cQuery += " F2_ESPECIE IN ('RPS','SPED') AND"+Chr(13)+Chr(10)
		cQuery += " F2_ZZISISG <> 'C' AND"+Chr(13)+Chr(10)
		cQuery += " SF2.D_E_L_E_T_ = '*'"
	EndIf

Return(cQuery)



Static Function RET_BASE64(cFile)
Local fHdl		:= 00
Local nLen		:= 00
Local cBody		:= ''
Local cEncode64	:= ''

Begin Sequence

fHdl := fOpen(cFile,FO_READ,,.F.)
if fHdl == -1
	oUDLOGFONTE:Write( "Problema em abrir o arquivo: " + cFile )
	If !lJob
   		MsgStop( "Problema em abrir o arquivo: " + cFile, 'AMINFSISGR' )
	Endif
	Break
endif
nLen := fSeek(fHdl,0,FS_END)
fSeek(fhdl, 0)
fRead(fHdl, @cBody, nLen)
fClose(fHdl)
cEncode64 := Encode64(cBody,Nil,.F.,.F.)

End Sequence

Return( cEncode64 )

	// Local cDir_Local := "\dirdoc\temp\"
	// Local cNome_File := cFile
	// Local cFile_64	 := ""

	// Do While At("\",cNome_File) > 0
	// 	cNome_File := SubStr(cNome_File,At("\",cNome_File)+1)
	// EndDo

	// If !lIsDir(cDir_Local)
	// 	MakeDir(cDir_Local,,.F.)
	// EndIf

	// If File(cDir_Local+cNome_File)
	// 	Ferase(cDir_Local+cNome_File)
	// EndIf

	// __CopyFile(cFile,cDir_Local+cNome_File)

	// If File(cDir_Local+cNome_File)


	// 	cFile_64 := Encode64( , cDir_Local+cNome_File,.F.,.F.)
	// EndIf

	// Ferase(cDir_Local+cNome_File)

// Return(cFile_64)

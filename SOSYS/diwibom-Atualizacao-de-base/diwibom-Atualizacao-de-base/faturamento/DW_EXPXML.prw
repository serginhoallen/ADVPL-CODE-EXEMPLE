
//Função para localizar e gerar arquivos xml das notas eletronicas para enviar como anexo por e-mail.
User Function DW_EXPXML()
	
	Local cQuery := ""
	Local aRet   := {}
	Local cAviso		:= ""
	Local cErro		:= ""
	Local nCount		:= 0
	Private cLocExp     := "\exp_xml\
	Private cArqName    := ""
	Private aRelat   := {}
	//nCaminho:="\\srv-01\TOTVS\ERP\Protheus11\Protheus_Data"
	nCaminho:="\\srv-01\TOTVS\ERP\Protheus12\Protheus_Data"
	cPerg := 'DW_EXPXML'
	_validPerg()
	
	If Pergunte(cPerg,.T.)
		
		cQuery := "select DISTINCT D2_EMISSAO, D2_SERIE, D2_DOC, D2_CLIENTE, D2_LOJA , '' as F2_CTRBONI ,"
		cQuery += " '' as F2_DESPROM, A1_GRPVEN , C5_TABELA, A1_CGC, A1_NOME  "
		cQuery += " From "+RetSqlName("SC5")+" SC5, "+RetSqlName("SD2")+" SD2 , "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SF4")+" SF4 "
		cQuery += " where SC5.D_E_L_E_T_ = ' ' "
		cQuery += " and SD2.D_E_L_E_T_ = ' ' "
		cQuery += " and SA1.D_E_L_E_T_ = ' ' "
		cQuery += " and SF4.D_E_L_E_T_ = ' ' "
		//cQuery += " and C5_TABELA = '"+Alltrim(Getmv("DW_TABTTS"))+"'  "
		if !Empty(mv_par11)
			cQuery += " and C5_TABELA = '"+mv_par11+"'  "
		Endif
		cQuery += " and C5_NUM = D2_PEDIDO "
		cQuery += " and F4_CODIGO = D2_TES and F4_FILIAL = D2_FILIAL
		cQuery += " and F4_DUPLIC = 'S' "//20150409 - somente duplicata
		cQuery += " and A1_COD = D2_CLIENTE and A1_LOJA = D2_LOJA "
		cQuery += " and D2_DOC BETWEEN '"+mv_par01+"' and '"+mv_par02+"' "
		cQuery += " and D2_SERIE BETWEEN '"+mv_par03+"'  and '"+mv_par04+"' "
		cQuery += " and D2_EMISSAO BETWEEN '"+DTOS(mv_par05)+"' and '"+DTOS(mv_par06)+"' "
		cQuery += " and SA1.A1_GRPVEN BETWEEN '"+mv_par09+"' and '"+mv_par10+"' "
		cQuery += " and D2_COD <>  '999935' "
		
		If mv_par08 == 2
			cQuery += " UNION ALL "
			
			cQuery += " select F2_EMISSAO, F2_SERIE, F2_DOC,  F2_CLIENTE, F2_LOJA , F2_CTRBONI,"
			cQuery += " F2_DESPROM, A1_GRPVEN , ' ' As C5_TABELA ,  A1_CGC , A1_NOME"
			cQuery += " from " + RetSQLName ("SF2") + " SF2 , " + RetSQLName ("SA1") + " SA1 "
			cQuery += " where SF2.D_E_L_E_T_ = '' "
			cQuery += " and SA1.D_E_L_E_T_ = '' "
			cQuery += " and (SF2.F2_CTRBONI <> ' ' or SF2.F2_DESPROM = 'S') "
			cQuery += " and A1_COD = F2_CLIENTE and A1_LOJA = F2_LOJA "
			cQuery += " and SF2.F2_DOC BETWEEN '"+mv_par01+"' and '"+mv_par02+"' "
			cQuery += " and SF2.F2_SERIE BETWEEN '"+mv_par03+"'  and '"+mv_par04+"' "
			cQuery += " and SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par05)+"' and '"+DTOS(mv_par06)+"' "
			cQuery += " and SA1.A1_GRPVEN BETWEEN '"+mv_par09+"' and '"+mv_par10+"' "
		Endif
		
		cQuery += " order by 1, 3 "
		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TTS",.F.,.F.)
		
		While !TTS->(Eof())
			
			If mv_par08 == 2
				if !Empty(TTS->F2_CTRBONI) .and.  FBuscaCPO("SZR",1,xFilial("SZR")+TTS->F2_CTRBONI, "ZR_PARTDT") == 100 //contrato 100% diwibom, não manda
					TTS->(DbSkip())
				Endif
			Endif
			
			//aRet := U_ExportXML(xFilial("SD2") , TTS->D2_SERIE , TTS->D2_DOC , TTS->D2_CLIENTE , TTS->D2_LOJA)
			
			aRet := U_ExportAss(xFilial("SD2") , TTS->D2_SERIE , TTS->D2_DOC , TTS->D2_CLIENTE , TTS->D2_LOJA, TTS->A1_CGC, TTS->D2_EMISSAO)
			
			aRegNt := {STOD(TTS->D2_EMISSAO), ;
						TTS->D2_SERIE, ;
						TTS->D2_DOC, ;
						TTS->D2_CLIENTE, ;
						TTS->D2_LOJA, ;
						TTS->A1_NOME,;
						FBuscaCpo("SE1", 2,xFilial("SE1")+TTS->D2_CLIENTE+TTS->D2_LOJA+TTS->D2_SERIE+TTS->D2_DOC, "E1_VENCREA"),;
						TTS->C5_TABELA} 
				
			If Len(aRet) > 0 .and. !Empty(aRet[2]) //Encontrou
				
				aADD(aRegNt, "Sim")
				//cia pasta temporária para gravar
				MakeDir(cLocExp)
				cArqName := aRet[2]
				_nHdl = fCreate(cLocExp+cArqName, 0)
				fWrite(_nHdl, aRet[1])
				fClose(_nHdl)
				
				nCount++
				
				If mv_par12== 2 .OR. mv_par12 == 1
					If !Empty(mv_par07)
						U_TSendMail(mv_par07,""   , "Xml Nf-e "+  TTS->D2_SERIE + TTS->D2_DOC, ;
							"Segue em anexo xml referente a nf-e "+  TTS->D2_SERIE + TTS->D2_DOC,/*Porta*/ , cLocExp+cArqName)
					Else
						MsgAlert("E-mail de destino não informado", "E-mail")
					Endif	
				Endif
				
				if mv_par12== 3 .OR. mv_par12 == 1
					if  !Empty(mv_par13)
						//Winexec("cmd /c copy " + nCaminho+ cLocExp+cArqName + " " + alltrim(mv_par13))
						CPYS2T(cLocExp+cArqName,alltrim(mv_par13), .F.)
					else
						MsgAlert("Caminho para salvar arquivo não definido nos parâmetros", "Caminho")
					endif
				endif
				
				
			Else
				aADD(aRegNt, "Nao")
				MsgAlert("Problemas ao recuperar xml da nota "+TTS->D2_DOC, "Xml")
			Endif
			
			//registra numero da nota no array de controle
			aadd(aRelat , aRegNt)
				
				
			TTS->(DbSkip())
		Enddo
		
		
		//MsgInfo("Processo finalizado, "+ alltrim(str(nCount)) +" e-mails enviados.", "Concluido")
		If MsgYesNo("Processo finalizado, "+ alltrim(str(nCount)) +" xmls exportados. Deseja imprimir relatório?", "Concluido")
			U_DW_REXPXML(@aRelat)
		Endif
		
		TTS->(DbCloseArea())
	Endif
	
	
	
Return

User Function ExportAss(_cFilial, _cSerie, _cNota, _cCliFor, _cLoja, _cCnpj, _dEmissao)
	
	
	//Static Function SpedPExp(cIdEnt,cSerie,cNotaIni,cNotaFim,cDirDest,lEnd, dDataDe,dDataAte,cCnpjDIni,cCnpjDFim)
	
	Local aDeleta  := {}
	Local nHandle  := 0
	Local cURL     := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cChvNFe  := ""
	Local cDestino := ""
	Local cDrive   := ""
	Local cModelo  := ""
	Local cPrefixo := ""
	Local cCNPJDEST := Space(14)
	Local cNFes     := ""
	Local cXmlInut  := ""
	Local cAnoInut  := ""
	Local cAnoInut1 := ""
	Local nX        := 0
	Local oWS
	Local oRetorno
	Local oXML
	Local lOk      := .F.
	Local lFlush   := .T.
	Local lFinal   := .F.
	Local aXml     := {"",""}
	Local cAviso		:= ""
	Local cErro		:= ""
	
	cIdEnt := GetIdEnt()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia processamento                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN        := "TOTVS"
	oWS:cID_ENT           := cIdEnt
	oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:cIdInicial        := _cSerie+_cNota
	oWS:cIdFinal          := _cSerie+_cNota
	oWS:dDataDe           := STOD(_dEmissao)
	oWS:dDataAte          := STOD(_dEmissao)+1
	oWS:cCNPJDESTInicial  := _cCnpj
	oWS:cCNPJDESTFinal    := _cCnpj
	oWS:nDiasparaExclusao := 0
	lOk := oWS:RETORNAFX()
	oRetorno := oWS:oWsRetornaFxResult
	
	If lOk
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exporta as notas                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nX := 1 To Len(oRetorno:OWSNOTAS:OWSNFES3)
			
			oXml := oRetorno:OWSNOTAS:OWSNFES3[nX]
			
			oXmlExp   := XmlParser(oRetorno:OWSNOTAS:OWSNFES3[nX]:OWSNFE:CXML,"","","")
			
			If Type("oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ")<>"U"
				cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ:TEXT)
			ElseIF Type("oXmlExp:_NFE:_INFNFE:_DEST:_CPF")<>"U"
				cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CPF:TEXT)
			Else
				cCNPJDEST := ""
			EndIf
			
			If !Empty(oXml:oWSNFe:cProtocolo)
				cNotaIni := oXml:cID
				//20180111 - cChvNFe  := SpedNfeId(oXml:oWSNFe:cXML,"Id")
				cChvNFe  := NfeIdSPED(oXml:oWSNFe:cXML,"Id")
				cModelo := cChvNFe
				cModelo := StrTran(cModelo,"NFe","")
				cModelo := StrTran(cModelo,"CTe","")
				cModelo := SubStr(cModelo,21,02)
				
				Do Case
				Case cModelo == "57"
					cPrefixo := "CTe"
				OtherWise
					cPrefixo := "NFe"
				EndCase
				
				aXml[2] := SubStr(cChvNFe,4,44)+"-"+cPrefixo+".xml"
				
				
				oNFeRet2	:= XmlParser(AllTrim(oXml:oWSNFe:cXMLPROT),"_",@cAviso,@cErro)
				_cVerNt :=  StrTran(Alltrim(oNFeRet2:_PROTNFE:_VERSAO:TEXT),'"','')
				
				aXml[1] :='<?xml version="1.0" encoding="UTF-8"?>'
				aXml[1] += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="'+_cVerNt+'">'
				aXml[1] += AllTrim(oXml:oWSNFe:cXML)
				aXml[1] += AllTrim(oXml:oWSNFe:cXMLPROT)
				aXml[1] +='</nfeProc>'	
				
				
				
				
			EndIf
			
			
		Next nX
		
	Else
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		lFinal := .T.
	EndIf
	
Return aXml


User Function ExportXML(_cFilial, _cSerie, _cNota, _cCliFor, _cLoja)
	
	Local aArea      := GetArea()
	Local aNotas     := {}
	Local aXML       := {}
	Local cModalidade := ""
	
	
	cIdEnt := GetIdEnt()
	
	DbSelectArea("SF3")
	DbSetOrder(5)//F3_FILIAL+F3_SERIE+F3_NFISCAL+F3_CLIEFOR+F3_LOJA+F3_IDENTF
	If DbSeek(_cFilial+_cSerie+_cNota+_cCliFor+_cLoja) .and. !Empty(cIdEnt)
		
		aadd(aNotas,{})
		aadd(Atail(aNotas),.F.)
		aadd(Atail(aNotas),IIF(SF3->F3_CFO<"5","E","S"))
		aadd(Atail(aNotas),SF3->F3_ENTRADA)
		aadd(Atail(aNotas),SF3->F3_SERIE)
		aadd(Atail(aNotas),SF3->F3_NFISCAL)
		aadd(Atail(aNotas),SF3->F3_CLIEFOR)
		aadd(Atail(aNotas),SF3->F3_LOJA)
		
		aAreaSF3 := SF3->(GetArea())
		aXml := GetXML(cIdEnt,aNotas,@cModalidade)
		
	Else
		MsgAlert("Identidade não encontrada!")
	Endif
	
Return aXml


Static Function GetXML(cIdEnt,aIdNFe,cModalidade)
	
	Local aRetorno		:= {}
	Local aDados		:= {}
	
	Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://localhost:8080/sped"),250)
	Local cModel		:= "55"
	
	
	Local nZ			:= 0
	Local nCount		:= 0
	
	Local oWS
	
	
	
	
	If Empty(cModalidade)
		
		oWS := WsSpedCfgNFe():New()
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:nModalidade:= 0
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cModelo    := cModel
		If oWS:CFGModalidade()
			cModalidade    := SubStr(oWS:cCfgModalidadeResult,1,1)
		Else
			cModalidade    := ""
		EndIf
		
	EndIf
	
	oWs := nil
	
	For nZ := 1 To len(aIdNfe)
		
		nCount++
		
		aDados := executeRetorna( aIdNfe[nZ], cIdEnt )
		
		if ( nCount == 10 )
			delClassIntF()
			nCount := 0
		endif
		
		aAdd(aRetorno,aDados)
		
	Next nZ
	
Return(aRetorno)



Static Function GetIdEnt()
	
	Local aArea  := GetArea()
	Local cIdEnt := ""
	Local cURL   := PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local oWs
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsSPEDAdm():New()
	oWS:cUSERTOKEN := "TOTVS"
	
	oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
	oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
	oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
	oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM
	oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
	oWS:oWSEMPRESA:cFANTASIA   := SM0->M0_NOME
	oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
	oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
	oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
	oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
	oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
	oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
	oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
	oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
	oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
	oWS:oWSEMPRESA:cCEP_CP     := Nil
	oWS:oWSEMPRESA:cCP         := Nil
	oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
	oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
	oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
	oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
	oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
	oWS:oWSEMPRESA:dDTRE       := SM0->M0_DTRE
	oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
	oWS:oWSEMPRESA:cINDSITESP  := ""
	oWS:oWSEMPRESA:cID_MATRIZ  := ""
	oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
	oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
	If oWs:ADMEMPRESAS()
		cIdEnt  := oWs:cADMEMPRESASRESULT
	Else
		Aviso("SPED",GetWscError(3),{"Ok"},3)
	EndIf
	
	RestArea(aArea)
Return(cIdEnt)

/*/{Protheus.doc} executeRetorna
Executa o retorna de notas

@author Henrique Brugugnoli
@since 17/01/2013
@version 1.0

@return aRetorno   Array com os dados da nota
/*/
//-----------------------------------------------------------------------
static function executeRetorna( aNfe, cIdEnt )

	
	Local aExecute		:= {}
	Local aFalta		:= {}
	Local aResposta		:= {}
	Local aRetorno		:= {}
	Local aDados		:= {}
	Local aIdNfe		:= {}
	
	Local cAviso		:= ""
	Local cDHRecbto		:= ""
	Local cDtHrRec		:= ""
	Local cDtHrRec1		:= ""
	Local cErro			:= ""
	Local cModTrans		:= ""
	Local cProtDPEC		:= ""
	Local cProtocolo	:= ""
	Local cRetDPEC		:= ""
	Local cRetorno		:= ""
	Local cCodRetNFE	:= ""
	Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://localhost:8080/sped"),250)
	Local cModel		:= "55"
	
	Local dDtRecib		:= CToD("")
	
	Local lFlag			:= .T.
	
	Local nDtHrRec1		:= 0
	Local nL			:= 0
	Local nX			:= 0
	Local nY			:= 0
	Local nZ			:= 1
	Local nCount		:= 0
	Local nLenNFe
	Local nLenWS
	
	Local oWS
	
	Private oDHRecbto
	Private oNFeRet
	
	aAdd(aIdNfe,aNfe)
	
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN        := "TOTVS"
	oWS:cID_ENT           := cIdEnt
	oWS:nDIASPARAEXCLUSAO := 0
	oWS:_URL 			  := AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:oWSNFEID          := NFESBRA_NFES2():New()
	oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
	
	aadd(aRetorno,{"","",aIdNfe[nZ][4]+aIdNfe[nZ][5],"","","",CToD(""),"",""})
	
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nZ][4]+aIdNfe[nZ][5]
	
	If oWS:RETORNANOTASNX()
		If Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5) > 0
			For nX := 1 To Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5)
				cRetorno        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXML
				cProtocolo      := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CPROTOCOLO
				cDHRecbto  		:= oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXMLPROT
				oNFeRet			:= XmlParser(cRetorno,"_",@cAviso,@cErro)
				cModTrans		:= IIf(Type("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT") <> "U",IIf (!Empty("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT"),oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT,1),1)
				If ValType(oWs:OWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:OWSDPEC)=="O"
					cRetDPEC        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CXML
					cProtDPEC       := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CPROTOCOLO
				EndIf
				
				//Tratamento para gravar a hora da transmissao da NFe
				If !Empty(cProtocolo)
					oDHRecbto		:= XmlParser(cDHRecbto,"","","")
					cDtHrRec		:= IIf(Type("oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT")<>"U",oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT,"")
					nDtHrRec1		:= RAT("T",cDtHrRec)
					
					If nDtHrRec1 <> 0
						cDtHrRec1   :=	SubStr(cDtHrRec,nDtHrRec1+1)
						dDtRecib	:=	SToD(StrTran(SubStr(cDtHrRec,1,AT("T",cDtHrRec)-1),"-",""))
					EndIf
					dbSelectArea("SF2")
					dbSetOrder(1)
					If MsSeek(xFilial("SF2")+aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6]+aIdNFe[nZ][7])
						If SF2->(FieldPos("F2_HORA"))<>0 .And. Empty(SF2->F2_HORA)
							RecLock("SF2")
							SF2->F2_HORA := cDtHrRec1
							MsUnlock()
						EndIf
					EndIf
					dbSelectArea("SF1")
					dbSetOrder(1)
					If MsSeek(xFilial("SF1")+aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6]+aIdNFe[nZ][7])
						If SF1->(FieldPos("F1_HORA"))<>0 .And. Empty(SF1->F1_HORA)
							RecLock("SF1")
							SF1->F1_HORA := cDtHrRec1
							MsUnlock()
						EndIf
					EndIf
				EndIf
				nY := aScan(aIdNfe,{|x| x[4]+x[5] == SubStr(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:CID,1,Len(x[4]+x[5]))})
				oWS:cIdInicial    := aIdNfe[nZ][4]+aIdNfe[nZ][5]
				oWS:cIdFinal      := aIdNfe[nZ][4]+aIdNfe[nZ][5]
				If oWS:MONITORFAIXA()
					cCodRetNFE := oWS:oWsMonitorFaixaResult:OWSMONITORNFE[1]:OWSERRO:OWSLOTENFE[1]:CCODRETNFE
				EndIf
				If nY > 0
					aRetorno[nY][1] := cProtocolo
					aRetorno[nY][2] := cRetorno
					aRetorno[nY][4] := cRetDPEC
					aRetorno[nY][5] := cProtDPEC
					aRetorno[nY][6] := cDtHrRec1
					aRetorno[nY][7] := dDtRecib
					aRetorno[nY][8] := cModTrans
					aRetorno[nY][9] := cCodRetNFE
					
					//aadd(aResposta,aIdNfe[nY])
				EndIf
				cRetDPEC := ""
				cProtDPEC:= ""
			Next nX
			/*For nX := 1 To Len(aIdNfe)
			If aScan(aResposta,{|x| x[4] == aIdNfe[nX,04] .And. x[5] == aIdNfe[nX,05] })==0
				
				conout("Falta")
				conout(aIdNfe[nX][4]+" - "+aIdNfe[nX][5])
				aadd(aFalta,aIdNfe[nX])
			EndIf
		Next nX
		If Len(aFalta)>0
			aExecute := GetXML(cIdEnt,aFalta,@cModalidade)
		Else
			aExecute := {}
		EndIf*/
		/*For nX := 1 To Len(aExecute)
		nY := aScan(aRetorno,{|x| x[3] == aExecute[nX][03]})
		If nY == 0
			aadd(aRetorno,{aExecute[nX][01],aExecute[nX][02],aExecute[nX][03]})
		Else
			aRetorno[nY][01] := aExecute[nX][01]
			aRetorno[nY][02] := aExecute[nX][02]
		EndIf
	Next nX*/
EndIf
Else
	Aviso("DANFE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
EndIf

oWS       := Nil
oDHRecbto := Nil
oNFeRet   := Nil

return aRetorno[len(aRetorno)]




User Function DW_REXPXML(aDados)
	
	oReport := ReportDef(aDados)
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef(aDados)
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório de Notas Enviadas'
	Local oSection1
	
	oReport := TReport():New("DW_REXPXML",cTitulo,,{|oReport| PrintReport(oReport,@aDados)},'Relatório de Notas Enviadas.')
	
	oReport:SetPortrait()
	oReport:ShowHeader()
	
	oSection1 := TRSection():New(oReport,'Relatório de Notas Enviadas',{""},)
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"EMISSAO", 		" ","Emissao"  , ""    ,20,/*lPixel*/,{|| aDados[z,1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"SERIE"  , 		" ","Serie"    , ""    ,20,/*lPixel*/,{|| aDados[z,2]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"DOC"    , 		" ","Documento", ""    ,20,/*lPixel*/,{|| aDados[z,3]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"CLIENTE", 	    " ","Cliente"  , ""    ,20,/*lPixel*/,{|| aDados[z,4]   },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"LOJA"   ,     	" ","Loja"     , ""    ,20,/*lPixel*/,{|| aDados[z,5]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"NOME"   ,     	" ","Nome"     , ""    ,50,/*lPixel*/,{|| aDados[z,6]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"VENC"   ,     	" ","Vencimento", ""    ,30,/*lPixel*/,{|| aDados[z,7]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"TABELA"   ,     	" ","Tabela", ""    ,10,/*lPixel*/,{|| aDados[z,8]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"OK"   ,     	" ","Gerado", ""    ,6,/*lPixel*/,{|| aDados[z,9]	},"LEFT",,,,,,,,.T.)
	
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport, aDados)
	
	Local aVend 	:= {}
	Local aInd 		:= {}
	Local oSection1 := oReport:Section(1)
	
	oReport:SetTitle("Relatório de Notas Enviadas - Periodo de "+ Dtoc(mv_par05) +" até " + Dtoc(mv_par06) )
	
	oSection1:Init()
	For z:= 1 to len(aDados)
		
		/*oSection1:Cell("EMISSAO"):SetBlock({|| aDados[z,1] })
		oSection1:Cell("SERIE"):SetBlock({|| aDados[z,2] })
		oSection1:Cell("DOC"):SetBlock({|| aDados[z,3] })
		oSection1:Cell("CLIENTE"):SetBlock({|| aDados[z,4] })
		oSection1:Cell("LOJA"):SetBlock({|| aDados[z,5] })
		oSection1:Cell("NOME"):SetBlock({|| aDados[z,6] })
		*/
		
		oSection1:PrintLine()
		
	Next
	
	oReport:SkipLine(1)
	oReport:ThinLine()
	oReport:PrintText("Total de notas enviadas: "+ alltrim(str(len(aDados))))
	
	oSection1:Finish()
	
Return




Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Nota de             ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate            ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Serie de            ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Serie ate           ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {05, "Emissao de          ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {06, "Emissao ate         ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {07, "E-mail a enviar     ?", "C", 30, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {08, "Apenas TTS?         ?", "C", 30, 0,  "",   "   ", {"Sim", "Nao"},                           ""})
	aadd (_aRegsPerg, {09, "Grupo Cliente de    ?", "C", 06, 0,  "",   "ACY", {},                           ""})
	aadd (_aRegsPerg, {10, "Grupo Cliente Ate   ?", "C", 06, 0,  "",   "ACY", {},                           ""})
	aadd (_aRegsPerg, {11, "Cod Tabela TTS      ?", "C", 03, 0,  "",   "DA0", {},                           ""})
	aadd (_aRegsPerg, {12, "Opções de envio     :", "C", 30, 0,  "",   "   ", {"Email + Salvar", "Email", "Salvar"},                           ""})
	aadd (_aRegsPerg, {13, "Caminho para salvar :", "C", 30, 0,  "",   "   ", {},                           ""})
	U_ValPerg (cPerg, _aRegsPerg)
Return
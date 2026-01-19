#include 'protheus.ch'
#include 'parmtype.ch'

user function DW_C00()

	Private cCadastro:= OemToAnsi("Manifestação de Destinatário")

	Private aRotina := { {"Pesquisar"  , "AxPesqui", 0, 1},;
	{"Visualizar" , "AxVisual", 0, 2},;
	{"Incluir"    , "AxInclui", 0, 3},;
	{"Alterar"    , "AxAltera", 0, 4},;
	{"Download"    , "U_DWNFE001()", 0, 4}  }

	MBrowse(06,01,60,150,"C00")

	//Restaura a Integridade da Rotina
	DbSelectArea("C00")
	DbSetOrder(1)
	DbClearFilter()

Return(.T.)



User Function DWNFE001()


	Local aArea		:= GetArea()
	Local aPerg		:= {}	
	Local aParam	:= {Space(3),Space(09),Space(09),Space(60)}
	Local aChaves	:= {}
	Local aXmlRet	:= {}

	Local cPaExpXml	:= SM0->M0_CODIGO+SM0->M0_CODFIL+"BxXml"
	Local cWhere	:= ""
	Local cAliasTemp:= GetNextAlias()
	Local cURL		:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cIdEnt	:= RetIdEnti()
	Local cAmbiente	:= ""
	Local cAviso	:= ""
	Local cHelp		:= ""

	Local lRet		:= .F.

	Local nX		:= 0
	Local nY		:= 0
	Local nZ		:= 0
	Local nW		:= 0
	Local nXAux		:= 0
	Local nQtdChv	:= 0

	aadd(aChaves,C00->C00_CHVNFE)

//If ReadyTss()
	oWs :=WSMANIFESTACAODESTINATARIO():New()
	oWs:cUserToken   := "TOTVS"
	oWs:cIDENT	     := cIdEnt
	oWs:cAMBIENTE	 := ""
	oWs:cVERSAO      := ""
	oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw" 
	oWs:CONFIGURARPARAMETROS()
	cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE 

	oWs:cUserToken   := "TOTVS"
	oWs:cIDENT	     := cIdEnt
	oWs:cAMBIENTE	 := cAmbiente

	oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"

	cAviso := "Retorno Download: "+ CRLF + CRLF + "Série  Número" + CRLF



	oWs:oWSDOCUMENTOS:oWSDOCUMENTO  := MANIFESTACAODESTINATARIO_ARRAYOFBAIXARDOCUMENTO():New()  


	aadd(oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO,MANIFESTACAODESTINATARIO_BAIXARDOCUMENTO():New())
	oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO[1]:CCHAVE := aChaves[1]




	If oWs:BAIXARXMLDOCUMENTOS()
		If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") <> "U"
			If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") == "A"
				aXmlRet := oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET
			Else 
				aXmlRet := {oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET}
			EndIf
		EndIF

		For nZ:=1 to Len(aXmlRet)
		
			oRet := aXmlRet[nZ]
			//lRet := GeraArq("download_xml",oRet)
			lRet := GeraArq("xmlnfe",oRet) //20170213 - Alterado o local do arquivo xml
			//If lRet
			 	cAviso += SubStr(oRet:CCHAVE,23,3)+ "    "+SubStr(oRet:CCHAVE,26,9) + CRLF
			 	cAviso += Alltrim(oRet:CCHVDESC) + CRLF
			//EndIf	
		Next
		//Processa({|| lRet := VerifProces(oRet,aXmlRet,aParam,@cAviso)},"Processando","Aguarde, exportando arquivos",.T.)

	EndIf

//Endif

msgalert(cAviso, "Retorno")
Return



Static Function GeraArq(cDest,oRetorno)

Local cDestino 	:= ""
Local cDrive   	:= ""
Local cNfeProt  := ""
Local cNfe		:= ""
Local cNfeProc	:= ""
Local cChave	:= ""
Local cNfeProtzi:= ""
Local cNfeZip	:= ""
Local cNfeProcZi:= ""

Local lRet		:= .F.

Local nHandle	:= 0

oRet := oRetorno

SplitPath(cDest,@cDrive,@cDestino,"","")
//cDestino := "\download_xml\"//cDrive+cDestino
cDestino := "\xmlnfe\"//20170213 Adaljan Amrques, alterado o diretório de destino do XML

If Type ("oRet:CCHAVE") <> "U" .and. !Empty(oRet:CCHAVE)
	cChave	:= oRet:CCHAVE
EndIf
If Type ("oRet:CCHVSTATUS") <> "U" .and. (!Empty(oRet:CCHVSTATUS) .and. ('140' $ oRet:CCHVSTATUS .or. '656' $ oRet:CCHVSTATUS))   //140: Download disponibilizado - 656:Consumo indevido (tras dos campos da SPED156)
	If Type ("oRet:CNFEPROTZIP") <> "U" .and. !Empty(oRet:CNFEPROTZIP)
		cNfeProtZi	:= oRet:CNFEPROTZIP
	EndIf
	If Type ("oRet:CNFEZIP") <> "U" .and. !Empty(oRet:CNFEZIP)
		cNfeZip	:= oRet:CNFEZIP
	EndIf
	If Type ("oRet:CNFEPROCZIP") <> "U" .and. !Empty(oRet:CNFEPROCZIP)
		cNfeProcZi	:= oRet:CNFEPROCZIP
	EndIf
EndIf	 

If !Empty(cChave)

	If !Empty(cNfeProtZi) .AND. !'<protNFe' $ cNfeProtZi
		cNfeProt := Decode64(cNfeProtZi)
		cNfeProt := Decode64(cNfeProtZi)
		nHandle  := FCreate(cDestino+cChave+"-"+"protNFe.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfeProt)
			FClose(nHandle)
			lRet	:= .T.
		EndIf	
	EndIf
	/*Inserido este If pois para os Estados diferentes de RS,o retorno não vem zipado e não é necessário dar o decode64*/
	If '<protNFe' $ cNfeProtZi
		nHandle  := FCreate(cDestino+cChave+"-"+"protNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeProtZi)
			FClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf		
	
	If !Empty(cNfeZip) .AND. !'<NFe' $ cNfeZip
		cNfe := Decode64(cNfeZip)
		cNfe := Decode64(cNfeZip)
		nHandle  := FCreate(cDestino+cChave+"-"+"NFeZip.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfe)
			FClose(nHandle)
			lRet	:= .T.          
		EndIf	
	EndIf
	/*Inserido este If pois para os Estados diferentes de RS,o retorno não vem zipado e não é necessário dar o decode64*/
	If '<NFe' $ cNfeZip
		nHandle  := FCreate(cDestino+cChave+"-"+"XmlNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeZip)
			FClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf
	If !Empty(cNfeProcZi)
		cNfeProc := Decode64(cNfeProcZi)
		cNfeProc := Decode64(cNfeProcZi)
		nHandle  := FCreate(cDestino+cChave+"-"+"procNFe.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfeProc)
			FClose(nHandle)
			lRet	:= .T.
		EndIf	
	EndIf
EndIf		

Return lRet  
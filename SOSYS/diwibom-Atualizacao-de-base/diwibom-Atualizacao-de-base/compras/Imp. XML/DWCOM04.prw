#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function DWCOM04()
	Local cJustific := "  " //Space(255) // VER QUAL A JUSTIFICATIVA
	Local lRet		:= .F. 
	Local cCbCpo 	:= "210210" // verificar qual o valor
	Local ALISTBOX  := {}
	Local aMontXml  := {}
	Local cRetorno	:= ""
	Local cLogRet   := " "
	Local cRetVal   := ""
	Local _cSerNfe  := ""
	Local _cNumINI  := ""
	Local _cNumFIM  := ""
	
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "C00"	
	
	// BUSCA AS NOTAS NÃO MANIFESTADAS
	_cQuery := " SELECT TOP 5 * FROM "+ RetSqlTab("C00") + " "
	_cQuery += " WHERE D_E_L_E_T_ = ''  AND C00_FILIAL='" + xFilial("C00") + "' "
	_cQuery += "   AND C00_BAIXAD <> '1' AND C00_DTEMI >= '" +DtoS(DaySub(Date(), 10))+"' "
	_cQuery += "   AND C00_SITDOC NOT IN ('2','3') "
	//_cQuery += "   AND C00_STATUS = '0' "
	_cQuery += " ORDER BY R_E_C_N_O_ "
	
 	DbUseARea(.t.,"TOPCONN",TcGenQry(,,_cQuery),'_C00',.f.,.f.)
	While !_C00->(Eof()) 
		
		//MONTA UM ARRAY COM AS NÃO MANIFESTADAS
		aadd(aListBox,{1,_C00->C00_CHVNFE,_C00->C00_SERNFE,_C00->C00_NUMNFE,_C00->C00_VLDOC,_C00->C00_CNPJEM,_C00->C00_NOEMIT,_C00->C00_IEEMIT,_C00->C00_DTEMI,_C00->C00_DTREC,.T.,_C00->C00_STATUS,_C00->C00_CODEVE,C00->C00_BAIXAD})
		
		_C00->(DbSkip())
	EndDo
	_C00->(dbclosearea ())
 	
 	Conout("Início do processo")
 	_Log("Início do processo")
 	
 	cLogRet := "Começo da manifestação: "+ DToS(Date()) + " "+CValToChar(time()) +chr(13)+chr(10)
 	//Função que faz a gravação do log no arquivo
	_Log(cLogRet) 
	
	If Len(aListBox) > 0
		lEnvOk := MontaXmlManif(cCbCpo,aListBox,cRetorno,cJustific)
	Else
		cLogRet := "Sem notas para  manifestar "+chr(13)+chr(10)
		_Log(cLogRet)
	EndIf
	
	//Fazer download das chaves que setão com status 1/4 e codeve =3
	BaixaXML(aListBox)

	_Log(cLogRet)
	
	RESET ENVIRONMENT
Return 

// MONTA XML QUE SERÁ ENVIADO PARA MANIFESTAR. 
Static Function MontaXmlManif(cCbCpo,aListBox,cRetorno,cJustific) 

	Local aRet			:={}
	
	Local cAmbiente		:= "" 
	Local cXml			:= ""
	Local cTpEvento		:= SubStr(cCbCpo,1,6)
	Local cIdEnt		:= RetIdEnti()
	Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cChavesMsg	:= ""
	Local cMsgManif		:= ""
	
	
	Local lRetOk		:= .T. 
	
	Local nX 			:= 0
	Local nZ 			:= 0
	
	Private oWs			:= Nil
	
	Default cJustific 	:= ""
	
	oWs :=WSMANIFESTACAODESTINATARIO():New()
	oWs:cUserToken   := "TOTVS"
	oWs:cIDENT	     := cIdEnt
	oWs:cAMBIENTE	 := ""
	oWs:cVERSAO      := ""
	oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw" 
	
	If oWs:CONFIGURARPARAMETROS()
		cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE 
	
		cXml+='<envEvento>'
		cXml+='<eventos>'
		
		For nX:=1 To Len(aListBox)
			If aListBox[nx][12] == '0' //20180820 - Somente manifesta o que estiver com C00_STATUS = '0'
				cXml+='<detEvento>'
				cXml+='<tpEvento>'+cTpEvento+'</tpEvento>'
				cXml+='<chNFe>'+Alltrim(aListBox[nX][2])+'</chNFe>'
				cXml+='<ambiente>'+cAmbiente+'</ambiente>'
				cXml+='</detEvento>'
			EndIf
		Next
		cXml+='</eventos>'
		cXml+='</envEvento>'
		
		lRetOk := EnvioManif(cXml,cIdEnt,cUrl,@aRet)
		
		If lRetOk .And. Len(aRet) > 0
			For nZ:=1 to Len(aRet)
			    aRet[nZ]:= Substr(aRet[nZ],9,44)
			    cChavesMsg += aRet[nZ] + Chr(10) + Chr(13)	    	    
			Next
			cMsgManif := "Transmissão da Manifestação concluída com sucesso!" + Chr(10) + Chr(13)
			cMsgManif += cCbCpo + Chr(10) + Chr(13) //RETIRADO
			cMsgManif += "Chave(s): "+ Chr(10) + Chr(13)
			cMsgManif += cChavesMsg
			cRetorno := Alltrim(cMsgManif)
			_Log(cRetorno) // função que faz a gravação do log no arquivo
			
		else
			cRetorno := "Não manifestado"
			_Log(cRetorno) // função que faz a gravação do log no arquivo
		EndIf
		
		AtuStatus(aRet,cTpEvento)
				
	Else     
	    cLogRet := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+ DToS(Date()) + " "+CValToChar(time()) +chr(13)+chr(10)
	    _Log(cLogRet) // função que faz a gravação do log no arquivo
	EndIF	

Return lRetOk 

//Atualiza o Status da Manifestação de acordo com o Tipo de Evento
Static Function AtuStatus(aRet,cTpEvento)

	Local aAreas	:= {}
	
	Local cStat		:= "0"
	Local nX		:= 0
	
	If cTpEvento $ '210200'
		cStat:= "1"  //Confirmada operação
	ElseIf cTpEvento $ '210220'
		cStat:= "2"  //Desconhecimento da Operação
	ElseIf cTpEvento $ '210240' 
		cStat:= "3"  //Operação não Realizada		 
	ElseIf cTpEvento $ '210210' 
		cStat:= "4"  //Ciência da operação
	EndIf
	
	If Len(aRet) > 0
		aAreas := GetArea()
		For nX:=1 to Len(aRet)
			C00->(DbSetOrder(1))
			If C00->(DBSEEK(xFilial("C00")+aRet[nX]))
				RecLock("C00")
				C00->C00_STATUS := cStat
				C00->C00_CODEVE := "2"
				MsUnlock()
				
				sleep(10000)
				MonitEven(aRet[nX], aRet[nX], "2") 
			
			EndIf
		Next
		RestArea(aAreas)	
	EndIf		
Return 

//Envia o xml para transmissão da manifestação
Static Function EnvioManif(cXmlReceb,cIdEnt,cUrl,aRetorno)
	
	Local lRetOk		:= .T.
	
	Default cURL		:= PadR(GetNewPar("MV_SPEDURL","http://"),250)  
	Default cIdEnt		:= RetIdEnti()
	Default aRetorno	:= {}
	
	// Chamada do metodo e envio
	oWs:= WsNFeSBra():New()
	oWs:cUserToken	:= "TOTVS"
	oWs:cID_ENT		:= cIdEnt
	oWs:cXML_LOTE	:= cXmlReceb
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:RemessaEvento()
	
	If oWs:RemessaEvento()
		If Type("oWS:oWsRemessaEventoResult:cString") <> "U"
			If Type("oWS:oWsRemessaEventoResult:cString") <> "A"
				aRetorno:={oWS:oWsRemessaEventoResult:cString}
			Else
				aRetorno:=oWS:oWsRemessaEventoResult:cString
			EndIf
		EndIf
	Else
		lRetOk := .F.
		cMsgRet := 	IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
		conout(cMsgRet)
	Endif
	
Return lRetOk

// GRAVA LOG EM UM ARQUIVO TEXTO
Static Function _Log(_sTexto)

   Local _nHdl    := 0
   Local _sArqLog := "xmlnfe\logs\xml.log"
                                                                                                              
   If file (_sArqLog)
      _nHdl = fOpen(_sArqLog, 1)
   Else
      _nHdl = fCreate(_sArqLog, 0)
   Endif
                               
   fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
   fWrite(_nHdl, _sTexto + chr (13) + chr (10))
   fClose(_nHdl)
                              
Return

//Realiza o monitoramento do Evento 
Static Function MonitEven(cChvIni,cChvFin,cCodEve)
	
	Local aArea			:= GetArea()
	Local aListBox		:= {}
	
	Local oOk			:= LoadBitMap(GetResources(), "ENABLE")
	Local oNo			:= LoadBitMap(GetResources(), "DISABLE")
	
	Local cURL     		:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cOpcUpd		:= ""
	Local cIdEnt		:= RetIdEnti()
	
	Local nX			:= 0
	
	Local lOk      		:= .T.
	
	Private oXmlCCe
	Private oDados
	Private oWS			:= Nil	
	
	
	// Executa o metodo NfeRetornaEvento()
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN	:= "TOTVS"
	oWS:cID_ENT		:= cIdEnt 
	oWS:cEVENTO		:= cCodEve
	oWS:cCHVINICIAL	:= cChvIni
	//oWS:cCHVFINAL	:= cChvFin
	//oWS:cCHAVES		:= "1"
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:NFEMONITORLOTEEVENTO()
	
	If oWS:NFEMONITORLOTEEVENTO()
		
		// Tratamento do retorno do evento
		If Type("oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento") <> "U" 
			
			If Valtype(oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento) <> "A"
				aMonitor := {oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento}
			Else
				aMonitor := oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento
			EndIF

			For nX:=1 To Len(aMonitor)                                          					
				AADD( aListBox, {	If(aMonitor[nX]:nStatus <> 6 .And. aMonitor[nX]:nStatus <> 7 ,oNo,oOk),;
									If(aMonitor[nX]:nProtocolo <> 0 ,Alltrim(Str(aMonitor[nX]:nProtocolo)),""),;
									aMonitor[nX]:cId_Evento,;
									Alltrim(Str(aMonitor[nX]:nAmbiente)),;	
									Alltrim(Str(aMonitor[nX]:nStatus)),;
									If(!Empty(aMonitor[nX]:cCMotEven),Alltrim(aMonitor[nX]:cCMotEven),Alltrim(aMonitor[nX]:cMensagem)) })
				//Atualizacao do Status do registro de saida
				cOpcUpd := "0"					
				If aListBox[nX][5]	== "3" .Or. aListBox[nX][5] == "5"
					cOpcUpd :=	"4"  //Evento rejeitado +msg rejeiçao
				ElseIf aListBox[nX][5] == "6"  
					cOpcUpd := "3"  //Evento vinculado com sucesso
				ElseIf aListBox[nX][5] == "1"
					cOpcUpd := "2"  //Envio de Evento realizado - Aguardando processamento
				EndIF

				cChave:= Substr(aMonitor[nX]:cId_Evento,9,44)
				
				C00->(DbSetOrder(1))
				If C00->(DBSEEK(xFilial("C00")+cChave))
					RecLock("C00")
					C00->C00_CODEVE := cOpcUpd  
					MsUnlock()
				EndIf
			Next
                RestArea(aArea)
	  	Else
	  	   cLogRet := "SPED - Não há dados "+chr(13)+chr(10)
	  	   _Log(cLogRet) // função que faz a gravação do log no arquivo	
		EndIF
			
	Else
		cLogRet := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+chr(13)+chr(10)
	  	_Log(cLogRet) // função que faz a gravação do log no arquivo	
	EndIf
	
Return aListBox 



// BAIXAR XMLs
static Function BaixaXML(aListBox)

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
	
	Local X			:= 0
	Local nY		:= 0
	Local nZ		:= 0
	Local nXAux		:= 0
	Local nQtdChv	:= 0
	Local i			:= 1
	
	Private oRet	
	
	For nX:=1 To Len(aListBox)
	 	Aadd(aChaves, aListBox[nx][2])
	Next
	
	oWs :=WSMANIFESTACAODESTINATARIO():New()
	oWs:cUserToken   := "TOTVS"
	oWs:cIDENT	     := cIdEnt
	oWs:cAMBIENTE	 := ""
	oWs:cVERSAO      := "1.01"
	oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw" 
	oWs:CONFIGURARPARAMETROS()
	cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE 
	
	oWs:cUserToken   := "TOTVS"
	oWs:cIDENT	     := cIdEnt
	oWs:cAMBIENTE	 := cAmbiente
	
	oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
	
	cAviso := "Arquivos gerados: "+ CRLF + CRLF + "Série  Número" + CRLF
	For X := 1 To 5
	  	lRet := .F.
		//oWs:oWSDOCUMENTOS:oWSDOCUMENTO  := MANIFESTACAODESTINATARIO_ARRAYOFBAIXARDOCUMENTO():New()  
		//sleep(5000)
		i := 1
		While i < 4 .AND. lRet == .F.
			nXAux := 1
			
			oWs:oWSDOCUMENTOS:oWSDOCUMENTO  := MANIFESTACAODESTINATARIO_ARRAYOFBAIXARDOCUMENTO():New()
			sleep(3500)
			aadd(oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO,MANIFESTACAODESTINATARIO_BAIXARDOCUMENTO():New())
			oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO[1]:CCHAVE := aChaves[X]		
									
			sleep(10000)
			If oWs:BAIXARXMLDOCUMENTOS()
				If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") <> "U"
					If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") == "A"
						aXmlRet := oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET
					Else 
						aXmlRet := {oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET}
					EndIf
				EndIF
				lRet := VerifProces(oRet,aXmlRet,aParam,@cAviso)
				If lRet //20180820
					C00->(DbSetOrder(1))
					If C00->(DBSEEK(xFilial("C00")+aChaves[X]))
						RecLock("C00", .F.)
						C00->C00_BAIXAD := "1"
						MsUnlock()
					EndIf
					cLogRet := "XML " + aChaves[X] + " baixado com sucesso" + chr(13)+chr(10)
					_Log(cLogRet)	
				Else
					i++
					sleep(15000)				
					cLogRet := "Erro ao tentar baixar o XML com a chave" + aChaves[X] +chr(13)+chr(10)
					_Log(cLogRet)					
				EndIf
			Else
				i++
				sleep(15000)
			EndIf
	    EndDo
	Next X
	
	If lRet
		cLogRet := cAviso + DToS(Date()) + " "+CValToChar(time()) +chr(13)+chr(10)
		_Log(cLogRet) // função que faz a gravação do log no arquivo
	Else
		cLogRet := "Não existem arquivos para serem exportados." + DToS(Date()) + " "+CValToChar(time()) +chr(13)+chr(10)
		_Log(cLogRet) // função que faz a gravação do log no arquivo
	EndIF	
	//EndIf

Return


//-----------------------------------------------------------------------
//Função auxiliar para o processamento da exportação do arquivo 
//----------------------------------------------------------------------- 
Static Function VerifProces(oRet,aXmlRet,aParam,cAviso)

Local nZ 		:= 0
Local lRet 		:= .F.

ProcRegua(Len(aXmlRet))

For nZ:=1 to Len(aXmlRet)
	IncProc()
	oRet := aXmlRet[nZ]
	lRet := GeraArq(Alltrim(aParam[04]),oRet)
	If lRet
		cLogRet := SubStr(oRet:CCHAVE,23,3)+ "    "+SubStr(oRet:CCHAVE,26,9) + CRLF + DToS(Date()) + " "+CValToChar(time()) +chr(13)+chr(10)
		_Log(cLogRet) // função que faz a gravação do log no arquivo
	EndIf	
Next

Return(lRet)



//-----------------------------------------------------------------------
// Função que exporta os arquivos conforme o retorno do método
//----------------------------------------------------------------------- 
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
Local cNfeXml 	:= ""


Local lRet		:= .F.

Local nHandle	:= 0

oRet := oRetorno

//SplitPath(cDest,@cDrive,@cDestino,"","")
cDestino := "\xmlnfe\"//cDrive+cDestino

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

If Type ("oRet:CNFEPROCZIP") <> "U" .and. !Empty(oRet:CNFEPROCZIP)
	cNfeProcZi	:= oRet:CNFEPROCZIP
EndIf 

cNfeXml := '<?xml version="1.0" encoding="UTF-8"?><nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="3.10">' 
cNfeXml += cNfeZip + cNfeProtZi
cNfeXml += '</nfeProc>'	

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
	/*If '<protNFe' $ cNfeProtZi
		nHandle  := FCreate(cDestino+cChave+"-"+"protNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeProtZi)
			FClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf		
	*/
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
	/*If '<NFe' $ cNfeZip
		nHandle  := FCreate(cDestino+cChave+"-"+"XmlNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeZip)
			FClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf*/
	
	If '<protNFe' $ cNfeProtZi .AND. '<NFe' $ cNfeZip
		nHandle  := FCreate(cDestino+cChave+"-"+"nfe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeXml)
			FClose(nHandle)
			lRet	:= .T.
		EndIf 
	EndIf	
	
	If !Empty(cNfeProcZi)
		cNfeProc := cNfeProcZi
		nHandle  := FCreate(cDestino+cChave+"-"+"procNFe.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfeProc)
			FClose(nHandle)
			lRet	:= .T.
			_Log("Arquivo XML " + cChave + " baixado com sucesso!")
			Conout("Arquivo XML " + cChave + " baixado com sucesso!")
		EndIf
		//lGzDecomp := GzDecomp(cDestino+cChave+"-"+"procNFe.zip", cDestino + "\decomp\")
		lGzDecomp := GzDecomp(cDestino+cChave+"-"+"procNFe.zip", cDestino)
		copy file (cDestino+cChave+"-"+"procNFe.zip") to (cDestino + "zip\"+cChave+"-"+"procNFe.zip")
		If File(cDestino + "zip\"+cChave+"-"+"procNFe.zip")
			Ferase(cDestino+cChave+"-"+"procNFe.zip")
		EndIf		
		If lGzDecomp
			//nStatus1 := FRename(cDestino + "\decomp\" + cChave + "-procNFe" , cDestino + "\decomp\" + cChave + "-procNFe" + ".xml" )
			nStatus1 := FRename(cDestino + cChave + "-procNFe" , cDestino + cChave + "-procNFe" + ".xml" )
			_Log(cChave + " Descompactado com Sucesso")
			Conout(cChave + " Descompactado com Sucesso")
		Endif	
	EndIf
EndIf		

Return lRet  

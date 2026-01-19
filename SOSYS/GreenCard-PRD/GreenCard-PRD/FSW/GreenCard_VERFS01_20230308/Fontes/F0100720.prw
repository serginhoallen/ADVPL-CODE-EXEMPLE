#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FILEIO.CH'

Static cErroRot := ""

/*/{Protheus.doc} F0100720

Skyline - Troca de arquivos com a Nexxera

@type function
@version  
@author Fábio Cazarini
@since 28/02/2022
@return NIL
/*/
User Function F0100720()
	Local cTitulo     	:= "Skyline - Troca de arquivos com a Nexxera"
	Local cTexto      	:= "A integração tem como objetivo consumir APIs da Nexxera para integração entre o ERP TOTVS Protheus e o Skyline para a troca de arquivos bancários (CNAB)"
	Local cDescriAux  	:= ""
	Local cPrograma   	:= "F0100720"
	Local cCodUsr	  	:= RetCodUsr()
	Local aInfoCustom 	:= {}
	Local bProcess    	:= {|oSelf| Executa(oSelf, cPrograma,cCodUsr) }
	Local cPerg			:= "FSW010071"
	Local oProcess

	While .T.
								//New(cFunction,cTitle ,bProcess,cDescription,cPerg,aInfoCustom,lPanelAux,nSizePanelAux,cDescriAux,lViewExecute,lOneMeter)
		oProcess := tNewProcess():New(cPrograma,cTitulo,bProcess,cTexto      ,cPerg,aInfoCustom,.T.      ,5            ,cDescriAux,.T.          ,.F. ) 
		IF !oProcess:LEND
			Exit
		Endif
		
	Enddo
 
Return              


/*/{Protheus.doc} Executa

Executa a integração Nexxera

@type function
@version  
@author Fábio Cazarini
@since 25/02/2022
@param cPrograma, character, Nome do programa em execução
@param cCodUsr, character, Código do usuário
@return NIL
/*/
Static Function Executa(oProcess, cPrograma,cCodUsr)  
	Local cSeek		:= ""
	Local dDtIni	:= MsDate()
	Local cHrIni	:= ""
	Local dDtFim	:= MsDate()
	Local cHrFim	:= ""
	Local lSucessEn	:= .F.
	Local lSucessRe	:= .F.
	Local aParamJob	:= {cEmpAnt, cFilAnt}
	Local cRetErro 	:= ""

	IF !MsgNoYes("Confirma o Processamento da Integração Nexxera?")
		Return
	Endif

	dDtIni := MsDate()
	cHrIni := Substr(Time(),1,5)
	oProcess:SaveLog("Início da execução")
	oProcess:SetRegua1(3) // Exclusão XNU / Envio / Recebimento

	oProcess:IncRegua1("Deletando Registro de Logs - SXU")
	oProcess:SetRegua2(1)
	oProcess:IncRegua2("Deletando...")	

	DBSelectArea("SXU")
	DBSetOrder(1) //XU_FILIAL+XU_FUNNAME

	cSeek := cFilAnt + Padr(cPrograma, Len(SXU->XU_FUNNAME))
	DBSeek(cSeek)
	While SXU->(!EoF()) .And. SXU->(XU_FILIAL+XU_FUNNAME) == cSeek
		If SXU->XU_USERID == cCodUsr
			RecLock("SXU",.F.)
				DBDelete()
			MsUnlock()
		Endif	
		SXU->(DBSkip())
	Enddo

	cRetErro	:= ""
	lSucessEn 	:= U_F0100721(aParamJob, @cRetErro, oProcess) // Executa o ENVIO dos arquivos Nexxera
	lSucessRe 	:= U_F0100722(aParamJob, @cRetErro, oProcess) // Executa o RECEBIMENTO dos arquivos Nexxera

	dDtFim := MsDate()
	cHrFim := Substr(Time(),1,5)

	oProcess:SaveLog("Fim da execução: " + IntToHora(SubtHoras(dDtIni,cHrIni,dDtFim,cHrFim)))
	If lSucessEn .and. lSucessRe		
		MsgInfo("Integração finalizada com sucesso!", "Integração Nexxera")
	else
		MsgAlert("Ocorreu alguma falha na execução da integração" + CRLF + CRLF +;
		 		cRetErro + CRLF + CRLF +;
				"Verifique o log na tabela 'P20 - LOG WS Client'", "Integração Nexxera")
	Endif	

Return


/*/{Protheus.doc} F0100721

Executa o recebimento dos arquivos Nexxera

@type function
@version  
@author Fábio Cazarini
@since 28/02/2022
@param aParamJob, array, array com a empresa e filial (se job)
@param cRetErro, character, Se ocorrer erro, retorna o erro
@param oProcess, object, Objeto tNewProcess
@return lRet, logical, Sucesso?
/*/
User Function F0100721(aParamJob, cRetErro, oProcess)
	Local lJob			:= GetRemoteType() == -1 // A execução do programa não utiliza o Smart Client, geralmente é um JOB
	Local lRet			:= .T.
	Local nArqRec		:= 0
	Local cDirRec		:= ""
	Local nX			:= 0
	Local nRecSuc		:= 0
	Local aArquivos		:= {}
	Local cNomArq		:= ""
	Local cSender		:= ""
	Local nTamArq 		:= 0
	Local dDatArq		:= CTod("//")
	Local cHorArq 		:= ""

	Local lSucesso		:= .F.
	Local cLstErro		:= ""
	Local cGetURL		:= ""
	Local lChangeCase	:= .F.

	Default aParamJob 	:= {}
	Default cRetErro	:= ""
	Default oProcess	:= NIL
	
	If lJob
        If Len(aParamJob) < 2
            ConOut("F0100722 - Recebimento dos arquivos Nexxera - Parametros 'Empresa' e 'Filial' nao informados!")
            lRet := .F.
			Return lRet
        EndIf

        RpcSetType(3)
    	(aParamJob[1], aParamJob[2],,,"FAT","U_F0100722")
		ConOut("F0100722 - Recebimento dos arquivos Nexxera - Inicio da execucao.")
	Else
		oProcess:IncRegua1("Recebimento dos arquivos para o Nexxera")
		oProcess:SaveLog("Recebimento dos arquivos para o Nexxera - Início da execução")
	Endif

	cDirRec	:= Lower(Alltrim(SuperGetMV("FS_C010073", .F., "\NEXXERA\IN\")))
    If !file(cDirRec)
        makedir(cDirRec,, lChangeCase)
    Endif
	If Right(cDirRec, 1) <> "\"
		cDirRec += "\"
	Endif

	// lista arquivos a receber
	nArqRec := GetLsArq(lJob, aArquivos, @cLstErro) 

	If .not. Empty(cLstErro) // ocorreu erro no WS da listagem dos arquivos a receber
		lRet		:= .F.
		If .not. Empty(cRetErro)
			cRetErro += CRLF 
		Endif
		cRetErro	+= "Falha ao listar arquivos a receber" + CRLF
		If .not. lJob
			oProcess:SaveLog("Falha ao listar arquivos a receber")
		Endif
	Else
		If nArqRec > 0
			If .not. lJob
				oProcess:SetRegua2(nArqRec)
			Endif
			For nX := 1 TO nArqRec
				cNomArq := aArquivos[nX][1]
				cSender	:= aArquivos[nX][2]
				nTamArq := aArquivos[nX][3]
				dDatArq	:= aArquivos[nX][4]
				cHorArq := aArquivos[nX][5]

				If .not. lJob
					oProcess:IncRegua2("Recebendo arquivo: " + cNomArq)
				Endif

				cGetURL := PostDown(aArquivos[nX]) // POST WS Nexxera para obter a URL para download do arquivo
				If .not. Empty(cGetURL)
					lSucesso := GetDown(cDirRec, aArquivos[nX], cGetURL) // GET WS Nexxera para executar download do arquivo
					If .not. lSucesso
						lRet		:= .F.
						If .not. Empty(cRetErro)
							cRetErro += CRLF 
						Endif
						cRetErro	+= cNomArq + " - Falha ao receber o arquivo" + CRLF
					Else
						nRecSuc++
					Endif
				Else
					lSucesso	:= .F.
					lRet		:= .F.
					If .not. Empty(cRetErro)
						cRetErro += CRLF 
					Endif
					cRetErro	+= cNomArq + " - Falha ao obter a URL do arquivo a receber" + CRLF
				Endif

				If .not. lJob
					oProcess:SaveLog(cNomArq + " - " + Iif(lSucesso, "OK", "Falha"))
				Endif
			Next nX
		Endif
	Endif

	aSize(aArquivos, 0)

	If lJob
        ConOut("F0100722 - Recebimento dos arquivos Nexxera - Final da execucao: " + Alltrim(Str(nRecSuc)) + " arquivo(s) recebido(s) com sucesso")
        RpcClearEnv()
	Else
		oProcess:SaveLog("Recebimento dos arquivos para o Nexxera - Final da execução: " + Alltrim(Str(nRecSuc)) + " arquivo(s) recebido(s) com sucesso")
	Endif

Return lRet


/*/{Protheus.doc} F0100722

Executa o envio dos arquivos Nexxera

@type function
@version  
@author Fábio Cazarini
@since 28/02/2022
@param aParamJob, array, array com a empresa e filial (se job)
@param cRetErro, character, Se ocorrer erro, retorna o erro
@param oProcess, object, Objeto tNewProcess
@return lRet, logical, Sucesso?
/*/
User Function F0100722(aParamJob, cRetErro, oProcess)
	Local lJob			:= GetRemoteType() == -1 // A execução do programa não utiliza o Smart Client, geralmente é um JOB
	Local lRet			:= .T.
	Local cDirEnv		:= ""
	Local nArqEnv		:= 0
	Local nX			:= 0
	Local nEnvSuc		:= 0
	Local aArquivos		:= {}
	Local cNomArq		:= ""
	Local lSucesso		:= .F.
	Local lChangeCase	:= .F.
	Local aReceivers	:= {}
	Local nY			:= 0
	Local cReceiver		:= ""

	Default aParamJob 	:= {}
	Default cRetErro	:= ""
	Default oProcess	:= NIL

	If lJob
        If Len(aParamJob) < 2
            ConOut("F0100721 - Envio dos arquivos Nexxera - Parametros 'Empresa' e 'Filial' nao informados!")
            lRet := .F.
			Return lRet
        EndIf

        RpcSetType(3)
    	(aParamJob[1], aParamJob[2],,,"FAT","U_F0100721")
		ConOut("F0100721 - Envio dos arquivos Nexxera - Inicio da execucao.")
	Else
		oProcess:IncRegua1("Envio dos arquivos para o Nexxera")
		oProcess:SaveLog("Envio dos arquivos para o Nexxera - Início da execução")
	Endif

	cDirEnv	:= Lower(Alltrim(SuperGetMV("FS_C010071", .F., "\NEXXERA\OUT\")))
    If !file(cDirEnv)
        makedir(cDirEnv,, lChangeCase)
    Endif
	If Right(cDirEnv, 1) <> "\"
		cDirEnv += "\"
	Endif

	aReceivers	:= Directory(cDirEnv + "*.*", "D")

	If .not. lJob
		oProcess:SetRegua2(Len(aReceivers)-2)
	Endif

	For nY := 1 To Len(aReceivers)
		cReceiver := Lower(aReceivers[nY][1])
		If cReceiver == "." .or. cReceiver == ".." .or. aReceivers[nY][5] <> "D" // se não for uma pasta
			Loop
		Endif

		If .not. lJob
			oProcess:IncRegua2("Caixa postal: " + cReceiver)
		Endif

		aArquivos	:= Directory(cDirEnv + cReceiver + "\" + "*.*")
		nArqEnv		:= Len(aArquivos)

		If nArqEnv > 0
			For nX := 1 TO nArqEnv
				cNomArq := Lower(aArquivos[nX][1])

				cGetURL := PostUpl(cReceiver, cNomArq) // POST WS Nexxera para obter a URL para upload do arquivo
				If .not. Empty(cGetURL)
					lSucesso := SetUpl(cDirEnv, cReceiver, aArquivos[nX], cGetURL) // GET WS Nexxera para executar upload do arquivo
					If .not. lSucesso
						lRet		:= .F.
						If .not. Empty(cRetErro)
							cRetErro += CRLF 
						Endif
						cRetErro	+= cNomArq + " - Falha ao enviar o arquivo"
					Else
						nEnvSuc++
					Endif
				Else
					lSucesso	:= .F.
					lRet		:= .F.
					If .not. Empty(cRetErro)
						cRetErro += CRLF 
					Endif
					cRetErro	+= cNomArq + " - Falha ao obter a URL do arquivo para enviar" + CRLF
				Endif
				
				If .not. lJob
					oProcess:SaveLog(cNomArq + " - " + Iif(lSucesso, "OK", "Falha"))
				Endif
			Next nX
		Endif
	Next nY

	aSize(aArquivos, 0)
	aSize(aReceivers, 0)

	If lJob
        ConOut("F0100721 - Envio dos arquivos Nexxera - Final da execucao: " + Alltrim(Str(nEnvSuc)) + " arquivo(s) enviado(s) com sucesso")
        RpcClearEnv()
	Else
		oProcess:SaveLog("Envio dos arquivos para o Nexxera - Final da execução: " + Alltrim(Str(nEnvSuc)) + " arquivo(s) enviado(s) com sucesso")
	Endif

Return lRet


/*/{Protheus.doc} GetLsArq

Get files 

{
    "result": [
        {
            "date_time": "08/03/2022  16:48:52",
            "filename": "nexxera.txt.00001",
            "in_mailbox": true,
            "sender": "GCARD.GCARD",
            "size": "126",
            "subject": ""
        },
        {
            "date_time": "07/03/2022  09:00:00",
            "filename": "teste2.txt",
            "in_mailbox": false,
            "sender": "-",
            "size": "36",
            "subject": "-"
        }
    ]
}

@type function
@version  
@author Fábio Cazarini
@since 08/03/2022
@param lJob, logical, execução via job?
@param aArquivos, array, array de arquivos a receber
@param cLstErro, character, Retorna a descrição do erro, caso ocorra erro (passada por referência)
@return nRet, numeric, quantidade de arquivos a receber
/*/
Static Function GetLsArq(lJob, aArquivos, cLstErro)
	Local oRestClient	:= NIL
	Local oResponse		:= NIL
	Local cResponse		:= ""
	Local xRet			
	Local cURL          := ""
	Local cPath			:= ""
	Local cMetodo       := ""
	Local cToken		:= ""
	Local aHeader		:= {}

	Local nRet 			:= 0
	Local nX			:= 0
	Local nArq			:= 0
	Local cNomArq 		:= ""
	Local cSender 		:= ""
	Local nTamArq 			:= 0
	Local cDateTime		:= ""
	Local bErrBlq		:= NIL

	Local cDataIni		:= ""
	Local cDataFim		:= ""
	Local nAtPonto		:= 0

	If lJob
		cDataIni := Right(DTos(dDataBase-1),2) + "-" + Substr(DTos(dDataBase-1),5,2) + "-" + Left(DTos(dDataBase-1),4)
	Else
		If Empty(MV_PAR01)
			cDataIni := Right(DTos(dDataBase-1),2) + "-" + Substr(DTos(dDataBase-1),5,2) + "-" + Left(DTos(dDataBase-1),4)
		Else
			cDataIni := Right(DTos(MV_PAR01),2) + "-" + Substr(DTos(MV_PAR01),5,2) + "-" + Left(DTos(MV_PAR01),4)   
		Endif
	Endif
	cDataFim := Right(DTos(dDataBase),2) + "-" + Substr(DTos(dDataBase),5,2) + "-" + Left(DTos(dDataBase),4)

	cLstErro 	:= ""
	aArquivos	:= {}
	cURL    	:= SuperGetMV("FS_C010074", .F., "https://api-sandbox.nexxera.com/skyline/api/v1") 
	cPath		:= "/files?initial_date=" + cDataIni + "&final_date=" + cDataFim
	cToken		:= SuperGetMV("FS_C010075", .F., "R0NBUkQuR0NBUkQ6ZTM5ZTBlYjktMjc4NC00MzMxLTllYjMtM2RjZTE5MjI0MzQy") 
	cMetodo 	:= "GETFILES"

	cErroRot    := ""                               // Variavel estática
	bErrBlq     := ErrorBlock( {|e| CtlErrEx(e)} )  // Controle de erros de execução, caso a estrutura retornada seja diferente do esperado
	Begin Sequence
        AAdd(aHeader, "service-token: " + cToken)

 		oRestClient := FWRest():New(cURL)
		oRestClient:setPath(cPath)
		
		if oRestClient:Get(aHeader)
			cResponse   := DecodeUtf8(oRestClient:GetResult())
			oResponse   := JsonObject():New()
			xRet        := oResponse:FromJson(cResponse)
			If ValType(xRet) == "C"
				cLstErro := "Falha ao gerar objeto JSon: " + xRet
				Break
			Else
				nArq := Len(oResponse['result'])
				If nArq > 0
					For nX := 1 TO nArq
						If oResponse['result'][nX]['in_mailbox'] // se não foi feito download ainda
							nRet		++
							cNomArq 	:= Alltrim(oResponse['result'][nX]['filename'])
							cNomOri		:= Lower(cNomArq)
							cSender 	:= Lower(Alltrim(oResponse['result'][nX]['sender']))
							nTamArq		:= Val(Alltrim(oResponse['result'][nX]['size']))
							cDateTime	:= Alltrim(oResponse['result'][nX]['date_time']) // 08/03/2022  16:48:52

							nAtPonto := rAt(".", cNomArq)
							If nAtPonto > 0
								If Val(SubStr(cNomArq, nAtPonto+1, Len(cNomArq))) > 0
									cNomArq := SubStr(cNomArq,1, nAtPonto-1)
								Endif
							Endif

							Aadd( aArquivos, {cNomOri, cSender, nTamArq, cTod(Left(cDateTime,10)), Right(cDateTime, 8), cNomArq} )
						Endif
					Next nX
				Endif
			Endif
		else
			cLstErro := oRestClient:GetLastError()
			Break
		EndIf
	End Sequence
	ErrorBlock(bErrBlq)
	If !Empty(cErroRot)
		cLstErro 	:= cErroRot
		nRet		:= 0
		aArquivos	:= {}
	Endif

	If .not. Empty(cLstErro)
		U_F07Log20(cMetodo, cURL+cPath, cLstErro, "1", "", 0, cSender+"\"+cNomArq) 	// Gera log de falha na tabela P20
	Else
		U_F07Log20(cMetodo, cURL+cPath, cResponse, "2", "", 0, cSender+"\"+cNomArq)	// Gera log de sucesso na tabela P20
	Endif

	FwFreeObj(oRestClient)
	FwFreeObj(oResponse)

Return nRet


/*/{Protheus.doc} PostDown

POST WS Nexxera para obter a URL do arquivo a executar download

{
    "expires": 3600,
    "limit": 1,
    "method": "GET",
    "url": "https://skyline-rest-qa.cloudint.nexxera.com/files-storage/c6e25d76-c6b4-4084-bd96-20ca85a97d2e"
}

@type function
@version  
@author Fábio Cazarini
@since 09/03/2022
@param aArquivo, array, arquivo a enviar (com demais atributos do arquivo).
@return cGetURL, character, URL para executar o download
/*/
Static Function PostDown(aArquivo)
	Local oRestClient	:= NIL
	Local oResponse		:= NIL
	Local cResponse		:= ""
	Local xRet			
	Local cURL          := ""
	Local cPath			:= ""
	Local cMetodo       := ""
	Local cToken		:= ""
	Local aHeader		:= {}
	Local oJSonEnv		:= NIL
	Local cJSonEnv		:= ""

	Local cGetURL		:= ""
	Local bErrBlq		:= NIL
	Local cLstErro 		:= ""

	cURL    	:= SuperGetMV("FS_C010074", .F., "https://api-sandbox.nexxera.com/skyline/api/v1") 
	cPath		:= "/requests/download"
	cToken		:= SuperGetMV("FS_C010075", .F., "R0NBUkQuR0NBUkQ6ZTM5ZTBlYjktMjc4NC00MzMxLTllYjMtM2RjZTE5MjI0MzQy") 
	cMetodo 	:= "POSTDOWNUR"

	cErroRot    := ""                               // Variavel estática
	bErrBlq     := ErrorBlock( {|e| CtlErrEx(e)} )  // Controle de erros de execução, caso a estrutura retornada seja diferente do esperado
	Begin Sequence
        AAdd(aHeader, "service-token: " + cToken)
		AAdd(aHeader, "Content-Type: application/json")

		// monta json de envio
		oJSonEnv				:= JsonObject():New()
		oJSonEnv["filename"]    := aArquivo[1]
		cJSonEnv 				:= oJSonEnv:toJson()

 		oRestClient := FWRest():New(cURL)
		oRestClient:setPath(cPath)
		oRestClient:SetPostParams(cJSonEnv)
		if oRestClient:Post(aHeader)
			cResponse   := DecodeUtf8(oRestClient:GetResult())
			oResponse   := JsonObject():New()
			xRet        := oResponse:FromJson(cResponse)
			If ValType(xRet) == "C"
				cLstErro := "Falha ao gerar objeto JSon: " + xRet
				Break
			Else
				cGetURL := oResponse['url']
			Endif
		else
			cLstErro := oRestClient:GetLastError()
			Break
		EndIf
	End Sequence
	ErrorBlock(bErrBlq)
	If !Empty(cErroRot)
		cLstErro	:= cErroRot
		cGetURL		:= ""
	Endif

	If .not. Empty(cLstErro)
		U_F07Log20(cMetodo, cURL+cPath, cLstErro, "1", "", 0, aArquivo[1]) 	// Gera log de falha na tabela P20
	Else
		U_F07Log20(cMetodo, cURL+cPath, cResponse, "2", "", 0, aArquivo[1])	// Gera log de sucesso na tabela P20
	Endif

	FwFreeObj(oRestClient)
	FwFreeObj(oJSonEnv)
	FwFreeObj(oResponse)

Return cGetURL


/*/{Protheus.doc} GetDown

GET WS Nexxera para executar download do arquivo

@type function
@version  
@author Fábio Cazarini
@since 09/03/2022
@param cDirRec, character, diretório com os arquivos recebidos
@param aArquivo, array, arquivo a enviar (com demais atributos do arquivo)
@param cGetURL, character, URL para download
@return lRet, logical, Sucesso no download?
/*/
Static Function GetDown(cDirRec, aArquivo, cGetURL)
	Local oRestClient	:= NIL
	Local cResponse		:= ""
	Local cPath			:= ""
	Local cMetodo       := ""

	Local lRet 			:= .F.
	Local bErrBlq		:= NIL
	Local cLstErro 		:= ""
	Local lBuffer		:= .F.
	Local cNomArq 		:= aArquivo[6]
	Local cSender		:= StrTran(aArquivo[2], ".", "_")
	Local lChangeCase	:= .F.
	Local oFile			:= NIL

	cMetodo 	:= "GETDOWNLOA"

	cErroRot    := ""                               // Variavel estática
	bErrBlq     := ErrorBlock( {|e| CtlErrEx(e)} )  // Controle de erros de execução, caso a estrutura retornada seja diferente do esperado
	Begin Sequence
 		oRestClient := FWRest():New(cGetURL)
		oRestClient:setPath(cPath)
		
		if oRestClient:Get()
			cResponse := DecodeUtf8( oRestClient:GetResult() )

			If !file(cDirRec+cSender)
				makedir(cDirRec+cSender,, lChangeCase)
			Endif

			// cria o arquivo na pasta especificada
			oFile := FWFileWriter():New(cDirRec+cSender+"\"+cNomArq, lBuffer)
			If oFile:Exists()
				oFile:Erase()
			Endif
			oFile:Create()
			If .not. oFile:Write(cResponse)
				cLstErro := "Não foi possível criar arquivo: " + oFWriter:Error():Message
				U_FSWPB1("2", aArquivo, "R") // falha
			Else
				lRet := .T.
				U_FSWPB1("1", aArquivo, "R") // processado
			Endif
			oFile:Close()
		else
			cLstErro := oRestClient:GetLastError()
			Break
		EndIf
	End Sequence
	ErrorBlock(bErrBlq)
	If !Empty(cErroRot)
		cLstErro 	:= cErroRot
		lRet		:= .F.
	Endif

	If .not. Empty(cLstErro)
		U_F07Log20(cMetodo, cGetURL+cPath, cLstErro, "1", "", 0, cDirRec+cSender+"\"+cNomArq) 	// Gera log de falha na tabela P20
	Else
		U_F07Log20(cMetodo, cGetURL+cPath, cResponse, "2", "", 0, cDirRec+cSender+"\"+cNomArq)	// Gera log de sucesso na tabela P20
	Endif

	FwFreeObj(oRestClient)
	FwFreeObj(oFile)

Return lRet


/*/{Protheus.doc} PostUpl

POST WS Nexxera para obter a URL do arquivo a executar upload

{
    "expires": 3600,
    "limit": 1,
    "method": "POST",
    "url": "https://skyline-rest-qa.cloudint.nexxera.com/files-storage/96bd4e96-72fb-423b-9e9d-e0785e807cae"
}

@type function
@version  
@author Fábio Cazarini
@since 09/03/2022
@param cReceiver, character, receiver (caixa postal) Nexxera
@param cNomArq, character, arquivo
@return cGetURL, character, URL para executar o download
/*/
Static Function PostUpl(cReceiver, cNomArq)
	Local oRestClient	:= NIL
	Local oResponse		:= NIL
	Local cResponse		:= ""
	Local xRet			
	Local cURL          := ""
	Local cPath			:= ""
	Local cMetodo       := ""
	Local cToken		:= ""
	Local aHeader		:= {}
	Local oJSonEnv		:= NIL
	Local cJSonEnv		:= ""

	Local cGetURL		:= ""
	Local bErrBlq		:= NIL
	Local cLstErro 		:= ""

	cURL    	:= SuperGetMV("FS_C010074", .F., "https://api-sandbox.nexxera.com/skyline/api/v1") 
	cPath		:= "/requests/upload"
	cToken		:= SuperGetMV("FS_C010075", .F., "R0NBUkQuR0NBUkQ6ZTM5ZTBlYjktMjc4NC00MzMxLTllYjMtM2RjZTE5MjI0MzQy") 
	cMetodo 	:= "POSTUPURL"

	cErroRot    := ""                               // Variavel estática
	bErrBlq     := ErrorBlock( {|e| CtlErrEx(e)} )  // Controle de erros de execução, caso a estrutura retornada seja diferente do esperado
	Begin Sequence
        AAdd(aHeader, "service-token: " + cToken)
		AAdd(aHeader, "Content-Type: application/json")

		// monta json de envio
		oJSonEnv				:= JsonObject():New()
		oJSonEnv["receiver"]    := StrTran(cReceiver, "_", ".") 
		cJSonEnv 				:= oJSonEnv:toJson()

 		oRestClient := FWRest():New(cURL)
		oRestClient:setPath(cPath)
		oRestClient:SetPostParams(cJSonEnv)
		if oRestClient:Post(aHeader)
			cResponse   := DecodeUtf8(oRestClient:GetResult())
			oResponse   := JsonObject():New()
			xRet        := oResponse:FromJson(cResponse)
			If ValType(xRet) == "C"
				cLstErro := "Falha ao gerar objeto JSon: " + xRet
				Break
			Else
				cGetURL := oResponse['url']
			Endif
		else
			cLstErro := oRestClient:GetLastError()
			Break
		EndIf
	End Sequence
	ErrorBlock(bErrBlq)
	If !Empty(cErroRot)
		cLstErro	:= cErroRot
		cGetURL		:= ""
	Endif

	If .not. Empty(cLstErro)
		U_F07Log20(cMetodo, cURL+cPath, cLstErro, "1", "", 0, cReceiver + "\" + cNomArq) 	// Gera log de falha na tabela P20
	Else
		U_F07Log20(cMetodo, cURL+cPath, cResponse, "2", "", 0, cReceiver + "\" + cNomArq)	// Gera log de sucesso na tabela P20
	Endif

	FwFreeObj(oRestClient)
	FwFreeObj(oJSonEnv)
	FwFreeObj(oResponse)

Return cGetURL


/*/{Protheus.doc} SetUpl

POST WS Nexxera para executar upload do arquivo

{
    "result": [
        {
            "filename": "teste.txt",
            "result": "ok"
        }
    ]
}

@type function
@version  
@author Fábio Cazarini
@since 09/03/2022
@param cDirEnv, character, diretório com os arquivos a enviar
@param cReceiver, character, receiver (caixa postal) Nexxera
@param aArquivo, array, arquivo a enviar (com demais atributos do arquivo)
@param cGetURL, character, URL para download
@return lRet, logical, Sucesso no upload?
/*/
Static Function SetUpl(cDirEnv, cReceiver, aArquivo, cGetURL)
	Local oRestClient	:= NIL
	Local cResponse		:= ""
	Local cPath			:= ""
	Local cMetodo       := ""
	Local lRet 			:= .F.
	Local bErrBlq		:= NIL
	Local cLstErro 		:= ""
	Local cNomArq 		:= Lower(aArquivo[1])
	
	Local oFile			:= NIL
	Local lChangeCase	:= .F.
	Local cDirProc		:= ""
	Local nStaMov		:= 0
	Local cFileContent	:= ""
	Local aHeader		:= {}
	Local cPostParams	:= ""

	cDirProc	:= Lower(Alltrim(SuperGetMV("FS_C010072", .F., "\NEXXERA\PROC\")))
    If !file(cDirProc)
        makedir(cDirProc,, lChangeCase)
    Endif
	If Right(cDirProc, 1) <> "\"
		cDirProc += "\"
	Endif

	cMetodo 	:= "POSTUPLOAD"

	cErroRot    := ""                               // Variavel estática
	bErrBlq     := ErrorBlock( {|e| CtlErrEx(e)} )  // Controle de erros de execução, caso a estrutura retornada seja diferente do esperado
	Begin Sequence
		oFile := FwFileReader():New(cDirEnv+cReceiver+"\"+cNomArq)
		if oFile:Open()
			oRestClient := FWRest():New(cGetURL)
			oRestClient:setPath(cPath)
			cFileContent := oFile:FullRead()
			oFile:Close()

			AAdd(aHeader, 'Content-Type: multipart/form-data; boundary=----WebKitFormBoundary7MA4YWxkTrZu0gW')
			AAdd(aHeader, 'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

			cPostParams := '------WebKitFormBoundary7MA4YWxkTrZu0gW' + CRLF
			cPostParams += 'Content-Disposition: form-data; name="files"; filename="' + cNomArq + '"' + CRLF
			cPostParams += 'Content-Type: application/octetstream' + CRLF
			cPostParams += CRLF + cFileContent + CRLF
			cPostParams += '------WebKitFormBoundary7MA4YWxkTrZu0gW--' + CRLF

    		oRestClient:SetPostParams(cPostParams)

			if oRestClient:Post(aHeader)
				cResponse := DecodeUtf8( oRestClient:GetResult() )

				If !file(cDirProc+cReceiver)
					makedir(cDirProc+cReceiver,, lChangeCase)
				Endif

				If File(cDirProc+cReceiver+"\"+cNomArq)
					FErase(cDirProc+cReceiver+"\"+cNomArq)
				Endif
				// move o arquivo para a pasta de arquivos enviados
				nStaMov := frenameex(cDirEnv+cReceiver+"\"+cNomArq, cDirProc+cReceiver+"\"+cNomArq)
				IF nStaMov == -1
					cLstErro := "Não foi possível mover arquivo: " + cDirEnv+cReceiver+"\"+cNomArq + ". Erro: " + Str(ferror(),4)
					U_FSWPB1("2", aArquivo, "E", cReceiver) // falha
				Else
					lRet := .T.
					U_FSWPB1("1", aArquivo, "E", cReceiver) // processado
				Endif
			else
				cLstErro := oRestClient:GetLastError()
				Break
			EndIf
		Else
			cLstErro := "Não foi possível abrir o arquivo: " + cDirEnv+cReceiver+"\"+cNomArq
			Break
		Endif
	End Sequence
	ErrorBlock(bErrBlq)
	If !Empty(cErroRot)
		cLstErro 	:= cErroRot
		lRet		:= .F.
	Endif

	If .not. Empty(cLstErro)
		U_F07Log20(cMetodo, cGetURL+cPath, cLstErro, "1", "", 0, cDirEnv+cReceiver+"\"+cNomArq) 	// Gera log de falha na tabela P20
	Else
		U_F07Log20(cMetodo, cGetURL+cPath, cResponse, "2", "", 0, cDirEnv+cReceiver+"\"+cNomArq)	// Gera log de sucesso na tabela P20
	Endif

	FwFreeObj(oRestClient)
	FwFreeObj(oFile)

Return lRet


/*/{Protheus.doc} CtlErrEx

Controle de erro

@type       function
@author     fabio.cazarini
@since      21/07/2021
@param      oErroArq, object, Objeto com o erro
@version 	12.1.27
@project	[FEMME] MIT041 PL - KOR01 - P01002 - WS Integração Ped, Cancel e NF Totvs protocolo padrão Korus
/*/
Static Function CtlErrEx(oErroArq)
	Local nI := 2

	If oErroArq:GenCode > 0
		cErroRot := '(' + Alltrim(Str(oErroArq:GenCode)) + ') : ' + AllTrim(oErroArq:Description) + " | "
	EndIf  
	Do While (!Empty(ProcName(ni)))
		cErroRot += Trim(ProcName(ni)) + "(" + Alltrim(Str(ProcLine(ni))) + ") | " 
		ni ++
	EndDo                
	If Intransact()
		cErroRot += "Transacao desarmada | "
		Disarmtransaction()
	EndIf
    BREAK

Return Nil

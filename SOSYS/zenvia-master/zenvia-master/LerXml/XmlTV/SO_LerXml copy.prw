#INCLUDE "Protheus.ch"
#INCLUDE 'TBICONN.CH'

User Function SOLerXML()

	Local cDir      := ''//SUPERGETMV("MV_SLXML", .F., "C:\Imp\TotalVoice")
    //diretorio para mover arquivos lidos com sucesso
    Local cNewDir   := ''//SUPERGETMV("MV_SVXML", .F., "C:\Imp\TotalVoice\Pronto")
    //diretorio para geracao de logs
    Local cLogDir   := ''//SUPERGETMV("MV_LGXML", .F., "C:\Imp\TotalVoice\Logs")
    //cod produto interno
    Local cProdIn   := ''//SUPERGETMV("MV_PIXML", .F., "000630")
    //Natureza
    Local cNatIn    := ''//SUPERGETMV("MV_NIXML", .F., "1014")
    //TES
    Local cTesIn    := ''//SUPERGETMV("MV_TIXML",.F., "501")
    //Un. Negócio
    //Local cUNIn     := SUPERGETMV("MV_UIXML",.F., "7") // verificar
    //Conta Contábil
    Local cCCIn     := ''//SUPERGETMV("MV_CCIXML",.F., "3010201")//"301060admin	1")
    /*Cód. Serv
    Local cCSIn     := SUPERGETMV("MV_CIXML",.F., "1.05")
    //ISS 
    Local cISSin    := SUPERGETMV("MV_IIXML",.F., "") //verificar
    */
    //cod produto externo
    Local cProdEx   := ''//SUPERGETMV("MV_PEXML",.F., "000647")
    //Natureza
    Local cNatEx    := ''//SUPERGETMV("MV_NEXML",.F., "1015")
    //TES
    Local cTesEx    := ''//SUPERGETMV("MV_TEXML",.F., "503")
    //Un. Negócio
    //Local cUNEx     := SUPERGETMV("MV_UEXML",.F., "7") //verificar
    //Conta Contábil
    Local cCCEx     := ''//SUPERGETMV("MV_CCEXML",.F., "3010201")//"3010602")
    /*Cód. Serv
    Local cCSEx     := SUPERGETMV("MV_CEXML",.F., "1.05")
    //ISS 
    Local cISSEx    := SUPERGETMV("MV_IEXML",.F., "") //verificar
    //Retenções*/
    
    //Prepara Doc
    Local cDoc   := ""
	Local nCli   := -1
	Local cur,yY := 0
	Local cCGC   := ""
    //
    Local cMascara := "NFSE_*.xml"
    Local aFiles   := {}
    //Local aSucess  := {}
    Local cReplace := "_"

    //log xml 
    Local cErros   := ""
    Local cAvisos  := ""
	Local aFile    := {}
    
    //log validacao de dados
    Local cMsgLog  := ""
    Local cNum := "" //C5_NUM
    //dados pedido
    Local aCabec   := {}
    Local aItens   := {}
    Local aLinha   := {}
    Local bCliEx   := .F.
    //
    Local nHandle := FCreate(cLogDir + "\log_importacao_xml_" + FWTimeStamp() + ".txt")
    //retorno do pedido
    Local aRet     := {}
    // Contadores
    Local nTotal   := 0
    Local nAtual   := 0
    Local nErrCount := 0
	Local cNumItem := '00'
	// Diretórios para copiar Máquina>Servidor
	Local cDirSrv  := '\system\'
	Local lOk      := .F.
	Local lSys     := .F.

	cDir      := SUPERGETMV("MV_SLXML", .F., "C:\Imp\TotalVoice")
    cNewDir   := SUPERGETMV("MV_SVXML", .F., "C:\Imp\TotalVoice\Pronto")
    cLogDir   := SUPERGETMV("MV_LGXML", .F., "C:\Imp\TotalVoice\Logs")
    cProdIn   := SUPERGETMV("MV_PIXML", .F., "000630")
    cNatIn    := SUPERGETMV("MV_NIXML", .F., "1014")
    cTesIn    := SUPERGETMV("MV_TIXML",.F., "501")
    cCCIn     := SUPERGETMV("MV_CCIXML",.F., "3010201")//"301060admin	1")
    cProdEx   := SUPERGETMV("MV_PEXML",.F., "000647")
    cNatEx    := SUPERGETMV("MV_NEXML",.F., "1015")
    cTesEx    := SUPERGETMV("MV_TEXML",.F., "503")
    cCCEx     := SUPERGETMV("MV_CCEXML",.F., "3010201")//"3010602")

	ADIR( cDir + "\" + cMascara , aFiles)
    nTotal	:= LEN(aFiles)
    ProcRegua(nTotal)

    for cur := 1 to nTotal  
        PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0601' MODULO 'FAT'
	
		
		If File(cDir+"\"+aFiles[cur]) 															// Se o arquivo existir
            aFile := Directory(cDir+"\"+aFiles[cur]) 											// Pega o tamanho do arquivo
			lOk := .T. 																			// Valida erros no parser
			lSys := .F. 																		// Valida se foi usado a pasta system
			cMsgLog := "" 																		// Mensagem no arquivo log
			If aFile[1][2] < 63000 																// Valida o tamanho do xml atual
				nAtual++ 																		// Processamento
				IncProc("Analisando arquivos " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
				oLido := XmlParser(MemoRead(cDir+"\"+aFiles[cur]), cReplace, @cErros, @cAvisos) // Lendo o arquivo com XMLParser (lê a string)
				
				If !Empty(cAvisos) // Se tiver avisos, mostra no log
					conout(cAvisos)
					cMsgLog += " -- AVISO leitura de arquivo " + aFiles[cur] + " " + cAvisos  + CRLF
					cMsgLog += Repl("=",50) + CRLF
					lOk := .F.
				EndIf

				If !Empty(cErros) // Se tiver erros, mostra no log e segue para o proximo arquivo
					conout(cErros)
					cMsgLog += " -- ERRO Leitura de arquivo " + aFiles[cur] + " " + cErros  + CRLF
					cMsgLog += Repl("=",50) + CRLF
					lOk := .F.
				EndIf

			Else // Xml maiores que 64k usam XMLParserFile por isso arquivo no system
				nAtual++ // Processamento 
				If __CopyFile(cDir+"\"+aFiles[cur], cDirSrv+aFiles[cur]) // Copia para system
					//FErase( cDir+"\"+aFiles[cur] ) // Apaga do usuário
					IncProc("Analisando arquivos " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
					oLido := XMLParserFile(cDirSrv+aFiles[cur], cReplace, @cErros, @cAvisos)
					lSys := .T. // Valida que foi usado a System
				Else 
					cMsgLog += "Falha na cópia do arquivo " + aFiles[cur] + " para a pasta system do servidor. Verifique."  + CRLF
					lOk := .F. // Erro no parser do Xml
				Endif 
					
				If !Empty(cAvisos) // Se tiver avisos, mostra no log
					conout(cAvisos)
					cMsgLog += " -- AVISO leitura de arquivo " + aFiles[cur] + " " + cAvisos  + CRLF
					cMsgLog += Repl("=",50) + CRLF
					lOk := .F. // Erro no parser do xml
				EndIf

				If !Empty(cErros) // Se tiver erros, mostra no log e segue para o proximo arquivo
					conout(cErros)
					cMsgLog += " -- ERRO Leitura de arquivo " + aFiles[cur] + " " + cErros  + CRLF
					cMsgLog += Repl("=",50) + CRLF
					lOk := .F. // Erro no parser do xml
				EndIf
			EndIf 

			If lOk // Se deu sucesso no parser
				IIF( Select('T_SFT')  !=0, T_SFT->(DbCLoseArea()  ), ) // Busca se já foi importado o XML
				cQuery := "SELECT * FROM " + RetSqlName("SFT") + " WHERE D_E_L_E_T_ <> '*' AND FT_FILIAL = '"+xFilial("SFT")+"' AND FT_NFISCAL = '"+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+"' AND FT_SERIE = 'RSC'"
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SFT", .F., .T.)
				
				cMsgLog += Repl("=",50) + CRLF
				cMsgLog += "NF " + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT + " INÍCIO" + CRLF

				If !Empty(T_SFT->FT_NFISCAL) // Busca as notas na SFT
					If oLido:_NFSE:_NF:_SITUACAO_CODIGO_NFSE:TEXT <> "1" // Valida se o Xml é de cancelamento
						cMsgLog += "NF " + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT + " será cancelada" + CRLF
						lDel := U_DelXml(oLido) // Chama a deleção da NF 
						If lDel == .T. // Se deletou
							cMsgLog += "NF " + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT + " cancelada com sucesso." + CRLF
							cMsgLog += Repl("=",50) + CRLF
							If lSys // Se foi usado a System para ler arquivo
								If __CopyFile(cDirSrv+aFiles[cur], cNewDir + "\" + aFiles[cur]) // copia do system para o usuário
									FErase( cDirSrv+aFiles[cur] ) // Apaga da System
								Else 
									cMsgLog += "Erro ao copiar do servidor para usuário." + CRLF
									cMsgLog += Repl("=",50) + CRLF
								EndIf 
							Else // Se só usou a pasta do usuário, coloca na pasta pronto
								FRENAME( cDir + "\" + aFiles[cur], cNewDir + "\" + aFiles[cur], NIL, .F.)
							Endif
							FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
							Loop // Próximo xml
						endif 
					endif 
				endif 
			Endif 
		endif 
		RESET ENVIRONMENT
	Next 
return

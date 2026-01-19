#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: XmlMexLeitura.PRW                                                               ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada     	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       		                  ##
// Data......: 08/06/2021                                                                 ##
// Objetivo..: Ler os Xml da Zenvia Mexico                                                ##
//                                                                                        ##
// #########################################################################################

User Function LerXmlMex() 

    Local cDir     := SUPERGETMV("MV_SLXMLM" ,.F., "C:\Imp\Mexico") // Diretório para ler os arquivos xml
    Local cNewDir  := SUPERGETMV("MV_SVXMLM" ,.F., "C:\Imp\Mexico\Pronto") // Diretório para mover arquivos lidos com sucesso
    Local cLogDir  := SUPERGETMV("MV_LGXMLM" ,.F., "C:\Imp\Mexico\Logs") // Diretório para geracao de logs
	Local cCancDir := SUPERGETMV("MV_CANCXML" ,.F., "C:\Imp\Mexico\Cancelamentos") // Diretório para cancelamento de titulos
    //Local cProdIn := SUPERGETMV("MV_PIXMLM" ,.F., "000630") // Cod produto interno
    Local cNatIn   := SUPERGETMV("MV_NIXMLM" ,.F., "1000") // Natureza
	Local cNatEx   := SUPERGETMV("MV_NEXML",.F., "1005") // Natureza estrangeiro */

	Local nValIVA  := 0
	Local nMoeda   := 0
	Local nValCruz := 0 
	Local nValTaxa := 0
	Local cE1_NUM  := ''
	Local cCliente := ''
	Local cQuery   := ''
	Local cHist    := 'IMPORTACAO XML MEXICO'
	Local aVetor   := {}
	Local oXml

    // Prepara Doc
    //Local cDoc     := ""
	//Local cCGC     := ""
    Local cMascara  := "ZME201027JTA*.xml"
    Local cReplace  := "_"
    Local aFiles    := {}
	Local aFilesCan := {}
    //Local nCli     := -1
	//Local cur,yY   := 0

    // Log xml 
    Local cErros  := ""
    Local cAvisos := ""
	Local aFile   := {}
    Local nHandle := -1
	Local cMsgLog := ""

    /*// Dados pedido
    Local aCabec   := {}
    Local aItens   := {}
    Local aLinha   := {}
    Local bCliEx   := .F.

    // Retorno do pedido
    Local aRet     := {}*/

    // Contadores
    Local nTotal    := 0
    Local nAtual    := 0
    Local nErrCount := 0
	Local cur       := 0

	// Cria os diretórios dos arquivos
	Iif (ExistDir('C:\Imp\Mexico')              ,,MakeDir('C:\Imp\Mexico'))
	Iif (ExistDir('C:\Imp\Mexico\Pronto')       ,,MakeDir('C:\Imp\Mexico\Pronto'))
	Iif (ExistDir('C:\Imp\Mexico\Logs')         ,,MakeDir('C:\Imp\Mexico\Logs'))
	Iif (ExistDir('C:\Imp\Mexico\Cancelamentos'),,MakeDir('C:\Imp\Mexico\Cancelamentos'))

	nHandle := FCreate(cLogDir + "\log_importacao_xml_" + FWTimeStamp() + ".txt")

	If nHandle < 0
		MsgAlert("Erro ao criar arquivo de Log. Avise o administrador do sistema.")
		Return
	EndIf

    ADIR( cDir + "\" + cMascara , aFiles)
	ADIR(cCancDir + "\*.xml",aFilesCan)
    nTotal	:= LEN(aFiles)
	nTotalCanc := Len(aFilesCan)
    ProcRegua(nTotal)

    for cur := 1 to nTotal  
        If File(cDir+"\"+aFiles[cur]) 						// Se o arquivo existir
            cE1_NUM  := '' 									// Reseta as variáveis pro próximo arquivo xml
			cCliente := '' 									// Reseta as variáveis pro próximo arquivo xml
			cData    := '' 									// Reseta as variáveis pro próximo arquivo xml
			nValor   := 0  									// Reseta as variáveis pro próximo arquivo xml
			nValIVA  := 0  									// Reseta as variáveis pro próximo arquivo xml
			nValCruz := 0                                   // Reseta as variáveis pro próximo arquivo xml
			aFile := Directory(cDir+"\"+aFiles[cur]) 		// Pega o tamanho do arquivo
			lOk := .T. 										// Valida erros no parser
			lSys := .F. 									// Valida se foi usado a pasta system
			cMsgLog := "" 									// Mensagem no arquivo log
			nAtual++ 										// Processamento
			IncProc("Analisando arquivos " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
			oXml := XmlParser(MemoRead(cDir+"\"+aFiles[cur]), cReplace, @cErros, @cAvisos) // Lendo o arquivo com XMLParser (lê a string)
				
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

			// Recebe o número da NFSe
			cE1_NUM := StrZero(Val(SubStr(aFiles[cur],22,At('_',aFiles[cur],22) - 22)),9)

			If Empty(cE1_NUM)
				lOk := .F.
				cMsgLog += 'Numero do titulo vazio para o arquivo ' + aFiles[cur] + CRLF
			EndIf 

			// Valida se o arquivo já foi importado
			IIF( Select('T_XML')  !=0, T_XML->(DbCLoseArea()  ), ) 
			cQuery := "SELECT E1_ZENFATU FROM " + RetSQLName("SE1") + " WHERE E1_ZENFATU = '" + cE1_NUM + "' AND D_E_L_E_T_ = '' "
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_XML", .T., .T. )

			If T_XML->(!EOF())
				cMsgLog += 'Arquivo ja incluido.'
				lOk := .F. 
			EndIf 

			// Valida se o cliente está cadastrado
			If oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RFC:TEXT $ 'XAXX010101000|XEXX010101000' // RFC de cliente estrangeiro ou pessoa física
				dbSelectArea("SA1")	
				dbSetOrder(2) // Busca o cliente pelo nome
				If dbSeek( xFilial("SA1") + Upper(SubStr(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT,0,40)) ) 
					cCliente := AllTrim(SA1->A1_COD)
				Else 
					lOk := .F.
					cMsgLog += 'Cliente do arquivo ' + aFiles[cur] + ' Nome: ' + oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_NOMBRE:TEXT + ' nao cadastrado. Cadastre manualmente com o nome presente no XML e rode a importação novamente.' + CRLF
				EndIf 
			Else 
				dbSelectArea("SA1")	
				dbSetOrder(3)
				If !dbSeek( xFilial("SA1") + AllTrim(oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RFC:TEXT) )
					lOk := .F.
					cMsgLog += 'Cliente do arquivo ' + aFiles[cur] + ' RFC: ' + oXml:_CFDI_COMPROBANTE:_CFDI_RECEPTOR:_RFC:TEXT + ' nao cadastrado. Cadastre manualmente e rode a importacao novamente.' + CRLF
				Else 
					cCliente := AllTrim(SA1->A1_COD)
				EndIf 
			EndIf 

			// Valida a data de emissão
			cData := Strtran(SubStr(oXml:_CFDI_COMPROBANTE:_FECHA:TEXT,0,10),'-','')
			
			If Empty(cData)
				lOk := .F.
				cMsgLog += 'Data invalida do arquivo ' + aFiles[cur] + CRLF
			Else 
				dDataBase := StoD(cData)
			EndIf 

			// Valida o valor Total e Imposto IVA
			If oXml:_CFDI_COMPROBANTE:_MONEDA:TEXT == 'MXN' // Peso Mexicano possui IVA
				nValor   := Val(oXml:_CFDI_COMPROBANTE:_TOTAL:TEXT) 
				nValCruz := Val(oXml:_CFDI_COMPROBANTE:_TOTAL:TEXT) 
				nValIVA  := Val(oXml:_CFDI_COMPROBANTE:_TOTAL:TEXT) - Val(oXml:_CFDI_COMPROBANTE:_SUBTOTAL:TEXT)
				nMoeda   := 1
			Else 
				nValor   := Val(oXml:_CFDI_COMPROBANTE:_TOTAL:TEXT) 
				nValCruz := Val(oXml:_CFDI_COMPROBANTE:_TOTAL:TEXT)*Val(oXml:_CFDI_COMPROBANTE:_TIPOCAMBIO:TEXT)
				nMoeda   := 2
				nValTaxa := Val(oXml:_CFDI_COMPROBANTE:_TIPOCAMBIO:TEXT)
			EndIf 

			If ((nValor == 0 .OR. nValIVA == 0) .AND. nMoeda == 1 .AND. AllTrim(SA1->A1_EST) <> 'EX') .OR. (AllTrim(SA1->A1_EST) == 'EX' .AND. nValor == 0)
				lOk := .F. 
				cMsgLog += 'Valor total ou IVA zerados do arquivo ' + aFiles[cur] + CRLF
			EndIf 

			If lOk // Se deu sucesso no parser
				aAdd( aVetor, { "E1_FILIAL"		, xFilial("SE1")   , NIl } )							
				aAdd( aVetor, { "E1_PREFIXO"	, 'MEX'			   , NIL } )
	        	aAdd( aVetor, { "E1_NUM"    	, cE1_NUM		   , NIL } )
	        	aAdd( aVetor, { "E1_PARCELA"	, '01'			   , NIL } )
	        	aAdd( aVetor, { "E1_TIPO"   	, 'NF '			   , NIL } )
	        	aAdd( aVetor, { "E1_CLIENTE"	, cCliente		   , NIL } )
	        	aAdd( aVetor, { "E1_LOJA"		, '01'			   , NIL } )
	        	aAdd( aVetor, { "E1_EMISSAO"	, StoD(cData)      , NIL } )
	        	aAdd( aVetor, { "E1_VENCTO"		, (StoD(cData)+20) , NIL } )
	        	aAdd( aVetor, { "E1_VENCREA"	, (StoD(cData)+20) , NIL } )
	        	aAdd( aVetor, { "E1_VALOR"		, nValor		   , NIL } )
				aAdd( aVetor, { "E1_VLCRUZ"     , nValCruz         , NIL } )
				aAdd( aVetor, { "E1_ZENIVA"	    , nValIVA		   , NIL } )	        	 		        	
	        	aAdd( aVetor, { "E1_HIST"		, cHist            , NIL } )
				aAdd( aVetor, { "E1_ZENFATU"    , cE1_NUM          , NIL } )
				aAdd( aVetor, { "E1_ITEMCTA"    , '14062949069484' , NIL } )
				aAdd( aVetor, { "E1_CCUSTO"     , '14002'          , NIL } )
				aAdd( aVetor, { "E1_MOEDA"      , nMoeda           , NIL } )
				aAdd( aVetor, { "E1_TXMOEDA"    , nValTaxa         , NIL } )
				
				If AllTrim(SA1->A1_EST) == 'EX'
					aAdd( aVetor, { "E1_NATUREZ"    , cNatEx       , NIL } )
				Else 
					aAdd( aVetor, { "E1_NATUREZ"    , cNatIn       , NIL } )
				EndIf 
				
	 			lMsErroAuto    := .F.    
				//lAutoErrNoFile := .T.
				MsExecAuto( { |x,y| FINA040(x,y)} , aVetor, 3 ) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
				aVetor := {}

				if !lMsErroAuto    
                    cMsgLog += "Titulo incluido com sucesso. Arquivo: " + aFiles[cur] + CRLF
					cMsgLog += Repl("=",50) + CRLF

					If __CopyFile(cDir+ "\" +aFiles[cur], cNewDir + "\" + aFiles[cur]) // Copia para pasta bkp
						FErase( cDir+"\"+aFiles[cur] ) // Apaga do usuário
					EndIf 
	            else
	            	nErrCount++
					cMsgLog += "Erro na inclusao do titulo no arquivo: " + aFiles[cur] + CRLF
	            endif
			EndIf
        EndIf
		FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
		Sleep(1000)
    Next cur // loop arquivos


	For cur := 1 to nTotalCanc 
		lOk := .T. 
		If File(cCancDir+"\"+aFilesCan[cur])
			oXml := XmlParser(MemoRead(cCancDir+"\"+aFilesCan[cur]), cReplace, @cErros, @cAvisos) // Lendo o arquivo com XMLParser (lê a string)
		If !Empty(cAvisos) // Se tiver avisos, mostra no log
				conout(cAvisos)
				cMsgLog += " -- AVISO leitura de arquivo " + aFilesCan[cur] + " " + cAvisos  + CRLF
				cMsgLog += Repl("=",50) + CRLF
				lOk := .F.
			EndIf
		Endif

		If !Empty(cErros) // Se tiver erros, mostra no log e segue para o proximo arquivo
			conout(cErros)
			cMsgLog += " -- ERRO Leitura de arquivo " + aFilesCan[cur] + " " + cErros  + CRLF
			cMsgLog += Repl("=",50) + CRLF
			lOk := .F.
		EndIf

		cE1_NUM := StrZero(Val(SubStr(aFilesCan[cur],22,At('_',aFilesCan[cur],22) - 22)),9)
		cData := Strtran(SubStr(oXml:_CFDI_COMPROBANTE:_FECHA:TEXT,0,10),'-','')


		If Empty(cE1_NUM)
			lOk := .F.
			cMsgLog += 'Numero do titulo vazio para o arquivo ' + aFilesCan[cur] + CRLF
		EndIf 

		
		IIF( Select('T_XML')  !=0, T_XML->(DbCLoseArea()), ) 
		
		cQuery := "select * from "+ RetSQLName("SE1") + " where E1_NUM = '"+ cE1_NUM +"'  and D_E_L_E_T_ <> '*'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_XML", .T., .T. )

		If T_XML->(EOF())
			cMsgLog += 'Arquivo ja excluido ou nao encontrado'
			lOk := .F. 
		Else 
			If lOk
				//EXCLUIR O TITULO
				aVetor := {{ "E1_PREFIXO"  , T_XML->E1_PREFIXO, NIL },;
            			   { "E1_NUM"      , T_XML->E1_NUM, NIL },;
            			   { "E1_TIPO"     , T_XML->E1_TIPO, NIL },;
            			   { "E1_NATUREZ"  , T_XML->E1_NATUREZ, NIL },;
            			   { "E1_CLIENTE"  , T_XML->E1_CLIENTE, NIL },;
            			   { "E1_LOJA"     , T_XML->E1_LOJA, NIL },;
            			   { "E1_EMISSAO"  , T_XML->E1_EMISSAO, NIL },;
            			   { "E1_VENCTO"   , T_XML->E1_VENCTO, NIL },;
            			   { "E1_VENCREA"  , T_XML->E1_VENCREA, NIL },;
            			   { "CBCOAUTO"    , T_XML->E1_PORTADO, NIL },;
            			   { "CAGEAUTO"    , T_XML->E1_AGEDEP, NIL },;
            			   { "CCTAAUTO"    , T_XML->E1_CONTA, NIL },;
            			   { "E1_VALOR"    , T_XML->E1_VALOR, NIL }}
				
				lMsErroAuto := .F.
				MsExecAuto( { |x,y| FINA040(x,y)} , aVetor, 5 ) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

				if !lMsErroAuto    
					cMsgLog += "Titulo Excluido com sucesso. Arquivo: " + aFilesCan[cur] + CRLF
					cMsgLog += Repl("=",50) + CRLF

					If __CopyFile(cCancDir+ "\" +aFilesCan[cur], cNewDir + "\" + aFilesCan[cur]) // Copia para pasta bkp
						FErase( cCancDir+"\"+aFilesCan[cur] ) // Apaga do usuário
					EndIf 
				else
					nErrCount++
					cMsgLog += "Erro na exclusao do titulo no arquivo: " + aFilesCan[cur] + CRLF
				endif
			endif
			FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
			Sleep(1000)
		endif
    Next cur // loop arquivos

	if (nErrCount > 0)
		MsgAlert( cValtoChar(nErrCount) + " erros ocorreram. Verifique o log em: " + cLogDir )
	endif
	FClose(nHandle)
Return

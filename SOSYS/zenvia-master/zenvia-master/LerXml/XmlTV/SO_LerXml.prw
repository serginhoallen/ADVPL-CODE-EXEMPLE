//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"

/*---------------------------------------------------------------------*
 | Func:  fLeXML                                                       |
 | Autor: Daniel Atilio                                                |
 | Data:  17/08/2016                                                   |
 | Desc:  Função que faz a leitura do arquivo XML                      |
 *---------------------------------------------------------------------*/
        
User Function SOLerXML()
    //parametros
    //diretorio de leitura
    Local cDir      := SUPERGETMV("MV_SLXML", .F., "C:\Imp\TotalVoice")
    //diretorio para mover arquivos lidos com sucesso
    Local cNewDir   := SUPERGETMV("MV_SVXML", .F., "C:\Imp\TotalVoice\Pronto")
    //diretorio para geracao de logs
    Local cLogDir   := SUPERGETMV("MV_LGXML", .F., "C:\Imp\TotalVoice\Logs")
    //cod produto interno
    Local cProdIn   := SUPERGETMV("MV_PIXML", .F., "000630")
    //Natureza
    Local cNatIn    := SUPERGETMV("MV_NIXML", .F., "1014")
    //TES
    Local cTesIn    := SUPERGETMV("MV_TIXML",.F., "501")
    //Un. Negócio
    //Local cUNIn     := SUPERGETMV("MV_UIXML",.F., "7") // verificar
    //Conta Contábil
    Local cCCIn     := SUPERGETMV("MV_CCIXML",.F., "3010201")//"301060admin	1")
    /*Cód. Serv
    Local cCSIn     := SUPERGETMV("MV_CIXML",.F., "1.05")
    //ISS 
    Local cISSin    := SUPERGETMV("MV_IIXML",.F., "") //verificar
    */
    //cod produto externo
    Local cProdEx   := SUPERGETMV("MV_PEXML",.F., "000647")
    //Natureza
    Local cNatEx    := SUPERGETMV("MV_NEXML",.F., "1015")
    //TES
    Local cTesEx    := SUPERGETMV("MV_TEXML",.F., "503")
    //Un. Negócio
    //Local cUNEx     := SUPERGETMV("MV_UEXML",.F., "7") //verificar
    //Conta Contábil
    Local cCCEx     := SUPERGETMV("MV_CCEXML",.F., "3010201")//"3010602")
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

    ADIR( cDir + "\" + cMascara , aFiles)
    nTotal	:= LEN(aFiles)
    ProcRegua(nTotal)

    for cur := 1 to nTotal  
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
						lDel := U_DelXml(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT) // Chama a deleção da NF 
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
						Else // Erro na deleção
							cMsgLog += "Erro ao cancelar a NF " + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT + CRLF
							nErrCount++ 
							cMsgLog += Repl("=",50) + CRLF
							If lSys // Se foi usado a System para ler o arquivo
								If __CopyFile(cDirSrv+aFiles[cur], cDir + "\" + aFiles[cur]) // copia do system para o usuário
									FErase( cDirSrv+aFiles[cur] ) // Apaga no servidor
								Else 
									cMsgLog += "Erro ao copiar do servidor para usuário."
								EndIf
							EndIf // Se só usou a pasta do usuário, deixa o arquivo parado
							FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
							Loop // Próximo xml
						EndIf 
					EndIf
					// Se não e um xml de cancelamento o xml já foi importado
					cMsgLog += "NF "+ AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT) + " já foi importada. Verifique." + CRLF
					cMsgLog += Repl("=",50) + CRLF
					nErrCount++
					
					If lSys // Se foi usado a system para ler o arquivo
						If __CopyFile(cDirSrv+aFiles[cur], cDir + "\" + aFiles[cur]) // Copia do system de volta pro usuário
							FErase( cDirSrv+aFiles[cur] ) // Apaga do system
						Endif // Se não, não altera o arquivo
					EndIf
					FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
					Loop // Próximo xml
				EndIf

				T_SFT->(dbCloseArea()) // Fecha a pesquisa de importação
				
                aCabec   := {} // monta aDados para enviar 
                aItens   := {}
                aLinha   := {}

        		//preenche array aDados
        		//le dados do cliente
        		//cpf cnpj para pesquisa oLido:_TOMADOR:_CPFCNPJ:TEXT
                
				//If oLido:_NFSE:_TOMADOR:_TIPO:TEXT == "1" .OR. oLido:_NFSE:_TOMADOR:_TIPO:TEXT == "2" // Se for pessoa Fisica ou Jurídica
					cCGC := StrTran(oLido:_NFSE:_TOMADOR:_CPFCNPJ:TEXT,".","")
					cCGC := StrTran(cCGC,"/","")
					cCGC := StrTran(cCGC,"-","")														 // Pega o CNPJ/CPF
					Do Case // Valida o tamanho do CPF/CNPJ
						Case len(cCGC) == 13                           // Valida CNPJ para adicionar '0' na busca
							cCGC := "0"+cCGC
						Case len(cCGC) == 12
							cCGC := "00"+cCGC
						Case len(cCGC) == 10                           // Valida CPF para adicionar '0' na busca
							cCGC := "0"+cCGC
						Case len(cCGC) == 09
							cCGC := "00"+cCGC
					EndCase
					SA1->(dbSetOrder(3))                
					If SA1->(! MsSeek(xFilial("SA1") + cCGC )) // Busca se o cliente existe pelo CNPJ/CPF
						cMsgLog += "Cliente não encontrado. Será feito o cadastro automático para a NF "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+"." +CRLF
						nCli := -1 // // Cadastra o cliente do Xml 
						nCli := U_CliXml(oLido) // 0-mais de uma cidade 1-Erro execauto 2-sucesso 3-Não encontrou país estrangeiro 4-Buscou cidade, não encontrou e não encontrou tag de estrangeiro
						
						Do Case // Erros ao incluir o cliente
							Case nCli == 0
								cMsgLog += "Cidade do Xml com mais de um estado ou não foi encontrada. Favor cadastrar manualmente." + CRLF
								nErrCount++
								cMsgLog += Repl("=",50) + CRLF
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
							Case nCli == 1 // Caso não consiga realizar o cadastro pelo execauto
								cMsgLog += "Erro ao cadastrar o Cliente da NF "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+". Verifique." + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop 
							Case nCli == 2 // cadastrou, busca na sa1 após o cadastro
								cMsgLog += "Cliente cadastrado com sucesso." + CRLF
								SA1->(dbSetOrder(3)) 
								If SA1->(! MsSeek(xFilial("SA1") + cCGC )) // Busca o cliente novamente
									cMsgLog += "CPF/CNPJ não encontrado do Xml "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+" após o cadastro do cliente. Verifique."+ CRLF
									cMsgLog += Repl("=",50) + CRLF
									nErrCount++
									FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
									Loop
								EndIf
							Case nCli == 3
								cMsgLog += "Codigo do estado e cidade nao existe"+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+" Favor cadastrar manualmente."+ CRLF
								cMsgLog += Repl("=",50) + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
							Case nCli == 4
								cMsgLog += "Cidade não encontrada e cliente não é estrangeiro" +CRLF
								cMsgLog += Repl("=",50) + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
						EndCase
					EndIf 
				/*ElseIf oLido:_NFSE:_TOMADOR:_TIPO:TEXT <> "2"
					SA1->(dbSetOrder(2))                
					If SA1->(! MsSeek(xFilial("SA1") + PadR( UPPER(OLIDO:_NFSE:_TOMADOR:_NOME_RAZAO_SOCIAL:TEXT) , TamSX3("A1_NOME")[01] ) + "01" )) // Busca pelo nome do Cliente estrangeiro
						cMsgLog += "Cliente estrangeiro não encontrado. Será feito o cadastro automático para a NF "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+"." +CRLF
						nCli := -1 // // Cadastra o cliente do Xml 
						nCli := U_CliXml(oLido) // 0-mais de uma cidade 1-Erro execauto 2-sucesso 3-Não encontrou país estrangeiro 4-Buscou cidade, não encontrou e não encontrou tag de estrangeiro
						
						Do Case // Erros ao incluir o cliente
							Case nCli == 0
								cMsgLog += "Cidade do Xml com mais de um estado ou não foi encontrada. Favor cadastrar manualmente." + CRLF
								nErrCount++
								cMsgLog += Repl("=",50) + CRLF
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
							Case nCli == 1 // Caso não consiga realizar o cadastro pelo execauto
								cMsgLog += "Erro ao cadastrar o Cliente da NF "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+". Verifique." + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop 
							Case nCli == 2 // cadastrou, busca na sa1 após o cadastro
								cMsgLog += "Cliente cadastrado com sucesso." + CRLF
								SA1->(dbSetOrder(2)) 
								If SA1->(! MsSeek(xFilial("SA1") + UPPER(OLIDO:_NFSE:_TOMADOR:_NOME_RAZAO_SOCIAL:TEXT) )) // Busca pelo nome do Cliente estrangeiro novamente
									cMsgLog += "Nome do cliente não encontrado do Xml "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+" após o cadastro do cliente. Verifique."+ CRLF
									cMsgLog += Repl("=",50) + CRLF
									nErrCount++
									FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
									Loop
								EndIf
							Case nCli == 3
								cMsgLog += "País não encontrado do Xml "+AllTrim(oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT)+" para cliente estrangeiro. Favor cadastrar manualmente."+ CRLF
								cMsgLog += Repl("=",50) + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
							Case nCli == 4
								cMsgLog += "Cidade não encontrada e cliente não é estrangeiro"
								cMsgLog += Repl("=",50) + CRLF
								nErrCount++
								FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
								Loop
						EndCase */
					//EndIf 
				//EndIf
				// Monta os arrays para criar o pedido de venda
				cNum := GetSxeNum("SC5", "C5_NUM")
				//cNum := GetSxeNum("SC5","SC5010")  
	            ConfirmSx8()
				aadd(aCabec, {"C5_NUM"      , cNum                                  , Nil })
				aadd(aCabec, {"C5_TIPO"     , "N"                                   , NIL })
				aadd(aCabec, {"C5_CLIENTE"  , SA1->A1_COD                           , Nil })
				aadd(aCabec, {"C5_LOJACLI"  , SA1->A1_LOJA                          , Nil })
				if(SA1->A1_PAIS <> "105")
					aadd(aCabec, {"C5_NATUREZ"  , cNatEx                            , Nil })
				Else 
					aadd(aCabec, {"C5_NATUREZ"  , cNatIn                            , Nil })
				EndIf 
				aAdd(aCabec, {"C5_MOEDTIT"	, 1	                                    , Nil })
				aAdd(aCabec, {"C5_MOEDA"	, 1                                     , Nil })
				aAdd(aCabec, {"C5_EMISSAO"	, CtoD(oLido:_NFSE:_NF:_DATA_NFSE:TEXT)	, Nil })
				aAdd(aCabec, {"C5_TIPOCLI"	, "F"                                   , Nil })
				aAdd(aCabec, {"C5_ZENIMP"	, "S"                                   , Nil })
				if empty(SA1->A1_COND)
					aadd(aCabec, {"C5_CONDPAG", "519"                               , Nil })
				else
					aadd(aCabec, {"C5_CONDPAG", SA1->A1_COND						, Nil })
				endif
				aadd(aCabec, {"C5_XMLNUM", oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT        , Nil })
				aadd(aCabec, {"C5_XMLDAT", CtoD(oLido:_NFSE:_NF:_DATA_NFSE:TEXT)    , Nil })
				bCliEx := .F.
				if(SA1->A1_PAIS <> "105")
					bCliEx := .T.
				endif

				If valtype(oLido:_NFSE:_ITENS:_LISTA) == "A" // Xml Com múltiplos itens
					cNumItem := '00' // Reseta a variável de item 
					For yY = 1 to len(oLido:_NFSE:_ITENS:_LISTA)
						aLinha := {}
						cNumItem := Soma1(cNumItem)
						aadd(aLinha,{"C6_ITEM"       , cNumItem , Nil})
						if (bCliEx) 
							aadd(aLinha,{"C6_PRODUTO", cProdEx  , Nil})
							aadd(aLinha,{"C6_TES"    , cTesEx   , Nil})
							aadd(aLinha,{"C6_CONTA"  , cCCEx    , Nil})
						else
							aadd(aLinha,{"C6_PRODUTO", cProdIn  , Nil})
							aadd(aLinha,{"C6_TES"    , cTesIn   , Nil})
							aadd(aLinha,{"C6_CONTA"  , cCCIn    , Nil})
						endif
						aadd(aLinha,{"C6_QTDVEN" , val(oLido:_NFSE:_ITENS:_LISTA[yY]:_UNIDADE_QUANTIDADE:TEXT)                      , Nil })
						aadd(aLinha,{"C6_PRCVEN" , val(StrTran(StrTran(oLido:_NFSE:_ITENS:_LISTA[yY]:_UNIDADE_VALOR_UNITARIO:TEXT,".",""),",",".")) , Nil })
						aadd(aLinha,{"C6_VALOR"  , val(oLido:_NFSE:_ITENS:_LISTA[yY]:_UNIDADE_QUANTIDADE:TEXT) * val(StrTran(StrTran(oLido:_NFSE:_ITENS:_LISTA[yY]:_UNIDADE_VALOR_UNITARIO:TEXT,".",""),",",".")) , Nil })
						aAdd(aLinha,{"C6_QTDLIB" , val(oLido:_NFSE:_ITENS:_LISTA[yY]:_UNIDADE_QUANTIDADE:TEXT)     , Nil })
						aadd(aItens, aLinha)
					Next yY // loop itens
				Else // Xml com um item
					aLinha := {}
					aadd(aLinha,{"C6_ITEM"       , "01"    , Nil })
					if (bCliEx) 
						aadd(aLinha,{"C6_PRODUTO", cProdEx , Nil })
						aadd(aLinha,{"C6_TES"    , cTesEx  , Nil })
						aadd(aLinha,{"C6_CONTA"  , cCCEx   , Nil })
					else
						aadd(aLinha,{"C6_PRODUTO", cProdIn , Nil })
						aadd(aLinha,{"C6_TES"    , cTesIn  , Nil })
						aadd(aLinha,{"C6_CONTA"  , cCCIn   , Nil })
					endif
					aadd(aLinha,{"C6_QTDVEN", val(oLido:_NFSE:_ITENS:_LISTA:_UNIDADE_QUANTIDADE:TEXT    )                      , Nil })
					aadd(aLinha,{"C6_PRCVEN", val(StrTran(StrTran(oLido:_NFSE:_ITENS:_LISTA:_UNIDADE_VALOR_UNITARIO:TEXT,".",""),",",".")) , Nil })
					aadd(aLinha,{"C6_VALOR" , val(oLido:_NFSE:_ITENS:_LISTA:_UNIDADE_QUANTIDADE:TEXT    ) * val(StrTran(StrTran(oLido:_NFSE:_ITENS:_LISTA:_UNIDADE_VALOR_UNITARIO:TEXT,".",""),",",".")), Nil })
					aAdd(aLinha,{"C6_QTDLIB", val(oLido:_NFSE:_ITENS:_LISTA:_UNIDADE_QUANTIDADE:TEXT    )                      , Nil })
					aadd(aItens, aLinha)
				EndIf
                
	            aRet :=  U_SO_MTA410I(aCabec, aItens, 3, .F.) // Chama metodo para inclusao de pedido
                
				if aRet[1]    
                    cMsgLog += "Pedido incluido com sucesso." + CRLF
					cDoc := Z030DOC( 3,cNum,aItens ) // Inclusao do Documento de Saida - Leandro Marquardt 31/05/2016
					cMsgLog += "Documentos de Saída incluidos com sucesso." + CRLF
					If lSys // Valida se foi usado a system para ler o xml
						If __CopyFile(cDirSrv+aFiles[cur], cNewDir + "\" + aFiles[cur]) // Copia da system para pronto do usuário
							FErase( cDirSrv+aFiles[cur] ) // Apaga da system
							FErase( cDir+"\"+aFiles[cur] ) // Apaga do usuário
						EndIf 
					Else 
						FRENAME( cDir + "\" + aFiles[cur], cNewDir + "\" + aFiles[cur], NIL, .F.) // Coloca o arquivo na pasta pronto
					Endif

	                If nHandle < 0
	            		MsgAlert("Erro durante criação do arquivo de log. " + STR(FERROR()) )
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³FWrite - Comando reponsavel pela gravação do texto.                                                                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cMsgLog += Repl("=",50) + CRLF
						//FWrite(nHandle, cMsgLog)
					EndIf
	            else
	            	nErrCount++
	            	If nHandle < 0
	            		MsgAlert("Erro durante criação do arquivo de log. " + STR(FERROR()) )
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³FWrite - Comando reponsavel pela gravação do texto.                                                                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//FWrite(nHandle, "Erro na criação do pedido de venda" + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT + " - log start" + aRet[2] + " log end --"+ CRLF)
						cMsgLog += "Erro na criação do pedido de venda " + oLido:_NFSE:_NF:_NUMERO_NFSE:TEXT
					EndIf
	            endif
			EndIf
        EndIf
		FWrite(nHandle, cMsgLog) // Grava o log para o arquivo processado
		Sleep(1000)
    Next cur // loop arquivos

	If nHandle < 0
		MsgAlert("Erro durante criação do arquivo de log.")
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³FWrite - Comando reponsavel pela gravação do texto.                                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//FWrite(nHandle, "-- log start -- " + cMsgLog + CRLF)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³FClose - Comando que fecha o arquivo, liberando o uso para outros programas.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//FClose(nHandle)
	EndIf
	
	if (nErrCount > 0)
		MsgAlert( cValtoChar(nErrCount) + " erros ocorreram. Verifique o log em: " + cLogDir )
	endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³FClose - Comando que fecha o arquivo, liberando o uso para outros programas.                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	FClose(nHandle)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Z030DOC  ³ Autor ³ Leandro Marquardt     ³ Data ³31/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera o Documento de Saida.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Z030DOC( nExp01,cExp01,aExp01 )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao de inclusao                                 ³±±
±±³          ³ cExp01 - Numero do PV                                      ³±±
±±³          ³ aExp01 - Array com os itens do PV                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cNota - Numero da NF                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Z030DOC( nOpc,cNumPed,aItens )

	Local aPvlNfs := {}
	Local nI      := 0

	Local cNota   := ""
	Local cSerie  := "RSC"
	
	nOpc := Iif( nOpc == Nil,3,nOpc )
	
	If nOpc == 3
	
		For nI := 1 to Len( aItens )

	    	SC9->(dbSetOrder(1))
			SC9->(dbSeek(xFilial("SC9") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial("SC5") + cNumPed ) )                             //FILIAL+NUMERO
			SC6->(dbSetOrder(1))
			SC6->(dbSeek(xFilial("SC6") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SE4->(dbSetOrder(1))
			SE4->(dbSeek(xFilial("SE4") + SC5->C5_CONDPAG) )                      //FILIAL+CONDPAG
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + aItens[nI][2][2]) )                     //FILIAL+PRODUTO
			SB2->(dbSetOrder(1))
			SB2->(dbSeek(xFilial("SB2") + aItens[nI][2][2] + SC6->C6_LOCAL) )     //FILIAL+PRODUTO+LOCAL
			SF4->(dbSetOrder(1))
			SF4->(dbSeek(xFilial("SF4") + SC6->C6_TES ))                          //FILIAL+CODIGO

			aAdd( aPvlNfs , { cNumPed      ,;     //NUMERO PEDIDO
			                  aItens[nI][1][2] ,; //ITEM PEDIDO
			                  aItens[nI][1][2] ,; //SEQUENCIA
			                  aItens[nI][5][2] ,; //QUANTIDADE
			                  aItens[nI][6][2] ,; //PRECO VENDA
			                  aItens[nI][2][2] ,; //PRODUTO
			                  .F.              ,;
			                  SC9->(RecNo())   ,;
			                  SC5->(RecNo())   ,;
			                  SC6->(RecNo())   ,;
			                  SE4->(RecNo())   ,;
			                  SB1->(RecNo())   ,;
			                  SB2->(RecNo())   ,;
			                  SF4->(RecNo()) })			
                                                                           
		Next nI

        cNota   := MaPvlNfs(aPvlNfs,cSerie,.F.,.F.,.F.,.F.,.F.,0,0,.F.,.F.)
		aPvlNfs := {}

	EndIf

Return( cNota )

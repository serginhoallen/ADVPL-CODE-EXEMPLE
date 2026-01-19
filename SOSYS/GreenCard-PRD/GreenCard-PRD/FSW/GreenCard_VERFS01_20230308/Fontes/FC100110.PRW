#Include "Totvs.ch"
//#include "tbiconn.ch"


/*/{Protheus.doc} FC100110
Rotina para validação e importação do cadastro de clientes
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param 
/*/
User Function FC100110()
Local cAliasArq   := "SA1"
Local cNomeArq    := "Cadastro de Clientes"
Local cPerg       := "FSWC10011"
Local cTitulo     := "Carga de Dados - "+cNomeArq
Local cTexto      := "Objetivo desta rotina é a validação e a importação dos registros do "+cNomeArq+" - ("+cAliasArq+"), a partir de um arquivo CSV conforme layout predefinido."
Local cDescriAux  := "Processando a validação/importação dos registros do arquivo CSV."
Local cPrograma   := cPerg
Local cPath       := "\LOG_IMPORT\"  
Local cCodUsr	  := RetCodUsr()
Local aInfoCustom := {}
Local bProcess    := {|oSelf| Executa(oSelf,cPrograma,cAliasArq,cPath,cCodUsr) }
Local oProcess

Private	cTableName 
Private	cTableAlias

Aadd(aInfoCustom,{"Relatório" ,{ |oCenterPanel| RelLog(oCenterPanel,cPrograma) },"RELATORIO"})
Aadd(aInfoCustom,{"Visualizar",{ |oCenterPanel| Visualiza(oCenterPanel,cPath,cCodUsr)}  ,"WATCH"    })

While .T.
	                        //New(cFunction,cTitle ,bProcess,cDescription,cPerg,aInfoCustom,lPanelAux,nSizePanelAux,cDescriAux,lViewExecute,lOneMeter)
	oProcess := tNewProcess():New(cPrograma,cTitulo,bProcess,cTexto      ,cPerg,aInfoCustom,.T.      ,5            ,cDescriAux,.T.          ,.F. ) 
	IF !oProcess:LEND
	   Exit
	Endif
	
Enddo
 
Return              

/*/{Protheus.doc} Executa
Função para executar a validação ou a importação dos dados.
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param oProcess,cPrograma,cAliasArq,cPath
/*/
Static Function Executa(oProcess,cPrograma,cAliasArq,cPath,cCodUsr)   
	Local aCampos    := {}
	Local aCposTab   := {}
	Local cArqCsv    := Alltrim(MV_PAR01)
	Local cSeek      := cFilAnt+AvKey(cPrograma,"XU_FUNNAME")
	Local cX3Arq     := ''
	Local nX3Cpo     := 0
	Local cData      := ''
	Local aFiles     := Directory(cPath+cCodUsr+"_"+cAliasArq+"*.log", "D")
	Local lError     := .F.
	Local nLinha     := 1
	local nTotCampos := 0
	Local oFile
	Local nY
	Local nI
	Local aAreaSX5 :=SX5->(GetArea())
	Local aAreaCC2 :=CC2->(GetArea())
	Local aAreaSED :=SED->(GetArea())
	Local aAreaACJ :=ACJ->(GetArea())
	Local aAreaSYA :=SYA->(GetArea())
	Local aAreaCT1 :=CT1->(GetArea())
	Local aAreaCCH :=CCH->(GetArea())
	Local aAreaDUY :=DUY->(GetArea())
	Local aAreaSE4 :=SE4->(GetArea())
	Local aAreaSA3 :=SA3->(GetArea())
	Local aAreaDA0 :=DA0->(GetArea())
	Local aAreaSA1 :=SA1->(GetArea())
	Local aAreas   := {aAreaSX5, aAreaCC2, aAreaSED, aAreaSED, aAreaACJ, aAreaSYA, aAreaCT1, aAreaCCH, aAreaDUY, aAreaSE4, aAreaSA3, aAreaDA0, aAreaSA1, GetArea()}

	//Campos que serão utiilzados para validação
	Local nA1_FILIAL	
	Local nA1_COD		
	Local nA1_LOJA		
	Local nA1_EST    	
	Local nA1_COD_MUN	
	
	Local cOperac		:= ""
	Local cChaveSA1		:= ""
	Local cFilAtu		:= ""

	IF MV_PAR02 == 2 .Or. MV_PAR02 == 3 //Importação dos Dados
		IF !MsgNoYes("Confirma o Processamento da Importação dos Dados?")
		Return(.F.)
		Endif
	Endif

	oProcess:SetRegua1(IIF(MV_PAR02=1,3,4))

	//Valida a existencia do arquivo.
	IF !("CSV" $ Upper(cArqCsv))
		Help( Nil, Nil, 'Problema no Arquivo', Nil, 'Esse arquivo não possui a extensão CSV: '+CRLF+cArqCsv, 1, 0, Nil, Nil ,Nil ,Nil ,Nil , {'Verificar a extensão do arquivo.'})
		Return
	Endif

	oFile := FWFileReader():New(cArqCsv)
	IF !oFile:Open()
		Help( Nil, Nil, 'Problema no Arquivo', Nil, 'Não foi possível abrir o arquivo CSV: '+CRLF+cArqCsv, 1, 0, Nil, Nil ,Nil ,Nil ,Nil , {'Verificar se o arquivo está no diretório informado.'})
		Return
	Endif

	SX5->(DBSetOrder(1))
	CC2->(DBSetOrder(1))
	SED->(DBSetOrder(1))
	ACJ->(DBSetOrder(1))
	SYA->(DBSetOrder(1))
	CT1->(DBSetOrder(1))
	CCH->(DBSetOrder(1))
	DUY->(DBSetOrder(1))
	SE4->(DBSetOrder(1))
	SA3->(DBSetOrder(1))
	DA0->(DBSetOrder(1))
	SA1->(DBSetOrder(1))

	//Deleta registros já processados da tabeal SXU
	oProcess:IncRegua1("Deletando Registro de Logs - SXU")

	DBSelectArea("SXU")
	DBSetOrder(1) //XU_FILIAL+XU_FUNNAME
	DBSeek(cSeek)
	While SXU->(!EoF()) .And. SXU->(XU_FILIAL+XU_FUNNAME) == cSeek
		If SXU->XU_USERID == cCodUsr
			RecLock("SXU",.F.)
				DBDelete()
			MsUnlock()
		Endif	
		SXU->(DBSkip())
	Enddo

	//Deleta arquivos de log do MsExecAuto
	For nI:= 1 To Len(aFiles)
		FERASE(cPath+aFiles[nI,1])
	Next

	oProcess:SaveLog("INICIO DO PROCESSAMENTO")
	dDtIni := MsDate()
	cHrIni := Substr(Time(),1,5)

	//Validação dos registros do arquivo
	oProcess:SaveLog("Início da Validação dos Registros no Arquivo CSV")

	oProcess:SetRegua2(100000)

	aCposTab := {}
	aTemp := FWSX3Util():GetAllFields('SA1', .T. ) 
	For nI := 1 To Len(aTemp)
		AAdd(aCposTab, aTemp[nI])
	Next nI
		
	While (oFile:hasLine())
		
		oProcess:IncRegua2("Processando linha:"+Str(nLInha))	
		
		cDadosArq := oFile:GetLine()
		aDadosArq := {}
			
		AADD(aDadosArq, StrTokArr2(cDadosArq, ";", .T.))
		
		IF nLinha == 1
			oProcess:IncRegua1("Validando Dados do Arquivo CSV")

			If aDadosArq[1,1] <> "OPERACAO"
				oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
								"A primeira coluna deve conter OPERACAO, identificando se é I=Inclusão, A=Alteração ou E=Exclusão.",250)); lError := .T.
			Endif

			//Verifica se os campos estão corretos no arquivo CSV.
			For nY := 2 To Len(aDadosArq[1])
				//Verifica se o campo é virtual
				IF GetSx3Cache(aDadosArq[1,nY],"X3_CONTEXT") == "V"
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
									"O Campo  "+aDadosArq[1,nY]+" é Virtual, não pode informar no layout do arquivo.",250)); lError := .T.
				Endif
				//Verifica se o campo é Memo
				IF GetSx3Cache(aDadosArq[1,nY],"X3_TIPO") == "M"
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
									"O Campo  "+aDadosArq[1,nY]+" é Memo, não pode informar no layout do arquivo.",250)); lError := .T.
				Endif
				IF !lError
					cCampo := GetSx3Cache(aDadosArq[1,nY],"X3_CAMPO")
					cTipo  := GetSx3Cache(aDadosArq[1,nY],"X3_TIPO")
					nTaman := GetSx3Cache(aDadosArq[1,nY],"X3_TAMANHO")
					nDecim := GetSx3Cache(aDadosArq[1,nY],"X3_DECIMAL")
					cTitul := GetSx3Cache(aDadosArq[1,nY],"X3_TITULO")
					cX3Arq := GetSx3Cache(aDadosArq[1,nY],"X3_ARQUIVO")
					If (cCampo <> NIL) .And. (cTipo <> NIL) .And. (nTaman <> NIL) .And. (nDecim <> NIL) 
						If (nPos := Ascan(aCampos,{|x| x[1] == cCampo})) = 0 
							AAdd(aCampos, {cCampo, cTipo, nTaman, nDecim, cTitul, cX3Arq })
							If (Substr(cCampo,1,2) <> Substr(cAliasArq,2,2)) //.or. Substr(cCampo,1,3) <> Substr(cAliasArq,1,3))
								oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
												"A nomenclatura do campo "+cCampo+" é diferente da tabela de importação "+cAliasArq+".",250)); lError := .T.
							EndIf
						Else
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
											"O campo "+aDadosArq[1,nY]+" está duplicado no arquivo de importação.",250)); lError := .T.
						Endif	
					Else
						oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
									"O campo "+aDadosArq[1,nY]+" não encontrado no dicionário de dados (SX3).",250)); lError := .T.
					EndIf
				Endif
			Next	

			//Cria a tabela temporaria no banco
			If !lError .And. !Empty(aCampos)
				
				nTotCampos  := Len(aCampos)
				
				//Pega a próximo ALIAS disponível
				While .T. 
					cTableAlias := GetNextAlias()
					IF MSFile(cTableAlias,,"TOPCONN")
						IF MsErase(cTableAlias)
							Exit
						Endif	
					Else
						Exit
					Endif	
				Enddo
				cTableName  := cTableAlias

				AAdd(aCampos, {"LINHA"		, "N", 12, 0 }) // Adiciona o campo LINHA
				AAdd(aCampos, {"OK"   		, "C", 01, 0 }) // Adiciona o campo OK, para identificar quando o registro estiver com erro no MsExecAuto
				AAdd(aCampos, {"OPERACAO"	, "C", 01, 0 })	// Indica se é Inclusão, Alteração ou Exclusão

				DBCreate(cTableName,aCampos,"TOPCONN")

				DbUseArea(.T.,"TOPCONN", cTableName, cTableAlias,.T.,.F.)

				//VALIDA SE TODOS OS CAMPOS OBRIGATÓRIOS ESTÃO NO LAYOUT\\
				For nX3Cpo := 1 To Len(aCposTab) //Varre os campos dessa tabela
					//O campo é obrigatório
					If X3Uso(GetSx3Cache(aCposTab[nX3Cpo],"X3_USADO")) .And. (X3OBRIGAT(aCposTab[nX3Cpo]) .OR. VerByte(GetSx3Cache(aCposTab[nX3Cpo],"X3_RESERV"),7))
						If Ascan(aCampos,{|x| AllTrim(x[1]) == AllTrim(aCposTab[nX3Cpo])}) == 0 //Mas não está no layout
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
								"O campo "+aCposTab[nX3Cpo]+" é obrigatório mas não foi informado no layout.",250)); lError := .T.
						EndIf
					EndIf
				Next nX3Cpo

				//Campos que serão utiilzados para validação
				nA1_FILIAL	:= Ascan(aCampos,{|x| x[1] == Padr("A1_FILIAL"	,10)})
				nA1_COD		:= Ascan(aCampos,{|x| x[1] == Padr("A1_COD"	,10)})
				nA1_LOJA	:= Ascan(aCampos,{|x| x[1] == Padr("A1_LOJA"	,10)})
				nA1_EST		:= Ascan(aCampos,{|x| x[1] == Padr("A1_EST"	,10)})
				nA1_COD_MUN	:= Ascan(aCampos,{|x| x[1] == Padr("A1_COD_MUN"	,10)})

				If lError
					Exit
				Endif	    	    
				
				nLinha++
				Loop
			Else
				Exit
			Endif	    	    
		EndIf

		///////////////////////////// INICIO DAS VALIDAÇÕES /////////////////////////////
		cOperac := ""
		If Len(aDadosArq) >= 1
			cOperac := aDadosArq[1,1]
		Endif
		If .not. cOperac $ "IAE"
			oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
							"A operação deve ser I=Inclusão, A=Alteração ou E=Exclusão.",250)); lError := .T.
		Endif

		IF MV_PAR02 == 1 .Or. MV_PAR02 == 2
			For nY := 1 To Len(aDadosArq[1])-1		
				cCampo := Alltrim(aCampos[nY,1])

				If cCampo == "LINHA" .or. cCampo == "OK"
					Loop
				Endif

				//Valida campo obrigatório
				If X3Uso(GetSx3Cache(cCampo,"X3_USADO")) .And. (X3OBRIGAT(cCampo) .OR. VerByte(GetSx3Cache(cCampo,"X3_RESERV"),7))
					IF Empty(aDadosArq[1,nY+1])
						oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
						"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é obrigatório, mas seu conteudo está vazio no arquivo.",250)); lError := .T.
					Endif
				Endif
				
				Do Case
					//Valida campo do tipo caracter.
					Case aCampos[nY,2] == "C" 
						IF Len(aDadosArq[1,nY+1]) > aCampos[nY,3] //Valida tamanho do campo tipo caracter
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
											"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") possui tamanho máximo de [ "+;
											Alltrim(Str(aCampos[nY,3]))+" ], no arquivo está com [ "+Alltrim(Str(Len(aDadosArq[1,nY+1])))+" ]."+;
											" O conteúdo do arquivo [ "+aDadosArq[1,nY+1]+" ].",250)); lError := .T.
						Else
							//Preenche os dados conforme o tamanho dos campos
							aDadosArq[1,nY+1] := AvKey(Alltrim(aDadosArq[1,nY+1]),cCampo)
						Endif
					//Valida campo do tipo Data					
					Case aCampos[nY,2] == "D" 
						//Tratamento para converter formato DDMMAAAA em DD/MM/AAAA
						If Len(aDadosArq[1,nY+1]) == 8
							cData := SubStr(aDadosArq[1,nY+1], 1, 2) + '/'
							cData += SubStr(aDadosArq[1,nY+1], 3, 2) + '/'
							cData += SubStr(aDadosArq[1,nY+1], 5, 4)
							aDadosArq[1,nY+1] := cData
						EndIf

						IF Len(aDadosArq[1,nY+1]) <> 10
							If !Empty(aDadosArq[1,nY+1])
								oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
												"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") deve possuir 10 caracteres, no arquivo está com [ "+Alltrim(Str(Len(aDadosArq[1,nY+1])))+" ]. Formato correto: DD/MM/AAAA.",250)); lError := .T.
							EndIf	
						ElseIF Empty(CTOD(aDadosArq[1,nY+1]))
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
											"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") está no formato errado, no arquivo está com [ "+Alltrim(aDadosArq[1,nY+1])+" ]. Formato correto: DD/MM/AAAA.",250)); lError := .T.
						Endif	
					//Valida campo do tipo numérico					
					Case  aCampos[nY,2] == "N" 
						IF Empty(aDadosArq[1,nY+1]) 
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
											"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é do tipo numérico, não pode possuir conteúdo vazio.",250)); lError := .T.
						Else
							//Identifica duplicidade de ponto
							nAchou    := 1
							nVezes    := 0
							cConteudo := aDadosArq[1,nY+1]
							While nAchou > 0
								nAchou := AT(".",cConteudo)
								IF nAchou
									cConteudo := STUFF(cConteudo, nAchou, 1, "")   
									nVezes++
								Endif
							Enddo
							IF nVezes >= 2
								oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
												"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é do tipo numérico, está excedendo a quantidade pontos, no arquivo está com [ "+Alltrim(aDadosArq[1,nY+1])+" ].",250)); lError := .T.
							Else
								//Identifica valor negativo
								nAchou := AT("-",cConteudo)
								IF nAchou > 0
									oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
													"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é do tipo numérico, não pode possuir valor negativo, no arquivo está com [ "+Alltrim(aDadosArq[1,nY+1])+" ].",250)); lError := .T.
								Endif
							Endif
							IF !IsDigit(aDadosArq[1,nY+1])
								oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
												"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é do tipo numérico, está com o conteúdo errado, no arquivo está com [ "+Alltrim(aDadosArq[1,nY+1])+" ].",250)); lError := .T.
							Else
								//Identifica valor acima do permitido no dicionário.
								nValPad := Repl("9",aCampos[nY,3])+"."+Repl("9",aCampos[nY,4])
								IF aDadosArq[1,nY+1] > nValPad
									oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
													"O Campo "+Alltrim(aCampos[nY,5])+" ("+Alltrim(cCampo)+") é do tipo numérico, está com o valor acima do permitido, no arquivo está com [ "+Alltrim(aDadosArq[1,nY+1])+" ]. O máximo permitido é "+Repl("9",aCampos[nY,3])+","+Repl("9",aCampos[nY,4]),250)); lError := .T.
								Endif
							Endif	
						Endif
				EndCase   
			Next

			//Verifica campo sem preenchimento
			aNaoVazio := {}		
			AAdd(aNaoVazio,PADR("A1_COD"	,10))
			AAdd(aNaoVazio,PADR("A1_LOJA"   ,10))
					
			For nY:= 1 To Len(aNaoVazio)
				If (nPos := Ascan(aCampos,{ |x| x[1] == aNaoVazio[nY] })) > 0
						If Empty(aDadosArq[1,nPos+1]) 
							oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+; 
											"O conteúdo do campo "+Alltrim(aCampos[nPos,5])+" ("+Alltrim(aCampos[nPos,1])+") não foi preenchido.",250)); lError := .T.
						EndIf
				Endif
			Next

			cFilAtu    := cFilAnt
			If FWModeAccess(cAliasArq) == "E"
				If Empty(aDadosArq[1,nA1_FILIAL+1])
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
						"O modo de compartilhamento da "+cAliasArq+" é exclusivo, mas não foi "+;
						"informada filial no arquivo CSV",250)); lError := .T.
				Else
					If .not. FWFilExist(cEmpAnt, aDadosArq[1,nA1_FILIAL+1])
						oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
							"A filial "+aDadosArq[1,nA1_FILIAL+1]+" não existe.",250)); lError := .T.
					Else
						// para validar os cadastros
						cFilAnt := aDadosArq[1,nA1_FILIAL+1]
					Endif
				Endif
			Else
				If .not. Empty(aDadosArq[1,nA1_FILIAL+1])
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
						"O modo de compartilhamento da "+cAliasArq+" não é exclusivo, mas foi "+;
						"informada filial no arquivo CSV",250)); lError := .T.
				Endif
			Endif

			//Verifica se existe no cadastro.
			aPesquisa := {}	
			//              1                    ,2                                          ,3  ,4   ,5                  ,6
			AAdd(aPesquisa,{PADR("A1_EST"    ,10),"SX5->(DBSeek(xFilial('SX5')+xConteudo))","SX5","12","SX5->(IndexKey())","'12'+aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_COD_MUN",10),"CC2->(DBSeek(xFilial('CC2')+xConteudo))","CC2",""  ,"CC2->(IndexKey())","aDadosArq[1,nA1_EST+1]+aDadosArq[1,nA1_COD_MUN+1]"})
			AAdd(aPesquisa,{PADR("A1_NATUREZ",10),"SED->(DBSeek(xFilial('SED')+xConteudo))","SED",""  ,"SED->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_DDI"    ,10),"ACJ->(DBSeek(xFilial('ACJ')+xConteudo))","ACJ",""  ,"ACJ->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_PAIS"   ,10),"SYA->(DBSeek(xFilial('SYA')+xConteudo))","SYA",""  ,"SYA->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_CONTA"  ,10),"CT1->(DBSeek(xFilial('CT1')+xConteudo))","CT1",""  ,"CT1->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_CODPAIS",10),"CCH->(DBSeek(xFilial('CCH')+xConteudo))","CCH",""  ,"CCH->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_CDRDES" ,10),"DUY->(DBSeek(xFilial('DUY')+xConteudo))","DUY",""  ,"DUY->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_COND"   ,10),"SE4->(DBSeek(xFilial('SE4')+xConteudo))","SE4",""  ,"SE4->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_CODMUN" ,10),"SX5->(DBSeek(xFilial('CCF')+xConteudo))","SX5","S1","SX5->(IndexKey())","'S1'+aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_FILTRF" ,10),"FWFilExist(cEmpAnt,aDadosArq[1,nPos+1])"  ,"SM0",""  ,"SM0->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_VEND"   ,10),"SA3->(DBSeek(xFilial('SA3')+xConteudo))","SA3",""  ,"SA3->(IndexKey())","aDadosArq[1,nPos+1]"})
			AAdd(aPesquisa,{PADR("A1_TABELA" ,10),"DA0->(DBSeek(xFilial('DA0')+xConteudo))","DA0",""  ,"DA0->(IndexKey())","aDadosArq[1,nPos+1]"})

			For nY:= 1 To Len(aPesquisa)
				If (nPos := Ascan(aCampos,{ |x| x[1] == aPesquisa[nY,1] })) > 0
					xConteudo := &(aPesquisa[nY,6])
					lSeek     := &(aPesquisa[nY,2])
					If !Empty(aDadosArq[1,nPos+1] ) .And. !lSeek
						oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+;
							"O conteúdo [ "+xConteudo+" ] do campo "+Alltrim(aCampos[nPos,5])+" ("+Alltrim(aCampos[nPos,1])+") não existe cadastrado na tabela "+;
							aPesquisa[nY,3]+IIF(!Empty(aPesquisa[nY,4])," - "+aPesquisa[nY,4],"")+;
							". Chave Pesquisa: "+&(aPesquisa[nY,5])+".",250)); lError := .T.
					EndIf
				Endif
			Next

			//Retorna para filial atual
			cFilAnt := cFilAtu  
			
			// Valida operacao e chave A1_FILIAL+A1_COD+A1_LOJA
			cChaveSA1 := Padr(aDadosArq[1,nA1_FILIAL+1], GetSx3Cache("A1_FILIAL","X3_TAMANHO")) +;
						 Padr(aDadosArq[1,nA1_COD+1], GetSx3Cache("A1_COD","X3_TAMANHO")) +;
						 Padr(aDadosArq[1,nA1_LOJA+1], GetSx3Cache("A1_LOJA","X3_TAMANHO"))

			If cOperac == "I"
				If SA1->(DbSeek(cChaveSA1))
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+ "A chave: "+ cChaveSA1 +;
						" já existe. Não é possível INCLUIR",250))
					lError := .T.
				Endif
			Elseif cOperac $ "AE"
				If SA1->(.not. DbSeek(cChaveSA1))
					oProcess:SaveLog(Left("ERRO: Linha "+Trans(nLinha,"@E 9,999,999")+" - "+ "A chave: "+ cChaveSA1 +;
						" não existe. Não é possível " + iif(cOperac=="A","ALTERAR","EXCLUIR"),250))
					lError := .T.
				Endif
			Endif
		Endif
		///////////////////////////// FIM DAS VALIDAÇÕES /////////////////////////////
		
		//Quando não gerado nenhum erro de validação grava o registro na tabela temporário do bando de dados.
		IF MV_PAR02 == 2 .Or. MV_PAR02 == 3
			IF !lError
				DBSelectArea(cTableAlias)
				RecLock(cTableAlias,.T.)
				For nY := 1 To Len(aDadosArq[1])-1
					IF FieldPos(aCampos[nY,1]) > 0
						Do Case
							Case  aCampos[nY,2] == "D"; (cTableAlias)->( FieldPut(FieldPos(aCampos[nY,1]),CTOD(aDadosArq[1,nY+1])))
							Case  aCampos[nY,2] == "N"; (cTableAlias)->( FieldPut(FieldPos(aCampos[nY,1]),Val(StrTran(aDadosArq[1,nY+1], ",", "."))))
							OtherWise ;                 (cTableAlias)->( FieldPut(FieldPos(aCampos[nY,1]),aDadosArq[1,nY+1]))
						EndCase   
					Endif
				Next
				(cTableAlias)->OPERACAO	:= cOperac
				(cTableAlias)->LINHA 	:= nLinha
				(cTableAlias)->(MsUnlock())
			Endif
		Endif

		nLinha++
	Enddo

	oFile:Close()

	AEval(aAreas, {|x| RestArea(x)})

	oProcess:IncRegua2("Processando linha: "+Str(nLInha))
	oProcess:IncRegua1()
	oProcess:SaveLog("Fim da Validação dos Registros no Arquivo CSV")

	IF MV_PAR02 == 1 // Validação dos Dados
		dDtFim := MsDate()
		cHrFim := Substr(Time(),1,5)
		oProcess:SaveLog("FIM DO PROCESSAMENTO - "+IntToHora(SubtHoras(dDtIni,cHrIni,dDtFim,cHrFim)))
	Endif

	IF lError
		IF MsgYesNo('Foram identificado divergências no o arquivo CSV. Deseja imprimir o relatório? ')
		U_FC100100(cPrograma)
		Endif
	ElseIF MV_PAR02 == 2 .Or. MV_PAR02 == 3 // Importação dos Dados
		oProcess:IncRegua1("Executando Importação dos Dados")
		oProcess:SaveLog("Início da Importação dos Dados")

		_MV_PAR01 := MV_PAR01
		_MV_PAR02 := MV_PAR02

		MontaThreads(oProcess,aCampos,@lError,cAliasArq,cPrograma)

		MV_PAR01 := _MV_PAR01
		MV_PAR02 := _MV_PAR02

		dDtFim := MsDate()
		cHrFim := Substr(Time(),1,5)
		oProcess:SaveLog("Fim da Importação dos Dados")
		oProcess:SaveLog("FIM DO PROCESSAMENTO - "+IntToHora(SubtHoras(dDtIni,cHrIni,dDtFim,cHrFim)))
		
		IF lError

			cHora     := StrTran(Left(Time(),8),':','')
			cArqError := cPath+cCodUsr+"_"+cAliasArq+DTOS(MsDate())+"_"+cHora+"_"+Alltrim(Substr(MV_PAR01,RAT("\",MV_PAR01)+1))		
			nHdlError := FCreate( cArqError, 0 )
			
			//Grava o cabeçalho do arquivo
			cConteudo := ""
			cLinha    := ""
			For nI := 1 To Len(aCampos)
				IF aCampos[nI,1] <> "LINHA" .And. aCampos[nI,1] <> "OK"
					cConteudo += Alltrim(IIF(Empty(cConteudo),aCampos[nI,1],";"+aCampos[nI,1]))
				Endif	  
			Next
			
			cLinha := cConteudo
			nErros := 0
			
			FWrite( nHdlError, cLinha + CRLF )
			
			//Grava os registros com problemas
			(cTableAlias)->(DBGotop())
			While !(cTableAlias)->(Eof())
				IF (cTableAlias)->OK == "E"
					cLinha := ""
					For nI := 1 To Len(aCampos)
						IF aCampos[nI,1] <> "LINHA" .And. aCampos[nI,1] <> "OK"
							cConteudo := ""
							Do Case
								Case  aCampos[nI,2] $ "D|N"; cConteudo := cValToChar((cTableAlias)->(FieldGet(nI)))
								OtherWise                  ; cConteudo := (cTableAlias)->(FieldGet(nI))
							EndCase   
							cLinha += Alltrim(IIF(Empty(cLinha),cConteudo,";"+cConteudo))
						Endif
					Next
					FWrite( nHdlError, cLinha + CRLF )
					nErros ++
				Endif
				(cTableAlias)->(DBSkip())
			Enddo
			FClose( nHdlError )

			IF MsgYesNo("Foram identificados [ "+Alltrim(Str(nErros))+" ] divergências na gravação dos dados."+CRLF+;
						"Foi gerado o arquivo \PROTHEUS_DATA"+cArqError+CRLF+;
						"somente com os registros das divergências."+CRLF+;
						"Deseja imprimir o relatório?")
			U_FC100100(cPrograma)
			Endif
		Endif		
	Endif

	IF !lError
		MsgInfo("Processamento finalizado com sucesso!")
	Endif	

	//Deleta tabela temporário no bando de dados
	IF nTotCampos > 0
		DBSelectArea(cTableAlias)
		DBCloseArea()
		MsErase(cTableName)
	Endif

Return


/*/{Protheus.doc} MontaThreads
Função para chamar os dados através do MsExecAuto do Fornecedor
@author Reinaldo Dias
@since 26/09/2019
@version undefined
@param oProcess,aCampos,lError,cAliasArq
/*/
Static Function MontaThreads(oProcess,aCampos,lError,cAliasArq,cPrograma)

Local oGrid	    := Nil
Local nThread   := 10 //Quantidade de threads simultâneas 
Local cError    := ""
Local nX        := 0

PutGlbValue("_xError","")

//Objeto do Controlador de Threads (Instancia para Execução das Threads)
oGrid := FWIPCWait():New("MontaThread"+cEmpAnt,10000)

//Inicia as Threads
oGrid:SetThreads(nThread)

//Informa o Ambiente Para Execução da Thread
oGrid:SetEnvironment( cEmpAnt , cFilAnt )

//Função para ser executada na Thread
oGrid:Start("U_GrvSA1Dados")

//Se der erro em alguma Thread sai imediatamente.	
oGrid:SetNoErrorStop(.T.)

DBSelectArea(cTableAlias)

nTotRec := RecCount()
IF nThread > nTotRec
	nDivRec := 1
	nThread := 1
	nRecIni := 1
	nRecFim := nTotRec
	nDifere := 0 
Else
	nDivRec := Round(nTotRec/nThread,0)
	nRecIni := 1
	nRecFim := nDivRec 
	nDifere := nTotRec - (nRecFim * nThread)
Endif

//Executa
For nX := 1 To nThread // cria massa de dados para processar
    IF nX == nThread
       nRecFim += nDifere 
    Endif

    oGrid:Go(nRecIni,nRecFim,aCampos,lError,cAliasArq,cTableName,StrZero(nX,2),cPrograma,RetCodUsr())
    nRecIni += nDivRec 
    nRecFim += nDivRec
Next

//Fechamento das Threads Iniciadas (O método aguarda o encerramentos de todas as Threads antes de retornar ao controle.
oGrid:Stop()

cError := oGrid:GetError()

FreeObj(oGrid)

//Grava o erro do retorno do oGrid
IF !Empty(cError)
	oProcess:SaveLog(Left("ERRO: "+cError,250)); lError := .T.
	aErros := {cError}
	U_LoguMov(aErros,cAliasArq,0,RetCodUsr())
Endif

//Grava o erro do MsExecAuto
cError := GetGlbValue("_xError")
IF !Empty(cError)
	lError := .T.
	ClearGlbValue("_xError")
Endif
			
Return


/*/{Protheus.doc} GrvSA1Dados
Função para chamar os dados através do MsExecAuto do cliente
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param oProcess,aCampos,lError,cAliasArq
/*/
User Function GrvSA1Dados(nRecIni,nRecFim,aCampos,lError,cAliasArq,cTableName,cThread,cPrograma,cCodUsr)

	Local aDados    := {}
	Local AliasTMP 	:= GetNextAlias()
	Local cQuery   	:= ""
	Local aStru
	Local nOpcAuto
	Local cA1_FILIAL  
	Local cA1_COD
	Local cA1_LOJA     
	Local cA1_XINTEG
	Local cA1_XORIGEM
	Local nI
	Local cFilAtu	
	Local lIsMCV 		:= MA030IsMVC()
	
	Private lMsErroAuto    := .F. // variável que define que o help deve ser gravado no arquivo de log e que as informações estão vindo à partir da rotina automática.
	Private lMsHelpAuto    := .T. // força a gravação das informações de erro em array para manipulação da gravação ao invés de gravar direto no arquivo temporário 
	Private lAutoErrNoFile := .T. //Essa variável controle que o Log deve ser armazenado em memória e não em um arquivo

	U_GrvLogSXU(cPrograma,cCodUsr,cThread+" - Início da Gravação dos Dados")

	DbUseArea(.T.,"TOPCONN", cTableName, AliasTMP,.T.,.F.)

	aStru  := (cAliasArq)->( DBStruct() )

	cQuery += " SELECT * FROM "+cTableName
	cQuery += " WHERE R_E_C_N_O_ >= "+Alltrim(Str(nRecIni))+" AND R_E_C_N_O_ <= "+Alltrim(Str(nRecFim))

	MPSysOpenQuery(cQuery,'QryTMP')
 
	For nI := 1 To Len(aStru)
		If aStru[nI][2] $ 'DNL'
			TCSetField( 'QryTMP', aStru[nI, 1], aStru[nI, 2], aStru[nI, 3], aStru[nI,4] )
		Endif
	Next

	DBSelectArea('QryTMP')

	IF !QryTMP->(Eof())
		While !QryTMP->(Eof())
		
			cFilAtu    := cFilAnt
			If !Empty(QryTMP->A1_FILIAL)
				cFilAnt     := QryTMP->A1_FILIAL
			Endif
			aDados      := {}
			lMsErroAuto := .F.

			cA1_FILIAL	:= ""
			cA1_COD		:= ""
			cA1_LOJA    := ""
			cA1_XINTEG	:= Dtoc( MsDate() ) + " " + Time() + " " + Alltrim(UsrRetName(cCodUsr)) 
			cA1_XORIGEM	:= "CARGA"

			If QryTMP->OPERACAO == "I"
				nOpcAuto    := 3 //Inclusão  
			ElseiF QryTMP->OPERACAO == "A"
				nOpcAuto    := 4 //Alteração  
			ElseiF QryTMP->OPERACAO == "E"
				nOpcAuto    := 5 //Exclusão 
			Endif

			For nI:= 1 To (Len(aCampos)-2)  
				If  Alltrim(aCampos[nI,1]) == "A1_XINTEG"
					AADD(aDados,{aCampos[nI,1],	cA1_XINTEG, Nil})
				ElseIf Alltrim(aCampos[nI,1]) == "A1_XORIGEM"
					AADD(aDados,{aCampos[nI,1],	cA1_XORIGEM, Nil})
				Elseif Alltrim(aCampos[nI,1]) == "LINHA"
				Else
					AADD(aDados,{aCampos[nI,1],	QryTMP->(FieldGet(nI)), Nil})
				EndIf	
				Do Case
					Case Alltrim(aCampos[nI,1]) == "A1_FILIAL"	; cA1_FILIAL  	:= QryTMP->(FieldGet(nI))
					Case Alltrim(aCampos[nI,1]) == "A1_COD"		; cA1_COD 		:= QryTMP->(FieldGet(nI))
					Case Alltrim(aCampos[nI,1]) == "A1_LOJA"	; cA1_LOJA     	:= QryTMP->(FieldGet(nI))
				EndCase  					
			Next	

			If nOpcAuto <> 3
				DbSelectArea("SA1")
				SA1->(DBSetOrder(1)) // A1_FILIAL + A1_COD + A1_LOJA
				IF SA1->(DbSeek(AvKey(cA1_FILIAL, "A1_FILIAL")+AvKey(cA1_COD, "A1_COD")+AvKey(cA1_LOJA, "A1_LOJA") ) )
					//Identifica o registro com erro no arquivo temporário
					(AliasTMP)->(DBGoto(QryTMP->R_E_C_N_O_))
					IF !(AliasTMP)->(Eof())
						RecLock((AliasTMP),.F.)
						(AliasTMP)->OK := "A" //Registro alterado/excluído
						MsUnlock()
					Endif	
				Endif
			Endif
			
			aDados := FWVetByDic(aDados, "SA1", .F. , )
			If lIsMCV
				MSExecAuto( { |x, y| CRMA980( x, y ) }, aDados, nOpcAuto )
			Else
				MSExecAuto( { |x, y| MATA030( x, y ) }, aDados, nOpcAuto )
			EndIf

			IF lMsErroAuto
				//Identifica o registro com erro no arquivo temporário
				(AliasTMP)->(DBGoto(QryTMP->R_E_C_N_O_))
				IF !(AliasTMP)->(Eof())
					RecLock((AliasTMP),.F.)
					(AliasTMP)->OK := "E" //Erro no processamento
					MsUnlock()
				Endif
			
				aErros := GetAutoGRLog() 
				
				U_LoguMov(aErros,cAliasArq,QryTMP->LINHA,cCodUsr)
				
				U_GrvLogSXU(cPrograma,cCodUsr,Left(cThread+" - ERRO: Linha "+Trans(QryTMP->LINHA,"@E 9,999,999")+" - "+;
													"Problema na gravação do MsExecAuto",250))
				PutGlbValue("_xError","Problema na gravação do MsExecAuto")                   
			EndIf

			//Retorna para filial atual
			cFilAnt := cFilAtu  
			
			DBSelectArea("QryTMP")
			QryTMP->(DBSkip())
		Enddo	   	
	Else
		U_GrvLogSXU(cPrograma,cCodUsr,cThread+" - Não foi encontrado nenhum registro.")
		PutGlbValue("_xError","Não foi encontrado nenhum registro")                   
	Endif

	DBSelectArea(AliasTMP)
	DBCloseArea()

	DBSelectArea("QryTMP")
	DBCloseArea()

	U_GrvLogSXU(cPrograma,cCodUsr,cThread+" - Fim da Gravação dos Dados")
 
Return

/*/{Protheus.doc} RelLog
Função para chamar o relatório de Log.
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param oCenterPanel,cPrograma
/*/
Static Function RelLog(oCenterPanel,cPrograma)

@ 015,010 Say "Impressão do relatório após o processamento da validação."  SIZE 150,010 OF oCenterPanel PIXEL
@ 009,160 BUTTON "Imprimir" ACTION U_FC100100(cPrograma)                   SIZE 030,020 OF oCenterPanel PIXEL

Return


/*/{Protheus.doc} Visualiza
Função para visuzliar o log gerado pelo MsExecAuto
@author Reinaldo Dias
@since 14/09/2019
@version undefined,cPath
@param oCenterPanel
/*/
Static Function Visualiza(oCenterPanel,cPath,cCodUsr)
	Local aItems := {}
	Local nList  := 1
	Local aFiles := Directory(cPath+cCodUsr+"_"+"*.log", "D")
	Local cFileLog   
	Local cMemo      
	Local bTexto      
	Local oList1
	Local oFont
	Local oScr1
	Local oSay1
	Local nI

	For nI:= 1 To Len(aFiles)
		AAdd(aItems,aFiles[nI,1])
	Next

	IF Len(aFiles) > 0  
		cFileLog := cPath+aItems[nList]
		cMemo    := MemoRead(cFileLog)
		bTexto   := {|| cMemo }
	Else
		aItems := {""} 
		bTexto := {|| "" }
	Endif

	oFont := TFont():New('Courier new',,-12,.T.) 

	oList1 := TListBox():New(001,001,{|u|if(Pcount()>0,nList:=u,nList)},aItems,100,275,{|| MudaLinha(oCenterPanel,nList,@aItems,oFont,cPath)},oCenterPanel,,,,.T.)

	oScr1 := TScrollBox():Create(oCenterPanel,01,110,275,380,.T.,.T.,.T.)
	oSay1 := TSay():New(001, 001, bTexto, oScr1,,oFont,,,,.T.,CLR_RED,CLR_WHITE,370,900)

Return


/*/{Protheus.doc} MudaLinha
Função para mostrar o arquivo de log conforme posicionamento no TListBox
@author Reinaldo Dias
@since 15/09/2019
@version undefined
@param oCenterPanel,nList,aItems,oFont,cPath
/*/
Static Function MudaLinha(oCenterPanel,nList,aItems,oFont,cPath) 
	Local cFileLog := cPath+aItems[nList]
	Local cMemo    := MemoRead(cFileLog)
	Local bTexto   := {|| cMemo } 
	Local oScr1
	Local oSay1

	oScr1 := TScrollBox():Create(oCenterPanel,01,110,275,380,.T.,.T.,.T.)
	oSay1 := TSay():New(001, 001, bTexto, oScr1,,oFont,,,,.T.,CLR_RED,CLR_WHITE,370,900)
                      
Return

#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch"

#Define VISUALIZAR		2
#Define INCLUIR			3
#Define ALTERAR			4
#Define EXCLUIR			5

/**
 * Rotina		:	ManCfgBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	12/10/2010
 * Descricao	:	Manutencao das Configuracoes de Boletos Bancarios
 */
User Function ManCfgBol()
	
	Local cAliasBrw		:= "ZB1"
		 
	Private oBol		:= BoletosProtheus():New()
	Private oFun		:= AdvplFun():New()			          
	                                                           
	Private cDelFunc 	:= ".T."
	Private cCadastro 	:= "Configurações de Boletos Bancários"	  
	
	Private bIncluir	:= {|| ManCfgBol(INCLUIR) }
	Private bAlterar	:= {|| ManCfgBol(ALTERAR) }
	Private bExcluir	:= {|| ManCfgBol(EXCLUIR) }
	Private bVisualizar	:= {|| ManCfgBol(VISUALIZAR) }
	Private aRotina 	:= MenuDef()           

	If !oBol:chkLicenca()
		Return	
	EndIf
	
	dbSelectArea(cAliasBrw) 
	dbSetOrder(1)
	mBrowse(6, 1, 22, 75, cAliasBrw) 
	
	(cAliasBrw)->(dbCloseArea())
		
Return

/**
 * Funcao		:	MenuDef
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	12/10/10
 * Descricao	:	Montagem do Array com as Opcoes do Browse
 */   
Static Function MenuDef()		    
 
	Local aOpcoes 	:= {{"Pesquisar","AxPesqui",0,1},;
             			{"Visualizar","Eval(bVisualizar)",0,2},;
             			{"Incluir","Eval(bIncluir)",0,3},;
             			{"Alterar","Eval(bAlterar)",0,4},;
             			{"Excluir","Eval(bExcluir)",0,5}}
             
Return aOpcoes

/**
 * Funcao		:	ManCfgBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	12/10/10
 * Descricao	:	Manutencao das Configuracoes de Boletos Bancarios
 */   
Static Function ManCfgBol(nOpcao)		    	 	
	                      
	Local aSize 		:= {}
	Local aPosObj		:= {}
	Local aPosEnch		:= {}	
	Local aCampos1		:= {}
	Local aCampos2		:= {}
	Local aCampos3		:= {}
	Local aNaoAltGd1	:= {}
	Local aNaoAltGd2	:= {}
	Local aNaoAltGd3	:= {}
	Local aTitles		:= {}
  	Local aPages		:= {}	  		  	
  	Local aEnchBtns		:= {}
	
	Local nFldEsq		:= 0
	Local nFldDir		:= 0
	Local nFldSup		:= 0
	Local nFldInf		:= 0
	Local nGetSup		:= 0
	Local nGetDir		:= 0
	Local nGetSup		:= 0
	Local nGetInf		:= 0	  		
	Local nOpcGd		:= 0
		
	Local bCanEnch		:= {|| oDlg:End()}
	Local bOkEnch		:= {|| If(AtualizaDados(nOpcao), oDlg:End(), Nil)}
   	
   	Private oDlg     
	Private oFolder
	Private oGetDados1          
	Private oGetDados2		
	Private oGetDados3		
	
	Private aHeader1	:= {}
	Private aHeader2	:= {}
	Private aHeader3	:= {}
	Private aCols1		:= {}     
	Private aCols2		:= {}     
	Private aCols3		:= {}     
	   	
   	Private cAliasEnch	:= "ZB1"
	Private cAliasGd1	:= "ZB2"
	Private cAliasGd2	:= "ZB3"
	Private cAliasGd3	:= "ZB4"
	   	
   	// Definicao das Posicoes dos Objetos
	oFun:GetPosicoesObj(@aSize, @aPosObj) 
	
	// Botoes da EnchoiceBar                                                                                   
	If (nOpcao == INCLUIR) .OR. (nOpcao == ALTERAR)
		aAdd(aEnchBtns, {"DESTINOS",{|| ExportaCfg()},"Exportar Configuração","Exportar"})
		aAdd(aEnchBtns, {"DESTINOS",{|| ImportaCfg()},"Importar Configuração","Importar"})
	EndIf	
	   				
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL
				                
		// Montagem da Enchoice
	  	aPosEnch := aPosObj[1]  
	   	RegToMemory(cAliasEnch, (nOpcao == INCLUIR))		
	 	EnChoice(cAliasEnch, (cAliasEnch)->(RecNo()), nOpcao, , , , , aPosEnch)
		
		// Folder dos GetDados                          
		nFldEsq		:= aPosObj[2,2]                     
		nFldDir 	:= aPosObj[2,4]
		nFldSup 	:= aPosObj[2,1]
		nFldInf		:= aPosObj[2,3] - (aPosObj[2,3]/2.05)
		aTitles 	:= {"Instrucoes de Cobranca","Campo Livre Cod. Barras","Tabelas Posicionadas"}   
		aPages		:= {"HEADER"}  
		oFolder 	:= TFolder():New(nFldSup, nFldEsq, aTitles, aPages, oDlg, , , , .T., .F., nFldDir, nFldInf)					  	
	  				
		// Posicoes dos GetDados					
		nGetSup		:= 2
		nGetEsq		:= 2
		nGetInf		:= nFldInf  - 30
		nGetDir		:= nFldDir - 5
		
		// Criacao dos Arrays do GetDados de Instrucoes de Cobranca		
		aCampos1 	:= {"ZB2_LINHA","ZB2_FORMUL"}  
		aNaoAltGd1  := {"ZB2_LINHA"}    		
		cAliasGd1	:= QryAliasGd("ZB2", nOpcao)				
		oFun:CriaArraysGd(@aHeader1, @aCols1, cAliasGd1, aNaoAltGd1, aCampos1)
		
		// Criacao dos Arrays do GetDados de Campos Livres do Codigo de Barras
		aCampos2 	:= {"ZB3_SEQUEN","ZB3_FORMUL"}  
		aNaoAltGd2  := {"ZB3_SEQUEN"}     		
		cAliasGd2	:= QryAliasGd("ZB3", nOpcao)						
		oFun:CriaArraysGd(@aHeader2, @aCols2, cAliasGd2, aNaoAltGd2, aCampos2)
		
		// Criacao dos Arrays do GetDados de Tabelas Posicionadas
		aCampos3 	:= {"ZB4_SEQUEN","ZB4_ALIAS","ZB4_ORDEM","ZB4_CHAVE"}   
		aNaoAltGd3  := {"ZB4_SEQUEN"}     		
		cAliasGd3	:= QryAliasGd("ZB4", nOpcao)						
		oFun:CriaArraysGd(@aHeader3, @aCols3, cAliasGd3, aNaoAltGd3, aCampos3)
		
		(cAliasGd1)->(dbCloseArea())
		(cAliasGd2)->(dbCloseArea())
		(cAliasGd3)->(dbCloseArea())
		
		// Opcoes de Acesso aos GetDados
		If (nOpcao == INCLUIR) .OR. (nOpcao == ALTERAR)
			nOpcGd := GD_INSERT+GD_DELETE+GD_UPDATE		
		EndIf
					
		// GetDados de Instrucoes dos Boletos		
		oGetDados1 := MsNewGetDados():New(nGetSup, nGetEsq, nGetInf, nGetDir, nOpcGd, , , "+ZB2_LINHA", , , , , , , oFolder:aDialogs[1], aHeader1, aCols1)
		
		// GetDados de Campos Livres dos Codigos de Barras		
		oGetDados2 := MsNewGetDados():New(nGetSup, nGetEsq, nGetInf, nGetDir, nOpcGd, , , "+ZB3_SEQUEN", , , , , , , oFolder:aDialogs[2], aHeader2, aCols2)
		
		// GetDados de Tabelas Posicionadas
		oGetDados3 := MsNewGetDados():New(nGetSup, nGetEsq, nGetInf, nGetDir, nOpcGd, , , "+ZB4_SEQUEN", , , , , , , oFolder:aDialogs[3], aHeader3, aCols3)
							
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bOkEnch, bCanEnch, , aEnchBtns)	
	
Return

/**
 * Funcao		:	QryAliasGd
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Processa Query com os Itens do GetDados de Visualizacao dos Processos
 */
Static Function QryAliasGd(cTabela, nOpcao)
	
	Local cAlias	:= ""
	Local cQuery	:= ""
	Local cWhere	:= ""
	Local cOrderBy	:= ""
	Local cCampos	:= ""
	Local cCpoOrder	:= ""
	
	Do Case		                     
	
		Case (cTabela == "ZB2") 			
		
			If (nOpcao == INCLUIR)
				cCampos := "'01' ZB2_LINHA, '"+Space(Len(ZB2->ZB2_FORMUL))+"' ZB2_FORMUL "			
			Else
				cCampos := "ZB2_LINHA, ZB2_FORMUL "						 	
			EndIf               
			
			cCpoOrder := "ZB2_LINHA"
			
		Case (cTabela == "ZB3") 
		
			If (nOpcao == INCLUIR)
				cCampos := "'01' ZB3_SEQUEN, '"+Space(Len(ZB3->ZB3_FORMUL))+"' ZB3_FORMUL "			
			Else
				cCampos := "ZB3_SEQUEN, ZB3_FORMUL "						 	
			EndIf			
			
			cCpoOrder := "ZB3_SEQUEN"
			
		Case (cTabela == "ZB4") 			
	
			If (nOpcao == INCLUIR)
				cCampos := "'01' ZB4_SEQUEN, '"+Space(Len(ZB4->ZB4_ALIAS))+"' ZB4_ALIAS, "
				cCampos += "'"+Space(Len(ZB4->ZB4_ORDEM))+"' ZB4_ORDEM, '"+Space(Len(ZB4->ZB4_CHAVE))+"' ZB4_CHAVE "			
			Else
				cCampos := "ZB4_SEQUEN, ZB4_ALIAS, ZB4_ORDEM, ZB4_CHAVE "						 	
			EndIf			
			
			cCpoOrder := "ZB4_SEQUEN"
			
	EndCase
	
	cWhere += cTabela+"_FILIAL = '"+ZB1->ZB1_FILIAL+"' AND "
	cWhere += cTabela+"_BANCO = '"+ZB1->ZB1_BANCO+"' AND "
	cWhere += cTabela+"_AGENCI = '"+ZB1->ZB1_AGENCI+"' AND "
	cWhere += cTabela+"_CONTA = '"+ZB1->ZB1_CONTA+"' AND "
	cWhere += cTabela+"_SUBCON = '"+ZB1->ZB1_SUBCON+"' AND "
	cWhere += "D_E_L_E_T_ = ' ' "
	
	cOrderBy += cTabela+"_FILIAL, "+cTabela+"_BANCO, "+cTabela+"_AGENCI, "+cTabela+"_CONTA, "+cTabela+"_SUBCON, "	
	cOrderBy += cCpoOrder
				
	cQuery += " SELECT "+cCampos			          
	If (nOpcao <> INCLUIR)
		cQuery += " FROM "+RetSqlName(cTabela)	
		cQuery += " WHERE "+cWhere
		cQuery += " ORDER BY "+cOrderBy
	ElseIf Upper(AllTrim(TCGetDB())) == "ORACLE"
		cQuery += " FROM "+RetSqlName(cTabela)
		cQuery += " WHERE ROWNUM = 1 "	
	EndIf	
	
	cAlias := oFun:ProcQuery(cQuery)	
		
Return cAlias   

/**
 * Funcao		:	VldFormBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Validacao das Formulas ADVPL das Configuracoes de Boletos
 */
User Function VldFormBol(cTipo)
	
	Local oFun		:= AdvplFun():New()
		
	Local lOk	 	:= .T.        
	Local cDescTipo	:= ""
	Local cStrMem	:= "M->"   	
	Local cCampo	:= StrTran(Upper(AllTrim(ReadVar())), cStrMem, "")
	Local xValor	:= &(cStrMem+cCampo)
	Default cTipo	:= "C"
	
	If (cTipo == "C")
		cDescTipo := "Caracter"
	ElseIf (cTipo == "N")
		cDescTipo := "Numérico"
	ElseIf (cTipo == "D")
		cDescTipo := "Data"
	ElseIf (cTipo == "L")
		cDescTipo := "Lógico"
	ElseIf (cTipo == "O")
		cDescTipo := "Objeto"	
	Else
		cDescTipo := cTipo	
	EndIf	 	 	 	
	
	If (lOk := oFun:ChkFormula())         
		If (ValType(&(xValor)) <> cTipo) .AND. !(cTipo $ "C,L" .AND. Empty(xValor))
			lOk := .F.
			AdvplFun():ShowHelp("Fórmula Inválida", "A Fórmula desse campo deve retornar um valor do tipo "+cDescTipo, ;
			  									    "Informe uma Fórmula que retorne um valor do tipo "+cDescTipo)		
		EndIf	
	EndIf			               
	
Return lOk     

/**
 * Funcao		:	AtualizaDados
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Gravacao dos as Configuracoes de Boletos Bancarios
 */
Static Function AtualizaDados(nOpcao)
	
	Local lRecLock		:= .F.			           
	
	Local nI			:= 0                  	
	Local nPosDel1		:= Len(aHeader1)+1
	Local nPosDel2		:= Len(aHeader2)+1
	Local nPosDel3		:= Len(aHeader3)+1
	Local nPosForm1		:= GdFieldPos("ZB2_FORMUL", aHeader1)
	Local nPosForm2		:= GdFieldPos("ZB3_FORMUL", aHeader2)				
	Local nPosAlias		:= GdFieldPos("ZB4_ALIAS", aHeader3)				
	Local nPosOrdem		:= GdFieldPos("ZB4_ORDEM", aHeader3)				
	Local nPosChave		:= GdFieldPos("ZB4_CHAVE", aHeader3)				
	
	Local aEstrZB1		:= ZB1->(dbStruct())	
	Local aAreaZB1		:= ZB1->(GetArea())
	Local aAreaZB2		:= ZB2->(GetArea())
	Local aAreaZB3		:= ZB3->(GetArea())  
	Local aAreaZB4		:= ZB4->(GetArea())  
	Local aCols1		:= aClone(oGetDados1:aCols)
	Local aCols2		:= aClone(oGetDados2:aCols)		
	Local aCols3		:= aClone(oGetDados3:aCols)		
	
	Local cCampo		:= ""
	Local cMemCpo		:= ""
	Local cQryUpd 		:= ""                 
	Local cLinha		:= "00"
	Local cSequen		:= "00"          
	Local cChave		:= ZB1->(ZB1_FILIAL+ZB1_BANCO+ZB1_AGENCI+ZB1_CONTA+ZB1_SUBCON)	
	
	If ((nOpcao == INCLUIR) .OR. (nOpcao == ALTERAR)) .AND. !oFun:VldEnchObrig("ZB1")
		Return .F.	
	EndIf 	
		
	If (nOpcao == ALTERAR) .OR. (nOpcao == EXCLUIR)
		
		If (nOpcao == EXCLUIR)		
			ZB1->(RecLock("ZB1", .F.))
				ZB1->(dbDelete())		
			ZB1->(MsUnlock())	        
		EndIf	
		
		ZB2->(dbSetOrder(1))
		If ZB2->(dbSeek(cChave))
			While !ZB2->(Eof()) .AND. ZB2->(ZB2_FILIAL+ZB2_BANCO+ZB2_AGENCI+ZB2_CONTA+ZB2_SUBCON) == cChave
			 	ZB2->(RecLock("ZB2", .F.))
					ZB2->(dbDelete())		
				ZB2->(MsUnlock())					
				ZB2->(dbSkip())					
			EndDo	
		EndIf
		
		ZB3->(dbSetOrder(1))
		If ZB3->(dbSeek(cChave))
			While !ZB3->(Eof()) .AND. ZB3->(ZB3_FILIAL+ZB3_BANCO+ZB3_AGENCI+ZB3_CONTA+ZB3_SUBCON) == cChave
			 	ZB3->(RecLock("ZB3", .F.))
					ZB3->(dbDelete())		
				ZB3->(MsUnlock())					
				ZB3->(dbSkip())					
			EndDo	
		EndIf
		
		ZB4->(dbSetOrder(1))
		If ZB4->(dbSeek(cChave))
			While !ZB4->(Eof()) .AND. ZB4->(ZB4_FILIAL+ZB4_BANCO+ZB4_AGENCI+ZB4_CONTA+ZB4_SUBCON) == cChave
			 	ZB4->(RecLock("ZB4", .F.))
					ZB4->(dbDelete())		
				ZB4->(MsUnlock())					
				ZB4->(dbSkip())					
			EndDo	
		EndIf
					
	EndIf
	
	If (nOpcao == INCLUIR) .OR. (nOpcao == ALTERAR)
		
		lRecLock := (nOpcao == INCLUIR)
						
		ZB1->(RecLock("ZB1", lRecLock))
			For nI := 1 To Len(aEstrZB1)
				cCampo := AllTrim(aEstrZB1[nI,1])				
				If (cCampo == "ZB1_FILIAL")
					ZB1->ZB1_FILIAL := xFilial("ZB1")
				Else  
					cMemCpo := "M->"+cCampo
					If Type(cMemCpo) <> "U"
						&("ZB1->"+cCampo) := &(cMemCpo)				
					EndIf	
				EndIf								
			Next nI
		ZB1->(MsUnlock())               
		
		For nI := 1 To Len(aCols1)
			If !aCols1[nI,nPosDel1] .AND. !Empty(aCols1[nI,nPosForm1])
				cLinha := Soma1(cLinha)
				ZB2->(RecLock("ZB2", .T.))				
					ZB2->ZB2_FILIAL := xFilial("ZB2")
					ZB2->ZB2_BANCO	:= M->ZB1_BANCO 		
					ZB2->ZB2_AGENCI	:= M->ZB1_AGENCI
					ZB2->ZB2_CONTA	:= M->ZB1_CONTA
					ZB2->ZB2_SUBCON	:= M->ZB1_SUBCON 
					ZB2->ZB2_LINHA 	:= cLinha
					ZB2->ZB2_FORMUL	:= aCols1[nI,nPosForm1]
				ZB2->(MsUnlock())
			EndIf
		Next nI						
		
		For nI := 1 To Len(aCols2)
			If !aCols2[nI,nPosDel2] .AND. !Empty(aCols2[nI, nPosForm2])
				cSequen := Soma1(cSequen)
				ZB3->(RecLock("ZB3", .T.))				
					ZB3->ZB3_FILIAL := xFilial("ZB3")  
					ZB3->ZB3_BANCO	:= M->ZB1_BANCO 		
					ZB3->ZB3_AGENCI	:= M->ZB1_AGENCI
					ZB3->ZB3_CONTA	:= M->ZB1_CONTA
					ZB3->ZB3_SUBCON	:= M->ZB1_SUBCON 
					ZB3->ZB3_SEQUEN	:= cSequen
					ZB3->ZB3_FORMUL	:= aCols2[nI,nPosForm2]
				ZB3->(MsUnlock())
			EndIf
		Next nI
		
		cSequen := "00"		
		For nI := 1 To Len(aCols3)
			If !aCols3[nI,nPosDel3] .AND. !Empty(aCols3[nI, nPosChave])
				cSequen := Soma1(cSequen)
				ZB4->(RecLock("ZB4", .T.))				
					ZB4->ZB4_FILIAL := xFilial("ZB4")   
					ZB4->ZB4_BANCO	:= M->ZB1_BANCO 		
					ZB4->ZB4_AGENCI	:= M->ZB1_AGENCI
					ZB4->ZB4_CONTA	:= M->ZB1_CONTA
					ZB4->ZB4_SUBCON	:= M->ZB1_SUBCON 
					ZB4->ZB4_SEQUEN	:= cSequen
					ZB4->ZB4_ALIAS	:= aCols3[nI,nPosAlias]
					ZB4->ZB4_ORDEM	:= aCols3[nI,nPosOrdem]
					ZB4->ZB4_CHAVE	:= aCols3[nI,nPosChave]
				ZB4->(MsUnlock())
			EndIf
		Next nI
							
	EndIf
	
	RestArea(aAreaZB1)
	RestArea(aAreaZB2)
	RestArea(aAreaZB3)
	RestArea(aAreaZB4)
		
Return .T.

/**
 * Funcao		:	ExportaCfg
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	25/12/10
 * Descricao	:	Exporta as Configuracoes de Boleto
 */
Static Function ExportaCfg()
	
	Local cXml			:= ""
	Local cArquivo 		:= ""
	Local cAviso		:= ""
	Local cCampo		:= ""
	Local cMemCpo		:= ""
	
	Local nI			:= 0                  		
	
	Local aNaoExp		:= {}
	Local aEstrZB1		:= ZB1->(dbStruct())	
	Local aCols1		:= aClone(oGetDados1:aCols)
	Local aCols2		:= aClone(oGetDados2:aCols)		
	Local aCols3		:= aClone(oGetDados3:aCols)				
	
	// Coleta o Arquivo a ser gerado	
	cArquivo := cGetFile("Arquivos XML (*.xml) |*.xml|", "Exportar Configuração")
	
	// Verifica se o Usuario informou algum arquivo
	If Empty(cArquivo)
		Return	
	EndIf
	
	// Define a extensao XML do Arquivo
	cArquivo := FileNoExt(cArquivo)+".xml"
			
	// Valida a existencia do Arquivo
	If File(cArquivo)    
		cAviso := "O Arquivo "+AllTrim(cArquivo)+" já existe. Deseja substituir ?"
		If Aviso(FunDesc(), cAviso, {"Sim","Não"}, 2, "Atenção") <> 1
			Return		
		EndIf 
	EndIf			  
		
	// Campos a nao serem Exportados	
	aNaoExp	:= {"ZB1_FILIAL","ZB1_BANCO","ZB1_AGENCI","ZB1_CONTA","ZB1_SUBCON",;
				"ZB1_NOME","ZB1_DIGBCO","ZB1_AGSDIG","ZB1_DIGAGE","ZB1_CTSDIG","ZB1_DIGCON"}   
	
	// Inicio da Montagem do XML
	cXml := "<ConfigBol>"+CRLF
		
	// Campos do Cabecalho - ZB1              
	cXml += "<ZB1>"+CRLF
    For nI := 1 To Len(aEstrZB1)
		cCampo := AllTrim(aEstrZB1[nI,1])				
		If (aScan(aNaoExp, cCampo) == 0)
			cMemCpo := "M->"+cCampo
			If Type(cMemCpo) <> "U"
				cXml += GetXmlCpo(cCampo, &(cMemCpo))				
			EndIf	
		EndIf								
	Next nI				
	cXml += "</ZB1>"+CRLF
	
	// Instrucoes de Cobranca - ZB2	
	cXml += GetXmlGd("ZB2", aCols1, aHeader1)
	
	// Campo Livre Codigo de Barras - ZB3	
	cXml += GetXmlGd("ZB3", aCols2, aHeader2)
	
	// Posicionamento de Tabelas - ZB4	
	cXml += GetXmlGd("ZB4", aCols3, aHeader3)
	
	// Fim da Montagem do XML
	cXml += "</ConfigBol>"+CRLF
	
	// Salva o Arquivo XML	
	MsgRun("Exportando Configuração ...", "Aguarde", {|| MemoWrite(cArquivo, cXml)})
	
	Aviso(FunDesc(), "Arquivo "+AllTrim(cArquivo)+" gerado com sucesso", {"Ok"}, 2, "Aviso") 
	
Return

/**
 * Funcao		:	GetXmlCpo
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	25/12/10
 * Descricao	:	Retorna a String do XML dos Campos
 */
Static Function GetXmlCpo(cCampo, xValor)		
			
	cCampo := AllTrim(cCampo)
	
	If (ValType(xValor) == "N")
		xValor := AllTrim(Str(xValor))	
	ElseIf (ValType(xValor) == "D")	
		xValor := DtoC(xValor)
	Else
		xValor := AllTrim(xValor)			
	EndIf	
			
Return "<"+cCampo+"><![CDATA["+xValor+"]]></"+cCampo+">"+CRLF

/**
 * Funcao		:	GetXmlGd
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	25/12/10
 * Descricao	:	Retorna a String XML dos Itens dos GetDados
 */
Static Function GetXmlGd(cAlias, aCols, aHeader)
	
	Local cXml		:= ""	
	Local nLin 		:= 0
	Local nCol 		:= 0
	Local nPosDel	:= Len(aHeader)+1
	
	cXml += "<"+cAlias+">"+CRLF
		
	For nLin := 1 To Len(aCols)
		If !aCols[nLin,nPosDel]
			cXml += "<ITEM>"+CRLF
			For nCol := 1 To Len(aHeader)
				cXml += GetXmlCpo(aHeader[nCol,2], aCols[nLin,nCol]) 						
			Next nCol	
			cXml += "</ITEM>"+CRLF
		EndIf
	Next nLin
	
	cXml += "</"+cAlias+">"+CRLF
	
Return cXml	

/**
 * Funcao		:	ImportaCfg
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	25/12/10
 * Descricao	:	Importa as Configuracoes de Boleto
 */
Static Function ImportaCfg()
	
	Local oXml              	
	
	Local cArquivo  	:= ""
	Local cErro			:= ""
	Local cAviso		:= ""    
	Local cCampo		:= ""
	Local cMemCpo		:= ""  
	Local cXmlCpo		:= ""
	
	Local nI			:= 0
	Local nLin			:= 0
	Local nCol			:= 0
		
	Local aEstrZB1		:= ZB1->(dbStruct())	
	
	Private oXmlZb1
	
	// Coleta o Arquivo a ser Importado		
	cArquivo := cGetFile("Arquivos XML (*.xml) |*.xml|", "Importar Configuração", 0, "", .T., GETF_LOCALHARD+GETF_NETWORKDRIVE)
	
	// Verifica se o Usuario informou algum arquivo
	If Empty(cArquivo)
		Return	
	EndIf
	
	// Valida a Existencia do Arquivo
	If !File(cArquivo)
		AdvplFun():ShowHelp("Falha ao Abrir Arquivo", "Arquivo não encontrado", "Informe um Arquivo válido")  
		Return	
	EndIf
	
	// Geracao do Objeto XML
	oXml := XmlParser(MemoRead(cArquivo), "_", @cErro, @cAviso)
	
	// Verifica se o objeto foi Gerado
	If ValType(oXml) <> "O"
		AdvplFun():ShowHelp("Falha ao Importar XML", cErro, "Verifique se o arquivo informado refere-se a um arquivo de Configuração de Boletos")    
		Return
	EndIf
	
	// Solicita confirmação do usuario para Importação da Configuração
	If Aviso(FunDesc(), "Confirma Importação do Arquivo "+cArquivo+" ?", {"Sim","Não"}, 2, "Atenção") <> 1
		Return	
	EndIf
	
	// Campos do Cabecalho
	oXmlZb1 := oXml:_ConfigBol:_ZB1
	
	For nI := 1 To Len(aEstrZB1)
		cCampo  := AllTrim(aEstrZB1[nI,1])				
		cMemCpo := "M->"+cCampo 
		cXmlCpo := "oXmlZb1:_"+cCampo+":Text"
		If (Type(cMemCpo) <> "U" .AND. Type(cXmlCpo) <> "U")
			If (ValType(&(cMemCpo)) == "N")
				&(cMemCpo) := Val(&(cXmlCpo))
			ElseIf (ValType(&(cMemCpo)) == "D")	
				&(cMemCpo) := CtoD(&(cXmlCpo))
			Else
				&(cMemCpo) := PadR(&(cXmlCpo), Len(&(cMemCpo)))
			EndIf			
		EndIf	
	Next nI	
	
	// Instrucoes de Cobranca
	ImpXmlGd(oXml:_ConfigBol:_ZB2, @oGetDados1, aHeader1)
	
	// Campo Live Codigo Barras
	ImpXmlGd(oXml:_ConfigBol:_ZB3, @oGetDados2, aHeader2)
	
	// Posicionamento de Tabelas
	ImpXmlGd(oXml:_ConfigBol:_ZB4, @oGetDados3, aHeader3)
						
Return   

/**
 * Funcao		:	ImpXmlGd
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	25/12/10
 * Descricao	:	Importa os Campos do XML para os GetDados
 */
Static Function ImpXmlGd(oXml, oGetDados, aHeader)
	
	Local cCampo	:= ""
	Local cXmlCpo	:= ""
	Local nLin		:= 0
	Local nCol		:= 0	
	Local nPosDel 	:= Len(aHeader)+1	
	Local aCols		:= {}
	Private aItens	:= {}
	
	If (ValType(oXml:_Item) == "A")
		aItens := oXml:_Item	
	Else
		aAdd(aItens, oXml:_Item)
	EndIf
	
	For nLin := 1 To Len(aItens)
		aAdd(aCols, Array(nPosDel))		
		For nCol := 1 To Len(aHeader)
			cCampo 	:= aHeader[nCol,2]
			cXmlCpo := "aItens["+AllTrim(Str(nLin))+"]:_"+cCampo+":Text"			
			aTail(aCols)[nCol] 	 := PadR(&(cXmlCpo), TamSx3(cCampo)[1])		
			aTail(aCols)[nPosDel]:= .F.
		Next nCol			         	
	Next nLin
	
	oGetDados:aCols := aClone(aCols)
	oGetDados:oBrowse:Refresh()
	    	
Return         
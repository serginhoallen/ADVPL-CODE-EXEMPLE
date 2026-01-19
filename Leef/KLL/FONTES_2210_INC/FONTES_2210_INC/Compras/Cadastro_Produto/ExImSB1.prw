#Include "Protheus.ch"
#Include "Topconn.ch"

/*/{Protheus.doc} ExImSB1
Rotina que Exporta e Importa um arquivo CSV com os dados dos Produtos ( SB1 ).
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
User Function ExImSB1()

	Local cUsrAcess   := AllTrim(SuperGetMV( "ES_EXIMSB1",,"000000" ))
	Local cUsrAtual   := RetCodUsr()

	Private cGDir     := Space(250)
	Private cGGrpDe   := Space(4)
	Private cGGrpAte  := "ZZZZ"
	Private cGTpDe    := Space(2)
	Private cGTpAte   := "ZZ"
	Private cGFornDe  := Space(6)
	Private cGFornAte := "ZZZZZZ"
	Private cGPLMDe   := Space(3)
	Private cGPLMAte  := "ZZZ"
	Private cCBOper   := "Exportar"

	SetPrvt("oDlg","oGPLMAte","oSDir","oProcess")
	SetPrvt("oGDir","oGGrpDe","oGGrpAte","oGTpDe","oGTpAte","oGFornDe","oGFornAte")

	If !(cUsrAtual  $ cUsrAcess)
		MsgAlert("Usuario sem permissão de acesso a rotina")
		Return
	EndIf


	oDlg       := MSDialog():New( 092,232,632,689,"Exportar / Importar Produtos",,,.F.,,,,,,.T.,,,.T. )

				  TSay():New( 012,028,{||"Operação"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
				  TComboBox():New( 012,076,{|u| If(PCount()>0,cCBOper:=u,cCBOper)},{"Exportar","Importar"},072,010,oDlg,,{||HabDesab()},,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cCBOper )

	oSDir	   := TSay():New( 032,028,{||"Diretório"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGDir      := TGet():New( 032,076,{|u| If(PCount()>0,cGDir:=u,cGDir)},oDlg,072,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T./*ReadOnly*/,.F.,"","cGDir",,)
			      TButton():New( 032,156,"Selecione",oDlg,{||SelDirArq()},037,012,,,,.T.,,"",,,,.F. )

				  TSay():New( 052,028,{||"Grupo De"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGGrpDe    := TGet():New( 052,076,{|u| If(PCount()>0,cGGrpDe:=u,cGGrpDe)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SBM","cGGrpDe",,)

				  TSay():New( 072,028,{||"Grupo Até"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGGrpAte   := TGet():New( 072,076,{|u| If(PCount()>0,cGGrpAte:=u,cGGrpAte)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SBM","cGGrpAte",,)

				  TSay():New( 092,028,{||"Tipo de"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGTpDe     := TGet():New( 092,076,{|u| If(PCount()>0,cGTpDe:=u,cGTpDe)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"02","cGTpDe",,)

				  TSay():New( 112,028,{||"Tipo Até"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGTpAte    := TGet():New( 112,076,{|u| If(PCount()>0,cGTpAte:=u,cGTpAte)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"02","cGTpAte",,)

				  TSay():New( 132,028,{||"Fornecedor De"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
	oGFornDe   := TGet():New( 132,076,{|u| If(PCount()>0,cGFornDe:=u,cGFornDe)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"FOR","cGFornDe",,)

				  TSay():New( 152,028,{||"Fornecedor Até"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
	oGFornAte  := TGet():New( 152,076,{|u| If(PCount()>0,cGFornAte:=u,cGFornAte)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"FOR","cGFornAte",,)

				  TSay():New( 172,028,{||"Plan. MRP De"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGPLMDe    := TGet():New( 172,076,{|u| If(PCount()>0,cGPLMDe:=u,cGPLMDe)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ1","cGPLMDe",,)

				  TSay():New( 192,028,{||"Plan. MRP Até"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGPLMAte   := TGet():New( 192,076,{|u| If(PCount()>0,cGPLMAte:=u,cGPLMAte)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SZ1","cGPLMAte",,)

				  TButton():New( 228,036,"Confirmar",oDlg,{||Confirma()},037,012,,,,.T.,,"",,,,.F. )
			      TButton():New( 228,124,"Cancelar",oDlg,{||oDlg:End()},037,012,,,,.T.,,"",,,,.F. )

	oDlg:Activate(,,,.T.)

Return


/*/{Protheus.doc} SelDirArq
Função que mostra a tela conforme a Operação selecionada
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
Static Function SelDirArq()

	Local cArqDir := ""

	If cCBOper == "Exportar"
		cArqDir := cGetFile(,"Selecione o Diretório...",1,"C:\Temp\",.F.,nOR( GETF_LOCALHARD, GETF_RETDIRECTORY),.F.)
	Else
		cArqDir := cGetFile("Arquivo CSV|*.csv","Selecione o Arquivo a ser importado...",1,"C:\Temp\",.T.,nOR( GETF_LOCALHARD, GETF_NETWORKDRIVE ),.F.)
	Endif

	cGDir := Alltrim(cArqDir)
	oGDir:CtrlRefresh()

Return


/*/{Protheus.doc} HabDesab
Função que irá Habilitar ou Desabilitar os campos conforme a Operação selecionada.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
Static Function HabDesab()

	If cCBOper == "Exportar"

		oSDir:SetText("Diretório")
		oSDir:CtrlRefresh()

		cGDir := Space( 250 )
		oGDir:CtrlRefresh()

		cGGrpDe := Space(4)
		oGGrpDe:lActive := .T.
		oGGrpDe:CtrlRefresh()
		
		cGGrpAte := "ZZZZ"
		oGGrpAte:lActive := .T.
		oGGrpAte:CtrlRefresh()

		cGTpDe := Space(2)
		oGTpDe:lActive := .T.
		oGTpDe:CtrlRefresh()

		cGTpAte := "ZZ"
		oGTpAte:lActive := .T.
		oGTpAte:CtrlRefresh()

		cGFornDe := Space(6)
		oGFornDe:lActive := .T.
		oGFornDe:CtrlRefresh()

		cGFornAte := "ZZZZZZ"
		oGFornAte:lActive := .T.
		oGFornAte:CtrlRefresh()

		cGPLMDe := Space(3)
		oGPLMDe:lActive := .T.
		oGPLMDe:CtrlRefresh()

		cGPLMAte := "ZZZ"
		oGPLMAte:lActive := .T.
		oGPLMAte:CtrlRefresh()

	Else // Importar

		oSDir:SetText("Arquivo")
		oSDir:CtrlRefresh()

		cGDir := Space( 250 )
		oGDir:CtrlRefresh()

		cGGrpDe := Space(4)
		oGGrpDe:lActive := .F.
		oGGrpDe:CtrlRefresh()
		
		cGGrpAte := Space(4)
		oGGrpAte:lActive := .F.
		oGGrpAte:CtrlRefresh()

		cGTpDe := Space(2)
		oGTpDe:lActive := .F.
		oGTpDe:CtrlRefresh()

		cGTpAte := Space(2)
		oGTpAte:lActive := .F.
		oGTpAte:CtrlRefresh()

		cGFornDe := Space(6)
		oGFornDe:lActive := .F.
		oGFornDe:CtrlRefresh()

		cGFornAte := Space(6)
		oGFornAte:lActive := .F.
		oGFornAte:CtrlRefresh()

		cGPLMDe := Space(3)
		oGPLMDe:lActive := .F.
		oGPLMDe:CtrlRefresh()

		cGPLMAte := Space(3)
		oGPLMAte:lActive := .F.
		oGPLMAte:CtrlRefresh()
	Endif

Return


/*/{Protheus.doc} Confirma
Função chamada pelo botão "Confirmar" e que irá disparar o processamento conforme a Operação selecionada.
@type function
@version 12.1.25
@author Jorge Alberto 
@since 18/03/2021
/*/
Static Function Confirma()

	Local cDia    := SUBSTR(DTOS(DATE()),7,2)
	Local cMes    := SUBSTR(DTOS(DATE()),5,2)
	Local cAno    := SUBSTR(DTOS(DATE()),1,4)
	Local cArqXls := "Produtos_" + cvaltochar(cDIa) + "-" + cvaltochar(cMes) + "-" + cvaltochar(cAno) + ".CSV"

	If cCBOper == "Exportar"

		If Empty( cGDir )
			MsgAlert( "Selecione um diretório para salvar o arquivo !" )
		ElseIf File( cGDir + cArqXls )
			MsgAlert( "Já existe um arquivo gerado com a data de hoje !" )
		Else
			oProcess := MsNewProcess():New( {|lEnd| Exporta(@lEnd, cArqXls) }, "Exportando Produtos", "Montando Estrutura...", .T. /*lCancela*/ )
			oProcess:Activate()
			oDlg:End()
		EndIf

	Else // Importar

		If Empty( cGDir )
			MsgAlert( "Selecione um Arquivo para ser importado" )
		Else

			If !GetMV("MV_HISTTAB")
				MsgAlert( "O parâmetro MV_HISTTAB está desabilitado e não será possível a Alteração de produtos ! " )
			Else
				oProcess := MsNewProcess():New( {|lEnd| Importa(@lEnd) }, "Lendo arquivo e atualizando Produtos", "Montando Estrutura...", .T. /*lCancela*/ )
				oProcess:Activate()
				oDlg:End()
			Endif
		Endif
	Endif
	
Return


/*/{Protheus.doc} Exporta
Realiza a geração do arquivo CSV com os dados do Produtos
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
Static Function Exporta(lEnd, cArqXls)

	Local cDir 		  := GetSrvProfString ("STARTPATH","")
	Local _cAliasX3   := GetNextAlias()
	Local cCrLf       := Chr(13) + Chr(10)
	Local _uLinha     := ""
	Local cAliasQry   := ""
	Local cQuery      := ""
	Local cCampos     := ""
	Local nX          := 0
	Local x           := 0
	Local y           := 0
	Local nHandle     := 0
	Local nTotReg     := 0
	Local aItem       := {}
	Local aCabExcel   := {}
	Local aItensExcel := {}

	Begin Sequence

		ProcLogIni({},"EXIMSB1","EXPORTA_PROD")
		ProcLogAtu("INICIO")

		OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cAliasX3,"SX3",Nil,.F.)
		
		if Select(_cAliasX3) > 0
			dbSelectArea(_cAliasX3)
			(_cAliasX3)->(dbSetOrder(1))
			(_cAliasX3)->(dbSeek("SB1"))
			While ( !(_cAliasX3)->(Eof()) .And. (_cAliasX3)->X3_ARQUIVO == "SB1" )
				if (_cAliasX3)->X3_TIPO <> 'M' .AND. (_cAliasX3)->X3_CONTEXT <> 'V' .AND. X3USO((_cAliasX3)->X3_USADO) .OR. ("_FILIAL" $ (_cAliasX3)->X3_CAMPO .OR. "B1_EMIN" $ (_cAliasX3)->X3_CAMPO)
					AADD(aCabExcel, {alltrim((_cAliasX3)->X3_CAMPO), (_cAliasX3)->X3_TIPO, (_cAliasX3)->X3_TAMANHO, (_cAliasX3)->X3_DECIMAL, (_cAliasX3)->X3_PICTURE})
					cCampos += alltrim((_cAliasX3)->X3_CAMPO) + ","
				endif 
			(_cAliasX3)->(DBSkip())
			EndDo
		endif
		(_cAliasX3)->(dbCloseArea())

		nHandle := MsfCreate( cDir + cArqXls, 0 )
		If nHandle <= 0
			MsgAlert("Falha na criação do arquivo " + cArqXls )
			ProcLogAtu("ERRO","Falha na criação do arquivo " + cArqXls )
			Break
		EndIf		

		If !Empty( cCampos )
			cCampos := Left( cCampos, Len( cCampos ) -1 )
		Endif

		cAliasQry := GetNextAlias()
		cQuery := "SELECT " + cCampos + " "
		cQuery += "FROM "+RETSQLNAME('SB1')+" "
		cQuery += "WHERE D_E_L_E_T_ = ' ' "
		cQuery += "AND B1_GRUPO BETWEEN '" + cGGrpDe + "' AND '" + cGGrpAte + "' "
		cQuery += "AND B1_TIPO BETWEEN '" + cGTpDe + "' AND '" + cGTpAte + "' "
		cQuery += "AND B1_PROC BETWEEN '" + cGFornDe + "' AND '" + cGFornAte + "' " // B1_KLLFORN
		cQuery += "AND B1_PLMRP BETWEEN '" + cGPLMDe + "' AND '" + cGPLMAte + "' "

		//MemoWrit( "c:\temp\ExImSB1.sql", cQuery)

		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. ) 
		
		dbSelectarea(cAliasQry)
		Count To nTotReg
		dbGoTop()
		oProcess:SetRegua1( nTotReg )	

		While (cAliasQry)->(!EOF())

			aItem := Array(Len(aCabExcel))

			For nX := 1 to Len(aCabExcel)
				IF aCabExcel[nX][2] == "C"
					aItem[nX] := CHR(160)+(cAliasQry)->&(aCabExcel[nX][1])
				ELSE
					aItem[nX] := (cAliasQry)->&(aCabExcel[nX][1])
				ENDIF

				If lEnd
					Break
				EndIf
			Next nX

			oProcess:IncRegua1( "Lendo cadastro de Produtos..." )

			AADD(aItensExcel,aItem)
			aItem := {}

			If lEnd
				Break
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->( dbCloseArea() )

		aEval(aCabExcel, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aCabExcel), ";", "") ) } )

		fWrite(nHandle, cCrLf )

		oProcess:SetRegua2( Len( aItensExcel ) )

		for x:=1 to len(aItensExcel)

			_uLinha := ""
			For y:=1 to len(aCabExcel)

				if y < len(aCabExcel)
					if aCabExcel[y][2] == "D"
						_uLinha += DtoC(StoD(aItensExcel[x][y])) + ";"
					elseif aCabExcel[y][2] == "N"
						_uLinha += cValtoChar(aItensExcel[x][y])+ ";"
					else
						_uLinha += alltrim(aItensExcel[x][y]) + ";"
					endif
				else
					if aCabExcel[y][2] == "D"
						_uLinha += DtoC(StoD(aItensExcel[x][y]))
					elseif aCabExcel[y][2] == "N"
						_uLinha += cValtoChar(aItensExcel[x][y])
					else
						_uLinha += alltrim(aItensExcel[x][y])
					endif
				endif

				If lEnd
					Break
				EndIf
			Next y

			oProcess:IncRegua2( "Gravando no arquivo Produtos " + cValtoChar(x) + " / " + cvaltochar( Len( aItensExcel) ) )

			fWrite(nHandle, _uLinha + cCrLf )
			If lEnd
				Break
			EndIf

		Next x

		fClose(nHandle)
		nHandle := 0
		
		CpyS2T( cDir + cArqXls, cGDir, .T. ) //copia para o temp do user

		If FERASE(cDir + cArqXls) == -1 //apago arquivo do system
			MsgStop('Falha na exclusão do Arquivo da pasta SYSTEM.')
			ProcLogAtu("ERRO","Falha na exclusão do arquivo na pasta SYSTEM.")
		Endif

		// If ApOleClient( 'MsExcel' )
		// 	oExcelApp := MsExcel():New()
		// 	oExcelApp:WorkBooks:Open( cGDir + cArqXls ) // Abre uma planilha
		// 	oExcelApp:SetVisible(.T.)
		// EndIf
	
	End Sequence

	If lEnd
		MsgInfo( "Cancelado pelo usuário !" )
		ProcLogAtu("ALERTA","Cancelado pelo usuário" )
	Else
		MsgInfo( "Exportação concluída com sucesso! Arquivo: " + cCrLf + cGDir + cArqXls, "Informação" )
		ProcLogAtu("MENSAGEM","Exportação concluída com sucesso", cGDir + cArqXls )
	EndIf

	ProcLogAtu("FIM")

	If nHandle > 0
		fClose(nHandle)
	Endif

	oDlg:End()

Return


/*/{Protheus.doc} Importa
Realiza a leitura do arquivo informado e atualiza os dados no cadastro de Produtos
@type function
@version 12.1.25
@author Jorge Alberto - Solutio 
@since 18/03/2021
/*/
Static Function Importa(lEnd)

	Local oFile
	Local nLinha   := 0
	Local nColuna  := 0
	Local aDadImp  := {}
	Local aErros   := {}
	Local aMata010 := {}
	Local cDir     := AllTrim( SuperGetMV("ES_DIREIPR",,"\ExImSB1\") )
	Local cHora    := ""
	Local _cSX32   := ""
	Local _clog    := ""
	Local cArqLog  := ""
	Local cErro110 := ""

	If !MsgNoYes( "Foram retiradas as linhas SEM INFORMAÇÕES do arquivo ?", "Linhas sem produto" )
		Return
	EndIf

	If !ExistDir( cDir )
		MakeDir( cDir )
	EndIf

	Begin Sequence
		
		ProcLogIni({},"EXIMSB1","IMPORTA_PROD")
		ProcLogAtu("INICIO")

		//Classe FW para leitura de CSV
		//Antiga classe possui limitação de 1022bytes por linha
		oFile := FWFileReader():New( cGDir )

		ProcLogAtu("MENSAGEM","Iniciando a leitura dos dados do Arquivo", cGDir)

		oProcess:SetRegua1(0) 
		oProcess:IncRegua1("Lendo o arquivo...")

		if (oFile:Open())
			While (oFile:hasLine())
				nLinha ++
				aTmp := StrTokArr(oFile:GetLine(),";")
				If Len( aTmp ) > 0
					if nLinha == 1 //Cabeçalho
						AADD(aDadImp, aTmp ) //Criação do Array de cabeçalho
						_nTamCab := len(aDadImp[1])
						IF "B1_FILIAL" <> ALLTRIM(aDadImp[1][1]) .AND. "B1_COD" <> ALLTRIM(aDadImp[1][2])
							Alert("Processo abortado, pois o arquivo não possui um cabeçalho válido! Verifique o arquivo!!!")
							ProcLogAtu("ERRO","Processo abortado, pois o arquivo não possui um cabeçalho válido! Verifique o arquivo!!!")
							Break
						ENDIF
					else
						AADD(aDadImp, aTmp ) //Criação do Array de dados
						IF len(aDadImp[nLinha]) < _nTamCab
							_nDif := _nTamCab - len(aDadImp[nLinha])
							for nColuna:=1 to _nDif
								AAdd(aDadImp[nLinha]," ")
							Next
						ENDIF
					endif
				endif
				oProcess:IncRegua1("Lendo o arquivo...")
				If lEnd
					oFile:Close()
					Break
				EndIf
			EndDo
			oFile:Close()
		Else
			MsgAlert("Não foi possível abrir o Arquivo CSV")
			ProcLogAtu("ERRO","Processo abortado, pois não foi possível abrir o Arquivo CSV")
			Break
		endif

		//Inicio da Validação dos Dados
		nColFim:= len( aDadImp[1] ) //Nro de colunas do primeiro registro

		_cSX32 := GetNextAlias()
		OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX32,"SX3",Nil,.F.)
		
		If Select(_cSX32) <= 0
			MsgAlert( "Não foi possível abrir o SX3 ")
			ProcLogAtu("ERRO","Não foi possível abrir o SX3")
			Break
		EndIf

		dbSelectArea(_cSX32)
		(_cSX32)->(dbSetOrder(2)) //X3_CAMPO

		For nColuna:=1 to nColFim

			If (_cSX32)->(dbSeek(aDadImp[1][nColuna]))
			
				cTipo := (_cSX32)->X3_TIPO
				nTam  := (_cSX32)->X3_TAMANHO
				
				For nLinha:= 2 to len(aDadImp)
					if cTipo == "C"

						cConteudo := aDadImp[nLinha][nColuna]

						While asc(substr(cConteudo,1,1)) == 160 .or. asc(substr(cConteudo,1,1)) == 34
							cConteudo := substr(cConteudo,2,len(cconteudo))
						EndDo

						//Tratamento simbolo de polegadas
						cConteudo := StrTran( cConteudo, '""', '!@')
						cConteudo := StrTran( cConteudo, '"', '')
						cConteudo := StrTran( cConteudo, '!@', '"')

						//tratamento do primeiro caractere em branco
						aDadImp[nLinha][nColuna] := PadR(cConteudo,nTam)

					elseif cTipo == "N"
						nValor := VAL(aDadImp[nLinha][nColuna])
						aDadImp[nLinha][nColuna] := nValor
					elseif cTipo == "D"
						dData := CTOD(aDadImp[nLinha][nColuna])
						aDadImp[nLinha][nColuna] := dData
					endif
				Next i
			EndIf
			If lEnd
				(_cSX32)->(dbCloseArea())
				Break
			EndIf
		Next nColuna
		(_cSX32)->(dbCloseArea())

		DBSelectArea("SB1")
		DBSetOrder(1)

		oProcess:SetRegua2( Len( aDadImp ) )

		//Processa as alterações
		For nLinha:=2 to len(aDadImp)

			//Posições devem ser fixas de Filial e Código do Produto
			SB1->( DBSeek( aDadImp[nLinha][1] + aDadImp[nLinha][2] ) )
			aMata010 := {}
			_clog    := ""

			If found()

				//Campos
				For nColuna:=1 to len(aDadImp[1])

					If SB1->&(aDadImp[1][nColuna]) <> aDadImp[nLinha][nColuna]
						_ContAnt := SB1->&(aDadImp[1][nColuna])
						_ContNew := aDadImp[nLinha][nColuna]
						
						If Len( aMata010 ) <= 0
							AADD( aMata010, { "B1_COD", SB1->B1_COD, NIL } )
						Endif
						AADD( aMata010, { aDadImp[1][nColuna], _ContNew, NIL } )
							
						if VALTYPE( _ContAnt ) == "C"
							_clog := "Carregando dados do Produto Código: " + alltrim(aDadImp[nLinha][2]) +" - Campo " +(aDadImp[1][nColuna])+ " - " + alltrim(_ContAnt)+ " >> " + alltrim(_ContNew)
						elseif VALTYPE( _ContAnt ) == "D"
							_clog := "Carregando dados do Produto Código: " + alltrim(aDadImp[nLinha][2]) +" - Campo " +(aDadImp[1][nColuna])+ " - " + dtoc(_ContAnt)+ " >> " + dtoc(_ContNew)
						elseif VALTYPE( _ContAnt ) == "N"
							_clog := "Carregando dados do Produto Código: " + alltrim(aDadImp[nLinha][2]) +" - Campo " +(aDadImp[1][nColuna])+ " - " + cvaltochar(_ContAnt)+ " >> " + cvaltochar(_ContNew)
						endif

						AADD(aErros, _clog)

					endif
				Next nColuna

				If Len( aMata010 ) > 0
					lMsErroAuto := .F.
					MSExecAuto({|x,y| Mata010(x,y)},aMata010,4/*Alteração*/)

					If lMsErroAuto
						cErro110 := MostraErro( cDir, "ExImSB1-" + AllTrim( SB1->B1_COD ) + ".txt" )
						AADD( aErros, "#################################################")
						AADD( aErros, "Erro na execução automática do Produto " + AllTrim( SB1->B1_COD ) + " conforme dados abaixo:" + CRLF + cErro110 )
						AADD( aErros, "#################################################")
						FERASE( cDir + "ExImSB1-" + AllTrim( SB1->B1_COD ) + ".txt" )
					Else
						AADD(aErros, "Alterados os dados carregados anteriormente !")
					Endif
				Endif

			Else
				AADD(aErros,"Produto no arquivo não existe no sistema: " + aDadImp[nLinha][2] )
			endif

			oProcess:IncRegua2( "Atualizando Produto " + cValToChar(nLinha) + " / " + cValtoChar( Len( aDadImp ) ) ) 

			If lEnd
				Break
			EndIf
		Next nLinha

	End Sequence

	IF len(aErros) > 0
		cHora := Time()
		cArqLog := cDir + "LogAlteracao_"+DTOS(dDatabase)+"_"+StrTran( cHora, ":", "" )+".txt"
		nHandle := FCREATE( cArqLog )
		If nHandle < 0
			MsgAlert("Erro na criação do aquivo de log em " + cArqLog )
			ProcLogAtu("ERRO","Erro na criação do arquivo de log em " + cArqLog )
		Else
			// Grava na primeira linha o nome do usuário, data e hora.
			// Isso é MUITO importante pois no fonte KLLC001.prw será usado para mostrar os dados
			FWrite(nHandle, cUsrNome + " - " + DtoC( dDatabase ) + " - " + cHora + CRLF)

			For nLinha := 1 to len(aErros)
				FWrite(nHandle, aErros[nlinha] + CRLF)
			Next nLinha
			FClose(nHandle)
		EndIf


		If lEnd
			MSGINFO( "Cancelado pelo usuário !", "F.I.M !" )
			ProcLogAtu("ALERTA","Cancelado pelo usuário com arquivo de Log das alterações", cArqLog )
		Else
			MSGINFO( "Importação concluída com sucesso, verifique o log gerado !", "F.I.M !" )
			ProcLogAtu("MENSAGEM","Importação concluída com sucesso e com arquivo de Log", cArqLog )
		EndIf
	ELSE

		If lEnd
			MSGINFO( "Cancelado pelo usuário sem nenhum Produto alterado !", "F.I.M !" )
			ProcLogAtu("ALERTA","Cancelado pelo usuário sem nenhum produto alterado" )
		Else
			MSGINFO( "Erro no processamento, nenhum Produto foi alterado !", "F.I.M !" )
			ProcLogAtu("ERRO","Erro no processamento, nenhum produto foi alterado" )
		ENDIF
	ENDIF

	ProcLogAtu("FIM")

Return

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE DS_MODALFRAME 128
 
User Function IMPXMLPN()

	Local aComboBx1	 := {"S=Sim","N=Não","M=Mover"}
	Local aComboBx2	 := {"A=Arquivo","D=Diretório"}
	Local nOpc       := 0
	Local cPT        := ""
	
	Private cDelXML  := SuperGetMv("MV_XMLMOVE",.T.,"N")
	Private cTpImp   := SuperGetMv("MV_XMLTPIM",.T.,"A")
	Private lPcObrig := SuperGetMv("MV_XMLPCOB",.T.,"S") == "S"
	Private lLeitora := SuperGetMv("MV_XMLLEIT",.T.,"S") == "S"
	Private lVerTela := SuperGetMv("MV_XMLTELA",.T.,"N") == "S"
	Private lTelaObr := .F.
	Private cXMLPath := Space(255)
	Private cXMLChav := Space(45)
	Private cOrig    := FunName()
	Private oXMLPath
	Private oXMLChav
	Private oTimer
	Private oDlg

	Define MsDialog oDlg Title "Selecionar o XML a ser importado" From C(304),C(416) To C(395),C(931) Pixel
	
		@ C(028),C(117) Button "Parâmetros" Size C(037),C(012) Action( ConfPar() ) Pixel OF oDlg
		@ C(024),C(157) Button "Importar XML" When ( File( Alltrim( cXMLPath ) ) ) Action( SeleXML() ) Size C(056),C(016) Pixel Of oDlg
		@ C(024),C(216) Button "Sair" Size C(037),C(016) Action ( oDlg:End() ) Pixel Of oDlg
		@ C(005),C(243) Button "Ver" Size C(012),C(014) Action( VerXml( cXMLPath ) ) When ( File( Alltrim( cXMLPath ) ) .And. !lLeitora ) Pixel Of oDlg
		@ C(004),C(004) MsGet oXMLChav Var cXMLChav Size C(223), C(013) COLOR CLR_BLUE Picture "99999999999999999999999999999999999999999999" Valid( Iif( !Empty( cXMLChav ), Len( AllTrim( cXMLChav ) ) == 44, .T. ) ) Pixel Of oDlg
		@ C(004),C(004) MsGet oXMLPath Var cXMLPath Size C(223), C(013) COLOR CLR_BLUE Picture "@!" READONLY Pixel Of oDlg
		@ C(023),C(056) Say "Tipo de importação" Size C(051),C(008) COLOR CLR_BLACK Pixel OF oDlg
		@ C(023),C(006) Say "Excluir XML ?" Size C(043),C(008) COLOR CLR_BLACK      Pixel OF oDlg
		@ C(030),C(006) ComboBox cDelXML Items aComboBx1 Size C(046),C(010)         Pixel OF oDlg
		@ C(030),C(056) ComboBox cTpImp  Items aComboBx2 Size C(053),C(010)         Pixel OF oDlg
		@ C(005),C(228) Button "..." Size C(015),C(014) Action( cPt := "", cPT := AllTrim( cGetFile( '*.XML|*.XML' , 'Selecione o Arquivo XML', 1, GetMv("MV_XMLPATH"), .T., GETF_LOCALHARD ) ), cXMLPath := AllTrim( Iif( Empty( cPt ), cXMLPath, cPt ) ) ) When !lLeitora Pixel Of oDlg
		
		oTimer := TTimer():New( 400, { || oTimer:Deactivate(), ValidaLeitura() }, oDlg )
		oXMLChav:lVisible := lLeitora
		oXMLPath:lVisible := !lLeitora
		
		oXMLChav:bLostFocus := { || oTimer:Activate() }
		
		If lLeitora
			oXMLChav:SetFocus()
		Else
			oXMLPath:SetFocus()
		EndIf
	
	Activate MsDialog oDlg Centered
    
Return

// Função para validação da chave lida ou digitada
Static Function ValidaLeitura()

	Local aXML  := {}
	Local _cDir := GetMv("MV_XMLPATH")
	Local lAvalChav := GetMv("MV_AVALCHA") == "T"
	Local lNomeFixo := GetMv("MV_AVALCHA") == "F"
	Local _lOk  := .F.
	
	cXMLChav := Left( cXMLChav, 44 )
	
	If Len( AllTrim( cXMLChav ) ) != 44
		Return
	EndIf
	
	_cDir := Iif( Right( _cDir, 1 ) == "\", _cDir, _cDir + "\" )

	If lNomeFixo
		cXMLPath := _cDir + StrTran( GetMv("MV_XMLPADF"), "[CHAVE]", cXMLChav )
		_lOk := File( Alltrim( cXMLPath ) )
	Else
		aXML := DIRECTORY( _cDir + "*.XML" )
		
		For _n := 1 To Len( aXML )
			If !_lOk
				If lAvalChav
					If AvalChave( _cDir + aXML[ _n, 1 ], cXMLChav )
						cXMLPath := _cDir + aXML[ _n, 1 ]
						_lOk := .T.
					EndIf
				Else
					If cXMLChav $ aXML[ _n, 1 ]
						cXMLPath := _cDir + aXML[ _n, 1 ]
						_lOk := .T.
					EndIf
				EndIf
			EndIf
		Next
	EndIf
	
	If _lOk
		If File( Alltrim( cXMLPath ) ) 
			SeleXML()
		Else
			lLeitora := !MsgYesNo("Arquivo não encontrado com a chave informada! Mudar para browse?")
			oXMLChav:lVisible := lLeitora
			oXMLPath:lVisible := !lLeitora
			If lLeitora
				oXMLChav:SetFocus()
			Else
				oXMLPath:SetFocus()
			EndIf
		EndIf
	Else
		lLeitora := !MsgYesNo("Arquivo não encontrado com a chave informada! Mudar para browse?")
		oXMLChav:lVisible := lLeitora
		oXMLPath:lVisible := !lLeitora
		If lLeitora
			oXMLChav:SetFocus()
		Else
			oXMLPath:SetFocus()
		EndIf
	EndIf

Return

// Função que verifica se a chave lida está dentro de um dos arquivos
Static Function AvalChave( cArq, cChave )

	Local _cXml := cArq
	Local _lRet := .T.

	nHandle := fOpen( _cXml, FO_READ + FO_COMPAT )
   
	If !( fError() == 0 )
		Aviso( "Atenção", "Ocorreu um erro ao tentar abrir o arquivo "+ _cXml +"!", { "Ok" } )
		_lRet := .F.
	Endif

	If _lRet
		
		// Pega o tamanho do arquivo
		FSEEK( nHandle, 0, 0 )
		nTamArq := FSEEK( nHandle, 0, FS_END )
		FSEEK( nHandle, 0, 0 )
		cBuffer := Space( nTamArq )
		FREAD( nHandle, @cBuffer, nTamArq )
		fClose( nHandle )
	    
		_lRet := At( cChave, cBuffer ) != 0
	
	EndIf

Return _lRet

// Função para visualizar o XML como uma árvore
Static Function VerXml( cCaminho )
	
	oDlgVer := MSDialog():New(180,180,550,700,'Vizualização do XML',,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oXml := TXMLViewer():New(001,001,oDlgVer,cCaminho,262,165,.T.)
	oButton := TButton():Create(oDlgVer,172,210,"Fechar",{||oDlgVer:End()},40,10,,,,.T.,,,,,,)
	oXml:SetXML( cCaminho )
	oDlgVer:Activate()
	
Return

// Função que abre a tela de seleção de XML a importar quando for múltiplos arquivos (diretório)
Static Function SeleXML()

	Local aXML  := {}
	Local _cDir := GetDirect( cXMLPath, 1 )
	
	If cTpImp == "D"

		aXML := DIRECTORY( _cDir + "*.XML" )

		// Selecionar os XML
		aXML := AvalImport( aXML, _cDir )
		
		For _n := 1 To Len( aXML )
			cXMLPath := _cDir + aXML[ _n ]
			ChekFile()
		Next

	Else
		ChekFile()
	EndIf

Return


// Seleciona todos os XML de uma vez
Static Function MarkAll( cMarca )

	Local nReg := TRB->( Recno() )

	dbSelectArea("TRB")
	dbGoTop()
	
	While !TRB->( Eof() )

		If TRB->XML_OK2 != "N"
			RecLock( 'TRB', .F. )
				TRB->XML_OK := cMarca
			MsUnLock()
		EndIf
		
		TRB->( dbSkip() )
	End
	
	TRB->( dbGoto( nReg ) )
	oBrwXml:oBrowse:Refresh()

Return

// Função que avalia se o XML pode ser selecionado para importação quando for vários XML
Static Function AvalImport( aListXML, cDir )
 
	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := {|| _nOpca:=1, _lRetorno:=lOkXml(), oDlgX:End() }
	Local bCancel   := {|| _nOpca:=0, oDlgX:End() }
	Local _cArqEmp  := ""  //Arquivo temporario com os fornecedores
	Local _aStruTrb := {}  //estrutura do temporario
	Local _aBrowse  := {}  //array do browse para demonstracao dos fornecedores
	Local aRetXML   := {}  //array de retorno com o fornecedor escolhido
	Local aColors   := { {'TRB->XML_OK2=="S"',"ENABLE","Pode ser importado"},{'TRB->XML_OK2!="S"',"DISABLE","Não pode ser importado"} }
	Local aButtons := {}
	Local nRecOnFi := 0

	Private lInverte := .F. //Variaveis para o MsSelect
	Private cMarca   := ""  //Variaveis para o MsSelect
	Private oBrwXml         //objeto do msselect
	Private oDlgX
	 
	aAdd( _aStruTrb, { "XML_OK"   , "C", 02 } ) 
	aAdd( _aStruTrb, { "XML_OK2"  , "C", 01 } ) 
	aAdd( _aStruTrb, { "XML_NUM"  , "C", TamSx3("F1_DOC")[ 1 ] } ) 
	aAdd( _aStruTrb, { "XML_SERIE", "C", TamSx3("F1_SERIE")[ 1 ] } ) 
	aAdd( _aStruTrb, { "XML_EMISS", "D", 08 } ) 
	aAdd( _aStruTrb, { "XML_FORNE", "C", TamSx3("A2_NREDUZ")[ 1 ] } ) 
	aAdd( _aStruTrb, { "XML_CHAVE", "C", 44 } ) 
	aAdd( _aStruTrb, { "XML_MOTIV", "C", 99 } ) 
	aAdd( _aStruTrb, { "XML_FILE" , "C", 99 } ) 

	aAdd( _aBrowse, { "XML_OK"   , "", ""      } ) 
	aAdd( _aBrowse, { "XML_NUM"  , "", "Número" } ) 
	aAdd( _aBrowse, { "XML_SERIE", "", "Série" } ) 
	aAdd( _aBrowse, { "XML_EMISS", "", "Emissão" } ) 
	aAdd( _aBrowse, { "XML_FORNE", "", "Fornecedor" } ) 
	aAdd( _aBrowse, { "XML_CHAVE", "", "Chave" } ) 
	aAdd( _aBrowse, { "XML_MOTIV", "", "Ocorrência" } ) 

	If Select("TRB") > 0
		TRB->(DbCloseArea())
	Endif
	 
	_cArqEmp := CriaTrab(_aStruTrb)
	dbUseArea(.T.,__LocalDriver,_cArqEmp,"TRB")
	 
	For _nX := 1 To Len( aListXML )
	 
		aDados := GetDadoXML( cDir + aListXML[ _nX, 1 ] )
		
		If aDados[ 2 ]

			RecLock("TRB",.T.)
			 
				TRB->XML_OK    := "  "
				TRB->XML_OK2   := aDados[ 1, 1 ]
				TRB->XML_NUM   := aDados[ 1, 2 ]
				TRB->XML_SERIE := aDados[ 1, 3 ]
				TRB->XML_EMISS := aDados[ 1, 4 ]
				TRB->XML_FORNE := aDados[ 1, 5 ]
				TRB->XML_CHAVE := aDados[ 1, 6 ]
				TRB->XML_MOTIV := Left( aDados[ 1, 7 ], 99 )
				TRB->XML_FILE  := aListXML[ _nX, 1 ]
	
			MsUnlock()

			nRecOnFi++

		EndIf 

	Next
	 
	If nRecOnFi > 0

		cMarca := GetMark(.F.,"TRB","XML_OK") // Define a marca para o campo
		
		aAdd( aButtons, { "HISTORIC", { || MarkAll( cMarca ) }, "Marcar Tudo", "Marcar Tudo" , { || .T.} } )
		 
		Define MsDialog oDlgX Title "Selecionar XML para importação" From C(001),C(001) To C(300),C(600) Pixel	 
			
			@ 015,005 SAY OemToAnsi("Selecione os XMLs que deseja importar")
			oBrwXml := MsSelect():New("TRB","XML_OK","",_aBrowse,@lInverte,@cMarca,{015,001,192,390},,,,,aColors)
			oBrwXml:bMark := { || cMarkXml( cMarca ) }
			Eval( oBrwXml:oBrowse:bGoTop )
			oBrwXml:oBrowse:Refresh()
		 
		Activate MsDialog oDlgX On Init ( EnchoiceBar( oDlgX, bOk, bCancel,,aButtons) ) Centered Valid _lRetorno
		 
		TRB->( DbGotop() )
		 
		If _nOpca == 1
		 
			dbSelectArea("TRB")
			dbGoTop()
			Do While TRB->( !Eof() )
			 
				If !Empty( TRB->XML_OK )//se usuario marcou o registro
				 
					aAdd( aRetXML, AllTrim( TRB->XML_FILE ) )
				 
				EndIf
			 
				TRB->( DbSkip() )
		 
			EndDo
		 
		Endif
	 
	Else
		MsgAlert("Nenhum arquivo apto a ser lido pelo programa!")
	EndIf
	
	If Select("TRB") > 0
		DbSelectArea("TRB")
		DbCloseArea()
		Ferase( _cArqEmp + OrdBagExt() )
	Endif
 
Return( aRetXML )

// Função que coleta informações de cada XML antes da importação, para a tela de seleção de XML
Static Function GetDadoXML( cPathXml )
	
	Local aDadoXML := {"S","","",CtoD(""),"","",""}
	Local nHandle  := 0
	Local nTamArq  := 0
	Local cBuffer  := ""
	Local _cErr    := ""
	Local _cWrn    := ""
	Local cNumNf   := ""
	Local cSerNf   := ""
	Local cEmissao := ""
	Local cFornec  := ""
	Local cChave   := ""
	Local cMotivo  := ""
	Local cCnpj    := ""
	Local cTpNf    := ""
	Local lRefNf   := .F.
	Local _lRet    := .T.
	Private _oXml
	Private oNF, oProtNfe, oEmitente, oIdent
	
	nHandle := fOpen( Alltrim( cPathXml ), FO_READ + FO_COMPAT )
   
	If !( fError() == 0 ) .Or. nHandle < 0
		Aviso( "Atenção", "Erro ao tentar abrir o arquivo "+ cPathXml +"!", { "Ok" } )
		_lRet := .F.
	Endif

	If _lRet
		
		// Pega o tamanho do arquivo
		fSeek( nHandle, 0, 0 )
		nTamArq := fSeek( nHandle, 0, FS_END )
		fSeek( nHandle, 0, 0 )
		cBuffer := Space( nTamArq )
		fRead( nHandle, @cBuffer, nTamArq )
		fClose( nHandle )
		
		_oXml := XmlParser( cBuffer, "_", @_cErr, @_cWrn ) // Crio o objeto XML

		If Type("_oXml:_NFEPROC:_NFE") == "U"
			Aviso( "Atenção", "Formato de XML inválido!", { "Ok" } )
			_lRet := .F.
		EndIf

		If _lRet
			oNF       := _oXml:_NFEPROC:_NFE
			oIdent    := oNF:_INFNFE:_IDE
			oEmitente := oNF:_INFNFE:_EMIT
			oProtNfe  := _oXml:_NFEPROC:_PROTNFE:_INFPROT
        EndIf
        
		If _lRet .And. _oXml != Nil

			cNumNf   := StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] )
			cSerNf   := StrZero( Val( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] )
			cEmissao := Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) )
			cChave   := oProtNfe:_CHNFE:TEXT
			cCnpj    := oEmitente:_CNPJ:TEXT
			cTpNf    := oIdent:_TPNF:TEXT
			If Type("oIdent:_NFREF") != "U"
			//If At( "nfref", Lower( cBuffer ) ) != 0
				lRefNf := .T.
			EndIf

			cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
			cQuery += " WHERE F1_CHVNFE  = '"+ cChave +"'"
			cQuery += " AND D_E_L_E_T_   = ' '"
			
			TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
			cQtdNF := (cAlias)->TOT
			(cAlias)->( DbCloseArea() )
			
			If cQtdNF > 0
				cMotivo += "Nota já cadastrada (Chave Nfe) | "
				aDadoXML[ 1 ] := "N"
			Else
				cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
				cQuery += " WHERE F1_FILIAL  = '"+ xFilial("SF1") +"'"
				cQuery += " AND F1_DOC       = '"+ cNumNf +"'"
				cQuery += " AND F1_SERIE     = '"+ cSerNf +"'"
				cQuery += " AND F1_FORNECE   = '"+ Posicione("SA2", 3, xFilial("SA2") + cCnpj, "A2_COD") +"'"
				cQuery += " AND F1_LOJA      = '"+ Posicione("SA2", 3, xFilial("SA2") + cCnpj, "A2_LOJA") +"'"
				cQuery += " AND D_E_L_E_T_   = ' '"
				
				TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
				cQtdNF := (cAlias)->TOT
				(cAlias)->( DbCloseArea() )

				If cQtdNF > 0
					cMotivo += "Nota já cadastrada (Núm./Série/Forn.) | "
					aDadoXML[ 1 ] := "N"
				EndIf

			EndIf

			// Se a nota já está cadastrada já é o suficiente para não importar, não preciso testar o restante
			If cQtdNF == 0
				
				cQuery := "SELECT COUNT(*) AS FORN FROM "+ RetSqlName("SA2") +" WHERE A2_CGC = '"+ cCnpj +"' AND D_E_L_E_T_ = ' '"
				aAreaTmp := GetArea()
				dbSelectArea("SA2")
				If FieldPos("A2_MSBLQL") > 0
					cQuery += " AND A2_MSBLQL <> '1'"
				EndIf
				RestArea( aAreaTmp )
				TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
				cQtdForn := (cAlias)->FORN
				(cAlias)->( DbCloseArea() )
				
				If cQtdForn == 0
					cFornec := "A DEFINIR"
					cMotivo += "Fornecedor não cadastrado | "
				ElseIf cQtdForn > 1
					cFornec := "A DEFINIR"
					cMotivo += "Mais de um fornecedor com o mesmo CNPJ | "
				Else
					cFornec := Posicione("SA2", 3, xFilial("SA2") + cCnpj, "A2_NREDUZ")
				EndIf
				
				If cTpNf == "0"
					cMotivo += "Tipo de nota inválido (entrada) | "
					aDadoXML[ 1 ] := "N"
				EndIf
	
				If lRefNf
					cMotivo += "Nota de retorno/devolução/complemento | "
					aDadoXML[ 1 ] := "S"
				EndIf
			Else
				cQuery := "SELECT A2_NREDUZ FROM "+ RetSqlName("SA2") +" SA2 INNER JOIN "+ RetSqlName("SF1") +" SF1 "
				cQuery += " ON A2_COD = F1_FORNECE AND A2_LOJA = F1_LOJA "
				cQuery += " WHERE SF1.D_E_L_E_T_ = '' AND SA2.D_E_L_E_T_ = '' AND F1_CHVNFE = '"+ cChave +"' "
				cQuery += " AND A2_FILIAL = '"+ xFilial("SA2") +"' AND F1_FILIAL = '"+ xFilial("SF1") +"' "
				TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
				cFornec := (cAlias)->A2_NREDUZ
				(cAlias)->( DbCloseArea() )
			EndIf			
			
			aDadoXML[ 2 ] := cNumNf
			aDadoXML[ 3 ] := cSerNf
			aDadoXML[ 4 ] := StoD( StrTran( cEmissao, "-", "" ) )
			aDadoXML[ 5 ] := cFornec
			aDadoXML[ 6 ] := cChave
			aDadoXML[ 7 ] := cMotivo
		Else
			Aviso( "Atenção", "Erro ao carregar o arquivo "+ cPathXml +"!", { "Ok" } )
		EndIf
		
	EndIf
	
Return {aDadoXML,_lRet}

// Função que fará a validação do arquivo e do seu conteúdo
Static Function ChekFile()

	Local _cXml := cXMLPath
	Local _cErr := ""
	Local _cWrn := ""
	Local _lLocFile := ( SubStr(cXMLPath,2,1) == ":" )

	Private _oXml

	If _lLocFile

		nHandle := fOpen( cXMLPath, FO_READ + FO_COMPAT,,.T. )
	   
		If !( fError() == 0 )
			Aviso( "Atenção", "Ocorreu um erro ao tentar abrir o arquivo!"+CHR(13)+CHR(10)+cXMLPath, { "Ok" } )
		Else		
			// Pega o tamanho do arquivo
			FSEEK( nHandle, 0, 0 )
			nTamArq := FSEEK( nHandle, 0, FS_END )
			FSEEK( nHandle, 0, 0 )
			cBuffer := Space( nTamArq )
			FREAD( nHandle, @cBuffer, nTamArq )
			fClose( nHandle )
			_oXml := XmlParser( cBuffer, "_", @_cErr, @_cWrn ) // Crio o objeto XML
			
		EndIf

	Else
		_oXml := XmlParserFile( cXMLPath, "_", @_cErr, @_cWrn )
    EndIf

	If _oXml != Nil
		If Type("_oXml:_NFEPROC") == "U"
			Aviso( "Atenção", "Formato de XML inválido!"+CHR(13)+CHR(10)+cXMLPath, { "Ok" } )
			oDlg:End()
		Else
			ValidaXML()
		EndIf
	Else
		Aviso( "Atenção", "Ocorreu um erro ao tentar carregar o arquivo!"+CHR(13)+CHR(10)+cXMLPath, { "Ok" } )
		oDlg:End()
	EndIf

Return

// Valida os dados do XML antes de montar a tela de inclusão
Static Function ValidaXML()

	Local oProd
	Local lCont    := .T.
	Local cQtdForn := 0
	Local cCodProd := Space( TamSX3("B1_COD")[ 1 ] )
	Local cNf      := ""
	Local cSerie   := ""
	Local lValSef  := GetMv("MV_XMLCSEF") == "S"
	Local lErrSef  := .F.

	Private aRotina   := {}
	Private oNF       := _oXml:_NFEPROC:_NFE
	Private oProtNfe  := _oXml:_NFEPROC:_PROTNFE:_INFPROT

	Private oEmitente := oNF:_INFNFE:_EMIT
	Private oIdent    := oNF:_INFNFE:_IDE
	Private oDestino  := oNF:_INFNFE:_DEST
	Private oTotal    := oNF:_INFNFE:_TOTAL:_ICMSTOT
	Private oTotRet   := IIf( Type("oNF:_INFNFE:_TOTAL:_RETTRIB") == "U", Nil, oNF:_INFNFE:_TOTAL:_RETTRIB )
	Private oTransp   := oNF:_INFNFE:_TRANSP
	Private oDet      := oNF:_INFNFE:_DET
	Private oInfAdic  := IIf( Type("oNF:_INFNFE:_INFADIC") == "U", Nil, oNF:_INFNFE:_INFADIC )

	Private aDet
	Private aDetGen
	Private aRetFor   := {}
	Private oFatura   := IIf( Type("oNF:_INFNFE:_COBR") == "U", Nil, oNF:_INFNFE:_COBR )
	Private lDuplica  := .F.
	Private lFaturas  := .F.
	Private nDuplica  := 0
	Private cMensagem := ""
	
	If lValSef
		lErrSef := ConsNFeChave( oProtNfe:_CHNFE:TEXT, "000001", .F., @cMensagem )
	Endif
	
	If !lErrSef // Se não houve problema 
		If oFatura <> Nil // Existe a tag de cobrança
			If Type("oNF:_INFNFE:_COBR:_DUP") <> "U" // Existe tag de duplicata (número, vencimento e valor)
				lDuplica := .T.
				nDuplica := IIf( ValType( oNF:_InfNfe:_Cobr:_Dup ) == "A", Len( oNF:_InfNfe:_Cobr:_Dup ), 1 )
	        Else
	        	If Type("oNF:_INFNFE:_COBR:_FAT") <> "U" // Existe fatura (número e valor total)
	        		lFaturas := .T.
	        	EndIf
	        EndIf
		EndIf
	
		aDet := IIf( ValType( oDet ) == "O", {oDet}, oDet )
		aDetGen := {}

		// Testa a TAG do CNPJ do Destinatátio
		If Type("oDestino:_CNPJ:TEXT") == "U"
			Aviso( "Atenção", "A tag que contém o CNPJ do destinatário está com problema! Verifique o XML.", { "Ok" } )
			lCont := .F.
		EndIf
	Else
		lCont := .F.
	EndIf
	
	// Verificar o CNPJ do destinatário
	If lCont
		dbSelectArea("SM0")
		If SM0->M0_CGC != oDestino:_CNPJ:TEXT
			lCont := MsgYesNo("O CNPJ do destinatário é diferente do CNPJ da empresa logada no sistema. Deseja continuar mesmo assim?")
			If !lCont
				Aviso( "Atenção", "Importação cancelada pelo usuário!", { "Ok" } )
			Endif
		EndIf
	EndIf

	// Verifica se é uma nota de saída (uma nota de entrada emitida no sistema não precisa ser importada e uma nota de entrada de outras
	// empresas não deve ser importada).
	If lCont
		If Type("oIdent:_TPNF:TEXT") == "U"
			lCont := .F.
		Else
			If oIdent:_TPNF:TEXT == "0"
				lCont := .F.
			EndIf
		EndIf
		
		If !lCont
			Aviso( "Atenção", "Tipo de nota não compatível (entrada/saída) ou TAG inválida.", { "Ok" } )
			lCont := .F.
		EndIf
	EndIf

	// Verifica se a nota faz referência a outra nota fiscal, caso que o programa atualmente não contempla	
	If lCont
		If Type("oIdent:_NFREF") != "U"
			If !lVerTela
				Aviso( "Atenção", "Existe nota referenciada, será aberta a tela padrão de inclusão para lançamento!", { "Ok" } )
			EndIf
			lTelaObr := .T. // Torna obrigatória a apresentação da tela padrão mesmo com o parametro falso
		EndIf
	EndIf

	// Testa a TAG do CNPJ do emitente
	If lCont
		If Type("oEmitente:_CNPJ:TEXT") == "U"
			Aviso( "Atenção", "A tag que contém o CNPJ do emitente está com problema! Verifique o XML.", { "Ok" } )
			lCont := .F.
		EndIf	
	EndIf
	
	// Verificar se existe o fornecedor cadastrado, através do CNPJ.
	If lCont
		cQuery := "SELECT A2_COD, A2_LOJA, A2_NOME FROM "+ RetSqlName("SA2") +" WHERE A2_CGC = '"+ oEmitente:_CNPJ:TEXT +"' AND D_E_L_E_T_ = ' '"
		aAreaTmp := GetArea()
		dbSelectArea("SA2")
		If FieldPos("A2_MSBLQL") > 0
			cQuery +=" AND A2_MSBLQL <> '1'"
		EndIf
		RestArea( aAreaTmp )
		TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
		While !(cAlias)->( Eof() )
			cQtdForn++
			(cAlias)->( dbSkip() )
		End
		(cAlias)->( dbGoTop() )

		If cQtdForn == 0
			
			lCont := MsgYesNo("Fornecedor não cadastrado no sistema! Deseja cadastrar automaticamente?" )
			
			If lCont
				lCont := CadForn() // Efetua o cadastro do fornecedor
			EndIf
			
		EndIf
		 
		// Caso tenha mesmo CNPJ mais de uma vez no cadastro, selecionar qual fornecedor.
		If lCont
		
			If cQtdForn > 1
				aRetFor := SelCodFor( oEmitente:_CNPJ:TEXT, cAlias )
			Else
				aRetFor := { { Posicione("SA2", 3, xFilial("SA2") + oEmitente:_CNPJ:TEXT, "A2_COD"), Posicione("SA2", 3, xFilial("SA2") + oEmitente:_CNPJ:TEXT, "A2_LOJA") } }
			EndIf
		
			// Verifica se existe algum valor no array
			lCont := !Empty( aRetFor[ 1 ][ 1 ] )
		
			If !lCont
				Aviso( "Atenção", "Problema na seleção do fornecedor.", { "Ok" } )
			EndIf

		EndIf
		If Select( cAlias ) > 0
			(cAlias)->( DbCloseArea() )
		EndIf
	EndIf
	
	// Verificar se nota fiscal de entrada já consta no sistema
	If lCont
		
		If Type("oIdent:_NNF") == "O"
			cNf := StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] )
		EndIf
		
		If Type("oIdent:_SERIE") == "O"
			cSerie := StrZero( Val( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] )
		EndIf
		
		cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
		cQuery += " WHERE F1_FILIAL  = '"+ xFilial("SF1") +"'"
		cQuery += " AND F1_DOC       = '"+ cNf +"'"
		cQuery += " AND F1_SERIE     = '"+ cSerie +"'"
		cQuery += " AND F1_FORNECE   = '"+ aRetFor[ 1 ][ 1 ] +"'"
		cQuery += " AND F1_LOJA      = '"+ aRetFor[ 1 ][ 2 ] +"'"
		cQuery += " AND D_E_L_E_T_   = ' '"
		
		TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
		cQtdNF := (cAlias)->TOT
		(cAlias)->( DbCloseArea() )
		
		If cQtdNF > 0
			Aviso( "Atenção", "Nota fiscal já existe no sistema para este fornecedor", { "Ok" } )
			lCont := .F.
		EndIf
		
		// Procuro também pela chave da nfe caso esteja com formato numerico diferente do numero na SF1
		If lCont
			cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
			cQuery += " WHERE F1_CHVNFE  = '"+ oProtNfe:_CHNFE:TEXT +"'"
			cQuery += " AND D_E_L_E_T_   = ' '"
			
			TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
			cQtdNF := (cAlias)->TOT
			(cAlias)->( DbCloseArea() )
			
			If cQtdNF > 0
				Aviso( "Atenção", "Nota fiscal já existe no sistema, verificado pelo número da chave na SEFAZ.", { "Ok" } )
				lCont := .F.
			EndIf
		EndIf

	EndIf

	// Verifica o array de itens
	If lCont
		If ValType( aDet ) != "A"
			Aviso( "Atenção", "XML sem itens!", { "Ok" } )
			lCont := .F.
		Else
			If Len( aDet ) == 0
				Aviso( "Atenção", "XML sem itens!", { "Ok" } )
				lCont := .F.
			EndIf
		EndIf
	EndIf
		
	// Verificar se os produtos estão cadastrados no Produto x Fornecedor (SA5)
	// Verificar se usará produto genérico (sem cadastro no SA5)
	If lCont
			
		dbSelectArea("SA5")
		dbSetOrder(14)
		
		For _nX := 1 To Len( aDet )
		
			oProd    := aDet[ _nX ]
			cCodProd := Space( TamSX3("B1_COD")[ 1 ] )
			cCodPrf  := ""
			cDescPrf := ""
		
			cCodPrf  := oProd:_PROD:_CPROD:TEXT // Pego o código de produto do fornecedor
			cDescPrf := oProd:_PROD:_XPROD:TEXT // Pego a descrição do produto do fornecedor

			If !Empty( cCodPrf )

				dbSetOrder(14)
				If SA5->( dbSeek( xFilial("SA5") + aRetFor[ 1 ][ 1 ] + aRetFor[ 1 ][ 2 ] + cCodPrf ) )
					// Usa o código cadastrado na tabela SA5 e deixa em branco o array do código genérico
					cCodProd := SA5->A5_PRODUTO
					aAdd( aDetGen, { .F., "" } )
				Else
					// Incluir item no cadastro Produto x Fornecedor (SA5) ou escolher produto genérico do item
					cCodProd := IncSA5( cCodPrf, cDescPrf, _nX )
				EndIf
	
			EndIf
		
			If Empty( cCodProd )
				Aviso( "Atenção", "Item "+ StrZero( _nX, 3 ) +" da nota com problema na identificação do produto. A importação foi cancelada.", { "Ok" } )
				If lLeitora
					oXMLChav:SetFocus()
				Else
					oXMLPath:SetFocus()
				EndIf
				lCont := .F.
				Exit
			EndIf

		Next
	
	EndIf

	If lCont
		MontaTela()
	EndIf

Return

// Função que monta a tela demonstrando as informações da nota
Static Function MontaTela()

	Local aModFrt  := { {"0", "Por conta do emitente"}, {"1", "Por conta do destinatário"}, {"2", "Por conta de terceiros"}, {"9", "Sem Frete"} }
	Local aFinNfe  := { {"1", "NF-e normal"}, {"2", "NF-e complementar"}, {"3", "NF-e de ajuste"} }
	Local aTipEmi  := { {"1", "Normal"}, {"2", "Contingência FS"}, {"3", "Contingência SCAN"}, {"4", "Contingência DPEC"}, {"5", "Contingência FS-DA"} }
	Local aTipOpe  := { {"0", "Entrada"}, {"1", "Saída"} }
	Local aTipAmb  := { {"1", "Produção"}, {"2", "Homologação"} }
	Local aRegTrb  := { {"1", "Simples Nacional"}, {"2", "Simples Nacional - Excesso de receita bruta"}, {"3", "Regime Normal"} }
	Local aSitTrib := {"00","10","20","30","40", "41", "50", "51", "60", "70", "90"}
	
	// Variáveis do folder 1 - NFE
	Local cGet01 := StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] )
	Local cGet02 := StrZero( Val( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] )
	Local cGet03 := oProtNfe:_CHNFE:TEXT
	Local cGet06 := oNF:_INFNFE:_VERSAO:TEXT
	Local cGet04 := Stod( StrTran( Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) ) , "-", "" ) )
	Local cGet05 := Val( oTotal:_VNF:TEXT )
	Local cGet08 := oIdent:_TPEMIS:TEXT +" - "+ aTipEmi[ aScan( aTipEmi, { |o| o[ 1 ] == oIdent:_TPEMIS:TEXT } ), 2 ]
	Local cGet09 := oIdent:_TPNF:TEXT +" - "+ aTipOpe[ aScan( aTipOpe, { |o| o[ 1 ] == oIdent:_TPNF:TEXT } ), 2 ]
	Local cGet10 := oIdent:_FINNFE:TEXT +" - "+ aFinNfe[ aScan( aFinNfe, { |o| o[ 1 ] == oIdent:_FINNFE:TEXT } ), 2 ]
	Local cGet11 := oIdent:_VERPROC:TEXT
	Local cGet07 := oIdent:_NATOP:TEXT
	Local cGet12 := oProtNfe:_XMOTIVO:TEXT
	Local cGet13 := DtoC( StoD( StrTran( Left( oProtNfe:_DHRECBTO:TEXT, RAT("T",oProtNfe:_DHRECBTO:TEXT) - 1 ), "-", "" ) ) ) +" "+ SubStr( oProtNfe:_DHRECBTO:TEXT, RAT("T",oProtNfe:_DHRECBTO:TEXT) + 1 )
	Local cGet14 := If( Type("oProtNfe:_NPROT") == "O", oProtNfe:_NPROT:TEXT, "" )
	Local cGet15 := If( Type("oProtNfe:_DIGVAL") == "O", oProtNfe:_DIGVAL:TEXT, "" )
	Local cGet64 := oIdent:_TPAMB:TEXT +" - "+ aTipAmb[ aScan( aTipAmb, { |o| o[ 1 ] == oIdent:_TPAMB:TEXT } ), 2 ]
	
	// Variáveis do folder 2 - EMITENTE
	Local cGet16 := Transform( oEmitente:_CNPJ:TEXT, PesqPict("SA1", "A1_CGC") )
	Local cGet17 := oEmitente:_XNOME:TEXT
	Local cGet18 := oEmitente:_IE:TEXT
	Local cGet19 := If( Type("oEmitente:_XFANT") == "O", oEmitente:_XFANT:TEXT, "" )
	Local cGet20 := If( Type("oEmitente:_CRT") == "O", oEmitente:_CRT:TEXT +" - "+ aRegTrb[ aScan( aRegTrb, { |o| o[ 1 ] == oEmitente:_CRT:TEXT } ), 2 ], "" )
	Local cGet21 := If( Type("oEmitente:_ENDEREMIT:_XLGR") == "O"   , oEmitente:_ENDEREMIT:_XLGR:TEXT +", "+ oEmitente:_ENDEREMIT:_NRO:TEXT +" "+ If( Type("oEmitente:_ENDEREMIT:_XCPL") == "O", oEmitente:_ENDEREMIT:_XCPL:TEXT, "" ), "" )
	Local cGet22 := If( Type("oEmitente:_ENDEREMIT:_XBAIRRO") == "O", oEmitente:_ENDEREMIT:_XBAIRRO:TEXT, "" )
	Local cGet23 := If( Type("oEmitente:_ENDEREMIT:_XMUN") == "O"   , oEmitente:_ENDEREMIT:_XMUN:TEXT, "" )
	Local cGet24 := If( Type("oEmitente:_ENDEREMIT:_UF") == "O"     , oEmitente:_ENDEREMIT:_UF:TEXT, "" )
	Local cGet25 := If( Type("oEmitente:_ENDEREMIT:_CEP") == "O"    , Transform( oEmitente:_ENDEREMIT:_CEP:TEXT, PesqPict("SA1", "A1_CEP") ), "" )
	Local cGet26 := If( Type("oEmitente:_ENDEREMIT:_FONE") == "O"   , Transform( oEmitente:_ENDEREMIT:_FONE:TEXT, If( Len( oEmitente:_ENDEREMIT:_FONE:TEXT ) == 10, "@R (99) 9999-9999", "@R (99) 99999-9999" ) ), "" )
	Local cGet27 := If( Type("oEmitente:_ENDEREMIT:_XPAIS") == "O"  , oEmitente:_ENDEREMIT:_XPAIS:TEXT, "" )
	
	// Variáveis do folder 3 - DESTINATÁRIO
	Local cGet62 := Transform( oDestino:_CNPJ:TEXT, PesqPict("SA1", "A1_CGC") )
	Local cGet57 := oDestino:_XNOME:TEXT
	Local cGet61 := oDestino:_IE:TEXT
	Local cGet56 := oDestino:_ENDERDEST:_XLGR:TEXT +", "+ oDestino:_ENDERDEST:_NRO:TEXT +" "+ If( Type("oDestino:_ENDERDEST:_XCPL") == "O", oDestino:_ENDERDEST:_XCPL:TEXT, "" )
	Local cGet55 := oDestino:_ENDERDEST:_XBAIRRO:TEXT
	Local cGet54 := If( Type("oDestino:_ENDERDEST:_CEP") == "O", Transform( oDestino:_ENDERDEST:_CEP:TEXT, PesqPict("SA1", "A1_CEP") ), "" )
	Local cGet58 := If( Type("oDestino:_EMAIL") == "O", oDestino:_EMAIL:TEXT, "" )
	Local cGet60 := oDestino:_ENDERDEST:_XMUN:TEXT
	Local cGet59 := oDestino:_ENDERDEST:_UF:TEXT
	Local cGet53 := If( Type("oDestino:_ENDERDEST:_XPAIS") == "O", oDestino:_ENDERDEST:_XPAIS:TEXT, "" )
	
	// Variáveis do folder 5 - TOTAIS
	Local cGet39 := Val( oTotal:_VBC:TEXT )
	Local cGet40 := Val( oTotal:_VICMS:TEXT )
	Local cGet41 := Val( oTotal:_VBCST:TEXT )
	Local cGet42 := Val( oTotal:_VST:TEXT )
	Local cGet43 := Val( oTotal:_VPROD:TEXT )
	Local cGet44 := Val( oTotal:_VFRETE:TEXT )
	Local cGet45 := Val( oTotal:_VSEG:TEXT )
	Local cGet46 := Val( oTotal:_VOUTRO:TEXT )
	Local cGet47 := Val( oTotal:_VIPI:TEXT )
	Local cGet48 := Val( oTotal:_VNF:TEXT )
	Local cGet49 := Val( oTotal:_VDESC:TEXT )
	Local cGet50 := Val( oTotal:_VII:TEXT )
	Local cGet51 := Val( oTotal:_VPIS:TEXT )
	Local cGet52 := Val( oTotal:_VCOFINS:TEXT )
	Local cGet63 := If( Type("oTotal:_VTOTTRIB") == "O", Val( oTotal:_VTOTTRIB:TEXT ), 0 )
	
	// Variáveis do folder 6 - TRANSPORTE
	Local cGet29 := oTransp:_MODFRETE:TEXT +" - "+ aModFrt[ aScan( aModFrt, { |o| o[ 1 ] == oTransp:_MODFRETE:TEXT } ), 2 ]
	Local cGet30 := If( Type("oTransp:_TRANSPORTA:_CNPJ") == "O", Transform( oTransp:_TRANSPORTA:_CNPJ:TEXT, PesqPict("SA1", "A1_CGC") ) , "" )
	Local cGet31 := If( Type("oTransp:_TRANSPORTA:_XNOME") == "O", oTransp:_TRANSPORTA:_XNOME:TEXT , "" )
	Local cGet32 := If( Type("oTransp:_TRANSPORTA:_XMUN") == "O", oTransp:_TRANSPORTA:_XMUN:TEXT , "" )
	Local cGet33 := If( Type("oTransp:_TRANSPORTA:_UF") == "O", oTransp:_TRANSPORTA:_UF:TEXT , "" )
	Local cGet34 := If( Type("oTransp:_TRANSPORTA:_XENDER") == "O", oTransp:_TRANSPORTA:_XENDER:TEXT , "" )
	Local cGet35 := If( Type("oTransp:_VOL:_QVOL")  == "O", oTransp:_VOL:_QVOL:TEXT , "" )
	Local cGet36 := If( Type("oTransp:_VOL:_ESP")   == "O", oTransp:_VOL:_ESP:TEXT  , "" )
	Local cGet37 := If( Type("oTransp:_VOL:_PESOL") == "O", oTransp:_VOL:_PESOL:TEXT, "" )
	Local cGet38 := If( Type("oTransp:_VOL:_PESOB") == "O", oTransp:_VOL:_PESOB:TEXT, "" )
	
	// Variáveis do folder 8 - INFORMAÇÕES COMPLEMENTARES
	Local cMemo1 := If( Type("oInfAdic:_INFADFISCO") == "O", oInfAdic:_INFADFISCO:TEXT, "" )
	Local cMemo2 := If( Type("oInfAdic:_INFCPL") == "O", oInfAdic:_INFCPL:TEXT, "" )
	
	// Variáveis do folder 9 - CAMPOS COMPLEMENTARES
	// **********

	// Objetos da tela
	Local oGet01, oGet10, oGet11, oGet12, oGet13, oGet14, oGet15, oGet16, oGet17, oGet18, oGet19, oGet02, oGet20
	Local oGet21, oGet22, oGet23, oGet24, oGet25, oGet26, oGet27, oGet29, oGet03, oGet30, oGet31, oGet32, oGet33
	Local oGet34, oGet35, oGet36, oGet37, oGet38, oGet39, oGet04, oGet40, oGet41, oGet42, oGet43, oGet44, oGet45
	Local oGet46, oGet47, oGet48, oGet49, oGet05, oGet50, oGet51, oGet52, oGet53, oGet54, oGet55, oGet56, oGet57
	Local oGet58, oGet59, oGet06, oGet60, oGet61, oGet62, oGet07, oGet08, oGet09, oGet63, oGet64, oMemo1, oMemo2
	Local oBrowse2, oBoxTela
	
	Local aProd      := {}
	Local aButtons	 := {}
	Local cCodProd   := ""
	Local cNomProd   := ""
	Local aTitB1     := {'Item','Codigo','Descrição','Unid.','Quant.','Valor Unit.','Valor Total','CFOP','Base ICMS','% ICMS','Valor ICMS','Base IPI','% IPI','Valor IPI','Base ICMS ST','% ICMS ST','Valor ICMS ST'}
	Local aTitB2     := {"Número da Duplicata","Vencimento","Valor da Parcela", ""}
	Local nBaseICM   := 0
	Local nValICM    := 0
	Local nPICM      := 0
	Local nBaseICMST := 0
	Local nValICMST  := 0
	Local nPICMST    := 0
	Local nBaseIPI   := 0
	Local nValIPI    := 0
	Local nPIPI      := 0
	
	Local nOpc      := GD_INSERT + GD_DELETE + GD_UPDATE
	Local cLinOk    := "AllwaysTrue"
	Local cLinOk2   := "U_ValLinParc()"
	Local cAllOk    := "AllwaysTrue"
	Local cIniCpos  := ""
	Local cIniCpos2 := "+ZZ_PARCEL"
	Local nFreeze   := 0
	Local nMax      := 999            // Numero maximo de linhas permitidas. Valor padrao 99
	Local cFieldOk  := "AllwaysTrue"  // Funcao executada na validacao do campo
	Local cSuperDel := ""             // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
	Local cDelOk    := "AllwaysTrue"  // Funcao executada para validar a exclusao de uma linha do aCols
	Local cDelOk2   := "U_DelArrParc()"  // Funcao executada para validar a exclusao de uma linha do aCols
	Local aHead     := {}             // Array a ser tratado internamente na MsNewGetDados como aHeader
	Local aHead2    := {}             // Array a ser tratado internamente na MsNewGetDados como aHeader
	Local aCol      := {}             // Array a ser tratado internamente na MsNewGetDados como aCols
	Local aCol2     := {}             // Array a ser tratado internamente na MsNewGetDados como aCols
	// Vetor com os campos que poderao ser alterados nos produtos
	Local aAlter    := {"XX_ITNF","D1_VUNIT","D1_QUANT","D1_TOTAL","C7_TES","D1_CF","D1_ALIQIPI","D1_VALIPI","D1_PICM","D1_VALICM","D1_CONTA","D1_ITEMCTA","D1_CC","D1_OP"}
	Local aAlter2   := {"ZZ_VENCTO","ZZ_VALORE"} // Vetor com os campos que poderao ser alterados nas parcelas
	Local oFontC    := TFont():New('Courier new',,22,,.T.)
	Local oFont1    := TFont():New('Arial',,14,,.F.)
	Local aRots     := {"MATA103","MATA140"}
	Local aBlocks   := { { || If( ValTudoNF(), GravaNF(), .F. ) }, { ||  If( ValTudoPN(), GravaPN(), .F. ) } }
	Local bImporta  := aBlocks[ aScan( aRots, { |o| o == cOrig } ) ]
	Local bCancela  := { || Alert("Importação cancelada"), oDlgNfe:End() }
	
	Private aProdutos  := {}
	Private aParcelas  := {}
	Private oGetDados1
	Private oGetDados2  // Browse das parcelas de acordo com a condição de pagamento
	Private oBrowse1
	Private oTotParc
	Private oDesCond
	Private oDlgNfe
	Private oFolder1
	Private aFolder1   := {"&NFe","&Emitente","&Destinatario","&Produtos / Serviços","&Totais","T&ransporte","&Cobrança","&Inform. Adicionais"}
	Private aConds     := {}
	Private nTotParc   := 0 // Valor da soma das parcelas da condição informada
	Private cGetCnd    := Space(3)
	Private cGetNat    := Space(TamSX3("ED_CODIGO")[1])
	Private oGetCnd
	Private oGetNAt
	Private _nTotDup   := 0 // Soma o total das duplicatas
	Private lBoxTela := Iif( lTelaObr, .T., lVerTela )

	// Alimentar o array dos produtos
	For _nX := 1 To Len( aDet )
	
		aProd := {}
		oProd := aDet[ _nX ]
		cCodProd := Iif( aDetGen[ _nX, 1 ], aDetGen[ _nX, 2 ], Posicione("SA5", 14, xFilial("SA5") + aRetFor[ 1 ][ 1 ] + aRetFor[ 1 ][ 2 ] + oProd:_PROD:_CPROD:TEXT, "A5_PRODUTO") )
		cNomProd := Posicione("SB1",  1, xFilial("SB1") + cCodProd, "B1_DESC")
	    
		nBaseICM   := 0
		nValICM    := 0
		nPICM      := 0
		nBaseIPI   := 0
		nValIPI    := 0
		nPIPI      := 0
		nBaseICMST := 0
		nValICMST  := 0
		nPICMST    := 0

	    aAdd( aProd, StrZero( Val( oProd:_NITEM:TEXT ), 3 ) )
	    aAdd( aProd, cCodProd )
	    aAdd( aProd, cNomProd )
	    aAdd( aProd, Posicione("SB1", 1, xFilial("SB1") + cCodProd, "B1_UM") )
	    aAdd( aProd, Val( oProd:_PROD:_QTRIB:TEXT  ) )
	    aAdd( aProd, Val( oProd:_PROD:_VUNCOM:TEXT ) )
	    aAdd( aProd, Val( oProd:_PROD:_VPROD:TEXT  ) )
        
		// Verificação dos impostos
		If Type("oProd:_IMPOSTO") == "O"

			If Type("oProd:_IMPOSTO:_ICMS") == "O"

				// Verifica em todas as situações tributárias
				For nY := 1 To Len( aSitTrib )
					
			 		If Type("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] ) == "O" // Verifica a tag de cada situação tributária

			 			If Type("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBC") == "O" // Verifica se tem a tag da base de cálculo do ICMS

				 			nBaseICM := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBC:TEXT") )
				 			nValICM  := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_vICMS:TEXT") )
				 			nPICM    := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMS:TEXT") )

				 		EndIf

			 			If Type("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBCST") == "O" // Verifica se tem a tag da base de cálculo do ICMS ST

				 			nBaseICMST := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBCST:TEXT") )
				 			nValICMST  := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_vICMSST:TEXT") )
				 			nPICMST    := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMSST:TEXT") )

				 		EndIf

			 		EndIf
				
				Next nY
			
			EndIf
			
			// Verifica o IPI
			If Type("oProd:_IMPOSTO:_IPI") == "O"
			
				If Type("oProd:_IMPOSTO:_IPI:_IPITRIB:_VIPI") == "O"
					nValIPI := Val( oProd:_IMPOSTO:_IPI:_IPITrib:_vIPI:TEXT )
				EndIf
			 
				If Type("oProd:_IMPOSTO:_IPI:_IPITRIB:_PIPI") == "O"
					nPIPI := Val( oProd:_IMPOSTO:_IPI:_IPITrib:_pIPI:TEXT )
				EndIf

				If Type("oProd:_IMPOSTO:_IPI:_IPITRIB:_VBC") == "O"
					nBaseIPI := Val( oProd:_IMPOSTO:_IPI:_IPITRIB:_VBC:TEXT )
				EndIf
			
			EndIf

		EndIf
	    
	    aAdd( aProd, oProd:_PROD:_CFOP:TEXT )
	    aAdd( aProd, nBaseICM )
	    aAdd( aProd, nPICM )
	    aAdd( aProd, nValICM )
	    aAdd( aProd, nBaseIPI )
	    aAdd( aProd, nPIPI )
	    aAdd( aProd, nValIPI )
	    aAdd( aProd, nBaseICMST )
	    aAdd( aProd, nPICMST )
	    aAdd( aProd, nValICMST )

		aAdd( aProdutos, aProd )

	Next
	
	// Alimentar o array das parcelas
	If lDuplica // Se houverem duplicatas

		aDup := Iif( ValType(oNF:_InfNfe:_Cobr:_Dup) == "A", oNF:_InfNfe:_Cobr:_Dup, {oNF:_InfNfe:_Cobr:_Dup} )
		
		For _nX := 1 To nDuplica
			If Type("aDup[_nX]:_VDUP") != "U" .And. Type("aDup[_nX]:_DVENC") != "U"
				aAdd( aParcelas, { Iif( Type("aDup[_nX]:_NDUP") == "O", aDup[_nX]:_NDUP:TEXT, StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] ) ), PadC( DtoC( StoD( StrTran( aDup[_nX]:_DVENC:TEXT , "-", "" ) ) ), 30 ), Val( aDup[_nX]:_VDUP:TEXT ), "" } )
				_nTotDup += Val( aDup[_nX]:_VDUP:TEXT )
			Else
				lDuplica := .F.
			EndIf
		Next
		
		If !lDuplica .Or. Len( aParcelas ) == 0
			aAdd( aParcelas, { "", CtoD(""), 0, "" } )
		EndIf

	Else
		If lFaturas

			aDup := Iif( ValType(oNF:_InfNfe:_Cobr:_Fat) == "A", oNF:_InfNfe:_Cobr:_Fat, {oNF:_InfNfe:_Cobr:_Fat} )
			
			For _nX := 1 To Len( aDup )
				If Type("aDup[_nX]:_NFAT") != "U" .And. Type("aDup[_nX]:_VLIQ") != "U"
					aAdd( aParcelas, { aDup[_nX]:_NFAT:TEXT, PadC( DtoC( dDataBase ), 30 ), Val( aDup[_nX]:_VLIQ:TEXT ), "" } )
					_nTotDup += Val( aDup[_nX]:_VLIQ:TEXT )
				Else
					lFaturas := .F.
				EndIf
			Next
			
			If !lFaturas .Or. Len( aParcelas ) == 0
				aAdd( aParcelas, { "", CtoD(""), 0, "" } )
			EndIf
			
		Else
			aAdd( aParcelas, { "", CtoD(""), 0, "" } )
		EndIf
	EndIf


	// Botoes da EnchoiceBar
	aAdd( aButtons, { "PEDIDO", {|| aXmlPedi() }, "Pedido de Compra" } )
	aAdd( aButtons, { "PEDIDO", {|| aXmlIped() }, "Item Pedido de Compra" } )

	//SetKey( VK_F5, Nil )
	//SetKey( VK_F5, { || aXmlPedi() } )

	//SetKey( VK_F6, Nil )
	//SetKey( VK_F6, { || aXmlIped() } )

	Define MsDialog oDlgNfe Title "Importar" From C(248),C(516) To C(650),C(1302) Pixel
	
		// Cria as Folders do Sistema
		oFolder1 := TFolder():New(C(017),C(003),aFolder1,{},oDlgNfe,,,,.T.,.F.,C(385),C(185),)
		
		oFolder1:bSetOption := ( { |nNewOption| Click_Aba( nNewOption, oFolder1:nOption ) } )

		// Cria as Groups do Sistema
		@ C(004),C(003) To C(100),C(380) LABEL "[ Dados da NFe ]"                                            Pixel Of oFolder1:aDialogs[1]
		@ C(103),C(003) To C(140),C(380) LABEL "[ Situação da NFe na SEFAZ ]"                                Pixel Of oFolder1:aDialogs[1]
		@ C(027),C(003) To C(123),C(380) LABEL "[ Dados do Transportador ]"                                  Pixel Of oFolder1:aDialogs[6]
		@ C(130),C(003) To C(170),C(380) LABEL "[ Volumes Transportados ]"                                   Pixel Of oFolder1:aDialogs[6]
		@ C(007),C(005) To C(062),C(380) LABEL "[ Informações complementares de interesse do contribuinte ]" Pixel Of oFolder1:aDialogs[8]
		@ C(072),C(005) To C(127),C(380) LABEL "[ Informações adicionais de interesse do fisco ]"            Pixel Of oFolder1:aDialogs[8]
	
		// Folder 1 NFe
		@ C(020),C(012) Say "Numero"               Size C(020),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(020),C(085) Say "Série "               Size C(020),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(020),C(130) Say "Chave de Acesso"      Size C(045),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(020),C(340) Say "Versão"               Size C(018),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(012) Say "Emissão"              Size C(020),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(085) Say "Valor Total da Nota"  Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(160) Say "Tipo Emissão"         Size C(035),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(217) Say "Tipo Operação"        Size C(040),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(275) Say "Finalidade"           Size C(025),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(047),C(330) Say "Versão Processo"      Size C(045),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(075),C(012) Say "Natureza da Operação" Size C(060),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(075),C(330) Say "Ambiente"             Size C(060),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(118),C(012) Say "Ocorrência"           Size C(027),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(118),C(125) Say "Data"                 Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(118),C(200) Say "Protocolo"            Size C(027),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
		@ C(118),C(290) Say "Digest Value"         Size C(040),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[1]
	
		@ C(028),C(012) MsGet oGet01 Var cGet01 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(028),C(085) MsGet oGet02 Var cGet02 Size C(030),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(028),C(130) MsGet oGet03 Var cGet03 Size C(200),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(028),C(340) MsGet oGet06 Var cGet06 Size C(029),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(012) MsGet oGet04 Var cGet04 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(085) MsGet oGet05 Var cGet05 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(160) MsGet oGet08 Var cGet08 Size C(045),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(217) MsGet oGet09 Var cGet09 Size C(045),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(275) MsGet oGet10 Var cGet10 Size C(045),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(056),C(330) MsGet oGet11 Var cGet11 Size C(040),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(083),C(012) MsGet oGet07 Var cGet07 Size C(308),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(083),C(330) MsGet oGet64 Var cGet64 Size C(040),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(126),C(012) MsGet oGet12 Var cGet12 Size C(100),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(126),C(125) MsGet oGet13 Var cGet13 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(126),C(200) MsGet oGet14 Var cGet14 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
		@ C(126),C(290) MsGet oGet15 Var cGet15 Size C(080),C(009) COLOR CLR_BLUE When .F. Picture "@!"                Pixel Of oFolder1:aDialogs[1]
	
		// Folder 2 Emitente
		@ C(012),C(007) Say "CNPJ"               Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(012),C(085) Say "Razão Social"       Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(042),C(007) Say "Inscrição Estadual" Size C(060),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(042),C(085) Say "Nome Fantasia"      Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(042),C(247) Say "Regime Tributário"  Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(072),C(007) Say "Endereço"           Size C(025),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(072),C(169) Say "Bairro"             Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(072),C(247) Say "Município"          Size C(030),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(072),C(335) Say "UF"                 Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(102),C(007) Say "CEP"                Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(102),C(075) Say "Telefone"           Size C(025),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
		@ C(102),C(160) Say "País"               Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[2]
	
		@ C(022),C(007) MsGet oGet16 Var cGet16 Size C(065),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(022),C(085) MsGet oGet17 Var cGet17 Size C(275),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(052),C(007) MsGet oGet18 Var cGet18 Size C(065),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(052),C(085) MsGet oGet19 Var cGet19 Size C(150),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(052),C(247) MsGet oGet20 Var cGet20 Size C(112),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(082),C(007) MsGet oGet21 Var cGet21 Size C(150),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(082),C(169) MsGet oGet22 Var cGet22 Size C(066),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(082),C(247) MsGet oGet23 Var cGet23 Size C(076),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(082),C(335) MsGet oGet24 Var cGet24 Size C(025),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(112),C(007) MsGet oGet25 Var cGet25 Size C(057),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(112),C(075) MsGet oGet26 Var cGet26 Size C(072),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
		@ C(112),C(160) MsGet oGet27 Var cGet27 Size C(067),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[2]
	
		// Folder 3 Destinatario
		@ C(012),C(007) Say "CNPJ"               Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(012),C(085) Say "Razão Social"       Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(042),C(007) Say "Inscrição Estadual" Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(042),C(235) Say "Bairro"             Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(043),C(085) Say "Endereço"           Size C(025),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(044),C(310) Say "CEP"                Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(072),C(007) Say "Município"          Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(072),C(085) Say "UF"                 Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(072),C(160) Say "País"               Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
		@ C(102),C(007) Say "E-mail"             Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[3]
	
		@ C(022),C(007) MsGet oGet62 Var cGet62 Size C(065),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(022),C(085) MsGet oGet57 Var cGet57 Size C(282),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(053),C(007) MsGet oGet61 Var cGet61 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(054),C(085) MsGet oGet56 Var cGet56 Size C(140),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(054),C(235) MsGet oGet55 Var cGet55 Size C(066),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(054),C(310) MsGet oGet54 Var cGet54 Size C(057),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(112),C(007) MsGet oGet58 Var cGet58 Size C(250),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(082),C(007) MsGet oGet60 Var cGet60 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(082),C(085) MsGet oGet59 Var cGet59 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
		@ C(082),C(160) MsGet oGet53 Var cGet53 Size C(060),C(009) COLOR CLR_BLUE When .F. Picture "@!" Pixel Of oFolder1:aDialogs[3]
	
		// Browse do folder 4 - PRODUTOS E SERVIÇOS
		oBrowse1 := TCBrowse():New(001,001,489,100,,aTitB1,{20,50,50,50},oFolder1:aDialogs[4],,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		oBrowse1:SetArray( aProdutos ) 
		oBrowse1:bLine := { ||{ aProdutos[ oBrowse1:nAt, 01 ], aProdutos[ oBrowse1:nAt, 02 ], aProdutos[ oBrowse1:nAt, 03 ], aProdutos[ oBrowse1:nAt, 04 ],;
								aProdutos[ oBrowse1:nAt, 05 ], aProdutos[ oBrowse1:nAt, 06 ], aProdutos[ oBrowse1:nAt, 07 ], aProdutos[ oBrowse1:nAt, 08 ],;
								aProdutos[ oBrowse1:nAt, 09 ], aProdutos[ oBrowse1:nAt, 10 ], aProdutos[ oBrowse1:nAt, 11 ], aProdutos[ oBrowse1:nAt, 12 ],;
								aProdutos[ oBrowse1:nAt, 13 ], aProdutos[ oBrowse1:nAt, 14 ], aProdutos[ oBrowse1:nAt, 15 ], aProdutos[ oBrowse1:nAt, 16 ],;
								aProdutos[ oBrowse1:nAt, 17 ] } }

		aAdd( aHead, { "Item N.F."   , "XX_ITNF"   , "999"                       , 3                      , 0                     , "U_HasItNfImp()",, "C" } )
		aAdd( aHead, { "Numero PC"   , "XX_NUM"    , PesqPict("SC7","C7_NUM")    , TamSX3("C7_NUM")[1]    , 0                     , "vazio().or. (existcpo('SC7').And.A103PC())",, "C" } )
		aAdd( aHead, { "Item"        , "XX_ITEM"   , PesqPict("SC7","C7_ITEM")   , TamSX3("C7_ITEM")[1]   , 0                     , "A103Item()"    ,, "C" } )
		aAdd( aHead, { "Produto"     , "XX_PRODUTO", PesqPict("SC7","C7_PRODUTO"), TamSX3("C7_PRODUTO")[1], 0                     , ""              ,, "C" } )
		aAdd( aHead, { "Quantidade"  , "D1_QUANT"  , PesqPict("SD1","D1_QUANT")  , TamSX3("D1_QUANT")[1]  , TamSX3("D1_QUANT")[2] , "U_QtdPrcVld()" ,, "N" } )
		aAdd( aHead, { "Prc.Unitário", "D1_VUNIT"  , PesqPict("SD1","D1_VUNIT")  , TamSX3("D1_VUNIT")[1]  , TamSX3("D1_VUNIT")[2] , "U_QtdPrcVld()" ,, "N" } )
		aAdd( aHead, { "Vlr. Total"  , "D1_TOTAL"  , PesqPict("SD1","D1_TOTAL")  , TamSX3("D1_TOTAL")[1]  , TamSX3("D1_TOTAL")[2] , "U_QtdPrcVld()" ,, "N" } )
		aAdd( aHead, { "TES"         , "C7_TES"    , PesqPict("SC7","C7_TES")    , TamSX3("C7_TES")[1]    , 0                     , "ExistCpo('SF4') .And. MaAvalTes('E',M->C7_TES)",, "C" } )
		aAdd( aHead, { "CFOP"        , "D1_CF"     , PesqPict("SD1","D1_CF")     , TamSX3("D1_CF")[1]     , 0                     , "NaoVazio().and.AvalCfo('SD1',M->D1_CF).and.MaFisRef('IT_CF','MT100',M->D1_CF)",, "C" } )
		aAdd( aHead, { "% IPI"       , "D1_ALIQIPI", PesqPict("SD1","D1_IPI")    , TamSX3("D1_IPI")[1]    , TamSX3("D1_IPI")[2]   , "Positivo()"    ,, "N" } )
		aAdd( aHead, { "Vlr. IPI"    , "D1_VALIPI" , PesqPict("SD1","D1_VALIPI") , TamSX3("D1_VALIPI")[1] , TamSX3("D1_VALIPI")[2], "Positivo()"    ,, "N" } )
		aAdd( aHead, { "% ICMS"      , "D1_PICM"   , PesqPict("SD1","D1_PICM")   , TamSX3("D1_PICM")[1]   , TamSX3("D1_PICM")[2]  , "Positivo().And.VldAliqIcm(M->D1_PICM)",, "N" } )
		aAdd( aHead, { "Vlr. ICMS"   , "D1_VALICM" , PesqPict("SD1","D1_VALICM") , TamSX3("D1_VALICM")[1] , TamSX3("D1_VALICM")[2], "Positivo()"    ,, "N" } )
		aAdd( aHead, { "Dt. Entrega" , "XX_DATPRF" , PesqPict("SC7","C7_DATPRF") , TamSX3("C7_DATPRF")[1] , 0                     , ""              ,, "D" } )
		aAdd( aHead, { "C Contábil"  , "D1_CONTA"  , PesqPict("SD1","D1_CONTA")  , TamSX3("D1_CONTA")[1]  , 0                     , "( Vazio() .Or. Ctb105Cta() )",, "C" } )
		aAdd( aHead, { "Item Cta"    , "D1_ITEMCTA", PesqPict("SD1","D1_ITEMCTA"), TamSX3("D1_ITEMCTA")[1], 0                     , "( Vazio() .Or. Ctb105Item())",, "C" } )
		aAdd( aHead, { "C. Custo"    , "D1_CC"     , PesqPict("SD1","D1_CC")     , TamSX3("D1_CC")[1]     , 0                     , "( Vazio() .Or. Ctb105CC()  )",, "C" } )
		aAdd( aHead, { "O.P."        , "D1_OP"     , PesqPict("SD1","D1_OP")     , TamSX3("D1_OP")[1]     , 0                     , "!ExistChav('SC2',M->D1_OP)"  ,, "C" } )

		aAdd( aCol, { "", "", "", "", 0, 0, 0, "", "", 0, 0, 0, 0, dDataBase, "", "", "", "", .F. } )

		oGetDados1 := MsNewGetDados():New(C(086),C(001),C(160),C(384),nOpc,cLinOk,cAllOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oFolder1:aDialogs[4],aHead,aCol)
	
		// Folder 5 Totais
		@ C(020),C(010) Say "Base de Cálculo ICMS"       Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(020),C(100) Say "Valor do ICMS"              Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(020),C(190) Say "Base de Cálculo ICMS ST"    Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(020),C(280) Say "Valor ICMS Substituição"    Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(060),C(010) Say "Valor Total dos Produtos"   Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(060),C(100) Say "Valor do Frete"             Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(060),C(190) Say "Valor do Seguro"            Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(060),C(280) Say "Outras Despesas Acessórias" Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(100),C(010) Say "Valor Total do IPI"         Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(100),C(100) Say "Valor Total da NFe"         Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(100),C(190) Say "Valor Total dos Descontos"  Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(100),C(280) Say "Valor Total do II"          Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(140),C(010) Say "Valor do PIS"               Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(140),C(100) Say "Valor do COFINS"            Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
		@ C(140),C(190) Say "Valor Aprox. dos Tributos"  Size C(075),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[5]
	
		@ C(030),C(010) MsGet oGet39 Var cGet39 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(030),C(100) MsGet oGet40 Var cGet40 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(030),C(190) MsGet oGet41 Var cGet41 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(030),C(280) MsGet oGet42 Var cGet42 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(070),C(010) MsGet oGet43 Var cGet43 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(070),C(100) MsGet oGet44 Var cGet44 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(070),C(190) MsGet oGet45 Var cGet45 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(070),C(280) MsGet oGet46 Var cGet46 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(110),C(010) MsGet oGet47 Var cGet47 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(110),C(100) MsGet oGet48 Var cGet48 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(110),C(190) MsGet oGet49 Var cGet49 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(110),C(280) MsGet oGet50 Var cGet50 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(150),C(010) MsGet oGet51 Var cGet51 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(150),C(100) MsGet oGet52 Var cGet52 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
		@ C(150),C(190) MsGet oGet63 Var cGet63 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999,999,999.99" Pixel Of oFolder1:aDialogs[5]
	
		// Folder 6 Transporte
		@ C(010),C(007) Say "Modalidade do Frete" Size C(053),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(043),C(010) Say "CNPJ"                Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(043),C(092) Say "Razão Social"        Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(043),C(255) Say "Município"           Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(043),C(342) Say "UF"                  Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(070),C(010) Say "Endereço Completo"   Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(144),C(010) Say "Quantidade"          Size C(030),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(144),C(105) Say "Espécie"             Size C(021),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(144),C(200) Say "Peso Líquido"        Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
		@ C(144),C(295) Say "Peso Bruto"          Size C(050),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[6]
	
		@ C(008),C(063) MsGet oGet29 Var cGet29 Size C(112),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(053),C(010) MsGet oGet30 Var cGet30 Size C(066),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(053),C(092) MsGet oGet31 Var cGet31 Size C(150),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(053),C(255) MsGet oGet32 Var cGet32 Size C(077),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(053),C(342) MsGet oGet33 Var cGet33 Size C(028),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(080),C(010) MsGet oGet34 Var cGet34 Size C(360),C(035) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(154),C(010) MsGet oGet35 Var cGet35 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999999999" Pixel Of oFolder1:aDialogs[6]
		@ C(154),C(105) MsGet oGet36 Var cGet36 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@!"           Pixel Of oFolder1:aDialogs[6]
		@ C(154),C(200) MsGet oGet37 Var cGet37 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999999999" Pixel Of oFolder1:aDialogs[6]
		@ C(154),C(295) MsGet oGet38 Var cGet38 Size C(075),C(009) COLOR CLR_BLUE When .F. Picture "@E 999999999" Pixel Of oFolder1:aDialogs[6]
	
		// Browse do folder 7 Duplicatas
		@ C(004),C(005) Say "Duplicatas lidas no XML de entrada" Size C(200),C(008) COLOR CLR_BLUE Pixel Of oFolder1:aDialogs[7]
		@ C(009),C(100) Say "Natureza" Size C(200),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[7]
		@ C(005),C(125) MsGet oGetNat Var cGetNat Size C(040),C(009) COLOR CLR_BLUE F3 'SED' Valid ( ExistCpo('SED', cGetNat ) ) When !Empty( cGetCnd ) Picture "@!" Pixel Of oFolder1:aDialogs[7]
		oBrowse2 := TCBrowse():New(025,001,240,195,,aTitB2,{20,50,50,50},oFolder1:aDialogs[7],,,,{||},{||},{||},,,,,,.F.,,.T.,,.F.,,,)
		oBrowse2:SetArray( aParcelas ) 
		oBrowse2:bLine := { || { aParcelas[ oBrowse2:nAt, 01 ], aParcelas[ oBrowse2:nAt, 02 ], aParcelas[ oBrowse2:nAt, 03 ], "" } }

		@ C(003),C(200) Say "Parcelas conforme condição de pagamento" Size C(200),C(008) COLOR CLR_BLUE Pixel Of oFolder1:aDialogs[7]
		@ C(015),C(200) Say "Condição" Size C(200),C(008) COLOR CLR_BLACK Pixel Of oFolder1:aDialogs[7]
		@ C(011),C(220) MsGet oGetCnd Var cGetCnd Size C(020),C(009) COLOR CLR_BLUE F3 'SE4' Valid ( ValGetCnd() ) When _nTotDup > 0 Picture "@!" Pixel Of oFolder1:aDialogs[7]
		oTotParc := TSay():New(05,400, {|| "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) },oFolder1:aDialogs[7],,oFontC,,,,.T.,CLR_GREEN,CLR_WHITE,100,20)
		oDesCond := TSay():New(19,320, {|| "Informe a condição para ver a descrição" },oFolder1:aDialogs[7],,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,100,20)

		aAdd( aHead2, { "Prefixo   "      , "ZZ_PREFIX", PesqPict("SE2","E2_PREFIXO"), TamSX3("E2_PREFIXO")[1], 0                    , ""              ,, "C" } )
		aAdd( aHead2, { "Número    "      , "ZZ_NUMERO", PesqPict("SE2","E2_NUM")    , TamSX3("E2_NUM")[1]    , 0                    , ""              ,, "C" } )
		aAdd( aHead2, { "Parcela   "      , "ZZ_PARCEL", PesqPict("SE2","E2_PARCELA"), TamSX3("E2_PARCELA")[1], 0                    , ""              ,, "C" } )
		aAdd( aHead2, { "Vencimento"      , "ZZ_VENCTO", PesqPict("SE2","E2_VENCTO") , TamSX3("E2_VENCTO")[1] , 0                    , "U_AtuArrParc()",, "D" } )
		aAdd( aHead2, { "Valor da Parcela", "ZZ_VALORE", PesqPict("SE2","E2_VALOR")  , TamSX3("E2_VALOR")[1]  , TamSX3("E2_VALOR")[2], "U_AtuArrParc()",, "N" } )
		aAdd( aCol2, { "", "", "", CtoD(""), 0, .F. } )
		oGetDados2 := MsNewGetDados():New(C(025),C(190),C(172),C(380),nOpc,cLinOk2,cAllOk,cIniCpos2,aAlter2,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk2,oFolder1:aDialogs[7],aHead2,aCol2)
		oGetDados2:lActive := _nTotDup > 0

		// Folder 8 Inform. Adicionais
		@ C(018),C(010) Get oMemo1 Var cMemo1 MEMO Size C(368),C(040) READONLY NOBORDER Pixel Of oFolder1:aDialogs[8]
		@ C(084),C(010) Get oMemo2 Var cMemo2 MEMO Size C(368),C(040) READONLY NOBORDER Pixel Of oFolder1:aDialogs[8]
		oBoxTela := TCheckBox():New(170,010,'Exibir a tela de inclusão padrão do sistema', {|o| Iif( PCount () > 0, lBoxTela := o, lBoxTela ) },oFolder1:aDialogs[8],250,210,,,,,,,,.T.,,,{|| !lTelaObr })

	Activate MsDialog oDlgNfe Centered  On Init EnchoiceBar( oDlgNfe, bImporta, bCancela,, aButtons )

	//SetKey( VK_F5, Nil )
	//SetKey( VK_F6, Nil )

Return

// Função que vizualiza o pedido de compras na caixa de seleção de pedidos
Static Function VerPC()

	Local aArea := GetArea()

	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek( xFilial("SC7") + TRB->PC_NUM )
		Mata120( 1, Nil,, 2, .T. )
	Else
		MsgAlert("Não foi possível encontrar o pedido solicitado para visualização!")
	EndIf

	RestArea( aArea )

Return

// Função que mostra uma janela com todos os pedidos de compra com saldo para o fornecedor e permite selecionar para uso
Static Function aXmlPedi()

	Local cQuery    := ""
	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := { || _nOpca:=1, _lRetorno := .T., oDlgF5:End() }
	Local bCancel   := { || _nOpca:=0, oDlgF5:End() }
	Local aButtons := {}
	Local _cArqEmp  := ""  //Arquivo temporário
	Local _aStruTrb := {}  //Estrutura do temporario
	Local _aBrowse  := {}  //Array do Browse para seleção dos pedidos
	Local lInverte  := .F. //Variaveis para o MsSelect
	Local cMarca    := ""  //Variaveis para o MsSelect

	aAdd( aButtons, { "HISTORIC", { || VerPC() }, "Visualizar Pedido", "Visualizar Pedido" , { || .T.} } )

	Private oBrwF5         //Objeto do MsSelect
	Private oDlgF5
	 
	If oFolder1:nOption != 4
		oFolder1:SetOption( 4 )  // Seleciono a pasta de detalhamento de produtos
	//	Return
	EndIf

	aAdd( _aStruTrb, { "PC_OK"     , "C", 02 } ) 
	aAdd( _aStruTrb, { "PC_NUM"    , "C", TamSX3("C7_NUM" )[1] } ) 
	aAdd( _aStruTrb, { "PC_EMISSAO", "D", 08 } ) 
	aAdd( _aStruTrb, { "PC_COND"   , "C", 03 } ) 
	aAdd( _aStruTrb, { "PC_CONTATO", "C", 20 } ) 
	aAdd( _aStruTrb, { "PC_TOTAL"  , "C", 03 } ) 

	aAdd( _aBrowse, { "PC_OK"     , "", ""        } ) 
	aAdd( _aBrowse, { "PC_NUM"    , "", "Número"  } ) 
	aAdd( _aBrowse, { "PC_EMISSAO", "", "Emissão" } ) 
	aAdd( _aBrowse, { "PC_COND"   , "", "Condição"} ) 
	aAdd( _aBrowse, { "PC_CONTATO", "", "Contato" } ) 
	aAdd( _aBrowse, { "PC_TOTAL"  , "", "Itens"   } ) 

	If Select("TRB") > 0
		TRB->(DbCloseArea())
	Endif
	 
	_cArqEmp := CriaTrab(_aStruTrb)
	dbUseArea(.T.,__LocalDriver,_cArqEmp,"TRB")
	 
    cQuery := "SELECT C7_NUM, C7_EMISSAO, C7_COND, C7_CONTATO, COUNT(*) TOTAL FROM "+ RetSqlName("SC7")
    cQuery += " WHERE "
    cQuery += " C7_FORNECE = '"+ aRetFor[ 1 ][ 1 ] +"' AND C7_LOJA = '"+ aRetFor[ 1 ][ 2 ] +"' AND "
	cQuery += " ( C7_QUANT - C7_QUJE - C7_QTDACLA ) > 0 AND "
	cQuery += " C7_RESIDUO = ' ' AND "
	cQuery += " C7_TPOP <> 'P' AND "
	cQuery += " C7_FILIAL = '"+ xFilial("SC7") +"' AND "
	cQuery += " D_E_L_E_T_ = ' ' "
	cQuery += "GROUP BY C7_NUM, C7_EMISSAO, C7_COND, C7_CONTATO "
	cQuery += "ORDER BY C7_NUM "

	TCQuery cQuery new Alias ( cAlias:=GetNextAlias() )
	 
	If (cAlias)->( Eof() )
		Aviso( "Atenção", "Não há pedidos com saldo para este fornecedor!", { "Ok" } )
	Else	

		While (cAlias)->( !Eof() )
		 
			RecLock("TRB",.T.)
			 
				TRB->PC_OK      := " "
				TRB->PC_NUM     := (cAlias)->C7_NUM
				TRB->PC_EMISSAO := StoD( (cAlias)->C7_EMISSAO )
				TRB->PC_COND    := (cAlias)->C7_COND
				TRB->PC_CONTATO := (cAlias)->C7_CONTATO
				TRB->PC_TOTAL   := StrZero( (cAlias)->TOTAL, 3 )
	
			MsUnlock()
			 
			(cAlias)->( DbSkip() )
		 
		Enddo
		 
		cMarca := GetMark(.F.,"TRB","PC_OK") // Define a marca para o campo
		 
		Define MsDialog oDlgF5 Title "Pedido de Compra" From C(001),C(001) To C(300),C(600) Pixel	 
			
			@ 015,005 SAY OemToAnsi("Selecione o pedido que deseja utilizar")
			oBrwF5 := MsSelect():New( "TRB","PC_OK","",_aBrowse,@lInverte,@cMarca,{020,001,190,370} )
			oBrwF5:bMark := { || Nil }
			Eval( oBrwF5:oBrowse:bGoTop )
			oBrwF5:oBrowse:Refresh()
		 
		Activate MsDialog oDlgF5 On Init ( EnchoiceBar( oDlgF5, bOk, bCancel,, aButtons ) ) Centered Valid _lRetorno
		 
		TRB->( DbGotop() )
	
	EndIf	 

	(cAlias)->(DbCloseArea())
		
	If _nOpca == 1
	 
		dbSelectArea("TRB")
		dbGoTop()
		Do While TRB->( !Eof() )
		 
			If !Empty( TRB->PC_OK )//se usuario marcou o registro
			 
				aArea1 := GetArea()
				
				dbSelectArea("SC7")
				dbSetOrder(1)
				If dbSeek( xFilial("SC7") + TRB->PC_NUM )
					
					While !SC7->( Eof() ) .And. SC7->C7_FILIAL + SC7->C7_NUM == xFilial("SC7") + TRB->PC_NUM
						
							aItpc := ItNoPC()
							
							If aItpc[ 1 ] .And. ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ) > 0 .And. SC7->C7_RESIDUO = ' ' .And. !lUsar( oGetDados1:aCols, SC7->C7_NUM + SC7->C7_ITEM, 2, 3 )
							
								// Armazena as condições de pagamento
								If aScan( aConds, { |o| o == SC7->C7_COND } ) == 0
									aAdd( aConds, SC7->C7_COND )
								EndIf
							
								If !Empty( oGetDados1:aCols[ 1, 1 ] )
								
									aAdd( oGetDados1:aCols,;
										{	aItpc[ 2 ],;
											SC7->C7_NUM,;
											SC7->C7_ITEM,;
											SC7->C7_PRODUTO,;
											( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ),;
											SC7->C7_PRECO,;
											Round( SC7->C7_PRECO * ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ), TamSX3("C7_TOTAL")[2] ),;
											SC7->C7_TES,;
											Iif( !Empty( SC7->C7_TES ), Posicione("SF4", 1, xFilial("SF4") + SC7->C7_TES, "F4_CF"), Space(4) ),;
											SC7->C7_IPI,;
											SC7->C7_VALIPI,;
											SC7->C7_PICM,;
											SC7->C7_VALICM,;
											SC7->C7_DATPRF,;
											SC7->C7_CONTA,;
											SC7->C7_ITEMCTA,;
											SC7->C7_CC,;
											SC7->C7_OP,;
											.F.; 
										} )
								Else
									oGetDados1:aCols[ 1, 01 ] := StrZero( oBrowse1:nAt, 3 )
									oGetDados1:aCols[ 1, 02 ] := SC7->C7_NUM
									oGetDados1:aCols[ 1, 03 ] := SC7->C7_ITEM
									oGetDados1:aCols[ 1, 04 ] := SC7->C7_PRODUTO
									oGetDados1:aCols[ 1, 05 ] := ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA )
									oGetDados1:aCols[ 1, 06 ] := SC7->C7_PRECO
									oGetDados1:aCols[ 1, 07 ] := Round( SC7->C7_PRECO * ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ), TamSX3("C7_TOTAL")[2] )
									oGetDados1:aCols[ 1, 08 ] := SC7->C7_TES
									oGetDados1:aCols[ 1, 09 ] := Iif( !Empty( SC7->C7_TES ), Posicione("SF4", 1, xFilial("SF4") + SC7->C7_TES, "F4_CF"), Space(4) )
									oGetDados1:aCols[ 1, 10 ] := SC7->C7_IPI
									oGetDados1:aCols[ 1, 11 ] := SC7->C7_VALIPI
									oGetDados1:aCols[ 1, 12 ] := SC7->C7_PICM
									oGetDados1:aCols[ 1, 13 ] := SC7->C7_VALICM
									oGetDados1:aCols[ 1, 14 ] := SC7->C7_DATPRF
									oGetDados1:aCols[ 1, 15 ] := SC7->C7_CONTA
									oGetDados1:aCols[ 1, 16 ] := SC7->C7_ITEMCTA
									oGetDados1:aCols[ 1, 17 ] := SC7->C7_CC
									oGetDados1:aCols[ 1, 18 ] := SC7->C7_OP									
									oGetDados1:aCols[ 1, 19 ] := .F.
								EndIf

								oGetDados1:nMax := Len( oGetDados1:aCols )
								oGetDados1:Refresh() // Atualiza a tela dos dados

							EndIf
						
						SC7->( dbSkip() )
					End
					
				EndIf
				
				If Len( aConds ) > 1
					aSort( aConds )
				EndIf

				RestArea( aArea1 )
			 
			EndIf
		 
			TRB->( DbSkip() )
	 
		EndDo
	 
	Endif
	 
	If Select("TRB") > 0
		DbSelectArea("TRB")
		DbCloseArea()
		fErase( _cArqEmp + OrdBagExt() )
	Endif

Return

// Função que mostra os pedidos de compra com saldo para o produto e fornecedor  e permite selecionar o mesmo para uso
Static Function aXmlIped()

	Local cProd     := aProdutos[ oBrowse1:nAt, 02 ] // Código do Produto
	Local cQuery    := ""
	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := { || _nOpca := 1, _lRetorno := .T., oDlgF6:End() }
	Local bCancel   := { || _nOpca := 0, oDlgF6:End() }
	Local aButtons  := {}
	Local _cArqEmp  := ""  //Arquivo temporário
	Local _aStruTrb := {}  //Estrutura do temporario
	Local _aBrowse  := {}  //Array do Browse para seleção dos pedidos
	Local lInverte  := .F. //Variaveis para o MsSelect
	Local cMarca    := ""  //Variaveis para o MsSelect

	Private oBrwF6          //Objeto do MsSelect
	Private oDlgF6
	 
	aAdd( aButtons, { "HISTORIC", { || VerPC() }, "Visualizar Pedido", "Visualizar Pedido" , { || .T.} } )

	If oFolder1:nOption != 4
		oFolder1:SetOption( 4 )  // Seleciono a pasta de detalhamento de produtos
	//	Return
	EndIf

	aAdd( _aStruTrb, { "PC_OK"     , "C", 02                     , 0 } ) 
	aAdd( _aStruTrb, { "PC_NUM"    , "C", TamSX3("C7_NUM")[1]    , 0 } ) 
	aAdd( _aStruTrb, { "PC_ITEM"   , "C", TamSX3("C7_ITEM")[1]   , 0 } ) 
	aAdd( _aStruTrb, { "PC_PRODUTO", "C", TamSX3("C7_PRODUTO")[1], 0 } ) 
	aAdd( _aStruTrb, { "PC_PRECO"  , "N", TamSX3("C7_PRECO")[1]  , TamSX3("C7_PRECO")[2] } ) 
	aAdd( _aStruTrb, { "PC_SALDO"  , "N", TamSX3("C7_QUANT")[1]  , TamSX3("C7_QUANT")[2] } ) 
	aAdd( _aStruTrb, { "PC_DATPRF" , "D", 08                     , 0 } ) 

	aAdd( _aBrowse, { "PC_OK"     , "", ""              } ) 
	aAdd( _aBrowse, { "PC_NUM"    , "", "Número"        } ) 
	aAdd( _aBrowse, { "PC_ITEM"   , "", "Item"          } ) 
	aAdd( _aBrowse, { "PC_PRODUTO", "", "Produto"       } ) 
	aAdd( _aBrowse, { "PC_PRECO"  , "", "Preço Unit."   } ) 
	aAdd( _aBrowse, { "PC_SALDO"  , "", "Saldo do Item" } ) 
	aAdd( _aBrowse, { "PC_DATPRF" , "", "Prev.Entrega"  } ) 

	If Select("TRB") > 0
		TRB->(DbCloseArea())
	Endif
	 
	_cArqEmp := CriaTrab(_aStruTrb,.T.)
	dbUseArea(.T.,__LocalDriver,_cArqEmp,"TRB")
	 
	//Aqui você monta sua query que serve para gravar os dados no arquivo temporario...
	cQuery := "SELECT C7_NUM, C7_ITEM, C7_PRODUTO, C7_PRECO, ( C7_QUANT - C7_QUJE - C7_QTDACLA ) SALDO, C7_DATPRF FROM "+ RetSqlName("SC7")
	cQuery += " WHERE "
	cQuery += " C7_FORNECE = '"+ aRetFor[ 1 ][ 1 ] +"' AND C7_LOJA = '"+ aRetFor[ 1 ][ 2 ] +"' AND "
	cQuery += " ( C7_QUANT - C7_QUJE - C7_QTDACLA ) > 0 AND "
	cQuery += " C7_RESIDUO = ' ' AND "
	cQuery += " C7_TPOP <> 'P' AND "
	cQuery += " C7_PRODUTO = '"+ cProd +"' AND " 
	cQuery += " C7_FILIAL = '"+ xFilial("SC7") +"' AND "
	cQuery += " D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY C7_NUM "
	
	TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
	 
	If (cAlias)->( Eof() )
		MsgAlert("Nenhum pedido encontrado para este produto!")
	Else

		While (cAlias)->( !Eof() )
		 
			RecLock("TRB",.T.)

				TRB->PC_OK      := " "
				TRB->PC_NUM     := (cAlias)->C7_NUM
				TRB->PC_ITEM    := (cAlias)->C7_ITEM
				TRB->PC_PRODUTO := (cAlias)->C7_PRODUTO
				TRB->PC_PRECO   := (cAlias)->C7_PRECO
				TRB->PC_SALDO   := (cAlias)->SALDO
				TRB->PC_DATPRF  := StoD( (cAlias)->C7_DATPRF )

			MsUnlock()

			(cAlias)->( DbSkip() )

		Enddo

		cMarca := GetMark(.F.,"TRB","PC_OK") // Define a marca para o campo

		Define MsDialog oDlgF6 Title "Item do Pedido de Compra" From C(001),C(001) To C(300),C(600) Pixel	 

			@ 015,005 SAY OemToAnsi("Selecione o pedido que deseja utilizar")
			oBrwF6 := MsSelect():New( "TRB","PC_OK","",_aBrowse,@lInverte,@cMarca,{020,001,190,370} )
			oBrwF6:bMark := { || Nil }
			Eval( oBrwF6:oBrowse:bGoTop )
			oBrwF6:oBrowse:Refresh()
		 
		Activate MsDialog oDlgF6 On Init ( EnchoiceBar( oDlgF6, bOk, bCancel,, aButtons ) ) Centered Valid _lRetorno
	 
		TRB->( DbGotop() )
	 
	EndIf
	
	(cAlias)->(DbCloseArea())
	
	If _nOpca == 1
	 
		dbSelectArea("TRB")
		dbGoTop()
		Do While TRB->( !Eof() )
		 
			If !Empty( TRB->PC_OK )//se usuario marcou o registro
			 
				aArea1 := GetArea()
				
				dbSelectArea("SC7")
				dbSetOrder(1)
				If dbSeek( xFilial("SC7") + TRB->PC_NUM + TRB->PC_ITEM )
					
					If ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ) > 0 .And. SC7->C7_RESIDUO = ' ' .And. !lUsar( oGetDados1:aCols, SC7->C7_NUM + SC7->C7_ITEM, 2, 3 )
					
						// Armazena as condições de pagamento
						If aScan( aConds, { |o| o == SC7->C7_COND } ) == 0
							aAdd( aConds, SC7->C7_COND )
						EndIf
							
						If !Empty( oGetDados1:aCols[ 1, 1 ] )
						
							aAdd( oGetDados1:aCols,;
								{	StrZero( oBrowse1:nAt, 3 ),;
									SC7->C7_NUM,;
									SC7->C7_ITEM,;
									SC7->C7_PRODUTO,;
									( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ),;
									SC7->C7_PRECO,;
									Round( SC7->C7_PRECO * ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ), TamSX3("C7_TOTAL")[2] ),;
									SC7->C7_TES,;
									Iif( !Empty( SC7->C7_TES ), Posicione("SF4", 1, xFilial("SF4") + SC7->C7_TES, "F4_CF"), Space(4) ),;
									SC7->C7_IPI,;
									SC7->C7_VALIPI,;
									SC7->C7_PICM,;
									SC7->C7_VALICM,;
									SC7->C7_DATPRF,;
									SC7->C7_CONTA,;
									SC7->C7_ITEMCTA,;
									SC7->C7_CC,;
									SC7->C7_OP,;
									.F.; 
								} )
						Else
							oGetDados1:aCols[ 1, 01 ] := StrZero( oBrowse1:nAt, 3 )
							oGetDados1:aCols[ 1, 02 ] := SC7->C7_NUM
							oGetDados1:aCols[ 1, 03 ] := SC7->C7_ITEM
							oGetDados1:aCols[ 1, 04 ] := SC7->C7_PRODUTO
							oGetDados1:aCols[ 1, 05 ] := ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA )
							oGetDados1:aCols[ 1, 06 ] := SC7->C7_PRECO
							oGetDados1:aCols[ 1, 07 ] := Round( SC7->C7_PRECO * ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ), TamSX3("C7_TOTAL")[2] )
							oGetDados1:aCols[ 1, 08 ] := SC7->C7_TES
							oGetDados1:aCols[ 1, 09 ] := Iif( !Empty( SC7->C7_TES ), Posicione("SF4", 1, xFilial("SF4") + SC7->C7_TES, "F4_CF"), Space(4) )
							oGetDados1:aCols[ 1, 10 ] := SC7->C7_IPI
							oGetDados1:aCols[ 1, 11 ] := SC7->C7_VALIPI
							oGetDados1:aCols[ 1, 12 ] := SC7->C7_PICM
							oGetDados1:aCols[ 1, 13 ] := SC7->C7_VALICM
							oGetDados1:aCols[ 1, 14 ] := SC7->C7_DATPRF
							oGetDados1:aCols[ 1, 15 ] := SC7->C7_CONTA
							oGetDados1:aCols[ 1, 16 ] := SC7->C7_ITEMCTA
							oGetDados1:aCols[ 1, 17 ] := SC7->C7_CC
							oGetDados1:aCols[ 1, 18 ] := SC7->C7_OP									
							oGetDados1:aCols[ 1, 19 ] := .F.
						EndIf

						oGetDados1:nMax := Len( oGetDados1:aCols )
						oGetDados1:Refresh() // Atualiza a tela dos dados

					EndIf
						
				EndIf
				
				If Len( aConds ) > 1
					aSort( aConds )
				EndIf

				RestArea( aArea1 )
			 
			EndIf
		 
			TRB->( DbSkip() )
	 
		EndDo
	 
	Endif
	 
	If Select("TRB") > 0
		DbSelectArea("TRB")
		DbCloseArea()
		fErase( _cArqEmp + OrdBagExt() )
	Endif
	
Return

// Verifica se existe produto com o partnumber igual ao código do produto do fornecedor
Static Function PartNumb( cProdFor )
	
	Local cRet    := Space( TamSX3("B1_COD")[ 1 ] )
	Local cQuery  := ""
	
	cQuery := "SELECT B1_COD FROM " + RetSqlName("SB1")
	cQuery += " WHERE B1_PARTNUM = '"+ cProdFor +"'"
	cQuery += " AND D_E_L_E_T_   = ' '"
	aAreaTmp := GetArea()
	dbSelectArea("SB1")
	If FieldPos("B1_MSBLQL") > 0	
		cQuery += " AND B1_MSBLQL   <> '1'"
	EndIf
	RestArea( aAreaTmp )
	TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
	
	If !(cAlias)->( Eof() )
		cRet    := (cAlias)->B1_COD
		cNomPro := Posicione("SB1", 1, xFilial("SB1") + cRet, "B1_DESC")
		oGet4:Refresh()
	EndIf
	
	(cAlias)->( DbCloseArea() )
	
Return cRet

// Função para inclusão do produto no cadastro SA5 - Produto x Fornecedor
Static Function IncSA5( cProdFor, cDescFor, nItem )

	Local cCodFor   := cProdFor
	Local cNomFor   := cDescFor
	Local cCodPro   := Space( TamSX3("B1_COD")[ 1 ] )
	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := { || _nOpca := 1, _lRetorno := cPrdOk( cCodPro, cCodFor, lBoxSA5 ), oDlgSA5:End() }
	Local bCancel   := { || cCodPro := "", oDlgSA5:End() }
	Local oGet1
	Local oGet2
	Local oGet3
	Local lBoxSA5 := .F.
	Local oBoxSA5

	Private oGet4
	Private cNomPro := Space( TamSX3("B1_DESC")[ 1 ] )
	
	Private oDlgSA5
	
	Define MsDialog oDlgSA5 Title "Cadastro Produto X Fornecedor" From C(178),C(181) To C(435),C(695) Pixel
	
		@ C(011),C(002) TO C(064),C(250) LABEL "[ Produto do Fornecedor ]" Pixel Of oDlgSA5
		@ C(070),C(002) TO C(122),C(250) LABEL "[     Nosso Produto     ]" COLOR CLR_BLUE Pixel Of oDlgSA5
		
		@ C(021),C(006) Say "Codigo do Produto" Size C(060),C(008) COLOR CLR_BLACK Pixel Of oDlgSA5
		@ C(029),C(006) MsGet oGet1 Var cCodFor When .F. Size C(100),C(009) COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5
		@ C(042),C(006) Say "Descrição do Produto" Size C(070),C(008) COLOR CLR_BLACK Pixel Of oDlgSA5
		@ C(050),C(006) MsGet oGet2 Var cNomFor When .F. Size C(240),C(009) COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5
		
		@ C(079),C(006) Say "Código do Produto" Size C(060),C(008) COLOR CLR_BLUE Pixel Of oDlgSA5
		@ C(087),C(006) MsGet oGet3 Var cCodPro Size C(100),C(009) COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5 F3("SB1") Valid( cPrdOk( cCodPro, cCodFor, .T. ) )
		@ C(100),C(006) Say "Descrição Produto" Size C(060),C(008) COLOR CLR_BLUE Pixel Of oDlgSA5
		@ C(108),C(006) MsGet oGet4 Var cNomPro When .F. Size C(240),C(009) COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5 
		oBoxSA5 := TCheckBox():New(116,150,'Usar o produto sem cadastrar no SA5',{ |o| Iif( PCount () > 0, lBoxSA5 := o, lBoxSA5 ) },oDlgSA5,120,210,,,,,,,,.T.,,,)
		
//	Activate MsDialog oDlgSA5 On Init ( EnchoiceBar( oDlgSA5, bOk, bCancel,, ), cCodPro := Iif( FieldPos("B1_PARTNUM") > 0, PartNumb( cProdFor ), cCodPro ), oGet3:Refresh() ) Centered Valid _lRetorno 
	Activate MsDialog oDlgSA5 On Init ( EnchoiceBar( oDlgSA5, bOk, bCancel,, ) ) Centered Valid _lRetorno 

	If _nOpca == 1
		If !lBoxSA5
			dbSelectArea("SA5")
			RecLock( "SA5", .T. )
				A5_FILIAL  := xFilial("SA5")
				A5_FORNECE := aRetFor[ 1 ][ 1 ]
				A5_LOJA    := aRetFor[ 1 ][ 2 ]
				A5_NOMEFOR := Posicione("SA2", 1, xFilial("SA2") + aRetFor[ 1 ][ 1 ] + aRetFor[ 1 ][ 2 ], "A2_NREDUZ")
				A5_PRODUTO := cCodPro
				A5_NOMPROD := cNomPro
				A5_CODPRF  := cCodFor
			MsUnLock()
			aAdd( aDetGen, { .F., "" } )
		Else
			aAdd( aDetGen, { .T., cCodPro } )
		EndIf
	EndIf
	
Return( cCodPro )

// Valida o produto selecionado no cadastro do Produto x Fornecedor
Static Function cPrdOk( cCodPro, cProFor, lBoxSA5 )

	Local _lRet := .T.

	If ExistCpo( "SB1", cCodPro )
		If !lBoxSA5
			dbSelectArea("SA5")
			dbSetOrder(1)
			If !( SA5->( dbSeek( xFilial("SA5") + aRetFor[ 1 ][ 1 ] + aRetFor[ 1 ][ 2 ] + cCodPro ) ) )
				cNomPro := Posicione("SB1", 1, xFilial("SB1") + cCodPro, "B1_DESC")
				oGet4:Refresh()
			Else
				If Empty( SA5->A5_CODPRF )
					RecLock("SA5",.F.)
						SA5->A5_CODPRF := cProFor
					MsUnLock()
				EndIf
				Aviso( "Atenção", "Este produto já foi utilizado para este fornecedor com o código "+ AllTrim( SA5->A5_CODPRF ) +".", { "Ok" } )
				_lRet := .F.
			EndIf
		Else
			cNomPro := Posicione("SB1", 1, xFilial("SB1") + cCodPro, "B1_DESC")
			oGet4:Refresh()
		EndIf
	Else
		_lRet := .F.
	EndIf

Return _lRet

// Verificar se existe o fornecedor cadastrado, através do CNPJ.
// Caso tenha mesmo CNPJ mais de uma vez no cadastro, selecionar qual fornecedor.
Static Function SelCodFor( cCNPJ, cAlias )
 
	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := {|| _nOpca:=1, _lRetorno:=lOkFor(), oDlgF:End() }
	Local bCancel   := {|| _nOpca:=0, oDlgF:End() }
	Local _cArqEmp  := ""  //Arquivo temporário com os fornecedores
	Local _aStruTrb := {}  //Estrutura do temporario
	Local _aBrowse  := {}  //Array do Browse para seleção dos fornecedores
	Local aRetFor   := {}  //Array de retorno com o fornecedor escolhido

	Private lInverte := .F. //Variaveis para o MsSelect
	Private cMarca   := ""  //Variaveis para o MsSelect
	Private oBrwTrb         //Objeto do MsSelect
	Private oDlgF
	 
	aAdd( _aStruTrb, { "A2_COD" , "C", TamSX3("A2_COD" )[1] } ) 
	aAdd( _aStruTrb, { "A2_LOJA", "C", TamSX3("A2_LOJA")[1] } ) 
	aAdd( _aStruTrb, { "A2_NOME", "C", TamSX3("A2_NOME")[1] } ) 
	aAdd( _aStruTrb, { "A2_OK"  , "C", 02 } ) 

	aAdd( _aBrowse, { "A2_OK"  , "", ""      } ) 
	aAdd( _aBrowse, { "A2_COD" , "", "Código"} ) 
	aAdd( _aBrowse, { "A2_LOJA", "", "Loja  "} ) 
	aAdd( _aBrowse, { "A2_NOME", "", "Nome  "} ) 

	If Select("TRBFOR") > 0
		TRBFOR->(DbCloseArea())
	Endif
	 
	_cArqEmp := CriaTrab(_aStruTrb)
	dbUseArea( .T., __LocalDriver, _cArqEmp, "TRBFOR" )
	 
	While (cAlias)->( !Eof() )
	 
		RecLock("TRBFOR",.T.)
		 
			TRBFOR->A2_OK   := " "
			TRBFOR->A2_COD  := (cAlias)->A2_COD
			TRBFOR->A2_LOJA := (cAlias)->A2_LOJA
			TRBFOR->A2_NOME := (cAlias)->A2_NOME

		MsUnlock()
		 
		(cAlias)->(DbSkip())
	 
	Enddo
	 
	cMarca := GetMark(.F.,"TRBFOR","A2_OK") // Define a marca para o campo
	 
	Define MsDialog oDlgF Title "Fornecedores com o mesmo CNPJ: "+ Transform( cCNPJ, PesqPict("SA2","A2_CGC") ) From C(001),C(001) To C(300),C(600) Pixel	 
		
		@ 015,005 SAY OemToAnsi("Selecione o fornecedor que deseja utilizar")
		oBrwTrb := MsSelect():New("TRBFOR","A2_OK","",_aBrowse,@lInverte,@cMarca,{020,001,190,370})
		oBrwTrb:bMark := { || cMarkFor( cMarca ) }
		Eval(oBrwTrb:oBrowse:bGoTop)
		oBrwTrb:oBrowse:Refresh()
	 
	Activate MsDialog oDlgF On Init ( EnchoiceBar( oDlgF, bOk, bCancel,,) ) Centered Valid _lRetorno
	 
	TRBFOR->( DbGotop() )
	 
	If _nOpca == 1
	 
		dbSelectArea("TRBFOR")
		dbGoTop()
		Do While TRBFOR->( !Eof() )
		 
			If !Empty( TRBFOR->A2_OK )//se usuario marcou o registro
				aAdd( aRetFor, { TRBFOR->A2_COD, TRBFOR->A2_LOJA } )
			EndIf
		 
			TRBFOR->( DbSkip() )
	 
		EndDo
	 
	Else
		aAdd( aRetFor, { "", "" } )
	Endif
	 
	If Select("TRBFOR") > 0
		DbSelectArea("TRBFOR")
		DbCloseArea()
		Ferase(_cArqEmp+OrdBagExt())
	Endif
 
Return( aRetFor )

// Função para validar que exista somente um fornecedor marcado
Static Function lOkFor()

	Local _lOk  := .F.
	Local _nReg := TRBFOR->( Recno() )
	Local _nSel := 0
	
	DbSelectArea("TRBFOR")
	dbGoTop()

	While !TRBFOR->( Eof() )
		If !Empty( TRBFOR->A2_OK )
			_nSel++
		EndIf
		TRBFOR->( dbSkip() )
	End

	If _nSel == 0
		MsgAlert("Nenhum fornecedor selecionado!")
	ElseIf _nSel > 1
		MsgAlert("Selecionar apenas um fornecedor!")
	Else
		_lOk := ( _nSel == 1 )
	EndIf
	
	TRBFOR->( dbGoTo( _nReg ) )
	
	oBrwTrb:oBrowse:Refresh()
	
Return _lOk

// Função para validar que exista somente um fornecedor marcado
Static Function lOkXml()

	Local _lOk  := .T.
	Local _nReg := TRB->( Recno() )
	Local _nSel := 0
	
	DbSelectArea("TRB")
	dbGoTop()

	While !TRB->( Eof() )
		If !Empty( TRB->XML_OK )
			_nSel++
		EndIf
		TRB->( dbSkip() )
	End

	If _nSel == 0
		MsgAlert("Nenhum arquivo selecionado para importação!")
		_lOk  := .F.
	EndIf
	
	TRB->( dbGoTo( _nReg ) )
	
	oBrwXml:oBrowse:Refresh()
	
Return _lOk

// Função para marcar apenas uma linha no MsSelect dos fornecedores
Static Function cMarkFor( cMarca )

	Local nReg := TRBFOR->( Recno() )

	If TRBFOR->A2_OK ==  cMarca

		dbSelectArea('TRBFOR')
		dbGotop()
		
		While !TRBFOR->( Eof() )
		
			If TRBFOR->( Recno() ) != nReg
				RecLock( 'TRBFOR', .F. )
					TRBFOR->A2_OK := Space(2)
				MsUnLock()
			EndIf
			
			TRBFOR->( dbSkip() )
		EndDo
		
		TRBFOR->( dbGoto( nReg ) )

	EndIf

	oBrwTrb:oBrowse:Refresh()

Return

// Função para marcar apenas uma linha no MsSelect dos XML
Static Function cMarkXml( cMarca )

	Local nReg := TRB->( Recno() )

	If TRB->XML_OK ==  cMarca

		If TRB->XML_OK2 == "N"
			RecLock( 'TRB', .F. )
				TRB->XML_OK := Space(2)
			MsUnLock()
		EndIf
			
		TRB->( dbGoto( nReg ) )

	EndIf

	oBrwXml:oBrowse:Refresh()

Return

// Extrai o diretório do path do arquivo
Static Function GetDirect( cCaminho, nRet )

	Local nPos  := 0
	Local cRet  := ""
	Local _cArq := ""
	Local _cDir := AllTrim( cCaminho )
	
	_nPos := RAt( "\", cCaminho ) // RAt - Retorna a última posição de um caracter ou string dentro de outra string especificada
	
	If _nPos < Len( _cDir ) // Se o último caracter for "\" então não foi passado nome do arquivo, cArq retorna branco e cDir retorna o cCaminho
		
		_cArq := SubStr( _cDir, _nPos + 1 )
		_cDir := SubStr( _cDir, 1, _nPos )
	
	EndIf
    
	cRet := Iif( nRet == 1, _cDir, _cArq )

Return( cRet )

// Efetua os ajustes de tela de acordo com a resolução
Static Function C(nTam)                                                         

	Local nHRes	:= oMainWnd:nClientWidth	// Resolucao horizontal do monitor     

	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf ( nHRes == 798 ).Or.( nHRes == 800 )	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
Return Int(nTam)                                                                

// Função que efetua a gravação da pré nota no sistema    
Static Function GravaPN()

	Local aCabec := {} 
	Local aItens := {}

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.
     
	aAdd( aCabec, { "F1_TIPO"   , "N"                 , Nil, Nil } )
	aAdd( aCabec, { "F1_FORMUL" , "N"                 , Nil, Nil } )
	aAdd( aCabec, { "F1_DOC"    , StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] ), Nil, Nil } )
	aAdd( aCabec, { "F1_CHVNFE" , oProtNfe:_CHNFE:TEXT, Nil, Nil } )
	aAdd( aCabec, { "F1_SERIE"  , StrZero( Val( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] ), Nil, Nil } )
	aAdd( aCabec, { "F1_EMISSAO", Stod( StrTran( Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) ) , "-", "" ) ), Nil, Nil } )
	aAdd( aCabec, { "F1_FORNECE", aRetFor[ 1 ][ 1 ]   , Nil, Nil } )
	aAdd( aCabec, { "F1_LOJA"   , aRetFor[ 1 ][ 2 ]   , Nil, Nil } )
	aAdd( aCabec, { "F1_ESPECIE", "NF"                , Nil, Nil } )
                                
	For _nX := 1 To Len( aProdutos )
	
		aLinha := {} 
	     
		aAdd( aLinha, { "D1_COD"  , aProdutos[ _nX, 2 ], Nil, Nil } )
		aAdd( aLinha, { "D1_QUANT", aProdutos[ _nX, 5 ], Nil, Nil } )
		aAdd( aLinha, { "D1_VUNIT", aProdutos[ _nX, 6 ], Nil, Nil } )
		aAdd( aLinha, { "D1_TOTAL", aProdutos[ _nX, 7 ], Nil, Nil } )
	
		aAdd( aItens, aLinha )
	
	Next
	
	If MsgYesNo("Tudo Ok! Gerar a pré nota?")

		MsgRun( "Aguarde gerando Pré-Nota de Entrada...",, { || MSExecAuto( { | x, y, z | MATA140( x, y, z ) }, aCabec, aItens, 3 ) } )                  
	
		If lMsErroAuto
			MostraErro() 
		Else
			// Verifica o que faz com o arquivo XML após a importação
			If cDelXML == "M"
				If !ExistDir( GetDirect( cXMLPath, 1 ) + "importados" )
					MakeDir( GetDirect( cXMLPath, 1 ) + "importados" )
				EndIf
				// Move o arquivo para a pasta "importados"
				fRename( cXMLPath, GetDirect( cXMLPath, 1 ) + "importados\" + GetDirect( cXMLPath, 0 ) )
			ElseIf cDelXML == "S"
				fErase( cXMLPath )
			EndIf
		EndIf
	
	Else
		MsgAlert("Cancelado pelo usuário! Pré nota não gerada neste momento.")
	EndIf

	oDlgNfe:End()

Return

// Verifica se no array passado já existe o pedido de compra mencionado
Static Function lUsar( aPC, cPCIT, nPos1, nPos2 )
	
	Local _lRet := .F.
	Local nX   := 0
	
	If ValType( aPC ) == "A"
		If Len( aPC ) > 0
			For nX := 1 To Len( aPC )
				If aPC[ nX, nPos1 ] + aPC[ nX, nPos2 ] == cPCIT
				     _lRet := .T.
				     Exit
				EndIf
			Next
		EndIf
	EndIf

Return _lRet

// Função executada ao clicar em cada pasta. nTo indica em qual pasta cliquei e nFrom indica em qual pasta estava ao clicar na outra pasta
// Desta maneira eu posso validar a entrada ou a saída de qualquer pasta do objeto folder
Static Function Click_Aba( nTo, nFrom )
	
	Local _lRet := .T.
	
	Do Case	
		Case nFrom == 1
		Case nFrom == 2
		Case nFrom == 3
		Case nFrom == 4
			If !lPcObrig .And. Len( oGetDados1:aCols ) == 0 .Or. ( Len( oGetDados1:aCols ) == 1 .And. Empty( oGetDados1:aCols[ 1, 1 ] ) )
				FillPrdNoPC()
			EndIf
			_lRet := ValSaiAba4()
		
		Case nFrom == 5
		Case nFrom == 6
		Case nFrom == 7
			oGetDados2:Refresh()
			_lRet := ValSaiAba7()
		
		Case nFrom == 8
		OtherWise
	EndCase

	Do Case	
		Case nTo == 1
		Case nTo == 2
		Case nTo == 3
		Case nTo == 4
		Case nTo == 5
		Case nTo == 6
		Case nTo == 7
			If Empty( AllTrim( cGetCnd ) )
				oGetCnd:Refresh()
				oGetCnd:SetFocus()
			EndIf
		
		Case nTo == 8
		OtherWise
	EndCase
	
Return _lRet

// Verifica a cada item do pedido selecionado, se existe produto correspondente na nota
Static Function ItNoPC()
	
	Local _lRet := .F.
	Local _cIte := ""
	
	For nX := 1 To Len( aProdutos )
		If aProdutos[ nX, 2 ] == SC7->C7_PRODUTO
			_lRet := .T.
			_cIte := aProdutos[ nX, 1 ]
			Exit
		EndIf
	Next
	
Return { _lRet, _cIte }

// Função para validaro campo ITEM DA NOTA + PRODUTO ao ser digitado (alterado item) no browse dos pedidos de compras
User Function HasItNfImp()

	Local _lRet := .T.
	
	_lRet := ( aScan( aProdutos, { |e| e[ 1 ] + e[ 2 ] == M->XX_ITNF + oGetDados1:aCols[ oGetDados1:nAt, aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "XX_PRODUTO" } ) ] } ) > 0 )
	
Return _lRet

// Função para validar e atualizar valores no getdados dos pedidos de compras
User Function QtdPrcVld()

	Local _lRet := .T.
	Local _cVar := ReadVar()
	Local _nIt  := oGetDados1:nAt
	Local _nPQt := aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "D1_QUANT" } )
	Local _nPVu := aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "D1_VUNIT" } )
	Local _nPVt := aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "D1_TOTAL" } )
	Local _nVal := 0
	Local _nTot := 0
	Local _nValAnt := 0
	Local _cItNf := oGetDados1:aCols[ _nIt, 1 ]
	Local _nValItNf := 0
	
	If Empty( _cItNf )
		_lRet := .F.
	Else
		_nValItNf := aProdutos[ aScan( aProdutos, { |o| o[ 1 ] == _cItNf } ), 7 ]
		
		If "QUANT" $ _cVar
			_nVal := oGetDados1:aCols[ _nIt, _nPVu ] * M->D1_QUANT
			_nValAnt := oGetDados1:aCols[ _nIt, _nPVt ]
			oGetDados1:aCols[ _nIt, _nPVt ] := _nVal
			aEval( oGetDados1:aCols, { |e| _nTot += If( e[ 1 ] == _cItNf, e[ _nPVt ], 0 ) } )
	
			If _nVal > _nValItNf
				MsgAlert("O valor deste item é maior que o valor total do item "+ _cItNf +" da nota fiscal!")
				_lRet := .F.
				oGetDados1:aCols[ _nIt, _nPVt ] := _nValAnt
			Else
				If _nTot > _nValItNf
					MsgAlert("A soma dos valores dos itens do PC é maior que o valor total do item "+ _cItNf +" da nota fiscal!")
					_lRet := .F.
					oGetDados1:aCols[ _nIt, _nPVt ] := _nValAnt
				EndIf
			EndIf
		ElseIf "PRECO" $ _cVar
			_nVal := oGetDados1:aCols[ _nIt, _nPQt ] * M->D1_VUNIT
			_nValAnt := oGetDados1:aCols[ _nIt, _nPVt ]
			oGetDados1:aCols[ _nIt, _nPVt ] := _nVal
			aEval( oGetDados1:aCols, { |e| _nTot += If( e[ 1 ] == _cItNf, e[ _nPVt ], 0 ) } )
	
			If _nVal > _nValItNf
				MsgAlert("O valor deste item é maior que o valor total do item "+ _cItNf +" da nota fiscal!")
				_lRet := .F.
				oGetDados1:aCols[ _nIt, _nPVt ] := _nValAnt
			Else
				If _nTot > _nValItNf
					MsgAlert("A soma dos valores dos itens do PC é maior que o valor total do item "+ _cItNf +" da nota fiscal!")
					_lRet := .F.
					oGetDados1:aCols[ _nIt, _nPVt ] := _nValAnt
				EndIf
			EndIf
		ElseIf "TOTAL" $ _cVar
			_nVal := oGetDados1:aCols[ _nIt, _nPVu ] * oGetDados1:aCols[ _nIt, _nPQt ]
			aEval( oGetDados1:aCols, { |e| _nTot += If( e[ 1 ] == _cItNf .And. !e[ Len( e ) ], e[ _nPVt ], 0 ) } )
	
			If M->D1_TOTAL > _nVal + 0.01 .Or. M->D1_TOTAL < _nVal - 0.01
				_lRet := .F.
			EndIf
		EndIf
	EndIf
	
Return _lRet

// Função para preencher o array e o browse das parcelas de acordo com a condição de pagamento e atualiza a descição da mesma
// O segundo parâmetro informa se .T. (atualiza o browse) ou .F. (apenas soma as parcelas e atuliza o total)
Static Function FillCond( cCondic, lAtuBrw )
	
	Local cNum    := StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] )
	Local cSer    := oIdent:_SERIE:TEXT
	Local aVencto := Iif( lAtuBrw, Condicao( _nTotDup, cCondic, Val( oTotal:_VIPI:TEXT ), StoD( StrTran( Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) ), "-", "" ) ) ), oGetDados2:aCols )
	Local nTotVal := 0
	
	If Len( aVencto ) > 0
		
		If lAtuBrw
			oGetDados2:aCols := {}
		EndIf
		
		For nX := 1 To Len( aVencto )
			If lAtuBrw
				aAdd( oGetDados2:aCols, { cSer, cNum, AllTrim( StrZero( nX, 3 ) ), aVencto[ nX, 1 ], aVencto[ nX, 2 ], .F. } )
				nTotVal += aVencto[ nX, 2 ]
			Else
				If !aVencto[ nX, Len( aVencto[ nX ] ) ]
					nTotVal += Iif( nX == oGetDados2:nAt, Iif( !( "VALORE" $ ReadVar() ), aVencto[ nX, 5 ], M->ZZ_VALORE ), aVencto[ nX, 5 ] )
				EndIf
			EndIf
		Next

		nTotParc := nTotVal // nTotVal é a variável private que armazena o valor da soma das pacelas a cada atualização do browse
		oGetDados2:Refresh()

		oTotParc:SetText( "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) )
		oTotParc:nClrText := Iif( nTotParc != _nTotDup, CLR_RED, CLR_GREEN )
		oTotParc:CtrlRefresh()
		
		If lAtuBrw
			oDesCond:SetText( Posicione("SE4", 1, xFilial("SE4") + cCondic, "E4_DESCRI") )
			oDesCond:CtrlRefresh()
		EndIf

	EndIf
	
Return


// Função que atualiza o campo da condição de pagamento do pedido de compra, quando houver alguma. Se houver mais de uma condição
// nos pedidos de compras selecionados, fornece uma maneira de escolher uma opção.
Static Function AtuConPag(lForca)

	Local _lRet      := .T.
	Local aCondicoes := aConds  // Variável que possui todas as condições dos pedidos de compras selecionados
	Local nCondicoes := Len( aCondicoes ) // quantidade de condições no array
	Default lForca := .F.
	
	If lForca // Quando quero forçar a execução da função, limpo o conteúdo da variável da condição
		cGetCnd := Space(3)
	EndIf
	
	If Empty( AllTrim( cGetCnd ) )

		If nCondicoes > 1
			cGetCnd := EscCondPC(aCondicoes)
			If Empty( AllTrim( cGetCnd ) )
				// Limpa o browse das parcelas da condição escolhida
				aAdd( oGetDados2:aCols, { "", "", "", CtoD("//"), 0, .F. } )
				oGetDados2:Refresh()
				// Zera o toalizador das parcelas
				oTotParc:SetText( "R$ "+ Transform( 0, "@E 99,999,999.99" ) )
				oTotParc:nClrText := Iif( nTotParc != _nTotDup, CLR_RED, CLR_GREEN )
				oTotParc:CtrlRefresh()
				// Reseta a descrição da condição escolhida
				oDesCond:SetText( "Informe a condição para ver a descrição" )
				oDesCond:CtrlRefresh()
				
				MsgAlert("Informar a condição de pagamento manualmente!")
				oGetCnd:Refresh()
				oGetCnd:SetFocus()
			Else
				oGetCnd:Refresh()
				FillCond( cGetCnd, .T. ) // Atualiza o array das parcelas e o valor total, além da descrição da condição
			Endif
		ElseIf nCondicoes == 1
			cGetCnd := aCondicoes[ 1 ]
			FillCond( cGetCnd, .T. ) // Atualiza o array das parcelas e o valor total, além da descrição da condição
		EndIf

    EndIf
    
Return _lRet

// Funcao que permite selecionar a condição
Static Function EscCondPC(aOptions)

	Local oDlgPgt
	Local aListBox1 := {}
	Local oListBox1
	Local cOptEsc   := Space(3)

	DEFINE MSDIALOG oDlgPgt TITLE "Condições de Pagamento" FROM C(327),C(448) TO C(456),C(869) PIXEL
	
		@ C(003),C(004) Say "Várias condições de pagamento nos pedidos de compras selecionados. Escolha uma das opções ou cancele e escolha qualquer outra condição de pagamento." Size C(203),C(015) COLOR CLR_BLACK PIXEL OF oDlgPgt
		@ C(027),C(162) Button "Cancelar" Size C(037),C(012) Action( oDlgPgt:End() ) PIXEL OF oDlgPgt
		@ C(044),C(162) Button "Selecionar" Size C(037),C(012) Action( cOptEsc := aOptions[ oListBox1:nAt ], oDlgPgt:End() ) PIXEL OF oDlgPgt
	
		For nX := 1 To Len( aOptions )
			Aadd( aListBox1, { aOptions[ nX ], Posicione("SE4", 1, xFilial("SE4") + aOptions[ nX ], "E4_DESCRI") } )
		Next
	
		@ C(021),C(005) ListBox oListBox1 Fields HEADER "Código","Descrição da condição" Size C(147),C(036) Of oDlgPgt Pixel ColSizes 20,80
		oListBox1:SetArray( aListBox1 )
		oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ] } }
	
	ACTIVATE MSDIALOG oDlgPgt CENTERED 

Return( cOptEsc )

// Função para validar o campo oGetCnd (condição de pagamento)
Static Function ValGetCnd()
	
	Local _lRet := .T.
	
	If Empty( AllTrim( cGetCnd ) )
		If Len( aConds ) == 0 // Quando não houverem pedidos OU não houverem condições informadas no pedido (a segunda hipótese é improvável)
			_lRet := ExistCpo('SE4', cGetCnd )
		Else
			_lRet := AtuConPag() // Chama a condição dos pedidos de compras
		EndIf
	Else
		_lRet := ExistCpo('SE4', cGetCnd )

		If _lRet .And. Len( aConds ) > 0 .And. aScan( aConds, { |o| o == cGetCnd } ) == 0
			_lRet := MsgYesNo("Condição não faz parte dos pedidos de compra selecionados."+CHR(13)+"Utilizar a condição "+ cGetCnd +"?")
			If !_lRet
				_lRet := MsgYesNo("Deseja utilizar a condição do pedido de compras?")
				If _lRet
					_lRet := AtuConPag(.T.) // Chama a condição dos pedidos de compras
				Else
					cGetCnd := Space(3)
					oGetCnd:Refresh()
				EndIf
			Else
				FillCond( cGetCnd, .T. ) // Atualiza o array das parcelas e o valor total, além da descrição da condição
			EndIf
		ElseIf _lRet
			FillCond( cGetCnd, .T. ) // Atualiza o array das parcelas e o valor total, além da descrição da condição
		EndIf
	EndIf

Return _lRet

// Função que valida a ABA 7 (Cobrança) ao deixar a aba
Static Function ValSaiAba7(_lValTd)

	Local _lRet := .T.
	Local _nPcl := 0

	Default _lValTd := .F.

	aEval( oGetDados2:aCols, { |o| _nPcl += If( !o[ 6 ], 1, 0 ) } )
	
	If !Empty( AllTrim( cGetCnd ) )
		// Valida a soma do valor das parcelas com a soma das duplicatas do XML
		If _nTotDup > 0 .And. nTotParc != _nTotDup
			_lRet := .F.
			MsgAlert("A soma das parcelas é diferente do total das duplicatas no XML.")
		EndIf
		// Valida a quantidade de parcelas (Não bloqueia, mas avisa)
		If _lRet
			If _nPcl != Len( aParcelas )
				_lRet := MsgYesNo("A quantidade de parcelas difere da quantidade de duplicatas do XML."+ CHR(13) +"A soma das parcelas está correta. Deseja manter?")
			EndIf
		EndIf
	    // Valida os vencimentos e os valores apenas se a quantidade de parcelas for a mesma. (Não bloqueia, mas avisa)
		If _lRet
			If _nPcl == Len( aParcelas )
				For nX := 1 To Len( oGetDados2:aCols )
					If !oGetDados2:aCols[ nX, Len( oGetDados2:aCols[ nX ] ) ] // Apenas valida se linha não estiver deletada
						If oGetDados2:aCols[ nX, 4 ] != CtoD( aParcelas[ nX, 2 ] ) .And. _lRet
							_lRet := MsgYesNo("Vencimentos diferentes na parcela "+ StrZero( nX, 3 ) +". Continua?")
						EndIf
						If oGetDados2:aCols[ nX, 5 ] != aParcelas[ nX, 3 ] .And. _lRet
							_lRet := MsgYesNo("Valores diferentes na parcela "+ StrZero( nX, 3 ) +". Continua?")
						EndIf
					EndIf
				Next
			EndIf
		EndIf
	Else
		If _lValTd .And. _nTotDup > 0
			MsgAlert("Não foi informada a condição de pagamento!")
			oFolder1:nOption := 7
			_lRet := .F.
		EndIf
	EndIf

Return _lRet

// Função que valida a ABA 4 (Produtos) ao deixar a aba
Static Function ValSaiAba4()

	Local _lRet := .T.
	Local aProd := aProdutos
	Local aPeds := oGetDados1:aCols
	Local _lPc  := Len( aPeds ) > 0
	Local _lVt  := .T.
	Local _nTot := 0
	Local _nPVt := aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "D1_TOTAL" } )
	Local _nPTs := aScan( oGetDados1:aHeader, { |e| e[ 2 ] == "C7_TES" } )
	
	// Verifica se algum item está sem a TES informada
	If _lPc
		For nX := 1 To Len( aPeds )
			If !aPeds[ nX, Len( aPeds[ nX ] ) ] .And. Empty( AllTrim( aPeds[ nX, _nPTs ] ) ) .And. !Empty( AllTrim( aPeds[ nX, 1 ] ) )
				_lPc := .F.
				_lRet := .F.
				MsgAlert("Informar o tipo de entrada em todos os itens!")
				oFolder1:nOption := 4
				Exit
			EndIf
		Next
	EndIf
	
	// Verifica se algum item está sem pedido de compras e avisa
	If _lPc
		For nX := 1 To Len( aProd )
			_nTot := 0
			_lPc := aScan( aPeds, { |o| o[ 1 ] == aProd[ nX, 1 ] } ) > 0
			If !_lPc
				_lRet := .F.
			Else
				If _lVt
					aEval( aPeds, { |e| _nTot += If( e[ 1 ] == aProd[ nX, 1 ] .And. !e[ Len( e ) ], Round( e[ _nPVt ], 2 ), 0 ) } )
					_lVt := ( Round( _nTot, 2 ) == aProd[ nX, 7 ] )
				EndIf
			EndIf
		Next

		If !lPcObrig
			If !_lRet
				_lRet := MsgYesNo("Há itens da nota sem pedido de compra informado. Continuar?")
			EndIf
		Else 
			If !_lRet
				MsgAlert("Há itens da nota sem pedido de compra informado.")
			EndIf
		EndIf
	
	EndIf

	// Validar o valor total de cada item pelo total dos itens do pedido para o mesmo item, avisa mas não impede
	If _lRet
		If !lPcObrig
			If !_lVt
				_lRet := MsgYesNo("Há itens com valor total diferente do total nos itens dos pedidos. Continuar?")
			EndIf
		Else	
			If !_lVt
				MsgAlert("Há itens com valor total diferente do total nos itens dos pedidos.")
				_lRet := .F.
			EndIf
		EndIf
	EndIf

Return _lRet

// Função para efetuar a gravação da nota fiscal de entrada no sistema
Static Function GravaNF()

	Local aCabec := {} 
	Local aItens := {}
	Local _nPPro := aScan( oGetDados1:aHeader, { |o| o[2] == "XX_PRODUTO" } )
	Local _nPQtd := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_QUANT" } )
	Local _nPVun := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_VUNIT" } )
	Local _nPTot := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_TOTAL" } )
	Local _nPTes := aScan( oGetDados1:aHeader, { |o| o[2] == "C7_TES" } )
	Local _nPPed := aScan( oGetDados1:aHeader, { |o| o[2] == "XX_NUM" } )
	Local _nPIpc := aScan( oGetDados1:aHeader, { |o| o[2] == "XX_ITEM" } )
	Local _nPAIp := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_ALIQIPI" } )
	Local _nPIpi := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_VALIPI" } )
	Local _nPAIc := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_PICM" } )
	Local _nPIcm := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_VALICM" } )
	Local _nPCta := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_CONTA" } )
	Local _nPIct := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_ITEMCTA" } )
	Local _nPCcs := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_CC" } )
	Local _nPOpr := aScan( oGetDados1:aHeader, { |o| o[2] == "D1_OP" } )

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.
     
	aAdd( aCabec, { "F1_TIPO"   , "N"                 , Nil, Nil } )
	aAdd( aCabec, { "F1_FORMUL" , "N"                 , Nil, Nil } )
	aAdd( aCabec, { "F1_DOC"    , StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] ), Nil, Nil } )
	aAdd( aCabec, { "F1_CHVNFE" , oProtNfe:_CHNFE:TEXT, Nil, Nil } )
	aAdd( aCabec, { "F1_SERIE"  , StrZero( Val( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] ), Nil, Nil } )
	aAdd( aCabec, { "F1_EMISSAO", Stod( StrTran( Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) ) , "-", "" ) ), Nil, Nil } )
	aAdd( aCabec, { "F1_FORNECE", aRetFor[ 1 ][ 1 ]   , Nil, Nil } )
	aAdd( aCabec, { "F1_LOJA"   , aRetFor[ 1 ][ 2 ]   , Nil, Nil } )
	aAdd( aCabec, { "F1_ESPECIE", "SPED  "                , Nil, Nil } )
	aAdd( aCabec, { "F1_COND"   , cGetCnd } )
	aAdd( aCabec, { "F1_DESPESA", Val( oTotal:_VOUTRO:TEXT ) } )
	aAdd( aCabec, { "F1_DESCONT", Val( oTotal:_VDESC:TEXT  ) } )
	aAdd( aCabec, { "F1_SEGURO" , Val( oTotal:_VSEG:TEXT   ) } )
	aAdd( aCabec, { "F1_FRETE"  , Val( oTotal:_VFRETE:TEXT ) } )
	If !Empty( cGetNat )
		aAdd( aCabec, { "E2_NATUREZ", AllTrim( cGetNat ) } )
	EndIf
                                
	For _nX := 1 To Len( oGetDados1:aCols )
	
		If !oGetDados1:aCols[ _nX, Len( oGetDados1:aHeader ) + 1 ]

			aLinha := {} 
		     
			aAdd( aLinha, { "D1_COD"  , oGetDados1:aCols[ _nX, _nPPro ], Nil, Nil } )
			aAdd( aLinha, { "D1_QUANT", oGetDados1:aCols[ _nX, _nPQtd ], Nil, Nil } )
			aAdd( aLinha, { "D1_VUNIT", oGetDados1:aCols[ _nX, _nPVun ], Nil, Nil } )
			aAdd( aLinha, { "D1_TOTAL", oGetDados1:aCols[ _nX, _nPTot ], Nil, Nil } )
			aAdd( aLinha, { "D1_TES"  , oGetDados1:aCols[ _nX, _nPTes ], Nil, Nil } )
			aAdd( aLinha, { "D1_IPI"  , oGetDados1:aCols[ _nX, _nPAIp ], Nil, Nil } )
	
			aAdd( aLinha, { "D1_CONTA"  , oGetDados1:aCols[ _nX, _nPCta ], Nil, Nil } )
			aAdd( aLinha, { "D1_ITEMCTA", oGetDados1:aCols[ _nX, _nPIct ], Nil, Nil } )
			aAdd( aLinha, { "D1_CC"     , oGetDados1:aCols[ _nX, _nPCcs ], Nil, Nil } )
			aAdd( aLinha, { "D1_OP"     , oGetDados1:aCols[ _nX, _nPOpr ], Nil, Nil } )
	
			If !Empty( oGetDados1:aCols[ _nX, _nPPed ] )
				aAdd( aLinha, { "D1_PEDIDO", oGetDados1:aCols[ _nX, _nPPed ], Nil, Nil } )
				aAdd( aLinha, { "D1_ITEMPC", oGetDados1:aCols[ _nX, _nPIpc ], Nil, Nil } )
			EndIf
			
			aAdd( aItens, aLinha )

		EndIf

	Next
	
	If MsgYesNo("Tudo Ok! Gerar a nota no sistema?")

		MsgRun( "Aguarde gerando Nota de Entrada...",, { || MSExecAuto( { | w, x, y, z | MATA103( w, x, y, z ) }, aCabec, aItens, 3, lBoxTela ) } )                  
	
		If lMsErroAuto
			MostraErro()
		Else
			// Verifica o que faz com o arquivo XML após a importação
			If cDelXML == "M"
				If !ExistDir( GetDirect( cXMLPath, 1 ) + "importados" )
					MakeDir( GetDirect( cXMLPath, 1 ) + "importados" )
				EndIf
				// Move o arquivo para a pasta "importados"
				fRename( cXMLPath, GetDirect( cXMLPath, 1 ) + "importados\" + GetDirect( cXMLPath, 0 ) )
			ElseIf cDelXML == "S"
				fErase( cXMLPath )
			EndIf
		EndIf
	
	Else
		MsgAlert("Cancelado pelo usuário! Nota fiscal não gerada neste momento.")
	EndIf

	oDlgNfe:End()
	
Return(.T.)

// Função para efetuar o cadastro automático de fornecedor
Static Function CadForn()

	Local PARAMIXB1 := {}
	Local PARAMIXB2 := 3
	Local cCod      := ""
	Local cLoja     := StrZero( 1, TamSX3("A2_LOJA")[1] )
	Local nLoops    := nOptF := 0
	Local _lRet     := lLoop := .T.
	Local cCnpj     := oEmitente:_CNPJ:TEXT
	Local cNome     := PadR( oEmitente:_XNOME:TEXT, TamSX3("A2_NOME")[1] )
	Local cNRed     := PadR( Iif( Type("oEmitente:_XFANT:TEXT") <> "U", oEmitente:_XFANT:TEXT, oEmitente:_XNOME:TEXT ), TamSX3("A2_NREDUZ")[1] )
	Local cEnd      := PadR( AllTrim( oEmitente:_ENDEREMIT:_XLGR:TEXT ) +", "+ AllTrim( oEmitente:_ENDEREMIT:_NRO:TEXT ), TamSX3("A2_END")[1] )
	Local cCep      := PadR( oEmitente:_ENDEREMIT:_CEP:TEXT, TamSX3("A2_CEP")[1] )
	Local cBairro   := PadR( oEmitente:_ENDEREMIT:_XBAIRRO:TEXT, TamSX3("A2_BAIRRO")[1] )
	Local cEst      := oEmitente:_ENDEREMIT:_UF:TEXT
	Local cMun      := PadR( oEmitente:_ENDEREMIT:_XMUN:TEXT, TamSX3("A2_MUN")[1] )
	Local cMunIbge  := SubStr( oEmitente:_ENDEREMIT:_CMUN:TEXT, 3 )
	Local cTel      := PadR( oEmitente:_ENDEREMIT:_FONE:TEXT, TamSX3("A2_TEL")[1] )
	Local cInscr    := PadR( oEmitente:_IE:TEXT, TamSX3("A2_INSCR")[1] )
	Local cPais     := oEmitente:_ENDEREMIT:_CPAIS:TEXT
	Local oGetF1,oGetF2,oGetF3,oGetF4,oGetF5,oGetF6,oGetF7,oGetF8,oGetF9,oGetF10
	Local cTipo     := "J"
	Local cQuery := cAliasCad := ""
	Local aArea
	
	Private lMsErroAuto := .F.
	Private oDlgFI
	
	aArea := GetArea()
	
	cQuery := "SELECT MAX(A2_COD) CODIGO FROM "+ RetSqlName("SA2") +" WHERE A2_COD < '"+ GetMv("MV_XMLCODF") +"' AND A2_FILIAL = '"+ xFilial("SA2") +"'"
	TCQuery cQuery New Alias ( cAliasCad := GetNextAlias() )
	cCod := (cAliasCad)->CODIGO
	(cAliasCad)->( DbCloseArea() )
	
	dbSelectArea("SA2")
	dbSetOrder(1)
	While lLoop
	    If dbSeek( xFilial("SA2") + cCod + "01" )
			nLoops++
			cCod := Soma1( cCod )
		Else
			lLoop := .F.
		EndIf
		If lLoop .And. nLoops == 100 // Tento encontrar 100 códigos que não existam e que estejam na sequencia
			lLoop := .F.
			cCod := Space(6)
		EndIf
	End
	
	RestArea( aArea )
	
	DEFINE MSDIALOG oDlgFI TITLE "Cadastrar fornecedor" FROM C(222),C(430) TO C(433),C(914) PIXEL STYLE DS_MODALFRAME
	
		oDlgFI:lEscClose := .F.
		
		@ C(007),C(005) Say "Código" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(007),C(119) Say "CNPJ" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(023),C(005) Say "Razão Social" Size C(033),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(036),C(005) Say "Nome Fantasia" Size C(037),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(052),C(005) Say "Endereço" Size C(024),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(052),C(168) Say "CEP" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(067),C(005) Say "Bairro" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(067),C(102) Say "Cidade" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
		@ C(067),C(195) Say "UF" Size C(012),C(008) COLOR CLR_BLACK PIXEL OF oDlgFI
	
		@ C(005),C(031) MsGet oGet1  Var cCod    Size C(038),C(009) Valid( EChavSA2( cCod, cLoja ) ) COLOR CLR_BLACK F3 'SA2' Picture "@!" PIXEL OF oDlgFI
		@ C(005),C(073) MsGet oGet2  Var cLoja   Size C(019),C(009) Valid( EChavSA2( cCod, cLoja ) ) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(005),C(142) MsGet oGet3  Var cCnpj   Size C(088),C(009) READONLY COLOR CLR_BLACK Picture "@R 99.999.999/9999-99" PIXEL OF oDlgFI
		@ C(020),C(045) MsGet oGet4  Var cNome   Size C(185),C(009) READONLY COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(034),C(045) MsGet oGet5  Var cNRed   Size C(185),C(009) Valid( !Empty(cNRed) ) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(050),C(033) MsGet oGet6  Var cEnd    Size C(127),C(009) Valid( !Empty(cEnd) ) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(050),C(190) MsGet oGet7  Var cCep    Size C(041),C(009) Valid( !Empty(cCep) ) COLOR CLR_BLACK Picture "@R 99999-999" PIXEL OF oDlgFI
		@ C(066),C(031) MsGet oGet8  Var cBairro Size C(060),C(009) Valid( !Empty(cBairro) ) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(066),C(125) MsGet oGet9  Var cMun    Size C(060),C(009) READONLY COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
		@ C(066),C(210) MsGet oGet10 Var cEst    Size C(019),C(009) READONLY COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgFI
	
		@ C(085),C(199) Button "Ok" Action( Iif( EChavSA2( cCod, cLoja ).And.!Empty(cNRed).And.!Empty(cEnd).And.!Empty(cCep).And.!Empty(cBairro), ( nOptF := 1, oDlgFI:End() ), ) ) Size C(037),C(012) PIXEL OF oDlgFI
		@ C(085),C(155) Button "Cancela" Action( oDlgFI:End() ) Size C(037),C(012) PIXEL OF oDlgFI
	
	ACTIVATE MSDIALOG oDlgFI CENTERED 
	
	If nOptF == 1
	
		Begin Transaction 	
		
			PARAMIXB1 := {}	
			
			aAdd( PARAMIXB1, { "A2_COD"    , cCod    , Nil } )
			aAdd( PARAMIXB1, { "A2_LOJA"   , cLoja   , Nil } )
			aAdd( PARAMIXB1, { "A2_NOME"   , cNome   , Nil } )
			aAdd( PARAMIXB1, { "A2_NREDUZ" , cNRed   , Nil } )
			aAdd( PARAMIXB1, { "A2_END"    , cEnd    , Nil } )
			aAdd( PARAMIXB1, { "A2_EST"    , cEst    , Nil } )
			aAdd( PARAMIXB1, { "A2_MUN"    , cMun    , Nil } )
			aAdd( PARAMIXB1, { "A2_COD_MUN", cMunIbge, Nil } )
			aAdd( PARAMIXB1, { "A2_CEP"    , cCep    , Nil } )
			aAdd( PARAMIXB1, { "A2_BAIRRO" , cBairro , Nil } )
			aAdd( PARAMIXB1, { "A2_CGC"    , cCnpj   , Nil } )
			aAdd( PARAMIXB1, { "A2_TIPO"   , cTipo   , Nil } )
			aAdd( PARAMIXB1, { "A2_EMAIL"  , '.'     , Nil } )
			aAdd( PARAMIXB1, { "A2_PAIS"   , Left( cPais, 3 ), Nil } )
			aAdd( PARAMIXB1, { "A2_CODPAIS", "0"+ cPais, Nil } )
			aAdd( PARAMIXB1, { "A2_TEL"    , cTel    , Nil } )
			aAdd( PARAMIXB1, { "A2_INSCR"  , cInscr  , Nil } )
			
			MSExecAuto( { | x, y | MATA020( x, y ) }, PARAMIXB1, PARAMIXB2 )
			
			_lRet := !lMsErroAuto
			If lMsErroAuto
				MostraErro()
			EndIf	
			
		End Transaction

	Else
		_lRet := .F.
	EndIf
	
Return _lRet

// Função que valida o código + loja de fornecedor no cadastro de fornecedores SA2
Static Function EChavSA2( cChave1, cChave2 )

    Local _lRet  := .T.
    Local cQuery := ""
    Local nQtd   := 0
    
	If Empty( cChave1 ) .Or. Empty( cChave2 )
		_lRet := .F.
		 MsgAlert("Código ou Loja em branco!")
	Else
		If GetMv("MV_XMLTPBD") == "O"
			cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("SA2") +" WHERE CONCAT(A2_COD, A2_LOJA) = '"+ cChave1 + cChave2 +"' AND A2_FILIAL = '"+ xFilial("SA2") +"' AND D_E_L_E_T_ = ' '"
		Else
			cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("SA2") +" WHERE A2_COD + A2_LOJA = '"+ cChave1 + cChave2 +"' AND A2_FILIAL = '"+ xFilial("SA2") +"' AND D_E_L_E_T_ = ' '"
		EndIf
		TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
		nQtd := (cAlias)->TOT
		(cAlias)->( DbCloseArea() )
		
		If nQtd > 0
			_lRet := .F.
			 MsgAlert("Código/Loja informados já existe no cadastro!")
		EndIf
	EndIf
	
Return _lRet


// Tela para alteração dos parâmetros pelo usuário
Static Function ConfPar()

	Local lDelXml := GetMv("MV_XMLMOVE",.T.)
	Local lTipDel := GetMv("MV_XMLTPIM",.T.)
	Local lValiPc := GetMv("MV_XMLPCOB",.T.)
	Local lPathPa := GetMv("MV_XMLPATH",.T.)
	Local lLeitor := GetMv("MV_XMLLEIT",.T.)
	Local lAvalch := GetMv("MV_AVALCHA",.T.)
	Local lVerTel := GetMv("MV_XMLTELA",.T.)
	Local lCodFor := GetMv("MV_XMLCODF",.T.)
	Local lPadFix := GetMv("MV_XMLPADF",.T.)
	Local lBancoD := GetMv("MV_XMLTPBD",.T.)
	Local lSefaz  := GetMv("MV_XMLCSEF",.T.)

	Private cDelXml := Space(1)
	Private cTipDel := Space(1)
	Private cValiPc := Space(1)
	Private cUsaLtr := Space(1)
	private cVerTel := Space(1)
	Private cPathPd := Space(255)
	Private cAvalCh := Space(1)
	Private cCodFor := Space(6)
	Private cPadFix := Space(100)
	Private cBancoD := Space(1)
	Private cSefaz  := Space(1)
	Private aDelXml := {"S=Sim","N=Não","M=Mover"}
	Private aTipDel := {"A=Arquivo","D=Diretório"}
	Private aValiPc := {"S=Sim","N=Não"}
	Private aUsaLtr := {"S=Sim","N=Não"}
	Private aAvalCh := {"N=Nome","T=Tag Interna","F=Fixo"}
	Private aVerTel := {"S=Sim","N=Não"}
	Private aBancoD := {"S=SQL","O=ORACLE"}
	Private aSefaz  := {"S=Sim","N=Não"}
	Private oDlgPar

	If lVerTel
		cVerTel := GetMV("MV_XMLTELA")
	EndIf
	
	If lDelXml
		cDelXml := GetMV("MV_XMLMOVE")
	EndIf
	
	If lTipDel
		cTipDel := GetMV("MV_XMLTPIM")
	EndIf
	
	If lValiPc
		cValiPc := GetMV("MV_XMLPCOB")
	EndIf
	
	If lPathPa
		cPathPd := Padr( GetMv("MV_XMLPATH"), 255 )
	EndIf
	
	If lLeitor
		cUsaLtr := GetMv("MV_XMLLEIT")
    EndIf
    
	If lAvalCh
		cAvalCh := GetMv("MV_AVALCHA")
    EndIf

	If lCodFor
		cCodFor := GetMv("MV_XMLCODF")
    EndIf
    
	If lBancoD
		cBancoD := GetMv("MV_XMLTPBD")
    EndIf
    
	If lPadFix
		cPadFix := Padr( GetMv("MV_XMLPADF"), 100 )
    EndIf
    
	If lSefaz
		cSefaz := GetMv("MV_XMLCSEF")
    EndIf
    
	DEFINE MSDIALOG oDlgPar TITLE "Parâmetros de Importação XML" FROM C(240),C(403) TO C(659),C(761) PIXEL
	
		// Cria as Groups do Sistema
		@ C(001),C(003) TO C(210),C(180) LABEL "   Informar os dados solicitados   " PIXEL OF oDlgPar
	
		// Cria Componentes Padroes do Sistema
		@ C(020),C(009) Say "Mover ou Excluir o XML ?" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(040),C(009) Say "Importar arquivo ou diretório?" Size C(106),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(060),C(009) Say "Pedido de Compras obrigatório?" Size C(082),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(080),C(009) Say "Usa leitura de chave?" Size C(082),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(102),C(009) Say "Path padrão" Size C(082),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(124),C(009) Say "Abre tela padrão ?" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(146),C(009) Say "Código Fornecedor" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(146),C(090) Say "Padrão nome fixo do arquivo" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(166),C(009) Say "Qual Banco de Dados ?" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(124),C(090) Say "Pesquisa chave por?" Size C(082),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(166),C(090) Say "Consulta Chave no Sefaz ?" Size C(055),C(008) COLOR CLR_BLUE PIXEL OF oDlgPar
		@ C(029),C(009) ComboBox cDelXml Items aDelXml Size C(052),C(010) PIXEL OF oDlgPar
		@ C(049),C(009) ComboBox cTipDel Items aTipDel Size C(052),C(010) PIXEL OF oDlgPar
		@ C(069),C(009) ComboBox cValiPc Items aValiPc Size C(052),C(010) PIXEL OF oDlgPar
		@ C(089),C(009) ComboBox cUsaLtr Items aUsaLtr Size C(052),C(010) PIXEL OF oDlgPar
		@ C(109),C(009) MsGet cPathPd Size C(150),C(009) Valid( Iif( cUsaLtr == "S", !Empty( cPathPd ), .T. ) ) PIXEL OF oDlgPar
		@ C(131),C(009) ComboBox cVerTel Items aVerTel Size C(052),C(010) PIXEL OF oDlgPar
		@ C(153),C(009) MsGet cCodFor Size C(060),C(009) PIXEL OF oDlgPar
		@ C(153),C(090) MsGet cPadFix Size C(060),C(009) WHEN ( cAvalCh == "F" ) PIXEL OF oDlgPar
		@ C(175),C(009) ComboBox cBancoD Items aBancoD Size C(052),C(010) PIXEL OF oDlgPar
		@ C(131),C(090) ComboBox cAvalCh Items aAvalCh Size C(052),C(010) PIXEL OF oDlgPar
		@ C(175),C(090) ComboBox cSefaz Items aSefaz Size C(052),C(010) PIXEL OF oDlgPar
		@ C(030),C(116) Button "Confirmar" Size C(049),C(031) PIXEL OF oDlgPar ACTION( Atualiza( lDelXml,lTipDel,lValiPc,lPathPa,lLeitor,lVerTel,lCodFor,lBancoD,lAvalCh,lPadFix,lSefaz ) )
		@ C(074),C(122) Button "Sair" Size C(037),C(012) PIXEL OF oDlgPar ACTION(oDlgPar:End())
		
	ACTIVATE MSDIALOG oDlgPar CENTERED 

Return(.T.)

// Função que grava os parâmetros
Static Function Atualiza(lP, lE, lS, lX, lZ, lA, lB, lC, lY, lW, lK)

	If lPadVal()
	
		If !lP
			CriaMv( "MV_XMLMOVE", "C", "Exclui ou move o XML importado", cDelXml )
		Else
			PutMv( "MV_XMLMOVE", cDelXml )
		EndIf
	
		If !lE
			CriaMv( "MV_XMLTPIM", "C", "Importa Arquivo ou Diretorio de XML", cTipDel )
		Else
			PutMv( "MV_XMLTPIM", cTipDel )
		EndIf
	
		If !lS
			CriaMv( "MV_XMLPCOB", "C", "PC Obrigatório na Import. XML", cValiPc )
		Else
			PutMv( "MV_XMLPCOB", cValiPc )
		EndIf
	
		If !lX
			CriaMv( "MV_XMLPATH", "C", "Utiliza leitura de chave?", cPathPd )
		Else
			PutMv( "MV_XMLPATH", cPathPd )
		EndIf
	
		If !lZ
			CriaMv( "MV_XMLLEIT", "C", "Caminho padrão de XML", cUsaLtr )
		Else
			PutMv( "MV_XMLLEIT", cUsaLtr )
		EndIf
	
		If !lA
			CriaMv( "MV_XMLTELA", "C", "Abre tela padrão de inclusão", cVerTel )
		Else
			PutMv( "MV_XMLTELA", cVerTel )
		EndIf
	
		If !lB
			CriaMv( "MV_XMLCODF", "C", "Código do Fornecedor automático", cCodFor )
		Else
			PutMv( "MV_XMLCODF", cCodFor )
		EndIf
	
		If !lC
			CriaMv( "MV_XMLTPBD", "C", "Tipo de banco de dados", cBancoD )
		Else
			PutMv( "MV_XMLTPBD", cBancoD )
		EndIf
	
		If !lY
			CriaMv( "MV_AVALCHA", "C", "Avaliar chave pelo nome ou tag", cAvalCh )
		Else
			PutMv( "MV_AVALCHA", cAvalCh )
		EndIf
	
		If !lW
			CriaMv( "MV_XMLPADF", "C", "Padrão de nome fixo para XML", cPadFix )
		Else
			PutMv( "MV_XMLPADF", cPadFix )
		EndIf
	
		If !lK
			CriaMv( "MV_XMLCSEF", "C", "Consulta a chave no SEFAZ", cSefaz )
		Else
			PutMv( "MV_XMLCSEF", cSefaz )
		EndIf

		// Atualiza as variáveis de parâmetros
		cVerTel := GetMV("MV_XMLTELA")
		cDelXml := GetMV("MV_XMLMOVE")
		cTipDel := GetMV("MV_XMLTPIM")
		cValiPc := GetMV("MV_XMLPCOB")
		cPathPd := Padr( GetMv("MV_XMLPATH"), 255 )
		cUsaLtr := GetMv("MV_XMLLEIT")
		cAvalCh := GetMv("MV_AVALCHA")
		cCodFor := GetMv("MV_XMLCODF")
		cBancoD := GetMv("MV_XMLTPBD")
		cPadFix := Padr( GetMv("MV_XMLPADF"), 100 )
		cSefaz := GetMv("MV_XMLCSEF")
	    
		oDlg:Refresh()
		oDlgPar:End()
		
	EndIf

Return( .T. )

// Valida o campo de nome fixo padrão para os arquivos XML
Static Function lPadVal()

	Local _lRet := .T.
	
	If !"[CHAVE]" $ cPadfix .And. cAvalCh == "F"
		MsgAlert("Obrigatório ter a cláusula [CHAVE] no texto")
		_lRet := .F.
	ElseIf Upper( Right( AllTrim( cPadfix ), 4 ) ) != ".XML" .And. cAvalCh == "F"
		MsgAlert("Obrigatório ter a extensão '.xml' informada no final do arquivo")
		_lRet := .F.
	EndIf

Return _lRet

// Função que cria parâmetro se ele não existir
Static Function CriaMv( cNome, cTipo, cDesc, cCont )

	Local aArea := GetArea()
	
	dbSelectArea("SX6")
	If ! SX6->( DbSeek( "  " + cNome ) )
		RecLock("SX6", .T.)
			SX6->X6_VAR     := cNome
			SX6->X6_TIPO    := cTipo
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := cDesc
			SX6->X6_DESC1   := SX6->X6_DSCSPA1 := SX6->X6_DSCENG1 := ""
			SX6->X6_DESC2   := SX6->X6_DSCSPA2 := SX6->X6_DSCENG2 := ""
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCont
			SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	
	RestArea( aArea )
     
Return

// Função que alimenta o array de produtos quando é documento de entrada e pedido de compra não é obrigatório (precisa informar a TES)
Static Function FillPrdNoPC

	Local _aItProd
	Local _cTes := Space(3)
	
	For _nX := 1 To Len( aProdutos )
	
		_cTes := Posicione("SB1", 1, xFilial("SB1") + aProdutos[ _nX, 2 ], "B1_TE")
		
		_aItProd := { aProdutos[ _nX, 1 ],;
					  Space(6),;
					  Space( TamSX3("C7_ITEM")[1] ),;
					  aProdutos[ _nX, 2 ],;
					  aProdutos[ _nX, 5 ],;
					  aProdutos[ _nX, 6 ],;
					  aProdutos[ _nX, 7 ],;
					  _cTes,;
					  Iif( !Empty( _cTes ), Posicione("SF4", 1, xFilial("SF4") + _cTes, "F4_CF"), Space(4) ),;
					  aProdutos[ _nX, 13 ],;
					  aProdutos[ _nX, 14 ],;
					  aProdutos[ _nX, 10 ],;
					  aProdutos[ _nX, 11 ],;
					  dDataBase,;
					  Space( TamSX3("D1_CONTA")[1] ),;
					  Space( TamSX3("D1_ITEMCTA")[1] ),;
					  Space( TamSX3("D1_CC")[1] ),;
					  Space( TamSX3("D1_OP")[1] ),;
					  .F. }
		
		If Len( oGetDados1:aCols ) == 1 .And. Empty( oGetDados1:aCols[ 1, 1 ] )
			oGetDados1:aCols := {}
		EndIf
		
		aAdd( oGetDados1:aCols, _aItProd )
	
	Next
	
	oGetDados1:nMax := 99
	oGetDados1:Refresh() // Atualiza a tela dos dados
	
Return

// Função para completar os campos do acols de parcelas de pagamento
User Function AtuArrParc()
	
	oGetDados2:Refresh()
	
	If Empty( oGetDados2:aCols[ oGetDados2:nAt, 1 ] )
		oGetDados2:aCols[ oGetDados2:nAt, 1 ] := oGetDados2:aCols[ oGetDados2:nAt - 1, 1 ]
		oGetDados2:aCols[ oGetDados2:nAt, 2 ] := oGetDados2:aCols[ oGetDados2:nAt - 1, 2 ]
		oGetDados2:aCols[ oGetDados2:nAt, 4 ] := Iif( "VENC" $ ReadVar(), &( ReadVar() ), CtoD("") )
		oGetDados2:aCols[ oGetDados2:nAt, 5 ] := Iif( "VALO" $ ReadVar(), &( ReadVar() ), 0 )
	EndIf
	
	FillCond("",.F.)
	
Return .T.

// Função para atualizar o valor na deleção do item
User Function DelArrParc()

	If !oGetDados2:aCols[ oGetDados2:nAt, Len( oGetDados2:aCols[ oGetDados2:nAt ] ) ]
		nTotParc -= oGetDados2:aCols[ oGetDados2:nAt, 5 ]
	Else
		nTotParc += oGetDados2:aCols[ oGetDados2:nAt, 5 ]
	EndIf
	
	oTotParc:SetText( "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) )
	oTotParc:nClrText := Iif( nTotParc != _nTotDup, CLR_RED, CLR_GREEN )
	oTotParc:CtrlRefresh()

Return .T.

// Função para validar a mudança de linha nas parcelas a pagar
User Function ValLinParc()

    Local _nLin := oGetDados2:nAt
	Local _lRet := !oGetDados2:aCols[ _nLin, Len( oGetDados2:aCols[ _nLin ] ) ]
    Local _cEmi := StoD( StrTran( Iif( oNF:_INFNFE:_VERSAO:TEXT == "3.10", SubStr( oIdent:_DHEMI:TEXT, 1, 10 ), Iif( oNF:_INFNFE:_VERSAO:TEXT == "2.00", oIdent:_DEMI:TEXT, "" ) ), "-", "" ) )
	
	If _lRet .And. oGetDados2:aCols[ _nLin, 5 ] <= 0
		MsgAlert("Valor precisa ser Positivo!")
		_lRet := .F.
	EndIf
	
	If _lRet .And. oGetDados2:aCols[ _nLin, 4 ] == Ctod("")
		MsgAlert("Vencimento precisa ser informado!")
		_lRet := .F.
	EndIf
	
	If _lRet .And. oGetDados2:aCols[ _nLin, 4 ] != Ctod("") .And. oGetDados2:aCols[ _nLin, 4 ] < _cEmi
		MsgAlert("Vencimento não pode ser menor que emissão do documento!")
		_lRet := .F.
	EndIf
	
	If _lRet .And. oGetDados2:aCols[ _nLin, 4 ] != Ctod("") .And. oGetDados2:aCols[ _nLin, 4 ] < dDataBase
		_lRet := MsgYesNo("Vencimento menor que a data atual! Confirma?")
	EndIf
	
Return _lRet

// Função que faz a última validação geral antes de confirmar a tela de importação para nota de entrada
Static Function ValTudoNf()
	
	Local _lRet

	If !lPcObrig .And. Len( oGetDados1:aCols ) == 0 .Or. ( Len( oGetDados1:aCols ) == 1 .And. Empty( oGetDados1:aCols[ 1, 1 ] ) )
		FillPrdNoPC()
	EndIf
	
	_lRet := ValSaiAba4()
	If _lRet
		_lRet := ValSaiAba7(.T.)
	EndIf
	
Return _lRet

// Função que faz a última validação geral antes de confirmar a tela de importação para pré-nota
Static Function ValTudoPN()
	
	Local _lRet

	_lRet := ValSaiAba4()
	If _lRet
		_lRet := ValSaiAba7()
	EndIf
	
Return _lRet

/* Efetua a consulta do xml na sefaz */
Static Function ConsNFeChave( cChaveNFe, cIdEnt, lWeb, cMensagem )

	Local cURL      := PadR( GetNewPar("MV_SPEDURL","http://"), 250 )
	Local lErro     := .F.
	Local oWS

	If ValType( lWeb ) == 'U'
		lWeb := .F.
	EndIf
	
	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	ows:cCHVNFE	   := cChaveNFe
	oWs:_URL       := AllTrim( cURL )+"/NFeSBRA.apw"
	
	If oWs:ConsultaChaveNFE()
	
		cMensagem := ""
		
		If !Empty( oWs:oWSCONSULTACHAVENFERESULT:cVERSAO )
			cMensagem += "Versão da Mensagem"+": "+oWs:oWSCONSULTACHAVENFERESULT:cVERSAO+CRLF
		EndIf
		cMensagem += "Ambiente: "+ IIf( oWs:oWSCONSULTACHAVENFERESULT:nAMBIENTE == 1, "Produção", "Homologação" ) + CRLF
		cMensagem += "Cod.Ret.NFe: "+ oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE + CRLF
		cMensagem += "Msg.Ret.NFe: "+oWs:oWSCONSULTACHAVENFERESULT:cMSGRETNFE + CRLF
		If !Empty( oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO )
			cMensagem += "Protocolo: "+ oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO + CRLF
		EndIf
		cMensagem += "Chave Consultada: "+ cChaveNFe + CRLF
		
		//QUANDO NAO ESTIVER OK NAO IMPORTA, CODIGO DIFERENTE DE 100
		If oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE != "100"
			lErro := .T.
		EndIf
	
		If !lWeb
			Aviso( "Consulta NF", cMensagem, {"Ok"}, 3 )
		Else
			Return( { lErro, cMensagem } )
		EndIf
	
	Else
		Aviso( "SPED", IIf( Empty( GetWscError( 3 ) ), GetWscError( 1 ), GetWscError( 3 ) ), {"Ok"}, 3 )
		lErro := .T.
	EndIf

Return( lErro )
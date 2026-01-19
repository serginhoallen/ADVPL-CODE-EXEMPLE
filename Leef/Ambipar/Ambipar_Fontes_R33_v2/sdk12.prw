//------------------------------------------------------------------------
// Rotina | SDK12      | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para extrair os dados e confeccionar a relação de NF de
//        | vendas, títulos a receber e produtos.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
#Include 'Protheus.ch'

#Define CRLF 			CHR(13)+CHR(10)

STATIC nTamPref := TamSX3('E1_PREFIXO')[1]
STATIC nTamNum  := TamSX3('E1_NUM')[1]
STATIC nTamParc := TamSX3('E1_PARCELA')[1]
STATIC nTamTipo := TamSX3('E1_TIPO')[1]

User Function SDK12()
	Local aSay := {}
	Local aButton := {}
	Local nOpc := 0
	Local cX1_GRUPO := 'SDK12'
	Local lPerg := .F.
	Local bPar := {|| lPerg:=Pergunte(cX1_GRUPO,.T.),Iif(lPerg,Iif(MsgYesNo('Prosseguir para o processamento?',cCadastro),(nOpc:=1,FechaBatch()),NIL),NIL)}
	Local I := 1
	Local cAMODULOS := ""

	Private cCadastro := 'Relação de NF e Títulos a Receber.'

	U_SDKGetDF( 'SDKPATH' )
	
	SDK12Perg( cX1_GRUPO )
	
	AAdd( aSay, 'Esta rotina tem por objetivo em exportar a relação de notas fiscais de vendas com ' )
	AAdd( aSay, 'produto(s) e seu(s) título(s) a receber. Ao final do processamento será gerado uma ' )
	AAdd( aSay, 'planilha no formato XML para ser visualizado/editado pelo aplicativo MS-Excel. ' )
	AAdd( aSay, ' ' )
	AAdd( aSay, ' ' )
	AAdd( aSay, ' ' )
	AAdd( aSay, 'Clique em OK para prosseguir...' )
	
	AAdd( aButton, { 05, .T., bPar                        } )
	AAdd( aButton, { 01, .T., {|| nOpc:=1, FechaBatch() } } )
	AAdd( aButton, { 22, .T., {|| FechaBatch() }          } )
	
	FormBatch( cCadastro, aSay, aButton )
	
	If nOpc == 1 
		If .NOT. lPerg
			If .NOT. Pergunte( cX1_GRUPO, .T. )
				Return
			Endif
		Endif
		Processa( {|lEnd| SDK12Proc( @lEnd, cX1_GRUPO )}, cCadastro,'Aguarde, processando os dados...', .T. )
	Endif
Return
//------------------------------------------------------------------------
// Rotina | SDK12Proc  | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina de processamento dos dados,
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12Proc( lEnd, cX1_GRUPO )
	Local oExcel 
	Local oExcelApp 
	
	Local cFile := ''
	Local cTable := 'Relacao_das_Notas_Fiscais_e_Titulos_a_Receber'
	Local cWorkSheet := 'Dados'
	Local cDirDestino := AllTrim( mv_par15 )
	Local cSQL := ''
	Local cTRB := ''
	Local cDado := ''
	Local cKeySM0 := ''
	Local cFilialName := ''
	Local cKeyF2 := ''
	
	Local nE := 0
	Local nI := 0
	Local nP := 0
	Local nLen := 0
	Local nTam := 0
	Local nAlign := 0
	Local nFormat := 0
	Local nDado := 0
	Local nQtCpoF2 := 0
	Local nQtDocto := 0
	
	Local lCTE := .F.
	Local lTOTAL := .F.
	
	Local aSF2 := {}
	Local aSE1 := {}
	Local aSD2 := {}
	
	Local aCPO_TOTAL := {}
	Local aX3_TITULO := {}
	Local aTrocaTitulo := {}
	
	Private aCliAbt := {}
	Private aDADOS := {}
	Private aX3_TIPO := {}
	Private aB1_DESC := {}
	Private aCPO_AUX := {}
	Private aX3_CAMPO := {}
	Private nColF2 := 28 // 25
	Private nColE1 := 55 // 52
	Private nColD2 := 63 // 60
	
	Private cMV_PAR12 := ''
	
	// Caso o parâmetro de cliente esteja vazio, forço a inclusão da abrangência total.
	If Empty( mv_par11 )
		nTam := Len( SF2->F2_CLIENTE )
		mv_par11 := Space( nTam ) + '-' + Replicate('z', nTam )
	Endif
	
	// Caso o parâmetro de centro de custo esteja vazio, forço a inclusão da abrangência total.
	If Empty( mv_par12 )
		nTam := Len( SD2->D2_CCUSTO )
		mv_par12 := Space( nTam ) + '-' + Replicate('z', nTam )
	Endif
	
	// Campos que deverão ter seus títulos trocados.
	AAdd( aTrocaTitulo, { 'F2_DOC'    , 'Número Docto.'    } )
	AAdd( aTrocaTitulo, { 'F2_PREFIXO', 'Prefixo Docto.'   } )
	AAdd( aTrocaTitulo, { 'E1_PREFIXO', 'Prefixo Titulo'   } )
	AAdd( aTrocaTitulo, { 'E1_SALDO'  , 'Sld.Liq.a Receber'} )
	AAdd( aTrocaTitulo, { 'D2_DOC'    , 'Nº Docto.Item'    } )
	AAdd( aTrocaTitulo, { 'D2_SERIE'  , 'Serie Docto.Item' } )
	AAdd( aTrocaTitulo, { 'D2_ITEM'   , 'Seq.Item Docto.'  } )
	AAdd( aTrocaTitulo, { 'D2_COD'    , 'Cod.Produto'      } )
	AAdd( aTrocaTitulo, { 'B1_DESC'   , 'Descr.Produto'    } )
	AAdd( aTrocaTitulo, { 'D2_TOTAL'  , 'Vlr.Tot.Item NF'  } )
	// Armazenar o conteúdo.
	cMV_PAR12 := mv_par12
	// Converter para expressão SQL.
	MakeSqlExpr( cX1_GRUPO )

	// Campos auxiliares par ajudar nas colunas SQL.
	aCPO_AUX := {{'NOMEFILIAL','Nome Empresa/Filial','C'},{'DIK_TXMOED','Tx Moeda','N'},{'VALOREMREAL','Vlr. em REAL','N'},;
				 {'VLRLIQUIDO','Vlr.Liquido','N'},{'DIASATRASO','Dias em atraso','N'},{'DESCCFOP','Descr CFOP','C'}} //Wanderson
	// Campos que terão totalizadores
	aCPO_TOTAL := {'F2_VALBRUT','VALOREMREAL','VLRLIQUIDO','E1_VALOR','E1_VALLIQ','E1_SALDO'}

/*-------------------------------------------------------------	ORIGINAL---------------------------------------------------------------\	
	// Campos que serão tratados na SQL.
	aSF2 := {'F2_FILIAL','NOMEFILIAL','F2_CLIENTE','F2_LOJA','A1_CGC','A1_NOME','F2_EMISSAO','F2_SERIE','F2_DOC','F2_NFELETR',;
	'F2_VALBRUT','F2_BASEINS','F2_VALINSS','F2_BASEISS','F2_VALISS','F2_BASCSLL','F2_VALCSLL','F2_BASCOFI','F2_VALCOFI','F2_BASPIS',;
	'F2_VALPIS','F2_BASEIRR','F2_VALIRRF','VLRLIQUIDO','F2_PREFIXO'}
	// Totais de campos da NF.
	nColF2 := Len( aSF2 )
/------------------------------------------------------------->FIM ORIGINAL<-----------------------------------------------------------*/

	// Campos que serão tratados na SQL.
	aSF2 := {'F2_FILIAL','NOMEFILIAL','F2_CLIENTE','F2_LOJA','A1_CGC','A1_NOME','F2_EMISSAO','F2_SERIE','F2_DOC','F2_NFELETR',;
			 'F2_VALBRUT','A1_XTXFIXA','DIK_TXMOED','VALOREMREAL','F2_BASEINS','F2_VALINSS','F2_BASEISS','F2_VALISS','F2_BASCSLL',;
			 'F2_VALCSLL','F2_BASCOFI','F2_VALCOFI','F2_BASPIS','F2_VALPIS','F2_BASEIRR','F2_VALIRRF','VLRLIQUIDO','F2_PREFIXO'}
	// Totais de campos da NF.
	nColF2 := Len( aSF2 )

/*-------------------------------------------------------------	ORIGINAL---------------------------------------------------------------\	
	// Campos que serão tratados na SQL.
	aSE1 := {'E1_PREFIXO','E1_NUM','E1_PARCELA','E1_TIPO','E1_CLIENTE','E1_LOJA','E1_VENCTO','E1_VENCREA','E1_MOVIMEN','E1_BAIXA',;
	'DIASATRASO','E1_VALOR','E1_VALLIQ','E1_SALDO','E1_BASEISS','E1_VRETISS','E1_ISS','E1_BASEIRF','E1_IRRF','E1_BASEINS',;
	'E1_INSS','E1_BASECSL','E1_CSLL','E1_BASECOF','E1_COFINS','E1_BASEPIS','E1_PIS'}
	// Totais de campos do título.
	nColE1 := Len( aSF2 ) + Len( aSE1 )
/------------------------------------------------------------->FIM ORIGINAL<-----------------------------------------------------------*/

	// Campos que serão tratados na SQL.
	aSE1 := {'E1_PREFIXO','E1_NUM','E1_PARCELA','E1_TIPO','E1_CLIENTE','E1_LOJA','E1_VENCTO','E1_VENCREA','E1_MOVIMEN','E1_BAIXA',;
			'DIASATRASO','E1_VALOR','E1_VALLIQ','E1_SALDO','E1_BASEISS','E1_VRETISS','E1_ISS','E1_BASEIRF','E1_IRRF','E1_BASEINS',;
			'E1_INSS','E1_BASECSL','E1_CSLL','E1_BASECOF','E1_COFINS','E1_BASEPIS','E1_PIS'}
	// Totais de campos do título.
	nColE1 := Len( aSF2 ) + Len( aSE1 )

/*-------------------------------------------------------------	ORIGINAL---------------------------------------------------------------\	
	// Campos que serão tratados na SQL.
	aSD2 := {'D2_DOC','D2_SERIE','D2_CLIENTE','D2_LOJA','D2_ITEM','D2_COD','B1_DESC','D2_UM','D2_QUANT','D2_PRCVEN','D2_TOTAL','D2_ICMSRET','D2_VALBRUT','D2_CCUSTO','D2_ITEMCC','D2_CLVL','D2_CF','DESCCFOP'} // wanderson
	// Totais de campos do item da NF.
	nColD2 := Len( aSF2 ) + Len( aSE1 ) + Len( aSD2 )
/------------------------------------------------------------->FIM ORIGINAL<-----------------------------------------------------------*/
	
	// Campos que serão tratados na SQL.
	//	aSD2 := {'D2_DOC','D2_SERIE','D2_CLIENTE','D2_LOJA','D2_ITEM','D2_COD','B1_DESC','D2_UM','D2_QUANT','D2_PRCVEN','D2_TOTAL','D2_ICMSRET','D2_VALBRUT','D2_CCUSTO','D2_ITEMCC','D2_CLVL','D2_CF','DESCCFOP'} // wanderson
	aSD2 := {'D2_DOC','D2_SERIE','D2_CLIENTE','D2_LOJA','D2_ITEM','D2_COD','B1_DESC','D2_UM','D2_QUANT','D2_PRCVEN','D2_TOTAL',;
			 'D2_ICMSRET','D2_VALBRUT','D2_CCUSTO','D2_ITEMCC','D2_CLVL','D2_CF','DESCCFOP'} // wanderson
	// Totais de campos do item da NF.
	nColD2 := Len( aSF2 ) + Len( aSE1 ) + Len( aSD2 )

	// Unir todos os campos que serão tratados na SQL.
	AEval( aSF2, {|e| AAdd( aX3_CAMPO, e ) } )
	AEval( aSE1, {|e| AAdd( aX3_CAMPO, e ) } )
	AEval( aSD2, {|e| AAdd( aX3_CAMPO, e ) } )
	
	// Montar query e vetores dos campos.
	SX3->( dbSetOrder( 2 ) )
	cSQL := "SELECT " + CRLF
	For nI := 1 To Len( aX3_CAMPO )
		If SX3->( dbSeek( aX3_CAMPO[ nI ] ) )
			If Left( aX3_CAMPO[ nI ], 3 ) $ 'F2_|A1_' .OR. aX3_CAMPO[ nI ] = 'DIK_TXMOED'
				cSQL += aX3_CAMPO[ nI ] + "," + CRLF
				nQtCpoF2++
			Endif
			AAdd( aX3_TIPO, SX3->X3_TIPO )
			AAdd( aX3_TITULO, RetTitle( aX3_CAMPO[ nI ] ) )
		Else
			nP := AScan( aCPO_AUX, {|p| p[ 1 ] == aX3_CAMPO[ nI ] } )
			If nP > 0
				If aX3_CAMPO[ nI ] == 'NOMEFILIAL'
					cSQL += "'   ' NOMEFILIAL," + CRLF
					nQtCpoF2++
				Endif
				If aX3_CAMPO[ nI ] == 'VALOREMREAL'
					cSQL += "CASE 	WHEN DIK_TXMOED > 0 THEN F2_VALBRUT*DIK_TXMOED " + CRLF
					cSQL += "		ELSE F2_VALBRUT END VALOREMREAL," + CRLF					
					nQtCpoF2++
				Endif
				If aX3_CAMPO[ nI ] == 'VLRLIQUIDO'
					cSQL += "0 VLRLIQUIDO," + CRLF
					nQtCpoF2++
				Endif
				AAdd( aX3_TIPO, aCPO_AUX[ nP, 3 ] )
				AAdd( aX3_TITULO, aCPO_AUX[ nP, 2 ] )
			Endif
		Endif
		// Trocar o título dos campos.
		nP := AScan( aTrocaTitulo, {|p| p[ 1 ] == aX3_CAMPO[ nI ] } )
		If nP > 0
			aX3_TITULO[ nI ] := aTrocaTitulo[ nP, 2 ]
		Endif
	Next nI
	// Complementar a query.
	
	cSQL := SubStr( alltrim(cSQL), 1, Len( alltrim(cSQL) )-3 )+ " " + CRLF
	cSQL += "FROM " + RetSqlName("SF2") + " SF2 " + CRLF
	cSQL += "	  INNER JOIN " + RetSqlName("SA1") + " SA1 ON " + CRLF
	
	// Retorna o modo de compartilhamento da tabela e nível informado.
	If FWModeAccess("SA1") == "E" .And. FWModeAccess("SF2") == "E"
		cSQL += " SA1.A1_FILIAL = SF2.F2_FILIAL " + CRLF
	Endif
	// Retorna o modo de compartilhamento da tabela e nível informado.
	If FWModeAccess("SA1",3) == "E"
		cSQL += " SA1.A1_FILIAL >= '" + mv_par01 + "' AND " + CRLF
		cSQL += " SA1.A1_FILIAL <= '" + mv_par02 + "' " + CRLF
	Elseif FWModeAccess("SA1",2) == "E"
		// Retorna o leiaute utilizado pelo grupo de empresas.
		cSQL += " SA1.A1_FILIAL >= '" + PadR( SubStr( mv_par01, 1, Len( FWSM0Layout(, 1 ) ) + Len( FWSM0Layout(, 2 ) ) ), FWSizeFilial() ) + "' AND " + CRLF
		cSQL += " SA1.A1_FILIAL <= '" + PadR( SubStr( mv_par02, 1, Len( FWSM0Layout(, 1 ) ) + Len( FWSM0Layout(, 2 ) ) ), FWSizeFilial() ) + "' " + CRLF
	Elseif FWModeAccess("SA1",1) == "E"
		//Retorna o leiaute utilizado pelo grupo de empresas.
		cSQL += " SA1.A1_FILIAL >= '" + PadR( SubStr( mv_par01, 1, Len( FWSM0Layout(, 1 ) ) ), FWSizeFilial() ) + "' AND " + CRLF
		cSQL += " SA1.A1_FILIAL <= '" + PadR( SubStr( mv_par02, 1, Len( FWSM0Layout(, 1 ) ) ), FWSizeFilial() ) + "' " + CRLF
	Else
		// Retorna o tamanho do campo Filial.
		cSQL += " SA1.A1_FILIAL >= '" + Space( FWSizeFilial() ) + "' AND " + CRLF
		cSQL += " SA1.A1_FILIAL <= '" + Space( FWSizeFilial() ) + "' " + CRLF
	Endif
	cSQL += "				AND A1_COD = F2_CLIENTE " + CRLF
	cSQL += "				AND A1_LOJA = F2_LOJA " + CRLF
	cSQL += "				AND SA1.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += "	  LEFT JOIN " + RetSqlName("DIK") + " DIK ON " + CRLF
	cSQL += " 		DIK.DIK_FILDOC + DIK.DIK_SERIE + DIK.DIK_DOC = " + CRLF
	cSQL += " 		SF2.F2_FILIAL + SF2.F2_SERIE + SF2.F2_DOC " + CRLF
	cSQL += " 		AND DIK.D_E_L_E_T_  = ' ' "+ CRLF	
	cSQL += "WHERE F2_FILIAL BETWEEN " + ValToSql( mv_par01 ) + " AND " + ValToSql( mv_par02 ) + " " + CRLF
	cSQL += "		AND F2_DOC BETWEEN " + ValToSql( mv_par03 ) + " AND " + ValToSql( mv_par04 ) + " " + CRLF
	cSQL += "		AND F2_SERIE BETWEEN " + ValToSql( mv_par05 ) + " AND " + ValToSql( mv_par06 ) + " " + CRLF
	cSQL += "		AND F2_EMISSAO BETWEEN " + ValToSql( mv_par07 ) + " AND " + ValToSql( mv_par08 ) + " " + CRLF
	cSQL += "		AND F2_TIPO IN ('N','C') " + CRLF
	cSQL += "		AND " + mv_par11 + " " + CRLF
	cSQL += "		AND SF2.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += "ORDER BY F2_FILIAL, F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_LOJA" + CRLF
	cFlcod	:=	xFilial("SE1")
	Memowrite(	"\QUERY\FATURAMENTO\SDK12_"+GetEnvServer()+"_"+REPLACE(cUserName,".","_")+"_"+cFlcod+"_"+;
				DTOS(dDatabase)+"_"+substr(time(),1,2)+substr(time(),4,2)+".sql",cSQL)
	// Executar a query.
	cTRB := GetNextAlias()
	cSQL := ChangeQuery( cSQL )
	FwMsgRun(,{|| PLSQuery( cSQL, cTRB ), SDK12CliAbt() },,'Aguarde, buscando dados...')
	// Se não existir dados, avisar e sair.
	If (cTRB)->( BOF() ) .AND. (cTRB)->( EOF() )
		MsgAlert( 'Não foi possível encontrar registros com os parâmetros informados.', cCadastro )
		(cTRB)->( dbCloseArea() )
		Return
	Endif
	// A função SomaAbat() reabre o SE1 com outro nome pela ChkFile para efeito de performance.
	SomaAbat('','','','R')
	// Restaurar conteúdo.
	mv_par12 := cMV_PAR12
	// Converter em expressão AdvPL.
	MakeAdvplExpr( cX1_GRUPO )
	// Estanciar a classe excel.
	oExcel := FWMsExcel():New()
	// Criar a planilha/pasta excel.
	oExcel:AddWorkSheet( cWorkSheet )
	oExcel:AddTable( cWorkSheet, cTable )	
	// Montar as colunas da pasta excel.
	For nI := 1 To Len( aX3_TITULO )
		If aX3_TIPO[ nI ] == 'N'
			nAlign := 3   // Alinhamento da coluna ( 1-Left,2-Center,3-Right )
			nFormat := 2  // Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )
		Else
			nAlign := 1   // Alinhamento da coluna ( 1-Left,2-Center,3-Right )
			nFormat := 1  // Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )
		Endif
		lTOTAL := AScan( aCPO_TOTAL, aX3_CAMPO[ nI ] ) > 0
		oExcel:AddColumn( cWorkSheet, cTable , aX3_TITULO[ nI ] , nAlign, nFormat, lTOTAL )
	Next nI 
	(cTRB)->( dbGoTop() )
	ProcRegua(0)
	// Fazer a leitura da query principal.
	While .NOT. (cTRB)->( EOF() )
		IncProc()
		If cKeyF2 <> (cTRB)->( F2_FILIAL + F2_DOC + F2_SERIE + DTOS(F2_EMISSAO) + F2_CLIENTE + F2_LOJA )
			cKeyF2 := (cTRB)->( F2_FILIAL + F2_DOC + F2_SERIE + DTOS(F2_EMISSAO) + F2_CLIENTE + F2_LOJA )
			// Montar vetor principal.
			AAdd( aDADOS, Array( Len( aX3_CAMPO ) ) )
			nE := Len( aDADOS )
			// Executar somente os principais campos da query.
			For nI := 1 To nQtCpoF2
				nP := AScan( aCPO_AUX, {|p| p[ 1 ] == aX3_CAMPO[ nI ] } )
				If nP == 0
					If aX3_TIPO[ nI ] == 'D'
						cDado := Dtoc( &( cTRB + '->' + aX3_CAMPO[ nI ] ) )
					Elseif aX3_TIPO[ nI ] == 'N'
						nDado := &( cTRB + '->' + aX3_CAMPO[ nI ] )
					Elseif aX3_TIPO[ nI ] == 'C'
						cDado := &( cTRB + '->' + aX3_CAMPO[ nI ] )
					Endif
				Else
					If aX3_CAMPO[ nI ] == 'NOMEFILIAL'
						If ( cEmpAnt + (cTRB)->F2_FILIAL ) <> cKeySM0
							cKeySM0 := ( cEmpAnt + (cTRB)->F2_FILIAL )
							cFilialName := FWFilialName( cEmpAnt, (cTRB)->F2_FILIAL, 2 )
						Endif
						cDado := cFilialName
					Elseif aX3_CAMPO[ nI ] == 'VLRLIQUIDO'
						nDado := (cTRB)->( F2_VALBRUT - ( F2_VALINSS + F2_VALCSLL + F2_VALCOFI + F2_VALPIS + F2_VALIRRF ) )
					Elseif aX3_CAMPO[ nI ] == 'DIK_TXMOED'
						nDado := (cTRB)->DIK_TXMOED
					Elseif aX3_CAMPO[ nI ] == 'VALOREMREAL'
						If (cTRB)->DIK_TXMOED > 0
							nDado := (cTRB)->( F2_VALBRUT * DIK_TXMOED) 
//						Elseif 	(cTRB)->A1_XTXFIXA > 0
//							nDado := (cTRB)->( F2_VALBRUT * A1_XTXFIXA) 
						Else
							nDado := (cTRB)->F2_VALBRUT 
						Endif
					Endif
				Endif
				// Utilizar o tipo de dado necessário.
				If aX3_TIPO[ nI ] == 'N'
					aDADOS[ nE, nI ] := nDado
					nDado			 := 0
				Else
					aDADOS[ nE, nI ] := cDado
					cDado			 := " "
				Endif
			Next nI
			// Ler os itens NF.
			SDK12Item( cTRB )
			// A nota fiscal em questão faz parte das séries CTE?
			lCTE := ( RTrim( (cTRB)->F2_SERIE ) $ RTrim( mv_par14 ) )
			// Ler os títulos que a NF gerou.
			SDK12Titulo( cTRB, lCTE )
			// Atribuir os dados a planilha/pasta excel.
			For nI := 1 To Len( aDADOS )
				oExcel:AddRow( cWorkSheet, cTable, aDADOS[ nI ] )
			Next nI 
			// Limpar vetor.
			aDADOS := {}
			// Contagem de registros.
			nQtDocto++
			// Próxima NF.
		Endif
		(cTRB)->( dbSkip() )
	End
	// Informar a quantidade de doctos processados.
	If nQtDocto > 0
		aDADOS := Array( nColD2 )
		aDADOS[ 2 ] := 'QUANTIDADE DE DOCTOS FISCAIS PROCESSADOS: ' + LTrim( Str( nQtDocto, 4, 0 ) )
		oExcel:AddRow( cWorkSheet, cTable, aDADOS )
	Endif
	// Fechar a view.
	(cTRB)->( dbCloseArea() )
	// Gerar o arquivo XML.
	oExcel:Activate()
	cFile := CriaTrab( NIL, .F. ) + '.xml'
	FWMsgRun(,{|| oExcel:GetXMLFile( cFile ), Sleep( 500 )},,'Aguarde, gravando arquivo XML...')
	// Fazer cópia física do arquivo.
	If File( cFile )
		If __CopyFile( cFile, cDirDestino + cFile )
			Sleep( 500 )
			If File( cDirDestino + cFile )
				If MsgYesNo( 'Arquivo gerado com sucesso no endereço: ' + cDirDestino + cFile + CRLF + 'Quer abrir o arquivo agora?' , cCadastro )
					If ApOleClient('MSExcel')
						oExcelApp := MsExcel():New()
						oExcelApp:WorkBooks:Open( cDirDestino + cFile )
						oExcelApp:SetVisible(.T.)
						oExcelApp:Destroy()
					Else
						MsgAlert( 'O aplicativo Microsoft Excel não está instalado neste equipamento, verifique.', cCadastro )
					Endif
				Endif
			Else
				MsgAlert( 'Não foi possível copiar o arquivo do servidor Protheus para o diretório que você selecionou.', cCadastro )
			Endif
		Else
			MsgAlert( 'Não foi possível copiar o arquivo do servidor Protheus para o diretório que você selecionou.', cCadastro )
		Endif
	Else
		MsgAlert( 'Não foi gerado o arquivo com os dados exportados.', cCadastro )
	Endif
Return

//------------------------------------------------------------------------
// Rotina | SDK12Item  | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para processar os itens dos documentos fiscais.
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12Item( cTRB )
	Local nE := 0
	Local nI := 0
	Local nP := 0
	Local nDado := 0	
	Local cDado := ''
	
	// Posicionar nos itens do documento fiscal.
	SD2->( dbSetOrder( 3 ) )
	SD2->( dbSeek( (cTRB)->( F2_FILIAL + F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA ) ) )
	// Fazer enquanto a chave do registro for verdade.
	While .NOT. SD2->( EOF() ) .AND. ;
		SD2->D2_FILIAL  == (cTRB)->F2_FILIAL  .AND. ;
		SD2->D2_DOC     == (cTRB)->F2_DOC     .AND. ;
		SD2->D2_SERIE   == (cTRB)->F2_SERIE   .AND. ;
		SD2->D2_CLIENTE == (cTRB)->F2_CLIENTE .AND. ;
		SD2->D2_LOJA    == (cTRB)->F2_LOJA
		
		// Considerar o parâmetro centro de custo de/até.
		If SD2->&( mv_par12 )
			// Analisar se é preciso adicionar mais elementos no vetor.
			nE++
			If nE > Len( aDADOS )
				AAdd( aDADOS, Array( Len( aX3_CAMPO ) ) )
				nE := Len( aDADOS )
				// Copiar os dados da linha anterior.
				For nI := 1 To 10
					aDADOS[ nE, nI ] := aDADOS[ nE-1, nI ]
				Next nI			
			Endif
			// Alimentar o vetor com os dados dos itens da NF.
			For nI := nColE1+1 To nColD2
				If aX3_CAMPO[ nI ] == 'B1_DESC'
					nP := ASCan( aB1_DESC, {|p| p[ 1 ] == SD2->D2_COD } )
					If nP == 0
						cDado := Posicione( 'SB1', 1, xFilial( 'SB1' ) + SD2->D2_COD, 'B1_DESC' )
						AAdd( aB1_DESC, { SD2->D2_COD, cDado } )
					Else
						cDado := aB1_DESC[ nP, 2 ]
					Endif
				ElseIf aX3_CAMPO[ nI ] == 'DESCCFOP'
					cDado := Posicione( 'SX5', 1, xFilial( 'SX5' ) + '13' + SD2->D2_CF, 'X5_DESCRI' )
				Else			
					// Avaliar o tipo do dado e converter.
					If aX3_TIPO[ nI ] == 'D'
						cDado := Dtoc( &( 'SD2' + '->' + aX3_CAMPO[ nI ] ) )
					Elseif aX3_TIPO[ nI ] == 'N'
						nDado := &( 'SD2' + '->' + aX3_CAMPO[ nI ] )
					Elseif aX3_TIPO[ nI ] == 'C'
						cDado := &( 'SD2' + '->' + aX3_CAMPO[ nI ] )
					Endif
				Endif
				// Atribuir o dado ao vetor.
				If aX3_TIPO[ nI ] == 'N'
					aDADOS[ nE, nI ] := nDado
				Else
					aDADOS[ nE, nI ] := cDado 
				Endif
			Next nI
		Endif
		SD2->( dbSkip() )
	End
Return
//------------------------------------------------------------------------
// Rotina | SDK12Titulo| Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para processar os títulos dos documentos fiscais.
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12Titulo( cTRB, lCTE )
	Local nI := 0
	Local nE := 0
	Local nDado := 0
	Local nValorPCC := 0
	Local nAbatim := 0
	Local cDado := ''
	Local bWhile := {|| NIL }
	
	//Posicionar nos títulos relativo ao documento fiscal ou documento de transporte.
	If lCTE
		DT6->( dbSetOrder( 1 ) )
		DT6->( dbSeek( xFilial( 'DT6' ) + (cTRB)->F2_FILIAL + (cTRB)->F2_DOC + (cTRB)->F2_SERIE ) )
		
		SE1->( dbSetOrder( 2 ) )
		SE1->( dbSeek( DT6->( DT6_FILDOC + DT6_CLIREM + DT6_LOJREM + DT6_PREFIX + DT6_NUM ) ) )
		
		bWhile := {|| SE1->E1_FILIAL  == DT6->DT6_FILDOC .AND. ;
			           SE1->E1_CLIENTE == DT6->DT6_CLIREM .AND. ;
			           SE1->E1_LOJA    == DT6->DT6_LOJREM .AND. ;
			           SE1->E1_PREFIXO == DT6->DT6_PREFIX .AND. ;
			           SE1->E1_NUM     == DT6->DT6_NUM }
	Else
		SE1->( dbSetOrder( 2 ) )
		SE1->( dbSeek( (cTRB)->( F2_FILIAL + F2_CLIENTE + F2_LOJA + F2_PREFIXO + F2_DOC ) ) )
		bWhile := {|| SE1->E1_FILIAL  == (cTRB)->F2_FILIAL  .AND.;
		              SE1->E1_CLIENTE == (cTRB)->F2_CLIENTE .AND.;
		              SE1->E1_LOJA    == (cTRB)->F2_LOJA    .AND.;
		              SE1->E1_PREFIXO == (cTRB)->F2_PREFIXO .AND.;
		              SE1->E1_NUM     == (cTRB)->F2_DOC }
	Endif
	//----------------------------------
	// Ler enquanto a chave for verdade.
	While .NOT. SE1->( EOF() ) .AND. Eval( bWhile )
		//--------------------------------
		// Considerar o vencimento de/até.
		If ( SE1->E1_VENCTO >= mv_par09 .AND. SE1->E1_VENCTO <= mv_par10 )
			//-----------------------------------------------------------------------------------------------------
			// O título é de retenção, abatimento, provisório, taxa pagamento antecipado ou recebimento antecipado.
			If SE1->E1_TIPO $ ( MVABATIM + '|' + MV_CRNEG + '|' + MVRECANT + '|' + MVPROVIS + '|' + MVTAXA + '|' + MVTXA + '|' + MV_CPNEG )
				//---------------------------------------------------------------------
				// Se for para não considerar estes tipos, ignorar e ir para o próximo.
				If mv_par13 == 1
					SE1->( dbSkip() )
					Loop
				Endif
		   Endif
		   //---------------------------------------------------------
			// Analisar se é preciso adicionar mais elementos no vetor.
			nE++
			If nE > Len( aDADOS )
				AAdd( aDADOS, Array( Len( aX3_CAMPO ) ) )
				nE := Len( aDADOS )
				//-----------------------------------
				// Copiar os dados da linha anterior.
				For nI := 1 To 10
					aDADOS[ nE, nI ] := aDADOS[ nE-1, nI ]
				Next nI			
			Endif
			//------------------------------------------------
			// Alimentar o vetor com os dados dos itens da NF.
			For nI := nCOLF2+1 To nCOLE1
				//--------------------------------------------------------------------------
				// Para o campo saldo o valor deve ser avaliado utilizando a função padrão.
				If aX3_CAMPO[ nI ] == 'E1_SALDO'
					SDK12Saldo( @aDADOS, nE, nI )
				Elseif aX3_CAMPO[ nI ] == 'E1_BAIXA'
					If SE1->E1_STATUS == 'B'
						aDADOS[ nE, nI ] := SE1->E1_BAIXA
				 	Else
				 		aDADOS[ nE, nI ] := ''
				 	Endif
				Else
					//--------------------------------------------
					// Verificar se o campo em questão é auxiliar.
					nP := AScan( aCPO_AUX, {|p| p[ 1 ] == aX3_CAMPO[ nI ] } )
					If nP == 0
						// Não sendo alimentar o dado diretamente.
						If aX3_TIPO[ nI ] == 'D'
							cDado := Dtoc( &( 'SE1' + '->' + aX3_CAMPO[ nI ] ) )
						Elseif aX3_TIPO[ nI ] == 'N'
							nDado := &( 'SE1' + '->' + aX3_CAMPO[ nI ] )
						Elseif aX3_TIPO[ nI ] == 'C'
							cDado := &( 'SE1' + '->' + aX3_CAMPO[ nI ] )
						Endif
						If aX3_TIPO[ nI ] == 'N'
							aDADOS[ nE, nI ] := nDado
						Else
							aDADOS[ nE, nI ] := cDado 
						Endif
					Else
						//------------------------------------------------------
						// Verificar se está atrasado e calcular dias em atraso.
						If dDataBase >= SE1->E1_VENCREA .And. SE1->E1_SALDO > 0.00
							nDado := dDataBase - Iif( dDataBase == SE1->E1_VENCREA, SE1->E1_VENCREA, SE1->E1_VENCTO )
						Else
							nDado := 0
						Endif
						aDADOS[ nE, nI ] := nDado
					Endif
				Endif
			Next nI
		Endif
		SE1->( dbSkip() )
	End
Return

//------------------------------------------------------------------------
// Rotina | SDK12Saldo | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para calcular o saldo do título no atual momento.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12Saldo( aDADOS, nE, nI )
	Local nSaldo := 0
	Local nAbatim := 0
	Local nDescFin := 0
	Local nJuros := 0
	
	If SE1->E1_SALDO == 0
   	nSaldo := SE1->E1_VALOR
	Else
	   nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,1,NIL,NIL,SE1->E1_LOJA,NIL,SE1->E1_TXMOEDA )
	Endif
	
	//Desconto Financeiro e Abatimento
	If .NOT. (SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG)
		//Abatimento
		nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",SE1->E1_MOEDA,,SE1->E1_CLIENTE,SE1->E1_LOJA)
		//Desconto Financeiro
		If SE1->E1_VENCREA >= dDataBase .AND. SE1->E1_SALDO > 0
			nDescFin := FaDescFin("SE1",dDataBase,SE1->E1_SALDO-nAbatim,SE1->E1_MOEDA)
		Endif
		// Se o Saldo ja estiver Zero, nao calcular os juros.
		If SE1->E1_SALDO > 0
			nJuros := fa070Juros(1,nSaldo)
		Endif
	Endif

	nSaldo := SE1->E1_SALDO + SE1->E1_SDACRES - SE1->E1_SDDECRE + nJuros - IIf( SE1->E1_SALDO > 0, nAbatim,0 ) - nDescFin
	
	aDADOS[ nE, nI ] := nSaldo
Return

//------------------------------------------------------------------------
// Rotina | SumAbatPCC | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para somar os abatimentos do PIS/COFINS/CSLL para
//        | calcular o saldo correto.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SumAbatPCC( cE1_FILIAL, cPrefixo, cNumero, cParcela, dDataRef, cCodCli, cLoja, nMoeda )
	Local cAlias := Alias()
	Local nOrdem := IndexOrd()
	Local cQuery := ''
	Local nTotPcc := 0
	cQryAlias := GetNextAlias()
	cQuery := " SELECT E1_VALOR, E1_TXMOEDA, E1_MOEDA, E1_TITPAI "
	cQuery += " FROM   "+RetSqlName("SE1")+" SE1 "
	cQuery += " WHERE  E1_FILIAL = '"+cE1_FILIAL+"' "
	cQuery += "        AND E1_PREFIXO = '"+cPrefixo+"' "
	cQuery += "        AND E1_NUM = '"+cNumero+"' "
	cQuery += "        AND E1_CLIENTE = '"+cCodCli+"' "
	cQuery += "        AND E1_LOJA = '"+cLoja+"' "
	cQuery += "        AND E1_TIPO IN ('PIS','COF','CSL') "
	cQuery += "        AND E1_EMISSAO <= '"+Dtos(dDataRef)+"' "
	cQuery += "        AND SE1.D_E_L_E_T_ = ' ' "
	dbUseArea( .T., 'TOPCONN', TCGenQry(,,cQuery), cQryAlias , .F., .T.)
	While (cQryAlias)->( .NOT. EOF() )
		// Verifica se o Titulo PAI e um RA e nao abate o PCC
		If FTITRAPAI( (cQryAlias)->E1_TITPAI ) 
			nTotPcc += xMoeda( (cQryAlias)->E1_VALOR, (cQryAlias)->E1_MOEDA, nMoeda, dDataRef, , (cQryAlias)->E1_TXMOEDA )
		Endif
		(cQryAlias)->( dbSkip() )
	End
	(cQryAlias)->( dbCloseArea() )
	dbSelectArea( cAlias )
	dbSetOrder( nOrdem )
Return( nTotPcc )

//------------------------------------------------------------------------
// Rotina | FTITRAPAI  | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para controla o PIS COFINS e CSLL na RA.
//        | 1 = Controla retenção de impostos no RA.
//        | 2 = Não controla retenção de impostos no RA (default).
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function FTITRAPAI( cTITPAI )
	Local aArea    := GetArea()
	Local lRet     := .T.
	Local cTipo    := ''
	Local lRaRtImp := Iif( FindFunction( 'FRaRtImp' ), FRaRtImp(), .F. )
	If .NOT. Empty( cTITPAI ) .And. lRaRtImp
		cTipo := SubStr( cTITPAI, ( 1 + nTamPref + nTamNum + nTamParc ), nTamTipo )
		// Titulo pai e um RA?
		If cTipo $ MVRECANT 
			lRet := .F.
		Endif
	Endif
	RestArea( aArea )
Return( lRet )

//------------------------------------------------------------------------
// Rotina | SDK12CliAbt | Autor | João Miguel Gonçalves  | Data | 09/06/14
//------------------------------------------------------------------------
// Descr. | Verifica os titulos que possuem qualquer tipo de abatimento, 
//        | para evitar chamada da SumAbat sem necessidade.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12CliAbt()
	Local cQuery := ''
	cQuery := "SELECT SE1.E1_CLIENTE,"
	cQuery += "       SE1.E1_LOJA "
	cQuery += "FROM  " + RetSQLName( "SE1" ) + " SE1 "
	cQuery += "WHERE  SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
	cQuery += "       AND SE1.E1_TIPO LIKE '%-' "
	cQuery += "       AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += "GROUP  BY SE1.E1_CLIENTE, SE1.E1_LOJA "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., 'TOPCONN', TcGenQry(,, cQuery ), 'TRBABT', .T., .T. )
	While TRBABT->( .NOT. EOF() )
		AAdd( aCliAbt, TRBABT->( E1_CLIENTE + E1_LOJA ) )
		TRBABT->( dbSkip() )
	End
	dbSelectArea( "SE1" )
	TRBABT->( dbCloseArea() )
Return

//------------------------------------------------------------------------
// Rotina | SDK12Perg  | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para criar o grupo de perguntas SX1.
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK12Perg( cX1_GRUPO )
	Local aP := {}
	Local i := 0
	Local cSeq
	Local cMvCh
	Local cMvPar
	Local aHelp := {}
	Local nSizeFil := 0
	
	nSizeFil   := Iif( FindFunction( 'FWSizeFilial' ), FWSizeFilial(), 2 )
	cX1_GRUPO  := PadR( cX1_GRUPO, Len( SX1->X1_GRUPO ) )
	
	// [1] --> texto da pergunta
	// [2] --> tipo do dado
	// [3] --> tamanho
	// [4] --> decimal
	// [5] --> objeto G=get ou C=choice
	// [6] --> validacao
	// [7] --> F3
	// [8] --> definicao 1
	// [9] --> definicao 2
	// [10] -> definicao 3
	// [11] -> definicao 4
	// [12] -> definicao 5
	// [13] -> Pre-seleção 
	
	AAdd( aP, { 'Filial de'                 ,'C',nSizeFil          ,0,'G',''                    ,'SM0_01' ,'','','','','',''})
	AAdd( aP, { 'Filial ate'                ,'C',nSizeFil          ,0,'G','(mv_par02>=mv_par01)','SM0_01' ,'','','','','',''})	
	AAdd( aP, { 'A partir da NF'            ,'C',Len(SF2->F2_DOC)  ,0,'G',''                    ,'SF2'    ,'','','','','',''})
	AAdd( aP, { 'Ate a NF'                  ,'C',Len(SF2->F2_DOC)  ,0,'G','(mv_par04>=mv_par03)','SF2'    ,'','','','','',''})	
	AAdd( aP, { 'Serie da NF de'            ,'C',Len(SF2->F2_SERIE),0,'G',''                    ,''       ,'','','','','',''})
	AAdd( aP, { 'Serie da NF ate'           ,'C',Len(SF2->F2_SERIE),0,'G','(mv_par06>=mv_par05)',''       ,'','','','','',''})	
	AAdd( aP, { 'Emissao de'                ,'D',8                 ,0,'G',''                    ,''       ,'','','','','',''})
	AAdd( aP, { 'Emissao ate'               ,'D',8                 ,0,'G','(mv_par08>=mv_par07)',''       ,'','','','','',''})	
	AAdd( aP, { 'Vencimento de'             ,'D',8                 ,0,'G',''                    ,''       ,'','','','','',''})
	AAdd( aP, { 'Vencimento ate'            ,'D',8                 ,0,'G','(mv_par10>=mv_par09)',''       ,'','','','','',''})
	AAdd( aP, { 'Cliente'                   ,'C',99                ,0,'R',''                    ,'SA1'    ,'','','','','','F2_CLIENTE'})
	AAdd( aP, { 'Centro de custo'           ,'C',99                ,0,'R',''                    ,'CTT'    ,'','','','','','D2_CCUSTO' })
	AAdd( aP, { 'Titulos de retencao'       ,'N',1                 ,0,'C',''                    ,''       ,'Nao considerar','Considerar','','','',''})
	AAdd( aP, { 'Quais series CTE c/ fatura','C',99                ,0,'G',''                    ,''       ,'','','','','',''})
	AAdd( aP, { 'Onde salvar o arquivo'     ,'C',99                ,0,'G',''                    ,'SDKPATH','','','','','',''})
	
	AAdd( aHelp, { 'Informe a partir da filial que quer'     ,'processar.'})
	AAdd( aHelp, { 'Informe até qual filial quer processar.' ,''})
	AAdd( aHelp, { 'Informe a partir do documento fiscal'    ,'quer processar.'})
	AAdd( aHelp, { 'Informe até qual documento quer proces-' ,'sar.'})
	AAdd( aHelp, { 'Informe a partir do da série da nota'    ,'fiscal quer processar.'})
	AAdd( aHelp, { 'Informe até qual serie da nota fiscal'   ,'quer processar.'})
	AAdd( aHelp, { 'Informe a partir da data de emissão'     ,'quer processar.'})
	AAdd( aHelp, { 'Informe até qual data de emissão quer'   ,'processar.'})
	AAdd( aHelp, { 'Informe a partir do vencimento quer pro-','cessar.'})
	AAdd( aHelp, { 'Informe até qual vencimento quer proces-','sar.'})
	AAdd( aHelp, { 'Informe o cliente ou deixe em branco'    ,'para todos.'})
	AAdd( aHelp, { 'Informe o centro de custo ou deixe em'   ,'branco para todos.'})
	AAdd( aHelp, { 'Considerar na extração de dados os'      ,'títulos de retenção, somente para       ','conferência?'})
	AAdd( aHelp, { 'Informe a(s) série(s) de CTE com fatura' ,'para considerar no processamento. Separe','as séries utilizando o caractere barra',' (/).'})
	AAdd( aHelp, { 'Informe onde salvar a planilha após o'   ,'processamento.'})
	//              1234567890123456789012345678901234567890   1234567890123456789012345678901234567890   1234567890123456789012345678901234567890
	//              0        1         2         3         4   0        1         2         3         4   0        1         2         3         4
	For i:=1 To Len(aP)
		cSeq   := StrZero(i,2,0)
		cMvPar := 'mv_par'+cSeq
		cMvCh  := 'mv_ch'+IIF(i<=9,Chr(i+48),Chr(i+87))
		
		PutSx1(cX1_GRUPO,;			  // cGrupo
		cSeq,;							  // cOrdem
		aP[i,1],aP[i,1],aP[i,1],;	  // cPergunt,cPerSpa,cPerEng
		cMvCh,;							  // cVar
		aP[i,2],;						  // cTipo
		aP[i,3],;						  // nTamanho
		aP[i,4],;						  // nDecimal
		0,;								  // nPresel
		aP[i,5],;						  // cGSC
		aP[i,6],;						  // cValid
		aP[i,7],;						  // cF3
		'',;								  // cGrpSxg
		'',;								  // cPyme
		cMvPar,;							  // cVar01
		aP[i,8],aP[i,8],aP[i,8],;	  // cDef01,cDefSpa1,cDefEng1
		aP[i,13],;						  // cCnt01
		aP[i,9],aP[i,9],aP[i,9],;	  // cDef02,cDefSpa2,cDefEng2
		aP[i,10],aP[i,10],aP[i,10],; // cDef03,cDefSpa3,cDefEng3
		aP[i,11],aP[i,11],aP[i,11],; // cDef04,cDefSpa4,cDefEng4
		aP[i,12],aP[i,12],aP[i,12],; // cDef05,cDefSpa5,cDefEng5
		aHelp[i],{},{},;  			  // aHelpPor,aHelpEng,aHelpSpa
		'')								  // cHelp
	Next i
Return
//------------------------------------------------------------------------
// Rotina | SDKGetDF   | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para criar a consulta padrão SXB específica.
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDKGetDF( cXB_ALIAS )
	Local aDados := {}
	Local aCpoXB := {}
	Local nI := 0
	Local nJ := 0
	
	AAdd( aDados, { cXB_ALIAS, '1', '01', 'RE', 'Pasta para salvar arquivos', 'Pasta para salvar arquivos', 'Pasta para salvar arquivos', 'SA1'         ,''})
	AAdd( aDados, { cXB_ALIAS, '2', '01', '01', 'Codigo'                    , 'Codigo'                    , 'Codigo'                    , 'U_SDKGFile()',''})
	AAdd( aDados, { cXB_ALIAS, '5', '01', ''  , ''                          , ''                          , ''                          , 'U_SDKRPath()',''})
	
	aCpoXB := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}
	
	SXB->(dbSetOrder(1))
	For nI := 1 To Len( aDados )
		If !SXB->(dbSeek(aDados[nI,1]+aDados[nI,2]+aDados[nI,3]+aDados[nI,4]))
			SXB->(RecLock('SXB',.T.))
			For nJ := 1 To Len( aDados[nI] )
				SXB->(FieldPut(FieldPos(aCpoXB[nJ]),aDados[nI,nJ]))
			Next nJ
			SXB->(MsUnLock())
		Endif
	Next nI
Return
// Variável STATIC para as funcionalidades abaixo.
STATIC cSDKRetPath := ''
//------------------------------------------------------------------------
// Rotina | SDKGFile   | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para executar a função cGetFile acionado pela consulta
//        | padrão SXB.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDKGFile()
	cSDKRetPath := cGetFile(,'Informe a pasta onde salvar',,,.F.,16+128)
Return( .T. )
//------------------------------------------------------------------------
// Rotina | SDKRPath   | Autor | João Miguel Gonçalves | Data | 09/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para retornar o path conforme seleção do usuário.
//        | 
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDKRPath()
Return( cSDKRetPath )
#Include "PROTHEUS.CH"

/*/
Browse com os resultados das provas dos funcionarios e chefias.
Emite relatorio individual das provas feitas.
Emite relatorio analitico com percentuais, consolidado.
/*/

User Function IPS068

	Private cCadastro := "Teste Demissional"
	
	Private aRotina := { { "Pesquisar     ",   "AxPesqui", 0, 1 } ,;
			             { "Visualizar    ",   "AxVisual", 0, 2 } ,;
			             { "Prova Funcion.", "U_IPS068R1", 0, 3 } ,;
			             { "Prova Chefia  ", "U_IPS068R1", 0, 4 } ,;
			             { "Media Geral   ", "U_IPS068R2", 0, 5 } ,;
			             { "Legenda       ", "U_IPS67Leg", 0, 5 } }

	Private cDelFunc := ".T."

/*	AcessaPerg("IPS068")
	Set Key VK_F12 To IpsPerg()
	Pergunte("IPS068",.F.)
*/
	dbSelectArea("ZZG")
	dbSetOrder(1)
	
	mBrowse( 6,1,22,75,"ZZG",,,,,,U_IPS67Leg() )
//	Set Key VK_F12 To

Return

/* Relatorio demonstrativo individual de avaliacoes */
User Function IPS068R1( cAlias, nReg, nOpcx )

	Local cDesc1   := "Impressao do teste demissional."
	Local cDesc2   := ""
	Local cDesc3   := ""
	Local cPict    := ""
	Local imprime      := .T.
	Local aOrd := {}

	Private nLin 		:= 80
	Private Cabec1      := "Informacoes do Avaliado"
	Private Cabec2      := ""
	Private titulo      := "Avaliacao Demissional"
	Private nMax	    := 58 // Maximo de linhas suportada pelo relatorio
	Private lEnd        := .F.
	Private lAbortPrint := .F.
	Private CbTxt       := ""
	Private limite      := 130
	Private tamanho     := "M"
	Private nomeprog    := "IPS068" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo       := 18
	Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
	Private nLastKey    := 0
	Private cbtxt       := Space(10)
	Private cbcont      := 00
	Private CONTFL      := 01
	Private m_pag       := 01
	Private wnrel       := "IPS068" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString 	:= "ZZH"
	Private nOpc 		:= nOpcx
	
	If( nOpc == 3 )	// Realizada por Funcionario
		If( ZZG->ZZG_STATUS $ "0/2" )
			MsgAlert( "O Funcionario ainda nao executou este teste." )
			Return .F.
		EndIf
	Elseif( nOpc == 4 )	// Realizada por Chefia
		If( ZZG->ZZG_STATUS $ "0/1" )
			MsgAlert( "A chefia ainda nao executou este teste." )
			Return .F.
		EndIf
	EndIf

	wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
	Endif

	SetDefault( aReturn, cString )
	
	If( nLastKey == 27 )
	   Return
	Endif
	
	nTipo := If( aReturn[ 4 ] == 1, 15, 18 )
	RptStatus( { || RunReport( Cabec1, Cabec2, Titulo, nLin ) },Titulo )

Return

/*/
Programa principal do relatorio
/*/
Static Function RunReport( Cabec1, Cabec2, Titulo, nLin )

	TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Tipo: " + Iif( nOpc == 3, "Funcionario", "Chefia" ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Funcionario: " + ZZG->ZZG_MAT + " - " + Posicione("SRA", 1, xFilial("SRA")+ZZG->ZZG_MAT, "RA_NOME" ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Cargo: " + AllTrim( ZZG->ZZG_FUNCAO ) + " - " + Posicione("SRJ", 1, xFilial("SRJ")+ZZG->ZZG_FUNCAO, "RJ_DESC" ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Setor de Trabalho: " + AllTrim( ZZG->ZZG_CC ) + " - " + Posicione("CTT", 1, xFilial("CTT")+ZZG->ZZG_CC, "CTT_DESC01" ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Chefia Imaediata: " + ZZG->ZZG_CHEFIA + " - " + Posicione("SRA", 1, xFilial("SRA")+ZZG->ZZG_CHEFIA, "RA_NOME" ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Admissao: " + DtoC( Posicione("SRA", 1, xFilial("SRA")+ZZG->ZZG_MAT, "RA_ADMISSA" ) )
	@nLin, 26 PSAY "Demissao: " + DtoC( ZZG->ZZG_DEMISS ); TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 00 PSay __PrtFatLine()
 
	dbSelectArea("ZZH")
	dbGoTop()
	Do While !ZZH->( EoF() )
	
		If( ZZH->ZZH_ATIVO == '2' )
			ZZH->( dbSkip() )
			Loop
		EndIf
		
		TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
		@nLin, 02 PSAY "Questao: " + ZZH->ZZH_QUEST + " - " + ZZH->ZZH_DESC
		TkIncLine(@nLin, 2, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)

		cQuery := "SELECT * FROM "+ RetSqlName("ZZJ")
		cQuery += " WHERE ZZJ_MAT    = '"+ ZZG->ZZG_MAT +"' "
		cQuery += " AND   ZZJ_CHEFIA = '"+ ZZG->ZZG_CHEFIA +"' "
		cQuery += " AND   ZZJ_TIPOFC = '"+ Iif( nOpc == 3, 'F', 'C' ) +"' "
		cQuery += " AND   ZZJ_CODQST = '"+ ZZH->ZZH_QUEST +"' "
		cQuery += " AND   D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY ZZJ_CODQST, ZZJ_CODALT "
				
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"ZZJTMP",.T.,.T.)	

		If( ZZJTMP->ZZJ_TIPO $ "12" )
			Do While !ZZJTMP->( EoF() )
				@nLin, 05 PSAY "(" + Iif( ZZJTMP->ZZJ_RESP == '2', 'X', ' ' ) + ") " + ZZJTMP->ZZJ_CODALT + " " + Posicione("ZZI", 1, xFilial("ZZI")+ZZJTMP->ZZJ_CODQST+ZZJTMP->ZZJ_CODALT, "ZZI->ZZI_DESC")
				TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
				ZZJTMP->( dbSkip() )
			EndDo
		Else
			aArea := GetArea()
			dbSelectArea("ZZJ")
			dbGoTo( ZZJTMP->R_E_C_N_O_ )

			cMemo := AllTrim(ZZJ->ZZJ_MRESP)
			For nMM := 1 to Len(cMemo) Step 105
				cLinha := SubStr(cMemo, nMM, 105)
				@nLin, 05 PSay cLinha
				TkIncLine(@nLin, 1, nMax, titulo, Cabec1, Cabec2, nomeprog, tamanho)
			Next
			RestArea( aArea )

		EndIf
		
		ZZJTMP->( dbCloseArea() )
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		EndIf

		ZZH->( dbSkip() )
	EndDo
	
	SET DEVICE TO SCREEN
	If aReturn[5]==1
	   dbCommitAll()
	   SET PRINTER TO
	   OurSpool(wnrel)
	EndIf
	
	MS_FLUSH()

Return

/*/
Impressao de relatorio analitico de entrevistas de desligamento
/*/

User Function IPS068R2

	Local cDesc1	:= "Relatorio Analitico de Entrevistas de Desligamento "
	Local cDesc2	:= ""
	Local cDesc3	:= ""
	Local cPict		:= ""
	Local imprime	:= .T.
	Local aOrd		:= {}

	Private nLin		:= 80
	Private Cabec1		:= "  Pergunta"
	Private Cabec2		:= "     Alternativas                                                               Total Item                  % Item "
	Private titulo		:= "Relatorio Analitico de Entrevistas de Desligamento"
	Private lEnd        := .F.
	Private lAbortPrint := .F.
	Private CbTxt       := ""
	Private limite      := 132
	Private tamanho     := "M"
	Private nomeprog    := "IPS068R2"
	Private nTipo       := 18
	Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
	Private nLastKey    := 0
	Private cPerg       := PADR("IPS068",10)
	Private cbtxt       := Space(10)
	Private cbcont      := 00
	Private CONTFL      := 01
	Private m_pag       := 01
	Private wnrel       := "IPS068R2"

	Perg068( cPerg )
	Pergunte( cPerg, .F. )

	wnrel := SetPrint("ZZG",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

	If( nLastKey == 27 )
		Return
	Endif

	SetDefault( aReturn, "ZZG" )

	If( nLastKey == 27 )
		Return
	Endif

	nTipo := Iif( aReturn[ 4 ] == 1, 15, 18 )

	RptStatus( { || VerAnalitico( Cabec1, Cabec2, Titulo, nLin ) }, Titulo )

Return( .T. )

/*/
Programa principal
/*/

Static Function VerAnalitico(Cabec1,Cabec2,Titulo,nLin)

	Private _aMat := {}
	Private _aResp := {}
	Private _aTemp := { 0, 0, 0, 0, 0 }

//	cQuery := "SELECT ZZG_DEMISS, ZZJ_MAT, ZZJ_CODQST, ZZJ_CODALT, ZZJ_TIPO, ZZJ_RESP, ZZJ_TIPOFC, ZZJ_MRESP "
	cQuery := "SELECT * "
	cQuery += " FROM "+ RetSqlName("ZZG") +" ZZG, " + RetSqlName("ZZJ") + " ZZJ"
	cQuery += " WHERE ZZG.D_E_L_E_T_ <> '*' "
	cQuery += " AND   ZZJ.D_E_L_E_T_ <> '*' "
	cQuery += " AND ZZJ_FILIAL BETWEEN '" + mv_par01         + "' AND '" + mv_par02         + "' "
	cQuery += " AND ZZG_DEMISS BETWEEN '" + DtoS( mv_par03 ) + "' AND '" + DtoS( mv_par04 ) + "' "
	cQuery += " AND ZZG_CC BETWEEN     '" + mv_par05         + "' AND '" + mv_par06         + "' "
	cQuery += " AND ZZJ_MAT BETWEEN    '" + mv_par07         + "' AND '" + mv_par08         + "' "
	cQuery += " AND ZZG_FUNCAO BETWEEN '" + mv_par09         + "' AND '" + mv_par10         + "' "
	cQuery += " AND ZZJ_FILIAL = ZZG_FILIAL "
	cQuery += " AND ZZJ_MAT = ZZG_MAT "
	cQuery += " AND ZZJ_RESP IN ('2','3') "
	If( mv_par11 <> 3 )
		cQuery += " AND ZZJ_TIPOFC = '"+ Iif( mv_par11 == 1, 'F', 'C' ) +"' "
	EndIf
	cQuery += " ORDER BY ZZJ_CODQST, ZZJ_CODALT, ZZJ_MAT  "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), "TMPZZ" )
	
	MemoWrite( "IPS068.SQL", cQuery )

	TMPZZ->( DbGoTop() )
	Do While !TMPZZ->( Eof() )
		
		_nPos := aScan( _aResp, { |x| x[ 1 ] + x[ 2 ] + x[ 6 ] == TMPZZ->ZZJ_CODQST + TMPZZ->ZZJ_CODALT + TMPZZ->ZZJ_TIPOFC } )

    	If( _nPos == 0 )
    		_nPos := aScan( _aResp, { |x| x[ 1 ] + x[ 2 ] == TMPZZ->ZZJ_CODQST + TMPZZ->ZZJ_CODALT } )
    		If( _nPos == 0 )
	    		aAdd(_aResp,{TMPZZ->ZZJ_CODQST,TMPZZ->ZZJ_CODALT,Iif(!(TMPZZ->ZZJ_RESP$'13'),1,0),TMPZZ->ZZJ_TIPO,TMPZZ->ZZJ_RESP,"",{}})
	    		aAdd(_aResp,{TMPZZ->ZZJ_CODQST,TMPZZ->ZZJ_CODALT,Iif(!(TMPZZ->ZZJ_RESP$'13'),1,0),TMPZZ->ZZJ_TIPO,TMPZZ->ZZJ_RESP,TMPZZ->ZZJ_TIPOFC,{}})
    		Else
    			_nPos := aScan( _aResp, { |x| x[ 1 ] + x[ 2 ] == TMPZZ->ZZJ_CODQST + TMPZZ->ZZJ_CODALT } )
    			If( _nPos != 0 )
					If !( TMPZZ->ZZJ_RESP $ '13' )
						_aResp[ _nPos, 3 ]++
					ElseIf( TMPZZ->ZZJ_RESP == '3' )

						aArea := GetArea()
						dbSelectArea("ZZJ")
						dbGoTo( TMPZZ->R_E_C_N_O_ )

						cMemo := AllTrim(ZZJ->ZZJ_MRESP)
						For nMM := 1 to Len(cMemo) Step 105
							cLinha := SubStr(cMemo, nMM, 105)
							aAdd( _aResp[ _nPos, 7 ], cLinha )
						Next

						RestArea( aArea )

					EndIf
    			EndIf
    		EndIf
		Else
  			_nPos := aScan( _aResp, { |x| x[ 1 ] + x[ 2 ] == TMPZZ->ZZJ_CODQST + TMPZZ->ZZJ_CODALT } )
   			If( _nPos != 0 )
				If		!( TMPZZ->ZZJ_RESP $ '13' )
						_aResp[ _nPos, 3 ]++
				ElseIf	( TMPZZ->ZZJ_RESP == '3' )

						aArea := GetArea()
						dbSelectArea("ZZJ")
						dbGoTo( TMPZZ->R_E_C_N_O_ )
						cMemo := AllTrim(ZZJ->ZZJ_MRESP)
						For nMM := 1 to Len(cMemo) Step 105
							cLinha := SubStr(cMemo, nMM, 105)
							aAdd( _aResp[ _nPos, 7 ], cLinha )
						Next

						RestArea( aArea )

				EndIf
   			EndIf
		EndIf

		_nPos1 := aScan( _aMat, { |x| x[1] == TMPZZ->ZZJ_MAT } )
		If( _nPos1 == 0 )
			aAdd( _aMat, { TMPZZ->ZZJ_MAT, StoD( TMPZZ->ZZG_DEMISS ) } )
		EndIf

		TMPZZ->( dbSkip() )

	EndDo
	
	TMPZZ->( dbCloseArea() )

	// Tempo de trabalho em meses
	For _nI := 1 To Len( _aMat )
		_nTrabalhado := U_Idade( Posicione("SRA", 1, xFilial("SRA") + _aMat[ _nI, 1 ], "RA_ADMISSA" ), _aMat[ _nI, 2 ], .T. )
		Do Case // Seleciono a posicao obedecendo os criterios de tempo trabalhado
			Case _nTrabalhado <= 3;							  _nPos := 1
			Case _nTrabalhado  > 3  .And. _nTrabalhado <= 6;  _nPos := 2
			Case _nTrabalhado  > 6  .And. _nTrabalhado <= 12; _nPos := 3
			Case _nTrabalhado  > 12 .And. _nTrabalhado <= 24; _nPos := 4
			Case _nTrabalhado  > 24; 						  _nPos := 5
		EndCase
	   	_aTemp[ _nPos ]++ // Quantifico por tempo de trabalho
	Next _nI

	ImpAnalitico()

Return( .T. )


Static Function ImpAnalitico()

	Local _cQst := ""
	Local nQtdTot := 0
	
	aSort( _aResp, 2, , { |x, y| ( x[ 1 ] + x[ 2 ] ) < ( y[ 1 ] + y[ 2 ] ) } ) // Ordeno por questao + alternativa

	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)

	cQuestaoAnt := _aResp[1,1]

	For _nCont := 1 To Len( _aResp )

		If( _aResp[ _nCont, 4 ] != '3' )
			If( _cQst != _aResp[ _nCont, 1 ] )
				If( _nCont > 1 )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					@nLin, 05 PSAY "TOTAL DE RESPOSTAS DA QUESTAO: "+ Transform( nQtdTot, "@E 999,999" )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					@nLin, 00 PSAY __PrtThinLine()
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					nQtdTot := 0
				EndIf
				@nLin, 02 PSAY "Questao "+ _aResp[ _nCont, 1 ] +" - "+ Posicione( "ZZH", 1, xFilial("ZZH") + _aResp[ _nCont, 1 ], "ZZH_DESC" )
				TkIncLine(@nLin, 2, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
				_cQst := _aResp[ _nCont, 1 ]
//				Aeval( _aResp, { |x| If( x[ 1 ] == _cQst .And. x[ 4 ] != '3' .And. x[ 5 ] == '2' .And. x[ 6 ] == "", nQtdTot+= x[ 3 ], ) } ) // Total de respostas da questao
				nQtdTot := Conta( _cQst, _aResp2 := aClone( _aResp ) )
				If( _aResp[ _nCont, 6 ] == "" )
					@nLin, 05 PSAY SubStr( _aResp[ _nCont, 2 ] +" - "+ Posicione( "ZZI", 1, xFilial("ZZI") + _aResp[ _nCont, 1 ] + _aResp[ _nCont, 2 ], "ZZI_DESC" ), 1, 40 )
					@nLin, PCol()+38 PSAY Transform( _aResp[ _nCont, 3 ], "@E 999,999" )
					@nLin, PCol()+17 PSAY Transform( ( _aResp[ _nCont, 3 ] / nQtdTot ) * 100, "@E 999.99%" )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
				EndIf
			Else
				If( _aResp[ _nCont, 6 ] == "" )
					@nLin, 05 PSAY SubStr( _aResp[ _nCont, 2 ] +" - "+ Posicione( "ZZI", 1, xFilial("ZZI") + _aResp[ _nCont, 1 ] + _aResp[ _nCont, 2 ], "ZZI_DESC" ), 1, 40 )
					@nLin, PCol()+38 PSAY Transform( _aResp[ _nCont, 3 ], "@E 999,999" )
					@nLin, PCol()+17 PSAY Transform( ( _aResp[ _nCont, 3 ] / nQtdTot ) * 100, "@E 999.99%" )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
				EndIf
			EndIf
		Else
			If( Len( _aResp[ _nCont, 7 ] ) > 0 )
				If( _nCont > 1 )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					@nLin, 05 PSAY "TOTAL DE RESPOSTAS DA QUESTAO: "+ Transform( nQtdTot, "@E 999,999" )
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					@nLin, 00 PSAY __PrtThinLine()
					TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					nQtdTot := 0
				EndIf
				@nLin, 02 PSAY "Questao "+ _aResp[ _nCont, 1 ] +" - "+ Posicione( "ZZH", 1, xFilial("ZZH") + _aResp[ _nCont, 1 ], "ZZH_DESC" )
				TkIncLine(@nLin, 2, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
				For x := 1 To Len( _aResp[ _nCont, 7 ] )
					If( !Empty( _aResp[ _nCont, 7 ][x] ) )
						@nLin, 05 PSAY _aResp[ _nCont, 7 ][x]
						TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
					EndIf
				Next x
			EndIf
		EndIf

	Next _nCont

	@nLin, 00 PSAY __PrtFatLine()
	TkIncLine(@nLin, 2, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 00 PSAY __PrtFatLine()
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Demissões por Período"
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Período                  Quant.       %"
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 00 PSAY __PrtFatLine()
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "[00 - 03) meses        "+ Transform( _aTemp[ 1 ], "@E 999,999" ) + "  " + Transform( ( _aTemp[ 1 ] / Len( _aMat ) ) * 100, "@E 999.99%" )
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "[03 - 06) meses        "+ Transform( _aTemp[ 2 ], "@E 999,999" ) + "  " + Transform( ( _aTemp[ 2 ] / Len( _aMat ) ) * 100, "@E 999.99%" )
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "[06 - 12) meses        "+ Transform( _aTemp[ 3 ], "@E 999,999" ) + "  " + Transform( ( _aTemp[ 3 ] / Len( _aMat ) ) * 100, "@E 999.99%" )
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "[12 - 24) meses        "+ Transform( _aTemp[ 4 ], "@E 999,999" ) + "  " + Transform( ( _aTemp[ 4 ] / Len( _aMat ) ) * 100, "@E 999.99%" )
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Mais de 24 meses       "+ Transform( _aTemp[ 5 ], "@E 999,999" ) + "  " + Transform( ( _aTemp[ 5 ] / Len( _aMat ) ) * 100, "@E 999.99%" )
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 00 PSAY __PrtFatLine()
	TkIncLine(@nLin, 1, 60, titulo, Cabec1, Cabec2, nomeprog, tamanho)
	@nLin, 02 PSAY "Total:                 "+ Transform( Len( _aMat ), "@E 999,999" )+ "  " + Transform( 100, "@E 999.99%" )
	
	SET DEVICE TO SCREEN

	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool( wnrel )
	Endif

	MS_FLUSH()

Return( .T. )

/*
Ajusta as perguntas
*/
Static Function Perg068( _cPerg )

	Local _aArea := GetArea()

	//cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,cVar01,cDef01,cDefSpB1,cDefEng1,cCnt01, cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3, cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp
	PutSx1( _cPerg, "01", "Filial de ?                   ", " ", " ", "mv_ch1", "C", 02, 0, 0, "G", "", "SM0", "", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "02", "Filial Ate ?                  ", " ", " ", "mv_ch2", "C", 02, 0, 0, "G", "", "SM0", "", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "03", "Data de Demissao de ?         ", " ", " ", "mv_ch3", "D", 08, 0, 0, "G", "",    "", "", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "04", "Data de Demissao Ate ?        ", " ", " ", "mv_ch4", "D", 08, 0, 0, "G", "",    "", "", "", "mv_par04", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "05", "Centro de Custo de ?          ", " ", " ", "mv_ch5", "C", 09, 0, 0, "G", "", "CTT", "", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "06", "Centro de Custo Ate ?         ", " ", " ", "mv_ch6", "C", 09, 0, 0, "G", "", "CTT", "", "", "mv_par06", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "07", "Matricula de ?                ", " ", " ", "mv_ch7", "C", 06, 0, 0, "G", "", "SRA", "", "", "mv_par07", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "08", "Matricula Ate ?               ", " ", " ", "mv_ch8", "C", 06, 0, 0, "G", "", "SRA", "", "", "mv_par08", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "09", "Funcao de ?                   ", " ", " ", "mv_ch9", "C", 06, 0, 0, "G", "", "SRJ", "", "", "mv_par09", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "10", "Funcao Ate ?                  ", " ", " ", "mv_chA", "C", 06, 0, 0, "G", "", "SRJ", "", "", "mv_par10", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "11", "Considerar Avalicao ?         ", " ", " ", "mv_chB", "C", 01, 0, 0, "C", "",    "", "", "", "mv_par11", "Funcionario", "", "", "", "Chefia", "", "", "Ambos", "", "", "", "", "", "", "", "", "", "", "")
	
	RestArea( _aArea )

Return


Static Function Conta( cQuestao, aResp )
	
	Local i := _nSoma := 0
	
	For i := 1 To Len( aResp )
		If( aResp[ i, 1 ] == cQuestao .And. aResp[ i, 6 ] == "" .And. aResp[ i, 4 ] != '3' .And. aResp[ i, 5 ] == '2' )
			_nSoma += aResp[ i, 3 ]
		EndIf
	Next i

Return( _nSoma )

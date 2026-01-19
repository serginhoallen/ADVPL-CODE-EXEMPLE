#Include "FileIo.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB910FAT ³ Autor ³Claudio H. Ferreira	     ³ Data ³ 20/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ claudio.henrique@totv.com.br          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de geração de arquivo de retorno da Nota Fidelize          ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ EspecIfico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB910FAT(lAuto,nTpNF)

	Local lEnd     := .F.
	Local oBarra   := nil
	Private cPerg  := PADR("FB910FAT", Len(SX1->X1_GRUPO), " ")

	default lAuto  := .F.
	default nTpNF  := 1


	VALIDPERG( cPerg )

	If !lAuto
		If Pergunte( cPerg, .T. )

			oBarra := MsNewProcess():New( {|lEnd| fProcessa( @oBarra, @lEnd, lAuto ) }, "Processo de Exportação NFs", "Lendo Registros...", .T. )

			oBarra:Activate()

			MsgInfo( "Processo Finalizado!!", "Atenção!" )

		EndIf
	else

		Pergunte( cPerg, .F. )
		MV_PAR01 := SF2->F2_SERIE
		MV_PAR02 := SF2->F2_DOC
		MV_PAR03 := SF2->F2_DOC
		MV_PAR04 := nTpNF

		fProcessa( @oBarra, @lEnd, lAuto )

	endIf
Return


Static Function fProcessa( oBarra, lEnd,lAuto )
	Local cSerie   := MV_PAR01
	Local cNumDe   := MV_PAR02
	Local cNumAte  := MV_PAR03
	Local cCaminho :="\Integracao\Upload\"
	Local cArquivo := ""
	Local cSequen  := ""
	Local cLinha   := ""
	Local nFile    := 0
	Local nI       := 0
	Local nJ       := 0
	Local nCont    := 3
	Local aCabec   := {}
	Local aItens   := {}
	Local cData	   := SubStr(DTOS(MsDate()),1,4) + "-" + SubStr(DTOS(MsDate()),5,2) + "-" + SubStr(DTOS(MsDate()),7,2)

	// Adicionado por Nícolas Chinellato 22/01/2016
	Local nLinhas 	:= 0
	Local nValICMS	:= 0
	Local nICSMRet	:= 0
	Local aAliq		:= {}
	Local cAliq 	:= ""
	Local cQuant	:= ""
	Local cPrcVen 	:= ""
	// -------

	dbSelectArea( "SD2" )
	SD2->( dbSetOrder( 3 ) )

	dbSelectArea( "SE1" )
	SE1->( dbSetOrder( 1 ) )

	dbSelectArea( "SB1" )
	SB1->( dbSetOrder( 1 ) )

	dbSelectArea( "SC5" )
	SC5->( dbSetOrder( 1 ) )

	dbSelectArea( "SC6" )
	SC6->( dbSetOrder( 1 ) )

	dbSelectArea( "SA1" )
	SA1->( dbSetOrder( 1 ) )

	dbSelectArea( "SUB" )
	SUB->( dbSetOrder( 3))

	cQry := " SELECT *	"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SF2") + " SF2 "
	cQry += 	" WHERE SF2.D_E_L_E_T_ <> '*' "
	cQry += 	" AND SF2.F2_FILIAL = '" + XFILIAL("SF2") + "' "
	cQry += 	" AND SF2.F2_DOC  >= '" + MV_PAR02 + "'
	cQry += 	" AND SF2.F2_DOC  <= '" + MV_PAR03 + "'
	cQry += 	" AND SF2.F2_CHVNFE <> '' "



	If !EMPTY(MV_PAR01)
		cQry += 	" AND SF2.F2_SERIE  = '" + MV_PAR01 + "' "
	ENDIf
	cQry += " ORDER BY SF2.F2_DOC "

	MemoWrite("C:\Temp\FB910FAT_Select.txt", cQry)

	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSF2" // Cria uma nova area com o resultado do query

	QRYSF2->(dbgoTop())

	While QRYSF2->(!EOF())

		aCabec := {}
		aItens := {}

		If !lAuto
			oBarra:SetRegua1( 3 )
			oBarra:IncRegua1( "Carregando os registros: " + AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ) )
		endIf

		If lEnd .and.   !lAuto
			If MsgYesNo( "Deseja Cancelar o Processo??", "Cancelamento da exportação" )

				Exit

				Return

			EndIf

		EndIf

		SE1->( MsSeek( xFilial( "SE1" ) + QRYSF2->F2_SERIE + QRYSF2->F2_DOC ))

		SA1->( MsSeek( xFilial("SA1") + QRYSF2->F2_CLIENTE + QRYSF2->F2_LOJA))

		SD2->( MsSeek( xFilial( "SD2" ) + QRYSF2->F2_DOC + QRYSF2->F2_SERIE ))

		SC5->( MsSeek( xFilial( "SC5" ) + SD2->D2_PEDIDO))

		// -- inicio de logica de geracao do arquivo
		if MV_PAR04 == 1
			_cSigla :=  alltrim(FBuscaCPO ("SC5",1,xFilial("SC5") + SD2->D2_PEDIDO,"C5_MSIGLAF"))
			_cNomeArq := "NOTA_" + AllTrim(SC5->C5_MPEDFID) + "_" + AllTrim(SM0->M0_CGC)+ "_"+ _cSigla

			If FBuscaCPO ("SC5",1,xFilial("SC5") + SD2->D2_PEDIDO,"C5_MFIDELI") == "S"

				AADD( aCabec, {"1",;
							   SD2->D2_PEDIDO,;
							   SubStr(DTOS(MsDate()),1,4) + "-" + SubStr(DTOS(MsDate()),5,2) + "-" + SubStr(DTOS(MsDate()),7,2) ,; // Ajuste do formato de hora AAAA-MM-DD
							   time(),;
							   SubStr( QRYSF2->F2_EMISSAO,1,4) + "-" + SubStr( QRYSF2->F2_EMISSAO,5,2) + "-" + SubStr( QRYSF2->F2_EMISSAO,7,2),;
							   SM0->M0_CGC,;
							   _cSigla,; //SIGLA DA INDUSTRIA*******
							   SA1->A1_CGC})

				AADD( aCabec, {	"2",;
								ALLTRIM(QRYSF2->F2_DOC),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_BRICMS, "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_BASEICM, "@E 99999999.99" ) ), ",", "." ),;
								"",; //MODELO DA NOTA FISCAL**********
								ALLTRIM(QRYSF2->F2_SERIE),;
								ALLTRIM(QRYSF2->F2_CHVNFE)})

				AADD( aCabec, {	"3",;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_VALBRUT, "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_DESCONT, "@E 99999999.99" ) ), ",", "." ),;
								"",; //Valor Repasse ICMS ************
								STRTRAN( AllTrim( Transform( QRYSF2->F2_VALMERC, "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_VALIPI , "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_FRETE  , "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( QRYSF2->F2_SEGURO , "@E 99999999.99" ) ), ",", "." )})


				If SD2->( MsSeek( xFilial( "SD2" ) + QRYSF2->F2_DOC + QRYSF2->F2_SERIE ) )
					If !lAuto
						oBarra:IncRegua1( "Carregando os registros: " + AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ) )
					endIf
					
					While !SD2->( EOF() ) .AND. SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE == xFilial( "SD2" ) + QRYSF2->F2_DOC + QRYSF2->F2_SERIE
						
						If !lAuto
							oBarra:SetRegua2( 3 )

							oBarra:IncRegua2( "Carregando os registros: " + AllTrim( SD2->D2_ITEM ) + "/" + AllTrim( SD2->D2_COD ) )
						endIf

						SB1->( MsSeek( xFilial( "SB1" ) + SD2->D2_COD ) )
						SC6->( MsSeek( xFilial( "SC6" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
						//SUB->( MsSeek( xFilial( "SUB" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )

						If Empty(SB1->B1_EDICONV)
							cQuant := SD2->D2_QUANT
							cPrcVen:= SD2->D2_PRCVEN
							//_nQtdTotal := SUB->UB_MQTDF
						Else
							cQuant     := SD2->D2_QUANT  / SB1->B1_EDICONV
							//_nQtdTotal := SUB->UB_MQTDF / SB1->B1_EDICONV
							cPrcVen    := SD2->D2_PRCVEN * SB1->B1_EDICONV
						EndIf

						nPos := -1

						// -- se ja existir o item, apenas complementa dados senao cria novo registro
						if (nPos := aScan(aItens,{|x| x[2] == AllTrim(SB1->B1_CODBAR)})) == 0

							// -- item do documento de saida
							AADD( aItens, { "4",;
											AllTrim(SB1->B1_CODBAR),;
											STRTRAN( AllTrim( Transform( cQuant    		, "@E 99999999"	  )), ",", "." ),;
											STRTRAN( AllTrim( Transform( SD2->D2_DESC	, "@E 99999999.99")), ",", "." ),;
											STRTRAN( AllTrim( Transform( SD2->D2_DESCON	, "@E 99999999.99")), ",", "." ),;
											STRTRAN( AllTrim( Transform( cPrcVen 		, "@E 99999999.99")), ",", "." ),;
											"",;//STRTRAN( AllTrim( Transform( SD2->D2_BASEICM, "@E 99999999.99" ) ), ",", "." ),;
											"",;//BASE ICMS ST
											"",;//STRTRAN( AllTrim( Transform( SD2->D2_PICM, "@E 99999999.99" ) ), ",", "." ),;
											"",;//STRTRAN( AllTrim( Transform( SD2->D2_IPI, "@E 99999999.99" ) ), ",", "." ),;
											"",;
											"",;
											"",;
											Alltrim(SD2->D2_CF),;
											"",;
											"",;
											"",;
											"",;
											"",;
											"",;
											STRTRAN( AllTrim( Transform( SD2->D2_TOTAL, "@E 99999999.99" ) ), ",", "." ),;
											"",;
											"",;
											"",;
											"",;
											""})
						else


							aItens[nPos,3] := STRTRAN( AllTrim( Transform( val(aItens[nPos,3] ) + cQuant,"@E 99999999"	  )), ",", "." )
							aItens[nPos,4] := STRTRAN( AllTrim( Transform( val(aItens[nPos,4] ) + SD2->D2_DESC, "@E 99999999.99")), ",", "." )
							aItens[nPos,5] := STRTRAN( AllTrim( Transform( val(aItens[nPos,5] ) + SD2->D2_DESCON, "@E 99999999.99")), ",", "." )
							aItens[nPos,6] := STRTRAN( AllTrim( Transform( val(aItens[nPos,6] ) + cPrcVen, "@E 99999999.99")), ",", "." )
							aItens[nPos,21]:= STRTRAN( AllTrim( Transform( val(aItens[nPos,21]) + SD2->D2_TOTAL, "@E 99999999.99" ) ), ",", "." )
						endif

						// -- por lote
						AADD( aItens, { "4.1",;
										alltrim(SB1->B1_CODBAR),;
										alltrim(SD2->D2_LOTECTL),;
										STRTRAN( AllTrim( Transform( cQuant, "@E 99999999.99" ) ), ",", "." ),;
										AllTrim(DToS(SD2->D2_DTVALID)) } )



						// Adicionado por Nícolas Chinellato 22/01/2016
						nValICMS += SD2->D2_VALICM
						nICSMRet += SD2->D2_ICMSRET

						If ! (STRTRAN( AllTrim( Transform( SD2->D2_PICM, "@E 99999999.99" ) ), ",", "" ) $ cAliq)
							AADD( aAliq, {	"5",;
											STRTRAN( AllTrim( Transform( SD2->D2_PICM, "@E 99999999.99" ) ), ",", "." ),;
											STRTRAN( AllTrim( Transform( SD2->D2_BASEICM, "@E 99999999.99" ) ), ",", "." ),;
											STRTRAN( AllTrim( Transform( SD2->D2_VALICM, "@E 99999999.99" ) ), ",", "." );
										  } )

							cAliq += STRTRAN( AllTrim( Transform( SD2->D2_PICM, "@E 99999999.99" ) ), ",", "" ) + "|"
						EndIf
						// ----

						If !lAuto
							oBarra:IncRegua2( "Carregando os registros: " + AllTrim( SD2->D2_ITEM ) + "/" + AllTrim( SD2->D2_COD ) )
						else
							//ConOut("Carregando os registros: " + AllTrim( SD2->D2_ITEM ) + "/" + AllTrim( SD2->D2_COD ))
						endIf
						SD2->( dbSkip() )

					End

				EndIf


				// Alterado por Nícolas Chinellato 22/01/2016
				For nI := 1 to Len(aAliq)
					aAdd( aItens , aAliq[nI])
				Next nI


				AADD( aItens, {	"6",;
								STRTRAN( AllTrim( Transform( nValICMS	, "@E 99999999.99" ) ), ",", "." ),;
								STRTRAN( AllTrim( Transform( nICSMRet	, "@E 99999999.99" ) ), ",", "." ),;
								"" } )
				//------

				nLinhas := Len(aCabec) + Len(aItens) + 1

				AADD( aItens, {	"9", cValToChar(nLinhas) } )


				If !lAuto
					oBarra:IncRegua1( "Carregando os registros: " + AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ) )

				else
					//ConOut("Carregando os registros: " +AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ))
				endIf


				If Right( AllTrim( cCaminho ), 1 ) <> "\"

					cCaminho := cCaminho + "\"

				EndIf

				cArquivo := Upper(_cNomeArq) + ".PED"

				nFile := FCREATE( cCaminho + cArquivo, 0, , .F. )

	 			If !lAuto
					oBarra:SetRegua1( 3 )
					oBarra:IncRegua1( "Criando o arquivo" )

					oBarra:SetRegua2( Len( aCabec[1] ) )

				else
					//ConOut("Criando arquivo " )
				endIf

				For nI := 1 To Len( aCabec )

					cLinha := ""

					For nJ := 1 To Len( aCabec[nI] )
						If !lAuto
							oBarra:IncRegua2( "Gravando os dados" )
						else
							//ConOut("Gravando os dados" )
						endIf
						cLinha += aCabec[nI][nJ]+ ";"

					Next nJ

					FWRITE( nFile, cLinha + CRLF )

				Next nI
				If !lAuto
					oBarra:IncRegua1( "Criando o arquivo/itens" )

					oBarra:SetRegua2( Len( aItens ) )

				else
					//ConOut("Criando o arquivo/itens" )
				endIf

				For nI := 1 To Len ( aItens )
					If !lAuto
						oBarra:IncRegua2( "Gravando os dados" )
					endIf
					cLinha := ""

					For nJ := 1 To Len( aItens[nI] )

						cLinha += aItens[nI][nJ]+ ";"

					Next nJ

					FWRITE( nFile, cLinha + CRLF )

				Next nI

				FCLOSE( nFile )
				If !lAuto
					oBarra:IncRegua1( "Fechando o arquivo" )
				endIf
			endIf

		elseif mv_par04 == 2


			_sData := dtos(date())
			_cData := SubStr(_sData,7,2) + SubStr(_sData,5,2) + SubStr(_sData,1,4)
			_sTime := time()
			_cTime := SubStr(_sTime,1,2) + SubStr(_sTime,4,2) + SubStr(_sTime,7,2)

			_cNomeArq := "NOTTDF_"+ allTrim(SM0->M0_CGC) + _cData + _cTime+".TXT"

			if FBuscaCPO ("SC5",1,xFilial("SC5") + SD2->D2_PEDIDO,"C5_MTUDOF") == "S"

				// -- identificacao do arquivo
				AADD( aCabec,{'0',;
					  padr(allTrim("NOTA FISCAL OL"),15),;
				      padr(allTrim(SM0->M0_CGC),15),;
				      padr(allTrim(_cData),8),;
				      padr(allTrim(_cTime),8)})



				_sData := dtos(stod(QRYSF2->F2_EMISSAO))

				_cData := SubStr(_sData,7,2) + SubStr(_sData,5,2) + SubStr(_sData,1,4)

				// -- cabecalho nota fiscal
				AADD( aCabec,{'1',;
						padl(allTrim(SA1->A1_CGC),15,"0"),;
						padl(allTrim(SM0->M0_CGC),15,"0"),;
						padl(allTrim(QRYSF2->F2_DOC),8,"0"),;
						padl(allTrim(SC5->C5_MPEDTD),12,"0"),;
						padl(allTrim(_cData),8,"0"),;
						replicate('0',8),;
						replicate('0',12),;
						replicate('0',44);
						})

				// -- validacoes de itens de nota

				If SD2->( MsSeek( xFilial( "SD2" ) + QRYSF2->F2_DOC + QRYSF2->F2_SERIE ) )
				

					If !lAuto
						oBarra:IncRegua1( "Carregando os registros: " + AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ) )
					endIf

					// -- TOTAL DE ITENS
					nTotItens:= 0
					nQtdTot  := 0
					
					While !SD2->( EOF() ) .AND. SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE == xFilial( "SD2" ) + QRYSF2->F2_DOC + QRYSF2->F2_SERIE
						If !lAuto
							oBarra:SetRegua2( 3 )

							oBarra:IncRegua2( "Carregando os registros: " + AllTrim( SD2->D2_ITEM ) + "/" + AllTrim( SD2->D2_COD ) )
						endIf

						SB1->( MsSeek( xFilial( "SB1" ) + SD2->D2_COD ) )
						SC6->( MsSeek( xFilial( "SC6" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )
						SUB->( MsSeek( xFilial( "SUB" ) + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )

						If Empty(SB1->B1_EDICONV)
							cQuant := SD2->D2_QUANT
							cPrcVen:= SD2->D2_PRCVEN
							_nQtdTotal := SUB->UB_MQTDF 
						Else
							cQuant := SD2->D2_QUANT  / SB1->B1_EDICONV
							cPrcVen:= SD2->D2_PRCVEN * SB1->B1_EDICONV
							_nQtdTotal := SUB->UB_MQTDF / SB1->B1_EDICONV
						EndIf

						AADD( aItens,{'2',;
							 padl(allTrim(SM0->M0_CGC),15,"0"),;
							 padl(allTrim(QRYSF2->F2_DOC),8,"0"),;
							 padl(allTrim(SB1->B1_CODBAR),14,"0"),;
							 padl(allTrim(SC5->C5_MPEDTD) ,12,"0"),;
							 '0',;
							 padl(STRTRAN( AllTrim( Transform( cQuant    		, "@E 99999"	  )), ",", "." ),5,"0"),;
							 padl(STRTRAN( AllTrim( Transform( SD2->D2_DESCON	, "@E 99999")), ",", "." ),5,"0"),;
							 padl(allTrim('0'),3,"0")})

						nQtdTot += cQuant

						nTotItens++
						SD2->( dbSkip() )
					endDo
				endif



				// -- informacoes de treiler
				AADD( aCabec,{'3',;
						padl(allTrim(SM0->M0_CGC),15,"0"),;
						padl(allTrim(QRYSF2->F2_DOC),8,"0"),;
						padl(allTrim(SC5->C5_MPEDTD),12,"0"),;
						padl(STRTRAN( AllTrim( Transform( nTotItens, "@E 99999" )), ",", "." ),5,"0"),;
						padl(STRTRAN( AllTrim( Transform( nQtdTot  , "@E 99999" )), ",", "." ),5,"0")})

			


			endIf
			//u_showArray(aCabec)
			//u_showArray(aItens)

			If !lAuto
				oBarra:IncRegua1( "Carregando os registros: " + AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ) )

			else
				//ConOut("Carregando os registros: " +AllTrim( QRYSF2->F2_DOC ) + "/" + AllTrim( QRYSF2->F2_SERIE ))
			endIf


			If Right( AllTrim( cCaminho ), 1 ) <> "\"

				cCaminho := cCaminho + "\"

			EndIf


			cArquivo := Upper(_cNomeArq)

			nFile := FCREATE( cCaminho + cArquivo, 0, , .F. )

 			If !lAuto
				oBarra:SetRegua1( 3 )
				oBarra:IncRegua1( "Criando o arquivo" )

				if len(aCabec)<>0
					oBarra:SetRegua2( Len( aCabec[1] ) )
				endif
			else
				//ConOut("Criando arquivo " )
			endIf

			// -- imprime dados de cabecalho da nota
			For nI := 1 To Len( aCabec)-1

				cLinha := ""

				For nJ := 1 To Len( aCabec[nI] )
					If !lAuto
						oBarra:IncRegua2( "Gravando os dados" )
					else
						//ConOut("Gravando os dados" )
					endIf
					cLinha += aCabec[nI][nJ]

				Next nJ

				FWRITE( nFile, cLinha + CRLF )

			Next nI

			If !lAuto
				oBarra:IncRegua1( "Criando o arquivo/itens" )

				oBarra:SetRegua2( Len( aItens ) )

			else
				//ConOut("Criando o arquivo/itens" )
			endIf

			// -- imprime dados de itens das notas
			For nI := 1 To Len( aItens )

				cLinha := ""

				For nJ := 1 To Len( aItens[nI] )
					If !lAuto
						oBarra:IncRegua2( "Gravando os dados" )
					else
						//ConOut("Gravando os dados" )
					endIf
					cLinha += aItens[nI][nJ]

				Next nJ

				FWRITE( nFile, cLinha + CRLF )

			Next nI

			cLinha := ""
			if len(aCabec)<>0
				// -- imprime detalhes da nota
				for nZ := 1 to len(aCabec[len(aCabec)])
					If !lAuto
							oBarra:IncRegua2( "Gravando os dados" )
						else
							//ConOut("Gravando os dados" )
						endIf
						cLinha += aCabec[len(aCabec),nZ]

				next nZ
			endif
			FWRITE( nFile, cLinha + CRLF )

			FCLOSE( nFile )
			If !lAuto
				oBarra:IncRegua1( "Fechando o arquivo" )
			endIf

		endif

		// -- fim da logica de impressao

		QRYSF2->( dbSkip() )

	Enddo

	QRYSF2->( dbCloseArea() )
	SD2->( dbCloseArea() )
	SE1->( dbCloseArea() )
	SB1->( dbCloseArea() )
	SC6->( dbCloseArea() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidPerg ³ Autor ³ Claudio H. Ferreira   ³ Data ³04/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VALIDPERG( cPerg )
	Local aArea  := GetArea()
	Local aRegs  := {}
	Local aHelps := {}
	Local nI := 0
	Local nJ := 0
	Local cOrdem := "00"
	Local cOrd := "0"

	cPerg := PADR( cPerg, 10, "" )

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	aHelps = {}
	aRegs = {}

	// Pergunta 0
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	AADD ( aHelps, { cOrdem,;
		{"Informe a série da Nota Fiscal.         ",;
		"                                        ",;
		"                                        "  } } )
	   //1234567890123456789012345678901234567890

	AADD ( aRegs, { cPerg,; //grupo
	cOrdem,;  //ordem
	"Série?",; //PERGUNT Caractere Descrição da pergunta em português
	"",; //PERSPA Caractere Descrição da pergunta em espanhol
	"",; //PERENG Caractere Descrição da pergunta em inglês
	"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
	"C",; //TIPO Caractere Tipo do parâmetro
	TAMSX3( "F2_SERIE" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
	0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
	0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
	"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
	"",; //VALID Caractere Expressão de validação do parâmetro
	"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
	"",; //DEF01 Caractere Descrição da opção 1 do combo em português
	"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
	"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
	"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
	"",; //VAR02 Caractere Não é informado
	"",; //DEF02 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
	"",; //CNT02 Caractere Não é informado
	"",; //VAR03 Caractere Não é informado
	"",; //DEF03 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
	"",; //CNT03 Caractere Não é informado
	"",; //VAR04 Caractere Não é informado
	"",; //DEF04 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
	"",; //CNT04 Caractere Não é informado
	"",; //VAR05 Caractere Não é informado
	"",; //DEF05 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
	"",; //CNT05 Caractere Não é informado
	"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
	"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
	"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
	"",; //HELP Caractere Conteúdo do campo X1_HELP
	""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	// fim pergunta 0

	// Pergunta 1
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	AADD ( aHelps, { cOrdem,;
		{"Informe o Numero da NF inicial.         ",;
		"                                        ",;
		"                                        "  } } )
	   //1234567890123456789012345678901234567890

	AADD ( aRegs, { cPerg,; //grupo
	cOrdem,;  //ordem
	"Nota Fiscal De?",; //PERGUNT Caractere Descrição da pergunta em português
	"",; //PERSPA Caractere Descrição da pergunta em espanhol
	"",; //PERENG Caractere Descrição da pergunta em inglês
	"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
	"C",; //TIPO Caractere Tipo do parâmetro
	TAMSX3( "F2_DOC" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
	0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
	0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
	"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
	"",; //VALID Caractere Expressão de validação do parâmetro
	"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
	"",; //DEF01 Caractere Descrição da opção 1 do combo em português
	"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
	"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
	"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
	"",; //VAR02 Caractere Não é informado
	"",; //DEF02 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
	"",; //CNT02 Caractere Não é informado
	"",; //VAR03 Caractere Não é informado
	"",; //DEF03 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
	"",; //CNT03 Caractere Não é informado
	"",; //VAR04 Caractere Não é informado
	"",; //DEF04 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
	"",; //CNT04 Caractere Não é informado
	"",; //VAR05 Caractere Não é informado
	"",; //DEF05 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
	"",; //CNT05 Caractere Não é informado
	"SF2",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
	"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
	"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
	"",; //HELP Caractere Conteúdo do campo X1_HELP
	""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	// fim pergunta 1

	// Pergunta 2
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	AADD ( aHelps, { cOrdem,;
		{"Informe o Numero da NF final.           ",;
		"                                        ",;
		"                                        "  } } )
	   //1234567890123456789012345678901234567890

	AADD ( aRegs, { cPerg,; //grupo
	cOrdem,;  //ordem
	"Nota Fiscal Ate?",; //PERGUNT Caractere Descrição da pergunta em português
	"",; //PERSPA Caractere Descrição da pergunta em espanhol
	"",; //PERENG Caractere Descrição da pergunta em inglês
	"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
	"C",; //TIPO Caractere Tipo do parâmetro
	TAMSX3( "F2_DOC" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
	0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
	0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
	"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo) F - File
	"",; //VALID Caractere Expressão de validação do parâmetro
	"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
	"",; //DEF01 Caractere Descrição da opção 1 do combo em português
	"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
	"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
	"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
	"",; //VAR02 Caractere Não é informado
	"",; //DEF02 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
	"",; //CNT02 Caractere Não é informado
	"",; //VAR03 Caractere Não é informado
	"",; //DEF03 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
	"",; //CNT03 Caractere Não é informado
	"",; //VAR04 Caractere Não é informado
	"",; //DEF04 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
	"",; //CNT04 Caractere Não é informado
	"",; //VAR05 Caractere Não é informado
	"",; //DEF05 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
	"",; //CNT05 Caractere Não é informado
	"SF2",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
	"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
	"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
	"",; //HELP Caractere Conteúdo do campo X1_HELP
	""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	// fim pergunta 2

	// Pergunta 3

	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	AADD ( aHelps, { cOrdem,;
		{"Informe qual Layout deverá ser utilizado",;
		"                                        ",;
		"                                        "  } } )
	   //1234567890123456789012345678901234567890

	AADD ( aRegs, { cPerg,; //grupo
	cOrdem,;  //ordem
	"Layout de Geração",; //PERGUNT Caractere Descrição da pergunta em português
	"",; //PERSPA Caractere Descrição da pergunta em espanhol
	"",; //PERENG Caractere Descrição da pergunta em inglês
	"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
	"N",; //TIPO Caractere Tipo do parâmetro
	1,; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
	0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
	0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
	"C",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo) F - File
	"",; //VALID Caractere Expressão de validação do parâmetro
	"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
	"1= Layout Fidelize",; //DEF01 Caractere Descrição da opção 1 do combo em português
	"1= Layout Fidelize",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
	"1= Layout Fidelize",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
	"1",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
	"",; //VAR02 Caractere Não é informado
	"2= Layout Td. Farma",; //DEF02 Caractere Descrição da opção X do combo em português
	"2= Layout Td. Farma",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
	"2= Layout Td. Farma",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
	"",; //CNT02 Caractere Não é informado
	"",; //VAR03 Caractere Não é informado
	"",; //DEF03 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
	"",; //CNT03 Caractere Não é informado
	"",; //VAR04 Caractere Não é informado
	"",; //DEF04 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
	"",; //CNT04 Caractere Não é informado
	"",; //VAR05 Caractere Não é informado
	"",; //DEF05 Caractere Descrição da opção X do combo em português
	"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
	"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
	"",; //CNT05 Caractere Não é informado
	"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
	"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
	"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
	"",; //HELP Caractere Conteúdo do campo X1_HELP
	""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	// fim pergunta 3

	dbSelectArea( "SX1" )
	SX1->( dbSetOrder ( 1 ) )

	For nI := 1 To Len( aRegs )

		If !SX1->( MsSeek( cPerg + aRegs[nI][2] ) )

			RecLock( "SX1", .T. )

		Else

			RecLock( "SX1", .F. )

		EndIf

		For nJ := 1 To FCOUNT ()

			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If nJ <= Len( aRegs[nI] ) .AND. Left( FieldName( nJ ), 6 ) != "X1_CNT" .AND. FieldName( nJ ) != "X1_PRESEL"

				FieldPut( nJ, aRegs[nI][nJ] )

			EndIf

		Next nJ

		SX1->( MsUnlock() )

	Next nI

	// Deleta do SX1 as perguntas que nao constam em aRegs
	SX1->( MsSeek( cPerg, .T. ) )
	While !SX1->( EOF() ) .AND. SX1->X1_GRUPO == cPerg

		If aScan( aRegs, {|_aVal| _aVal[2] == SX1->X1_ORDEM } ) == 0

			Reclock( "SX1", .F. )

			SX1->( dbDelete() )

			SX1->( MsUnlock() )

		EndIf

		SX1->( Dbskip() )

	End

	// Gera helps das perguntas
	For nI := 1 To Len( aHelps )

		PutSX1Help( "P." + AllTrim( cPerg ) + aHelps[nI][1] + ".", aHelps[nI][2], {}, {} )

	Next

	RestArea( aArea )

Return

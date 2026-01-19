#INCLUDE "FINA151.CH"
#include "PROTHEUS.ch"

#DEFINE MARCA					1
#DEFINE DATAOCORRENCIA		2
#DEFINE NUMEROBORDERO		3
#DEFINE CODIGOOCORRENCIA	4
#DEFINE DESCOCORRENCIA		5
#DEFINE TIPOTITULO			6
#DEFINE PREFIXOTITULO		7
#DEFINE NUMTITULO				8
#DEFINE PARCELATITULO		9
#DEFINE CHAVESE1			  10
#DEFINE RECNOFI2			  11
#DEFINE FILTITULO			  12

Static lFWCodFil := .T.
Static lTopFin	:= IfDefTopCTB()
Static __lF151Bor := ExistBlock("F151Bor")

// 17/08/2009 - Compilacao para o campo filial de 4 posicoes
// 18/08/2009 - Compilacao para o campo filial de 4 posicoes


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fina151  ³ Autor ³ Bruno Sobieski        ³ Data ³ 23/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera‡„o do Arquivo de Envio de Ocorrencias ao Banco        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fina151()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ZENFina151(nPosArotina)

	Local nBanco   := 0 // Contadores
	Local nDesabilitado := 0
	Local cArqDest := ''
	Local cArqCfg  := ''
	Local cBnc	   := ''
	Local cAg      := ''
	Local cCon     := ''
	Local cCart    := ''
	Local cModCNAB := ''

	Private aSelFil	:= {}
	PRIVATE cBanco,cAgencia,xConteudo
	PRIVATE cPerg      := "AFI151"
	PRIVATE nHdlBco    := 0
	PRIVATE nHdlSaida  := 0
	PRIVATE nSeq       := 0
	PRIVATE nSomaValor := 0
	//PRIVATE aRotina := MenuDef()
	PRIVATE xBuffer,nLidos := 0
	PRIVATE nTotCnab2 := 0 // Contador de Lay-out nao deletar
	PRIVATE nLinha := 0 // Contador de Linhas nao deletar
	PRIVATE nQtdLinLote	:= 0 // Contador de linhas do detalhe do lote
	PRIVATE cCadastro := OemToAnsi(STR0006) //"Geracao de CNAB de ocorrencias"
	PRIVATE aRenegoc  := {} // Recebe os títulosgerados no arquivo e gera a renegociação
	DEFAULT nPosArotina := 3

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

	For nBanco := 1 to 4 
		Do Case // Pegando parametros para cada banco
			Case nBanco == 1
				ConOut("1-Banco Santander")
				cArqCfg  := "STOCO.2re"
				cBnc	 := "033"
				cAg      := "0079 "
				cCon     := "29000507  "
				cCart    := "001"
				cModCNAB := 2
				cArqDest := "C:\Skyline\Santander\Recebimento\Outbox\ZENVIA_CNAB240_SANTANDER_OCOREM_"+FWTimeStamp()+".2RE"
				nDesabilitado := 2
			Case nBanco == 2
				ConOut("1-Banco Itau")
				cArqCfg  := "ITOCO.REM"
				cBnc	 := "341"
				cAg      := "0579 "
				cCon     := "22504     " // Conta Diferente da de envio (Laura - 10/06/20) Modificado F200VAR
				cCart    := "001"
				cModCNAB := 1
				cArqDest := "C:\Skyline\Itau\Recebimento\Outbox\ZENVIA_CNAB400_ITAU_OCOREM_"+FWTimeStamp()+".rem"
				nDesabilitado := 2
			Case nBanco == 3
				ConOut("1-Banco Caixa")
				cArqCfg  := "CXOCO.rem"
				cBnc	 := "104"
				cAg      := "2515 "
				cCon     := "2034      "
				cCart    := "001"
				cModCNAB := 1
				cArqDest := "C:\Skyline\Caixa\Recebimento\Outbox\ZENVIA_CNAB400_CAIXA_OCOREM_"+FWTimeStamp()+".rem"
				nDesabilitado := 2
			Case nBanco == 4
				ConOut("1-Banco Brasil")
				cArqCfg  := "BBOCO.REM"
				cBnc	 := "001"
				cAg      := "4121 "
				cCon     := "5269      "
				cCart    := "001"
				cModCNAB := 1
				cArqDest := "C:\Skyline\BancoDoBrasil\Recebimento\Outbox\ZENVIA_CNAB400_BB_OCOREM_"+FWTimeStamp()+".rem"
				nDesabilitado := 2
		EndCase
	 
		// Atualiza o pergunte da Rotina	
		mv_par01 := ''         // 01	// Do Bordero
		mv_par02 := "ZZZZZZ"   // 02	// Ate o Bordero
		mv_par03 := cArqCfg    // 03	// Arq.Config
		mv_par04 := cArqDest   // 04	// Arq. Saida
		mv_par05 := cBnc 	   // 05	// Banco
		mv_par06 := cAg 	   // 06	// Agenciao
		mv_par07 := cCon  	   // 07	// Conta
		mv_par08 := '001' 	   // 08	// Sub-Conta
		mv_par09 := cModCNAB   // 09	// Cnab 1 / Cnab 2
		mv_par10 := 2	  	   // 10	// Considera Filiais
		mv_par11 := ''	   	   // 11	// De Filial
		mv_par12 := 'ZZZZZZ'   // 12	// Ate Filial
		mv_par13 := date()     // 13	// De data ocorrencia
		mv_par14 := date()     // 14	// Ate Data ocorrencia
		mv_par15 := 2  		   // 15	// Mostra ja gerados?
		mv_par16 := 2	  	   // 16	// Seleciona Filiais ?

		If nDesabilitado == 2
			aRenegoc := {}
			fA151Ger('FI2')
			If Len(aRenegoc) > 0
				EnvRenegoc()
			EndIf
		EndIf 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha os Arquivos ASC II                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FCLOSE(nHdlBco)
		FCLOSE(nHdlSaida)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recupera a Integridade dos dados                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("FI2")
		dbSetOrder(1)
	Next nBanco
	RpcClearEnv()
Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fA151Ger ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comunica‡„o Banc ria - Envio                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fA151Ger()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FinA151                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fA151Ger(cAlias)
	LOCAL nTamArq:=0,lResp:=.t.
	LOCAL lHeader:=.F.,lFirst:=.F.,lFirst2:=.F.
	LOCAL nTam,nDec,nUltDisco:=0
	LOCAL nSavRecno := recno()
	LOCAL lFIN151_1  := ExistBlock("FIN151_1")
	LOCAL lFIN151_2  := ExistBlock("FIN151_2")
	LOCAL lFIN151_3  := ExistBlock("FIN151_3")
	LOCAL lFINA151   := ExistBlock("FIN151")
	Local lFinCnab2  := ExistBlock("FINCNAB2")
	LOCAL oDlg,oBmp,nMeter := 1
	LOCAL cTexto := "CNAB"
	LOCAL nRegEmp := SM0->(RecNo())
	LOCAL cFilDe
	LOCAL cFilAte
	LOCAL lIdCnab := .T.
	Local cArqGerado := ""
	Local lF151Sum := ExistBlock("F151SUM")
	Local lAtuDsk := .F.
	Local lCnabEmail 	:= .F.
	Local aItems	:=	{}
	Local nX
	Local cQuery    := ""
	Local cAliasFI2 := ""
	Local cPesqBord := ""
	/* GESTAO - inicio */
	Local nLenSelFil	:= 0

	Private aSelFil	:= {}
	/* GESTAO - fim */

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Banco indicado                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBanco  := mv_par05
	cAgencia:= mv_par06
	cConta  := mv_par07
	cSubCta := mv_par08

	dbSelectArea("SA6")
	If !(dbSeek(xFilial()+cBanco+cAgencia+cConta))
		Help(" ",1,"FA150BCO")
		Return .F.
	Endif

	dbSelectArea("SEE")
	SEE->( dbSeek(xFilial()+cBanco+cAgencia+cConta+cSubCta) )
	If !SEE->( found() )
		Help(" ",1,"PAR150")
		Return .F.
	Else
		If Val(EE_FAXFIM)-Val(EE_FAXATU) < 100
			Help(" ",1,"FAIXA150")
		Endif
	Endif

	/* GESTAO - inicio */
	If MV_PAR16 == 1
		aSelFil := AdmGetFil(.F.,.T.,"SE1")
		nLenSelFil := Len(aSelFil)
		If nLenSelFil > 0
			cFilDe := aSelFil[1]
			cFilAte := aSelFil[nLenSelFil]
		Else
			Help(,,"Filiais",,STR0030,1,0)		//"Optou-se pela seleção de filiais. Deve-se, então, selecionar-se ao menos uma para a geração do arquivo de instruções."
			Return(.F.)
		Endif
	Else
		cFilDe := cFilAnt
		cFilAte:= cFilAnt
		aSelFil := {cFilAnt}
		nLenSelFil := 1
	Endif

	cFilOri	:=	cFilAnt

	nX := 0
	/* GESTAO - fim */

	While nX < nLenSelFil
		/* GESTAO - inicio */
		nX++
		cFilAnt := aSelFil[nX]
		/* GESTAO - fim */
		If lTopFin
			cAliasFI2 := GetNextAlias()
			cQuery := " SELECT EA_PORTADO, FI2_CARTEI , FI2_FILIAL , FI2_GERADO , FI2_DTOCOR , FI2_NUMBOR ,"
			cQuery += " FI2_OCORR , FI2_DESCOC , FI2_TIPO , FI2_PREFIX , FI2_TITULO , FI2_PARCEL, "
			cQuery += " FI2_CODCLI , FI2_LOJCLI , FI2.R_E_C_N_O_ RECFI2"
			cQuery += " FROM "+	RetSqlName("FI2") + " FI2 INNER JOIN "+	RetSqlName("SEA") + " SEA "
			cQuery += " ON FI2_FILIAL = EA_FILIAL AND FI2_NUMBOR = EA_NUMBOR AND FI2_PREFIX = EA_PREFIXO AND FI2_TITULO = EA_NUM "

			cQuery += " WHERE FI2_FILIAL = '" + xFilial("FI2") + "' AND "
			cQuery += " FI2_CARTEI = '1' AND "
			cQuery += " ( FI2_NUMBOR >= '"+mv_par01+"' AND FI2_NUMBOR <= '"+mv_par02+"' ) AND "
			cQuery += " FI2_NUMBOR != ' ' AND "
			cQuery += " EA_PORTADO = '"+mv_par05+"' AND "

			If (mv_par15 <> 1)
				cQuery += " FI2_GERADO = '2' AND "
			Endif

			cQuery += " FI2_DTOCOR BETWEEN '" + Dtos(mv_par13) + "' AND '" + Dtos(mv_par14) + "' AND "

			cQuery += " SEA.D_E_L_E_T_ = ' ' AND FI2.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery( cQuery )
			ConOut(cQuery)

			dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasFI2, .F., .T. )
			aItems := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia a leitura do arquivo de Titulos                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea (cAliasFI2)
			While (cAliasFI2)->( !Eof())
				If __lF151Bor
					cPesqBord:=  "ExecBlock('F151Bor',.F.,.F.)"
				Else
					cPesqBord:= "Fa150PesqBord( (cAliasFI2)->(FI2_NUMBOR), , 'R' /*Carteira*/ )"
				EndIf
				If &cPesqBord
					If SEA->EA_CART == "R"
						If cBanco+cAgencia+cConta != SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Bordero pertence a outro Bco/Age/Cta ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Else
							If (cAliasFI2)->EA_PORTADO == mv_par05
								AAdd(aItems,{.T.,;
								Stod((cAliasFI2)->(FI2_DTOCOR)),;
								(cAliasFI2)->(FI2_NUMBOR),;
								(cAliasFI2)->(FI2_OCORR),;
								(cAliasFI2)->(FI2_DESCOC),;
								(cAliasFI2)->(FI2_TIPO),;
								(cAliasFI2)->(FI2_PREFIX),;
								(cAliasFI2)->(FI2_TITULO),;
								(cAliasFI2)->(FI2_PARCEL),;
								xFilial("SE1",cFilAnt)+(cAliasFI2)->(FI2_CODCLI+FI2_LOJCLI+FI2_PREFIX+FI2_TITULO+FI2_PARCEL+FI2_TIPO),;
								(cAliasFI2)->RECFI2,;
								xFilial("SE1",cFilAnt) })
								ConOut('Gerando para o titulo: ' + (cAliasFI2)->(FI2_TITULO) + ' / ' + (cAliasFI2)->(FI2_PREFIX))
							EndIf
							
							// Coloca os títulos renegociados 05 - vencimento Caixa, 06 - Demais bancos
							If ((cAliasFI2)->(FI2_OCORR) == '06' .OR. (cAliasFI2)->(FI2_OCORR) == '05') .AND. ((cAliasFI2)->(FI2_PREFIX) == 'RSP' .OR. (cAliasFI2)->(FI2_PREFIX) == 'SVA' .OR. (cAliasFI2)->(FI2_PREFIX) == 'FAT')// ALTERACAO DO VENCIME
								aadd(aRenegoc,{(cAliasFI2)->(FI2_PREFIX),(cAliasFI2)->(FI2_TITULO),(cAliasFI2)->(FI2_PARCEL),(cAliasFI2)->(FI2_TIPO),(cAliasFI2)->RECFI2})
							EndIf 
					   	Endif
					Endif
				Endif
				(cAliasFI2)->(DbSkip())
			Enddo
			(cAliasFI2)->(DbCloseArea())
		Endif
	Enddo

	If Len(aItems) == 0
		Return
	Else	
		cFilAnt	:=	cFilOri
		dbSelectArea("SM0")
		dbSeek(cEmpAnt+cFilAnt)

		If Len(aItems) > 0
			lResp:=AbrePar(@cArqGerado)	//Abertura Arquivo ASC II

			If !lResp
				Return .F.
			Endif

			nTotCnab2 := 0
			nSeq := 0

			ProcRegua(Len(aItems))

			For nX := 1 To Len(aItems)
				IncProc()
				DbSelectArea('SE1')
				DbSetOrder(2)
				If aItems[nX][MARCA] .And. MsSeek(aItems[nX][CHAVESE1])

					dbSelectArea("SE1")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Posiciona no cliente                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SA1")

					/* GESTAO - inicio */
					dbSeek(xFilial("SA1",SE1->E1_FILORIG)+SE1->E1_CLIENTE+SE1->E1_LOJA)
					/* GESTAO - fim */

					lCnabEmail := If(cPaisLoc <> "BRA" , A1_BLEMAIL == "1", .F.)
					If lFin151_1
						Execblock("FIN151_1",.F.,.F.)
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Posiciona no Contrato bancario                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SE9")
					dbSetOrder(1)
					dbSeek(xFilial("SE9",SE1->E1_FILORIG)+SE1->(E1_CONTRAT+E1_PORTADO+E1_AGEDEP))

					dbSelectArea("SE1")

					nSeq++
					If lF151Sum
						nSomaValor += ExecBlock("F151SUM",.F.,.F.)
					Else
						nSomaValor += SE1->E1_SALDO
			   		Endif
					RecLock('SE1',.F.)
					Replace E1_OCORREN With aItems[nX][CODIGOOCORRENCIA]
					MsUnLock()
					If ( MV_PAR09 == 1 )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Le Arquivo de Parametrizacao                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nLidos:=0
						FSEEK(nHdlBco,0,0)
						nTamArq:=FSEEK(nHdlBco,0,2)
						FSEEK(nHdlBco,0,0)
						lIdCnab := .T.

						While nLidos <= nTamArq

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica o tipo qual registro foi lido                       ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							xBuffer:=Space(85)
							FREAD(nHdlBco,@xBuffer,85)

							Do Case
								Case SubStr(xBuffer,1,1) == CHR(1)
									IF lHeader
										nLidos+=85
										Loop
									EndIF
								Case SubStr(xBuffer,1,1) == CHR(2)
									lFirst2 := .F. //Controle do detalhe tipo 5
									IF !lFirst
										lFirst := .T.
										FWRITE(nHdlSaida,CHR(13)+CHR(10))
										If lFina151
											Execblock("FIN151",.F.,.F.)
										Endif
									EndIF
								Case SubStr(xBuffer,1,1) == CHR(4) .and.  lCnabEmail
									IF !lFirst2
										nSeq++
										lFirst2 := .T.
										FWRITE(nHdlSaida,CHR(13)+CHR(10))
									Endif
								Case SubStr(xBuffer,1,1) == CHR(3)
									nLidos+=85
									Loop
								Otherwise
									nLidos+=85
									Loop
							EndCase

							nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
							nDec := Val(SubStr(xBuffer,23,1))
							cConteudo:= SubStr(xBuffer,24,60)
							fA151Grava(nTam,nDec,cConteudo,,lFinCnab2,@lIdCnab)
							dbSelectArea("SE1")
							nLidos+=85
						EndDO
					Else
						FI2->(MsGoTo(aItems[nX][RECNOFI2])) 
						fA151Grava(,,,,lFinCnab2,@lIdCnab)
					EndIf
					lAtuDsk := .T.
					If ( MV_PAR09 == 1 )
						lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina
											// FA151GRAVA
			   		fWrite(nHdlSaida,CHR(13)+CHR(10))
						IF !lHeader
							lHeader := .T.
						EndIF
					Endif
					FI2->(MsGoTo(aItems[nX][RECNOFI2]))
					RecLock('FI2',.F.)
					Replace FI2_GERADO WITH "1"
					Replace FI2_DTGER  WITH dDataBase
			      	MsUnLock()

					If lFin151_2
						nSeq++
						If !(Execblock("FIN151_2",.f.,.f.))		// N„o incrementou
							nSeq--
						Endif
					Endif
				Endif
			Next nX

			SM0->(dbgoto(nRegEmp))
			cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )

			If ( mv_par09 == 1 )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta Registro Trailler                              		  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nSeq++
				nLidos:=0
				FSEEK(nHdlBco,0,0)
				nTamArq:=FSEEK(nHdlBco,0,2)
				FSEEK(nHdlBco,0,0)
				While nLidos <= nTamArq

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tipo qual registro foi lido                                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					xBuffer:=Space(85)
					FREAD(nHdlBco,@xBuffer,85)

					IF SubStr(xBuffer,1,1) == CHR(3)
						nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
						nDec := Val(SubStr(xBuffer,23,1))
						cConteudo:= SubStr(xBuffer,24,60)
						fA151Grava( nTam,nDec,cConteudo,.T.,lFinCnab2,.F.)
					Endif
					nLidos+=85
				End
			Else
				RodaCnab2(nHdlSaida,MV_PAR03)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Numero do ultimo Disco                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEE")
			IF !Eof() .and. lAtuDsk
				Reclock("SEE")
				nUltDisco:=VAL(EE_ULTDSK)+1
			   Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
			   MsUnlock()
			EndIF
			If ( MV_PAR09 == 1 )
				// Se nao existir o campo que determina se deve ou nao saltar
				// a linha na gravacao do trailler do arquivo, ou se existir e
				// estiver como "1-Sim", Grava o final de linha (Chr(13)+Chr(10))
				If SEE->EE_FIMLIN == "1"
					FWRITE(nHdlSaida,CHR(13)+CHR(10))
				Endif
			EndIf

			dbSelectArea( cAlias )
			dbGoTo( nSavRecno )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe logotipo de um banco qualquer             ³
			//³ para ser utilizado em qualquer banco                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If File("BANCO.BMP")
				If MsgYesNo(Oemtoansi(STR0025+Substr(SA6->A6_NREDUZ,1,8)+ STR0026)) //"Foi detectado a gera‡„o de um arquivo padr„o "###" , Confirma a Gera‡„o"
					DEFINE DIALOG oDlg FROM 100,100 TO 365,550 TITLE cTexto PIXEL
					@0,0 BITMAP oBmp FILENAME "BANCO.BMP" PIXEL OF oDlg SIZE 225,125 NOBORDER
					@125,0 METER oMeter VAR nMeter TOTAL 100000 SIZE 224,8 OF oDlg PIXEL
					DEFINE SBUTTON FROM 2000,3000 TYPE 2  ENABLE OF oDlg
					oDlg:bStart := {|| CursorWait(), Fa151Process(oDlg,oMeter) }
					ACTIVATE DIALOG oDlg CENTERED
					RELEASE OBJECTS oBmp
				Endif
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha o arquivo gerado.                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FCLOSE(nHdlSaida)
			If lFin151_3
				Execblock("FIN151_3",.F.,.F.)
			Endif

		Endif
	EndIf 

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA151Grava³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Geracao do Arquivo de Remessa de Comunicacao      ³±±
±±³          ³Bancaria                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1:=fa151Grava(ExpN1,ExpN2,ExpC1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FinA151                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fA151Grava( nTam,nDec,cConteudo,lTrailler,lFinCnab2,lIdCnab)
	Local cIdCnab
	Local aGetArea   := GetArea()
	Local aOrdSe1    := {}

	DEFAULT lIdCnab := .F.

	lTrailler := IIF( lTrailler==NIL, .F., lTrailler ) // Para imprimir o trailler
	                                                   // caso se deseje abandonar
	                                                   // a gera‡Æo do arquivo
	                                                   // de envio pela metade

	lFinCnab2 := Iif( lFinCnab2 == Nil, .F., lFinCnab2 )

	If ( MV_PAR09 == 1 )
		If !lTrailler .and. lIdCnab .And. Empty(SE1->E1_IDCNAB) // So gera outro identificador, caso o titulo
															 // ainda nao o tenha, pois pode ser um re-envio do arquivo
			// Gera identificador do registro CNAB no titulo enviado
			cIdCnab := GetSxENum("SE1", "E1_IDCNAB","E1_IDCNAB"+cEmpAnt,19)
			dbSelectArea("SE1")
			aOrdSE1 := SE1->(GetArea())
			dbSetOrder(16)
			While SE1->(dbSeek(xFilial("SE1")+cIdCnab))
				If ( __lSx8 )
					ConfirmSX8()
				EndIf
				cIdCnab := GetSxENum("SE1", "E1_IDCNAB","E1_IDCNAB"+cEmpAnt,19)
			EndDo
			SE1->(RestArea(aOrdSE1))
			Reclock("SE1")
			SE1->E1_IDCNAB := cIdCnab
			MsUnlock()
			ConfirmSx8()
			lIdCnab := .F. // Gera o identificacao do registro CNAB apenas uma vez no
								// titulo enviado
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Analisa conteudo                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF Empty(cConteudo)
			cCampo:=Space(nTam)
		Else
			lConteudo := fa151Orig( cConteudo )
			IF !lConteudo
				RestArea(aGetArea)
				Return nRetorno
			Else
				IF ValType(xConteudo)="D"
					cCampo := GravaData(xConteudo,.F.)
				Elseif ValType(xConteudo)="N"
					cCampo:=Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
				Else
					cCampo:=Substr(xConteudo,1,nTam)
				EndIf
			EndIf
		EndIf
		If Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
			cCampo:=cCampo+Space(nTam-Len(cCampo))
		EndIf
		Fwrite( nHdlSaida,cCampo,nTam )
	Else
		nTotCnab2++
		DetCnab2(nHdlSaida,MV_PAR03,lIdCnab,"SE1")
		lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina
							// DetCnab2
		If lFinCnab2
			nSeq := Execblock("FINCNAB2",.F.,.F.,{nHdlSaida,nSeq,nTotCnab2})
		EndIf
	EndIf
	RestArea(aGetArea)
Return 1

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fa151Orig ³ Autor ³ Wagner Xavier         ³ Data ³ 10/11/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se expressao e' valida para Remessa CNAB.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Fina151                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fa151Orig( cForm )
	Local bBlock:=ErrorBlock(),bErro := ErrorBlock( { |e| ChecErr260(e,cForm) } )
	Private lRet := .T.

	BEGIN SEQUENCE
		xConteudo := &cForm
	END SEQUENCE
	ErrorBlock(bBlock)
Return lRet

Static Function Fa151Process(oDlg,oMeter)
	Local ni
	oMeter:nTotal := 1000
	oMeter:Set(0)
	For ni:= 1 to 1000
		oMeter:Set(ni)
		SysRefresh()
	Next
	oDlg:End()
Return Nil

Static Function EnvRenegoc() // Gera os arquivos para a renegociação do título por vencimento

	Local cQuery     := ''
	Local cContrato	 := ''	  
	Local nValRSP    := 0
	Local nValSVA	 := 0		  		      
	Local nValReneg  := 0      
	Local cEmissao   := ''		  
	Local cVencto    := ''   	    
	Local cNfse		 := ''	  
	Local aBol_NFSe  := {}      
	Local aLinkFat   := {}        
	Local cFormPag	 := ''	  
	Local cSvaNumber := ''      
	Local nCRM		 := 0  
	Local nI         := 0

	For nI := 1 to Len(aRenegoc)
		// Reinicia as variáveis
		cContrato  := ''	
		nValRSP    := 0
		nValSVA	   := 0	
		nValReneg  := 0   
		cEmissao   := ''	
		cVencto    := ''  
		cNfse      := ''	
		aBol_NFSe  := {}  
		aLinkFat   := {}  
		cFormPag   := ''	
		cSvaNumber := ''  
		nCRM	   := 0  

		If aRenegoc[nI][1] == 'FAT'
			dbSelectArea("SE1") // Busca o título
			dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
			If dbSeek( xFilial("SE1") + aRenegoc[nI][1] + aRenegoc[nI][2] + aRenegoc[nI][3] + aRenegoc[nI][4])
				dbselectarea("SZX")
				RecLock("SZX", .T. )
					SZX->ZX_FILIAL 	:= xFilial("SE1")
					SZX->ZX_NUM		:= SE1->E1_NUM
					SZX->ZX_PARCELA	:= '00'
					SZX->ZX_PREFIXO	:= SE1->E1_PREFIXO
					SZX->ZX_ZENCTRO	:= SE1->E1_ZENCTRO
					SZX->ZX_FORMPAG	:= SE1->E1_ZENFMRC
					SZX->ZX_TIME    := SubStr(SE1->E1_ZENDTHR,12,8)
					SZX->ZX_DATE    := SE1->E1_EMISSAO
					SZX->ZX_ENVIADO := "0"
				MsUnlock()

				FI2->(MsGoTo(aRenegoc[nI][5]))
				RecLock('FI2',.F.)
				Replace FI2_GERADO WITH "1"
				Replace FI2_DTGER  WITH dDataBase
		      	MsUnLock()
			EndIf 
		Else
			dbSelectArea("SE1") // Busca o título
			dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
			If dbSeek( xFilial("SE1") + aRenegoc[nI][1] + aRenegoc[nI][2] + aRenegoc[nI][3] + aRenegoc[nI][4])
				cPedido	 := SE1->E1_PEDIDO
				cVencto  := DtoS(SE1->E1_VENCTO)
				cEmissao := DtoS(SE1->E1_EMISSAO)

				Do Case 
					Case AllTrim(SE1->E1_ZENFMRC) == '1'
						cFormPag := 'BOLETO'
					Case AllTrim(SE1->E1_ZENFMRC) == '2'
						cFormPag := 'CREDIT_CARD'
					Case AllTrim(SE1->E1_ZENFMRC) == '5'
						cFormPag := 'DEPOSIT'
				EndCase

				dbSelectArea("SC5") // Recebe Invoice e campo de amrração para determinar CRM/Chargify
				dbSetOrder(1) // C5_FILIAL + C5_NUM
				If dbSeek( xFilial("SC5") + cPedido )
					cInvoice  := SC5->C5_INVOICE
					cContrato := SC5->C5_ZENCTRO
					cAmarra   := SC5->C5_AMARRA
					nCRM      := SC5->C5_ZENCHVU
				EndIf

				If Empty(cInvoice) // Chargify não pode gerar boleto automático 
					cBoleto := ''
					dbselectarea("SZ1")
					dbSetOrder(1) // Filial + Codigo + Cliente + Loja
					If dbSeek(xFilial("SZ1") + SE1->E1_ZENCTRO )
						If SZ1->Z1_FORMPAG == '1' // ZX_FORMPAG 1= Bol 2=Cartão de Crédito 5= Depósito
							If (Alltrim(SZ1->Z1_BANCO) == '033' .OR. Alltrim(SZ1->Z1_BANCO) == '655')
			    	    		cBoleto	:= U_SANTANDER(.T., SE1->E1_NUM, SE1->E1_PREFIXO, SE1->E1_PARCELA)
			    	    		cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
			    	    		ConOut('LINKBOL = ' + cBoleto)
			    	    	ElseIf Alltrim(SZ1->Z1_BANCO) == '341'
			    	    		cBoleto	:= U_ITAU(.T., SE1->E1_NUM, SE1->E1_PREFIXO, SE1->E1_PARCELA)
			    	    		cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
			    	    		ConOut('LINKBOL = ' + cBoleto)
			    	    	ElseIf Alltrim(SZ1->Z1_BANCO) == '104'
			    	    		cBoleto	:= U_BolCaixa(.T., SE1->E1_NUM, SE1->E1_PREFIXO, SE1->E1_PARCELA)
			    	    		cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf" 
			    	    		ConOut('LINKBOL = ' + cBoleto)
			    	    	ElseIf Alltrim(SZ1->Z1_BANCO) == '001'
			    	    		cBoleto := U_BANCOBRASIL( .T., SE1->E1_NUM, SE1->E1_PREFIXO, SE1->E1_PARCELA )
			    	    		cBoleto := 'https://protheus-connector.zenvia.com/wsfatura/boletos/' + cBoleto + ".pdf"
			    	    		ConOut('LINKBOL = ' + cBoleto)
			    	    	EndIf
						EndIf 
					EndIf

					If AllTrim(SE1->E1_PREFIXO) == 'SVA'
						nValSVA := SE1->E1_VALOR
						cSvaNumber := AllTrim(SE1->E1_NUM)
						RecLock("SE1",.F.)
							SE1->E1_LINKBOL := cBoleto
						MsUnLock()	
						cParReneg := 'RSP'
						nValReneg := nValReneg + SE1->E1_VALOR
						aadd(aLinkFat,{SE1->E1_VALOR, DtoS(SE1->E1_VENCTO),cBoleto})
					Else
						nValRSP := SE1->E1_VALOR
						If AllTrim(SE1->E1_PREFIXO) == 'SU1'
							cNfse := AllTrim(SE1->E1_NUM)
						Else 
							cNfse := AllTrim(SE1->E1_NFELETR)
						EndIf 
						RecLock("SE1",.F.)
							SE1->E1_LINKBOL := cBoleto
						MsUnLock()	
						cParReneg := 'SVA'
						nValReneg := nValReneg + SE1->E1_VALOR
						aadd(aBol_NFSe,{SE1->E1_VALOR, DtoS(SE1->E1_VENCTO), cBoleto})
					EndIf 

					IIF( Select('T_PAR')  !=0, T_PAR->(DbCLoseArea()  ), ) // Busca o valor e link do par da fatura
					cQuery := "SELECT E1_VALOR, E1_PREFIXO, E1_NUM, E1_NFELETR FROM " + RetSqlName("SC5") + " C5 INNER JOIN " + RetSqlName("SE1") + " E1 "
					cQuery += "ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO "
					cQuery += "WHERE C5.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND C5.C5_AMARRA = '"+cAmarra+"' AND C5.C5_PREFPED = '" + cParReneg + "'"
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PAR", .T., .T. )
					ConOut('T_PAR = ' + cQuery)

					If cParReneg == 'SVA'
						nValSVA := T_PAR->E1_VALOR
					Else 
						nValRSP := T_PAR->E1_VALOR
						If AllTrim(T_PAR->E1_PREFIXO) == 'SU1'
							cNfse := AllTrim(T_PAR->E1_NUM)
						Else 
							cNfse := AllTrim(T_PAR->E1_NFELETR)
						EndIf 
					EndIf 

					oArquivos := arquivosRenegociacao():new( cContrato		  ,; // Contrato
					                        				(nValRSP+nValSVA) ,; // Valor total
															nValSVA			  ,; // Valor da SVA original 
															nValRSP		      ,; // Valor da RSP original
															nValReneg         ,; // Valor da renegociação
															cEmissao		  ,; // Emissao old 
															cVencto     	  ,; // Vencimento old
															DtoS(Date())      ,; // Emissão Renegociação
															cNfse			  ,; // Num NFSe
    		    	                        				aBol_NFSe         ,; // Link Boleto
    		    	                        				aLinkFat          ,; // Link Fatura
															aRenegoc[nI][1]   ,; // Prefixo
															aRenegoc[nI][2]	  ,; // Numero Titulo Protheus
															aRenegoc[nI][3]   ,; // Parcela
															cFormPag		  ,; // Forma de pagamento 
															cSvaNumber        ,; // Núermo do SVA renegociado
															nCRM)			     // Fatura CRM
					oArquivos:montarJson()
					freeobj(oArquivos) 	
				Else 
					ConOut('Fatura Chargify')
				EndIf
			Else 
				ConOut('Titulo na SE1 nao encontrado')
			EndIf 
		EndIf 
    Next nI
Return 
/*
Static Function AbrePar(MV_PAR03,MV_PAR04,MV_PAR05)
IF !FILE(MV_PAR03)
	Help(" ",1,"NOARQPAR")
	Return .F.
Else
	If ( MV_PAR05 == 1 )
		nHdlBco:=FOPEN(MV_PAR03,0+64)
	Endif
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Saida                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( MV_PAR05 == 1 )
	nHdlSaida:=MSFCREATE(MV_PAR04,0)
Else
	nHdlSaida:=HeadCnab2(MV_PAR04,MV_PAR03)
Endif
Return .T.
*/

#include 'protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PE       ³ Autor ³ Marllon Figueiredo    ³ Data ³23/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada para tratamento dos dados do XML da nota  ³±±
±±³          ³ fiscal eletronica. Disparado de NFESEFAZ.PRW               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function PE01NFESEFAZ()

	Local aArea     := GetArea()
	Local aAreaSF2  := SF2->( GetArea() )
	Local aAreaSD2  := SD2->( GetArea() )
	Local aAreaSF1  := SF1->( GetArea() )
	Local aAreaSD1  := SD1->( GetArea() )
	Local aAreaSF4  := SF4->( GetArea() )
	Local aAreaCD2  := CD2->( GetArea() )

	Local aProduto  := PARAMIXB[1]
	Local cMensCli  := PARAMIXB[2]
	Local aInfoItem := PARAMIXB[6]
	Local aMed      := PARAMIXB[14]
	Local nI, nT, nP
	Local nPos
	Local cTipo         := ''
	Local aMsgTES       := {}
	Local aMsgFormulas  := {}
	Local aPedVen       := {}

	// uso o CFOP para identificar o tipo da nota fiscal (entrada ou saida)
	If aProduto[1,7] >= '5000'
		cTipo := '1'    // saida
	Else
		cTipo := '0'    // entrada
	EndIf
	//MsgStop("Acionando o PE da Danfe com Lote e Validade !")

	If cTipo = '1'
		// ===========================================================================
		// informacao do numero do LOTE do produto
		For nI := 1 to Len(aInfoItem)
			// posiciona
			SC5->( dbSeek(xFilial('SC5')+aInfoItem[nI,1]) )
			SC6->( dbSeek(xFilial('SC6')+aInfoItem[nI,1]+aInfoItem[nI,2]) )
			SD2->( dbSetOrder(3) )   // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
			SD2->( dbSeek(xFilial('SD2')+SF2->F2_DOC+SF2->F2_SERIE+SC5->C5_CLIENTE+SC5->C5_LOJACLI+SC6->C6_PRODUTO+aInfoItem[nI,4]) )

			If ! Empty(aProduto[nI, 19])
				SB8->( dbSeek(xFilial('SB8')+aProduto[nI, 2]+aProduto[nI, 19]) )

				// Ajuste: Marllon - 2015-06-16 - solicitacao: Borges - Retirar a Data de Validade
				// Ajuste: Assis  - 2015-12-11 - Incluiu Data Validade.

				aProduto[nI, 4] := AllTrim(aProduto[nI, 4])  + "-LT:"+Alltrim(SD2->D2_LOTECTL) + " V:" + Dtoc(SD2->D2_DTVALID)
				// ASSIS - 11/03/16  - incluiu aMed
				// Fazer Validacao se tem lote 
				//aMed[nI, 1] := SD2->D2_LOTECTL
				//aMed[nI, 2] := SD2->D2_QUANT
				//aMed[nI, 3] := SD2->D2_DFABRIC
				//aMed[nI, 4] := SD2->D2_DTVALID
				//aMed[nI, 5] := 0
				//  FINAL - ASSIS - 11/03/16

			Endif

			//  numero de serie
			SDB->( dbSetOrder(1) )  // DB_FILIAL+DB_PRODUTO+DB_LOCAL+DB_NUMSEQ+DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA+DB_ITEM
			If SDB->( dbSeek(xFilial('SDB')+SD2->D2_COD+SD2->D2_LOCAL+SD2->D2_NUMSEQ+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA) )

				// Assis 22/01/16 - colocado if para testar se tem o tamanho do n.serie é maior que zero.
				if  len(Alltrim(SDB->DB_NUMSERIE)) >0
					aProduto[nI, 4] := AllTrim(aProduto[nI, 4])  +  " SERIE: "+Alltrim(SDB->DB_NUMSERIE)
					// aProduto[nI, 4] += " SERIE: "+Alltrim(SDB->DB_NUMSERIE)
				endif


			EndIf

			dbSetOrder(1)
			SF4->( dbSeek(xFilial('SF4') + SD2->D2_TES) )

			aMsgTES := {SF4->F4_MENS1,SF4->F4_MENS2,SF4->F4_MENS3,SF4->F4_MENS4}
			For nT := 1 to Len(aMsgTES)
				If ! Empty(aMsgTES[nT])
					nPos := aScan( aMsgFormulas , aMsgTES[nT] )
					If nPos == 0
						aAdd( aMsgFormulas , aMsgTES[nT] )
						cMensCli += ' '+Iif(Empty(AllTrim(FORMULA(aMsgTES[nT]))), '', AllTrim(FORMULA(aMsgTES[nT])))
					Endif
				Endif
			Next

			// informacao do numero do Pedido de Vendas
			If aScan( aPedVen, {|x| x == SD2->D2_PEDIDO} ) <= 0
				aadd(aPedVen, SD2->D2_PEDIDO)
			EndIf


			///////////ICMS DESONERACAO
			If (cEmpAnt == "03" .and. cFilant == "0301") //DIEX - PR
				_nValdes  := 0
				dbSelectArea("CD2")
				If !(SD2->D2_TIPO $ "DB")
					dbSetOrder(1)
				Else
					dbSetOrder(2)
				EndIf
				CD2->(dbSeek(xFilial("CD2")+"S"+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_CLIENTE+SF2->F2_LOJA + PadR(SD2->D2_ITEM,4)+SD2->D2_COD))


				do while CD2->(!Eof()) .And. xFilial("CD2") == CD2->CD2_FILIAL .And.;
				"S" == CD2->CD2_TPMOV .And.;
				SF2->F2_SERIE == CD2->CD2_SERIE .And.;
				SF2->F2_DOC == CD2->CD2_DOC .And.;
				SF2->F2_CLIENTE == IIF(!SD2->D2_TIPO $ "DB",CD2->CD2_CODCLI,CD2->CD2_CODFOR) .And.;
				SF2->F2_LOJA == IIF(!SD2->D2_TIPO $ "DB",CD2->CD2_LOJCLI,CD2->CD2_LOJFOR) .And.;
				SD2->D2_ITEM == SubStr(CD2->CD2_ITEM,1,Len(SD2->D2_ITEM)) .And.;
				Alltrim(SD2->D2_COD) == Alltrim(CD2->CD2_CODPRO)

					do case

						case (AllTrim(CD2->CD2_IMP) == "ICM" .and. CD2->CD2_DESONE > 0)
						_nValdes += CD2->CD2_DESONE

					endcase

					dbSelectArea("CD2")
					CD2->(dbSkip())
				enddo

				//inserindo informacao do ICMs desoneracao na descricao do produto
				if (_nValdes > 0) //D2_DESCICM
					//aProduto[nI, 4] := aProduto[nI, 4] + " - Valor do ICMS Desonerado: R$  " + Transform(_nValdes , "@E 9,999,999.99") + " , Código Motivo da Desoneracao do ICMS: " + Alltrim(SF4->F4_MOTICMS) +  " "
					aProduto[nI, 4] := Alltrim(aProduto[nI, 4]) + " - Total c Imp. " + Alltrim(Transform(SD2->D2_TOTAL , "@E 9,999,999.99")) ;
					+ " ,ICMS DESON. " + Alltrim(Transform(_nValdes , "@E 9,999,999.99"))  + ", v. liq. " + Alltrim(Transform(SD2->D2_VALBRUT  , "@E 9,999,999.99")) 
					//Desconto rerferente isenção de ICMS - Total com imposto: xxxxx , valor do desconto: xxxx , valor liquido xxxxx , valor dispensado xxxx
					aProduto[nI, 4] := Alltrim(aProduto[nI, 4])
					_nValdes := 0

				endif

			endif
			////////////

		Next


		// informa pedidos de venda
		If Len(aPedVen) > 0
			cMensCli += '  Pedido(s): '
			For nP := 1 To Len(aPedVen)
				cMensCli += aPedVen[nP]+'/'
			Next nP
		EndIf

		// informa o codigo do cliente
		cMensCli += ' Cod. Cli : ' + SC5->C5_CLIENTE

		//------------------------------------------------------
		// leef - machado - ch 63203 - 07/11/22
		// percorre os itens da nota para o caso da nota atender mais de um pedido.
		aC5NUM:={}
		DbSelectArea("SC5")
		dbsetorder(1)
		For nI := 1 to Len(aInfoItem)
		    if ascan(ac5num, aInfoItem[nI,1])==0
			   SC5->( dbSeek(xFilial('SC5')+aInfoItem[nI,1]) )
               if !empty(sc5->C5_MENNOT2)
                  cMensCli:=cMensCli+"["+alltrim(sc5->C5_MENNOT2)+"]"
                  aadd(aC5NUM, aInfoItem[nI,1] )
               endif
			endif   
		next    
		//------------------------------------------------------

	Else

		// ===========================================================================
		// informacao de mensagens das TES
		DbSelectArea("SM4") // * Formulas
		dbSetOrder(1)
		DbSelectArea("SF4") // * Tipos de Entrada e Saida
		dbSetOrder(1)

		SD1->( dbSetOrder(1) )
		SD1->( dbSeek(xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA) )

		Do While !Eof() .and. xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA

			SF4->( dbSeek(xFilial('SF4') + SD1->D1_TES) )

			aMsgTES := {SF4->F4_MENS1,SF4->F4_MENS2,SF4->F4_MENS3,SF4->F4_MENS4}
			For nI := 1 to Len(aMsgTES)
				If ! Empty(aMsgTES[nI])
					nPos := aScan( aMsgFormulas , aMsgTES[nI] )
					If nPos == 0
						aAdd( aMsgFormulas , aMsgTES[nI] )
						cMensCli += Iif(Empty(AllTrim(FORMULA(aMsgTES[nI]))), '', AllTrim(FORMULA(aMsgTES[nI]))+'/p/')
					Endif
				Endif
			Next

			SD1->( dbSkip() )

		EndDo

	Endif

	// atualiza dados para o NFESEFAZ
	PARAMIXB[1]  := aProduto
	PARAMIXB[2]  := cMensCli
	PARAMIXB[14] := aMed

	RestArea( aAreaSF2 )
	RestArea( aAreaSD2 )
	RestArea( aAreaSF1 )
	RestArea( aAreaSD1 )
	RestArea( aAreaSF4 )
	RestArea( aAreaCD2 )
	RestArea( aArea )

Return( PARAMIXB )

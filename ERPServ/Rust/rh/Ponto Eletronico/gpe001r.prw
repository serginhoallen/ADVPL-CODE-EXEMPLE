#include 'fivewin.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GPE001R()ºAutor ³Luis Henrique Robustoº Data ³  23/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ IMPRESSAO DE CARTAO PONTO.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGPE (Gestao Pessoal)                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³ MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GPE001R()
Local	_cQuery		:= '' 
Private	aAreaSRJ	:= SRJ->(GetArea()),;
		cPerg		:= 'GPE01R',;
		cPerg2		:= 'GPE1RA',;
		oFont06 	:= TFont():New('Arial',9,06,.T.,.T.,5,.T.,5,.T.,.F.),;
		oFont10 	:= TFont():New('Arial',9,10,.T.,.T.,5,.T.,5,.T.,.F.),;
		oFont13 	:= TFont():New('Arial',9,13,.T.,.T.,5,.T.,5,.T.,.F.),;
		oFont14 	:= TFont():New('Arial',9,14,.T.,.T.,5,.T.,5,.T.,.F.),;
		oFont17 	:= TFont():New('Arial',9,17,.T.,.T.,5,.T.,5,.T.,.F.),;
		oFont20 	:= TFont():New('Arial',9,20,.T.,.T.,5,.T.,5,.T.,.F.),;
		cArqTemp	:= Criatrab(Nil,.F.),;
		nLin		:= 105,;
		nCol		:= 30,;
		nLinBar		:= 0,;
		nColBar		:= 0,;
		nPrint		:= 1,;
		nImpresso	:= 1,;
		aDados		:= {},;
		lExec		:= .f.

Private	aCpoBro 	:=	{	{'RA_OK',,OemToAnsi(' '),'  '},;
							{'RA_MAT',,OemToAnsi('Matricula'),'@!'},;
                   			{'RA_NOME',,OemToAnsi('Nome'),'@!'}	},;
		lInverte	:= .t.,;
		cMarca    	:= GetMark()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta os parametros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AjustaSX1()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz as perguntas ao usuário.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Pergunte(cPerg,.t.)
		Private	cMatIni	:= mv_par01,;		// Matricula Inicial
				cMatFim	:= mv_par02			// Matrocula Final		
				lManual	:= (Empty(cMatIni).and.Empty(cMatFim))

		If	( lManual )
			While	Pergunte(cPerg2,.t.)
					aAdd(aDados,{mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07})
					If	! MsgYesNo(OemToAnsi('Deseja continuar e imprimir outro ?'))
						Exit
					EndIf
			End
		EndIf

		If	( ! lManual ) // Caso nao seja manual

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a query com os registros. !³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cQuery	:= "SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CIC, SRA.RA_RG, "
			_cQuery	+= "SRA.RA_ADMISSA, SRA.RA_CODFUNC, SRA.RA_APELIDO, '  ' RA_OK "
			_cQuery	+= "FROM " + RetSqlName('SRA') + ' SRA '
			_cQuery	+= "WHERE SRA.RA_FILIAL = '" + xFilial('SRA') + "' "
			_cQuery	+= "AND SRA.RA_MAT >= '" + cMatIni + "' AND SRA.RA_MAT <= '" + cMatFim + "' "
			_cQuery	+= "AND SRA.D_E_L_E_T_ <> '*'"
			_cQuery	+= "ORDER BY SRA.RA_FILIAL, SRA.RA_MAT "
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),'TRA',.F.,.T.)
			
			TcSetField('TRA','RA_ADMISSA','D')
			TRA->(DbGoTop())
	
			Copy to &cArqTemp
	
			TRA->(DbCloseArea())
	
			DbUseArea(.t.,,cArqTemp,'TRA',Nil,.f.)
			TRA->(DbGoTop())
	
			DEFINE MSDIALOG oDlg TITLE OemToAnsi('Seleção dos Funcionários') From 001,001 To 400,360 Of oMainWnd Pixel
		 	oMark:=MsSelect():New('TRA','RA_OK',,aCpoBro,@lInverte,@cMarca,{5,5,165,175})
			oMark:oBrowse:Refresh()
			DEFINE SBUTTON FROM 180, 100 TYPE 01 ACTION (lExec:=.T.,oDlg:End()) ENABLE Of oDlg
			DEFINE SBUTTON FROM 180, 130 TYPE 02 ACTION (lExec:=.F.,oDlg:End()) ENABLE Of oDlg
			ACTIVATE MSDIALOG oDlg CENTERED
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso for abortado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	( ! lExec )
				TRA->(DbCloseArea())
				Ferase(cArqTemp+GetDbExtension())
				Return
			EndIf
	
			TRA->(DbGoTop())
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe registro para impressao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	TRA->( Eof() )
				Help('',1,'GPE001R',,OemToAnsi('Nenhum funcionário encontrado.'),1)
				TRA->(DbCloseArea())
				Return
			Else
				While	TRA->( ! Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Elementos da Array:³
						//³                   ³
						//³1) Matricula       ³
						//³2) Nome            ³
						//³3) CFP             ³
						//³4) RG              ³
						//³5) Admissao        ³
						//³6) Cod. da Funcao  ³
						//³7) Nome do Func.   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If	TRA->(Marked('RA_OK'))
							aAdd(aDados,{TRA->RA_MAT, Iif(Empty(TRA->RA_APELIDO),TRA->RA_NOME,TRA->RA_APELIDO), TRA->RA_CIC, TRA->RA_RG, TRA->RA_ADMISSA, TRA->RA_CODFUNC, TRA->RA_NOME})
						EndIf
					TRA->(DbSkip())
				End
				TRA->(DbCloseArea())
			EndIf
	
			Ferase(cArqTemp+GetDbExtension())
	
        EndIf

		If	( Len(aDados) == 0 )
			Help('',1,'GPE001R',,OemToAnsi('Nenhum registro marcado. '),1)
			Return
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia a impressao do cartao ponto.!³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPr:=TMSPrinter():New('Impressão de Cartões Ponto')
		oPr:SetPortrait()

		While	( nImpresso <= Len(aDados) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³F R E N T  E     D O    C A R T A O³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPr:StartPage()

				nCol := 30
				nLin := 105

				For nx:=1 to 3

					For nf:=1 to 3

						If	( nImpresso <= Len(aDados) )

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Imprime os dados do Cartao Ponto.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							oPr:SayBitmap(nLin,nCol,GetSrvProfString('Startpath','')+'rtlibgpe.bmp',780,1060)
							oPr:Say(nLin+795,nCol+395,AllTrim(SubStr(aDados[nImpresso][2],1,15)),oFont20,nCol+395,,,2)
							If	Len(aDados[nImpresso][6]) <= 6
								DbSelectArea('SRJ')
								SRJ->(DbSetOrder(1))
								If	SRJ->(DbSeek(xFilial('SRJ')+aDados[nImpresso][6]))
									oPr:Say(nLin+930,nCol+395,Capital(SRJ->RJ_DESC),oFont14,nCol+395,,,2)
								EndIf
							Else
								oPr:Say(nLin+930,nCol+395,aDados[nImpresso][6],oFont14,nCol+395,,,2)
							EndIf

							nImpresso++
							nPrint++

							nCol += 782

						EndIf

					Next nf

					nCol := 30
					nLin += 1100

				Next nx

				oPr:EndPage()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³V E R S O      D O      C A R T A O³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPr:StartPage()

				nCol 	:= 30
				nLin 	:= 105
				nLinBar	:= 4.30
				nColBar	:= 0.80
				nImpresso := nImpresso - (nPrint-1)
				nPrint	:= 1

				For nx:=1 to 3

					For nf:=1 to 3

						If	( nImpresso <= Len(aDados) )

							oPr:SayBitmap(nLin,nCol,GetSrvProfString('Startpath','')+'rtlicgpe.bmp',0780,1060)

							oPr:Box(nLin+075,nCol+040,nLin+175,nCol+710)
							oPr:Say(nLin+080,nCol+060,'Nome:',oFont06)
							oPr:Say(nLin+110,nCol+060,aDados[nImpresso][7],oFont10)

							oPr:Box(nLin+195,nCol+040,nLin+295,nCol+390)
							oPr:Say(nLin+200,nCol+060,'C.P.F:',oFont06)
							oPr:Say(nLin+240,nCol+060,TransForm(aDados[nImpresso][3],'@R 999.999.999-99'),oFont10)
							oPr:Box(nLin+195,nCol+410,nLin+295,nCol+710)
							oPr:Say(nLin+200,nCol+430,'R.G.:',oFont06)
							oPr:Say(nLin+240,nCol+430,aDados[nImpresso][4],oFont10)

							oPr:Box(nLin+315,nCol+040,nLin+415,nCol+460)
							oPr:Say(nLin+320,nCol+060,'Loja do Grupo:',oFont06)
							oPr:Say(nLin+360,nCol+060,AllTrim(Capital(SM0->M0_CIDCOB))+'/'+AllTrim(SM0->M0_ESTCOB),oFont10)
							oPr:Box(nLin+315,nCol+430,nLin+415,nCol+710)
							oPr:Say(nLin+320,nCol+450,'Admissão:',oFont06)
							oPr:Say(nLin+360,nCol+450,Dtoc(aDados[nImpresso][5]),oFont10)

							oPr:Box(nLin+625,nCol+040,nLin+720,nCol+710)
							oPr:Say(nLin+625,nCol+060,OemToAnsi('Fone Emergência:'),oFont06)
							oPr:Say(nLin+655,nCol+210,'(66) 511-8800',oFont17)
							oPr:Say(nLin+745,nCol+310,SubStr(aDados[nImpresso][1],2,Len(aDados[nImpresso][1])),oFont14)

							MsBar("CODE3_9",nLinBar,nColBar,SubStr(aDados[nImpresso][1],2,Len(aDados[nImpresso][1])),oPr,.f.,,,0.0254,0.91,,,'A',.f.)

							nImpresso++

							nCol += 782
							nColBar += 3.3

						EndIf

					Next nf

					nCol := 30
					nLin += 1100

					nColBar := 0.80
					nLinBar += 4.68

				Next nx

				oPr:EndPage()

		End

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finaliza a Impressao. !³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPr:EndPage()
		oPr:Preview()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Restaura a area anterior ao processamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RestArea(aAreaSRJ)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GPE001R  ºAutor ³Luis Henrique Robustoº Data ³  23/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para atualizar o arquivo de perguntas do SX1        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao Principal                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³ MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()
Local	aRegs   := {},;
		_sAlias := Alias(),;
		nX

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Campos a serem grav. no SX1³
		//³aRegs[nx][01] - X1_GRUPO   ³
		//³aRegs[nx][02] - X1_ORDEM   ³
		//³aRegs[nx][03] - X1_PERGUNTE³
		//³aRegs[nx][04] - X1_PERSPA  ³
		//³aRegs[nx][05] - X1_PERENG  ³
		//³aRegs[nx][06] - X1_VARIAVL ³
		//³aRegs[nx][07] - X1_TIPO    ³
		//³aRegs[nx][08] - X1_TAMANHO ³
		//³aRegs[nx][09] - X1_DECIMAL ³
		//³aRegs[nx][10] - X1_PRESEL  ³
		//³aRegs[nx][11] - X1_GSC     ³
		//³aRegs[nx][12] - X1_VALID   ³
		//³aRegs[nx][13] - X1_VAR01   ³
		//³aRegs[nx][14] - X1_DEF01   ³
		//³aRegs[nx][15] - X1_DEF02   ³
		//³aRegs[nx][16] - X1_DEF03   ³
		//³aRegs[nx][17] - X1_F3      ³
		//³aRegs[nx][18] - X1_CNT01   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria uma array, contendo todos os valores...³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aRegs,{cPerg,'01','Matricula Inicial  ?','Matricula Inicial  ?','Matricula Inicial  ?','mv_ch1','C', 6,0,1,'G','','mv_par01','','','','SRA',''})
		aAdd(aRegs,{cPerg,'02','Matricula Final    ?','Matricula Final    ?','Matricula Final    ?','mv_ch2','C', 6,0,0,'G','','mv_par02','','','','SRA',''})

		aAdd(aRegs,{cPerg2,'01','Matricula          ?','Matricula          ?','Matricula          ?','mv_ch1','C', 6,0,1,'G','','mv_par01','','','','',''})
		aAdd(aRegs,{cPerg2,'02','Apelido            ?','Apelido            ?','Apelido            ?','mv_ch2','C',14,0,0,'G','','mv_par02','','','','',''})
		aAdd(aRegs,{cPerg2,'03','C.P.F.             ?','C.P.F.             ?','C.P.F.             ?','mv_ch3','C',14,0,0,'G','','mv_par03','','','','',''})
		aAdd(aRegs,{cPerg2,'04','R.G.               ?','R.G.               ?','R.G.               ?','mv_ch4','C',12,0,0,'G','','mv_par04','','','','',''})
		aAdd(aRegs,{cPerg2,'05','Admissao           ?','Admissao           ?','Admissao           ?','mv_ch5','D', 8,0,0,'G','','mv_par05','','','','',''})
		aAdd(aRegs,{cPerg2,'06','Desc. Funcao       ?','Desc. Funcao       ?','Desc. Funcao       ?','mv_ch6','C',22,0,0,'G','','mv_par06','','','','',''})
		aAdd(aRegs,{cPerg2,'07','Nome Completo      ?','Nome Completo      ?','Nome Completo      ?','mv_ch6','C',26,0,0,'G','','mv_par07','','','','',''})

		DbSelectArea('SX1')
		SX1->(DbSetOrder(1))
		For nX:=1 to Len(aRegs)
			If	RecLock('SX1',Iif(!SX1->(DbSeek(aRegs[nx][01]+aRegs[nx][02])),.t.,.f.))
				Replace SX1->X1_GRUPO		With aRegs[nx][01]
				Replace SX1->X1_ORDEM   	With aRegs[nx][02]
				Replace SX1->X1_PERGUNTE	With aRegs[nx][03]
				Replace SX1->X1_PERSPA		With aRegs[nx][04]
				Replace SX1->X1_PERENG		With aRegs[nx][05]
				Replace SX1->X1_VARIAVL		With aRegs[nx][06]
				Replace SX1->X1_TIPO		With aRegs[nx][07]
				Replace SX1->X1_TAMANHO		With aRegs[nx][08]
				Replace SX1->X1_DECIMAL		With aRegs[nx][09]
				If	( ! Found() )
					Replace SX1->X1_PRESEL		With aRegs[nx][10]
				EndIf	
				Replace SX1->X1_GSC			With aRegs[nx][11]
				Replace SX1->X1_VALID		With aRegs[nx][12]
				Replace SX1->X1_VAR01		With aRegs[nx][13]
				Replace SX1->X1_DEF01		With aRegs[nx][14]
				Replace SX1->X1_DEF02		With aRegs[nx][15]
				Replace SX1->X1_DEF03		With aRegs[nx][16]
				Replace SX1->X1_F3   		With aRegs[nx][17]
				MsUnlock('SX1')
			Else
				Help('',1,'REGNOIS')
			EndIf
		Next nX

Return
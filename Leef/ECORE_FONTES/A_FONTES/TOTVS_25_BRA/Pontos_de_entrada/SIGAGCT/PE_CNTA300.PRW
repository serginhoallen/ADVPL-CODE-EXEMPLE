#Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
User Function CNTA300()

	Local aParam     := PARAMIXB
	Local xRet       := .T.
	Local oObj       := ''
	Local cIdPonto   := ''
	Local cIdModel   := ''
	//Local lIsGrid    := .F.
	//Local nLinha     := 0
	Local nQtdLinhas := 0
	Local cMsg       := ''
	If aParam == NIL
		Return .t.
	End

	#ifdef SPANISH
		#define LEEF001 "Confirmar el recálculo de los períodos de trabajo??"
		#define LEEF002 "Atención"
		#define LEEF003 "Fecha de inicio del trabajo no especificada"
		#define LEEF004 "Parte "
		#define LEEF005 " no debe haber intervalo de días"
		#define LEEF006 "La primera fecha de medición debe ser el 01 o el 16 del mes"
		#define LEEF007 "Tipo de medida no encontrado: "
		#define LEEF008 "Se han ajustado las fechas de inicio y finalización del trabajo en el cronograma físico y financiero"
		#define LEEF009 "inicio del trabajo: "
		#define LEEF010 "Fin del trabajo: "
		#define LEEF011 "Calendario: "
		#define LEEF012 "Las fechas de inicio y finalización del Programa físico se han modificado de acuerdo con el contenido del Programa financiero."
		#define LEEF013 "Fechas de inicio y finalización"
		#define LEEF014 "¿Quieres ir a Vigente?"
	#else
		#ifdef ENGLISH
			#define LEEF001 "Confirm Recalculation of Work Periods??"
			#define LEEF002 "Attention"
			#define LEEF003 "Date of Work Start Not Specified"
			#define LEEF004 "Portion "
			#define LEEF005 " shall not have days interval"
			#define LEEF006 "First Measurement Date must be 01 or 16 of the month"
			#define LEEF007 "Measurement Type Not Found: "
			#define LEEF008 "Dates Start and End Working in Physical and Financial Timetable were adjusted"
			#define LEEF009 "Start Work: "
			#define LEEF010 "Finish work: "
			#define LEEF011 "Calendar: "
			#define LEEF012 "The start and end dates of the Physical Schedule were changed according to the content of the Financial Schedule"
			#define LEEF013 "Start and End Dates"
			#define LEEF014 "Do you want to make it effective?"
		#else
			#define LEEF001 "Confirme o recálculo dos períodos de trabalho??"
			#define LEEF002 "Atenção"
			#define LEEF003 "Data de início do trabalho não especificada"
			#define LEEF004 "Parcela "
			#define LEEF005 " não deve ter intervalo de dias"
			#define LEEF006 "Data da Primeira Medição deve ser 01 ou 16 do mês"
			#define LEEF007 "Tipo de Medição Não Encontrado: "
			#define LEEF008 "As datas de início e término do trabalho no cronograma físico e financeiro foram ajustadas"
			#define LEEF009 "Inicio do trabalho: "
			#define LEEF010 "Final do Trabalho: "
			#define LEEF011 "Calendario: "
			#define LEEF012 "As datas de início e término do Cronograma Físico foram alteradas de acordo com o conteúdo do Cronograma Financeiro"
			#define LEEF013 "Datas de início e fim"
			#define LEEF014 "Queres passar para Vigente ?"
		#endif
	#endif


	oObj       := aParam[1]
	cIdPonto   := aParam[2]
	cIdModel   := aParam[3]

	If     cIdPonto ==  'MODELPOS'

		cMsg := 'Chamada na validação total do modelo (MODELPOS).' + " "
		cMsg += 'ID '  + cIdModel + " "

		//If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
		//	Help( ,, 'Help',, 'O MODELPOS retornou .F.', 1, 0 )
		//EndIf

	ElseIf cIdPonto ==  'FORMPOS'
		cMsg := 'Chamada na validação total do formulário (FORMPOS).' + " "
		cMsg += 'ID '  + cIdModel + " "
		//If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
		//	Help( ,, 'Help',, 'O FORMPOS retornou .F.', 1, 0 )
		//EndIf

	ElseIf cIdPonto ==  'FORMLINEPRE'
		//SETVALUE
		If aParam[5] == 'DELETE'
			cMsg := 'Chamada na pre validação da linha do formulário (FORMLINEPRE).' + " "
			cMsg += 'Onde esta se tentando deletar uma linha' + " "
			cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) +' linha(s).' + " "
			//cMsg += 'Posicionado na linha ' + Alltrim( aParam[4] ) + " "
			//cMsg += 'e no campo ' + aParam[6] + " "
			cMsg += 'ID '  + cIdModel + " "

			//If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
			//	Help( ,, 'Help',, 'O FORMLINEPRE retornou .F.', 1, 0 )
			//EndIf

		EndIf

	ElseIf cIdPonto ==  'FORMLINEPOS'
		cMsg := 'Chamada na validação da linha do formulário (FORMLINEPOS).' + " "
		cMsg += 'ID '  + cIdModel + " "
		cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + " "
		cMsg += 'Posicionado na linha ' + Alltrim( Str( aParam[4]) ) + " "
		//If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
		//	Help( ,, 'Help',, 'O FORMLINEPOS retornou .F.', 1, 0 )
		//EndIf
	ElseIf cIdPonto ==  'MODELCOMMITNTTS'

		//ApMsgInfo('Chamada apos a gravação total do modelo e fora da transação (MODELCOMMITNTTS).'  + " " + 'ID '  + cIdModel)
		if CN9->CN9_SITUAC == '02' .or. CN9->CN9_SITUAC == '07'
			IF msgbox(LEEF014,LEEF002,"YESNO")
				CN100Situac("CN9",cn9->(Recno()),4,'05',.F.)
			endif
		endif
	ElseIf cIdPonto ==  'MODELCOMMITTTS'
		aSAVArea:=getarea()
		//ApMsgInfo('Chamada apos a gravação total do modelo e dentro da transação (MODELCOMMITTTS).' + " " + 'ID '  + cIdModel )
		dLogInicio:=ctod("31/12/50")
		dLogFim   :=ctod("")
		RECLOCK("CN9",.F.)
		CN9->CN9_NOMCLI:=POSICIONE("SA1",1,XFILIAL("SA1")+POSICIONE("CNC",1,xFilial("CNC")+CN9->CN9_NUMERO+CN9->CN9_REVISA,"CNC_CLIENT+CNC_LOJACL"),"A1_NOME")
		CN9->CN9_DTFIM :=CN9->CN9_DTFIME
		MSUNLOCK()
		IF msgbox(LEEF001,LEEF002,"YESNO")

			cMedTp:=Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")
			If cMedTp == "A" //CONTRATOS ATLASSIAN
				aPeriods:=U_fCalPer(CN9->CN9_PIPEL,CN9->CN9_TRAIN,CN9->CN9_DTINIC,CN9_BILSTA,CN9_DTFIME)
				nDiasAtlas:=0
				nVlrAtlas:=0
			end

			lENTROU:=.f.
			dDataI:=CN9->CN9_DTINIT
			dDataF:=CN9->CN9_DTINIT
			If Empty(CN9->CN9_DTINIT)
				Alert(LEEF003)
				restarea(aSAVArea)
				return .t.
			End

			//CNA - planilhas - cada uma tem seu cronograma
			//--------------------------------------------
			dbSelectArea("CNA")
			dbsetORder(1)
			dbSeek(xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA)
			While CNA_FILIAL+CNA_CONTRA+CNA_REVISA== xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA .AND. !EOF()

				//CNF - localizo o cronograma financeiro desta planilha
				//----------------------
				lPrim:=.t.
				aTotDistr:={}

				nTotDias:=0
				dbSelectArea("CNF")
				dbSetOrder(3)
				dbSeek(xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG)
				WHILE CNF_FILIAL+CNF_CONTRA+CNF_REVISA+CNF_NUMERO == xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG .AND. !EOF()
					If cnf->cnf_diapar==0
						Alert(LEEF004+CNF->CNF_PARCEL+LEEF005)
						restarea(aSAVArea)
						Return .t.
					End
					lEntrou:=.T.
					dDataMed:=CNF->CNF_PRUMED
					//------------------------
					//calculo das dates do periodo de trabalho e gravo na CNF
					//-------------------------------------------------------
					IF cMedTp=="1"
						If lPrim
							dDataI := CN9->CN9_DTINIT
							//manoel 25/10
							//dDataI := IF(CN9->CN9_DTINIT > (CNF->CNF_PRUMED - CNF->CNF_DIAPAR) , CN9->CN9_DTINIT , (CNF->CNF_PRUMED - CNF->CNF_DIAPAR) )
							//dDataF := if((CNF->CNF_PRUMED - 1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (CNF->CNF_PRUMED - 1) )
							dDataF:= IF((CNF->CNF_PRUMED - 1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (CNF->CNF_PRUMED - 1) )
							dLogInicio:=dDataI
							dLogFim   :=dDataF
							lPrim  :=.F.
						Else
							dDataI:= dDataF + 1
							dDataF:= IF((CNF->CNF_PRUMED - 1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (CNF->CNF_PRUMED - 1) )
							//manoel 25/10
							//dDataF:=  IF((dDataI + CNF->CNF_DIAPAR -1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (dDataI + CNF->CNF_DIAPAR -1) )
							dLogFim  :=dDataF
						End

					ELSEIF cMedTp$"2/3/4/5/6/7/8/9" ////MONTHLY - DEDICATED RESOURCE //recorring hourly  //BUCKET OF HOURS WITHOUT CAP // BUCKET OF HOURS WITH CAP
						//PROJECT - FIXED   //NON-REFUNDABLE RETAINER/HOURS //NON-REFUNDABLE RETAINER/money
						//RECURRING - FIXED
						If lPrim
							dDataI := CN9->CN9_DTINIT
							dDataF := CNF->CNF_PRUMED - 1
							dLogInicio:=dDataI
							dLogFim   :=dDataF
							lPrim  :=.F.
						Else
							dDataI:= dDataF + 1
							dDataF:=  IF (CNF->CNF_PRUMED - 1 > CN9->CN9_DTFIM , CN9->CN9_DTFIM, CNF->CNF_PRUMED - 1 )
							dLogFim  :=dDataF
						End

					ELSEIF cMedTp == "A"
						If lPrim
							dDataMed:=CNF->CNF_PRUMED
							lPrim  :=.F.
						else
							dDataMed:= dPrxMed
						End

						nDay:=Day(dDataMed)
						nMes:=Month(dDataMed)
						nAno:=Year(dDataMed)

						If nDay==16
							dDataI  :=CTOD("01/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))
							dDataF  :=CTOD("15/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

							nMes++
							If nMes==13
								nAno++
								nMes:=1
							End
							dPrxMed :=CTOD("01/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

						Elseif nDay==1
							dPrxMed :=CTOD("16/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

							nMes--
							If nMes=0
								nAno--
								nMes:=12
							End
							dDataI:=CTOD("16/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))
							dDataF:=lastday(dDataI,0)


						else
							If lPrim
								Alert(LEEF006)
							End
						End
						dLogFim  :=dDataF

						dLogInicio:=If(dDataI < dLogInicio.or.dLogInicio==ctod("31/12/50"), dDataI, dLogInicio)
						dLogFim   :=If(dDataF > dLogFim   , dDataF, dLogFim)

					Else
						Alert(LEEF007+cMedTp+'  '+CN9->CN9_TPCTO+'  '+CN9->CN9_NUMERO)
						dDataI := Ctod("")
						dDataF := Ctod("")
						dLogInicio:=dLogFim:= Ctod("")

					END

					//-------------------------------------------------
					//PROCURO PARA VER SE EXISTE CRONOGRAMA FISICO
					//AJUSTO A QTD DE HORAS E VALOR DA PARCELA conforme o tipo de medição
					//CNB - produtos da planilha
					//-------------------------------------------------
					DBSELECTAREA("CNB")
					dbSetOrder(1)
					dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA
					While !eof() .and. xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO == CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO

						nQtdParc:=Round(CNB->CNB_QUANT / CNF->CNF_MAXPAR,4)
						nVLrParc:=Round(CNB->CNB_VLTOT / CNF->CNF_MAXPAR,2)
						nVlrTotP:=0
						If nTotDias==0
							nTotDias:=CNB->CNB_QUANT
						End

						dbSelectArea("CNS")
						dbSetOrder(1)
						dbSeek(xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM)
						While !EOF().AND. CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM == xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM

							//---------------------------------------------------------
							//somo as quantidades para depois poder fazer o ajuste na ultima parcela
							//-------------------------------------------------------------------------------------------
							nPos := aScan(aTotDistr,{|x| x[1] == CNB->CNB_ITEM })
							If nPos==0
								Aadd(aTotDistr,{CNB->CNB_ITEM,0})
								nPos:=Len(aTotDistr)
							End
							aTotDistr[nPos,2]:=aTotDistr[nPos,2]+nQtdParc

							IF cMedTp<>'1' .and. VAL(CNS->CNS_PARCEL) == CNF->CNF_MAXPAR
								nPos := aScan(aTotDistr,{|x| x[1] == CNB->CNB_ITEM })
								nTotDistr:=0
								If nPos<>0
									nTotDistr:=aTotDistr[nPos,2]
								End
								If nTotDistr<>CNB->CNB_QUANT
									nQtdParc:=nQtdParc + ( CNB->CNB_QUANT - nTotDistr )
								end
							End

							Reclock("CNS",.F.)

							IF cMedTp=='1'
								nDiasTrab:= U_DiasUteis(dDataI,dDataF,CN9->CN9_CALEND)

								IF VAL(CNS->CNS_PARCEL) <> CNF->CNF_MAXPAR
									CNS->CNS_PRVQTD:=nDiasTrab*8
									nTotDias:=nTotDias-(nDiasTrab*8)
								else
									//CNS->CNS_PRVQTD:=nTotDias
									CNS->CNS_PRVQTD:=nDiasTrab*8
								end

							ELSEIF cMedTp=="2"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="3"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="4"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="5"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="6"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="7"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="8"
								CNS->CNS_PRVQTD:=nQtdParc
							ELSEIF cMedTp=="9"
								CNS->CNS_PRVQTD:=nQtdParc
							END

							CNS->CNS_DTINIT:=dDataI
							CNS->CNS_DTFIMT:=dDataF
							CNS->CNS_SLDQTD:=CNS->CNS_PRVQTD - CNS->CNS_RLZQTD
							msUnlock()

							nVlrTotP+=(CNS->CNS_PRVQTD * CNB->CNB_VLUNIT)

							dbSelectArea("CNS")
							dbSkip()

						END

						dbSelectArea('CNB')
						dbskip()
					End

					If nVlrTotP==0 .and.  cMedTp<>'1'
						nVlrTotP:=CNF->CNF_VLPREV
					End

					Reclock("CNF",.f.)

					CNF->CNF_DTAINI:=dDataI
					CNF->CNF_DTAFIM:=dDataF
					CNF->CNF_PRUMED:=dDataMed

					IF cMedTp=='1'

						CNF->CNF_VLPREV:=nVlrTotP
						CNF->CNF_SALDO :=CNF->CNF_VLPREV - CNF->CNF_VLREAL

					ELSEIF cMedTp$"2/3/4/7/8/9" ////MONTHLY - DEDICATED RESOURCE //recorring hourly  //BUCKET OF HOURS WITHOUT CAP // BUCKET OF HOURS WITH CAP
						//PROJECT - FIXED   //NON-REFUNDABLE RETAINER/HOURS //NON-REFUNDABLE RETAINER/money
						//RECURRING - FIXED
						CNF->CNF_VLPREV:=nVlrTotP
						CNF->CNF_SALDO :=CNF->CNF_VLPREV - CNF->CNF_VLREAL

					ELSEIf cMedTp == "A" //CONTRATOS ATLASSIAN

						DBSELECTAREA("CNB")
						dbSetOrder(1)
						dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA

						dbSelectArea("CNF")

						dDtIPipe:=IF(aPeriods[1,1]> CNF->CNF_DTAINI , aPeriods[1,1], CNF->CNF_DTAINI)
						dDtFPipe:=if(aPeriods[1,2]< CNF->CNF_DTAFIM , aPeriods[1,2] ,CNF->CNF_DTAFIM)

						dDtITrai:=IF(aPeriods[2,1]> CNF->CNF_DTAINI , aPeriods[2,1], CNF->CNF_DTAINI)
						dDtFTrai:=if(aPeriods[2,2]< CNF->CNF_DTAFIM , aPeriods[2,2] ,CNF->CNF_DTAFIM)

						dDtIFull:=IF(aPeriods[3,1]> CNF->CNF_DTAINI , aPeriods[3,1], CNF->CNF_DTAINI)
						dDtFFull:=if(aPeriods[3,2]< CNF->CNF_DTAFIM , aPeriods[3,2] ,CNF->CNF_DTAFIM)

						nPipeL := U_DiasUteis(dDtIPipe,dDtFPipe,CN9->CN9_CALEND)
						nTrain := U_DiasUteis(dDtITrai,dDtFTrai,CN9->CN9_CALEND)
						nFull  := U_DiasUteis(dDtIFull,dDtFFull,CN9->CN9_CALEND)

						nUteis := U_DiasUteis(iF(CNF->CNF_DTAINI<CN9->CN9_DTINIC,CN9->CN9_DTINIC,CNF->CNF_DTAINI),IF(CNF->CNF_DTAFIM>CN9->CN9_DTFIME,CN9->CN9_DTFIME,CNF->CNF_DTAFIM ),CN9->CN9_CALEND)

						nVlrDUtil:= CNB->CNB_RATE / 2 /nUteis

						// cnb_rate será valor mes
						//cada parcela valor/dia util variavel
						//a partir proporcionalizar pipe, train e ful

						nValParc:= (nPipeL * 0) + Round(( nTrain * nVlrDUtil * CN9->CN9_RATEP/100 ) + ( nFull * nVlrDUtil ) ,2)

						nDiasAtlas+=(nTrain + nFull)
						nVlrAtlas +=nValParc

						MSGBOX(	'Pipeline = '+Dtoc(aPeriods[1,1])+" "+Dtoc(aPeriods[1,2])+chr(10)+chr(13)+;
							'Training = '+Dtoc(aPeriods[2,1])+" "+Dtoc(aPeriods[2,2])+chr(10)+chr(13)+;
							'Full = '+Dtoc(aPeriods[3,1])+" "+Dtoc(aPeriods[3,2])+chr(10)+chr(13)+;
							'Parcela = '+Dtoc(CNF->CNF_DTAINI)+" "+Dtoc(CNF->CNF_DTAFIM)+chr(10)+chr(13)+;
							'Medição = '+Dtoc(CNF->CNF_PRUMED)+chr(10)+chr(13)+;
							'Per Pipeline Parc = '+Dtoc(dDtIPipe)+" "+Dtoc(dDtFPipe)+"  Uteis="+str(nPipeL,2)+chr(10)+chr(13)+;
							'Per Training Parc = '+Dtoc(dDtITrai)+" "+Dtoc(dDtFTrai)+"  Uteis="+str(nTrain,2)+chr(10)+chr(13)+;
							'Per Full Parc = '+Dtoc(dDtIFull)+" "+Dtoc(dDtFFull)+"  Uteis="+str(nFull,2)+chr(10)+chr(13)+;
							'Rate $ = '+Str(CNB->CNB_RATE,11,2)+'  % Train '+Str(CN9->CN9_RATEP,11,2)+ chr(10)+chr(13)+;
							'Dias Uteis = '+Str(nUteis,10) + chr(10)+chr(13)+;
							'Parcela = '+Str(nValParc,11,2)+chr(10)+chr(13)         )

						CNF->CNF_VLPREV := nValParc
						CNF->CNF_SALDO  := nValParc
						CNF->CNF_COMPET :=STRZERO(month(CNF->CNF_DTAINI),2)+"/"+STRZERO(year(CNF->CNF_DTAINI),4)

					END
					MSUnlock()

					dbSelectArea("CNF")
					dbskip()
				End
				//----------------------------
				//para contratos da Atlassian, ajusto os itens da Planilha
				//-------------------------------------------------
				If cMedTp=='A' .and. nVlrAtlas > 0
					DBSELECTAREA("CNB")
					dbSetOrder(1)
					dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA
					While !eof() .and. xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO == CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO

						RECLOCK("CNB",.F.)
						CNB->CNB_QUANT :=nVlrAtlas
						CNB->CNB_VLUNIT:=1
						CNB->CNB_VLTOT :=nVlrAtlas
						CNB->CNB_SLDMED:=nVlrAtlas
						CNB->CNB_SLDREC:=nVlrAtlas
						CNB->CNB_QTDORI:=nVlrAtlas

						dbSKip()
					End

					RECLOCK("CNA",.F.)
					CNA->CNA_VLTOT:=nVlrAtlas
					CNA->CNA_SALDO:=nVlrAtlas
					MSUNLOCK()
				end

				dbSelectarea("CNA")
				dbSKip()
			End

			If lEntrou
				If cMedTp=='A'
					reclock("CN9",.f.)
					CN9->CN9_VLINI :=nVlrAtlas
					CN9->CN9_VLATU :=nVlrAtlas
					MSUNLOCK()
				end
				ApMsgInfo(LEEF008+chr(13)+Chr(10)+;
					LEEF009+Dtoc(dLogInicio)+Chr(13)+Chr(10)+;
					LEEF010+Dtoc(dLogFim)+Chr(13)+Chr(10)+;
					LEEF011+CN9->CN9_CALEND )
			End
		else
			//SOMENTE atualizo as datas do crono fisco com as datas digitadas no crono financeiro
			dbSelectArea("CNA")
			dbsetORder(1)
			dbSeek(xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA)
			While CNA_FILIAL+CNA_CONTRA+CNA_REVISA== xFilial("CNA")+CN9->CN9_NUMERO+CN9->CN9_REVISA .AND. !EOF()

				//CNF - localizo o cronograma financeiro desta planilha
				//----------------------
				dbSelectArea("CNF")
				dbSetOrder(3)
				dbSeek(xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG)
				WHILE CNF_FILIAL+CNF_CONTRA+CNF_REVISA+CNF_NUMERO == xFilial("CNF")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG .AND. !EOF()

					//PROCURO PARA VER SE EXISTE CRONOGRAMA FISICO
					//AJUSTO A QTD DE HORAS E VALOR DA PARCELA conforme o tipo de medição
					//CNB - produtos da planilha
					//-------------------------------------------------
					DBSELECTAREA("CNB")
					dbSetOrder(1)
					dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA
					While !eof() .and. xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO == CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO

						dbSelectArea("CNS")
						dbSetOrder(1)
						dbSeek(xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM)
						While !EOF().AND. CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM == xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM
							Reclock("CNS",.F.)

							CNS->CNS_DTINIT:=CNF->CNF_DTAINI
							CNS->CNS_DTFIMT:=CNF->CNF_DTAFIM
							msUnlock()

							dbSelectArea("CNS")
							dbSkip()

						END

						dbSelectArea('CNB')
						dbskip()
					End

					dbSelectArea("CNF")
					dbskip()
				End

				dbSelectarea("CNA")
				dbSKip()
			End
			MSGINFO(LEEF012,LEEF013)
		endif
		restarea(aSAVArea)

	ElseIf cIdPonto ==  'FORMCOMMITTTSPRE'
		//ApMsgInfo('Chamada Antes da gravação da tabela do formulário (FORMCOMMITTTSPRE).'  + " " + 'ID '  + cIdModel)

	ElseIf cIdPonto ==  'FORMCOMMITTTSPOS'
		//IF cIdModel=='CN9MASTER'
		RECLOCK("CN9",.F.)
		CN9->CN9_NOMCLI:=POSICIONE("SA1",1,XFILIAL("SA1")+POSICIONE("CNC",1,xFilial("CNC")+CN9->CN9_NUMERO+CN9->CN9_REVISA,"CNC_CLIENT+CNC_LOJACL"),"A1_NOME")
		CN9->CN9_DTFIM :=CN9->CN9_DTFIME
		MSUNLOCK()
		//End

	ElseIf cIdPonto ==  'MODELCANCEL'
		cMsg := 'Chamada no Botão Cancelar (MODELCANCEL).' + " " + 'Deseja Realmente Sair ?'
		//If !( xRet := ApMsgYesNo( cMsg ) )
		//	Help( ,, 'Help',, 'O MODELCANCEL retornou .F.', 1, 0 )
		//EndIf
	ElseIf cIdPonto ==  'MODELVLDACTIVE'
		cMsg := 'Chamada na validação da ativação do Model.' + " " + 'Continua ?'
		//If !( xRet := ApMsgYesNo( cMsg ) )
		//	Help( ,, 'Help',, 'O MODELVLDACTIVE retornou .F.', 1, 0 )
		//EndIf
	ElseIf cIdPonto ==  'BUTTONBAR'
		//ApMsgInfo('Adicionando Botao na Barra de Botoes (BUTTONBAR).' + " " + 'ID '  + cIdModel )
		//xRet := { {'Salvar', 'SALVAR', { || Alert( 'Salvou' ) }, 'Este botao Salva' } }
	EndIf

Return xRet

//----------------------------------------------------------------------------------------------
uSER Function fCalPer(cPipe,nTraiDay,dDataInic,dBilSta,dFimEco)
//----------------------------------------------------------------------------------------------   

	If Empty(dBilSta)
		dBilSta:=dFimEco
	END
//dFimTrai:=dBilSta   

	dIniTrai:=ctod("")
	dFimTrai:=ctod("")

	dIniPipe:=ctod("")
	dFimPipe:=CTOD("")

	dIniFull:=ctod("")
	dFimFull:=ctod("")

	If cPipe == '1'
		dIniPipe:=dDataInic
		dFimPipe:=dBilSta-1
	End

	If nTraiDay>0
		dIniTrai:= IF ( dDataInic <= dFimPipe , dFimPipe + 1, dDataInic)
		//dIniTrai:=dDataInic
		// If dIniTrai <= dFimPipe
		// 	dIniTrai:=dFimPipe + 1
		// End
		dFimTrai:=dDataInic + nTraiDay -1
	End

	dIniFull:= IF(dFimTrai > dFimPipe , If(!Empty(dFimTrai),dFimTrai +1 ,dBilSta) , If (!empty(dFimPipe),dFimPipe + 1,dBilSta))

//If !Empty(dFimTrai)
//	dIniFull:=dFimTrai+1
//End         
//If Empty(dIniFull).and.!Empty(dFimPipe)
//	dIniFull:=dFimPipe+1
//End

	dFimFull:=dFimEco

	aPer:={{dIniPipe,dFimPipe},;
		{dIniTrai,dFimTrai},;
		{dIniFull,dFimFull}}

return aPer

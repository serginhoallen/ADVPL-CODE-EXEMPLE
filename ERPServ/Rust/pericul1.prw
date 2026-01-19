#include 'protheus.ch'
#include 'parmtype.ch'

user Function pericul1(aCodfol,nPeric,nSalMes,SalHora,cGrava,lAdicInteg,nHoraPer,cCodPd,nHrsPeri,cBCalPer,nPerc_Peri,lPropDia) 

Local aPerAtual		:= {}
Local bHorasProp	:= {||}
Local nPropd
Local nPercaux
Local nValAux		:= 0
Local nPericAnt 	:= 0
Local nHrsPer 		:= 0
Local nHrsPerSR9    := 0
Local nIntHoras		:= 0
Local nInt13Fer		:= 0
Local nPos984		:= 0 
Local cRefAux		:= "N"
Local cValAux		:= ""
Local nCond			:= 11
Local nPosv			:= 0
Local nPosSB		:= 0
Local nTpPeric		:= 0
Local nHorasMes		:= nHrsCal + iif(SRA->RA_TPCONTR=="3",nHorasDsr,0)   
Local nFatorInsal	:= 0    
Local nValMin		:= VAL_SALMIN
Local nValMinAnt	:= nValMin
Local Sal_minEst	:= 0
Local lMdt 			:= GetMvRH("MV_MDTADIC",,.F.)
Local nValorMdt		:= 0
Local nPosVbApd		:= 0
Local nT			:= 0
Local nDiasAux		:= 0
Local lDiasPer		:= (GetMVRH("MV_DIASPER",,"1") == "1")
Local lPerAdiBas 	:= P_RESADISB .And. cTipoRot == "4"  //Calcula adicional sobre Salario Base na rescisao
Local lIncorp080    := !((RCE->RCE_BCALPE == "2") .and. IsInCallStack("GPER080") .And. Type("lSalInco") <> "U" .And. lSalInco ) 

Private nPeric_b	:= 0    
Private SalMes_Per	:= 0 //SalHora
Private SalHora_Per	:= 0 //SalHora
Private SalRes_Per	:= 0 //Salario base para calculo de adicionais do horista na rescisao

Static lCalcPeric

DEFAULT nPerc_Peri	:= 0
DEFAULT lCalcPeric  := ExistBlock("CALCPERIC")

lPropDia := If(lAdicInteg .and. cTipoRot == "4",.F.,lPropDia)

If Empty(cCodPd)
	CMSGLOG := FMSGFORM({92}) + " -> " + GetStackFormula() + " - " + fDesc("RC2",Substr( GetStackFormula(), 3 , 15 ),"RC2_DESC",,,2)        
	S_MSGLOG()      
	FINALCALC()
	Return()
EndIf

If cTipoRot == "4" .And. aIncRes[15] == "N" .And. aIncRes[2] <> "T"
	Return()
EndIf

If !lDissidio .And. !(SRA->RA_RESCRAI$'30/31') .And. cSitFolh == "D" .And. cTipoRot == "1" .And. (Type("lSalInco")=="U" .or. !lSalInco)
	Return()
EndIf

//busca percentural de periculosidade no SIGAMDT
If lMdt .AND. nPerc_Peri == 0 
	nValorMdt := RHmdtPeri(2,.F.) //2=periculosidade/1=insalubridade 
	If nValorMdt > 0
		nPerc_Peri := nValorMdt
	EndIf
EndIf

//se adicional foi informado, nao calcular novamente.
If CTIPOROT != "4" .And. (nPosVbApd := Ascan(aPd, { |X| X[1] = cCodPd .And. X[9] # "D" .And. X[7] == "I" .And. X[3] = cSemana})) > 0
	nPeric := nIntPercul := aPd[nPosVbApd][5]
	Return()
Endif

If FIncide(cCodPd)
	
	nPosv := ASCAN(aPdv, { |Y| Y[1] = cCodPd })
	
	//Se não há pagamento de periculosidade no cadastro, mas existiu no histórico, assume histórico
	If nHrsPeri == 0 .and. lDissidio .and. aScan(aPdOld,{|X| X[1] == cCodPd }) > 0
		If SR9->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "RA_PERICUL"))
			While SR9->( !EOF() ) .and. SRA->RA_FILIAL + SRA->RA_MAT  == ;
									SR9->R9_FILIAL+SR9->R9_MAT .AND. ("RA_PERICUL" $ SR9->R9_CAMPO)
					If SR9->R9_DATA <= dDataAte
						nHrsPeri := Val(StrTran(SR9->R9_DESC,",","."))
					Else
						Exit
					EndIf	
			SR9->( dbSkip() )
			EndDo
		EndIf
		If 	nHrsPeri == 0
			Return()
		EndIf
	ElseIf lDissidio .and. cTipoRot == "6" .and. aScan(aPdOld,{|X| X[1] == cCodPd }) == 0	//Se não existiu pagamento de periculosidade no 13º, não paga diferença.
		Return()
	EndIf
	
	If SRA->RA_HRSMES == nHrsPeri
		nHrsPeri :=  nHorasMes
	EndIf
	
	If cBCalPer $ "3*4*6*7"  	//Calculo Pelo Salario Minimo
		If cBCalPer $ "4*7" 
			cValAux := fBuscaRG4("RCE_UF",dDataAte,.T.)
			cUf := RCE->RCE_UF
			If !Empty(cValAux)
				cUf := Alltrim(cValAux)
			EndIf
			
			//buscar salario minimo estadual
			Sal_minEst := Sal_MinEst(AnoMes(dDataAte),cUf)
			
			If Sal_minEst <= 0
				FINALCALC()
				Return()
			EndIf
			nValMinAnt	:= Sal_minEst
			nValMin		:= Sal_minEst
		EndIf
		
		nFatorInsal	:= 1
		If !Empty(SRA->RA_FTINSAL) //Tratamento para o fator multiplicador do sal.minimo na insalubridade (radiologista).
			nFatorInsal	:= SRA->RA_FTINSAL
		EndIf
		SalMes_Per 	:= Round( (nValMin  * nFatorInsal)  , 2)
		SalHora_Per	:= SalMes_Per / nHrsPeri
	ElseIf cBCalPer $ "5*8"  	//Piso sindicato
		SalMes_Per 	:= RCE->RCE_PISO
		
		cValAux := fBuscaRG4("RCE_PISO",dDataAte,.T.)
		
		If !Empty(cValAux)
			SalMes_Per := val(cValAux)
		EndIf
		SalHora_Per := SalMes_Per / nHrsPeri
		
	Else
		If !( aPdv[nPosv,34] == "2" )
			SalHora_Per := SALHOR
			If SRA->RA_CATFUNC $ "H*G" .And. cTipoRot  == "4"
				If SRA->RA_CATEG == "07" .AND. LMAPRENDIZ
					SalMes_Per  := Salhora * Round((SRA->RA_HRSDIA * nDiasC),2)
				Else
					SalMes_Per  := SalHor * Round((SRA->RA_HRSDIA * nDiasC),2)
				EndIf
				If !lDiasPer .And. P_DIASRES == 2 
					SalRes_Per := SalHor * SRA->RA_HRSMES
				EndIf
			ElseIf SRA->RA_CATFUNC $ "H*G" .And. !lDiasPer .And. cTipoRot == "3"
				SalMes_Per  := SalHor * SRA->RA_HRSMES
			Else
				SalMes_Per  := SALARIO + iif(SRA->RA_TPCONTR=="3",nDsrInt,0)
			EndIf 
		Else
			SalHora_Per := SALHORA
			SalMes_Per 	:= nSalMes
		EndIf	
	EndIf	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a referencia a somar no movimento para formar a base     ³
	//³ de Periculosidade                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipoRot == "3"
		cRefAux	:= "S"
		nCond	:= 11
	ElseIf cTipoRot $"5*6"
		cRefAux	:= "S"
		nCond	:= 12
	EndIf
	
	bHorasProp	:= {|nHorApd,nHorHist| if (nHorHist<>999.99,If ( DiasTrab <> nDiasP ,nHorApd,nHorHist), nHorHist) }
	
	lDissidio  := If(lDissidio == Nil,.F.,lDissidio) 
	
	If lDissidio .and. !(cTipoRot $ "3/4/6")// Se o calculo for dissidio, pegar hrs do mes\ano de calculo  
	
		//Se houve pagamento de periculosidade
		If nHrsPeri > 0 	    
			If SR9->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT+"RA_HRSMES "))
				While SR9->( !EOF() ) .and. SRA->RA_FILIAL + SRA->RA_MAT  == ;
										SR9->R9_FILIAL+SR9->R9_MAT .AND. ("RA_HRSMES" $ SR9->R9_CAMPO)
		
						If SR9->R9_DATA <= dDataAte						
							nHrsMes:= val( SR9->R9_DESC )
						Else
							Exit
						EndIf	
		
				SR9->( dbSkip() )
				EndDo								
			EndIf
			
		    //PEGAR SE A INSALUBRIDAE ERA MINIMA,MEDIA OU MAXIMA DO SR9
		    nTpPeric := Val(SRA->RA_ADCPERI)
			If SR9->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT+"RA_ADCPERI"))
				While SR9->( !Eof() ) .and. SRA->RA_FILIAL + SRA->RA_MAT  == ;
											SR9->R9_FILIAL+SR9->R9_MAT .and. ("RA_ADCPERI" $ SR9->R9_CAMPO)
		
						If SR9->R9_DATA <= dDataAte						
							nTpPeric:= Val( SR9->R9_DESC )
						Else
							Exit
						EndIf	
			
					SR9->( dbSkip() )
				EndDo
			EndIf
		
			If SR9->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT+"RA_PERICUL"))
				While SR9->( !EOF() ) .and. SRA->RA_FILIAL + SRA->RA_MAT  == ;
										SR9->R9_FILIAL+SR9->R9_MAT .AND. ("RA_PERICUL" $ SR9->R9_CAMPO)
						If SR9->R9_DATA <= dDataAte						
							nHrsPerSR9:= Val(StrTran(SR9->R9_DESC,",","."))
						Else
							Exit
						EndIf	
				SR9->( dbSkip() )
				EndDo
			EndIf
	
			If nTpPeric == 2
				cValAux := fBuscaRG4("RCE_BCALPE",dDataAte,.T.)
		
				If !Empty(cValAux)
					cBCalPer := cValAux
				EndIf
				
				If lMdt .AND. nPerc_Peri == 0
					nValorMdt := RHmdtPeri(2,.T.) //2=periculosidade/1=insalubridade 
					If nValorMdt > 0
						nPerc_Peri := nValorMdt
					EndIf
				Else
					nValAux := Val(fBuscaRG4("RCE_PERPE",dDataAte,.T.))
					
					If nValAux > 0
						nPerc_Peri := nValAux
					EndIf
				EndIf
			EndIf
			
			//-- Calcula as horas integrais da periculosidade
			//-- Se existir historico assume este
			//-- caso contrario assume do cadastro
			nIntHoras:= nHrsPerSR9
			
			If Empty(nIntHoras)
				Aeval( aPdOld, {|X| If(X[1] == aCodFol[36,1] , (nIntHoras += X[4]), 0 ) })
				Aeval( aPdOld, {|X| If(X[1] $ aCodFol[1281,1] + "/" + aCodFol[1290,1] + "/" + aCodFol[1291,1] + "/" + aCodFol[1300,1] + "/" + aCodFol[1301,1] + "/" + aCodFol[1302,1] + "/" + aCodFol[1303,1] , (nInt13Fer += X[5]), 0 ) })
				If nIntHoras + nInt13Fer == 0 //Não foi encontrado periculosidade no histórico de alterações do funcionário nem no histórico de movimento
					nHrsPeri := 0
				EndIF
			EndIf 
		EndIf
	EndIf

	nPeric_b := 0.00
	
	If nHrsPeri > 0.00
	
		If cBCalPer $ "2*6*7*8" //Calculo Salario + Verbas
			
			If !IsInCallStack("GPEM070")
				// Soma Incidencia para Periculosidade
				Aeval( aPd ,{ |X|  SomaInc(X,9,@nPeric_b,nCond,cRefAux,,, ,.F., aCodFol,SalHora_Per,,,,19)})
			EndIf
	
			nPeric_b 	+= SalMes_Per			
			SalHora_per := nPeric_b / nHrsPeri
			nIntHoras	:= nHrsPeri

			If (cTipoRot == "1" .And. cSitFolh != " " .and. nDiasMat == 0) .Or. ;
			   (cTipoRot == "1" .And. cSitFolh == " " .and. DiasTrab < 30) .Or. ;
			   (cTipoRot == "4")
				For nT := 1 To Len (aDetAfas)
					//Se for auxilio doença ou acidente de trabalho ou a verba tiver incidencia para periculosidade 
					If RetValSrv(aDetAfas[nT,1], SRA->RA_FILIAL, "RV_REFFER") != "S" .and. ( ( aDetAfas[nT,7] $ "O1*P1" .and. SRA->RA_CATFUNC == "H")  .or. RetValSrv(aDetAfas[nT,1], SRA->RA_FILIAL, "RV_PERICUL") == "S" )
						nDiasAux += aDetAfas[nT,2]
					EndIf
					nPeric_b += nDiasAux * SalDor
				Next nCont
				nPeric_b -= SalMes_Per
				If SRA->RA_CATFUNC == "H" .and. cTipoRot <> "4"
					aEval( aPd, { |x| If( x[1] $ aCodFol[32,1]+"/"+aCodFol[33,1], nPeric_b += x[5], Nil ) } )
				Else
					//Tratativa que constava na formula S_GRVPERV para o mnemonico P_CPERICPR. A tratativa foi inserida no fonte, pois já havia proporcionalização dentro do fonte.
					//Caso a tratativa também ficasse na formula, seria proporcionalizado 2x.
					If lAdmissao
						If P_CPERICPR == "S"
							nPeric_b += ( SalMes_Per / nDiasC * (DiasTrab+If( nDiasFgts > 0 , nDiasFgts, nDaPaPg)) )
						Else
							nPeric_b += SalMes_Per
						EndIf
					Else
						nPeric_b += ( SalMes_Per / nDiasC * (DiasTrab + If( nDiasFgts > 0 , nDiasFgts, nDaPaPg) ) )
					EndIf
				EndIf
			EndIf
		ElseIf cBCalPer $ "1/3/4/5"   
	   		nPeric_b 	:= ( SalMes_Per / nHorasMes) * nHrsPeri
			SalHora_per := nPeric_b / nHrsPeri
			nIntHoras	:= nHrsPeri
	    EndIf
	
		If lCalcPeric
			EXECBLOCK("CALCPERIC",.F.,.F.)
		EndIf 
		
		nHPeric := nHrsPeri
		
		nPeric := ( nPeric_b * nPerc_Peri ) / 100
		
				
		If int(SalHora_Per) > 0 // Nao gravar o numero de horas, caso salhora seja zero.
	  		nHPeric :=  nPeric_b / SalHora_Per
			nHoraPer	:= nPeric / SalHora_Per
		EndIf           
		
		nIntPercul :=  Round(((SalHora_Per * nIntHoras) * nPerc_Peri) / 100, 2)
		//Periculosidade para horista - na rescisao sempre deve ser sob o salario base para ferias e 13o
		If SalRes_Per > 0
			nIntResPer :=  Round( ( ((SalRes_Per/nHrsPeri) * nIntHoras) * nPerc_Peri) / 100, 2)
		EndIf
		
		If nPeric > 0   
			//Para Ferias, 13.Salario ou Folha no caso de férias o mês todo, nao gravar a verba, apenas atualizar o salmes caso incorpore salario.
			If aPdv[nPosv,18] == "S" .And. ;
			( cTipoRot $ "2*3*5*6"  .Or. (cTipoRot == "1" .And. cSitFolh == "F" .And. DiasTrab == 0) )
				IncorpSal(nPeric)
			ElseIf cTipoRot == "2" .and. aPdv[nPosv,18] != "S"//Não considera no adiantamento se não incorporar
				nPeric := 0
			EndIf
		
			If nPeric > 0 .and. nPosv > 0 .and. fGetTipoRot(GETROTEXEC()) == "G"
				FMatriz(cCodPd,nPeric, , , ,'V', , , , ,.T.,,,,,,,,,,,,,lIncorp080)
			EndIf
			
			If lPerAdiBas //.And. aPdv[nPosv,18] != "S"
				// Quando os adicionais são calculados sobre salario + verbas, o adicional não deve incorporar ao salário.
				fGeraVerba(cCodPd,nPeric, nHPeric,,,,,,,,,,,,,.F.,,,,,,.F.)
				nIntPercul := nPeric := Salario * (nPerc_Peri / 100)
			EndIf 

			If cTipoRot == "1" .And. cBCalPer $ "1*2*6*7*8" .And. nDiasMat > 0 .And. cSitFolh != "F" 
				If DiasTrab > 0 .and. nDiasMat >= nDiasAfas
					fGeraVerba(cCodPd,Round((nPeric / nDiasC) * DiasTrab,2), Round((nHPeric / nDiasC ) * DiasTrab,2))
				ElseIf DiasTrab > 0 .or. nDaPaPg > nDiasMat
					fGeraVerba(cCodPd,Round((nPeric / nDiasC) * ( DiasTrab + nDiasAfas - nDiasMat - nDPrgSalMa ) ,2), Round((nHPeric / nDiasC ) * ( DiasTrab + nDiasAfas - nDiasMat - nDPrgSalMa ),2))
				EndIf
			EndIf
		
			nOrdGrPd++
			If ( nPosSB := aScan(aSalBase, { |X| X[1] == cCodPd } ) ) == 0
				aAdd(aSalBase,{cCodPd + "*" + aCodFol[1301,1] + "*" + aCodFol[1303,1],nPeric_b,nOrdGrPd})
			Else
				aSalBase[nPosSB,2] := nPeric_b
				aSalBase[nPosSB,3] := nOrdGrPd
			EndIf
		EndIf
		
		nHoraPer := nHPeric	
		
	EndIf
EndIf

Return( Nil )
	

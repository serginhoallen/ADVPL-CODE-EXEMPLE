// Ponto de entrada para calcular e gravar o valor do item da OS, de acordo com os atendimentos da OS
User Function AT460GRV()
Local cAreaAnt := alias()
Local aAreaAB6 := AB6->(Getarea())
Local aAreaADY := ADY->(Getarea())
Local aAreaADZ := ADZ->(Getarea())
Local aAreaAB9 := AB9->(Getarea())
Local aAreaAB8 := AB8->(Getarea()) 
Local aAreaSA1 := SA1->(Getarea())   
Local nQtdDiarias,nQtdHN
Local nValTot,nPrcDiaria,nPrcHN,nPrcAdNot
Local nTotDiarias,nTotHN,nTotHE1,nTotHE2,nTotalProd
Local nTotInsumos,nTotDespesas,nTotKM
Local nPrcHE1 := 1 //alteração vanessa limana leef 03/02
Local nPrcHE2 := 1 //alteração vanessa limana leef 03/02
Local nTotAdNot := 0 //alteração vanessa limana leef 03/02

dbSelectArea("AB6")
dbSetOrder(1)		// AB6_FILIAL+AB6_NUMOS
dbSeek(xFilial("AB6")+Left(M->AB9_NUMOS,6),.F.) 

dbSelectArea("SA1")
dbSetOrder(1)	// A1_FILIAL+A1_COD+A1_LOJA
dbSeek(xFilial("SA1")+AB6->AB6_CODCLI+AB6->AB6_LOJA,.F.)

dbSelectArea("ADY")
dbOrderNickName("PROP_REVIS")		// ADY_FILIAL+ADY_PROPOS+ADY_PREVIS
If dbSeek(xFilial("ADY")+AB6->AB6_PROPCO+AB6->AB6_REVPRO,.F.)

	// Identifica preco da diaria e da hora normal
	nPrcDiaria := 0         
	nPrcHN := 0
	dbSelectArea("ADZ")
	dbSetOrder(3)	// ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_FOLDER+ADZ_ITEM
	dbSeek(xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS,.F.)
	Do While ADZ->ADZ_FILIAL+ADZ->ADZ_PROPOS+ADZ->ADZ_REVISA == xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS .and. !Eof()
	            
		If ADZ->ADZ_PRODUT == M->AB9_SRVCAP
			If AB6->AB6_DIAHOR == "1"		// Faturamento por diaria
				nPrcDiaria := ADZ->ADZ_PRCVEN											// Preco da diaria
				nPrcHE1 := (nPrcDiaria/ADY->ADY_QTHODI) * (1+(ADY->ADY_PHE1/100))		// Preco da hora extra 1
				nPrcHE2 := (nPrcDiaria/ADY->ADY_QTHODI) * (1+(ADY->ADY_PHE2/100))		// Preco da hora extra 2
				nPrcAdNot := (nPrcDiaria/ADY->ADY_QTHODI) * (ADY->ADY_PADNOT/100)		// Preco do adicional noturno  
			Else   							// Faturamento por horas
				nPrcHN := ADZ->ADZ_PRCVEN												// Preco da diaria
				nPrcHE1 := nPrcHN * (1+(ADY->ADY_PHE1/100))							// Preco da hora extra 1
				nPrcHE2 := nPrcHN * (1+(ADY->ADY_PHE2/100))	   						// Preco da hora extra 2
				nPrcAdNot := nPrcHN * (ADY->ADY_PADNOT/100)	 						// Preco do adicional noturno				
			Endif	                                             			
			Exit
		Endif
	
		dbSelectArea("ADZ")
		dbSkip()
	Enddo
	
	// Le todos os atendimentos deste produto para atualizar o apontamento da OS
	dbSelectArea("AB9")
	dbSetOrder(1)	// AB9_FILIAL+AB9_NUMOS+AB9_CODTEC+AB9_SEQ
	dbSeek(xFilial("AB9")+M->AB9_NUMOS,.F.)
	nQtdDiarias := 0
	nQtdHN := 0
	nQtdHE1 := 0
	nQtdHE2 := 0
	nQtdAdNot := 0
	nTotInsumos := 0     
	nTotDespesas := 0
	nTotKM := 0
	Do While AB9->AB9_FILIAL+AB9->AB9_NUMOS == xFilial("AB9")+M->AB9_NUMOS .and. !Eof()
	                             
	    // Calcula a quantidade de horas do produto       
	    If AB9->AB9_SRVCAP == M->AB9_SRVCAP
			nQtdDiarias += AB9->AB9_DIARIA
			nQtdHN += AB9->AB9_HN
			nQtdHE1 += AB9->AB9_HE1
			nQtdHE2 += AB9->AB9_HE2
			nQtdAdNot += AB9->AB9_ADNOT  
			
			// Calcula o valor dos insumos lancados no atendimento da OS
			dbSelectArea("ABA")    
			dbSetOrder(1)		// ABA_FILIAL+ABA_NUMOS+ABA_CODTEC+ABA_SEQ+ABA_ITEM
			dbSeek(xFilial("ABA")+AB9->AB9_NUMOS+AB9->AB9_CODTEC+AB9->AB9_SEQ,.F.)
			Do While ABA->ABA_FILIAL+ABA->ABA_NUMOS+ABA->ABA_CODTEC+ABA->ABA_SEQ == xFilial("ABA")+AB9->AB9_NUMOS+AB9->AB9_CODTEC+AB9->AB9_SEQ .and. !Eof()
			
//			    dbSelectArea("DA1")
//			    dbSetOrder(1)	// DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM
//			    dbSeek(xFilial("DA1")+AB6->AB6_TABELA+ABA->ABA_CODPRO,.F.)
//			    nPrcVen := 0
//			    Do While DA1->DA1_FILIAL+DA1->DA1_CODTAB+DA1->DA1_CODPRO == xFilial("DA1")+AB6->AB6_TABELA+ABA->ABA_CODPRO .and. !Eof()
//			        If DA1->DA1_ESTADO == SA1->A1_EST .or. Empty(DA1->DA1_ESTADO)
//			        	nPrcVen := DA1->DA1_PRCVEN
//			            Exit
//			        Endif
//			        dbSelectArea("DA1")
//			        dbSkip()
//			    Enddo             
		    
				// Busca preco na proposta comercial ou pega o preco informado excepcionalmente no atendimento da OS
				If ABA->ABA_VCOBAD == 0
					nPrcVen := 0
					dbSelectArea("ADZ")
					dbSetOrder(3)	// ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_FOLDER+ADZ_ITEM
					dbSeek(xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS,.F.)
					Do While ADZ->ADZ_FILIAL+ADZ->ADZ_PROPOS+ADZ->ADZ_REVISA == xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS .and. !Eof()
					            
						If ADZ->ADZ_PRODUT == ABA->ABA_CODPRO
							nPrcVen := ADZ->ADZ_PRCVEN										  			// Preco do insumo
							Exit
						Endif
					
						dbSelectArea("ADZ")
						dbSkip()
					Enddo
				Else 
					nPrcVen := ABA->ABA_VCOBAD
				Endif	 
						
				// Grava o preco unitario
				dbSelectArea("AB8")
				dbSetOrder(5)	// AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_CODPRO
				dbSeek(xFilial("AB8")+M->AB9_NUMOS+ABA->ABA_CODPRO,.F.)
				Do While AB8->AB8_FILIAL+AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_CODPRO == xFilial("AB8")+M->AB9_NUMOS+ABA->ABA_CODPRO .and. !Eof()
					    
					Reclock("AB8",.F.)
						AB8->AB8_VUNIT := nPrcVen
						AB8->AB8_PRCLIS := nPrcVen     
					MsUnlock()
															     
					dbSelectArea("AB8")
					dbSkip()
				   							
				Enddo
					
				// Verifica se eh insumo a ser somado no valor da OS
				If ABA->ABA_CODSER == "000004"		// Requisicao de materiais que serao cobrados do cliente
				
	  				dbSelectArea("SB1")
					dbSetOrder(1)	// B1_FILIAL+B1_COD
					dbSeek(xFilial("SB1")+ABA->ABA_CODPRO,.F.)
					
				   	If nPrcVen == 0 
				   		MsgAlert("Atenção, o produto "+ABA->ABA_CODPRO+" "+Alltrim(SB1->B1_DESC)+" não possui valor informado na proposta comercial. O valor deste insumo não será somado no valor total a ser cobrado do cliente.")
				   	Else          
						If SB1->B1_TPAPONT == "2" 		// Despesas  
							nTotDespesas += ABA->ABA_QUANT * nPrcVen
						Elseif SB1->B1_TPAPONT == "3" 	// KM Rodado
							nTotKM += ABA->ABA_QUANT * nPrcVen 
						Else		  					// Insumo     
							nTotInsumos += ABA->ABA_QUANT * nPrcVen  
						Endif
			   		Endif	
			   		
			   	Endif	
			     
				dbSelectArea("ABA")
				dbSkip()			
			Enddo				
			
		Endif  
			
		dbSelectArea("AB9")
		dbSkip()
	Enddo
		
	// Atualiza o apontamento da OS
	nTotHE1 := nQtdHE1 * nPrcHE1
	nTotHE2 := nQtdHE2 * nPrcHE2
	nTotAdNot := nQtdAdNot * nPrcAdNot
	If AB6->AB6_DIAHOR == "1"		// Faturamento por diaria	
		nTotDiarias := nQtdDiarias * nPrcDiaria  
		nTotalProd := nTotDiarias + nTotHE1 + nTotHE2 + nTotAdNot + nTotInsumos + nTotDespesas + nTotKM    
	Else 
		nTotHN := nQtdHN * nPrcHN
		nTotalProd := nTotHN + nTotHE1 + nTotHE2 + nTotAdNot + nTotInsumos + nTotDespesas + nTotKM	
	Endif

	dbSelectArea("AB8")
	dbSetOrder(5)	// AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_CODPRO
	If dbSeek(xFilial("AB8")+M->AB9_NUMOS+M->AB9_SRVCAP,.F.)
		Reclock("AB8",.F.)
			AB8->AB8_QUANT := 1
			AB8->AB8_VUNIT := nTotalProd
			AB8->AB8_TOTAL := nTotalProd
			AB8->AB8_PRCLIS := nTotalProd     
			AB8->AB8_TOTDIA := nTotDiarias
			AB8->AB8_TOTHN	:= nTotHN
			AB8->AB8_TOTHE1 := nTotHE1
			AB8->AB8_TOTHE2 := nTotHE2
			AB8->AB8_TOTADN := nTotAdNot
			AB8->AB8_TOTINS := nTotInsumos   
			AB8->AB8_DESPES := nTotDespesas
			AB8->AB8_KMRODA := nTotKM						
		MsUnlock()
	Endif
	
Else	
	Alert("Atenção, proposta/revisao "+AB6->AB6_PROPCO+"/"+AB6->AB6_REVPRO+" nao encontrada. Nao sera realizado calculo do faturamento.")
Endif	

// Restaura o ambiente
Restarea(aAreaAB6)
Restarea(aAreaAB9)
Restarea(aAreaAB8)
Restarea(aAreaADY)
Restarea(aAreaADZ)
Restarea(aAreaSA1)
dbSelectArea(cAreaAnt)
                      
Return NIL
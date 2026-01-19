#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SF2460i  ³ Autor ³ Marcos / Silvio       ³ Data ³ 25.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada apos geracao da NF Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 16/09/99 ³  Henry        ³ Gravacao obrogatoria do Boleto,Carga       ³±±
±±³ 22/09/99 ³  Silvio       ³ Adaptacao Para Todos os Distribuidores     ³±±
±±³ 30/05/03 ³  Eleandro     ³ Reavaliado e adaptado para versao 7.10     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function SF2460I()   
Local _aAmb     := U_SalvaAmb()
Local _cAlias   := Alias()
Local _aArea    := GetArea()
Local _aAreaN1  := {}
Local _aAreaN2  := {}
//Local _aAreaZZ0 := {}

Local xBoleto   := Iif(SA1->A1_BOLETO<>"N","S","N")
Local xCodCli 	 := SF2->F2_CLIENTE
Local xLojCli 	 := SF2->F2_LOJA
Local xNomCli 	 := ""
Local xNumnot 	 := SF2->F2_DOC
Local xSernot 	 := SF2->F2_SERIE
//Local xCliente	 := SF2->F2_CLIENTE+SF2->F2_LOJA
//Local xValorNf	 := 0
//Local _nBase	 := 0
Local xValFat   := 0
//Local xValBrt   := SF2->F2_VALBRUT
Local xVlrDesc  := SF2->F2_DESCONT
//Local xMaximo 	:= Round( xValorNf * ( GetMv("MV_INDPERC") / 100 ), 2 )
Local xCond   	:= SF2->F2_COND
Local xCtrBnf   := SC5->C5_CTRBONI
Local xEmissao  := SF2->F2_EMISSAO
Local xConserv  := SC5->C5_CONSERV
Local xCFO      := ALLTRIM(SF3->F3_CFO)
Local xDespesa  := SC5->C5_DESPESA
Local xNumInde  := SC5->C5_NUMINDE
Local xNumMov   := SC5->C5_CODMOVI
Local xCoord    := SA1->A1_COORDE
Local _cPlaca	:= SC5->C5_PLACA //20171228
Local _cUfPlaca := SC5->C5_UFPLACA //20171228
                                                                	
//20130829
Local _lPromocao := .F.

//20140109 
Local _lBonif   := .F.
Private cPerg   := PADR("NFSIGW", LEN(SX1->X1_GRUPO)," ")

//20201005 - Marchi - Integração B2B 
If FwCodEmp() == '01' //somente para empresa 01 - DIwibom
	If !Empty(SC5->C5_B2BPDID) 
		
		//Valida se o cadastro do cliente está marcado para enviar ao DMS. Caso o cliente seja de Origem do B2B, deve setar o campo A1_DESDMS = 2 - Nao
		If SA1->A1_NATJUR == "B2B" .And. SA1->A1_DESDMS <> "2"
			_aAreaN2 := GetArea()
			dbselectarea("SA1")
			DbSetOrder(1)
			If DbSeek(xFilial("SA1")+xCodCli+xLojCli)
				Reclock("SA1",.F.)
				A1_DESDMS := "2"
				Msunlock("SA1")
			EndIf
			RestArea(_aAreaN2)
		
		EndIf

		_sCdPgVist := SuperGetMv("DW_CDPGB2B") //Condições de Pagamento à Vista

		If ( Alltrim(xCond) $ _sCdPgVist)
			xBoleto := "N" //condição de pagamento À VISTA/CARTÃO não gere boleto
		Endif
	Endif
EndIf


//ALIMENTA A VARIAVEL COM O NOME DO CLIENTE
If SF2->F2_TIPO $ "DB"
	xNomCli := fBuscaCpo("SA2",1,xFilial("SA2")+xCodCli+xLojCli,"A2_NOME")
Else
	xNomCli := fBuscaCpo("SA1",1,xFilial("SA1")+xCodCli+xLojCli,"A1_NOME")
EndIf

//ALIMENTA AS INFORMACOES NO CABECALHO DA NOTA
_aAreaN1 := GetArea()

DbSelectArea("SF2")
DbSetOrder(2)
If DbSeek(xFilial("SF2")+xCodCli+xLojCli+xNumnot+xSernot)
	RecLock("SF2",.F.)
	SF2->F2_BOLETO  := xBoleto   //BOLETO
	SF2->F2_NOMECLI := xNomCli   //NOME DO CLIENTE

	SF2->F2_DESPESA := xDespesa  //VALOR DA DESPESA
	SF2->F2_NUMINDE := xNumInde  //NUMERO DA INDENIZACAO
	SF2->F2_CTRBONI := xCtrBnf   //CONTRATO DE BONIFICACAO
	SF2->F2_COORD   := xCoord    //CODIGO DO COORDENADOR
	SF2->F2_CODMOVI := xNumMov   //CODIGO DA MOVIMENTACAO
	SF2->F2_DDTVISI := GetDtVisi(xNumnot, xSernot)	//data da visita vinda do pedido de venda
	SF2->F2_DVISITA := Alltrim(u_GetRota(xCodCli, xLojCli, GetDtVisi(xNumnot, xSernot)))  //20130513
	If !Empty(_cPlaca) //20171228
		SF2->F2_PLACA	:= _cPlaca // PLACA DO VEICULO
		SF2->F2_UFPLACA	:= _cUfPlaca // UF DA PLACA
	EndIf 
	MsUnlock("SF2")
	
	
	//20210903 - Marchi - INICIO - Customização para arredondamento do valor do ICMS nas notas com DIFERIMENTO
	//_aAreaSFT2 := GetArea()
	//dbselectarea("SFT")
	//dbsetorder(14)
	//If dbseek(xFilial("SFT")+xNumnot+xSernot)	
	//	while !Eof() .and. SFT->FT_NFISCAL == xNumnot .and. SFT->FT_FILIAL == xFilial("SFT") .And. SFT->FT_SERIE == xSernot
	//			If SFT->FT_ICMSDIF > 0
	//				AtuSFTDif() //REVER COMENTADO DIA 16/07/24 Sérgio SOSYS  
	//			EndIf					
	//	SFT->(DbSkip())
	//	end
	//	SFT->(DbCloseArea())
	//EndIf
	//RestArea(_aAreaSFT2)
	
	
	If FwCodEmp() == '03' 
		_aAreaSFT := GetArea()
		
		//20210810 - Marchi - INICIO Customização para notas de saída (tag VlrIcmsSubstituto).Feito durante agenda para WB Congelados.
		_nTotIcmSF3 := 0
		dbselectarea("SFT")
		dbsetorder(14)
		If dbseek(xFilial("SFT")+xNumnot+xSernot)	
			while !Eof() .and. SFT->FT_NFISCAL == xNumnot .and. SFT->FT_FILIAL == xFilial("SFT") .And. SFT->FT_SERIE == xSernot
				If Posicione("SB1",1,xfilial("SB1")+ SFT->FT_PRODUTO,"B1_CONSUBS") == "S"
					If Posicione("SB1",1,xfilial("SB1")+ SFT->FT_PRODUTO,"B1_PICM") > 0
						_nVICPRST := ABS((FT_BSTANT * (FT_PSTANT/100)) - FT_VSTANT)
						RecLock("SFT",.F.)
							SFT->FT_VICPRST := _nVICPRST
						SFT->(MsUnLock())
					Endif
				EndIf
			SFT->(DbSkip())
			end
			SFT->(DbCloseArea())
		EndIf
		//20210810 - Marchi - FIM

		RestArea(_aAreaSFT)

		Return // //20210324 - Marchi Não executar o ponto de entrada para WB Congelados deste ponto em diante
	EndIf
	 
	_ProdVend := 0
	_ProdBonif := 0
	_ProdVend := 0
	_ProdBonif := 0
	//20130715 - programacao para fazer o 1.99 na nota, corretamente, sem as bonificacoes
	//loop para buscar valor faturado, sem bonificacao
	dbselectarea("SD2")
	dbsetorder(3)
	dbseek(xFilial("SD2")+xNumnot+xSernot)
	while !Eof() .and. SD2->D2_DOC == xNumnot .and. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_SERIE == xSernot
		//produto vendido, nao bonificado
		//if Alltrim(SD2->D2_CF) == "5202" .OR. Alltrim(SD2->D2_CF) == "5405"   .or.  Alltrim(SD2->D2_CF) == "5102"   .or. Alltrim(SD2->D2_CF) == "5551"  //testar 5102
		if Alltrim(SD2->D2_CF) $ "5202/5405/5102/5551/5922/6551" 
			_ProdVend += SD2->D2_TOTAL
		Else //SD2->D2_PRCVEN
			_lBonif   := .T.// existe bonificação
			_ProdBonif += SD2->D2_TOTAL
		ENDIF
		
		//20130829 - Aproveita loop no sd2 para verificar se itens tem cod promoção
		If !Empty(SD2->D2_CODPROM)
			_lPromocao := .T.
		Endif
		
		dbselectarea("SD2")
		dbskip()
	enddo
	
	//20130829                      
	if _lPromocao
		Reclock("SF2",.F.)
			SF2->F2_DESPROM := "S"
		MsUnlock()
	Endif                       
	
	_lPromocao := .F.
	//20130716 se _ProdVend for 0 entao eh porque a nota somente possui itens bonificados. Sendo assim, a despesa devera ser 0
	if _ProdVend == 0 .and. SF2->F2_DESPESA <> 0
		RecLock("SF2",.F.)
		SF2->F2_DESPESA := 0  //VALOR DA DESPESA
		MsUnlock("SF2")
	endif
	                                    
	DbSelectArea("SF2")
	RecLock("SF2",.F.)
		SF2->F2_VALBRUT := Round(SF2->F2_VALMERC+SF2->F2_DESPESA+SF2->F2_VALIPI+SF2->F2_ICMSRET+SF2->F2_FRETE,2)
		SF2->F2_VALFAT := SF2->F2_VALBRUT	-_ProdBonif
		If SF2->(FieldPos('F2_USRIMP')) > 0
			SF2->F2_USRIMP := __CUSERID // 20141023 - grava no nota qual era o usuário que faturou a nota para poder filtra na impressão
		Endif
	MsUnlock("SF2")
	
	/*RecLock("SF2",.F.)		
	If SF2->F2_VALBRUT - SF2->F2_VALFAT  < 0.99
		SF2->F2_VALFAT := SF2->F2_VALBRUT
	EndIf
    MsUnlock("SF2")*/
//=======================================================================================
   
	//20130716 loop para aplicar os novos valores de despesa, apenas para os itens que sao faturamento, e nao para aqueles que sao bonificacao


//COMENTADO DIA 16/07/24 Sérgio SOSYS


//	_nDespesa := 0
//	dbselectarea("SD2")
//	dbsetorder(3)
//	If dbseek(xFilial("SD2")+xNumnot+xSernot) // deve fazer ajuste apenas em notas que contem bonificao e faturamento juntos.
//		//dbseek(xFilial("SD2")+xNumnot+xSernot)
//		while !Eof() .and. SD2->D2_DOC == xNumnot .and. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_SERIE == xSernot
//			//produto vendido, nao bonificado
//			RECLOCK("SD2",.F.)
//			//if Alltrim(SD2->D2_CF) == "5202" .OR. Alltrim(SD2->D2_CF) == "5405"  .or. Alltrim(SD2->D2_CF) == "5102"                 //testar 5102
//			if Alltrim(SD2->D2_CF) $ "5202/5405/5102/5551/5922/6551" 
//				
//				SD2->D2_CUSTO1  := SD2->D2_CUSTO1 - SD2->D2_DESPESA //retira a despesa antiga
//				SD2->D2_DESPESA := ROUND(SF2->F2_DESPESA * SD2->D2_TOTAL / _ProdVend,2)
//				SD2->D2_CUSTO1  := SD2->D2_CUSTO1 + SD2->D2_DESPESA
//							
//				_nBase := SD2->D2_BASEICM//Round(SD2->D2_TOTAL+SD2->D2_DESPESA+SD2->D2_VALIPI+SD2->D2_ICMSRET+SD2->D2_VALFRE,2)  SOSYS - Sérgio/Fernanda 02/07/24
//				SD2->D2_VALBRUT := _nBase
//				//20211118 - Tratamento exclusão do icms na base do PIS e COFINS
//				//----------------------------SOSYS COMENTARIO------------------ Sérgio/Fernanda 02/07/24	
//				//SD2->D2_BASIMP5 := _nBase 
//				//SD2->D2_BASIMP6 := _nBase 
//				//SD2->D2_BASIMP5 := _nBase 
//				//SD2->D2_BASIMP6 := _nBase 
   //         //----------------------------SOSYS COMENTARIO------------------ Sérgio/Fernanda 02/07/24	
//				//_nBase2 := _nBase
//				//If	GetMv("MV_DEDBCOF") <> 'N'
//				//	If !(RIGHT(ALLTRIM(SD2->D2_CLASFIS),2) $ GetMv("MV_DICMISE"))
//				//		_nBase2 := SD2->D2_BASIMP5 - SD2->D2_VALICM
//				//		SD2->D2_BASIMP5 := _nBase2
//				//	EndIf
//				//EndIf
//				//If GetMv("MV_DEDBPIS") <> 'N'
//				//	If !(RIGHT(ALLTRIM(SD2->D2_CLASFIS),2) $ GetMv("MV_DICMISE"))
//				//		_nBase2 := SD2->D2_BASIMP6 - SD2->D2_VALICM
//				//		SD2->D2_BASIMP6 := _nBase2
//				//	EndIf
//				//EndIf
////
//				//SD2->D2_VALIMP5 := Round(_nBase2 *(SD2->D2_ALQIMP5/100),2)
//				//SD2->D2_VALIMP6 := Round(_nBase2 *(SD2->D2_ALQIMP6/100),2) 
//			//-------------------------------------------------------------------------------------------------------------	
//				If SD2->D2_BASEICM > 0 .And. SD2->D2_ICMSDIF = 0 //20210226 - Marchi	- Ajuste para considerar correto o diferimento				 
//					SD2->D2_BASEICM := _nBase 
//					SD2->D2_VALICM := Round(SD2->D2_BASEICM *(SD2->D2_PICM/100),2)
//				Endif
//				
//				_nDespesa += SD2->D2_DESPESA
//			else
//				If !SF2->F2_TIPO $ "IPD" 
//					SD2->D2_DESPESA := 0   //bonificacao, e outros                                                         
//					nBase := SD2->D2_BASEICM//Round(SD2->D2_TOTAL+SD2->D2_DESPESA+SD2->D2_VALIPI+SD2->D2_ICMSRET+SD2->D2_VALFRE,2) SOSYS - Sérgio/Fernanda 02/07/24
//					SD2->D2_VALBRUT := _nBase
//					//If D2_ALQIMP5 > 0
//					//	SD2->D2_BASIMP5 := _nBase
//					//	SD2->D2_VALIMP5 := Round(_nBase *(SD2->D2_ALQIMP5/100),2)
//					//Endif
//					//
//					//If 	D2_ALQIMP6 > 0
//					//	SD2->D2_BASIMP6 := _nBase
//					//	SD2->D2_VALIMP6 := Round(_nBase *(SD2->D2_ALQIMP6/100),2)
//					//Endif
//					//
//					//if D2_PICM > 0 
//					//	SD2->D2_BASEICM := _nBase 
//					//	SD2->D2_VALICM := Round(_nBase *(SD2->D2_PICM/100),2)
//					//Endif			
//				Endif
//			ENDIF
//			MsUnlock("SD2")
//			dbselectarea("SD2")
//			dbskip()
//		enddo 
//	Endif

//============================================================================================================
//COMENTADO DIA 16/07/24 Sérgio SOSYS
											
	//msgalert("novo")
	//20130722 - testar se o valor total da despesa ficou 1.99 - fazer a soma novamente


//	if _nDespesa <> 1.99  .and. _nDespesa <> 0
//		dbselectarea("SD2")
//		dbsetorder(3)
//		dbseek(xFilial("SD2")+xNumnot+xSernot)
//		_nDifDes := _nDespesa - 1.99   // saldo de diferenca
//					
//						
//		While !Eof() .and. SD2->D2_DOC == xNumnot .and. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_SERIE == xSernot .and. ABS(_nDifDes) > 0
//			//if Alltrim(SD2->D2_CF) == "5202" .OR. Alltrim(SD2->D2_CF) == "5405"  .or. Alltrim(SD2->D2_CF) == "5102"                              //5102
//			if Alltrim(SD2->D2_CF) $ "5202/5405/5102/5551/5922/6551" 
//				if _nDifDes > 0 // despesa é maior ///2,04 - 1,99 = 0,05
//					RECLOCK("SD2",.F.)    
//					If SD2->D2_DESPESA < _nDifDes //se a diferenca despesa é maior que a despesa do item..
//							_nDifDes -= SD2->D2_DESPESA  //diminui o saldo de diferença
//							
//							
//							SD2->D2_CUSTO1  := SD2->D2_CUSTO1 - SD2->D2_DESPESA //retira a despesa antiga
//							SD2->D2_VALBRUT -= Round(SD2->D2_DESPESA,2) //retira despesa
//							SD2->D2_DESPESA -= SD2->D2_DESPESA
//							
//							SD2->D2_CUSTO1  := SD2->D2_CUSTO1 + SD2->D2_DESPESA
//						//----------------------------SOSYS COMENTARIO------------------ Sérgio/Fernanda 02/07/24		
//							//SD2->D2_BASIMP5 := SD2->D2_VALBRUT
//							//SD2->D2_BASIMP6 := SD2->D2_VALBRUT                                
//							//SD2->D2_VALIMP5 := Round(SD2->D2_BASIMP5 *(SD2->D2_ALQIMP5/100),2)
//							//SD2->D2_VALIMP6 := Round(SD2->D2_BASIMP6 *(SD2->D2_ALQIMP6/100),2)                               
//							
//							//If SD2->D2_BASEICM > 0 
//							//	SD2->D2_BASEICM := SD2->D2_VALBRUT 
//							//	SD2->D2_VALICM := Round(SD2->D2_BASEICM *(SD2->D2_PICM/100),2)
//							//Endif
//						//--------------------------------------------------------------------------------------																																						
//					Else //despesa do item, é inferior a diferença  
//							//Diminui apenas a diferença
//								SD2->D2_CUSTO1  := SD2->D2_CUSTO1 - SD2->D2_DESPESA //retira a despesa antiga
//								
//							SD2->D2_DESPESA -= _nDifDes
//							
//							SD2->D2_CUSTO1  := SD2->D2_CUSTO1 + SD2->D2_DESPESA
//						//----------------------------SOSYS COMENTARIO------------------ Sérgio/Fernanda 02/07/24		
//							//SD2->D2_VALBRUT -= Round(_nDifDes,2) 
//							//SD2->D2_BASIMP5 := SD2->D2_VALBRUT
//							//SD2->D2_BASIMP6 := SD2->D2_VALBRUT
//							//SD2->D2_VALIMP5 := Round(SD2->D2_BASIMP5 *(SD2->D2_ALQIMP5/100),2)
//							//SD2->D2_VALIMP6 := Round(SD2->D2_BASIMP6 *(SD2->D2_ALQIMP6/100),2)							  				      
//							//
//							//If SD2->D2_BASEICM > 0 
//							//	SD2->D2_BASEICM := SD2->D2_VALBRUT 
//							//	SD2->D2_VALICM := Round(SD2->D2_BASEICM *(SD2->D2_PICM/100),2)
//							//Endif
//						//--------------------------------------------------------------------------	
//							_nDifDes := 0  
//					Endif
//							
//					MsUnlock("SD2")     
//				else 
//					if _nDifDes < 0  //1,95 - 1.99 = -0,04      //coloco o valor no primeiro item
//						RECLOCK("SD2",.F.)
//							SD2->D2_CUSTO1  := SD2->D2_CUSTO1 - SD2->D2_DESPESA
//							SD2->D2_DESPESA += ABS(_nDifDes)
//							SD2->D2_CUSTO1  := SD2->D2_CUSTO1 + SD2->D2_DESPESA
//						//----------------------------SOSYS COMENTARIO------------------ Sérgio/Fernanda 02/07/24	
//						//	SD2->D2_VALBRUT += Round(ABS(_nDifDes),2)                                                                                                      				      		 		      
//						//	SD2->D2_BASIMP5 := SD2->D2_VALBRUT                                                                                                           
//						//	SD2->D2_BASIMP6 := SD2->D2_VALBRUT                                                                      
//						//	SD2->D2_VALIMP5 := Round(SD2->D2_BASIMP5 *(SD2->D2_ALQIMP5/100),2)                                                                                        
//						//	SD2->D2_VALIMP6 := Round(SD2->D2_BASIMP6 *(SD2->D2_ALQIMP6/100),2)	                                                                      			
//							                                                                      
//						//	If SD2->D2_BASEICM > 0                                                                       
//						//		SD2->D2_BASEICM := SD2->D2_VALBRUT 
//						//		SD2->D2_VALICM := Round(SD2->D2_BASEICM *(SD2->D2_PICM/100),2)       
//						//	Endif
//						//--------------------------------------------------------------------------------------	
//						MsUnlock("SD2")     
//						_nDifDes:= 0
//					endif
//				endif          
//			endif 
//			
//			SD2->(DbSkip())
//		Enddo
		
//=======================================================================================================================

		/*if !Eof() .and. SD2->D2_DOC == xNumnot .and. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_SERIE == xSernot
			if Alltrim(SD2->D2_CF) == "5202" .OR. Alltrim(SD2->D2_CF) == "5405"  .or. Alltrim(SD2->D2_CF) == "5102"                              //5102
				if _nDespesa > 1.99 
					RECLOCK("SD2",.F.)
						SD2->D2_DESPESA -= _nDespesa - 1.99                
						SD2->D2_VALBRUT -= Round(_nDespesa - 1.99,2)   				      
					MsUnlock("SD2")     
				else 
					if _nDespesa < 1.99  
					RECLOCK("SD2",.F.)
						SD2->D2_DESPESA += 1.99 - _nDespesa                            
						SD2->D2_VALBRUT += Round(1.99 - _nDespesa,2)   				      				      
					MsUnlock("SF2")     
					endif
				endif          
			endif
		endif */
		
	endif
//EndIf

RestArea(_aAreaN1)    
//COMENTADO DIA 16/07/24 Sérgio SOSYS
//xValFat  := SF2->F2_VALFAT
//xValorNf := SF2->F2_VALFAT
//============================================================
//Quando for bonif. gravar data ultima compra cliente
If xCFO == "5910"
	
	_aAreaSA1 := GetArea()
	dbselectarea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+xCodCli+xLojCli)
		Reclock("SA1",.F.)
		A1_ULTCOM := dDataBase
		Msunlock("SA1")
	EndIf
	RestArea(_aAreaSA1)
	
	
EndIf

//corrige cabe;alho da nota fiscal para ficar de acordo com os valores dos itens
AtuSF2(xCodCli,xLojCli,xNumnot,xSernot)


//Grava a 1a. NF gerada nos parametros de impressao
If Len(AllTrim(GetMv("MV_NF1"))) == 0
	PutMv("MV_NF1",xNumnot)
Endif

//GRAVA NO SX1 PARA A IMPRESSAO DAS NOTAS FISCAIS
U_GravaSX1(cPerg, "01", Substr(GetMv("MV_NF1"),1,9))
U_GravaSX1(cPerg, "02", xNumnot)

//20130718 - GRAVA PARA FAZER REPROCESSAMENTO MAIS RAPIDO
U_GravaSX1("MTA930    ", "04", Substr(GetMv("MV_ULNFE"),1,9) )
U_GravaSX1("MTA930    ", "05", xNumnot )

//   PutMv("MV_ULNFE",xNumnot)  


//Rotina de indenizacoes
If !Empty(xNumInde)
	Indeniza(xCodCli,xLojCli,xVlrDesc,xNumNot,xSerNot)
EndIf

//20201119 - Marchi - WB CONGELADOS - Desconto deverá ser aplicado apenas no título e não não deve aparecer na DANFE
if FwCodEmp() == '03' 
	AltDescTit(xValFat, SC5->C5_NUM,xNumNot,xSerNot )
endIf


//Rotina para ajustar a data do vencimento
AcertaCpag(xNumnot,xSernot,xCond)

//ROTINA PARA AJUSTAR A DIFERENÇA DE CENTAVOS QUE GERA NO CONTAS A RECEBER
//AjusCentav(xValFat,xNumnot,xSernot,xCond)
//AjusCentav(xValFat,xNumnot,xSernot,xCond,xCodCli,xLojCli)    //SOSYS SERGIO/FERNANDA 19/07/24

//Rotina que gera Contrato de bonificacao
If !Empty(xCtrBnf)
	CtrBonifi(xCtrBnf,xCodCli,xLojCli,xNumnot,xSernot,xEmissao,xNomCli)
EndIf

//Bonificacao por plano de permanencia
If !Empty(xCtrBnf)
	Permanen(xCtrBnf,xNumnot,xSernot,xEmissao)
EndIf

//GRAVA CONTROLE DE CONSERVADORAS
If !Empty(xConserv)
	Conserv(xNumnot,xSernot,xCodCli,xLojCli,xConserv,xNumMov,xCFO)
EndIf


U_SalvaAmb(_aAmb)

RestArea(_aArea)

DbSelectArea(_cAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Indeniza ³ Autor ³ Jose Vergani          ³ Data ³ 06.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao das indenizacoes                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Indeniza(xCodCli,xLojCli,xVlrDesc,xNumNot,xSerNot)

Local _aArea    := GetArea()
Local _aAreaSZB := {}
Local _aAreaSZD := {}
Local _aAreaSE1 := {}

//Indenizacoes
IF xVlrDesc > 0
	
	// Houve indenizacao
	xInd := 0
	xId  := 0
	
	_aAreaSZB := GetArea()
	DbSelectArea("SZB")
	DbSetOrder(2)
	DbSeek(xFilial("SZB")+xCodCli)
	Do While !EOF() .and. xFilial("SZB") == SZB->ZB_FILIAL .And. xCodCli == SZB->ZB_CLIENTE
		
		//Saldo > 0 e tipo = desconto na nota
		If SZB->ZB_SALDO > 0 .AND. SZB->ZB_TIPO=="01"
			
			If SZB->ZB_MOTIND == "888" // motivo da indenizacao bonificacao
				xId := SZB->ZB_SALDO
			Else
				// motivo da indenizacao normal
				xId := Round(iif(SZB->ZB_SALDO <= (xVlrDesc - xInd), SZB->ZB_SALDO, (xVlrDesc - xInd) ),2)
			EndIf
			xInd := xInd + xId
			
			//Indenizacoes cabecalho
			RecLock("SZB",.F.)
			SZB->ZB_SALDO := Round(ZB_SALDO - xId , 2)
			//SZB->ZB_SITUA := Iif(ZB_SALDO<>0,"7","8")
			SZB->ZB_SITUA := Iif(ZB_SALDO<>0,"12","12")
			MsUnlock("SZB")
			
			U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA )
			
			
			//Indenizacoes pagas
			_aAreaSZD := GetArea()
			DbSelectArea("SZD")
			RecLock("SZD",.t.)
			SZD->ZD_FILIAL  := xFilial("SZD")
			SZD->ZD_CODIGO  := SZB->ZB_CODIGO
			SZD->ZD_CLIENTE := SZB->ZB_CLIENTE
			SZD->ZD_LOJA    := SZB->ZB_LOJA
			SZD->ZD_NOMCLI  := SZB->ZB_NOMCLI
			SZD->ZD_DATA    := SZB->ZB_DATA
			SZD->ZD_DTPGIND := dDatabase
			SZD->ZD_VALOR   := xId
			SZD->ZD_NUMNF   := xNumNot
			SZD->ZD_SERNF   := xSerNot
			SZD->ZD_EMINF   := dDatabase
			MsUnlock("SZD")
			RestArea(_aAreaSZD)
			
			//Saldo > 0 e tipo = desconto titulo financeiro
		ElseIf SZB->ZB_SALDO > 0 .AND. SZB->ZB_TIPO == "02"
			
			_aAreaSE1 := GetArea()
			
			DbSelectArea("SE1")
			DbSetOrder(1)
			DbSeek(xFilial("SE1")+xSernot+xNumnot)
			Do While !EOF() .and. ( (xSernot+xNumnot) == (SE1->E1_PREFIXO+SE1->E1_NUM) )
				
				Reclock("SE1",.F.)
				SE1->E1_INDENIZ := xind
				SE1->E1_DECRESC := xind
				SE1->E1_SDDECRE := xind
				Msunlock("SE1")
				
				DbSelectArea("SE1")
				DbSkip()
			EndDo
			
			RestArea(_aAreaSE1)
			
		EndIf
		
		DbSelectArea("SZB")
		DbSkip()
	EndDo
	RestArea(_aAreaSZB)
	
EndIf

RestArea(_aArea)

Return

Static Function AltDescTit(_nValFat,_sNumPed,_sNumDoc, _sSerieDoc)
	Local _aAreaTit := GetArea()
	Local _nTotDesc := 0
	Local _nDescParc := 0
	
	DbSelectArea("SC6")
	DbSetOrder(4)
	DbSeek(xFilial("SC6")+_sNumDoc+_sSerieDoc)
	While SC6->(!EOF()) .And. SC6->C6_NOTA == _sNumDoc .And. SC6->C6_SERIE == _sSerieDoc
		_nTotDesc += SC6->C6_WDESCON
	SC6->(dbSkip())
	end
	
	SC6->(dbCloseArea())
	/*
	_sQuery := "SELECT SUM(C6_WDESCON) TOTDESC "
	_sQuery += "  FROM "+RetSqlName("SC6")+" SC6 "
	_sQuery += "  WHERE "+RetSqlCond("SC6")+" "
	_sQuery += "    AND C6_WDESCON > 0 "
	_sQuery += "    AND C6_NUM = '"+ _sNumPed+"'"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),"_SC6",.F.,.T.)
	if _SC6->(EOF())
		_nTotDesc := _SC6->TOTDESC
	endIf
	
	_SC6->(DbCloseArea())
	*/	
	if	_nTotDesc > 0
		DbSelectArea("SE1")
		DbSetOrder(1)
		DbSeek(xFilial("SE1")+_sSerieDoc+_sNumDoc)
		Do While !EOF() .and. ( (_sSerieDoc+_sNumDoc) == (SE1->E1_PREFIXO+SE1->E1_NUM) )
			
			_nDescParc:= Round(((SE1->E1_VALOR * _nTotDesc) /_nValFat),2)
			
			Reclock("SE1",.F.)
				SE1->E1_DESCONT := _nDescParc
				//SE1->E1_DESCFIN := _nDescParc
			Msunlock("SE1")
			
			SE1->(DbSkip())
		EndDo
		
		
	endIf	
	
	RestArea(_aAreaTit)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AcertaCPag ³ Autor ³ Jose Vergani        ³ Data ³ 06.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica e se necessario Acrescenta dias na cond.pagto.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertaCPag(xNumnot,xSernot,xCond)

Local _aArea    := GetArea()
Local _aAreaSE4 := {}
Local _aAreaSE1 := {}

Local xHoje     := str(dow(ddatabase),1)
Local xDias     := 0
Local xSoma     := 0

_aAreaSE4 := GetArea()
DbSelectArea("SE4")
DbSetOrder(1)
If DbSeek(xFilial("SE4")+xCond)
	xDias := alltrim(SE4->E4_KDIASEM)
	xSoma := SE4->E4_KQTDDIA
EndIf
RestArea(_aAreaSE4)

If xHoje$xDias
	
	_aAreaSE1 := GetArea()
	DbSelectArea("SE1")
	DbSetOrder(1)
	DbSeek(xFilial("SE1")+xSernot+xNumnot)
	Do While !eof() .and. ( (xSernot+xNumnot) == (SE1->E1_PREFIXO+SE1->E1_NUM) )
		
		RecLock("SE1",.F.)
		SE1->E1_VENCTO  := SE1->E1_VENCTO + val(subs(xSoma,val(xHoje),1))
		SE1->E1_VENCREA := datavalida(SE1->E1_VENCTO)
		MsUnLock("SE1")
		
		DbSelectArea("SE1")
		dbskip()
	EndDo
	RestArea(_aAreaSE1)
	
Endif

RestArea(_aArea)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjusCentav ³ Autor ³ Jose Vergani        ³ Data ³ Fev/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta a diferenca de centavos no contas a receber         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjusCentav(xValFat,xNumnot,xSernot,xCond,xCodCli,xLojCli)

Local _aArea    := GetArea()
Local _aAreaSF4 := {}
Local _aAreaSE1 := {}

Local _nTotnf   := xValFat
//Local _nTotpar  := 0
Local _nParc    := 0
//Local _nNReg    := 1

Local nSaldNF	:= xValFat //20180707

_aAreaSF4 := GetArea()
DbSelectArea("SE4")
DbSetOrder(1)
If DbSeek(xFilial("SE4")+xCond)
	_nParc := SE4->E4_NUMPAR
Endif
RestArea(_aAreaSF4)

// Parcela Unica
_aAreaSE1 := GetArea()
If _nParc == 1
	DbSelectArea("SE1")
	/*20180707
	DbSetOrder(1) 
	DbSeek(xFilial("SE1")+xSerNot+xNumNot)
	Do While !EOF() .And. xFilial("SE1") == E1_FILIAL .And. xSerNot==E1_PREFIXO .And. xNumNot==E1_NUM*/
	DbSetOrder(2)
	DbSeek(xFilial("SE1")+xCodCli+xLojCli+xSerNot+xNumNot)
	Do While !EOF() .And. xFilial("SE1") == E1_FILIAL .And. xCodCli == E1_CLIENTE .And. xLojCli == E1_LOJA .And. xSerNot==E1_PREFIXO .And. xNumNot==E1_NUM
		
		RecLock("SE1",.F.)
		SE1->E1_VALOR := _nTotnf
		SE1->E1_SALDO := _nTotnf
		SE1->E1_VLCRUZ:= _nTotnf
		Msunlock("SE1")
		
		DbSelectArea("SE1")
		DbSkip()
	EndDo
Else
	i := 1
	DbSelectArea("SE1")
	/*20180707
	DbSetOrder(1) 
	DbSeek(xFilial("SE1")+xSerNot+xNumNot)
	Do While !EOF() .And. xFilial("SE1") == E1_FILIAL .And. xSerNot==E1_PREFIXO .And. xNumNot==E1_NUM*/
	DbSetOrder(2)
	DbSeek(xFilial("SE1")+xCodCli+xLojCli+xSerNot+xNumNot)
	Do While !EOF() .And. xFilial("SE1") == E1_FILIAL .And. xCodCli == E1_CLIENTE .And. xLojCli == E1_LOJA .And. xSerNot==E1_PREFIXO .And. xNumNot==E1_NUM
		RecLock("SE1",.F.)
		If i < _nParc
			SE1->E1_VALOR := (_nTotnf/_nParc)
			SE1->E1_SALDO := (_nTotnf/_nParc)
			SE1->E1_VLCRUZ:= (_nTotnf/_nParc)
			nSaldNF := nSaldNF - (_nTotnf/_nParc)
		Else
			SE1->E1_VALOR := NOROUND(nSaldNF,2)
			SE1->E1_SALDO := NOROUND(nSaldNF,2)
			SE1->E1_VLCRUZ:= NOROUND(nSaldNF,2)
		EndIf
		Msunlock("SE1")
		i++
		DbSelectArea("SE1")
		DbSkip()
	EndDo
EndIf
RestArea(_aAreaSE1)

RestArea(_aArea)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CtrBonif ³ Autor ³ Jose Vergani          ³ Data ³ 06.02.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o contrato da bonificacao para controle saldo     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtrBonifi(xCtrBnf,xCodCli,xLojCli,xNumnot,xSernot,xEmissao,xNomCli)

Local _aArea    := GetArea()
Local _aAreaSZR := {}
Local _aAreaSZS := {}
Local nTotBon   := 0

If !Empty(xCtrBnf)
	
	_aAreaSD2 := GetArea()
	DbSelectArea("SD2")
	DbSetOrder(3)
	Dbseek(xFilial("SD2")+xNumnot+xSernot+xCodCli+xLojCli,.T.)
	Do While !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_DOC == xNumnot .And.;
		SD2->D2_SERIE == xSernot .And. SD2->D2_CLIENTE == xCodCli .And. SD2->D2_LOJA == xLojCli
		
		//SOMA SOMENTE O QUE FOI BONIFICADO
		lBonifTes := FBuscaCpo("SF4",1,xFilial("SF4")+SD2->D2_TES, "F4_TESBONI") == "S"
		If lBonifTes
		//If (ALLTRIM(SD2->D2_TES) $ "504/565/508/596")//20160107 - incluido
			nTotBon := nTotBon + SD2->D2_TOTAL
		EndIf
		
		DbSelectArea("SD2")
		DbSkip()
	EndDo
	RestArea(_aAreaSD2)
	
	if nTotBon <> 0 .and. !empty( sf2 -> f2_ctrboni )     //20130620 - validacao para nao passar aqui se nao for bonificacao - senao nao atualiza corretamente legenda
		// saldo do contrato
		_aAreaSZR := GetArea()
		DbSelectArea("SZR")
		DbSetOrder(2)//MATHEUS
		If dbseek(xFilial("SZR")+xCodCli+xLojCli+xCtrBnf)//MATHEUS
			Reclock("SZR",.F.)
			
			/* 20130620 - ajustado os status, pois nao estao corretos - programacao antiga
			szr->zr_saldo := (szr->zr_saldo - nTotBon)
			szr->zr_situa := Iif(szr->zr_saldo <> 0, "7", "8")
			If szr->zr_saldo < 0
			szr->zr_saldo := 0
			szr->zr_situa := "8"
			EndIf */
			
			szr->zr_saldo := (szr->zr_saldo - nTotBon)
			szr->zr_situa := Iif(szr->zr_saldo <> 0, "3", "2")
			If szr->zr_saldo < 0
				szr->zr_saldo := 0
				szr->zr_situa := "2"
			EndIf
			MsUnlock("SZR")
		EndIf
		RestArea(_aAreaSZR)
		
		// notas fiscais que foram pagas pelo contrato bonificacao
		_aAreaSZS := GetArea()
		
		DbSelectArea("SZS")
		reclock("SZS",.t.)
		szs->zs_filial  := xFilial("SZS")
		szs->zs_codigo  := xCtrBnf
		szs->zs_cliente := xCodCli
		szs->zs_loja    := xLojCli
		szs->zs_nomcli  := xNomCli
		szs->zs_dtpgto  := xEmissao
		szs->zs_valor   := nTotBon
		szs->zs_numnf   := xNumnot
		szs->zs_serie   := xSernot
		szs->zs_emissao := xEmissao
		Msunlock("SZS")
		
		RestArea(_aAreaSZS)
	endif
EndIf

RestArea(_aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Permanen ³ Autor ³ Jose Vergani          ³ Data ³ Fev/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Plano de permanencia                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Permanen(xCtrBnf,xNumnot,xSernot,xEmissao)

Local _aArea    := GetArea()
Local _aAreaSD2 := {}
Local _aAreaSZZ := {}
Local _aAreaSZS := {}

Local _litros := 0

_aAreaSD2 := GetArea()
Dbselectarea("SD2")
Dbsetorder(3)
Dbseek(xFilial("SD2")+xNumnot+xSernot)
Do while !EOF() .and. xFilial("SD2") == sd2->d2_filial .And. xNumNot == sd2->d2_doc .And. xSernot == sd2->d2_serie
	
	lBonifTes := FBuscaCpo("SF4",1,xFilial("SF4")+SD2->D2_TES, "F4_TESBONI") == "S"
	If lBonifTes
	//If SD2->D2_TES $ ("508/504/565")
		
		//VERIFICA SE TEM BONIFICACAO DO PLANO DE PERMANCIA
		_aAreaSZZ := GetArea()
		DbSelectArea("SZZ")
		DbSetOrder(3)
		If dbseek(xFilial("SZZ")+sd2->d2_pedido+sd2->d2_cliente+sd2->d2_loja+sd2->d2_cod+sd2->d2_tes)
			DbSelectArea("SZZ")
			RecLock("SZZ",.F.)
			SZZ->ZZ_NFISCAL := xNumnot
			SZZ->ZZ_SERIE   := xSernot
			SZZ->ZZ_EMISSAO := xEmissao
			MsUnlock("SZZ")
		EndIf
		RestArea(_aAreaSZZ)
		
	EndIf
	
	//ACUMULA A QUANTIDADE DE LITROS DO CONTRATO DE BONIFICACAO
	If !Empty(xCtrBnf) .And. lBonifTes //SD2->D2_TES $ ("504/508/565")
		_litros := _litros + SD2->D2_QTSEGUM
	EndIf
	
	DbSelectArea("SD2")
	DbSkip()
EndDo
RestArea(_aAreaSD2)

//GRAVA A QUANTIDADE DE LITROS BONIFICADOS PELO CONTRATO
If !Empty(xCtrBnf)
	_aAreaSZS := GetArea()
	DbSelectArea("SZS")
	DbSetOrder(1)
	If dbseek(xFilial("SZS")+xCtrBnf)
		RecLock("SZS",.F.)
		szs->zs_litros := _litros
		MsUnlock("SZS")
	EndIf
	RestArea(_aAreaSZS)
EndIf

RestArea(_aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2460I   ºAutor  ³Microsiga           º Data ³  11/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//TRATAMENTO PARA NOTAS DE ENVIO DE CONSERVADORAS
Static Function Conserv(xNumnot,xSernot,xCodCli,xLojCli,xConserv,xNumMov,xCFO)

Local xOldCli := ""

_aAreaSD2 := GetArea()
//201602207 - não estava posicionando corretamente no registro da nota.
DbSelectArea("SD2")
DbOrderNickName("_FBD2CF")
If DbSeek(xFilial("SD2")+xNumnot+xSernot)
	DbSelectArea("SD2")
	RecLock("SD2",.F.)
		SD2->D2_CODBEM := xConserv
	MsUnlock("SD2")
Endif

RestArea(_aAreaSD2)

_aAreaST9 := GetArea()
DbSelectArea("ST9")
DbSetOrder(1)
If DbSeek(xFilial("ST9")+xConserv)
	
	RecLock("ST9",.F.)
	xOldCli         := ST9->T9_CLIENTE //controle para gravar o cliente anterior caso a nota seja deletada
	ST9->T9_CLIENTE := xCodCli
	ST9->T9_LOJACLI := xLojCli
	ST9->T9_NOMCLI  := fBuscaCpo("SA1",1,xFilial("SA	1")+xCodCli+xLojCli,"A1_NOME")
	ST9->T9_NOTA    := xNumnot
	ST9->T9_STSKIBN := "02"    //EM CLIENTE
	ST9->T9_DSTATUS := "ALOC"
	ST9->T9_DESCSTA := TABELA("Z3",ST9->T9_STSKIBN)
	
	//TES DE VENDA DE ATIVO IMOBILIZADO
	If xCFO == "5551"
		ST9->T9_SITBEM  := "I"  //INATIVA O BEM
		ST9->T9_SITMAN  := "I"  //INATIVA O BEM MNT
		ST9->T9_STSKIBN := "06" //SUCATEADA
		ST9->T9_DSTATUS := "DESCA"
		ST9->T9_DESCSTA := TABELA("Z3",ST9->T9_STSKIBN)
	EndIf
	
	MsUnLock("ST9")
	
EndIf
RestArea(_aAreaST9)

//GRAVACAO PARA O CONTROLE DE DOCUMENTOS
_aAreaZZ0 := GetArea()
DbSelectArea("ZZ0")
DbSetOrder(1)
If !(DbSeek(xFilial("ZZ0")+xNumnot+xSernot+xCodCli+xLojCli+xConserv))
	RecLock("ZZ0",.T.)
	ZZ0->ZZ0_FILIAL := xFilial("ZZ0")
	ZZ0->ZZ0_NUMNF  := xNumnot        //numero da nota fiscal
	ZZ0->ZZ0_SERIE  := xSernot        //serie da nota fiscal
	ZZ0->ZZ0_CODCLI := xCodCli        //codigo do cliente
	ZZ0->ZZ0_LOJA   := xLojCli        //loja do cliente
	ZZ0->ZZ0_CODBEM := xConserv       //numero da conservadora
	ZZ0->ZZ0_RETORN := "N" 				 //nao retornou o documento
	ZZ0->ZZ0_TPNOTA := "1" 				 //envio
	ZZ0->ZZ0_DTENV  := dDataBase      //data de envio
	ZZ0->ZZ0_OLDCLI := xOldCli        //cliente anterior a movimentacao
	MsUnlock("ZZ0")
EndIf
RestArea(_aAreaZZ0)

//GRAVACAO PARA O CONTROLE DE MOVIMENTACOES DE CONSERVADORAS
_aAreaSZK := GetArea()
DbSelectArea("SZK")
DbSetOrder(1)
If DbSeek(xFilial("SZK")+xNumMov)
	RecLock("SZK",.F.)
	SZK->ZK_STATUS  := "3" //FINALIZADA
	SZK->ZK_NFISCAL := xNumNot
	MsUnlock("SZK")
EndIf
RestArea(_aAreaSZK)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetDtVisi ºAutor  ³Ezequiel Pianegonda º Data ³  07/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna data da visita do pedido de venda da nf informada   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetDtVisi(cNota, cSerie)
Local aArea:= GetArea()
Local aSC6:= SC6->(GetArea())
Local dRet:= dDataBase


dbSelectArea("SD2")
dbSetOrder(3)
dbSeek(xFilial("SD2")+cNota+cSerie)
If Found()
	dbSelectArea("SC5")
	dbSetOrder(1)
	dbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
	If Found()
		dRet:= SC5->C5_DDTVISI
	EndIf
EndIf

RestArea(aSC6)
RestArea(aArea)
Return dRet       


Static Function AtuSF2(_cCliente,_cLoja,_cDoc,_cSerie)
               
Local aSF2:= SF2->(GetArea())
Local aSD2:= SD2->(GetArea())
Local _nNumReg := 0
Local nX := 0 //MATHEUS 
aStru := SF2->(dbStruct())
cQuery := "Select SUM(D2_VALICM) as F2_VALICM,"
cQuery += " SUM(D2_BASEICM) as F2_BASEICM, "
cQuery += " SUM(D2_VALIPI) as F2_VALIPI, "
cQuery += " SUM(D2_BASEIPI) as F2_BASEIPI, "
cQuery += " SUM(D2_DESPESA) as F2_DESPESA, "
cQuery += " SUM(D2_VALIMP5) as F2_VALIMP5, "
cQuery += " SUM(D2_VALIMP6) as F2_VALIMP6, "
cQuery += " SUM(D2_BASIMP5) as F2_BASIMP5, "
cQuery += " SUM(D2_BASIMP6) as F2_BASIMP6 "
cQuery += " from "+RetSqlName("SD2") +" SD2"
cQuery += " where SD2.D_E_L_E_T_ = ' ' "
cQuery += " and D2_FILIAL = '" + xFilial("SD2") + "'"
cQuery += " and D2_DOC = '"+_cDoc+"'"
cQuery += " and D2_SERIE = '"+_cSerie+"'"
cQuery += " and D2_CLIENTE = '"+_cCliente+"'"
cQuery += " and D2_LOJA = '"+_cLoja+"'"
DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"_SD2",.F.,.T.)

For nX := 1 To len(aStru)
If aStru[nX][2] <> "C" .And. FieldPos(aStru[nX][1])<>0
TcSetField("_SD2",aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
EndIf
Next nX
         

DBSelectArea("_SD2")
_SD2->(DbGotop())
DO While _SD2->(!Eof())
_nNumReg += 1
_SD2->(DbSkip())
EndDO
_SD2->(DbGotop())

_cDif := ""
DbSelectArea("SF2")
DbSetOrder(2)//F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
If DbSeek(xFilial("SF2")+_cCliente+_cLoja+_cDoc+_cSerie) .and. _nNumReg == 1

_cPict := PesqPict("SF2", "F2_VALBRUT")

If SF2->F2_VALICM <> _SD2->F2_VALICM
_cDif += "VALICM - Calculado : " + Transform(_SD2->F2_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALICM ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_BASEICM <> _SD2->F2_BASEICM
_cDif += "BASEICM - Calculado : " + Transform(_SD2->F2_BASEICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASEICM ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_VALIPI <> _SD2->F2_VALIPI
_cDif += "VALIPI - Calculado : " + Transform(_SD2->F2_VALIPI ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIPI ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_BASEIPI <> _SD2->F2_BASEIPI
_cDif += "BASEIPI - Calculado : " + Transform(_SD2->F2_VALICM ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALICM ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_DESPESA <> _SD2->F2_DESPESA
_cDif += "DESPESA - Calculado : " + Transform(_SD2->F2_DESPESA ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_DESPESA ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_VALIMP5 <> _SD2->F2_VALIMP5
_cDif += "VALCOF - Calculado : " + Transform(_SD2->F2_VALIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP5 ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_VALIMP6 <> _SD2->F2_VALIMP6
_cDif += "VALPIS - Calculado : " + Transform(_SD2->F2_VALIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_VALIMP6 ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_BASIMP5 <> _SD2->F2_BASIMP5
_cDif += "BASECOF - Calculado : " + Transform(_SD2->F2_BASIMP5 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP5 ,_cPict) + CHR(13)+CHR(10)
Endif
If SF2->F2_BASIMP6 <> _SD2->F2_BASIMP6
_cDif += "BASEPIS - Calculado : " + Transform(_SD2->F2_BASIMP6 ,_cPict) + " - Nota Fiscal : " + Transform(SF2->F2_BASIMP6 ,_cPict) + CHR(13)+CHR(10)
Endif

Endif

If !Empty(_cDif)

//Envia e-mail para alertar da alteração
//U_TSendMail("germano@dwtti.com.br","", "Alteração no SF2 ("+_cDoc+")da Diwibom",_cDif) // se porta Nil == 25  

RecLock("SF2",.F.)
SF2->F2_VALICM  := _SD2->F2_VALICM
SF2->F2_BASEICM := _SD2->F2_BASEICM
SF2->F2_VALIPI  := _SD2->F2_VALIPI
SF2->F2_BASEIPI := _SD2->F2_BASEIPI
SF2->F2_DESPESA := _SD2->F2_DESPESA
SF2->F2_VALIMP5 := _SD2->F2_VALIMP5
SF2->F2_VALIMP6 := _SD2->F2_VALIMP6
SF2->F2_BASIMP5 := _SD2->F2_BASIMP5
SF2->F2_BASIMP6 := _SD2->F2_BASIMP6
MsUnLock()

Endif


_SD2->(dbCloseArea())

 
RestArea(aSF2)
RestArea(aSD2)
Return

Static Function BaixaTit()
	Local _aAreaBaixa := GetArea()
	Local _aCabec := {}

	DbSelectArea("SE1")
	DbSetOrder(1)//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	DbSeek(xFilial() + SF2->F2_SERIE + SF2->F2_DOC)
	Do While !Eof() .And. SD2->D2_FILIAL==xFilial() .And. SE1->E1_PREFIXO+SE1->E1_NUM == SF2->F2_SERIE + SF2->F2_DOC
		
		Aadd(_aCabec, {"E1_PREFIXO" , SE1->E1_PREFIXO  , nil})
		Aadd(_aCabec, {"E1_NUM"     , SE1->E1_NUM      , nil})
		Aadd(_aCabec, {"E1_PARCELA" , SE1->E1_PARCELA  , nil})
		Aadd(_aCabec, {"E1_TIPO"    , SE1->E1_TIPO     , nil})
		Aadd(_aCabec, {"E1_CLIENTE" , SE1->E1_CLIENTE  , nil})
		Aadd(_aCabec, {"E1_LOJA"    , SE1->E1_LOJA     , nil})
		Aadd(_aCabec, {"AUTJUROS"   , 0                , nil})
		Aadd(_aCabec, {"AUTMULTA"   , 0                , nil})
		Aadd(_aCabec, {"AUTVALREC"  , SE1->E1_VALOR    , nil})
		Aadd(_aCabec, {"AUTMOTBX"   , "NOR"            , nil})
		Aadd(_aCabec, {"AUTDTBAIXA" , dDataBase        , nil})
		Aadd(_aCabec, {"AUTHIST"    , "Pgto À Vista B2B"      , nil})
		
		lMsErroAuto := .F.
							
		MSExecAuto({|a,b| fina070(a,b)},_aCabec,3,.F.) //3-Inclusao
		If lMsErroAuto
			MostraErro()
		Endif
		
		SE1->(DbSkip())
	Enddo

	RestArea(_aAreaBaixa)
Return

/*--------------------------------------------------------------------------------------------------*
| Func:  AtuSFTDif()                                                     									|
| Autor: Valmor Marchi                                              											|
| Data:  05/05/2020                                                   										|
| Desc:  Atualiza o valor do ICMS Diferido na tabela SFT (livros Fiscais)									|
| Alterações .:  /                                                            							|
*--------------------------------------------------------------------------------------------------*/
Static Function AtuSFTDif()
	Local _nNewValIcm := 0

	_nNewValIcm := SFT->FT_VOPDIF - SFT->FT_ICMSDIF

	RecLock("SFT",.F.)
		SFT->FT_VALICM := _nNewValIcm
	SFT->(MsUnLock())

	DbSelectArea("SF3")
	DbSetOrder(6) //F3_FILIAL+F3_NFISCAL+F3_SERIE
	DbSeek(xFilial("SF3")+ SFT->FT_NFISCAL + SFT->FT_SERIE)
	While !Eof() .And. SF3->F3_NFISCAL == SFT->FT_NFISCAL .And. SF3->F3_FILIAL == SFT->FT_FILIAL .And. SF3->F3_SERIE == SFT->FT_SERIE 
		If SF3->F3_ICMSDIF > 0

			RecLock("SF3", .F.)
			   SF3->F3_REPROC := "N"
			SF3->(MsUnlock())				

			EndIf

		SF3->(DbSkip())
	End

Return

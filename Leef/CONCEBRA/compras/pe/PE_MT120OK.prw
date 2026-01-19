#INCLUDE "PROTHEUS.CH"

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT120OK    ºAutor  ³ Diego Bueno        º Data ³  27/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ O ponto se encontra no final da função e deve ser utilizadoº±±
±±º          ³ para validações especificas do usuario onde será controladaº±±
±±º          ³ pelo retorno do ponto de entrada o qual se for.F.o processoº±±
±±º          ³ será interrompido e se .T. será validado.                  º±±
±±º          ³			      			                                  º±±
±±º          ³ Utilizado para obrigar o Centro de Custo.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT120OK()
	local aArea 							:= GetArea()
	local aAreaSCR 							:= SCR->(GetArea())
	local aAreaSAK 							:= SAK->(GetArea())
	local aAreaSC1 							:= SC1->(GetArea())
	Local aAreaSB1  						:= SB1->(GetArea())
	Local nPosCC    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_CC'})
	Local nPosConta    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_CONTA'})	
	Local nPosItem  						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_ITEM'})	
	Local nPosProd 				 			:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_PRODUTO'})	
	Local nPosRat   						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_RATEIO'})
	Local lPosDel   						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_REC_WT'})+1   
	Local nTotal    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_TOTAL'})  	
	Local nValor    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_PRECO'})	
	Local nQuant    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_QUANT'})
	Local nDtRef    						:= aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_DATPRF'})	
	Local lReturno  						:= .T.
	Local aGwHeadSCH						:= {}
	Local nPosSCHConta    					:= 0
	Local nPosSCHConta    					:= 0		

	if GetMv( "MV_XMT120K" , , .T.) .And. ! ("CNTA120" $ Funname() )

		For nI := 1 to Len(aCols)

			if aCols[nI,nPosRat] <> '1'

				if  ! aCols[nI,Len(aHeader)+1] .And. nPosCC > 0 .And. nPosRat > 0 .And. nPosItem > 0 .And. nPosProd > 0 .And. Empty(aCols[nI,nPosCC]) 
	
					MsgInfo("Por favor informe o Centro de Custo do item " + AllTrim(aCols[nI,nPosItem]) + " - " + AllTrim(aCols[nI,nPosProd]) + " " + ;
					AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CENTRO DE CUSTO")
	
					lReturno := .F. 
					exit
				endif
	
				if  ! aCols[nI,Len(aHeader)+1] .And. nPosConta > 0 .And. nPosRat > 0 .And. nPosItem > 0 .And. nPosProd > 0 .And. Empty(aCols[nI,nPosConta]) 
	
					MsgInfo("Por favor informe a Conta Contabil do item " + AllTrim(aCols[nI,nPosItem]) + " - " + AllTrim(aCols[nI,nPosProd]) + " " + ;
					AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CONTA CONTABIL") 

					lReturno := .F. 
					exit
				endif
					
			else // Rateio			

				If Empty(aGwHeadSCH)
					dbSelectArea("SX3")
					dbSetOrder(1)
					MsSeek("SCH")
					While !EOF() .And. (SX3->X3_ARQUIVO == "SCH")
					
						IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !AllTrim(SX3->X3_CAMPO)$"CH_CUSTO#CH_FILIAL" 
								aAdd(aGwHeadSCH,{ TRIM(x3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;			   
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_F3,;
							  	SX3->X3_CONTEXT } )
						EndIf
						
						dbSelectArea("SX3")
						dbSkip()
						
					EndDo
				EndIf				
				
				nPosSCHConta := aScan(aGwHeadSCH,{|x| AllTrim(x[2]) == 'CH_CONTA'})	
				nPosSCHCC    := aScan(aGwHeadSCH,{|x| AllTrim(x[2]) == 'CH_CC'})					

				For nGw := 1 to Len(aCpiSCH)
			 		For nGy := 1 to Len(aCpiSCH[nGw,2])
			
						if  /*! aCpiSCH[nGw,2,nGy,Len(aGwHeadSCH)+3] .And.*/ nPosSCHCC > 0 .And. Empty(aCpiSCH[nGw,2,nGy,nPosSCHCC]) 
			
							MsgInfo("Por favor informe o Centro de Custo no Rateio do item " + AllTrim(aCols[nI,nPosItem]) + " " + AllTrim(aCols[nI,nPosProd]) + " " + ;
							AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CENTRO DE CUSTO")
			
							lReturno := .F. 
							exit
						endif
			
						if /* ! aCpiSCH[nGw,2,nGy,Len(aGwHeadSCH)+3] .And. */ nPosSCHConta > 0 .And. Empty(aCpiSCH[nGw,2,nGy,nPosSCHConta]) 
			
							MsgInfo("Por favor informe a Conta Contabil no Rateio do item " + AllTrim(aCols[nI,nPosItem]) + " - " + AllTrim(aCols[nI,nPosProd]) + " " + ;
							AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[nI,nPosProd],"B1_DESC" ) ),"CONTA CONTABIL") 
		
							lReturno := .F. 
							exit
						endif																			
					Next
				Next				
            endif
		Next
	EndIf

	RestArea(aAreaSB1) 
	RestArea(aAreaSCR)
	RestArea(aAreaSAK)
	RestArea(aAreaSC1)	
	RestArea(aArea)

	Return(lReturno)
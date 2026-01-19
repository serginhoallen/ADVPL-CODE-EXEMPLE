#INCLUDE 'RWMAKE.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT120GOK  ºAutor  ³ Fernando Mazzarolo º Data ³  23/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apos a exclusao do PC limpa os Flag da Coleta              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS|COLETA                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT120GOK()

	Local cNumPed := PARAMIXB[1] //numero do pedido
	Local lDelSC7 := PARAMIXB[4] //Flag de Exclusao
	Local aArea   := GetArea()
	Local cColeta := ""
	
	If lDelSC7
		
		//verifica o NUmero da Coleta no Registro Deletado
	    cQuery := "SELECT C7_COLETA "
		cQuery += "FROM " + RetSQLName("SC7") 
		cQuery += "     WHERE  C7_NUM = '" + cNumPed + "'"
		cQuery += "       AND D_E_L_E_T_ = '*' " 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
		If !EOF()
			cColeta := TB2->C7_COLETA
		EndIf
		TB2->( DbCloseArea() )
		
		
		If !Empty( cColeta )
		
			DbSelectArea('ZF5')
			DbSetOrder(1)
			If DbSeek( xFilial('ZF5')+ cColeta ) 
				RecLock("ZF5",.f.)
				ZF5->ZF5_Status := " "
				MsUnlock()
            EndIf
            
			DbSelectArea('ZF6')
			DbSetOrder(1)
			DbSeek( xFilial('ZF6')+ cColeta ) 
			While !Eof() .And.  Zf6_Coleta == cColeta 
				RecLock("ZF6",.f.)
				ZF6->ZF6_Status := " "
				ZF6->ZF6_PCompr := "       "
				MsUnlock()
			
				DbSkip()
			EndDo  
			
						
			If ZF5->ZF5_Saldo < ZF5->ZF5_VlrTot
				
				If MsgYesNo( "Deseja Estornar as Compensacoes dos Adiantamento da Logistica ? " )
					    
					nVlrComp := 0 
					cQuery := "SELECT * " 
					cQuery += "  FROM " + RetSQLName("ZFM") + " ZFM " 
					cQuery += "     WHERE ZFM_FILIAL   = '" + xFilial("ZFM")      + "'"
					cQuery += "       AND ZFM_COLETA   = '" + ZF5->ZF5_Coleta     + "'"
					cQuery += "       AND ZFM.D_E_L_E_T_ <> '*' " 
					cQuery += " ORDER BY ZFM_FILIAL,ZFM_DATA "
					cQuery := ChangeQuery(cQuery)
					DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
					TcSetField("TW2","ZFM_DATA","D",8,0)
					DbGoTop()
					While !Eof()         
                        
						nVlrComp += TW2->ZFM_Valor	   
                                           
						DbSelectArea("ZF8")
						DbSetOrder(1)
    					If DbSeek( xFilial("ZF8") + TW2->ZFM_NUM )
	    					RecLock("ZF8",.f.)
							ZF8->ZF8_Saldo += TW2->ZFM_Valor	 				                          
							MsUnLock()
                        EndIf
                        
    					DbSelectArea("ZFM")
    					DbGoto( TW2->R_E_C_N_O_ )
    					RecLock("ZFM",.f.)
						DbDelete()    					                          
						MsUnLock()
				                
						DbSelectArea("TW2")
		            	DbSkip()
		            EndDo
					TW2->( DbCloseArea() )
				
					If nVlrComp > 0 //Deletou os boneco
						DbSelectArea("ZF5") 
						RecLock("ZF5",.f.)
						ZF5->ZF5_Saldo += nVlrComp	 				                          
						MsUnLock()
                        		
			        EndIf
			        
				EndIf   
				
			EndIf
			
			*******************************************************************************************************
			** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
			** Chamada da funcao q grava o Extrato On Line, Grava Exclusao da dos lancamentos do Extrato On Line 
			******************************************************************************************************
			U_F680Lanc( "N", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_VALCER , "REGISTRO COLETA:" + ZF5->ZF5_COLETA ,ZF5->ZF5_NUMZK3 )  
			
            If ZF5->ZF5_DIFFRT > 0 //Frete Lancado na Coleta
				U_F680Lanc( "F", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_DIFFRT , "FRETE REG.COL.: " + ZF5->ZF5_COLETA , ZF5->ZF5_ZK3FRE )  			                                                                              
			EndIf		
			
            //If ZF5->ZF5_DESPVI > 0 //Despesa Viagem Lancado na Coleta
			//	U_F680Lanc( "F", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_DESPVI , "DESPESA REG.COL.: " + ZF5->ZF5_COLETA ,ZF5->ZF5_ZK3VIA )  			                                                                             
			//EndIf		
            ********************************************************************************************         

			
			
			
							
		EndIf		    
	EndIf	               
	    
	RestArea(aArea)
	    
Return .t.
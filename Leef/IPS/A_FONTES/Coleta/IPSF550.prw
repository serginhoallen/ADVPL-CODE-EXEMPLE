#include 'protheus.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF550  บAutor  ณ Fernando Mazzarolo บ Data ณ  02/28/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrigi Municipio e Estado nos Certificados Coletados e nasบฑฑ
ฑฑบDesc.     ณ vendas dos mesmos.										   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica Sotware Sigasul / IPS                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF550()

Local lPrint    := .t.

	Private cPerg       := PADR("IPSF55",10) 

	ValidPerg()

	Pergunte(cPerg, .F.)


	
	Private aDados    := {}
	Private aSays     := {}
	Private aButtons  := {} 
	Private cCadastro := OemToAnsi("Ajuste de Municipio/Estado de Certificados ja Coletados" ) 
	Private nOpca     := 0
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo ajustar o Municipio/Estado que entrou o Certificado, ' )) 
	aAdd(aSays,OemToAnsi( ' baseando-se no cadatro do fornecedor, corrigindo assim a tabela( ZF6-Coletados) e  ' ))
	aAdd(aSays,OemToAnsi( ' tambem verifica se houve uma movimentacao de venda e corrige estes se houver.' ))
		
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)  }} )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
	

		Processa( {|| FormImp() },'Verificando Certificado...', "Aguarde....." )
        
	eNDiF
	
Return


//------------Impressao ------------------//
Static Function FormImp()



	// Agora ve o Total Recolhido de Oleo pela IPS     
	nTotMes := 0
	cQuery := "SELECT *  " 
	cQuery += " FROM " +   RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
	cQuery +=       " ZF6_COLETA       = '" + MV_PAR01				+ "' AND "
	cQuery +=       " ZF6_CERTIF       = '" + MV_PAR02				+ "' AND "
	cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
	cQuery +=       " ZF6_QTDE         > 0                               AND "
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP2', .F., .T.)
	If !Eof()
		                              
		
	  Begin Transaction
			
		
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek( xFilial("SA2") + TMP2->ZF6_CodFor )    
	    
		//verifica se foi lancado corretamente
	  	If ( SA2->A2_MunCol <> TMP2->ZF6_CodMun ) .Or. ( SA2->A2_Est <> TMP2->ZF6_UF )
	  	                                      
			//Aqui corrigi o lancamento no ZF6( coletado ) , baseado no cadastro ja corrigido.	  	                                                                            
	  		DbSelectArea("ZF6")
	  		DbGoto( TMP2->R_E_C_N_O_ )
	  	                              
	  	    RecLock("ZF6",.f.)
			ZF6->ZF6_CodMun := SA2->A2_MunCol
	  	    ZF6->ZF6_UF     := SA2->A2_Est 
	        MsUnLock()       
	         
	        
			//Verifica se ja foi vendido alguma quantidade do certificado....        
	 		If TMP2->ZF6_Qtde > TMP2->ZF6_Saldo
	        
	        	cQuery := "SELECT * " 
				cQuery += " FROM " + RetSqlName("ZF0") + " ZF0 " 
				cQuery += "WHERE  ZF0_CERTIF  = '" + TMP2->ZF6_CERTIF  + "' AND "
				cQuery +=       " ZF0_COLETA  = '" + TMP2->ZF6_COLETA  + "' AND "
				cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  			     "
				cQuery := ChangeQuery(cQuery)
				DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
				While !Eof()
										
					//verifica se foi lancado corretamente
				  	If ( SA2->A2_MunCol <> TMP1->ZF0_CodMun ) .Or. ( SA2->A2_Est <> TMP1->ZF0_UF )
				  	                                      
						
						//ESTA ERRADO ENTAO TEM QUE BUSCAR UM CERTIFICADO COM SALDO NO MESMO ESTADO PARA COLOCAR NO LUGAR DESTE QUE JA FOI VENDIDO....
						
						cQuery := "SELECT *  "
						cQuery += "FROM " + RetSqlName('ZF6') + " ZF6 " 
						cQuery += "WHERE  ZF6_FILIAL      = '" + xFilial("ZF6")            + "' "
						cQuery += " AND   ZF6_UF          = '" + TMP1->ZF0_UF              + "' " 
						cQuery += " AND   ZF6_STATUS      = 'S' "
						cQuery += " AND   ZF6_SALDO      >=  " + cValToChar(TMP1->ZF0_QTDVEN)  
						cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
						cQuery := ChangeQuery(cQuery)
						DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP3', .F., .T.)
						If !Eof()
								
						
							//Aqui corrigi o lancamento no ZF0( Certif Vendidos ) , baseado no cadastro ja corrigido.	  	                                                                            
					  		DbSelectArea("ZF0")
					  		DbGoto( TMP1->R_E_C_N_O_ )
					  	                              
					  	    RecLock("ZF0",.f.)
							ZF0->ZF0_CodMun := TMP3->ZF6_CodMun
					  	    ZF0->ZF0_UF     := TMP3->ZF6_UF
					  	    ZF0->ZF0_CERTIF := TMP3->ZF6_CERTIF
					  	    ZF0->ZF0_COLETA := TMP3->ZF6_COLETA
					  	    
					        MsUnLock()       
							     
							//Aqui diminui o saldo desta venda no novo certificado lancamento no ZF6( coletado )
					  		DbSelectArea("ZF6")
					  		DbGoto( TMP3->R_E_C_N_O_ )
					  	                              
					  	    RecLock("ZF6",.f.)
							ZF6->ZF6_CodMun := SA2->A2_MunCol
					  	    ZF6->ZF6_UF     := SA2->A2_Est 
					        ZF6->ZF6_SALDO  -= TMP1->ZF0_QTDVEN
			   		    	ZF6->ZF6_SELECA := TMP1->ZF0_CODSEL
					        MsUnLock()       
					         
				
				
							//Aqui Volta o Saldo do Certificado vendido no ZF6( coletado ) QUE ESTAVA COM A CIDADE ERRADA/MUNICIPIO
					  		DbSelectArea("ZF6")
					  		DbGoto( TMP2->R_E_C_N_O_ )
					  	                              
					  	    RecLock("ZF6",.f.)
							ZF6->ZF6_CodMun := SA2->A2_MunCol
					  	    ZF6->ZF6_UF     := SA2->A2_Est 
					  	    ZF6->ZF6_SALDO  += TMP1->ZF0_QTDVEN
			   		    	ZF6->ZF6_SELECA := space(6) //

					        MsUnLock()       
					         

						
						EndIf
						TMP3->( DbCloseArea() )
						
								
					
					EndIf
					
				
					DbSelectArea("TMP1")
					Dbskip()
				EndDo
				TMP1->( DbCloseArea() )
			
			        
	        
			EndIf
				        
	    EndIf    
	  
	  End Transaction
	        
	Else
	    MsgAlert( "Nao foi encontrado o certificado " + mV_pAR02 + " na coleta " + MV_pAR01 + " COMO finalizadas!")
	    
	EndIf
	TMP2->( DbCloseArea() )                                                                                               
			                                                                            
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "COLETA.........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "CERTIFICADO....?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
					X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()
		End
	Next
	
Return

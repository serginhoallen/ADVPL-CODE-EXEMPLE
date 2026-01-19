#include 'protheus.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF570  บAutor  ณ Fernando Mazzarolo บ Data ณ  02/28/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrigi Certificado errado                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica Sotware Sigasul / IPS                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF570()

	
	Private cPerg       := PADR("IPSF570",10) 

	ValidPerg()

	Pergunte(cPerg, .F.)


	
	Private aDados    := {}
	Private aSays     := {}
	Private aButtons  := {} 
	Private cCadastro := OemToAnsi("Corrigi Numeracao de Certificado ja Coletados" ) 
	Private nOpca     := 0
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo Corrigi Numeracao de Certificado ja Coletados. ' )) 
	aAdd(aSays,OemToAnsi(' Invertendo de um Certificado para o outro.                                     ' )) 
		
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

	cQuery := "SELECT R_E_C_N_O_ RECZF6 " 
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
			
		    cQuery := "SELECT R_E_C_N_O_ RECZF6 " 
			cQuery += " FROM " +   RetSqlName("ZF6")  	+ " ZF6  "
			cQuery += " WHERE ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
			cQuery +=       " ZF6_CERTIF       = '" + MV_PAR03				+ "' AND "
			cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
			cQuery +=       " ZF6_QTDE         > 0                               AND "
			cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
			cQuery := ChangeQuery(cQuery)
			DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
			If !Eof() .And. TMP1->RECZF6 > 0
		                     
			    //Aqui corrigi o lancamento no ZF6( coletado ) , baseado no cadastro ja corrigido.	  	                                                                            
		  		DbSelectArea("ZF6")
		  		DbGoto( TMP1->RECZF6 )
		  	                              
		  	    RecLock("ZF6",.f.)
				ZF6->ZF6_CERTIF := MV_PAR02
		        MsUnLock()       
			  
		  
		  	EndIf
		  	TMP1->( DbCloseArea() )
		                           
		    //Aqui corrigi o lancamento no ZF6( coletado ) , baseado no cadastro ja corrigido.	  	                                                                            
	  		DbSelectArea("ZF6")
	  		DbGoto( TMP2->RECZF6 )
	  	                              
	  	    RecLock("ZF6",.f.)
			ZF6->ZF6_CERTIF := MV_PAR03
	        MsUnLock()       
	    
	  
			lPri := .t.	
	  		cQuery := "SELECT R_E_C_N_O_ RECZF0  " 
			cQuery += " FROM " + RetSqlName("ZF0") + " ZF0 " 
			cQuery += "WHERE  ZF0_CERTIF  = '" + MV_PAR02  + "' AND "
			cQuery +=       " ZF0_COLETA  = '" + MV_PAR01  + "' AND "
			cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  			     "
			cQuery := ChangeQuery(cQuery)
			DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP3', .F., .T.)
			While !Eof()

				If lPri	
	  				
	  				lPri := .f.
	  				
			  		cQuery := "SELECT  R_E_C_N_O_ RECZF0  " 
					cQuery += " FROM " + RetSqlName("ZF0") + " ZF0 " 
					cQuery += "WHERE  ZF0_CERTIF  = '" + MV_PAR03  + "' AND "
					cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  			     "
					cQuery := ChangeQuery(cQuery)
					DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP4', .F., .T.)
					While !Eof()
		                        
		                
				  		DbSelectArea("ZF0")
				  		DbGoto( TMP4->RECZF0 )
				  	                              
				  	    RecLock("ZF0",.f.)
						ZF0->ZF0_CERTIF := MV_PAR02
				        MsUnLock()                     
		                 
		                DbSelectArea("TMP4") 
		        		DbSkip()
		            EndDo 
		  			TMP4->( DbCloseArea() )  
		  			
		  		EndIf
	                              
	  
	  			
				DbSelectArea("ZF0")
		  		DbGoto( TMP3->RECZF0 )
		  	                              
		  	    RecLock("ZF0",.f.)
				ZF0->ZF0_CERTIF := MV_PAR03
		        MsUnLock()                     
  
	  			DbSelectArea("TMP3") 
		    	DbSkip()
		    EndDo 
		  	TMP3->( DbCloseArea() )  
	  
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
	aAdd( aPerg , { "02", "CERTIF ORIG ...?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "03", "CERTIF DEST....?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })		
	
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

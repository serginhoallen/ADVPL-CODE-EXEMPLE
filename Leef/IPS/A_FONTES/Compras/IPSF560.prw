#include 'protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF560  บAutor  ณ Jorge Silva		  บ Data ณ  27/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Altera o lancamento da venda, voltando o saldo do certi-   บฑฑ
ฑฑบDesc.     ณ ficado e lancando uma nova venda em outro Municipio / UF    ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica Sotware Sigasul / IPS                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF560()

	Local lPrint  := .T.

	Private cPerg := "IPSF56" 

	ValidPerg()

	Pergunte( cPerg , .F. )


	
	Private aDados    := {}
	Private aSays     := {}
	Private aButtons  := {} 
	Private cCadastro := OemToAnsi( "Alteracao do lancamento de venda do Certificado ja Coletado" )
	Private nOpca     := 0
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo alterar a venda realizada, lancando para outro,' )) 
	aAdd(aSays,OemToAnsi( ' Municipio / UF.' ))
		
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)  }} )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
	

		Processa( {|| IPSALT() },'Verificando Certificado...', "Aguarde....." )
        
	eNDiF
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPSALT   บAutor   ณJorge Silva         บ Data ณ  27/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a alteracao.                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFabrica Sotware Sigasul / IPS                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IPSALT()

	// Busca a coleta e certificado informado
	nTotMes := 0
	cQuery := "SELECT *  " 
	cQuery += " FROM " +   RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF6_FILIAL     = '" + xFilial("ZF6") + "' AND "
	cQuery +=       " ZF6_COLETA     = '" + MV_PAR01		 + "' AND "
	cQuery +=       " ZF6_CERTIF     = '" + MV_PAR02		 + "' AND "
	cQuery +=       " ZF6_STATUS     = 'S' AND "
	cQuery +=       " ZF6_QTDE       > 0   AND "
	cQuery +=		 " ZF6.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMPZF6', .F., .T.)
	
	If TMPZF6->( !Eof() )
		                              

	   Begin Transaction
			
		// Busca a venda realizada
		cQuery := "SELECT *  " 
		cQuery += " FROM " +   RetSqlName("ZF0")  	+ " ZF0 "
		cQuery += " WHERE ZF0_FILIAL     = '" + xFilial("ZF0")     + "' AND "
		cQuery +=       " ZF0_COLETA     = '" + TMPZF6->ZF6_COLETA + "' AND "
		cQuery +=       " ZF0_CERTIF     = '" + TMPZF6->ZF6_CERTIF + "' AND "
		cQuery +=       " ZF0_STATUS     = 'S' AND "
		cQuery +=       " ZF0_QTDE       > 0   AND "
		cQuery +=		 " ZF0.D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMPZF0', .F., .T.)

		If !Eof()
								
						
			//Aqui corrigi o lancamento no ZF0( Certif Vendidos )
	  		DbSelectArea("TMPZF0")
	  		DbGoto( TMPZF0->R_E_C_N_O_ )
	  	                              
	  	   RecLock("ZF0",.f.)
		  	   ZF0->ZF0_UF     := MV_PAR03
		 		ZF0->ZF0_CODMUN := MV_PAR04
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

				TMPZF0->( DbCloseArea() )
			
			        
	        
			EndIf
				        
	    EndIf    
	  
	  End Transaction
	        
	Else
	    MsgAlert( "Nao foi encontrado o certificado " + mV_pAR02 + " na coleta " + MV_pAR01 + " COMO finalizadas!")
	    
	EndIf

	TMPZF6->( DbCloseArea() )                                                                                               
			                                                                            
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
	aAdd( aPerg , { "01", "Coleta............?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Certificado.......?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "03", "Estado Destino....?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "04", "Municipio Destino.?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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

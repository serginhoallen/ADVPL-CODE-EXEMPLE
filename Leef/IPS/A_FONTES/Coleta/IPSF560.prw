#include 'protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF560  บAutor  ณ Jorge Silva บ Data ณ  27/08/09 	        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Altera a venda realizada, colocando em outro municipio/uf  บฑฑ
ฑฑบDesc.     ณ que foi informado pelo usuario	 								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica Sotware Sigasul / IPS                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF560()

Local lPrint    := .t.

	Private cPerg       := PADR("IPSF56",10) 

	ValidPerg()

	Pergunte(cPerg, .F.)


	
	Private aDados    := {}
	Private aSays     := {}
	Private aButtons  := {} 
	Private cCadastro := OemToAnsi("Alterar o Municipio / UF de Coleta/Certificado finalizado." ) 
	Private nOpca     := 0
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo alterar o Municipio / UF de Coleta/Certificado finalizado ,' ) )
	aAdd(aSays,OemToAnsi(' mesmo se o mesmo ja foi vendido.' )) 
		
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



	// Busca a coleta e o certificado
	cQuery := "SELECT *  " 
	cQuery += " FROM " +   RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF6_FILIAL       = '" + xFilial("ZF6")		+ "'  AND "
	cQuery +=       " ZF6_COLETA       = '" + MV_PAR01				+ "'  AND "
	cQuery +=       "(  ZF6_CERTIF     = '" + MV_PAR02				+ "'  OR "
	cQuery +=       "   ZF6_NF         = '" + MV_PAR02				+ "') AND "	
	cQuery +=       " ZF6_STATUS       = 'S'   	                          AND "
	cQuery +=       " ZF6_QTDE         > 0                                AND "              
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMPZF6', .F., .T.)
	If TMPZF6->( !Eof() )
		   
		If Mv_Par05 > TMPZF6->ZF6_QTDE
			MsgAlert( "Quantidade Destino informada no parametro ้ maior que a quantidade do Registro de Coleta/Certificado !" )
			TMPZF6->( DbCloseArea() )
			Return  
		EndIf  
		   
		
		Begin Transaction                       
		
		lAtu := .f.                                        
		
		IF TMPZF6->ZF6_QTDE > 	TMPZF6->ZF6_SALDO //
		
			///SE ENTROU PQ JA FOI VENDIDO ENTAO TEM Q TIRAR DA VENDA ESTE CERTIFICADO E COLOCAR OUTRO NO LUGAR
		
	        cQuery := "SELECT *  " 
			cQuery += " FROM " +   RetSqlName("ZF0")  	+ " ZF0  "
			cQuery += " WHERE " //ZF0_FILIAL       = '" + xFilial("ZF0")		 + "' AND "
			cQuery +=       " ZF0_COLETA       = '" + TMPZF6->ZF6_COLETA + "' AND "
			cQuery +=       " ZF0_CERTIF       = '" + TMPZF6->ZF6_CERTIF + "' AND "
			cQuery +=       " ZF0_QTDVEN       > 0   AND "
			cQuery +=		" ZF0.D_E_L_E_T_  <> '*'  "
			cQuery := ChangeQuery(cQuery)
			DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMPZF0', .F., .T.)
			WHILE !EOF() 
	                     
	
				// Altera a venda, colocando o novo Estado e Municipio	  	                                                                            
				DbSelectArea("ZF0")
				DbGoto( TMPZF0->R_E_C_N_O_ )
	
				
				//ESTA ERRADO ENTAO TEM QUE BUSCAR UM CERTIFICADO COM SALDO NO MESMO ESTADO PARA COLOCAR NO LUGAR DESTE QUE JA FOI VENDIDO....
						
				cQuery := "SELECT *  "
				cQuery += "FROM " + RetSqlName('ZF6') + " ZF6 " 
				cQuery += "WHERE  ZF6_FILIAL      = '" + xFilial("ZF6")             + "' "
				cQuery += " AND   ZF6_UF          = '" + ZF0->ZF0_UF             + "' " 
				cQuery += " AND   ZF6_COLETA     <> '" + ZF0->ZF0_COLETA            + "' " 
				cQuery += " AND   ZF6_STATUS      = 'S' "
				cQuery += " AND   ZF6_SALDO      >=  " + cValToChar(ZF0->ZF0_QTDVEN)  
				cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
				cQuery += " ORDER BY ZF6_SALDO DESC "
				cQuery := ChangeQuery(cQuery)
				DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP3', .F., .T.)
				If !Eof()
						
							
					//Aqui corrigi o lancamento no ZF0( Certif Vendidos ) , COLOCANDO OUTRO CERTIFICADO COLETA COM SALDO NO LUGAR
			  	    RecLock("ZF0",.f.)
				    ZF0->ZF0_CODMUN := TMP3->ZF6_CODMUN
			  	    ZF0->ZF0_UF     := TMP3->ZF6_UF
			  	    ZF0->ZF0_CERTIF := TMP3->ZF6_CERTIF
			  	    ZF0->ZF0_COLETA := TMP3->ZF6_COLETA
			        MsUnLock()       
						     
					//Aqui diminui o saldo desta venda no novo certificado lancamento no ZF6( coletado )
				  	DbSelectArea("ZF6")
				  	DbGoto( TMP3->R_E_C_N_O_ )
				  	                              
				  	RecLock("ZF6",.f.)
					ZF6->ZF6_SALDO  -= ZF0->ZF0_QTDVEN
		   		    ZF6->ZF6_SELECA := ZF0->ZF0_CODSEL //ULTIMA VENDA
				    MsUnLock()       
				         
								
		
					//Aqui Volta o Saldo do Certificado vendido no ZF6( coletado ) QUE ESTAVA COM A CIDADE ERRADA/MUNICIPIO
			  		DbSelectArea("ZF6")
			  		DbGoto( TMPZF6->R_E_C_N_O_ )
			  	                              
			  	    RecLock("ZF6",.f.)
			  	    ZF6->ZF6_SALDO  += ZF0->ZF0_QTDVEN
	   		    	ZF6->ZF6_SELECA := space(6) 
			        MsUnLock()       
			         

				EndIf
				TMP3->( DbCloseArea() )
						
								
				DbSelectArea("TMPZF0")
				DbSkip()
			EndDo
			TMPZF0->( DbCloseArea() )	
			
			// JA VOLTEI TODO SALDO DA ROTINA	              
			 
			lAtu := .t.
		Else
			lAtu := .t.					     
		EndIf
			
		If lAtu 
			
					
		   //NAO ษ MAIOR ENTAO Sำ ALTERAR NO ZF6
			IF TMPZF6->ZF6_QTDE == MV_PAR05 
			   //ALTERA TUDA A QUANTIDADE ENTAO BASTA ALTERAR OS CAMPOS MUNICIPIO E UF

				DbSelectArea("ZF6")
				DbGoto( TMPZF6->R_E_C_N_O_ )
				  	                              
				RecLock("ZF6",.f.)
	   		ZF6->ZF6_UF     := MV_PAR03
	   		ZF6->ZF6_CODMUN := MV_PAR04 
	   		ZF6->ZF6_NOMMUN := POSICIONE("ZF3",1,XFILIAL("ZF3")+ MV_PAR04 ,"ZF3_DESCMU")
				MsUnLock()       
				
		  
		   ELSEIF TMPZF6->ZF6_QTDE > MV_PAR05 
		
				//Cria um registro novo com a quantida e a cidade nova e diminui do registro anterior.         
		
				nQtdNew := MV_PAR05 
						                         
			    DbSelectArea("ZF6")
				DbGoto( TMPZF6->R_E_C_N_O_ )
				  	                              
				RecLock("ZF6",.f.)
		   		ZF6->ZF6_SALDO  -= nQtdNew
		   		ZF6->ZF6_QTDE  -= nQtdNew 
		   		ZF6->ZF6_TOTAL  := ( ZF6->ZF6_QTDE * ZF6->ZF6_PRUNIT )
		   		MsUnLock()       
		   			
	   			//PEGA OS DADOS DOS CAMPOS
   				For nField := 1 To FCount()
					_cVar := 'Z'+FieldName(nField)
					M->&(_cVar) := FieldGet(nField)
				Next
          
	   			//CRIA REGISTRO NOVO REGISTRO E ATUALIZA                      
	   			RecLock("ZF6",.T.)
		   		For nField := 1 To FCount()
					_cVar  := 'Z'+FieldName(nField)
					_cVar2 := FieldName(nField)
					ZF6->&(_cVar2) := M->&(_cVar)
				Next
                                                
	            ZF6->ZF6_ITEM   := SOMA1(ZF6->ZF6_ITEM)
		   		ZF6->ZF6_UF     := MV_PAR03
			   	ZF6->ZF6_CODMUN := MV_PAR04 
			   	ZF6->ZF6_NOMMUN := POSICIONE("ZF3",1,XFILIAL("ZF3")+ MV_PAR04 ,"ZF3_DESCMU")
		   		ZF6->ZF6_SALDO  := nQtdNew
			   	ZF6->ZF6_QTDE   := nQtdNew  
			   	ZF6->ZF6_TOTAL  := ( nQtdNeW * ZF6->ZF6_PRUNIT ) 
			   	MsUnLock()       
			
		   EndIf
		    
		EndIf
		
			
		End Transaction
	   
	   
	        
	Else
	   MsgAlert( "Nao foi encontrado o certif/NF " + MV_PAR02 + " na coleta " + MV_PAR01 + "." )
	    
	EndIf
	TMPZF6->( DbCloseArea() )
			                                                                            
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Jorge Silva         บ Data ณ  28/08/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn                                                                                                                               
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Coleta............?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Certif/NF.........?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"ZF7"   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "03", "UF Destino........?", "mv_ch3", "C",  2 , 0 ,"MV_PAR03","G" ,"12" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "04", "Municipio Destino.?", "mv_ch4", "C",  7 , 0 ,"MV_PAR04","G" ,"ZF3" , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "05", "Quantidade Destino?", "mv_ch5", "N",  9 , 2 ,"MV_PAR05","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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

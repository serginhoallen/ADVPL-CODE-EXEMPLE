#Include "PROTHEUS.CH"
#include "ap5mail.ch"
#include "tbiconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ        
ฑฑบPrograma  ณ IPSF710  บ Autor ณ Fernando Mazzarolo บ Data ณ  18/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao Adiantamento de coleta Automatizado                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento UNI SOLUCAO                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF710( _lEmail_WF )
    
	Local lEmail := ( _lEmail_WF == .T. ) 
	                                   
	If lEmail

		PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" 
	
	EndIf
	
	
    Private aLista     := {}
    Private aButtons   := {} 

    Private oEnchoice
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
    Private oNo      := Loadbitmap(GetResources(), 'LBNO')

	DbSelectArea("SA2") 
	DbSetOrder(1)
    
	cQuery := "SELECT A2_FILIAL,A2_COD,A2_LOJA,A2_NOME,A2_NREDUZ,A2_CGC,A2_PTOADI,A2_ADIMIN,R_E_C_N_O_ RECSA2 "
	cQuery += "  FROM " + RetSQLName("SA2") 
	cQuery += " WHERE A2_FILIAL    = '" + xFilial("SA2")      + "'"
	cQuery += "   AND A2_PTOADI    > 0 "
	cQuery += " ORDER BY A2_FILIAL,A2_COD,A2_LOJA "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW4",.F.,.T.)

	DbGoTop()                       
	While !Eof()         
	   
		nSaldo := U_F680Cons(  TW4->A2_COD, TW4->A2_LOJA )
		nSaldo := nSaldo * -1
		
		If nSaldo <= TW4->A2_PTOADI .And. nSaldo > 0
		
	        nVlrAdi :=  TW4->A2_ADIMIN - nSaldo      
	        
						//    1        2            3                 4          5           6         7              8
			aAdd( aLista, { .f. , TW4->A2_COD , TW4->A2_LOJA, TW4->A2_NOME, nSaldo , TW4->A2_ADIMIN, TW4->A2_PTOADI,nVlrAdi} )
			
		EndIf	
		
		DbSelectArea("TW4") 
		DbSkip()				
	EndDo                                                                                      
	TW4->( DbCloseArea() )                       
	
	
	//Versao Interface com Usuario
	If !lEmail  
		
		If Len( aLista ) <= 0
			MsgInfo( "Nใo foi encontrado nenhum motorista com Saldo menor que o Ponto de Adiantamento!" )
			Return
		EndIf
	                                
		nOpcA := 0                                
		Define MsDialog oDlg Title 'Selecionar Motorista p/ Geracao do Adiantamento'  From 000,000 To 400,900 Of oMainWnd Pixel
	
		@005,000  LISTBOX oList FIELDS HEADER '  ','Codigo','Loja','Nome','Saldo Atual','Adiant.Minimo','Ponto Adiant.','Valor Adiantamento' ;
		     SIZE 445,190  PIXEL OF oDlg ON dblClick(aLista := SDTroca(oList:nAt,aLista),oList:Refresh() )
	
		If Len( aLista ) > 0 // Existe Algum Municipios para ser apontados para alguma regiao
	
			oList:SetArray(aLista)
			oList:bLine:={|| {If(aLista[oList:nAt,01],oOk,oNo), ;
								 aLista[oList:nAt,02] ,;
							   	 aLista[oList:nAt,03] ,;
							   	 aLista[oList:nAt,04] ,;
							   	 Transform(aLista[oList:nAt,05],"@E 999,999.99") ,;
							   	 Transform(aLista[oList:nAt,06],"@E 999,999.99") ,;
							   	 Transform(aLista[oList:nAt,07],"@E 999,999.99") ,;						   	 
							   	 Transform(aLista[oList:nAt,08],"@E 999,999.99") } }
	
			oList:Refresh()
	
		EndIf
	
		Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered
	
		If nOpcA == 1 	//Se Clicar no botao OK
			
			For nI := 1 To Len( aLista )
		
				If aLista[ nI,1 ]
		         
		         	DbSelectArea("SA2") 
					DbSetOrder(1)
	                DbSeek( xFilial('SA2') + aLista[nI,2] + aLista[nI,3] )
		         
		            
		            cNumZF8 := GetSxeNum("ZF8","ZF8_NUM")   
		            
					DbSelectArea("ZF8")
					RecLock("ZF8",.t.)
			        ZF8->ZF8_Num    :=  cNumZF8
				    ZF8->ZF8_Nature	:= "10001"
				    ZF8->ZF8_CodFor := aLista[nI,2]  // ???? Nome dos campos
				    ZF8->ZF8_Loja   := aLista[nI,3]  // ???? Nome dos campos	
			   		ZF8->ZF8_DtEmis := dDataBase
					ZF8->ZF8_Vencto	:= dDataBase
					ZF8->ZF8_VlrTit := aLista[nI,8]	
				    ZF8->ZF8_CodFor	:= aLista[nI,2]
				    ZF8->ZF8_Loja	:= aLista[nI,3]		  
				    ZF8->ZF8_Nome   := aLista[nI,4]    
				    ZF8->ZF8_LIB    := "N"
			        ZF8->ZF8_BANCOD := SA2->A2_BANCOL
				    ZF8->ZF8_AGENCD := SA2->A2_AGENCOL
				    ZF8->ZF8_DVAGED := SA2->A2_DVAGDEP
				    ZF8->ZF8_NUMCOD := SA2->A2_NUMCODE
				    ZF8->ZF8_DVCOND := SA2->A2_DVCONDE
				    ZF8->ZF8_BANCO  := RetBcoIPS( 1 , SA2->A2_BANCOL )
					ZF8->ZF8_AGENCI := RetBcoIPS( 2 , SA2->A2_BANCOL )
					ZF8->ZF8_CONTA  := RetBcoIPS( 3 , SA2->A2_BANCOL )
					MsUnLock()
					
					ConfirmSx8()   
					
					
					********************************************************************************************
					** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
					*** Chamada da funcao q grava o Extrato On Line, Grava Entrada Saldo p/Motorista.
					********************************************************************************************
					cNumZK3 := U_F680Lanc( "A", ZF8->ZF8_CodFor, ZF8->ZF8_Loja , ZF8->ZF8_DtEmis , ZF8->ZF8_VlrTit , "ADIAND. DE COL.: " + ZF8->ZF8_Num  )                                           
					
					RecLock("ZF8",.f.)
					ZF8->ZF8_NUMZK3 := cNumZK3
					MsUnLock()
					********************************************************************************************			               
							
				EndIf
			Next 
		    
		EndIf //Se Clicar no botao OK
   Else
        //Versao Email

	    /* ..    para teste .. 
	    	aAdd( aLista, { .f. , "008899" , "01" , "JORGE LUIS DA CARRETA" , 300 ,  1000 , 400 , 700  } )
			aAdd( aLista, { .f. , "445500" , "01" , "JOEL DO OLEO"          , 200 ,  1000 , 200 , 800  } )
			aAdd( aLista, { .f. , "445566" , "01" , "CLAUDIO CEZAR MARRETA" , 500 ,  2500 , 600 , 2000 } )
		....*/
	
    	    
        cCRLF  := Chr(13) + Chr(10)
        
        cText := '<html> <body><table border=1 width="657" height="29" cellspacing="1" >'+ cCRLF
		cText += '  <tr><td> MOTORISTA </td><td> VLR SALDO </td><td> ADIANT MIN </td><td> PTO ADIANT </td><td> VLR ADIANT </td></tr>'+ cCRLF

        For nI := 1 To Len( aLista )                                                                                                      

	        cText += '  <tr>' 
	        cText += '    <td>' + Left( aLista[nI][4] ,40 )                    + ' </td> '
	        cText += '    <td>' + Transform( aLista[nI][5], "@E 999,999.99" )  + ' </td> '
		    cText += '    <td>' + Transform( aLista[nI][6], "@E 999,999.99" )  + ' </td> '
            cText += '    <td>' + Transform( aLista[nI][7], "@E 999,999.99" )  + ' </td> '
		    cText += '    <td>' + Transform( aLista[nI][8], "@E 999,999.99" )  + ' </td> '
		    cText += '  </tr>'  + cCRLF
		     
    	Next                  
    	cText += '</table></body></html>'
    	
		cBody  := " ABAIXO A RELAวรO DOS MOTORISTA QUE PRECISAM DE ADIANTAMENTOS: " + cCRLF
		cBody  +=  cText 
		
		cSubject  := "MOTORISTA SEM DINHEIRO - ADIANTAMENTO AUTOMATICO"       
		
		cEmailTo  := GetNewPar("IP_EMAILOG","zaida.bitencourt@ips.ind.br") 
		cEmailBcc := ""
		cServer   := GetMV('MV_RELSERVE') 
		cAccount  := GetMV('MV_EMCONTA') 
		cRemete   := "WF Logistica" 
		cPassword := GetMV('MV_EMSENHA') 
		lAuth     := .T.
		lResult   := .F.
		cError    := ""
		
		// conectando-se com o servidor de e-mail
		CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult  
		
		If !lResult
			
			//Erro na conexao com o SMTP Server
			//GET MAIL ERROR cError
			//MsgInfo( cError, OemToAnsi( "Nao foi possivel CONECTAR no servidor " + cServer + " . Email nao enviado!" ) )
			
		Else
			//Envia e-mail
			SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody RESULT lResult
			
			//If !lResult
				//Erro no envio do email
			//	GET MAIL ERROR cError
			//	Help(" ",1,"ATENCAO",,cError,4,5)
			//Else
			//	MsgInfo( "Email Enviado com sucesso!")	
			//EndIf
			
			DISCONNECT SMTP SERVER

		EndIf

		RESET ENVIRONMENT			
   EndIf
   		
Return Nil
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  F710Email บ Autor ณ Fernando Mazzarolo  บ Data ณ  31/03/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao faz a chamada da rotina de envio, passando parametro ฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F710Email()
 
	_lEmail_WF := .T.
	
	U_IPSF710( _lEmail_WF )                       

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  RetBcoIps บ Autor ณ Fernando Mazzarolo  บ Data ณ  187/03/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o banco da IPS de acordo com o banco do motorista บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function RetBcoIps(  nIt, cbco )
        
    
	Local aBco := {}     
	
	aAdd( aBco,{ "001" , "34150", "3293"       } )
	aAdd( aBco,{ "041" , "0670" , "180299710"  } )
	aAdd( aBco,{ "341" , "1444" , "00030"      } )
	aAdd( aBco,{ "237" , "37087", "0013761"    } )
	aAdd( aBco,{ "104" , "3461" , "00000001"   } )
	aAdd( aBco,{ ""    , ""    , ""            } )
	
	nPos := aScan(aBco,{|x|  x[1]== cBco } )
	If nPos <= 0
		nPos := Len(aBco)
	EndIf
	
Return( aBco[nPos][nIt] ) 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SDTroca บ Autor ณ Jorge Alberto Silva   บ Data ณ  27/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca / Desmarca os campos da tela                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function SDTroca( nIt, aVetor, nFim )

	If !aVetor[ nIt , 1 ]  //Se Falso .. usuario Quer Selecionar Abro tela para confirmar o valor
	                                      
	    nVlrAdi := aVetor[ nIt , 8 ]
		                     
		lOk := .f.
		Define MsDialog oDLG1 TITLE "Valor do Adiantamento "  FROM 0,0 TO 300,600 PIXEL

		@ 020,010 Say  "Saldo Motorista: " + Transform( aVetor[ nIt , 5 ],"@E 999,999.99" )  Pixel
		
		@ 040,010 Say  "Adiant. Minimo: " + Transform( aVetor[ nIt , 6 ],"@E 999,999.99" )  Pixel		

		@ 060,010 Say  "Valor Adiantamento " Pixel
		@ 060,100 MsGet nVlrAdi Size 030,08 Of oDLG1 Picture '@E 999,999.99' Pixel
		
		@ 120,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION ( lOk := .t. , oDLG1:End() )
		@ 120,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION ( lOk := .f. , oDLG1:End() )
		ACTIVATE DIALOG oDLG1 CENTERED
		 
        If lOk 
			aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
			aVetor[ nIt , 8 ] := nVlrAdi
	    EndIf
	
	Else
		aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
		
	EndIf

    
Return( aVetor )    


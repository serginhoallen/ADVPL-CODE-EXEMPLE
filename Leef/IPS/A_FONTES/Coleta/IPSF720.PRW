#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPSF720   บAutor  ณ Fernando Mazzarolo บ Data ณ  05/03/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Importa CSV e atualiza Cod Instalacao Fepam no Cad Clientesบฑฑ
ฑฑบ          ณ e Fornecedores                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF720( )


	If !MsgYesNo("Deseja Importar o arquivo Texto formato CSV(separado por ';') de Cod Instalacao ANP e Atualizar o cadastro de Cliente e Fornecedores ?" )
		Return		
  	EndIf		

	Processa( {|| FImp() }, "Processando", "Aguarde..." )
	
Return

Static Function FImp()

	Local aDados := {}
	Local cTipo := "Arquivos (*.csv) |*.csv|"
	Local cPathArq

	ProcRegua( 115300 )
	
	// Usuario seleciona o arquivo a ser processado
	cPathArq := cGetFile( cTipo , "Selecione o arquivo *.CSV ",,)
	
	If FT_FUse( cPathArq ) <> -1 //Verifica se o Projeto esta Disponivel para uso
	
		// posiciona no Inicio do Arquivo
		FT_FGOTOP()
		
		While !FT_FEOF()
	
			IncProc("Processando Arq. Txt..." )
			
			cLinha := AllTrim( FT_FREADLN() )
			
			aArquivo := aBIToken( cLinha, ";")
	
			If Len( aArquivo ) > 0 	
				
				aAdd(aDados,{ StrZero( aArquivo[1] ,14 ) , cValToChar( aArquivo[2] ) } )
	
			EndIf		
	
			// Proxima linha
			FT_FSKIP()
		EndDo
		
		// libera o arquivo
		FT_FUSE()
	EndIf
	
	nCont := 0 
	
	If Len( aDados ) > 0
			
		DbSelectArea("SA1")
		DbSetOrder(3) 
		Count to nCont
		ProcRegua( nCont )
		DbGotop()
		While !Eof()

			IncProc( "Atualizando Clientes .. " ) 
					
			nPos := aScan(aDados,{|x| x[1] == SA1->A1_Cgc })
              
			cCodInstal :=  If( nPos <= 0 , "0", aDados[nPos][2]  )
			
			If SA1->A1_Instal <> cCodInstal  
				RecLock("SA1",.f.)
				SA1->A1_Instal := cCodInstal  
				MsUnLock()
			EndIf
			
			DbSelectArea("SA1")
			DbSkip()
        EndDo
	        
		      
		DbSelectArea("SA2")
		DbSetOrder(3) 
		Count to nCont
		ProcRegua( nCont )
		DbGotop()
		While !Eof()

			IncProc( "Atualizando Fornecedores .. " ) 
					
			nPos := aScan(aDados,{|x| x[1] == SA2->A2_Cgc })
           
			cCodInstal :=  If( nPos <= 0 , "0", aDados[nPos][2]  )
			
			If SA2->A2_Instal <> cCodInstal  
				RecLock("SA2",.f.)
				SA2->A2_Instal := cCodInstal  
				MsUnLock()
			EndIf
			
		
			DbSelectArea("SA2")
			DbSkip()
        EndDo
	    

	EndIf
	
Return

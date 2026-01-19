#include "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IPSF661³ Autor ³ Fernando Mazzarolo   ³ Data ³05/10/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao Excel XML Arquivo FEPAM                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

User Function IPSF661() //U_IPSF650() 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Local aArea := GetArea()
	
	Private aSays     := {}
	Private aButtons  := {}
	Private cCadastro := OemToAnsi('Geracao do Arquivo FEPAM.')
	Private nOpca     := 0
	Private cPerg     := Padr('IPSF661NEW',Len(SX1->X1_GRUPO))
	Private aPerg     :={}
	Private cArq      := Space(150)
	Private lArqOk    := .f.
	
	//..Perguntas -- Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 	   Def02 		Def03 Def04 Def05  Valid
	aAdd( aPerg , { "01", "Periodo De    ?"     , "mv_ch1", "D",   8, 0 ,"MV_PAR01","G" ,"", ""        ,""       	," ","   ","   ", "" } )	
	aAdd( aPerg , { "02", "Periodo Ate   ?"     , "mv_ch2", "D",   8, 0 ,"MV_PAR02","G" ,"", ""        ,""       	," ","   ","   ", "" } )	
	aAdd( aPerg , { "03", "Cod Recebedor FEPAM?", "mv_ch3", "C",  10, 0 ,"MV_PAR03","G" ,"", ""        ,""       	," ","   ","   ", "" } )	
	aAdd( aPerg , { "04", "Cod Residuo FEPAM ?" , "mv_ch4", "C",  11, 0 ,"MV_PAR04","G" ,"", ""        ,""       	,"","   ","   ", "" } )	
	aAdd( aPerg , { "05", "Nr Planilha    ?"    , "mv_ch5", "C",   2, 0 ,"MV_PAR05","G" ,"", ""        ,""       	,"","   ","   ", "" } )	
	aAdd( aPerg , { "06", "Unidade Recebimento?", "mv_ch6", "C",  10, 0 ,"MV_PAR06","G" ,"", ""        ,""       	,"","   ","   ", "" } )	     
	aAdd( aPerg , { "07", "Data Entrega       ?", "mv_ch7", "D",   8, 0 ,"MV_PAR07","G" ,"", ""        ,""       	,"","   ","   ", "" } )	
	aAdd( aPerg , { "08", "Nome Responsavel   ?", "mv_ch8", "C",  50, 0 ,"MV_PAR08","G" ,"", ""        ,""       	,"","   ","   ", "" } )	     
	

	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
	
		If !DbSeek(cPerg + aPerg[nn,1] )
	
			RecLock("SX1",.T.)
			Replace ;
			X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
			X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
			X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
			X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
			X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
			X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
			X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
			X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
			MsUnlock()
		EndIf
	Next nn
	
	AADD(aSays,OemToAnsi('Este programa tem o objetivo de fazer a geracao de um arquivo texto ') )
	AADD(aSays,OemToAnsi('para FEPAM, conforme layuot pre definido!') )
	AADD(aSays,OemToAnsi('') )
	
	AADD(aButtons, {  5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, {  1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	AADD(aButtons, {  2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1 
	
		Processa  ({|| OkGeraTXT() }, 'Processando...')
	Endif
	
	RestArea( aArea )
	
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkGeraTXTºAutor  ³Microsiga           º Data ³  10/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina Principal                                           º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function OkGeraTXT()
	
	Local cTXT       := ""             
	Local cSeparador := "#"                                            
	Local cSeq       := "001"
	Local cHoraMinu  := SubStr( Time(), 1, 2 ) + SubStr( Time(), 4, 2 )
	Local cArquivo   := "C:\temp\FEPAM_" + DtoS( dDataBase ) + "_" + cHoraMinu + "_" + cSeq + ".txt"
	Local nRecno     := 1
	Local aDados     := {}   
	
	nhdl := fcreate( cArquivo )
	If nhdl < 0
		Aviso( "Atenção!","Erro na criacao do arquivo FEPAM_AAAAMMDD_HHMM_SEQ.TXT , o arquivo esta aberto por outro aplicativo, ou verifique se existe o diretorio C:\temp\ !", { "OK" } )
		RestArea( aArea )
		Return ( Nil )
	EndIf

	Pergunte(cPerg,.f. )
	              
	//CABEC TXT
	cCabec := AllTrim(MV_Par03) //Cod Recebedor
	cCabec += cSeparador
	cCabec += AllTrim(MV_Par05) //Nr Planilha
	cCabec += cSeparador
 	cCabec += Substr( DtoC( MV_Par07 ) , 1, 2 ) + Substr( DtoC( MV_Par07 ) , 4, 2 ) + Substr( DtoS( MV_Par07 ) , 1, 4 ) //DDMMAAA
	cCabec += cSeparador
 	cCabec += StrZero( Month(Mv_Par01), 2 )
 	cCabec += cSeparador
 	cCabec += cValtoChar( Year(Mv_Par01) )
 	cCabec += cSeparador
	cCabec += AllTrim(Mv_Par06) //Unidade Recebimento                                          
	cCabec += cSeparador	
	cCabec += AllTrim(Mv_Par08) 
	cCabec += CHR(13)+CHR(10)
	fwrite( nhdl, cCabec )     
	                                                          
	nLin := 1
	
	//ITENS DO TXT		
	cQuery := "SELECT ZF6_CNPJ , SUM( ZF6_QTDE ) ZF6_QTDE " 
	cQuery += "FROM " + RetSqlName("ZF6") + " ZF6, " + RetSqlName("ZF5") + " ZF5 "  
	cQuery += "WHERE ZF6_FILIAL   = '" + xFilial("ZF6") + "' "        
	cQuery += "  AND ZF6_STATUS   = 'S' " 
	cQuery += "  AND ZF6_COLETA   = ZF5_COLETA "
	cQuery += "  AND ZF5_DTSAID  >= '" + DToS(MV_PAR01) + "' "
	cQuery += "  AND ZF5_DTSAID  <= '" + DToS(MV_PAR02) + "' "   
	cQuery += "  AND ZF5.D_E_L_E_T_   = ' ' "                
	cQuery += "  AND ZF6.D_E_L_E_T_   = ' ' "                
	cQuery += "GROUP BY ZF6_CNPJ "
	cQuery := ChangeQuery(cQuery)
	MemoWrite("IPSF661.SQL",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	TcSetField("TRB01", "ZF6_DATA", "D")
	DbSelectArea("TRB01")
	Count To nRecno
	DbGotop()
	ProcRegua(nRecno)
	dbSelectArea("TRB01") 
	While !Eof()
    
    	IncProc()  
    	             
   		DbSelectArea("SA2")                   
   		DbSetOrder(3) //FILIAL + CGC
   		DbSeek(xFilial("SA2") + TRB01->ZF6_CNPJ  )
    	                   
	    cCodFepam := AllTrim( If( Empty( SA2->A2_FEPAM )          , "FEPAM_NAO_CAD" , SA2->A2_FEPAM ) )
	    cCnpj     := AllTrim( If( Len( Trim( SA2->A2_CGC )) == 14 , SA2->A2_CGC     , "SN"          ) )
	    cCpf      := AllTrim( If( Len( Trim( SA2->A2_CGC )) == 14 , "SN"            , SA2->A2_CGC   ) )

		aAdd( aDados , {  TRB01->ZF6_QTDE /1000 , cCodFepam , cCnpj , cCpf } )
	
		DbSelectArea("TRB01")
		DbSkip()
	EndDo
	TRB01->( DbCloseArea() )
	
   

	// Classifica por Cod Fepam
	aSort( aDados ,,,{ |X,Y| X[2] < y[2] } )
    
   	ProcRegua(Len(aDados)) 
                               
	For nI := 1 To Len( aDados )
	                     
	  	IncProc()
	  	//Quebra Automatica em 1 mil registro contando cabecalho     
    	If nLin == 700 //1000
	     	fClose(nhdl) // fecha arquivo texto 
			cSeq     := Soma1(cSeq)
			cArquivo := "C:\temp\FEPAM_" + DtoS( dDataBase ) + "_" + cHoraMinu + "_" + cSeq + ".txt"
			nhdl     := fcreate( cArquivo )
			fwrite( nhdl, cCabec )     	
			nLin     := 1
		EndIf    	
    	
    	nLin += 1
	    
	
		cTXT := AllTrim( MV_Par04 )  //Cod Residuo
		cTXT += cSeparador
		cTXT += StrTran( Transform( aDados[nI,1] , "@E 999999.999")," ", "") //Qtd Metro Cubico"
		cTXT += cSeparador
	 	cTXT += '004'        //Metros Cubicos - Fixo
		cTXT += cSeparador
	 	cTXT += aDados[nI,2] 
	 	cTXT += cSeparador
	 	cTXT += aDados[nI,3] 
	 	cTXT += cSeparador
	 	cTXT += aDados[nI,4] 
		cTXT += cSeparador	
		cTXT += "NÃO INFORMADO"
		cTXT += CHR(13)+CHR(10)
		fwrite( nhdl, cTXT ) 
	
    
    Next

	fClose(nhdl) // fecha arquivo texto

	MsgInfo( "Arquivo gerado com sucesso no diretorio C:\Temp\" )

Return


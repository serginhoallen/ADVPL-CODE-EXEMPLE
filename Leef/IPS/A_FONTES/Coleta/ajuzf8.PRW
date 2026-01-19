#INCLUDE "PROTHEUS.CH"


User function AJUZF8()
    

  	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Declaracao de Variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	Private aSays     := {}
	Private aButtons  := {}
	Private cCadastro := "Verificacao da Liberacao LOG(PA) Logistica x financeiro."
	Private nOpca     := 0
    
	Private cPerg := PADR("AJUZF8",10 )
	
	ValidPerg()                     
	

	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo verificar se determinados Adiantamentos') )
	aAdd(aSays,OemToAnsi(' da Logistica integraram corretamente no financeiro, os que nao tiverem no' ) )
	aAdd(aSays,OemToAnsi(' financeiro terao seus status retornado como nao liberado.' ) )	
	
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )               
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
		Processa  ({|| PROCPRINC() }, 'Verificando PA .')
	Endif
	
Return
  
///rotina principal  
Static Function PROCPRINC()
    
	Pergunte(cPerg,.f. )	                          
	
	cDir := Alltrim( MV_PAr03)
            
	cDir += If( Right(cDir,1) =="\","","\")

	cArquivo := cDir + "ajuzf8_" + (StrZero(Year(ddatabase),4) + '_' + StrZero(Month(ddatabase),2) + '_' + StrZero(Day(ddatabase),2)) + '_' + SUBSTR(TIME(),1,2) + '_' + SUBSTR(TIME(),4,2) + '_' + SUBSTR(TIME(),7,2) + ".csv"
	nhdl := fcreate( cArquivo )

	
    //cabecalho
	cCSV := "NUM ADIANTAMENTO ; DATA EMIS ; VALOR "+ CRLF
		          
	fwrite( nhdl, cCSV ) // grava o cabecalho
	

    nReg := 0
 
	cQuery := " SELECT * , R_E_C_N_O_ RECZF8 "
	cQuery += " FROM " + RetSqlName("ZF8") "
	cQuery += " WHERE ZF8_FILIAL   = '" + xFilial("ZF8")  + "'"
	cQuery += "   AND ZF8_LIB      = 'S' " 
	cQuery += "   AND ZF8_DTLIB   >= '" + DtoS( MV_Par01 ) + "'"
    cQuery += "   AND ZF8_DTLIB   <= '" + DtoS( MV_Par02 ) + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*'  "
	cQuery += " ORDER BY ZF8_FILIAL,ZF8_NUM"
	cQuery := ChangeQuery(cQuery)
	MEMOWRITE("IPSF08A.sql",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
	DBSELECTAREA("PAS")
	DBGOTOP("PAS")
	DO WHILE !EOF("PAS")

        DBselectArea("SE2")
        DbSetOrder(1)
        If !DbSeek( xFilial("SE2") + "COL" + PAS->ZF8_NUM )
		

			DbSelectArea("ZF8")
			DbGoto( PAS->RECZF8 )
			
			RecLock( "ZF8",.f.)
			ZF8_LIB    := "N"
			ZF8_NOMLIB := Space(20)
			ZF8_DTLIB  := CtoD("")  
	 		ZF8_HORA   := Space(5)
			MsUnlock()
	
			cCSV :=  PAS->ZF8_NUM + " ; " + PAS->ZF8_DTEMIS +  " ; " + CVALTOCHAR( PAS->ZF8_VLRTIT ) + CRLF
			fwrite( nhdl, cCSV ) // grava o itens
             
			nReg += 1
			
        EndIf

		DBSELECTAREA("PAS")
		DBSKIP()
	ENDDO
	PAS->( DbCloseArea())


	fclose(nhdl) // fecha arquivo texto
	
	IF nReg > 0
	
		Alert( "Foi voltado o status dos logs(Total): " +cValtoChar( nReg ) + " , verifique o log!" )
		
    EndIf
return



    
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
	aAdd( aPerg , { "01", "Data Liberacao De  ?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""    , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Data Liberacao Ate ?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""    , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Diretorio Log      ?", "mv_ch3", "C",  40, 0 ,"MV_PAR03","G" ,""    , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	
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

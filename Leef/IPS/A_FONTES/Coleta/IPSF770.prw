

User Function IPSF770()
                         
	Local CRLF    := Chr(13) + Chr(10)
	
	Private cPerg  := PADR("IPSF770N",10)
	
	ValidPerg()
	                                                    
	If !Pergunte(cPerg,.T.)
		Return
	EndIf    
                      
	cArquivo := "C:\Temp\IPSF770_" + (StrZero(Year(ddatabase),4) + '_' + StrZero(Month(ddatabase),2) + '_' + StrZero(Day(ddatabase),2)) + '_' + SUBSTR(TIME(),1,2) + '-' + SUBSTR(TIME(),4,2) + '-' + SUBSTR(TIME(),7,2) + ".csv"
	nhdl := fcreate( cArquivo )
	If nhdl < 0
		Aviso( "Aten็ใo!","Erro na criacao do arquivo. Talvez arquivo esteja aberto por outro aplicativo ou nao tenha a unidade\pasta 'C:\Temp\' .", { "OK" } )
		Return ( Nil )
	EndIf

	cCSV := ""   //cabecalho
	cCSV += "DATA    ; "
	cCSV += "CCO     ; "
	cCSV += "VOLUME  ; "
	cCSV += "CIDADE  ; "
	cCSV += "UF      " + CRLF
	fwrite( nhdl, cCSV ) // grava o cabecalho
	
	    
	//Itens	    
    cQuery := "SELECT ZF0_UF,ZF0_CODMUN,ZF0_CERTIF,ZF6_DATA,ZF0_QTDVEN,ZF6_NOMMUN,ZF6_NF "
	cQuery += " FROM ZF0010 ZF0 , ZF5010 ZF5 , ZF9010 ZF9 , ZF6010 ZF6 "
	cQuery += " WHERE  ZF5_FILIAL = '01' "
	cQuery += "    AND ZF0_COLETA = ZF5_COLETA  "
	cQuery += "    AND ZF0_CODSEL = ZF9_CODSEL  "
	cQuery += "    AND ZF9_CODSEL >= '" + Mv_Par01 + "'"                               
	cQuery += "    AND ZF9_CODSEL <= '" + Mv_Par02 + "'"                               
	cQuery += "    AND ZF0_COLETA = ZF6_COLETA "
	cQuery += "    AND ZF0_CERTIF = ZF6_CERTIF "
	cQuery += "    AND ZF0_UF     = ZF6_UF "
	cQuery += "    AND ZF9.D_E_L_E_T_ <> '*' AND ZF0.D_E_L_E_T_ <> '*' AND ZF5.D_E_L_E_T_ <> '*' AND ZF6.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY  ZF0_CERTIF "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	TcSetField("TRB01", "ZF6_DATA", "D")
	DbSelectArea("TRB01")
	Count To nCount
	ProcRegua(nCount) 	
	DbGotop()
    While !EOF()
    

		cCSV := DtoC( TRB01->ZF6_DATA )  + " ; "                            
		
		cCSV += If( !empty(TRB01->ZF0_CERTIF), TRB01->ZF0_CERTIF , TRB01->ZF6_NF )        + " ; " 
		
		cCSV += Transform( TRB01->ZF0_QTDVEN , "@E 9,999,999,999" ) + " ; " 
		cCSV += TRB01->ZF6_NOMMUN + " ; " 
		cCSV += TRB01->ZF0_UF + " ; "   + CRLF

		fwrite( nhdl, cCSV ) // grava o itens
         
		DbSkip()
	EndDo    
	TRB01->( DbCloseArea()  )  

	fclose(nhdl) // fecha arquivo texto
    
	

	If !ApOleClient( 'MsExcel' )
	 	MsgStop( 'Execel nใo instalado' )
	Else			

		If Type("_oCDExcelApp_") <> "U"
			_oCDExcelApp_:Quit()
			_oCDExcelApp_:Destroy()
		EndIf
			
		_oCDExcelApp_ := MsExcel():New()
		_oCDExcelApp_:WorkBooks:Open( cArquivo )
		_oCDExcelApp_:SetVisible(.T.)

    EndIf


Return()
 



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..            Ordem    Perguntas             Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Nr. Sel Venda....DE: ?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"ZF9", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Nr. Sel Venda...ATE: ?", "mv_ch1", "C",  6 , 0 ,"MV_PAR02","G" ,"ZF9", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
		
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

#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08   บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Controle de Adiantamento para Logistica de Coleta          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08()

	Private aCor  := {{"ZF8->ZF8_LIB == 'S'","BR_VERDE"    },;
	                  {"ZF8->ZF8_LIB == 'N'","BR_VERMELHO" },;
	                  {"ZF8->ZF8_LIB == '1'","BR_AZUL"     },;                                               
	                  {"ZF8->ZF8_LIB == 'Z'","BR_PRETO"    }}                                               
		
	cCadastro := "Controle de Adiantamento de Coleta"
	
	aRotina   := {{"Pesquisar  ","AXPESQUI"     ,0,1 },; //"Pesquisar  "
	              {"Visualizar ","AXVISUAL"     ,0,2 },; //"Visualizar "
	              {"Incluir"    ,"U_IPSF08I()"  ,0,3 },; //"Incluir"
	              {"Alterar"    ,"U_IPSF08A()"  ,0,4 },; //"Alterar"
	              {"Excluir"    ,"U_IPSF08E()"  ,0,5 },; //"Excluir"
	              {"Legenda"    ,"U_IPSF08L()"  ,0,6 },; //"Excluir"
	              {"Lib Niv 1"  ,"U_F08LIB()"  ,0,6 },; //"Liberar" 
	              {"Lib Niv 2"  ,"U_F08LIBN2()"  ,0,6 },; //"Liberar" 
	              {"Bloquear"   ,"U_IPSF08BLQ()",0,7 },; //"Bloquear"       
	              {"Imp Recibo" ,"U_IPSF08IMP()",0,7 },; //"Imp Recibo"
                  {"Saldo "     ,"U_08SLDINF()",0,7 } ,; //"Saldo"    
                  {"Baixa Saldo","U_08SLDBX()",0,7 } } //"Saldo"   
                  
                  
	              
		              
	DbSelectArea("ZF8") 
	DbSetOrder(2) //FILIAL + lIBERADO + nUMERO
	
	mBrowse(06,01,22,75,"ZF8",,,,,, aCor )
	  
Return                         

 /*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ IPSF08I ณ Autor ณ Fernando Mazzarolo     ณ Data ณ 24/07/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Rotina de Impressao do Recibo                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IpsF08Imp()

	U_IPSF310( Zf8->Zf8_NUM , Zf8->Zf8_NUM ,1 )
	                                        
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ IPSF08I ณ Autor ณ Fernando Mazzarolo     ณ Data ณ 24/07/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Rotina de Inclusao                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IpsF08I()

	Local nOpcA:= 0

	nOpcA:= AxInclui("ZF8",Recno() ,3 )
	
	If nOpcA == 1 // Confirmou a Inclusao
	    If ZF8->ZF8_LIB == "S" //Verifica SE ja LIBEROU O ADIANTAMENTO 
		              
			U_IPSF08PA( 3 ) //Funcao que atualiza o Adiantamento
		
	   	EndIf 
	   	
		// Atualiza o saldo deste adiantamento
		If ZF8->ZF8_VLRTIT > 0

			RecLock("ZF8",.f.)
			ZF8->ZF8_SALDO := ZF8->ZF8_VLRTIT
			MsUnLock()
		EndIf
		
	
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
Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08A  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Alteracao                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08A()
                      

    Local nAlt
    Local nSldAtu := 0
    Local nRecZF8 := Recno()
        
    If ZF8->ZF8_LIB == "N" .OR. ZF8->ZF8_LIB == "1"
      
		nSldAtu := U_IPSF08SLD(ZF8->ZF8_CodFor , ZF8->ZF8_Loja )

		DbSelectArea("ZF8")
		DbGoto( nRecZF8 )
		
		If nSldAtu <> ZF8->ZF8_SLDADI	  
		
			RecLock("ZF8",.f.)
			ZF8->ZF8_SLDADI := nSldAtu 
			ZF8->ZF8_POSADI := nSldAtu + ZF8->ZF8_VlrTit
			MsUnLock()
        EndIf

	    nAlt := AXALTERA("ZF8", Recno() , 4 ) 

	    If nAlt == 1
			
			If ZF8->ZF8_LIB == "S" //Verifica SE ja LIBEROU O ADIANTAMENTO 
		              
				U_IPSF08PA(4) //Funcao que atualiza o Adiantamento
		
	   		EndIf 

			// Atualiza o saldo deste adiantamento
			If ZF8->ZF8_VLRTIT > 0
	
				RecLock("ZF8",.f.)
				ZF8->ZF8_SALDO := ZF8->ZF8_VLRTIT
				MsUnLock()
			EndIf
			
			
			********************************************************************************************
			** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
			*** Chamada da funcao q grava o Extrato On Line, Faz a Exclusao e Inclui novamente Entrada Saldo p/Motorista.
			********************************************************************************************
			//Primeiro Deleta o Registro gravado de Adiantamento, passando no zk3
			U_F680Lanc( "A", ZF8->ZF8_CodFor, ZF8->ZF8_Loja , ZF8->ZF8_DtEmis , ZF8->ZF8_VlrTit , "ADIAND. DE COL.: " + ZF8->ZF8_Num , ZF8->ZF8_NUMZK3 )                                           			
			
			cNumZK3 := U_F680Lanc( "A", ZF8->ZF8_CodFor, ZF8->ZF8_Loja , ZF8->ZF8_DtEmis , ZF8->ZF8_VlrTit , "ADIAND. DE COL.: " + ZF8->ZF8_Num  )                                           
			
			RecLock("ZF8",.f.)
			ZF8->ZF8_NUMZK3 := cNumZK3
			MsUnLock()
			********************************************************************************************			
			
			
	    EndIf
	
	Else
		//Ja foi Liberado entao nao pode ser Alterado 
		MsgAlert( "Este Adiantamento ja Liberado!" )
    EndIf
    
 
Return	




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08A  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Alteracao                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F08LIB()
                      
    lOCAL nI
    Local aButtons   := { { "PENDENTE", {|| aList2 := SDAll( aList2), oList2:Refresh() }, "Marca Todos" } }
                                                
	cUser := AllTrim( RetCodUsr()     )         
	       
    lWhen := ( cUser $ GetMv("IP_LIBNIV1") )

	If !lWhen
		MsgAlert( "Usuario nao autorizado a fazer a liberacao Nivel 1! Verifique com o Administrador"	)
		Return	
	EndIf
    
    
    aList2 := {}
	
	cQuery := " SELECT *  "
	cQuery += " FROM " + RetSqlName("ZF8") "
	cQuery += " WHERE ZF8_FILIAL   = '" + xFilial("ZF8")  + "'"
	cQuery += "   AND ZF8_LIB      = 'N' "   
	cQuery += "   AND ZF8_DTLIB    = ''  "   	
	cQuery += "       AND D_E_L_E_T_ <> '*'  "
	cQuery += " ORDER BY ZF8_FILIAL,ZF8_NUM"
	cQuery := ChangeQuery(cQuery)
	MEMOWRITE("IPSF08A.sql",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
	DBSELECTAREA("PAS")
	DBGOTOP("PAS")
	DO WHILE !EOF("PAS")

		aAdd( aList2, { 	.f.	                 ,;		  	//01
						ZF8_NUM	                 ,;  		//02
						ZF8_CODFOR+ "-"+ZF8_LOJA ,;			//03
						ZF8_NOME   	             ,;       //04
						STOD(ZF8_DTEMIS)	     ,;       //05
						STOD(ZF8_VENCTO)         ,;   //06
						ZF8_VLRTIT               ,;   //07
						ZF8_BANCO        		 ,;			//08			
						ZF8_AGENCI    			,;			//09			
						ZF8_CONTA   			,;       //10
						ZF8_HIST  				,;			//11
						ZF8_BANCOD  			,;       //12
						ZF8_AGENCD + " - " + ZF8_DVAGED ,;//13 
						ZF8_NUMCOD+ " - " + ZF8_DVCOND ,;//14 
						PAS->R_E_C_N_O_  } )      //15
		DBSKIP()
	ENDDO
	PAS->( DbCloseArea())

	nOpc := 0	

	If Len( aList2 ) > 0                                                
	    
		//Monta a Interface com o usuario
		Private oOk      := Loadbitmap(GetResources(), 'LBOK')
      	Private oNo      := Loadbitmap(GetResources(), 'LBNO')
                                        
		Define MSDialog oDlg Title 'Selecione os Adiantamentos a Liberar - Nivel 1' From 0,0 To 32,120 Of oMainWnd //16,80
		
		@ 35,00  ListBox oList2 ;
		Fields Header  '  ', 'N๚mero', 'Fornecedor', 'Nome', 'Emissใo', 'Vencimento', 'Valor Tํtulo', 'Banco Pgto', 'Agencia Pgto', 'Conta Pagto', 'Historico', 'Banco Depos' , 'Agencia Depos', 'Conta Depos' ;
		Size 476,200 Pixel Of oDlg ;
		On dblClick( aList2:=SDTroca2( oList2:nAt, aList2), oList2:Refresh() )
		
		oList2:SetArray( aList2 )
		oList2:bLine := { || { If( aList2[ oList2:nAt, 01 ], oOk, oNo ), ;
		                           aList2[ oList2:nAt, 02 ],;
		                           aList2[ oList2:nAt, 03 ],;
		                           aList2[ oList2:nAt, 04 ],;
		                           aList2[ oList2:nAt, 05 ],;
		                           aList2[ oList2:nAt, 06 ],;
		                           Transform( aList2[ oList2:nAt, 07 ], "@E 999,999,999.99") ,;
		                           aList2[ oList2:nAt, 08 ],;
		                           aList2[ oList2:nAt, 09 ],;
		                           aList2[ oList2:nAt, 10 ],;
		                           aList2[ oList2:nAt, 11 ],;
		                           aList2[ oList2:nAt, 12 ],;
		                           aList2[ oList2:nAt, 13 ],;
		                           aList2[ oList2:nAt, 14 ]  }}
		                           
		Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, aButtons ) Centered
		
		If nOpc == 1  
	           
		   	For nI := 1 to len( alist2)
		   	   
		   		If aList2[nI,1]
                    
 					DbSelectArea("ZF8")
					DbGoto( aList2[ nI, 15 ] )
					
	 				U_IPSF08PA(4) //Funcao que atualiza o Adiantamento
	 				
                EndIf
    		Next 
  		EndIf  
  	EndIf	
Return	
 
Static Function SDTroca2 ( nIt, aVetor )

	******************************************
	//Este vai selecionando conforme os clics!
	aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         
	             
Return( aVetor )         


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ SDAll    บ Autor ณ Joao Mattos        บ Data ณ  08/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para Marcar ou Desmarcar todos itens do objeto list บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SDAll( aVetor )

Local nX := 0

For nX := 1 to Len(aVetor)
	aVetor[ nX, 1 ] := !aVetor[ nX, 1 ]
Next nX

Return( aVetor )         


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08E  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Exclusao                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08E()

    If ZF8->ZF8_LIB == "N" 

	   //AxDeleta("ZF8", Recno() , 5 )
		
		
		nAlt := 	AxDeleta("ZF8", Recno() , 5 )

	    If nAlt == 2

			********************************************************************************************
			** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
			*** Chamada da funcao q grava o Extrato On Line, Faz a Exclusao e Inclui novamente Entrada Saldo p/Motorista.
			********************************************************************************************
			
			U_F680Lanc( "A", ZF8->ZF8_CodFor, ZF8->ZF8_Loja , ZF8->ZF8_DtEmis , ZF8->ZF8_VlrTit , "ADIAND. DE COL.: " + ZF8->ZF8_Num , ZF8->ZF8_NUMZK3 )                                           			
				
			********************************************************************************************			
		EndIf
	
	Else
		//Ja foi Liberado entao nao pode ser Alterado 
		MsgAlert( "Este Adiantamento ja Liberado!" )
    EndIf
        
Return	


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08BLQบ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Bloquear                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08BLQ()
        
	Local lOk      := .f.
	Local cMotBloq := Space(100)

    If ZF8->ZF8_LIB == "S" .or. ZF8->ZF8_LIB == "1"
                                                  

		DEFINE MSDIALOG oDlg1 FROM 000,000 TO 200,500 TITLE "Bloquear o Adiantamento" PIXEL OF oMainWnd 
  		@ 010,010 Say "Esta rotina bloquea o Adiantamento de Coleta, mas nao bloqueia o Adiantamento no Financeiro" OF oDlg1 PIXEL
		@ 030,010 Say "Motivo do Bloqueio"	OF oDlg1 PIXEL
   		@ 040,010 MsGet cMotBloq  Size 200,10 Picture "@!"  Valid !Empty(cMotBloq) Of oDlg1 Pixel
   		DEFINE SBUTTON FROM 070,100 TYPE 01	ENABLE OF oDlg1 ACTION (lOk := .t. ,oDlg1:End() ) 
		DEFINE SBUTTON FROM 070,150 TYPE 02	ENABLE OF oDlg1 ACTION (lOk := .f. ,oDlg1:End() )
   		ACTIVATE DIALOG oDlg1 CENTERED

        If lOk
			RecLock("ZF8",.f.)
			ZF8->ZF8_LIB    := "Z" 
			ZF8->ZF8_MOTBLQ := cMotBloq 			
			MsUnLock()   		
		EndIf
	Else
		//Nao foi Liberado entao nao pode ser Bloqueado 
		MsgAlert( "Este Adiantamento s๓ pode ser Bloqueado apos a sua Liberacao!" )
    EndIf
        
Return	




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08PA บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz o Adiantamento, Integracao com o Financairo            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08PA()

	//Atualiza          
	DbSelectArea("ZF8")
	RecLock("ZF8",.f.)  
	ZF8_LIB    := "1" 
	ZF8_HORA   := Time()
	ZF8_NOMLIB := cUSerName  
	ZF8_DTLIB  := dDataBase
	MsUnlock()

Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08PA บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz o Adiantamento, Integracao com o Financairo            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F08LIBN2()


	Local lVolta   := .f.
	Local nI
    Local cForPA   := ""
    Local cLjPA    := ""
    Local cNomeFor := ""
    Local aButtons   := { { "PENDENTE", {|| aList2 := SDAll( aList2), oList2:Refresh() }, "Marca Todos" } }


     
	cUser := AllTrim( RetCodUsr()     )         
	
	lWhen := ( cUser $ GetMv("IP_USRLIB") )

	If !lWhen
		MsgAlert( "Usuario nao autorizado a fazer a liberacao Nivel 2! Verifique com o Administrador"	)
		Return	
	EndIf
    
    aList2 := {}
	
	cQuery := " SELECT *  "
	cQuery += " FROM " + RetSqlName("ZF8") "
	cQuery += " WHERE ZF8_FILIAL   = '" + xFilial("ZF8")  + "'"
	cQuery += "   AND ZF8_LIB      = '1' "   
	cQuery += "   AND ZF8_DTLIB   <> ''  "   	
	cQuery += "       AND D_E_L_E_T_ <> '*'  "
	cQuery += " ORDER BY ZF8_FILIAL,ZF8_NUM"
	cQuery := ChangeQuery(cQuery)
	MEMOWRITE("IPSF08A.sql",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
	DBSELECTAREA("PAS")
	DBGOTOP("PAS")
	DO WHILE !EOF("PAS")

		aAdd( aList2, { 	.f.	                 ,;		  	//01
						ZF8_NUM	                 ,;  		//02
						ZF8_CODFOR+ "-"+ZF8_LOJA ,;			//03
						ZF8_NOME   	             ,;       //04
						STOD(ZF8_DTEMIS)	     ,;       //05
						STOD(ZF8_VENCTO)         ,;   //06
						ZF8_VLRTIT               ,;   //07
						ZF8_BANCO        		 ,;			//08			
						ZF8_AGENCI    			,;			//09			
						ZF8_CONTA   			,;       //10
						ZF8_HIST  				,;			//11
						ZF8_BANCOD  			,;       //12
						ZF8_AGENCD + " - " + ZF8_DVAGED ,;//13 
						ZF8_NUMCOD+ " - " + ZF8_DVCOND ,;//14 
						PAS->R_E_C_N_O_  } )      //15
		DBSKIP()
	ENDDO
	PAS->( DbCloseArea())

	nOpc := 0	

	If Len( aList2 ) > 0                                                
	    
		//Monta a Interface com o usuario
		Private oOk      := Loadbitmap(GetResources(), 'LBOK')
      	Private oNo      := Loadbitmap(GetResources(), 'LBNO')
                                        
		Define MSDialog oDlg Title 'Selecione os Adiantamentos a Liberar - Nivel 2' From 0,0 To 32,120 Of oMainWnd //16,80
		
		@ 35,00  ListBox oList2 ;
		Fields Header  '  ', 'N๚mero', 'Fornecedor', 'Nome', 'Emissใo', 'Vencimento', 'Valor Tํtulo', 'Banco Pgto', 'Agencia Pgto', 'Conta Pagto', 'Historico', 'Banco Depos' , 'Agencia Depos', 'Conta Depos' ;
		Size 476,200 Pixel Of oDlg ;
		On dblClick( aList2:=SDTroca2( oList2:nAt, aList2), oList2:Refresh() )
		
		oList2:SetArray( aList2 )
		oList2:bLine := { || { If( aList2[ oList2:nAt, 01 ], oOk, oNo ), ;
		                           aList2[ oList2:nAt, 02 ],;
		                           aList2[ oList2:nAt, 03 ],;
		                           aList2[ oList2:nAt, 04 ],;
		                           aList2[ oList2:nAt, 05 ],;
		                           aList2[ oList2:nAt, 06 ],;
		                           Transform( aList2[ oList2:nAt, 07 ], "@E 999,999,999.99") ,;
		                           aList2[ oList2:nAt, 08 ],;
		                           aList2[ oList2:nAt, 09 ],;
		                           aList2[ oList2:nAt, 10 ],;
		                           aList2[ oList2:nAt, 11 ],;
		                           aList2[ oList2:nAt, 12 ],;
		                           aList2[ oList2:nAt, 13 ],;
		                           aList2[ oList2:nAt, 14 ]  }}
		                           
		Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, aButtons ) Centered
		
		If nOpc == 1  
	           
		   	For nI := 1 to len( alist2)
		   	   
		   		If aList2[nI,1]
                    
 					DbSelectArea("ZF8")
					DbGoto( aList2[ nI, 15 ] )
					
	 				////U_IPSF08PA(4) //Funcao que atualiza o Adiantamento


					    
				    DbSelectarea("SA2")
					DbSetOrder(1)
				    DbSeek( xFilial("SA2") + ZF8->ZF8_CodFor+ ZF8->ZF8_Loja )
				    
				    //Verifica o Tipo do Fornecedor/Motorista
				    If SA2->A2_IdFor == "2" //2=Terceiro 
				    
					    If !Empty( SA2->A2_Transp )// Encontrou a Transportadora do Fornecedor
					     	
						    DbSelectarea("SA4")
							DbSetOrder(1)
						    DbSeek( xFilial("SA4") + SA2->A2_Transp )
							If !Empty( SA4->A4_FORNECE ) .And. !Empty( SA4->A4_LOJA )
								cForPA := SA4->A4_FORNECE
								cLjPa  := SA4->A4_LOJA
								cNomeFor := Posicione("SA2",1, xFilial("SA2") + cForPA + cLjPA  , "A2_NREDUZ" )
							Else
								MsgStop( "Fornecedor da Transportadora: " + SA2->A2_Transp + " , nao esta definido nos campos A4_FORNECE e A4_LOJA! Verifique o cadastro da Transportadora!")
								lVolta := .t.    
							EndIf
					    Else
							MsgStop( "Motorista/Fornecedor: " +  ZF8->ZF8_CodFor+ " " + ZF8->ZF8_Loja + " , nao esta com a Transportadora definida no campo A2_TRANSP! Verifique o cadastro do Fornecedor!")
							lVolta := .t.    
					    EndIf
				    
				    Else
				
						cForPA   := ZF8->ZF8_CodFor
						cLjPa    := ZF8->ZF8_Loja
						cNomeFor := ZF8->ZF8_Nome
				
				    EndIf
				    
				    If !lVolta // Se nao tem problema avanca, verificando se tem saldo para liberar
					    
					    lLimite := U_IPSF08LIB()
				    
						If lLimite // Esta liberacao esta dentro do Limite, estabelecido no Cadastro de Aprovador
						   
						    dDataAux := dDataBase
						    
						    dDataBase := ZF8->ZF8_Vencto
						   
						    //LANCA O ADIANTAMENTO DA COLETA VIA EXECAUTO ROTINA DE INCLUSAO DE "PA"
						    aGrvSe2 :={{ "E2_FILIAL"    , xFilial("SE2")          , Nil },; 
						               { "E2_FILORIG"   , '01'                    , Nil },;
									   { "E2_PREFIXO"   , GetMv("IP_PREFADI")     , Nil },;
								       { "E2_NUM"		, ZF8->ZF8_Num      	  , Nil },;
							           { "E2_PARCELA"	, ""                      , Nil },; 			
							           { "E2_TIPO"		, "PA "  		    	  , Nil },;
							           { "E2_NATUREZ"	, ZF8->ZF8_Nature		  , Nil },;
						               { "E2_FORNECE"	, cForPA                  , Nil },;
							           { "E2_LOJA"   	, cLjPA     			  , Nil },;
									   { "E2_NOMFOR"	, cNomeFor          	  , Nil },;
									   { "E2_EMISSAO"	, ZF8->ZF8_DtEmis   	  , Nil },;
								       { "E2_VENCTO"	, ZF8->ZF8_Vencto		  , Nil },;
									   { "E2_VALOR"  	, ZF8->ZF8_VlrTit   	  , Nil },;
									   { "E2_HIST"   	, "ADIANDAMENTO DE COLETA", Nil },;
									   { "E2_MOTORIS"	, ZF8->ZF8_CodFor		  , Nil },;
							           { "E2_MOTLOJA"  	, ZF8->ZF8_Loja			  , Nil },; 
							           { "E2_DESCMOT"	, ZF8->ZF8_Nome     	  , Nil },;
							           { "E2_NOMLIB"	, cUSerName     		  , Nil },;
							           { "E2_DTLIB"  	, dDataBase  			  , Nil },; 
							           { "E2_HORA"  	, Time()     			  , Nil },; 
							           { "E2_BANCO"		, ZF8->ZF8_BANCOD     	  , Nil },;
							           { "E2_AGENCIA"	, ZF8->ZF8_AGENCD  		  , Nil },;
							           { "E2_DVAGEN"  	, ZF8->ZF8_DVAGED 		  , Nil },; 
							           { "E2_NUMCON"	, ZF8->ZF8_NUMCOD  		  , Nil },;
							           { "E2_DVCON" 	, ZF8->ZF8_DVCOND 		  , Nil },; 
							           { "AUTBANCO"     , ZF8->ZF8_BANCO          , Nil },;
									   { "AUTAGENCIA"   , ZF8->ZF8_AGENCI         , Nil },;
									   { "AUTCONTA"     , ZF8->ZF8_CONTA          , Nil },;
									   { "AUTCHEQUE"    , ""                      , Nil } }
									                           
						   	lMsErroAuto := .f.
										
							Fina050(aGrvSe2,,3)
							
							If lMsErroAuto
								
								MostraErro()      
								lVolta      := .t.		 
							   	lMsErroAuto := .f.	
							
							Else
								//Atualiza          
								DbSelectArea("ZF8")
								RecLock("ZF8",.f.)  
								ZF8_LIB    := "S" 
								ZF8_HRN2   := Time()
								ZF8_USRN2  := cUSerName  
								ZF8_DTN2   := dDataBase
								MsUnlock()
								
							    
							EndIf
							
							dDataBase := dDataAux
						   
						Else
							lVolta := .t.
						EndIf
					
					EndIf
					
                EndIf
                
    		Next 
  		EndIf  
  	EndIf	
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08LIBบ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica o Limite do Aprovador                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08LIB()                     
  
	Local lRet     := .t.             
	Local cTipo    := ""
	Local nLimUser := 0   
	Local nValLib  := 0   
	Local dDtCons  := dDataBase
	                 
	DBSelectArea("SAK") //CADASTRO DE APROVADORS
	DbSetOrder(2)//Por Codigo de Usuario 
	If DbSeek( xFilial("SAK") + __cUserID )
		nLimUser := SAK->AK_Limite
		cTipo    := SAK->AK_Tipo		
	Else
		MsgStop( "Este usuario nao esta cadastrado como Aprovador!")
		lRet := .f.  
	EndIf

	dDtCons := If( cTipo == "D" , dDataBase , If( cTipo == "S" , dDataBase - 7 , dDataBase - 30 ) )

    ///Verifica o Valor das Liberacoes ate momento
	cQuery := " SELECT  ZF8_NOMLIB, SUM(ZF8_VLRTIT ) VLRTOT"
	cQuery += "    FROM " + RetSqlName("ZF8")
	cQuery += "    WHERE ZF8_FILIAL  = '" + xFilial("ZF8") + "'"
	cQuery += "      AND ZF8_DTLIB  >= '" + DtoS(dDtCons)  + "'"
	cQuery += "      AND ZF8_NOMLIB  = '" + cUSerName      + "'"   
	cQuery += "      AND ZF8_LIB     = 'S' "
	cQuery += "      AND D_E_L_E_T_ <> '*' "
	cQuery += " GROUP BY ZF8_NOMLIB "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQuery),"TW1", .F., .T.)
	If !Eof()         
		nValLib := TW1->VLRTOT
	EndIf	
    TW1->( DbCloseArea() )
    
	If ( nValLib + ZF8->ZF8_VlrTit ) > nLimUser
    	lRet := .f.
    	MsgStop( "Este aprovador nao possui saldo para a liberacao de adiantamento de Coleta!")
    EndIf		

Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08L  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda do Browse                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08L()

	BrwLegenda("Legendas","Legenda do Browse",{	{ 'BR_VERDE'   , "Adiantamento Liberado"     },; 
											    { 'BR_VERMELHO', "Adiantamento NAO Liberado" },; 
												{ 'BR_AZUL'    , "Liberado Nivel 1"          },; 											    
											    { 'BR_Preto'   , "Adiantamento BLOQUEADO"    } }) 
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF08SLDบ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o Saldo dos Titulos de Adiantamentos do Motorista  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF08SLD(__Fornec , __LjFor )                     
  
	Local nSaldo   := 0
	            
	// Agora o saldo e pelos adiantamentos concedidos na coleta
	cQuery := " SELECT SUM(ZF8_SALDO) AS SALDOADI "
	cQuery += " FROM " + RetSqlName("ZF8") + " ZF8 "
	cQuery += " WHERE ZF8.ZF8_FILIAL = '" + xFilial("ZF8") + "' "  
	cQuery += "   AND ZF8.ZF8_CODFOR = '" + __Fornec + "' "
	cQuery += "   AND ZF8.ZF8_LOJA   = '" + __LjFor  + "' "
	cQuery += "   AND ZF8.ZF8_SALDO > 0 "
	cQuery += "   AND ZF8.D_E_L_E_T_ = ' '
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW3",.F.,.T.)                       
	If !Eof()         
		nSaldo := TW3->SALDOADI	   
	EndIf	
	TW3->( DbCloseArea() )	


	DbSelectArea("ZF8")
    DbSelectArea("SX7")

Return( nSaldo )


//Faz o Ajuste do Saldo de Adiantamento
User Function 08SLDINF()
         
     
	cUser := AllTrim( RetCodUsr()     )         
	
	lWhen := ( cUser $ GetMv("IP_COLUSR") )
	//If cUser $ GetMv("IP_COLUSR") 

	 	nSaldo    := ZF8->ZF8_SALDO
	 	nVlrBaixa := 0
	 	
	 	nOpcA := 0
 	    Private aButtons   := {} 		
		Define MsDialog oDlg Title "Ajusta o Saldo" From 05,00 To 34,80 Of oMainWnd
		
		@ 040,005 Say 'Saldo' Of oDlg Pixel 
		@ 040,040 MsGet nSaldo   Size 50,10 Picture "@E 999,999,999.99" When lWhen Of oDlg Pixel	
		
		Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered			

		If nOpca == 1 .And. nSaldo <> ZF8->ZF8_SALDO			    

			//Atualiza o saldo do adiantamento
			RecLock("ZF8",.f.)
			ZF8->ZF8_SALDO := nSaldo 
		    MsUnlock()
	    
	    EndIf
	//Else
	//	Alert( "Usuario sem permissao!")
	//EndIf
	
Return
                                 
//Faz a Baixa Manual do Saldo de Adiantamento
User Function 08SLDBX()
         
     
	cUser := AllTrim( RetCodUsr()     )
	If cUser $ GetMv("IP_COLUSR") 

	 	nSaldo    := ZF8->ZF8_SALDO
	 	nVlrBaixa := 0
	 	
	 	nOpcA := 0
 	    Private aButtons   := {} 		
		Define MsDialog oDlg Title "Valor a Baixar Manual do Saldo" From 05,00 To 34,80 Of oMainWnd
		
		@ 030,005 Say 'Saldo' Of oDlg Pixel 
		@ 030,040 MsGet nSaldo   Size 50,10 Picture "@E 999,999,999.99" When .f. Of oDlg Pixel	//Valid ( nSaldo > 0  .And. nSaldo <= ZF8->ZF8_SALDO )              
		
		@ 050,005 Say 'Vlr a Baixar ' Of oDlg Pixel 
		@ 050,040 MsGet nVlrBaixa   Size 50,10 Picture "@E 999,999,999.99" When .t. Of oDlg Pixel	Valid ( nVlrBaixa > 0  .And. nVlrBaixa <= ZF8->ZF8_SALDO )              
		
		Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered			

		If nOpca == 1 .And. nVlrBaixa > 0  //nSaldo <> ZF8->ZF8_SALDO			    

			//Atualiza o saldo do adiantamento
			RecLock("ZF8",.f.)
			ZF8->ZF8_SALDO -= nVlrBaixa		
		    MsUnlock()
		
	
			//Gera Movimento do Adiantamento
			DbSelectArea("ZFM")
			DbSetOrder(1)
			RecLock("ZFM",.t.)
			ZFM->ZFM_FILIAL := xFilial("ZFM")
			ZFM->ZFM_NUM    := ZF8->ZF8_Num 
			ZFM->ZFM_COLETA := "BXMAN"
			ZFM->ZFM_CODFOR := ZF8->ZF8_CodFor
			ZFM->ZFM_LOJA   := ZF8->ZF8_Loja
			ZFM->ZFM_DATA   := dDataBase
			ZFM->ZFM_VALOR  := nVlrBaixa
			MsUnLock()
	    
	    EndIf
	Else
		Alert( "Usuario sem permissao!")
	EndIf
	
Return
                                 


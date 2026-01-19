#Include "Protheus.Ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ IPSF680  ณ Autor ณ Fernando Mazzarolo    ณ Data ณ22/09/2015ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Extrato On Line Motorista								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ SEM PARAMETROS                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ PETROQUIMICA DO SUL                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

User Function IPSF680()

	Local aCores		:= {	 { "ZK3_TIPO = 'A'" ,"ENABLE"     },;	  
								 { "ZK3_TIPO = 'N'" ,"DISABLE"    },;
								 { "ZK3_TIPO = 'F'"	,"BR_AMARELO" } }    
	
	Private cCadastro	:= "Extrato On Line Motorista"                          
	
	Private aRotina		:= { { "Pesquisar"      ,"AxPesqui"   ,0,1},;
							 { "Visualizar"     ,"U_PSF680Mnt",0,2},;
							 { "Adiantamento"   ,"U_PSF680Mnt",0,3},;
							 { "Nota fiscal"    ,"U_PSF680Mnt",0,3},;
							 { "Frete"          ,"U_PSF680Mnt",0,3},;
							 { "Excluir"        ,"U_PSF680Mnt",0,6},;
							 { "Consultar"      ,"U_F680Cons" ,0,7},;
							 { "AutoTrack"      ,"U_F680Track" ,0,7},;
							 { "Legenda"        ,"U_LegPSF680",0,9} }
	
	
	ZK3->( DbSetOrder( 1 ) )
	
	mBrowse( 6,1,22,75,"ZK3",,,,,, aCores)
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPSF680mnt บAutor  ณFernando Mazza   บ Data ณ  17/3/16        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Inclusao de movimentos                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function PSF680Mnt( cAlias, nReg, nOpcx )

	//-- Genericas
	Local nCntFor		:= 0
	//-- Enchoice
	Local aVisual		:= {} 
	Local aAltera		:= {}
	Local aButtons		:= {}
	Local nOpca			:= 0
	Local oEnch
	//-- Dialog
	Local oDlgEsp
	//-- GetDados
	Local aNoFields	    := {}
	Local nUsado        := 0
	//-- Controle de dimensoes de objetos
	Local aObjects		:= {}
	Local aInfo			:= {}
	//-- Enchoice 
	Private aTela[0][0]
	Private aGets[0]
	//-- GetDados
	Private aHeader := {}
	Private aCols	 := {}
	Private aPosObj := {}
	Private oGetD
	                                      
	
	///Variavel Guarda opcao Original
	nOpcOrig := nOpcx
	
	//Validacao do Usuario                                                         
	If nOpcOrig >= 3 .And.  nOpcOrig <= 6                                                      
		
	 //	If !( cUsuario $ GetMV('IP_EXTRATO') )   /// ????? variavel cUsuario
	 //		MsgAlert("Usuario sem permissao para Incluir/Excluir movimentos! Verifique com o Administrador!") 	
	 //		Return
	 //	EndIf	
	EndIf	
	
	
	//Se for 4 ou 5 ( passo para 3 para considerar como uma Inclusao  )
	If nOpcx >= 4  .And. nOpcx <= 5 
		nOpcx := 3
	EndIf
	
	//-- Configura variaveis da Enchoice
	RegToMemory( cAlias, nOpcx==3 ) // pega todos os dados que estแ nesse registro.
	                                 
	///ATUALIZA CAMPO TIPO DE ACORDO COM O BOTAO SELECIONADO
	If nOpcOrig == 3
		M->ZK3_TIPO := "A"
	ElseIf nOpcOrig == 4
		M->ZK3_TIPO := "N"
	ElseIf nOpcOrig == 5
		M->ZK3_TIPO := "F"
	EndIF	
	
	//Incluindo Botoes na Enchoice
	//aADD(aButtons, {"PENDENTE", { || U_F600Certif( oGetD , oDlgEsp ) } , "Certificados" })
	
	
	//-- Campos que nao irao aparecer na GetDados
	aAdd( aNoFields, 'ZK3_FILIAL')
	//aAdd( aNoFields, 'ZK2_NUM'   )
	//aAdd( aNoFields, 'ZF6_STATUS')
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("ZK3")
	Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZK3" )
		If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
			aAdd( aVisual , { TRIM(SX3->X3_CAMPO) } )
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	EndDo       
	
	
	//-- Dimensoes padroes
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 045, .T., .T. } ) // -- Coordenadas do Caecalho (enchoice)
	AAdd( aObjects, { 100, 055, .T., .T. } ) // -- Coordenadas do GetDados
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	nOpcMenu := nOpcx
	//cFieldOk := IIF( nOpcx==3 .or. nOpcx == 4,"U_F680CpoOK()","")
	
	Define MsDialog oDlgEsp Title cCadastro From aSize[7],00 To aSize[6],aSize[5] Pixel // -- Monta a Janela maior onde montara o Enchoice e o GetDados
	
		//-- Monta a enchoice.
		oEnch     := MsMGet():New("ZK3"  ,nReg      ,nOpcMenu    , , , , ,aPosObj[1]    ,,3,,,,,,.T.)
	    //-- Parametros MsMGet(): 1-Alias, 2-Recno(),3-Opcao Menu,4,5,6,7
	
	Activate MsDialog oDlgEsp On Init EnchoiceBar(oDlgEsp                     ,{||nOpca:=1, oDlgEsp:End()}        , {|| oDlgEsp:End()},,aButtons )
	                               // EnchoiceBar(1-Objeto da Janela Principal,2-Sera executado se pressionado Ok   ,3-Botao Cancela  ,,5-Para acrescentar botoes na barra
	
	If nOpcx != 2
	
		If nOpcA == 1
			
			If __lSX8  // RETORNA .T. SE ALGUM CAMPO TEM NUMERACAO AUTOMATICA
				ConfirmSX8() // CONFIRMA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
			EndIf
	
			//ROTINA DE GRAVACAO
			F680Grv( nOpcOrig )
		
		Else
			If __lSX8
				RollbackSX8() // CANCELA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
			EndIf
		Endif
	EndIf
	
Return(nOpca)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ F680Grv ณ Autor ณ Fernando Mazza   บ Data ณ  17/3/16         บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Gravar dados                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function F680Grv( nOpcx )

	If	nOpcx == 6	//-- Excluir
	
		Begin Transaction  
	
	        DbSelectArea('ZK3')
		    RecLock('ZK3',.F.)
		    DbDelete()
	        MsUnLock()   
	        
		End Transaction 
		 
	EndIf
	
	If	nOpcx >= 3 .And. nOpcx <= 5 //-- Incluir ou Alterar
		          
		//If	nOpcx == 3
			//----------------------------------------------------------------------------------------
			// Verifica se a coleta ja esta gravado no banco de dados
			//----------------------------------------------------------------------------------------
			cQuery := " SELECT ZK3_NUM "
			cQuery += " FROM " + RetSQLName("ZK3")
			cQuery += " WHERE ZK3_FILIAL = '" + xFILIAL("ZK3") + "' AND " 
			cQuery += "		  ZK3_NUM    = '" + M->ZK3_NUM     + "' AND "
			cQuery += " 	  D_E_L_E_T_ <> '*' " 
			cQuery := ChangeQuery( cQuery)
			DbUseArea( .T., "TOPCONN", TCGENQRY( ,,cQuery), "TRB01", .F., .T.)
			IF !Eof("TRB01")
				M->ZK3_NUM := GetSxeNum( "ZK3", "ZK3_NUM")
				IW_MSGBOX( "Nฐ da CDC foi alterada para " + M->ZK3_NUM + ".", "Aten็ใo", "Info")
			EndIf
			TRB01->( DbCloseArea())	
	        DbSelectArea("ZK3")
		
		//EndIf
	
	
		Begin Transaction  
		    
			//Grava o cabecalho
			DbSelectArea("ZK3")
			//Reclock("ZK3",nOpcx==3)
			Reclock("ZK3",.t.)
			For nCntFor := 1 to fCount() 
				Fieldput(nCntFor,M->&(Fieldname(nCntFor)))  
			Next
			ZK3->ZK3_FILIAL	:= xFilial("ZK3")
		    MsUnlock()
			
			
		 End Transaction 
		 
	EndIf
	
Return(Nil)

/*------------------------------------------------------------------------------------------
Legenda
-----------------------------------------------------------------------------------------*/
User Function LegPSF680(cP_ALIAS,nP_REG,nP_OPC)

	BrwLegenda(cCadastro, 'Situa็ใo', {{"ENABLE"    ,'Adiantamentos' },;
    	                               {"DISABLE"   ,'Nota Fiscal'   },;
    	                               {"BR_AMARELO",'Frete/Despesa' } } )

Return(Nil)
         


                                                                             
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ F680Cons ณ Autor ณ Fernando Mazza   บ Data ณ  17/3/16      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Rotina de Consulta Extrato   							  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
         
User Function F680Cons( _cFornec , _cLoja )
	                    

	Private nSaldoIni := 0
	Private nSaldoFim := 0
	Private cPerg	  := PADR("IPSF680N",10)
    Private aLista    := {}
    Private aButtons  := {} 
    
	ValidPerg()
	
  	If _cFornec == 'ZK3'
	
		If !Pergunte(cPerg,.T.)
			Return
		EndIf
	
	Else
	
		Pergunte(cPerg,.f.)
		
		If _cFornec <> 'TRACK'
		
			Mv_Par01 := _cFornec
			Mv_Par02 := _cLoja
			Mv_Par03 := CtoD('01/01/2010')
			Mv_Par04 := ddataBase
			Mv_Par05 := 1
		
		EndIf
				    
    EndIf            
    
    Private oEnchoice

	nSaldoIni := SaldoIni( MV_Par01, Mv_PAr02 , Mv_PAr03 )
	
    //Lanca o Movimento do Saldo Anterior
	//                   1            2                  3        4    5       6       
	aAdd( aLista, {  Mv_Par03  , 'SALDO INICIAL -> '  ,     0 ,   0 ,  0 , nSaldoIni } )

    nSaldoFim := nSaldoIni                                 
    
    nTotAdi := 0
    nTotNf  := 0
    nTotFre := 0
	
	cQuery := "SELECT *  "
	cQuery += "  FROM " + RetSQLName("ZK3") 
	cQuery += " WHERE ZK3_FILIAL  = '" + xFilial("ZK3")      + "'"
	cQuery += "   AND ZK3_DATA   >= '" + DtoS( Mv_Par03 )    + "'"
	cQuery += "   AND ZK3_DATA   <= '" + DtoS( Mv_Par04 )    + "'"
	cQuery += "   AND ZK3_MOTOR   = '" + Mv_Par01            + "'"
	cQuery += "   AND ZK3_LOJA    = '" + Mv_Par02            + "'"
	cQuery += "   AND D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY ZK3_DATA,ZK3_NUM "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
	TcSetField('TW1','ZK3_DATA','D')
	DbGoTop()                       
	While !Eof()         
	   
					                                                              
		nAdiantam := If( TW1->ZK3_TIPO == 'A' , TW1->ZK3_Valor , 0 )
		nNF       := If( TW1->ZK3_TIPO == 'N' , TW1->ZK3_Valor , 0 )                                  
		nFrete    := If( TW1->ZK3_TIPO == 'F' , TW1->ZK3_Valor , 0 )                                  
		
		//nSaldoFim := ( nSaldoFim + nNF + nFrete ) - nAdiantam
		
	    //Lanca o Movimento a movimento
		//                   1              2                  3            4        5   6 
		aAdd( aLista, {  TW1->ZK3_DATA , TW1->ZK3_HISTOR,    nAdiantam ,  nNF , nFrete , 0    } )
		
		nTotAdi += nAdiantam
	    nTotNf  += nNF
    	nTotFre += nFrete
			
		DbSelectArea("TW1") 
		DbSkip()				
	EndDo                                                                                      
	TW1->( DbCloseArea() )                       
                                         

    *****************************************************************************************************
    *** Busca Certificados Nao Baixados ainda do AutoTrack, utilizado somente na consulta Saldo
    *******************************************************************************************************
    If Mv_Par05 == 1

		dDataIni := Mv_Par03
		dDataFim := Mv_Par04		             
	    lPri 	 := .t.		
	    lFim 	 := .t.		
	    cUltVeic := ""
		aPlacas  := {}
			    
        cQuery := " SELECT * FROM " + RetSqlName("ZK5") //MAX(ZK5_DATA) AS MAIOR_SEQ, ZK5_PLACA
		cQuery += " WHERE ZK5_FILIAL = '" + xFilial("ZK5") + "'"
		cQuery += "   AND ZK5_MOTOR  = '" + Mv_Par01       + "'" 
		cQuery += "   AND ZK5_LOJA   = '" + Mv_Par02       + "'"
		cQuery += "   AND ZK5_DATA  <= '" + DtoS(Mv_Par04) + "'"	
		cQuery += "   AND D_E_L_E_T_ = ''"   
		cQuery += " ORDER BY ZK5_DATA "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)  
		TcSetField("QSEQ","ZK5_DATA","D",  8, 0)
		DbSelectArea("QSEQ")
		DbGoTop()
		While !Eof()                              
		
			aAdd( aPlacas,{	QSEQ->ZK5_PLACA , QSEQ->ZK5_DATA } ) 
			
        	DbSelectArea("QSEQ")
			DbSkip()   
	    EndDo                    
	    QSEQ->( DbCloseArea() )
		

		
		For nI := 1 To Len(aPlacas)
		
			cUltVeic :=	aPlacas[nI][1]
		    dDataIni := aPlacas[nI][2]
			dDataFim :=	If( nI < Len(aPlacas) , aPlacas[nI+1][2] , Mv_Par04 )		    	
			
		 	// Valida o Veํculo , para pegar o Nr ID Auto track
			DA3->( DbSetOrder(3) ) // DA3_FILIAL + DA3_PLACA
			DA3->( DbSeek(xFilial("DA3") + cUltVeic ) )
			
			cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103)    as DataCertificado "
			cQuery += " FROM ReturnMessage_IIRTN XYZ "
			cQuery += "	WHERE IIRTN_MCTADDRES = '" + Trim(DA3->DA3_IDAUTR) + "'"  
			cQuery += "  And Substring(IIRTN_TEXT,1,1) = '_' "     
			cQuery += "  And ( ( IIRTN_IMPSIGA Is Null ) OR  ( IIRTN_IMPSIGA = 'S' ) )" 	
			///cQuery +=  "  And IIRTN_IMPSIGA <> 'E' " <- Assim nao funcionou corretamente nao trazia os nulos, alterado pela linha acima
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
			DbGoTop()
			While !Eof()
			
				aTexto := U_DesmText( TRABA->IIRTN_Text, "_" )	// Desmembra o texto do registro do autotrack
				// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
				// 1) NRO CERTIFICADO
				// 2) CNPJ ou CPF DO FORNECEDOR
				// 3) QUANTIDADE DE LITROS (INTEIRO)
				// 4  VALOR INTEIRO
				// 5) VALOR DECIMAL
				
				If Len( aTexto ) >= 5  	
					cNrCertif := aTexto[1][1]
					nVlrTot   := ( Val(aTexto[3][1]) * (((Val(aTexto[4][1])*100) + Val(aTexto[5][1]))/100) )  //( Quantidade * ( Val Int + Val Dec ) )
					dDataCert := STOD( SUBSTR(TRABA->DataCertificado,7,4) + SUBSTR(TRABA->DataCertificado,4,2) + SUBSTR(TRABA->DataCertificado,1,2) )
			        
			    	If dDataCert >= Mv_Par03 .And. dDataCert <= Mv_Par04 .And.  dDataCert >= dDataIni .And. dDataCert < dDataFim 

					    lCertFinal := U_680Certif(cNrCertif) //VErifica se o Certificado esta Coleta finalizada			    	
						  //583997
						If  !lCertFinal
				 	         //Lanca o Movimento doA utotrack como Coleta
			  					//                   1              2                           3     4        5   6 
							aAdd( aLista, {  dDataCert , "AUTOTRACK CERTIF: "+ cNrCertif,   0 ,  nVlrTot , 0 , 0 } )        
					        
					        nTotNf  += nVlrTot
					  	EndIf
					EndIf	    	
		    	EndIf
		    	
		    	             
				DbSelectArea("TRABA")
				DbSkip()   
		    EndDo                    
		    TRABA->( DbCloseArea() )
		    *****************
        
		Next nI	    
		
		//Coloca em Ordem de Data
	    aSort( aLista ,,,{ |X,Y| X[1] < y[1] } )
    
	EndIf
    
    //Organiza e Monta Saldo Final
	For nI := 1 To Len( aLista )
	   
		If aLista[nI][3] > 0   //( nSaldoFim + nNF + nFrete ) - nAdiantam
			nSaldoFim -= aLista[nI][3]	
		ElseIf ( aLista[nI][4] + aLista[nI][5] )  > 0
			nSaldoFim += ( aLista[nI][4] + aLista[nI][5] )	
		EndIF
		
		aLista[nI][6] := nSaldoFim	
    Next

	If ( nTotAdi + nTotNF + nTotFre ) > 0
                                                                                                                     
		aAdd( aLista, {  CtoD('') , '' ,    '' ,  '' , '' , '' } )
		aAdd( aLista, {  MV_PAR04 , ' TOTAL GERAL -> ',    nTotAdi ,  nTotNF , nTotFre ,  ''  } )

	EndIf
	nOpcA := 0                                
	              
	DbSelectArea("SA2")                               
	DbSetOrder(1)
	DbSeek( xFilial("SA2") + Mv_Par01 +  Mv_Par02 )
	
	cCodMotora  := Mv_Par01 + " / " + Mv_Par02
	cNomeMotora := SA2->A2_Nome
	cPeriodo    := DtoC(Mv_Par03) + " - " + DtoC(Mv_Par04)
    nPtoAdi     := SA2->A2_PtoAdi
    nAdiMin     := SA2->A2_AdiMin   
   
   
	If _cFornec == "ZK3" //Rotina chamada pelo menu/Botao consulta

	
	    Define MsDialog oDlg Title 'Consulta Extrato On Line Motorista'  From 000,00 To 500,900 Of oMainWnd Pixel
	            
		@ 005,010 Say "Motorista / Loja:" PIXEL
		@ 005,050 MsGet cCodMotora   Size 040,08 Of oDlg When .f. Pixel
		@ 005,100 MsGet cNomeMotora  Size 130,08 Of oDlg When .f. Pixel

		@ 005,250 Say "Ponto Adiant:" PIXEL
		@ 005,290 MsGet nPtoAdi  Size 050,8 Picture "@E 9,999,999.99" OF oDlg  When .f.PIXEL
		@ 005,350 Say "Adiant.Minimo:" PIXEL
		@ 005,390 MsGet nAdiMin  Size 050,8 Picture "@E 9,999,999.99" OF oDlg  When .f.PIXEL

		
		@ 020,010 Say "Periodo De - Ate:" PIXEL
		@ 020,050 MsGet cPeriodo Size 070,8 OF oDlg  When .f.PIXEL
		@ 020,130 Say "Saldo Inicial: " PIXEL
		@ 020,170 MsGet nSaldoIni  Size 050,8 Picture "@E 9,999,999.99" OF oDlg  When .f.PIXEL
		@ 020,230 Say "Saldo Final: " PIXEL
		@ 020,270 MsGet nSaldoFim  Size 050,8 Picture "@E 9,999,999.99" OF oDlg  When .f.PIXEL
	
		@040,005  LISTBOX oList FIELDS HEADER 'Data','Historico','Adiantamento','Nota Fiscal','Frete/Despesa','Saldo' SIZE 440,190  PIXEL OF oDlg 
	
		If Len( aLista ) > 0 // Existe Algum Municipios para ser apontados para alguma regiao
	
			oList:SetArray(aLista)
			oList:bLine:={|| {   aLista[oList:nAt,01] ,;
							   	 PadR(aLista[oList:nAt,02],40) ,;
							   	 Transform( aLista[oList:nAt,03], "@E 9,999,999.99" ) ,;
							   	 Transform( aLista[oList:nAt,04], "@E 9,999,999.99" ) ,;
							   	 Transform( aLista[oList:nAt,05], "@E 9,999,999.99" ) ,;
							   	 Transform( aLista[oList:nAt,06], "@E 9,999,999.99" )} }
	
			oList:Refresh()
	
		EndIf
        
		aButtons := {}
		
		//Incluindo Botoes na Enchoice
		aADD(aButtons, {"PENDENTE", { || U_F680Imp( aLista ) } , "Imprimir" })

				
		Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered
	
		  			    
	EndIf //Se Clicar no botao OK


Return( nSaldoFim )
                                 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ 680Certif ณ Autor ณ Fernando Mazza   บ Data ณ  7/7/16      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Verifica se o certificado ja esta coleta finalizada        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
User Function 680Certif(cNrCertif)
                                                         
	Local lRet := .f.
	Local aArea := GetArea()
		
	cQuery := "SELECT ZF6_CERTIF "
	cQuery += "FROM " + RetSqlName("ZF6") + " ZF6 "
	cQuery += "WHERE ZF6_FILIAL       = '" + xFilial("ZF6") + "' "
	cQuery += " AND  ZF6_CERTIF       = '" + cNrCertif      + "' "
	cQuery += " AND  ZF6_STATUS       = 'S' " 
	cQuery += " AND  ZF6.D_E_L_E_T_   = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	If !Eof() .And. !Empty( TRB01->ZF6_CERTIF )
         lRet := .t.
	EndIf
	TRB01->( DbCloseArea() )	
	
    RestArea(aArea)                                                         

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ F680Track ณ Autor ณ Fernando Mazza   บ Data ณ  17/3/16      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Desconsiderar Registro do FullTrac   					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
         
User Function F680Track()
	                                                
	                    
	Private cPerg	  := PADR("IPSF680",10)
    
	ValidPerg()
	
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
		                    
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
    Private oNo      := Loadbitmap(GetResources(), 'LBNO')
	
	dDataIni := Mv_Par03
	dDataFim := Mv_Par04		             
    lPri 	 := .t.		
    lFim 	 := .t.		
    aTRack   := {} 


	aPlacas  := {}
			    
    cQuery := " SELECT * FROM " + RetSqlName("ZK5") //MAX(ZK5_DATA) AS MAIOR_SEQ, ZK5_PLACA
	cQuery += " WHERE ZK5_FILIAL = '" + xFilial("ZK5") + "'"
	cQuery += "   AND ZK5_MOTOR  = '" + Mv_Par01       + "'" 
	cQuery += "   AND ZK5_LOJA   = '" + Mv_Par02       + "'"
	cQuery += "   AND ZK5_DATA  <= '" + DtoS(Mv_Par04) + "'"	
	cQuery += "   AND D_E_L_E_T_ = ''"   
	cQuery += " ORDER BY ZK5_DATA "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)  
	TcSetField("QSEQ","ZK5_DATA","D",  8, 0)
	DbSelectArea("QSEQ")
	DbGoTop()
	While !Eof()                              
	
		aAdd( aPlacas,{	QSEQ->ZK5_PLACA , QSEQ->ZK5_DATA } ) 
		
        	DbSelectArea("QSEQ")
		DbSkip()   
    EndDo                    
    QSEQ->( DbCloseArea() )
		
	For nI := 1 To Len(aPlacas)
	
		cUltVeic :=	aPlacas[nI][1]
	    dDataIni := aPlacas[nI][2]
		dDataFim :=	If( nI < Len(aPlacas) , aPlacas[nI+1][2] , Mv_Par04 )		    	
     

	 	// Valida o Veํculo , para pegar o Nr ID Auto track
		DA3->( DbSetOrder(3) ) // DA3_FILIAL + DA3_PLACA
		DA3->( DbSeek(xFilial("DA3") + cUltVeic ) )
		
		cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103)    as DataCertificado "
		cQuery += " FROM ReturnMessage_IIRTN XYZ "
		cQuery += "	WHERE IIRTN_MCTADDRES = '" + Trim(DA3->DA3_IDAUTR) + "'"  
		cQuery += "  And Substring(IIRTN_TEXT,1,1) = '_' "     
		cQuery += "  And IIRTN_IMPSIGA Is Null "     
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
		DbGoTop()
		While !Eof()
		
			aTexto := U_DesmText( TRABA->IIRTN_Text, "_" )	// Desmembra o texto do registro do autotrack
			// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
			// 1) NRO CERTIFICADO
			// 2) CNPJ ou CPF DO FORNECEDOR
			// 3) QUANTIDADE DE LITROS (INTEIRO)
			// 4  VALOR INTEIRO
			// 5) VALOR DECIMAL
			
			If Len( aTexto ) >= 5  	

				cNrCertif := aTexto[1][1]
				nVlrTot   := ( Val(aTexto[3][1]) * (((Val(aTexto[4][1])*100) + Val(aTexto[5][1]))/100) )  //( Quantidade * ( Val Int + Val Dec ) )
				dDataCert := STOD( SUBSTR(TRABA->DataCertificado,7,4) + SUBSTR(TRABA->DataCertificado,4,2) + SUBSTR(TRABA->DataCertificado,1,2) )
		    
		    	If dDataCert >= Mv_Par03 .And. dDataCert <= Mv_Par04 .And.  dDataCert >= dDataIni .And. dDataCert < dDataFim

 						//                1         2	        3        4        5      									6 					7 
					aAdd( aTRack, { .f. , dDataCert ,   cNrCertif,   nVlrTot ,TRABA->IIRTN_AccountNumber, TRABA->IIRTN_MctAddres, 	TRABA->IIRTN_GRMN  } )        
			        


				EndIf	    	
	    	EndIf
	    	
	    	             
			DbSelectArea("TRABA")
			DbSkip()   
	    EndDo                    
	    TRABA->( DbCloseArea() )
	    *****************

	Next nI
	
	If Len( aTRack ) <= 0
		MsgInfo("Nao foi encontrado nenhum registro do AutoTrack para esse motorista!") 		
	    Return
    EndIf
    
   	DbSelectArea("SA2")                               
	DbSetOrder(1)
	DbSeek( xFilial("SA2") + Mv_Par01 +  Mv_Par02 )
	
	cCodMotora  := Mv_Par01 + " / " + Mv_Par02
	cNomeMotora := SA2->A2_Nome
	cPeriodo    := DtoC(Mv_Par03) + " - " + DtoC(Mv_Par04)
   
	nOpcA := 0
    Define MsDialog oDlg Title 'Exclui/Desconsidera registro Autotrack '  From 000,00 To 500,800 Of oMainWnd Pixel

	@ 005,010 Say "Motorista / Loja:" PIXEL
	@ 005,050 MsGet cCodMotora   Size 040,08 Of oDlg When .f. Pixel
	@ 005,100 MsGet cNomeMotora  Size 150,08 Of oDlg When .f. Pixel
	
	@ 020,010 Say "Periodo De - Ate:" PIXEL
	@ 020,050 MsGet cPeriodo Size 070,8 OF oDlg When .f.PIXEL

	@040,005  LISTBOX oList FIELDS HEADER ' ','Data','Certificado','Valor' SIZE 390,170  PIXEL OF oDlg ;
	 ON dblClick(aTRack := SDTroca(oList:nAt,aTRack),oList:Refresh() )

	If Len( aTrack ) > 0 

		oList:SetArray(aTrack)
		oList:bLine:={|| {   If( aTRack[oList:nAt][01],oOk,oNo) ,;
		 					     aTRack[oList:nAt][02] 			,;
						   	PadR(aTRack[oList:nAt][03],40) 		,;
					  Transform( aTRack[oList:nAt][04], "@E 9,999,999.99" ) } }

		oList:Refresh()

	EndIf
    	                                
	@ 235,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION (nOpcA := 1,oDlg:End() )
	@ 235,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION (nOpcA := 0,oDlg:End() )

	Activate MsDialog oDlg Centered //ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{oDlg:End()})  Centered

	If nOpcA == 1 	//Se Clicar no botao OK
	  	
	  	//Verifica os selecionados	
	  	For nI := 1 To Len( aTRack)
	  	
	  		If aTrack[nI,1]

				//Update na tabela
				cUpDate := " UPDATE ReturnMessage_IIRTN "
				cUpDate += " SET	IIRTN_IMPSIGA	=	'E' "
				cUpDate += " WHERE IIRTN_AccountNumber = " + Trim(Str(aTrack[nI][5]))
				cUpDate += "   AND IIRTN_MctAddres     = " + Trim(Str(aTrack[nI][6]))
				cUpDate += "   AND IIRTN_GRMN          = " + Trim(Str(aTrack[nI][7]))
				TcSqlExec(cUpDate)   

	  		EndIf
	  	Next

	EndIf //Se Clicar no botao OK

Return()
                                                         

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SDTroca บ Autor ณ Fernando Mazza   บ Data ณ  27/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca / Desmarca os campos da tela                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function SDTroca( nIt, aVetor )

  aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
    
Return( aVetor )    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  F680Imp บ Autor ณ Fernando Mazza   บ Data ณ  17/3/16         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Imprime Extrato                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F680Imp( aExtrato )

	If Len(aExtrato) <= 0 
    	Return
 	EndIF
 	   
	Private aLinha       := {}
	Private cDesc1       := "Emissao do Extrato do Motorista "
	Private cDesc2       := "" 
	Private cDesc3       := ""
	Private cPict        := ""
	Private titulo       := "Extrato do Motorista"
	Private Imprime      := .T.
	Private aOrd 		 := {}
	Private nLin         := 80
	Private Li           := 80
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 80
	Private tamanho      := "M"
	Private nomeprog     := "IPSF680IMP" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := "" 
	Private cbtxt      	 := Space(10)
	Private cbcont     	 := 00
	Private CONTFL     	 := 01
	Private M_Pag      	 := 01
	Private wnrel      	 := "IPSF680" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cString      := "SE2"
	Private Cabec2       := ""
	Private Cabec1       :=   "Data       Historico                                Adiantamentos      NF/Carga       Fretes        Saldo"
	                        // xx/xx/xxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9,999,999.99  9,999,999.99 9,999,999.99 9,999,999.99 
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13
	                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a interface padrao com o usuario...                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
	EndIf
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
		
	If Li > 55
		Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
	EndIf
	@Li, 005  PSay "Motorista: " + SA2->A2_COD + "/" +SA2->A2_LOJA + " - " + Trim( SA2->A2_NOME )
	
	If !Empty( SA2->A2_Transp )
		
		DbSelectArea("SA4")
		DbSetOrder(1)
		DbSeek( xFilial("SA4") + SA2->A2_Transp )	     
	   
	   	Li += 1 
   		@Li, 005  PSay " Transportadora: " + SA4->A4_COD + " - " + Trim( SA2->A2_NOME )
	EndIf    
	    
	Li += 1 
	@Li, 005  PSay "Periodo:  " + DtoC(Mv_Par03) + " - " + DtoC(Mv_Par04)
	Li += 1 
	@Li, 005  PSay "Saldo Inicial: " + Transform( nSaldoIni ,"@E 9,999,999.99") 
	@Li, 060  PSay "Saldo Final: " + Transform( nSaldoFim ,"@E 9,999,999.99") 
	Li += 1 	                
	
	For nI := 1 To Len(aExtrato)
                
		Li += 1 							
		If !Empty( aExtrato[nI][1] )
			@ Li, 001 PSay DtoC( aExtrato[nI][1] )
			@ Li ,012 PSay Left( aExtrato[nI][2],40 )
			@ Li ,053 PSay aExtrato[nI][3] Picture "@E 9,999,999.99"
			@ Li ,067 PSay aExtrato[nI][4] Picture "@E 9,999,999.99"
			@ Li ,080 PSay aExtrato[nI][5] Picture "@E 9,999,999.99"
			@ Li ,093 PSay aExtrato[nI][6] Picture "@E 9,999,999.99"				    
		EndIf	
	Next			
	   
	Roda(0,"",Tamanho)

	
	

	If aReturn[5] == 1
		ourspool(wnrel) //Chamada do Spool de Impressao
	Endif
	MS_FLUSH() //Libera fila de relatorios em spool
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SaldoIni บ Autor ณ Fernando Mazza   บ Data ณ  17/3/16         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Saldo Inicial                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function SaldoIni( _cMotor, _cLoja, _dDataIni )

	Local nRet := 0
    
    cQuery := "SELECT MOTORISTA, LOJA, SUM(VALENT) VALENT, SUM(VALSAI) VALSAI "
	cQuery += "  FROM (  SELECT ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA, ZK3_VALOR VALENT, 0 VALSAI "
  	cQuery += "           FROM " + RetSQLName("ZK3") + " ENT "
    cQuery += "    		  WHERE (  ZK3_DATA  < '" + DtoS(_dDataIni) + "' AND  "
	cQuery += "    		           ZK3_MOTOR = '" + _cMotor         + "' AND  "
	cQuery += "    		           ZK3_LOJA  = '" + _cLoja          + "' AND  "   
    cQuery += "                    ZK3_TIPO  = 'A'                       AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "         UNION ALL "
    cQuery += "          SELECT  ZK3_MOTOR MOTORISTA, ZK3_LOJA LOJA , 0 VALENT , ZK3_VALOR VALSAI "
	cQuery += "           FROM " + RetSQLName("ZK3") + " SAI "	 
    cQuery += "    		  WHERE (  ZK3_DATA  < '" + DtoS(_dDataIni) + "' AND  "
	cQuery += "    		           ZK3_MOTOR = '" + _cMotor         + "' AND  "
	cQuery += "    		           ZK3_LOJA  = '" + _cLoja          + "' AND  "   
    cQuery += "                    ( ZK3_TIPO  = 'N' OR ZK3_TIPO  = 'F' ) AND  "
    cQuery += "                    D_E_L_E_T_ <> '*' ) "
    cQuery += "          )  AS TRAB  "
   	cQuery += " GROUP BY MOTORISTA, LOJA  "
	cQuery += " ORDER BY MOTORISTA, LOJA  "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPINI",.F.,.T.)
	If !Eof()          
		nRet := ( nRet + TMPINI->VALSAI ) - TMPINI->VALENT
    EndIf
    TMPINI->( DbCloseArea() )
    
Return( nRet )    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ F680Lancบ Autor ณ Fernando Mazzarolo  บ Data ณ  16/02/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava Lancamentos Automaticos no Extrato On line(ZK3)      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F680Lanc( _cTipo, _cFornec , _cLoja, _dDtEmis , _nValor , _cHist , _cZK3NumDel ) 
					//( "A", cForPA, cLjPA , ZF8->ZF8_DtEmis , ZF8->ZF8_VlrTit , "ADIANDAMENTO DE COLETA"  ) 
    Local cZK3Num := ""
     
	If !Empty( _cZK3NumDel )     
	
		DbSelectArea("ZK3")
		DbSetOrder(1)
		If DbSeek( xFilial("ZK3") + _cZK3NumDel )
			RecLock("ZK3",.f.)
			DbDelete()									 
			MsUnLock()	
	    EndIf
	Else
	
		cZK3Num := GetSX8Num("ZK3","ZK3_NUM")
		
		RecLock( "ZK3",.t.)
		ZK3->ZK3_Filial := xFilial("ZK3")
		ZK3->ZK3_Num    := cZK3Num
		ZK3->ZK3_Data   := _dDtEmis
		ZK3->ZK3_Tipo   := _cTipo
		ZK3->ZK3_Valor  := _nValor
		ZK3->ZK3_Motor  := _cFornec
		ZK3->ZK3_Loja   := _cLoja
		ZK3->ZK3_Histor := _cHist
		ZK3->ZK3_Usuari := cUserName
		MsUnLock()
		
	    ConfirmSx8()
	    
    EndIf
    
Return(cZK3Num )  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ F680Veic บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ultimo Veiculo do Motorista                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function F680Veic( _cFornec , _cLoja , dDataCons )
   
	Local cRet := ""
                                               
	cQuery := " SELECT MAX(ZK5_DATA) AS MAIOR_SEQ, ZK5_PLACA FROM " + RetSqlName("ZK5")
	cQuery += " WHERE ZK5_FILIAL = '" + xFilial("ZK5") + "'"
	cQuery += "   AND ZK5_MOTOR  = '" + _cFornec       + "'" 
	cQuery += "   AND ZK5_LOJA   = '" + _cLoja 	       + "'"
	cQuery += "   AND ZK5_DATA  <= '" + DtoS(dDataCons)+ "'"	
	cQuery += "   AND D_E_L_E_T_ = ''"   
	cQuery += " GROUP BY ZK5_PLACA"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)
	DbSelectArea("QSEQ")
	DbGoTop()
	If !Eof() 
		cRet :=	QSEQ->ZK5_PLACA
	EndIf
	QSEQ->(DbCloseArea())                                                              
	
Return( cRet )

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
	aAdd( aPerg , { "01", "Motorista .........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"FORLOG", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Loja ..............?", "mv_ch2", "C",  2 , 0 ,"MV_PAR02","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Data ...........?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "04", "Ate a Data.........?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "COnsidera AutoTrack ?","mv_ch5", "N",  1 , 0 ,"MV_PAR05","C" ,"   ", "Sim"      ,"Nao"        ,"   		 " ,"   	   " ," ", " " ,""   ,""   })  	
	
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

#Include "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF1COMP ºAutor  ³DENIS TSUCHIYA      º Data ³  07/14/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Para compensação da Nota de Coleta X PAs                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - LOGISTICA                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºaLTERACAO ³ Adaptado para acionado posterior a NF                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                      
User Function IPSF440()

  	cSerNF  := GetMv("MV_SERCOLE")
	cPerg   := PADR("IPSF44",10) 
	
	ValidPerg()
	
	If !Pergunte(cPerg,.t.)
		Return	
	EndIf
	
	aList2 := {}
	
	cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_EMISSAO, E2_VENCREA, E2_SALDO, E2_FORNECE, E2_LOJA, E2_NATUREZ,E2_MOTORIS,E2_DESCMOT,R_E_C_N_O_  "
	cQuery += " FROM " + RetSqlName("SE2") "
	cQuery += " WHERE     E2_FILIAL   = '" + xFilial("SE2")  + "'"
	cQuery += "       AND E2_PREFIXO  = '" + cSerNF      	 + "'" 
	cQuery += "       AND E2_EMISSAO >= '" + DtoS(Mv_Par01)  + "'" 
	cQuery += "       AND E2_EMISSAO <= '" + DtoS(Mv_Par02)  + "'" 
	cQuery += "       AND E2_FORNECE >= '" +  Mv_Par03    	 + "'" 
	cQuery += "       AND E2_FORNECE <= '" +  Mv_Par04 	     + "'" 
	cQuery += "       AND E2_TIPO     = 'NF ' "  
	cQuery += "       AND E2_SALDO    > 0  "
	cQuery += "       AND D_E_L_E_T_ <> '*'  "
	cQuery += " ORDER BY E2_EMISSAO,  E2_PREFIXO, E2_NUM "
	cQuery := ChangeQuery(cQuery)
	MEMOWRITE("IPSF440A.sql",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
	DBSELECTAREA("PAS")
	DBGOTOP("PAS")
	DO WHILE !EOF("PAS")

		aAdd( aList2, { 	.f.	,;		  	//01
						E2_PREFIXO	,;  		//02
						E2_NUM		,;			//03
						E2_PARCELA	,;       //04
						E2_TIPO		,;       //05
						STOD(E2_EMISSAO),;   //06
						STOD(E2_VENCREA),;   //07
						E2_SALDO		,;			//08			
						E2_SALDO    	,;			//09			
						E2_FORNECE	,;       //10
						E2_LOJA		,;			//11
						E2_NATUREZ  ,;       //12
						E2_MOTORIS + " - " + Trim(	E2_DESCMOT ),;//13 
						PAS->R_E_C_N_O_  } )      //14
		DBSKIP()
	ENDDO
	DbCloseArea('PAS')

	nOpc := 0	
	If !Empty(aList2)                                                
	    
	    
		//Monta a Interface com o usuario
		Private oOk      := Loadbitmap(GetResources(), 'LBOK')
      	Private oNo      := Loadbitmap(GetResources(), 'LBNO')

	                                        
		Define MSDialog oDlg Title 'Selecione os títulos de LOG a Compensar ' From 0,0 To 32,120 Of oMainWnd //16,80
		
		@ 35,00  ListBox oList2 ;
		Fields Header  '  ','Prefixo', 'Número', 'Parcela', 'Tipo', 'Emissão', 'Vencimento', 'Saldo Título', 'Valor a Compensar', 'Fornecedor', 'Loja', 'Natureza', 'Motorista' ;
		Size 476,200 Pixel Of oDlg ;
		On dblClick( aList2:=SDTroca2( oList2:nAt, aList2), oList2:Refresh() )
		
		oList2:SetArray( aList2 )
		oList2:bLine := { || { If( aList2[ oList2:nAt, 01 ], oOk, oNo ), aList2[ oList2:nAt, 02 ],aList2[ oList2:nAt, 03 ],;
											aList2[ oList2:nAt, 04 ]            , aList2[ oList2:nAt, 05 ],aList2[ oList2:nAt, 06 ],;
											aList2[ oList2:nAt, 07 ]            , aList2[ oList2:nAt, 08 ],aList2[ oList2:nAt, 09 ],;
											aList2[ oList2:nAt, 10 ]            , aList2[ oList2:nAt, 11 ],aList2[ oList2:nAt, 12 ],aList2[ oList2:nAt, 13 ]}}
		Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
		//ACTIVATE MSDIALOG oDlg CENTERED
		
		If nOpc == 1  
	           
		   	For nI := 1 to len( alist2)
		   	   
		   		If aList2[nI,1]
				                     
		            
						//Atualização das varieis que serão usadas na compensação das PAS
						
						DbSelectArea("SE2")
						DbGoto( aList2[nI,14] )		 
						
						_aRecNo		:= aList2[nI,14]
						_cPrefixo 	:= SE2->E2_PREFIXO
						_cNumero  	:= SE2->E2_NUM
						_cTipoTit 	:= SE2->E2_TIPO
						_cFornece 	:= SE2->E2_FORNECE
						_cLoja 		:= SE2->E2_LOJA
						_cSaldo		:= SE2->E2_SALDO
						_nValor		:= SE2->E2_VALOR
						_cParcela 	:= SE2->E2_PARCELA
						_dBaixa		:= SE2->E2_VENCREA
						_cNaturez	:= SE2->E2_NATUREZ
										                
				   	IPSF440cp (_aRecNo,_cPrefixo,_cNumero,_cTipoTit,_cFornece,_cLoja,_cSaldo,_nValor,_cParcela,_dBaixa,_cNaturez)
			   
			   EndIf	
		   	
		   	Next
	   
		EndIf
		
	EndIf
	
	     
Return                                                                                       
   


Static Function IPSF440cp (_aRecNo,_cPrefixo,_cNumero,_cTipoTit,_cFornece,_cLoja,_cSaldo,_nValor,_cParcela,_dBaixa,_cNaturez)

	Local 	nOpc
	Local 	oDlg1
	Local 	oDlg2
	
	Private oList
	Private oValComp
	Private nValComp 	:= 0 
	Private nSaldComp	:= 0
	Private nRsto 		:= 0
	Private _nSaldo   := _cSaldo
	
	Private aList    	:= Array( 0 )
	Private aListFIM 	:= Array( 0 )
	Private oOk      	:= Loadbitmap( GetResources(), 'LBOK' )
	Private oNo      	:= Loadbitmap( GetResources(), 'LBNO' )
	Private lMarkAll    := .f.
	
	/*
	Private _cPrefixo 	:= '   '
	Private _cNumero	:= '989898'
	Private _cTipoTit	:= 'NF ' 
	Private _cFornece	:= '000254'
	Private _cLoja		:= '01'
	Private _nSaldo		:= 2000
	Private _nValor		:= 2000
	Private _cParcela	:= ' '

	Private _dBaixa		:= dDATABASE
	Private _cNaturez	:= '10010'
	*/                      
	
	Private _nMoeda		:= 1	
	Private	nSeq		:= 0
	Private cDocTitOri  := _cPrefixo + _cNumero + _cParcela + _cTipoTit + _cLoja
	
	_cSaldo := TRANSFORM( _nSaldo, "@E 9999,999,999.99" )
	nResto	:= _nSaldo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Titulo a ser compensado			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg1 FROM 88,31 TO 275,485 TITLE "Compensação de Coletas X Adiantamentos de Tit. a Pagar" PIXEL
	
	@ 15, 006 MSGET _cPrefixo WHEN .F. SIZE 19, 10 OF oDlg1 PIXEL
	@ 15, 032 MSGET _cNumero VALID !EMPTY(_cNumero) WHEN .F. SIZE 39, 10 OF oDlg1 PIXEL
	@ 15, 072 MSGET _cParcela WHEN .F. SIZE 20, 10 OF oDlg1 PIXEL
	@ 15, 098 MSGET _cTipoTit Picture "@!"  Valid !Empty(_cTipoTit) WHEN .F. SIZE 12, 10 OF oDlg1 PIXEL
	
	@ 15, 124 MSGET _cFornece	WHEN .F. 	SIZE 70, 10 OF oDlg1 PIXEL
	@ 15, 195 MSGET _cLoja		WHEN .F.	SIZE 16, 10 OF oDlg1 PIXEL
	@ 47, 006 MSGET _cSaldo 	WHEN .F. 	SIZE 41, 10 OF oDlg1 PIXEL
	@ 47, 060 MSGET _nMoeda 	WHEN .F. 	SIZE 18, 10 OF oDlg1 PIXEL
	//@ 47, 085 MSGET _nValor Picture "@E 9999,999,999.99" WHEN .F. SIZE 52, 10 OF oDlg1 PIXEL
	@ 47, 085 MSGET _nSaldo  Picture "@E 9999,999,999.99" WHEN .F. SIZE 52, 10 OF oDlg1 PIXEL
	
//	@ 47, 142 MSGET _dBaixa 	WHEN .F. 	SIZE 41,10 OF oDlg1 PIXEL
	@ 07, 006 SAY "Prefixo"				 	SIZE 21, 7 OF oDlg1 PIXEL
	@ 07, 032 SAY "Número"  			 	SIZE 22, 7 OF oDlg1 PIXEL
	@ 06, 072 SAY "Parcela"				 	SIZE 23, 7 OF oDlg1 PIXEL
	@ 06, 098 SAY "Tipo"					SIZE 14, 7 OF oDlg1 PIXEL
	@ 06, 124 SAY "Fornecedor"  			SIZE 34, 7 OF oDlg1 PIXEL
	@ 06, 195 SAY "Loja"					SIZE 14, 7 OF oDlg1 PIXEL
	@ 38, 006 SAY "Saldo"					SIZE 34, 7 OF oDlg1 PIXEL
	@ 38, 060 SAY "Moeda"					SIZE 21, 7 OF oDlg1 PIXEL
	@ 38, 085 SAY "Valor a Compensar"  		SIZE 55, 7 OF oDlg1 PIXEL
  //	@ 38, 142 SAY "Data da Baixa"  			SIZE 45, 7 OF oDlg1 PIXEL
	
	@ 00, 002 TO 30,227 OF oDlg1 PIXEL
	@ 31, 002 TO 62,227 OF oDlg1 PIXEL    
	
	//Se for usar algum ponto de validação... crio o mesmo na função IPSF1Tudok(oDlg1)!!!
	//DEFINE SBUTTON FROM 68, 167 TYPE 1 ENABLE ACTION (nOpca:=1,If(IPSF1Tudok(oDlg1),oDLg1:End(),nOpca:=2)) OF oDlg1
	DEFINE SBUTTON FROM 68, 167 TYPE 1 ENABLE ACTION (nOpca:=1,oDLg1:End()) OF oDlg1
	DEFINE SBUTTON FROM 68, 195 TYPE 2 ENABLE ACTION (nOpca:=0,oDlg1:End()) OF oDlg1
	ACTIVATE MSDIALOG oDlg1 CENTERED    
	
	**************************************************
	//Dados Invalidos serão validados no botao OK pela 
	//função IPSF1Tudok(oDlg1)!!!
	/*
	If nOpca == 2 
		Return(.f.)
	Endif
	*/
	
	IF nOPCA == 1
	
		cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_EMISSAO, E2_VENCREA, E2_SALDO, E2_FORNECE, E2_LOJA, E2_NATUREZ,E2_MOTORIS,E2_DESCMOT   "
		cQuery += " FROM " + RetSqlName("SE2") "
		cQuery += " WHERE     E2_FILIAL   = '" + xFilial("SE2")    + "'"
		//cQuery += "       AND E2_FORNECE  = '" + _cFornece	       + "'" 
		//cQuery += "       AND E2_LOJA     = '" + _cLoja	           + "'" 
		cQuery += "       AND E2_PREFIXO  = '" +GetMv("IP_PREFADI")+ "'"
		cQuery += "       AND E2_EMISSAO <= '" + DtoS( dDataBase ) + "'" 
		cQuery += "       AND E2_TIPO     = 'PA ' "
		cQuery += "       AND E2_SALDO    > 0     "
		cQuery += "       AND D_E_L_E_T_ <> '*'   "
		
		cQuery += " ORDER BY E2_EMISSAO, R_E_C_N_O_ "
		cQuery := ChangeQuery(cQuery)
		MEMOWRITE("\CPROVA\pas_sql.sql",cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
		DBSELECTAREA("PAS")
		DBGOTOP("PAS")
		DO WHILE !EOF("PAS")
			aAdd( aList, { 	.f.	,;		  	//01
							E2_PREFIXO	,;  		//02
							E2_NUM		,;			//03
							E2_PARCELA	,;       //04
							E2_TIPO		,;       //05
							STOD(E2_EMISSAO),;   //06
							STOD(E2_VENCREA),;   //07
							E2_SALDO		,;			//08			
							nSaldComp	,;			//09			
							E2_FORNECE	,;       //10
							E2_LOJA		,;			//11
							E2_NATUREZ  ,;       //12
							E2_MOTORIS + " - " + Trim(	E2_DESCMOT )  } )      //13 
			DBSKIP()
		ENDDO
		DbCloseArea('PAS')
	
		nOpc := 0	
		If !Empty(aList)                                                
		                                        
			Define MSDialog oDlg Title 'Selecione os títulos a Compensar ' From 0,0 To 32,120 Of oMainWnd //16,80
			
			@ 15,010 SAY "Valor da Nota de Entrada"	   SIZE 40, 20 OF oDlg PIXEL
			@ 15,150 SAY "Valor a Compensar"	 			   SIZE 40, 20 OF oDlg PIXEL
			@ 15,060 MSGET _nSaldo				    Picture "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL
			@ 15,210 MSGET oValComp VAR nValComp PICTURE "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL 
			
			@ 35,00  ListBox oList ;
			Fields Header  '  ','Prefixo', 'Número', 'Parcela', 'Tipo', 'Emissão', 'Vencimento', 'Saldo Título', 'Valor a Compensar', 'Fornecedor', 'Loja', 'Natureza', 'Motorista' ;
			Size 476,200 Pixel Of oDlg ;
			On dblClick( aList:=SDTroca( oList:nAt, aList, oValComp, nResto ), oList:Refresh() )
			
			oList:SetArray( aList )
			oList:bLine := { || { If( aList[ oList:nAt, 01 ], oOk, oNo ), ;
			aList[ oList:nAt, 02 ],;
			aList[ oList:nAt, 03 ],;
			aList[ oList:nAt, 04 ],;
			aList[ oList:nAt, 05 ],;
			aList[ oList:nAt, 06 ],;
			aList[ oList:nAt, 07 ],;		 
			aList[ oList:nAt, 08 ],;
			aList[ oList:nAt, 09 ],;
			aList[ oList:nAt, 10 ],;
			aList[ oList:nAt, 11 ],;
			aList[ oList:nAt, 12 ],;
			aList[ oList:nAt, 13 ]}}
		
		EndIf
		Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
		//ACTIVATE MSDIALOG oDlg CENTERED
	EndIf
		     
	If nOpc == 1  
	                                                                                       
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Query para verificar a última sequencia gravada na Movimentação Bancária. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT MAX(E5_SEQ) AS MAIOR_SEQ FROM " + RetSqlName("SE5")
			cQuery += " WHERE E5_PREFIXO = '" + _cPrefixo 	+ "'"
			cQuery += " AND E5_NUMERO = '"    + _cNumero	+ "'" 
			cQuery += " AND E5_PARCELA = '"   + _cParcela 	+ "'"
			cQuery += " AND E5_TIPO = '"      + _cTipoTit   + "'"
			cQuery += " AND E5_CLIFOR = '"    + _cFornece 	+ "'"
			cQuery += " AND E5_LOJA = '"      + _cLoja    	+ "'"
			cQuery += " AND D_E_L_E_T_ = ''" 
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)
			DbSelectArea("QSEQ")
			DbGoTop()
			nSeq := IIf(QSEQ->MAIOR_SEQ==Nil,0,Val(QSEQ->MAIOR_SEQ)) // Sequencia de Lançamentos na Movimentação Bancária
			nSeq := nSeq + 1
			DbSelectArea("QSEQ")
			QSEQ->(DbCloseArea())
		
			//If nValComp < _nSaldo
			//	Alert("Valores a compesar menores que o valor da Nota")
			//	Return()
			//EndIf
			
		//Aqui verifico os Titulos que serão
		//compesados apos o botão OK ser clicado!
		For nX := 1 to Len(aList)
			
			If aList[nX,1] == .T.
	
				**************
				//Dados da PA!
				**************
				cPrefixPA	:= aList[nX,02]
				cNumPA	    := aList[nX,03]
				cParcPA		:= aList[nX,04]
				cTipoPA		:= aList[nX,05]
				nValPA		:= aList[nX,09]
				cFornecPA	:= aList[nX,10]
				cLojaPA		:= aList[nX,11]
				cNatPA		:= aList[nX,12]
				
				
				//dDtBaixa := dBaixa
				
				
				Begin Transaction    
				
					//Dando baixa no Titulo do PA!
					DbSelectArea("SE2")
					DbSetOrder(1)
					DbSeek(xFilial("SE2") + cPrefixPA + cNumPA + cParcPA + cTipoPA + cFornecPA + cLojaPA , .F.)
					
					cTitPA := SE2->E2_Prefixo + cNumPA + cParcPA + cTipoPA + Left(cFornecPA,4)
					
					RecLock("SE2",.F.)
					SE2->E2_BAIXA	:= dDataBase
					SE2->E2_MOVIMEN := dDataBase
					SE2->E2_SALDO   -= nValPA
					SE2->E2_VALLIQ  += nValPA
					MsUnLock()
	
					//Movimentação Bancaria do Título (Não é o PA!!!)
					DbSelectArea("SE5")
					RecLock("SE5",.T.)
					SE5->E5_FILIAL	 := xFILIAL("SE5")
					SE5->E5_DATA	 := dDataBase
					SE5->E5_TIPO	 := _cTipoTit
					SE5->E5_VALOR 	 := nValPA
					SE5->E5_DOCUMEN := cTitPA
					SE5->E5_RECPAG	 := "P"  
					SE5->E5_BENEF	 := POSICIONE("SA2",1,xFILIAL("SA2")+_cFornece+_cLoja,"A2_NREDUZ")
					SE5->E5_HISTOR	 := "COMPENS. ADIANTAMENTO COLETA"
					SE5->E5_TIPODOC := "CP"
					SE5->E5_VLMOED2 := nValPA
					SE5->E5_LA		 := "N"
					SE5->E5_PREFIXO := _cPrefixo
					SE5->E5_NUMERO	 := _cNumero
					SE5->E5_PARCELA := _cParcela
					SE5->E5_CLIFOR	 := _cFornece
					SE5->E5_LOJA	 := _cLoja
					SE5->E5_DTDIGIT := dDataBase
					SE5->E5_MOTBX	 := "CMP"
					SE5->E5_SEQ		 := Strzero(nSeq,2)
					SE5->E5_DTDISPO := dDataBase
					SE5->E5_FORNADT := cFornecPA
					SE5->E5_LOJAADT := cLojaPA
					SE5->E5_FORNECE := _cFornece
					SE5->E5_NATUREZ := _cNaturez
					SE5->E5_LOTE    := "8850"
					MsUnLock()
	
					//Movimentação da PA!!!		
					DbSelectArea("SE5")
					RecLock("SE5",.T.)
					SE5->E5_FILIAL	 := xFILIAL("SE5")
					SE5->E5_DATA	 := dDataBase
					SE5->E5_TIPO	 := cTipoPA
					SE5->E5_VALOR 	 := nValPA
					SE5->E5_DOCUMEN := cDocTitOri
					SE5->E5_RECPAG	 := "P"  
					SE5->E5_BENEF	 := POSICIONE("SA2",1,xFILIAL("SA2")+cFornecPA+cLojaPA,"A2_NREDUZ")
					SE5->E5_HISTOR	 := "BAIXA POR COMPENSACÃO COLETA"			
					SE5->E5_TIPODOC := "BA"
					SE5->E5_VLMOED2 := nValPA
					SE5->E5_LA		 := "N"
					SE5->E5_PREFIXO := cPrefixPA
					SE5->E5_NUMERO	 := cNumPA
					SE5->E5_PARCELA := cParcPA
					SE5->E5_CLIFOR	 := cFornecPA
					SE5->E5_LOJA	 := cLojaPA
					SE5->E5_DTDIGIT := dDataBase
					SE5->E5_MOTBX	 := "CMP"
					SE5->E5_SEQ		 := Strzero(nSeq,2)
					SE5->E5_DTDISPO := dDataBase
					SE5->E5_FORNADT := _cFORNECE
					SE5->E5_LOJAADT := _cLOJA
					SE5->E5_FORNECE := cFornecPA
					SE5->E5_NATUREZ := cNatPA
					MsUnLock()
		                             
		
		
		
	
				End Transaction
	   	EndIf 
	   Next
	
	   	**************************************************************
	   	//Apos a compensação dos títulos, dou baixa no Título Original
		DbSelectArea("SE2")
		DbSetOrder(1)
		DbSeek(xFilial("SE2") + _cPrefixo + _cNumero + _cParcela + _cTipoTit + _cFornece + _cLoja, .F.)
		
		Begin Transaction   
			
			DbSelectArea("SE2")
			RecLock("SE2",.F.)
			SE2->E2_BAIXA	 := dDataBase
			SE2->E2_MOVIMEN := dDataBase
			SE2->E2_SALDO   -= nValComp
			SE2->E2_VALLIQ  += nValComp
			SE2->E2_LOTE	 := '8850'
			
			MsUnLock()
			
		End Transaction
	
	EndIf   	
				
RETURN ()



Static Function SDTroca( nIt, aVetor, oValComp, _nSaldo )

	Local nResto := 0 
	Local nValX  := 0
	Local nT     := 0
		
	For i := 1 To Len(aVetor)
 		If aVetor[ I , 1 ]
 			nValX +=  aVetor[ I, 9 ] //Valor a Compensar
		EndIf
	Next
		              
	nResto :=  ( _nSaldo - nValX ) //Valor a Compensar, sempre calculado...	              
	
	If !aVetor[ nIt, 1 ] //Marcando
		           
		If nResto > 0	
			                                              
		    If aVetor[ nIt, 8 ] <=  nResto  // Se o Valor do Titulo a ser compensado é menor ou igual ao valor do PA
		    
				aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         	                                                                  
				aVetor[ nIt, 9 ] := aVetor[ nIt, 8 ]         	                                                                  
				nValX += aVetor[ nIt, 9 ]
				
		    Else
		                                 
				aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         	                                                                  
				aVetor[ nIt, 9 ] := nResto         	                                                                  
				nValX += aVetor[ nIt, 9 ]
			
			EndIf
		EndIf
	
	Else //desmarcando
		aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         	                                                                  
		nValX -= aVetor[ nIt, 9 ]
		aVetor[ nIt, 9 ] := 0
			
	EndIf			
	
	nValComp := nValX	
		
		/*
		
		******************************************
		//Este vai selecionando conforme os clics!
		aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         
		             
		********************************************************
		//Reinicio a Variavel ValComp que sempre será atualizada
		//quando um elemento da lista for selecionado!!!
		//Varro a lista e somo os valores!!!!
		//Depois devo checar se o valor total bate com o saldo
		//a compensar numa funcão TUDO_OK!!!
		nValComp := 0
		                          
		
		For nT := 1 to Len(aList)
		
			If aVetor[nT,1] == .T.
				******************************************
				//Se o titulo escolhido for menor ou igual
				//ao valor da nota a compensar, o saldo a
				//compensar recebe o valor do título...
				If aVetor[nT,8] <= nResto
					aVetor[nT,9] := aVetor[nT,8]
					nValComp += aVetor[nT,9]
					nResto -= aVetor[nT,9]
				
				Else 	
					**************************************************************
					//Aqui, se o titulo for maior do que o saldo a compesar,
					//Compenso apenas o valor restante, deixando o titulo parcial!
					aVetor[nT,9] := nResto		
					nValComp += aVetor[nT,9]
				
					//Se no caso o resto for igual a zero, desmarco o item...
					//...já que não faz sentido seleciona-lo!
					If nResto <= 0
						aVetor[ nT, 1 ] := .F.
					Endif
				EndIf
		
			Else     
				**********************************                   
				//Caso o item esteja selecionado,
				//...o valor a compensar é zero!!! 
				aVetor[nT,9] := 0
			Endif	
		
	Next nT                              
	      */
	      
	****************************************************************
	//ObjectMethod: digo o nome do objeto e passo o que quero fazer,
	//no caso dar um refresh na caixa do valor a compensar!
	ObjectMethod(oValComp,"Refresh()")
	
Return( aVetor )         




Static Function SDTroca2( nIt, aVetor )

	******************************************
	//Este vai selecionando conforme os clics!
	aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         
	             
Return( aVetor )         



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF100   ºAutor  ³Microsiga           º Data ³  07/14/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifico nesta função se existe o titulo para ser compeçado.º±±
±±º          ³Só irá funcionar se o AUTOExec Também funcionar             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fa340For( _cFornecedor, _cLoja )

	Local nRecSe2
	Local nOrdSe2
	Local lRet := .T.
	
	If Empty(_cFornecedor)
		lRet := .F.
	Else
		dbSelectArea("SA2")
		dbSetOrder(1)
		If !(dbSeek(xFilial("SA2")+cFornecedor+cLoja))
			lRet := .f.
		Else 
			dbSelectArea("SE2")
			DBSETORDER(1)
			If !MsSeek(xFilial("SE2")+_cPrefixo+_cNumero+_cParcela+_cTipoTit+_cFornecedor+_cLoja)
				Help(" ",1,"NOTIT")
				lRet := .F.
			Endif
		EndIf
	Endif	
	dbSelectArea(cAlias)
	
Return lRet
              

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg º Autor ³ Fernando Mazzarolo  º Data ³  11/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas Dicionario SX1		                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
  	aAdd( aPerg , { "01", "Da Emissao ...........?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "02", "Ate a Emissao ........?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "03", "Do Fornecedor ........?", "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "04", "Ate o Fornecedor .....?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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

#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  ORCAMENTO
	WSDATA BRWCABEC 	AS ARRAY OF ORCCABECALHOVIEW      
	WSDATA LSTORCAMENTO	AS ORCAMENTOVIEW
	WSDATA NUMORC		AS STRING
	WSDATA VEND			AS STRING
	WSDATA DATEDE  		AS DATE
	WSDATA DATEATE  		AS DATE  
	WSDATA CLIDE			AS STRING
	WSDATA CLIATE			AS STRING
	WSDATA ORCDE			AS STRING
	WSDATA ORCATE		AS STRING
	WSDATA STORC			AS STRING
	WSDATA TORCITA		AS STRING
	WSDATA MSG				AS STRING
	WSDATA WsNull  			AS STRING OPTIONAL
	WSMETHOD BRWORCAMENTO 	     
	WSMETHOD GETORCAMENTO   
	WSMETHOD EDITAORCAMENTO 
	WSMETHOD ENVIAORCAMENTO
ENDWSSERVICE    

WSSTRUCT ORCCABECALHOVIEW
	WSDATA NUMERO	AS STRING OPTIONAL
	WSDATA CLIENTE   	AS STRING  
	WSDATA LOJACLI   	AS STRING 
	WSDATA NOMECLI 	AS STRING OPTIONAL 
	WSDATA CONDPAG	AS STRING OPTIONAL
	WSDATA TABELA 	AS STRING OPTIONAL 
	WSDATA VEND1	 	AS STRING OPTIONAL
	WSDATA DESC1		AS FLOAT  OPTIONAL 
	WSDATA DESC2		AS FLOAT  OPTIONAL
	WSDATA DESC3		AS FLOAT  OPTIONAL
	WSDATA DESC4		AS FLOAT  OPTIONAL
	WSDATA DESC5		AS FLOAT  OPTIONAL
	WSDATA TPFRETE 	AS STRING OPTIONAL
	WSDATA REDESP 	AS STRING OPTIONAL
	WSDATA SITUACAO AS STRING OPTIONAL
	WSDATA EMISSAO	AS DATE 
	WSDATA OBS	  		AS STRING  OPTIONAL   
	WSDATA ORIGEM	  		AS STRING  OPTIONAL
	WSDATA TRANSP	AS STRING  OPTIONAL 
	WSDATA ENTREGA	AS DATE	OPTIONAL   
	WSDATA ORCREP	AS STRING OPTIONAL
	WSDATA TOTPROD		AS FLOAT  OPTIONAL   
	WSDATA TOTORC		AS FLOAT  OPTIONAL   
	WSDATA TOTIPI		AS FLOAT  OPTIONAL  
	WSDATA TOTICM		AS FLOAT  OPTIONAL
ENDWSSTRUCT  

WSSTRUCT ORCITEMVIEW
	WSDATA ITEM			AS STRING
	WSDATA PRODUTO	AS STRING
	WSDATA DESCRI		AS STRING 
	WSDATA UM			AS STRING  
	WSDATA QTDVEN	AS FLOAT   
	WSDATA QTDENT		AS FLOAT OPTIONAL
	WSDATA PRCVEN	AS FLOAT   
	WSDATA PRCUNIT	AS FLOAT 
	WSDATA DESCONT	AS FLOAT
	WSDATA VALDESC	AS FLOAT 
	WSDATA VALOR		AS FLOAT      
	WSDATA QE				AS FLOAT OPTIONAL  
	WSDATA IPI				AS FLOAT OPTIONAL
	WSDATA TES			AS STRING
	WSDATA CF				AS STRING
	WSDATA ITDEL			AS FLOAT OPTIONAL
ENDWSSTRUCT

WSSTRUCT ORCAMENTOVIEW
	WSDATA CABECALHO	AS ORCCABECALHOVIEW
	WSDATA ITEM   			AS ARRAY OF ORCITEMVIEW 
ENDWSSTRUCT       

WSMETHOD EDITAORCAMENTO WSRECEIVE TORCITA, LSTORCAMENTO WSSEND MSG WSSERVICE ORCAMENTO       
    
	Local aArea		:= GetArea()
	Local aCabec := {}
	Local aItens := {} 
	Local i, nx
	Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T. 
	
	nOpcao:=0
	
	Do Case 
		Case ::TORCITA == "A"           
			cNum:=::LSTORCAMENTO:CABECALHO:NUMERO
			::MSG := " alterado com sucesso !!" 
			nOpcao:=4 
		Case ::TORCITA == "R"   
			cNum:=::LSTORCAMENTO:CABECALHO:NUMERO
			::MSG := " excluido com sucesso !!"  
			nOpcao:=5
		Case ::TORCITA == "I"                  
			cNum:=Space(6)
			::MSG := " incluido com sucesso !!"     
			nOpcao:=3	          
		Case ::TORCITA == "P"
			cNum:=Space(6)
			::MSG := " incluido com sucesso !!"     
			nOpcao:=3
		Case ::TORCITA == "C"
			cNum:=::LSTORCAMENTO:CABECALHO:NUMERO
			Begin Transaction
				dbSelectArea("SCJ")  
				dbSetOrder(1)
				dbSeek(xFilial("SCJ")+cNum)
				RecLock("SCJ",.F.)
					dbSelectArea("SCK")
					dbSetOrder(1)
					MsSeek(xFilial("SCK")+cNum)
					While ( !Eof() .And. SCK->CK_FILIAL==xFilial("SCK") .And.;
						SCK->CK_NUM == cNum )
						MaAvalOrc("SCK",4)
						dbSelectArea("SCK")
						dbSkip()
					EndDo
					MaAvalOrc("SCJ",14)
				MsUnlock()
			End Transaction
			RestArea(aArea)		
			::MSG := "OK|Orcamento de Venda "+cNum+" cancelado com sucesso !!"
			Return (.T.) 	
	EndCase	    
	
	cCodCli:=AllTrim(::LSTORCAMENTO:CABECALHO:CLIENTE)
	cCodCli:=IIf(Len(cCodCli)==5,cCodCli+Space(1),cCodCli) 
	
	If ::TORCITA == "P"    
		
		Aadd(aCabec,	{"C5_TIPO"   			, "N"																,Nil}) 		    // Tipo de pedido
		Aadd(aCabec,	{"C5_CLIENTE"		,cCodCli			,Nil}) 		  	// Codigo do cliente
		Aadd(aCabec,	{"C5_LOJACLI"		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente
		Aadd(aCabec, 	{"C5_CLIENT"		,::LSTORCAMENTO:CABECALHO:CLIENTE			,Nil}) 		  	// Codigo do cliente entrega
		Aadd(aCabec, 	{"C5_LOJAENT"		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente entrega
		Aadd(aCabec, 	{"C5_TIPOCLI"		,Posicione("SA1",1,xFilial("SA1")+cCodCli+AllTrim(::LSTORCAMENTO:CABECALHO:LOJACLI),"A1_TIPO")				,Nil}) 		  	// Tipo cliente
		Aadd(aCabec, 	{"C5_CONDPAG"	,::LSTORCAMENTO:CABECALHO:CONDPAG			,Nil}) 		  	// Codigo da condicao de pagamanto
		Aadd(aCabec, 	{"C5_EMISSAO"	,::LSTORCAMENTO:CABECALHO:EMISSAO			,Nil})			// Data de emissao
		Aadd(aCabec, 	{"C5_MOEDA"  		,1													  				,Nil}) 		    // Moeda
		Aadd(aCabec, 	{"C5_TABELA" 		,::LSTORCAMENTO:CABECALHO:TABELA				,Nil}) 		    // Tabela de Preco
		Aadd(aCabec, 	{"C5_DESC1" 		,::LSTORCAMENTO:CABECALHO:DESC1				,Nil}) 		    // Desconto 1
		Aadd(aCabec, 	{"C5_DESC2" 		,::LSTORCAMENTO:CABECALHO:DESC2				,Nil}) 		    // Desconto 2
		Aadd(aCabec, 	{"C5_DESC3" 		,::LSTORCAMENTO:CABECALHO:DESC3				,Nil}) 		    // Desconto 3
		Aadd(aCabec, 	{"C5_DESC4" 		,::LSTORCAMENTO:CABECALHO:DESC4				,Nil}) 		    // Desconto 4
		Aadd(aCabec, 	{"C5_DESCAV"		,::LSTORCAMENTO:CABECALHO:DESC5				,Nil}) 		    // Desconto 5
		Aadd(aCabec, 	{"C5_TRANSP"		,::LSTORCAMENTO:CABECALHO:TRANSP			,Nil}) 		    // Transportadora
		Aadd(aCabec, 	{"C5_ENTREG"		,::LSTORCAMENTO:CABECALHO:ENTREGA			,Nil}) 		    // Data de Entrega
		Aadd(aCabec, 	{"C5_ORIGEM"		,"PRT"			,Nil}) 		    // Origem do Pedido - Portal
		Aadd(aCabec, 	{"C5_VEND1"		,::LSTORCAMENTO:CABECALHO:VEND1 				,Nil})		    // Vendedor    
		                                                                                                                                           
		For i:=1 To Len(::LSTORCAMENTO:ITEM) 
		
			If ::LSTORCAMENTO:ITEM[i]:ITDEL == 0 	
			    aLinha  := {;
				{"C6_ITEM"   		,::LSTORCAMENTO:ITEM[i]:ITEM				    		,Nil},;			// Numero do Item no Pedido
				{"C6_PRODUTO"	,::LSTORCAMENTO:ITEM[i]:PRODUTO					,Nil},;			// Codigo do Produto
				{"C6_DESCRI"    	,::LSTORCAMENTO:ITEM[i]:DESCRI						,Nil},;			// Descricao do Produto
				{"C6_UM"    			,::LSTORCAMENTO:ITEM[i]:UM								,Nil},;			// Unidade de Medida Primar.
				{"C6_QTDVEN" 		,::LSTORCAMENTO:ITEM[i]:QTDVEN						,Nil},;	    	// Quantidade Vendida
				{"C6_PRCVEN" 	,::LSTORCAMENTO:ITEM[i]:PRCVEN						,Nil},;			// Preco Unitario Liquido
				{"C6_PRUNIT"  		,::LSTORCAMENTO:ITEM[i]:PRCUNIT						,Nil},;			// Preco Unitario Tabela
				{"C6_DESCONT"  	,::LSTORCAMENTO:ITEM[i]:DESCONT					,Nil},;			// Desconto do Item
				{"C6_VALDESC"  	,::LSTORCAMENTO:ITEM[i]:VALDESC					,Nil},;			// Valor do Desconto
				{"C6_TES"   			,::LSTORCAMENTO:ITEM[i]:TES	        					,Nil},;			// Tipo de Entrada/Saida do Item
				{"C6_CLI"    			,::LSTORCAMENTO:CABECALHO:CLIENTE			,Nil},; 			// Cliente
				{"C6_LOJA"     		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil},;			// Loja do Cliente     
				{"C6_ENTREG" 		,::LSTORCAMENTO:CABECALHO:ENTREGA			,Nil}}		 		// Data da Entrega  
				Aadd(aItens,aLinha)  
				
			EndIf     
					
		Next i    
		
	Else          
	
		If !Empty(cNum)
			Aadd(aCabec, {"CJ_NUM"  	  		,cNum															,Nil}) 		    // Numero do ORCAMENTO   
		EndIf
		Aadd(aCabec,	{"CJ_CLIENTE"		,cCodCli			,Nil}) 		  	// Codigo do cliente
		Aadd(aCabec,	{"CJ_LOJA"		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente
		Aadd(aCabec, 	{"CJ_CLIENT"		,::LSTORCAMENTO:CABECALHO:CLIENTE			,Nil}) 		  	// Codigo do cliente entrega
		Aadd(aCabec, 	{"CJ_LOJAENT"		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente entrega
		Aadd(aCabec, 	{"CJ_CONDPAG"	,::LSTORCAMENTO:CABECALHO:CONDPAG			,Nil}) 		  	// Codigo da condicao de pagamanto
		Aadd(aCabec, 	{"CJ_EMISSAO"	,::LSTORCAMENTO:CABECALHO:EMISSAO			,Nil})			// Data de emissao
		Aadd(aCabec, 	{"CJ_MOEDA"  		,1													  				,Nil}) 		    // Moeda
		Aadd(aCabec, 	{"CJ_TABELA" 		,::LSTORCAMENTO:CABECALHO:TABELA				,Nil}) 		    // Tabela de Preco
		Aadd(aCabec, 	{"CJ_DESC1" 		,::LSTORCAMENTO:CABECALHO:DESC1				,Nil}) 		    // Desconto 1
		Aadd(aCabec, 	{"CJ_DESC2" 		,::LSTORCAMENTO:CABECALHO:DESC2				,Nil}) 		    // Desconto 2
		Aadd(aCabec, 	{"CJ_DESC3" 		,::LSTORCAMENTO:CABECALHO:DESC3				,Nil}) 		    // Desconto 3
		Aadd(aCabec, 	{"CJ_DESC4" 		,::LSTORCAMENTO:CABECALHO:DESC4				,Nil}) 		    // Desconto 4
		Aadd(aCabec, 	{"CJ_DESCAV"		,::LSTORCAMENTO:CABECALHO:DESC5				,Nil}) 		    // Desconto 5
		Aadd(aCabec, 	{"CJ_TRANSP"		,::LSTORCAMENTO:CABECALHO:TRANSP			,Nil}) 		    // Transportadora
		Aadd(aCabec, 	{"CJ_ENTREGA"		,::LSTORCAMENTO:CABECALHO:ENTREGA			,Nil}) 		    // Data de Entrega
		Aadd(aCabec, 	{"CJ_VEND"		,::LSTORCAMENTO:CABECALHO:VEND1 				,Nil})		    // Vendedor    
		Aadd(aCabec, 	{"CJ_OBS"		,::LSTORCAMENTO:CABECALHO:OBS 				,Nil})		    // Observacao    
		                                                                                                                                           
		For i:=1 To Len(::LSTORCAMENTO:ITEM) 
		
			If nOpcao == 4 .And. ::LSTORCAMENTO:ITEM[i]:ITDEL == 1
				aLinha  := {;
				{"CK_ITEM"   		,::LSTORCAMENTO:ITEM[i]:ITEM				    		,Nil},;			// Numero do Item no ORCAMENTO
				{"CK_PRODUTO"	,::LSTORCAMENTO:ITEM[i]:PRODUTO					,Nil},;			// Codigo do Produto
				{"AUTDELETA","S",Nil} }     
				Aadd(aItens,aLinha)  
			
			ElseIf ::LSTORCAMENTO:ITEM[i]:ITDEL == 0 	
			    aLinha  := {;
				{"CK_ITEM"   		,::LSTORCAMENTO:ITEM[i]:ITEM				    		,Nil},;			// Numero do Item no ORCAMENTO
				{"CK_PRODUTO"	,::LSTORCAMENTO:ITEM[i]:PRODUTO					,Nil},;			// Codigo do Produto
				{"CK_DESCRI"    	,::LSTORCAMENTO:ITEM[i]:DESCRI						,Nil},;			// Descricao do Produto
				{"CK_UM"    			,::LSTORCAMENTO:ITEM[i]:UM								,Nil},;			// Unidade de Medida Primar.
				{"CK_QTDVEN" 		,::LSTORCAMENTO:ITEM[i]:QTDVEN						,Nil},;	    	// Quantidade Vendida
				{"CK_PRCVEN" 	,::LSTORCAMENTO:ITEM[i]:PRCVEN						,Nil},;			// Preco Unitario Liquido
				{"CK_PRUNIT"  		,::LSTORCAMENTO:ITEM[i]:PRCUNIT						,Nil},;			// Preco Unitario Tabela
				{"CK_DESCONT"  	,::LSTORCAMENTO:ITEM[i]:DESCONT					,Nil},;			// Desconto do Item
				{"CK_VALDESC"  	,::LSTORCAMENTO:ITEM[i]:VALDESC					,Nil},;			// Valor do Desconto
				{"CK_TES"   			,::LSTORCAMENTO:ITEM[i]:TES	        					,Nil},;			// Tipo de Entrada/Saida do Item
				{"CK_CLIENTE"    			,::LSTORCAMENTO:CABECALHO:CLIENTE			,Nil},; 			// Cliente
				{"CK_LOJA"     		,::LSTORCAMENTO:CABECALHO:LOJACLI				,Nil},;			// Loja do Cliente    
				{"CK_ENTREG" 		,::LSTORCAMENTO:CABECALHO:ENTREGA			,Nil}}		 		// Data da Entrega  
				Aadd(aItens,aLinha)  
				                                                                
			EndIf  
					
		Next i    
	
	EndIf
		
	Begin Transaction   
		             
		If ::TORCITA == "P"
			MATA410(aCabec,aItens,nOpcao)   
		Else
			MATA415(aCabec,aItens,nOpcao)      
		EndIf
		
		If lMsErroAuto   
			If Empty(cNum)   
				If ::TORCITA == "P"                                                        
					::MSG := "NO|Erro na efetivacao do Orcamento de Venda !!"
				Else
					::MSG := "NO|Erro na inclusao do Orcamento de Venda !!" 
				EndIf
			Else
				::MSG := "NO|Erro no Orcamento de Venda "+cNum+" !!"  
			EndIf 
			aErro := GetAutoGRLog()
			For nX := 1 To Len(aErro)  
				Conout(aErro[nX])				
			Next nX
			If ( __lSX8 )
				RollBackSX8()
			EndIf
			DisarmTransaction()
			break   
		Else   
			If Empty(cNum)
				If ::TORCITA == "P"
					cNum:=SC5->C5_NUM
				Else
					cNum:=SCJ->CJ_NUM
				EndIf
			EndIf      
			If ::TORCITA == "P" 
				::MSG := "OK|Orcamento efetivado. Pedido de Venda "+cNum+::MSG        
				dbSelectArea("SCJ")  
				dbSetOrder(1)
				dbSeek(xFilial("SCJ")+::LSTORCAMENTO:CABECALHO:NUMERO)
				RecLock("SCJ",.F.)
				SCJ->CJ_STATUS:="B"      
				MsUnlock()   
				dbSelectArea("SCK")
				dbSetOrder(1)
				MsSeek(xFilial("SCK")+::LSTORCAMENTO:CABECALHO:NUMERO)				
				While ( !Eof() .And. SCK->CK_FILIAL==xFilial("SCK")  .And. SCK->CK_NUM == ::LSTORCAMENTO:CABECALHO:NUMERO )
					RecLock("SCK",.F.)
					SCK->CK_NUMPV:=cNum     
					MsUnlock()   					
					dbSelectArea("SCK")
					dbSkip()
				EndDo	                
				For i:=1 to Len(aItens)  
					dbSelectArea("SC6")
					dbSetOrder(1)
					MsSeek(xFilial("SC6")+cNum+aItens[i,1,2])				
					RecLock("SC6",.F.)
					SC6->C6_NUMORC:=::LSTORCAMENTO:CABECALHO:NUMERO+aItens[i,1,2]     
					MsUnlock()   					
				Next i			
				// Grava observações do orçamento no pedido de venda
				RecLock("SC5",.F.)
	    		MSMM(SC5->C5_CODOBS,80,,AllTrim(::LSTORCAMENTO:CABECALHO:OBS),1,4,.t.,"SC5","C5_CODOBS")
	    		MsUnlock()        
			Else
				::MSG := "OK|Orcamento de Venda "+cNum+::MSG   
			EndIf
			If ( __lSX8 )
		  		ConfirmSX8()
			Endif
    	Endif          
   End Transaction  
   RestArea(aArea)
	
Return (.T.)

WSMETHOD GETORCAMENTO WSRECEIVE NUMORC WSSEND LSTORCAMENTO WSSERVICE ORCAMENTO
	
	dbSelectArea("SCJ")
	dbSetOrder(1)
	If dbSeek(xFilial("SCJ")+::NUMORC)
		::LSTORCAMENTO := WsClassNew("ORCAMENTOVIEW")   
		::LSTORCAMENTO:CABECALHO := WsClassNew("ORCCABECALHOVIEW")  
		::LSTORCAMENTO:CABECALHO:CLIENTE := SCJ->CJ_CLIENTE 
		::LSTORCAMENTO:CABECALHO:LOJACLI := SCJ->CJ_LOJA
		::LSTORCAMENTO:CABECALHO:NOMECLI := AllTrim(Posicione("SA1",1,xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,"A1_NOME"))
		::LSTORCAMENTO:CABECALHO:EMISSAO := SCJ->CJ_EMISSAO 
		::LSTORCAMENTO:CABECALHO:CONDPAG := SCJ->CJ_CONDPAG      
		::LSTORCAMENTO:CABECALHO:TABELA := SCJ->CJ_TABELA
		::LSTORCAMENTO:CABECALHO:DESC1 := SCJ->CJ_DESC1
		::LSTORCAMENTO:CABECALHO:DESC2 := SCJ->CJ_DESC2
		::LSTORCAMENTO:CABECALHO:DESC3 := SCJ->CJ_DESC3
		::LSTORCAMENTO:CABECALHO:DESC4 := SCJ->CJ_DESC4
		::LSTORCAMENTO:CABECALHO:DESC5 := SCJ->CJ_DESCAV 
		//::LSTORCAMENTO:CABECALHO:TPFRETE := SC5->C5_TPFRETE
		//::LSTORCAMENTO:CABECALHO:REDESP := SC5->C5_REDESP 
		::LSTORCAMENTO:CABECALHO:OBS := SCJ->CJ_OBS
		::LSTORCAMENTO:CABECALHO:TRANSP := SCJ->CJ_TRANSP
		::LSTORCAMENTO:CABECALHO:ENTREGA := SCJ->CJ_ENTREGA   
		::LSTORCAMENTO:CABECALHO:ORCREP := ALLTRIM(Posicione("SA3",1,xFilial("SA3")+SCJ->CJ_VEND,"A3_NOME")) + " (F: " + ALLTRIM(Posicione("SA3",1,xFilial("SA3")+SCJ->CJ_VEND,"A3_TEL")) + ")"
		dbSelectArea("SCK")
		dbSetOrder(1)
		dbSeek(xFilial("SCK")+::NUMORC)
		::LSTORCAMENTO:ITEM := {} 
        nX:=0             
        nTProd:=0
        nTORC:=0   
        nTIPI:=0
        While SCK->(!EOF()).And.SCK->CK_FILIAL==xFilial("SCK").And.SCK->CK_NUM==::NUMORC
			Aadd(::LSTORCAMENTO:ITEM,WsClassNew("ORCITEMVIEW"))
			nX++             
			::LSTORCAMENTO:ITEM[nX]:ITEM:=SCK->CK_ITEM 
			::LSTORCAMENTO:ITEM[nX]:PRODUTO:=SCK->CK_PRODUTO  
			::LSTORCAMENTO:ITEM[nX]:DESCRI:=SCK->CK_DESCRI
			::LSTORCAMENTO:ITEM[nX]:UM:=SCK->CK_UM 
			::LSTORCAMENTO:ITEM[nX]:QTDVEN:=SCK->CK_QTDVEN
			::LSTORCAMENTO:ITEM[nX]:PRCVEN:=SCK->CK_PRCVEN
			::LSTORCAMENTO:ITEM[nX]:PRCUNIT:=SCK->CK_PRUNIT
			::LSTORCAMENTO:ITEM[nX]:DESCONT:=SCK->CK_DESCONT
			::LSTORCAMENTO:ITEM[nX]:VALDESC:=SCK->CK_VALDESC
			::LSTORCAMENTO:ITEM[nX]:VALOR:=SCK->CK_VALOR  
			nTORC+=SCK->CK_VALOR  
			nTProd+=SCK->CK_PRUNIT * SCK->CK_QTDVEN       
			If Posicione("SF4",1,xFilial("SF4")+SCK->CK_TES,"F4_IPI") == "S"
			   nTIPI += (SCK->CK_QTDVEN * Round(SCK->CK_PRCVEN,4)) * (Posicione("SB1",1,xFilial("SB1")+SCK->CK_PRODUTO,"B1_IPI") )/100
			end if
	        ::LSTORCAMENTO:ITEM[nX]:TES:=SCK->CK_TES  
			::LSTORCAMENTO:ITEM[nX]:CF:=Posicione("SF4",1,xFilial("SF4")+SCK->CK_TES,"F4_CF") 
			::LSTORCAMENTO:ITEM[nX]:QE:=Posicione("SB1",1,xFilial("SB1")+SCK->CK_PRODUTO,"B1_QE")   
			::LSTORCAMENTO:ITEM[nX]:IPI:=Posicione("SB1",1,xFilial("SB1")+SCK->CK_PRODUTO,"B1_IPI")    
			::LSTORCAMENTO:ITEM[nX]:QTDENT:=0//SC6->C6_QTDENT
			SCK->(dbSkip())
		EndDo 
		::LSTORCAMENTO:CABECALHO:TOTPROD := nTProd    
		::LSTORCAMENTO:CABECALHO:TOTORC := nTORC    
		::LSTORCAMENTO:CABECALHO:TOTIPI := nTIPI 
		::LSTORCAMENTO:CABECALHO:TOTICM := SCJ->CJ_ICMRET
	EndIf    
	
Return (.T.)

WSMETHOD BRWORCAMENTO WSRECEIVE VEND,DATEDE,DATEATE,CLIDE,CLIATE,ORCDE,ORCATE,STORC  WSSEND BRWCABEC WSSERVICE ORCAMENTO 

    	cQuery	:= "SELECT CJ_NUM, CJ_CLIENTE, CJ_LOJA, A1_NOME, CJ_EMISSAO, 'PRT' CJ_ORIGEM, CJ_STATUS "   
    	cQuery	+= "FROM "+RetSqlName("SCJ")+" CJ, "+RetSqlName("SA1")+" A1 "
		cQuery	+= "WHERE "
		cQuery	+= "CJ_CLIENTE = A1_COD AND CJ_LOJA = A1_LOJA AND "
		cQuery	+= "CJ_FILIAL = '"+xFilial("SCJ")+"' AND "
		cQuery	+= "CJ_EMISSAO>='"+DtoS(::DATEDE)+"' AND "
		cQuery	+= "CJ_EMISSAO<='"+DtoS(::DATEATE)+"' AND "
		cQuery	+= "CJ_CLIENTE>='"+::CLIDE+"' AND "
		cQuery	+= "CJ_CLIENTE<='"+::CLIATE+"' AND "
		cQuery	+= "CJ_NUM>='"+::ORCDE+"' AND "
		cQuery	+= "CJ_NUM<='"+::ORCATE+"' AND "
		cQuery  += "CJ_VEND='"+::VEND+"' AND "  
		If ::STORC  <> "T"
			cQuery  += "CJ_STATUS='"+AllTrim(::STORC)+"' AND "
		EndIf 
		cQuery	+= "CJ.D_E_L_E_T_=' '  AND A1.D_E_L_E_T_=' ' "
		cQuery	+= "ORDER BY CJ.CJ_EMISSAO DESC, CJ.CJ_NUM DESC " 
		cQuery	:= ChangeQuery(cQuery)   
		If !Empty(Select("QRY"))
           dbSelectArea("QRY")
           dbCloseArea()
        EndIf
        TCQuery cQuery NEW ALIAS "QRY"  
        dbSelectArea("QRY")
        dbGotop() 
        ::BRWCABEC := {} 
        nX:=0  
        While QRY->(!EOF())
        	Aadd(::BRWCABEC,WsClassNew("ORCCABECALHOVIEW"))
			nX++
			::BRWCABEC[nX]:NUMERO:=QRY->CJ_NUM  
        	::BRWCABEC[nX]:CLIENTE:=QRY->CJ_CLIENTE
        	::BRWCABEC[nX]:LOJACLI:=QRY->CJ_LOJA
        	::BRWCABEC[nX]:NOMECLI:=QRY->A1_NOME
        	::BRWCABEC[nX]:EMISSAO:=STOD(QRY->CJ_EMISSAO)    
        	cStatus:="A" 
        	cEdita:="E"
        	If QRY->CJ_STATUS=="B"  .OR. QRY->CJ_STATUS=="C"
        		cEdita:="V"
        		cStatus:=Alltrim(QRY->CJ_STATUS)
        	EndIf               
        	If QRY->CJ_ORIGEM $ 'TMK|FAT' 
        		cEdita:="V"
        	EndIf  
        	::BRWCABEC[nX]:SITUACAO:=cEdita+"|"+cStatus   
        	::BRWCABEC[nX]:ORIGEM:=QRY->CJ_ORIGEM    
        	QRY->(dbSkip())
        EndDo
	
Return (.T.) 

WSMETHOD ENVIAORCAMENTO WSRECEIVE NUMORC, MSG WSSEND WsNull WSSERVICE ORCAMENTO 

	U_VED132P(::NUMORC, ::MSG)

Return (.T.) 


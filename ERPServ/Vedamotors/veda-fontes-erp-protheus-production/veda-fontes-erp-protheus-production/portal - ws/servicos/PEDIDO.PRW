#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  PEDIDO
	WSDATA BRWCABEC 	AS ARRAY OF CABECALHOVIEW      
	WSDATA LSTPEDIDO	AS PEDIDOVIEW
	WSDATA NUMPED		AS STRING
	WSDATA VEND			AS STRING
	WSDATA DATEDE  		AS DATE
	WSDATA DATEATE  		AS DATE  
	WSDATA CLIDE			AS STRING
	WSDATA CLIATE			AS STRING
	WSDATA PEDDE			AS STRING
	WSDATA PEDATE		AS STRING
	WSDATA STPED			AS STRING
	WSDATA TPEDITA		AS STRING
	WSDATA MSG				AS STRING
	WSDATA WsNull  			AS STRING OPTIONAL
	WSMETHOD BRWPEDIDO 	     
	WSMETHOD GETPEDIDO   
	WSMETHOD EDITAPEDIDO 
	WSMETHOD ENVIAPEDIDO
ENDWSSERVICE    

WSSTRUCT CABECALHOVIEW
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
	WSDATA PEDREP	AS STRING OPTIONAL
	WSDATA TOTPROD		AS FLOAT  OPTIONAL   
	WSDATA TOTPED		AS FLOAT  OPTIONAL   
	WSDATA TOTIPI		AS FLOAT  OPTIONAL  
	WSDATA TOTICM		AS FLOAT  OPTIONAL
ENDWSSTRUCT  

WSSTRUCT ITEMVIEW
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

WSSTRUCT PEDIDOVIEW
	WSDATA CABECALHO	AS CABECALHOVIEW
	WSDATA ITEM   			AS ARRAY OF ITEMVIEW 
ENDWSSTRUCT       

WSMETHOD EDITAPEDIDO WSRECEIVE TPEDITA, LSTPEDIDO WSSEND MSG WSSERVICE PEDIDO       
    
	Local aArea		:= GetArea()
	Local aCabec := {}
	Local aItens := {} 	
	Local i,nx
	Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T. 
	
	nOpcao:=0
	
	Do Case 
		Case ::TPEDITA == "A"           
			cNum:=::LSTPEDIDO:CABECALHO:NUMERO
			::MSG := " alterado com sucesso !!" 
			nOpcao:=4 
			//Realiza validacao para ter certeza que itens do pedido nao foram liberados
			If bLibera(cNum)
				::MSG := "NO|Erro no Pedido de Venda "+cNum+" !!. Pedido possui itens liberados !!" 
				Return (.T.)
			EndIf
		Case ::TPEDITA == "R"   
			cNum:=::LSTPEDIDO:CABECALHO:NUMERO
			::MSG := " excluido com sucesso !!"  
			nOpcao:=5
		Case ::TPEDITA == "I"                  
			cNum:=Space(6)
			::MSG := " incluido com sucesso !!"     
			nOpcao:=3			
	EndCase	    
	
	cCodCli:=AllTrim(::LSTPEDIDO:CABECALHO:CLIENTE)
	cCodCli:=IIf(Len(cCodCli)==5,cCodCli+Space(1),cCodCli)
	
	If !Empty(cNum)
		Aadd(aCabec, {"C5_NUM"  	  		,cNum															,Nil}) 		    // Numero do pedido   
	EndIf
	Aadd(aCabec,	{"C5_TIPO"   			, "N"																,Nil}) 		    // Tipo de pedido
	Aadd(aCabec,	{"C5_CLIENTE"		,cCodCli			,Nil}) 		  	// Codigo do cliente
	Aadd(aCabec,	{"C5_LOJACLI"		,::LSTPEDIDO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente
	Aadd(aCabec, 	{"C5_CLIENT"		,::LSTPEDIDO:CABECALHO:CLIENTE			,Nil}) 		  	// Codigo do cliente entrega
	Aadd(aCabec, 	{"C5_LOJAENT"		,::LSTPEDIDO:CABECALHO:LOJACLI				,Nil}) 		  	// Loja do cliente entrega
	Aadd(aCabec, 	{"C5_TIPOCLI"		,Posicione("SA1",1,xFilial("SA1")+cCodCli+AllTrim(::LSTPEDIDO:CABECALHO:LOJACLI),"A1_TIPO")				,Nil}) 		  	// Tipo cliente
	Aadd(aCabec, 	{"C5_CONDPAG"	,::LSTPEDIDO:CABECALHO:CONDPAG			,Nil}) 		  	// Codigo da condicao de pagamanto
	Aadd(aCabec, 	{"C5_EMISSAO"	,::LSTPEDIDO:CABECALHO:EMISSAO			,Nil})			// Data de emissao
	Aadd(aCabec, 	{"C5_MOEDA"  		,1													  				,Nil}) 		    // Moeda
	Aadd(aCabec, 	{"C5_TABELA" 		,::LSTPEDIDO:CABECALHO:TABELA				,Nil}) 		    // Tabela de Preco
	Aadd(aCabec, 	{"C5_DESC1" 		,::LSTPEDIDO:CABECALHO:DESC1				,Nil}) 		    // Desconto 1
	Aadd(aCabec, 	{"C5_DESC2" 		,::LSTPEDIDO:CABECALHO:DESC2				,Nil}) 		    // Desconto 2
	Aadd(aCabec, 	{"C5_DESC3" 		,::LSTPEDIDO:CABECALHO:DESC3				,Nil}) 		    // Desconto 3
	Aadd(aCabec, 	{"C5_DESC4" 		,::LSTPEDIDO:CABECALHO:DESC4				,Nil}) 		    // Desconto 4
	Aadd(aCabec, 	{"C5_DESCAV"		,::LSTPEDIDO:CABECALHO:DESC5				,Nil}) 		    // Desconto 5
	Aadd(aCabec, 	{"C5_TPFRETE"	,::LSTPEDIDO:CABECALHO:TPFRETE			,Nil}) 		    // Tipo de Frete
	Aadd(aCabec, 	{"C5_TRANSP"		,::LSTPEDIDO:CABECALHO:TRANSP			,Nil}) 		    // Transportadora
	Aadd(aCabec, 	{"C5_REDESP"		,::LSTPEDIDO:CABECALHO:REDESP			,Nil}) 		    // Redespacho
	Aadd(aCabec, 	{"C5_ENTREG"		,::LSTPEDIDO:CABECALHO:ENTREGA			,Nil}) 		    // Data de Entrega
	Aadd(aCabec, 	{"C5_ORIGEM"		,"PRT"			,Nil}) 		    // Origem do Pedido - Portal
	Aadd(aCabec, 	{"C5_VEND1"		,::LSTPEDIDO:CABECALHO:VEND1 				,Nil})		    // Vendedor    
	                                                                                                                                           
	For i:=1 To Len(::LSTPEDIDO:ITEM) 
	
		If nOpcao == 4 .And. ::LSTPEDIDO:ITEM[i]:ITDEL == 1
			aLinha  := {;
			{"C6_ITEM"   		,::LSTPEDIDO:ITEM[i]:ITEM				    		,Nil},;			// Numero do Item no Pedido
			{"C6_PRODUTO"	,::LSTPEDIDO:ITEM[i]:PRODUTO					,Nil},;			// Codigo do Produto
			{"AUTDELETA","S",Nil} }     
			Aadd(aItens,aLinha)  
		
		ElseIf ::LSTPEDIDO:ITEM[i]:ITDEL == 0 	
		    aLinha  := {;
			{"C6_ITEM"   		,::LSTPEDIDO:ITEM[i]:ITEM				    		,Nil},;			// Numero do Item no Pedido
			{"C6_PRODUTO"	,::LSTPEDIDO:ITEM[i]:PRODUTO					,Nil},;			// Codigo do Produto
			{"C6_DESCRI"    	,::LSTPEDIDO:ITEM[i]:DESCRI						,Nil},;			// Descricao do Produto
			{"C6_UM"    			,::LSTPEDIDO:ITEM[i]:UM								,Nil},;			// Unidade de Medida Primar.
			{"C6_QTDVEN" 		,::LSTPEDIDO:ITEM[i]:QTDVEN						,Nil},;	    	// Quantidade Vendida
			{"C6_PRCVEN" 	,::LSTPEDIDO:ITEM[i]:PRCVEN						,Nil},;			// Preco Unitario Liquido
			{"C6_PRUNIT"  		,::LSTPEDIDO:ITEM[i]:PRCUNIT						,Nil},;			// Preco Unitario Tabela
			{"C6_DESCONT"  	,::LSTPEDIDO:ITEM[i]:DESCONT					,Nil},;			// Desconto do Item
			{"C6_VALDESC"  	,::LSTPEDIDO:ITEM[i]:VALDESC					,Nil},;			// Valor do Desconto
			{"C6_TES"   			,::LSTPEDIDO:ITEM[i]:TES	        					,Nil},;			// Tipo de Entrada/Saida do Item
			{"C6_CLI"    			,::LSTPEDIDO:CABECALHO:CLIENTE			,Nil},; 			// Cliente
			{"C6_LOJA"     		,::LSTPEDIDO:CABECALHO:LOJACLI				,Nil},;			// Loja do Cliente
			{"C6_ENTREG" 		,::LSTPEDIDO:CABECALHO:ENTREGA			,Nil}}		 		// Data da Entrega  
			Aadd(aItens,aLinha)  
			
		EndIf     
		
				
	Next i    
	
	Begin Transaction   
		
		MATA410(aCabec,aItens,nOpcao)   
		
		If lMsErroAuto   
			If Empty(cNum)    
				::MSG := "NO|Erro na inclusao do Pedido de Venda !!"
			Else
				::MSG := "NO|Erro no Pedido de Venda "+cNum+" !!"  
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
				cNum:=SC5->C5_NUM
			EndIf  
			If ::TPEDITA <> "R"  
				RecLock("SC5",.F.)
	    		MSMM(SC5->C5_CODOBS,80,,AllTrim(::LSTPEDIDO:CABECALHO:OBS),1,4,.t.,"SC5","C5_CODOBS")
	    		MsUnlock()        
	   		Else
	   			dbSelectArea("SCK")
	   			dbSetOrder(6)
	   			If dbSeek(xFilial("SCK")+cNum)   
	   				dbSelectArea("SCJ")
	   				dbSetOrder(1)
	   				If dbSeek(xFilial("SCJ")+SCK->CK_NUM)
	   					RecLock("SCJ",.F.)
	    				SCJ->CJ_STATUS := "A"
	    				MsUnlock()  
	   				EndIf
	   				cQry:="UPDATE "+RetSqlName("SCK")+" SET CK_NUMPV = '' WHERE CK_FILIAL = '" +xFilial("SCK")+ "' AND D_E_L_E_T_  = ' ' AND CK_NUMPV = '"+cNum+"' "
	   				TCSQLEXEC(cQry)	
	   			EndIf
	    	EndIf  
			::MSG := "OK|Pedido de Venda "+cNum+::MSG
			If ( __lSX8 )
		  		ConfirmSX8()
			Endif
    	Endif          
   End Transaction  
   RestArea(aArea)
	
Return (.T.)

WSMETHOD GETPEDIDO WSRECEIVE NUMPED WSSEND LSTPEDIDO WSSERVICE PEDIDO
	
	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek(xFilial("SC5")+::NUMPED)
		::LSTPEDIDO := WsClassNew("PEDIDOVIEW")   
		::LSTPEDIDO:CABECALHO := WsClassNew("CABECALHOVIEW")  
		::LSTPEDIDO:CABECALHO:CLIENTE := SC5->C5_CLIENTE 
		::LSTPEDIDO:CABECALHO:LOJACLI := SC5->C5_LOJACLI
		::LSTPEDIDO:CABECALHO:NOMECLI := AllTrim(Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A1_NOME"))
		::LSTPEDIDO:CABECALHO:EMISSAO := SC5->C5_EMISSAO 
		::LSTPEDIDO:CABECALHO:CONDPAG := SC5->C5_CONDPAG      
		::LSTPEDIDO:CABECALHO:TABELA := SC5->C5_TABELA
		::LSTPEDIDO:CABECALHO:DESC1 := SC5->C5_DESC1
		::LSTPEDIDO:CABECALHO:DESC2 := SC5->C5_DESC2
		::LSTPEDIDO:CABECALHO:DESC3 := SC5->C5_DESC3
		::LSTPEDIDO:CABECALHO:DESC4 := SC5->C5_DESC4
		::LSTPEDIDO:CABECALHO:DESC5 := SC5->C5_DESCAV 
		::LSTPEDIDO:CABECALHO:TPFRETE := SC5->C5_TPFRETE
		::LSTPEDIDO:CABECALHO:REDESP := SC5->C5_REDESP 
		::LSTPEDIDO:CABECALHO:OBS := MSMM(SC5->C5_CODOBS,80)
		::LSTPEDIDO:CABECALHO:TRANSP := SC5->C5_TRANSP
		::LSTPEDIDO:CABECALHO:ENTREGA := SC5->C5_ENTREG   
		::LSTPEDIDO:CABECALHO:PEDREP := ALLTRIM(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_NOME")) + " (F: " + ALLTRIM(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_TEL")) + ")"
		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek(xFilial("SC6")+::NUMPED)
		::LSTPEDIDO:ITEM := {} 
        nX:=0             
        nTProd:=0
        nTPed:=0   
        nTIPI:=0
        While SC6->(!EOF()).And.SC6->C6_FILIAL==xFilial("SC6").And.SC6->C6_NUM==::NUMPED
			Aadd(::LSTPEDIDO:ITEM,WsClassNew("ITEMVIEW"))
			nX++             
			::LSTPEDIDO:ITEM[nX]:ITEM:=SC6->C6_ITEM 
			::LSTPEDIDO:ITEM[nX]:PRODUTO:=SC6->C6_PRODUTO  
			::LSTPEDIDO:ITEM[nX]:DESCRI:=SC6->C6_DESCRI
			::LSTPEDIDO:ITEM[nX]:UM:=SC6->C6_UM 
			::LSTPEDIDO:ITEM[nX]:QTDVEN:=SC6->C6_QTDVEN
			::LSTPEDIDO:ITEM[nX]:PRCVEN:=SC6->C6_PRCVEN
			::LSTPEDIDO:ITEM[nX]:PRCUNIT:=SC6->C6_PRUNIT
			::LSTPEDIDO:ITEM[nX]:DESCONT:=SC6->C6_DESCONT
			::LSTPEDIDO:ITEM[nX]:VALDESC:=SC6->C6_VALDESC
			::LSTPEDIDO:ITEM[nX]:VALOR:=SC6->C6_VALOR  
			nTPed+=SC6->C6_VALOR  
			nTProd+=SC6->C6_PRUNIT * SC6->C6_QTDVEN       
			If Posicione("SF4",1,xFilial("SF4")+SC6->C6_TES,"F4_IPI") == "S"
			   nTIPI += (SC6->C6_QTDVEN * Round(SC6->C6_PRCVEN,4)) * (Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_IPI") )/100
			end if
	        ::LSTPEDIDO:ITEM[nX]:TES:=SC6->C6_TES  
			::LSTPEDIDO:ITEM[nX]:CF:=SC6->C6_CF
			::LSTPEDIDO:ITEM[nX]:QE:=Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_QE")   
			::LSTPEDIDO:ITEM[nX]:IPI:=Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_IPI")    
			cQtdE:=SC6->C6_QTDENT
			If !Empty(SC6->C6_BLQ) 
				cQtdE:=SC6->C6_QTDVEN
			EndIf  
			::LSTPEDIDO:ITEM[nX]:QTDENT:=cQtdE
			SC6->(dbSkip())
		EndDo 
		::LSTPEDIDO:CABECALHO:TOTPROD := nTProd    
		::LSTPEDIDO:CABECALHO:TOTPED := nTPed    
		::LSTPEDIDO:CABECALHO:TOTIPI := nTIPI 
		::LSTPEDIDO:CABECALHO:TOTICM := SC5->C5_ICMRET
	EndIf    
	
Return (.T.)

WSMETHOD BRWPEDIDO WSRECEIVE VEND,DATEDE,DATEATE,CLIDE,CLIATE,PEDDE,PEDATE,STPED  WSSEND BRWCABEC WSSERVICE PEDIDO 

    	cQuery	:= "SELECT C5_NUM, C5_CLIENTE, C5_LOJACLI, A1_NOME, C5_EMISSAO, C5_NOTA, C5_ORIGEM, "   
    	cQuery 	+= "(SELECT COUNT(*) FROM "+RetSqlName("SC9")+" WHERE C9_PEDIDO = C5_NUM AND C5_FILIAL = C9_FILIAL AND D_E_L_E_T_ <> '*') LIB, "
    	cQuery  += "(SELECT COUNT(*) FROM "+RetSqlName("SC6")+" WHERE C5_FILIAL = C6_FILIAL AND C6_NUM = C5_NUM AND C6_BLQ='' AND C6_QTDENT > 0 AND D_E_L_E_T_ <> '*') ST "
		cQuery	+= "FROM "+RetSqlName("SC5")+" C5, "+RetSqlName("SA1")+" A1 "
		cQuery	+= "WHERE "
		cQuery	+= "C5_CLIENTE = A1_COD AND C5_LOJACLI = A1_LOJA AND "
		cQuery	+= "C5_FILIAL = '"+xFilial("SC5")+"' AND "
		cQuery	+= "C5_EMISSAO>='"+DtoS(::DATEDE)+"' AND "
		cQuery	+= "C5_EMISSAO<='"+DtoS(::DATEATE)+"' AND "
		cQuery	+= "C5_CLIENTE>='"+::CLIDE+"' AND "
		cQuery	+= "C5_CLIENTE<='"+::CLIATE+"' AND "
		cQuery	+= "C5_NUM>='"+::PEDDE+"' AND "
		cQuery	+= "C5_NUM<='"+::PEDATE+"' AND "
		cQuery  += "C5_VEND1='"+::VEND+"' AND "  
		If ::STPED = "A"
			cQuery  += "C5_NOTA='' AND (SELECT COUNT(*) FROM "+RetSqlName("SC6")+" WHERE C5_FILIAL = C6_FILIAL AND C6_BLQ='' AND C6_NUM = C5_NUM AND C6_QTDENT > 0 AND D_E_L_E_T_ <> '*') = 0 AND "
		EndIf 
		If ::STPED = "F"
			cQuery  += "C5_NOTA<>'' AND "
		EndIf  
		If ::STPED = "P"
			cQuery  += "C5_NOTA = '' AND (SELECT COUNT(*) FROM "+RetSqlName("SC6")+" WHERE C5_FILIAL = C6_FILIAL AND C6_BLQ='' AND C6_NUM = C5_NUM AND C6_QTDENT > 0 AND D_E_L_E_T_ <> '*') > 0 AND "
		EndIf
		cQuery	+= "C5.D_E_L_E_T_=' '  AND A1.D_E_L_E_T_=' ' "
		cQuery	+= "ORDER BY C5.C5_EMISSAO DESC, C5.C5_NUM DESC " 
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
        	Aadd(::BRWCABEC,WsClassNew("CABECALHOVIEW"))
			nX++
			::BRWCABEC[nX]:NUMERO:=QRY->C5_NUM  
        	::BRWCABEC[nX]:CLIENTE:=QRY->C5_CLIENTE
        	::BRWCABEC[nX]:LOJACLI:=QRY->C5_LOJACLI
        	::BRWCABEC[nX]:NOMECLI:=QRY->A1_NOME
        	::BRWCABEC[nX]:EMISSAO:=STOD(QRY->C5_EMISSAO)    
        	cStatus:="A" 
        	cEdita:="E"
        	If !Empty(QRY->C5_NOTA)
        		cEdita:="V"
        		cStatus:="F"
        	EndIf               
        	If QRY->C5_ORIGEM $ 'TMK|FAT' 
        		cEdita:="V"
        	EndIf  
        	If QRY->ST > 0 .And. Empty(QRY->C5_NOTA)
        		cEdita:="V" 
        		cStatus:="P"
        	EndIf         
        	If QRY->LIB > 0
        		cEdita:="V"	
        	EndIf
        	::BRWCABEC[nX]:SITUACAO:=cEdita+"|"+cStatus   
        	::BRWCABEC[nX]:ORIGEM:=QRY->C5_ORIGEM    
        	QRY->(dbSkip())
        EndDo
	
Return (.T.) 

WSMETHOD ENVIAPEDIDO WSRECEIVE NUMPED, MSG WSSEND WsNull WSSERVICE PEDIDO 

	U_VED125P(::NUMPED, ::MSG)

Return (.T.) 

Static Function bLibera(cNum)  

	bRet := .F.  
	cQuery 	:= "SELECT COUNT(*) LIB FROM "+RetSqlName("SC9")+" WHERE C9_PEDIDO = '"+cNum+"' AND C9_FILIAL = '"+xFilial("SC9")+"' AND D_E_L_E_T_ <> '*' "
   	cQuery	:= ChangeQuery(cQuery)   
	If !Empty(Select("QRY"))
    	dbSelectArea("QRY")
        dbCloseArea()
 	EndIf
    TCQuery cQuery NEW ALIAS "QRY"  
    dbSelectArea("QRY")
    dbGotop() 
    If QRY->LIB > 0
    	bRet := .T.
    EndIf

Return bRet 
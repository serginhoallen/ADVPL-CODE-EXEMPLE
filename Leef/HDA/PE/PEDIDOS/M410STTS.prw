#Include 'Protheus.ch'

/*/{Protheus.doc} M410STTS
Ponto de entrada para definição do status do pedido de venda de acordo com os itens e a politica de descontos.
@type function
@author Everson da Costa Almeida
@since 30/08/2016
@version 1.0
@return nil, nulo
@see M410LIOK
/*/

User Function M410STTS()
	Local aArea := GetArea()
	Local aAreaSC5 := SC5->(GetArea())
	Local cNumero := SC5->C5_NUM
	Local cStatus := "1" // 1=Liberado 2=BLoqueado 3=Recusado 4=Aprovado
	Local lSair :=  .F.
	Local lLibAuto := .T. // Indicia se sera ou nao gerada a funçao de liberação do pedido
	
	dbSelectArea("SC6")
	SC6->(dbSetOrder(1))
	
	// Grava o total do pedido no campo C5_HVALFAT
	RecLock("SC5",.F.)	
	If Empty(SC5->C5_HNOME) .Or. Empty(SC5->C5_HCGC)
		SC5->C5_HNOME := Iif(SC5->C5_TIPO $ 'B,D',Posicione("SA2",1,xFilial("SA2") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A2_NOME"), Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A1_NOME"))
		SC5->C5_HCGC  := Iif(SC5->C5_TIPO $ 'B,D',Posicione("SA2",1,xFilial("SA2") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A2_CGC") , Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI,"A1_CGC"))
	EndIf		
	SC5->C5_HVALFAT :=  U_fTotPed()	// fTotPed() 20190426
		
	// Forca a gravacao do Representante e Gestor
	If Empty(SC5->C5_VEND1) .And. !SC5->C5_TIPO $ 'B,D'
		SC5->C5_VEND1 := Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A1_VEND")
	EndIf	
	If Empty(SC5->C5_VEND2)
		SC5->C5_VEND2 := Posicione("SA1",1,xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A1_HVEND2")
	EndIf
	
	MsUnlock()
	
	If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cNumero  .And. !lSair					
			
			// Se o item estiver Recusado, grava "Recusado" no cabecalho e sai da rotina
			If SC6->C6_XSTATUS == "3" 
				cStatus := SC6->C6_XSTATUS
				RecLock("SC5", .F.)	
				SC5->C5_XSTATU := cStatus	
				SC5->( MsUnlock() )
				lSair := .T.
			ElseIf SC6->C6_XSTATUS == "2"
				cStatus := SC6->C6_XSTATUS
				RecLock("SC5", .F.)	
				SC5->C5_XSTATU := cStatus	
				SC5->( MsUnlock() )
			ElseIf SC6->C6_XSTATUS == "4" .And. ! cStatus $ "2,3" // Aprovado
				cStatus := SC6->C6_XSTATUS
				RecLock("SC5", .F.)	
				SC5->C5_XSTATU := cStatus	
				SC5->( MsUnlock() )
			ElseIf SC6->C6_XSTATUS == "1" .And. cStatus == "1" // Liberado
				cStatus := SC6->C6_XSTATUS
				RecLock("SC5", .F.)	
				SC5->C5_XSTATU := cStatus	
				SC5->( MsUnlock() )	
			EndIf						

			SC6->(dbSkip())		
		EndDo			
	Endif	
		
	If SC6->( MsSeek( xFilial( "SC6" ) + cNumero ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + cNumero				
			RecLock("SC6", .F.)				
			// atualiza campo 	C6_HCTRPED					
			SC6->C6_HCTRPED := SC5->C5_HCTRPED	
					
			SC6->C6_HVALDES := SC6->C6_VALDESC 
			SC6->C6_HDESCON := SC6->C6_DESCONT			
			SC6->C6_PRUNIT := SC6->C6_PRCVEN
			
			// Gera os descontos para planilha ficar correta
			// esses valores são restaurados no PE M410GET
			SC6->C6_VALDESC := 0
			SC6->C6_DESCONT := 0
			
			// Se estiver maior que 0 significa que já existe qtd liberada
			// então não sera necessario fazer a liberação automatica
			// isso foi necessario para ser possível faturar pedidos parciais
			If SC6->C6_QTDEMP > 0 
				lLibAuto := .F.
			EndIf	  
			
			SC6->C6_ENTREG := M->C5_FECENT
										
			SC6->( MsUnlock() )										
			SC6->( dbSkip() )		
		EndDo			
	EndIf
	
	If ! Empty(SC5->C5_HORDEST) //:= SC5->C5_NUM
		cNumPed := SC5->C5_NUM
		SC5->(dbSetOrder(1))
		If SC5->(dbSeek(xFilial("SC5") + SC5->C5_HORDEST))
			RecLock("SC5",.F.)
			SC5->C5_HORDEST := cNumPed
			MsUnlock()
			RestArea( aAreaSC5 )
		EndIf				
	EndIf 
	
	// Faz a Liberação do pedido de venda
	If lLibAuto
		//alert("Liberou geral")
		aPvlNfs := {}	
		aBloqueio := {}
		//Ma410LbNfs(2,@aPvlNfs,@aBloqueio)
	EndIf
	
	//-- Chama rotina que ajusta os valores das comissões geradas pelo PE F440COM, quando houver adiantamentos, tabela FIE.
	// U_FB110FAT()	
			
	RestArea(aArea)
	RestArea(aAreaSC5)

Return

// Função que calcula o valor total do pedido de venda 'MaFisRet'
//Static Function fTotPed()
USER Function fTotPed()
	Local nTotPed := 0
	Local aTransp := {"",""}
	Local nCont := 1			
	
	SA4->(dbSetOrder(1))
	If SA4->(dbSeek(xFilial("SA4")+SC5->C5_TRANSP))
		aTransp[01] := SA4->A4_EST
		aTransp[02] := Iif(SA4->(FieldPos("A4_TPTRANS")) > 0,SA4->A4_TPTRANS,"")
	Endif
	
	MaFisIni(Iif(Empty(SC5->C5_CLIENT),SC5->C5_CLIENTE,SC5->C5_CLIENT),;
			SC5->C5_LOJAENT,;
			IIf(SC5->C5_TIPO$'DB',"F","C"),;
			SC5->C5_TIPO,;
			SC5->C5_TIPOCLI,;
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			"MATA461",; 
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			aTransp)	
								
	If SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
		While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM	
				
		   MaFisAdd(SC6->C6_PRODUTO,;   	// 1-Codigo do Produto ( Obrigatorio )
					SC6->C6_TES,;	   	// 2-Codigo do TES ( Opcional )
		 			SC6->C6_QTDENT,;  	// 3-Quantidade ( Obrigatorio )
					SC6->C6_PRUNIT,;	// 4-Preco Unitario ( Obrigatorio )
					0,; 				// 5-Valor do Desconto ( Opcional )
					"",;	   					// 6-Numero da NF Original ( Devolucao/Benef )
					"",;						// 7-Serie da NF Original ( Devolucao/Benef )
					0,;					// 8-RecNo da NF Original no arq SD1/SD2
					0,;							// 9-Valor do Frete do Item ( Opcional )
					0,;							// 10-Valor da Despesa do item ( Opcional )
					0,;							// 11-Valor do Seguro do item ( Opcional )
					0,;							// 12-Valor do Frete Autonomo ( Opcional )
					SC6->C6_VALOR,;					// 13-Valor da Mercadoria ( Obrigatorio )
					0,;							// 14-Valor da Embalagem ( Opiconal )
			   		,,,,,,,,,;                	// 15,16,17,18,19,20,21,22 e 23
					SC6->C6_LOTECTL,;	// 24-Lote Produto
					SC6->C6_NUMLOTE)	// 25-Sub-Lote Produto
					
			nCont++
			SC6->( dbSkip() )		
		EndDo
	EndIf		
		
	nTotPed := MaFisRet(,"NF_TOTAL")
	
	MaFisEnd()
Return nTotPed

// Atualiza campo C5_HVALFAT = total do pedido de venda.
User Function fAtuTotC5()
	Local aArea := GetArea()
	Local cQry := ""
	Local aPeds := {}
	Local nI

	cQry += " SELECT C5_NUM FROM "+ RetSQLName("SC5") +" SC5 "
	cQry += " WHERE SC5.D_E_L_E_T_ = '' "
	cQry += " AND C5_FILIAL = "+ xFilial("SC5") +" "
	cQry += " AND C5_HVALFAT = 0 "
	
	aPeds := U_Qry2Array(cQry)
	
	SC5->(dbSetOrder(1))
	
	For nI := 1 To Len(aPeds)
		If SC5->(dbSeek( xFilial("SC5")+ aPeds[nI,1] ))
			RecLock("SC5",.F.)	
			SC5->C5_HVALFAT := U_fTotPed()	// fTotPed()	20190426	
			MsUnlock()
		EndIf
	Next nI		
	
	RestArea(aArea)
Return



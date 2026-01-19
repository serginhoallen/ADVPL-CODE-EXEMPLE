#Include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA410    ºAutor  ³Marcelo Tarasconi   º Data ³  24/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para forcar execucao do botao descontos   º±±
±±º          ³ adcional no pe_A410CONS                                    º±±
±±º          ³ Ponto de Entrada para para validar:                        º±±
±±º			   1) Não permitir pedido com valor menor do que XXX reais    º±±
±±º			   2) Não permitir pedido com valor menor do que XXX reais    º±±
±±º			      para frete CIF                                          º±±
±±º			   3) Valor duplicata não pode ser menor que XXX reais        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - JackWal                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTA410()

Local aAreaAtu  := GetArea()
Local aAreaSB1  := SB1->(GetArea())
//Local aAreaZ01  := Z01->(GetArea())
Local aAreaSF4  := SF4->(GetArea())
Local nDesc     := 0
Local nDesc2    := 0
Local lReturn   := .t.
Local nTot      := 0 
Local nTotIpi   := 0 
//Local nPedMin   := //GetMv("ES_PEDMIN")//Pedido Minimo
//Local nPedMinC  := //GetMv("ES_PEDMIC")//Pedido Minimo para frete CIF
//Local nValDup   := //GetMv("ES_VALDUP")//Valor Minimo para duplicatas
Local cCondicao := M->C5_CONDPAG
Local nPValor	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_VALOR' } )
Local nPCodPro	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_PRODUTO' } )
Local nPPreco	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_PRCVEN' } )
Local nPQuant	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_QTDVEN' } )
Local nPPTab	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_PRUNIT' } )
Local nTes  	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_TES' } )
//Local cEst      := //GetMv('MV_ESTADO')
//Local cNorte    := //GetMv('MV_NORTE')
Local lGerFin   := .F.


//QUERY PARA PEGAR A REGRA DE DESCONTO
//SO PODE PEGAR UMA UNICA REGRA, SENAO TEM INCONSISTENCIA DE CADASTRO
//cQuery := "SELECT Z01_FILIAL, Z01_CONDPA, Z01_CLASFI, Z01_DATDE, Z01_DATATE, Z01_DE, Z01_ATE,"
//cQuery += " Z01_DESCCO, Z01_DESCO7, Z01_DESC12, Z01_DESC, Z01_DESC7, Z01_DES12"
//cQuery += " FROM "+RetSqlName("Z01")+" Z01 " 
//cQuery += " WHERE "
//cQuery += " Z01_FILIAL  = '" + xFilial("Z01") +"'"
//cQuery += " AND Z01_DATDE <= '" + DTOS(M->C5_EMISSAO) +"'"
//cQuery += " AND Z01_DATATE >= '" + DTOS(M->C5_EMISSAO) +"'"
//cQuery += " AND Z01_CONDPA = '" + M->C5_CONDPAG +"'"
//cQuery += " AND Z01_CLASFI = '" + SA1->A1_CLASCLI +"'"
//cQuery += " AND Z01.D_E_L_E_T_ = ' ' "
//cQuery := ChangeQuery(cQuery)

//dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"Z01TEMP",.f.,.t.)
//TcSetField("Z01TEMP","Z01_DATDE","D",8,0)
//TcSetField("Z01TEMP","Z01_DATATE","D",8,0)

//dbSelectarea("Z01TEMP")
//dbgoTop()

//If !M->C5_TIPO $ 'CIPDB'//SE O TIPO FOR NORMAL

	//dbSelectArea('SF4')
    //dbSetOrder(1)
   	//dbSeek(xFilial('SF4') + M->C5_CONDPAG,.F.)

	//VALIDACAO PARA NAO PERMITIR DAR UM DESCONTO ADICIONAL MAIOR QUE UM DETERMINADO VALOR
	//If !SA1->A1_CLASCLI $ '0/7' .and. SE4->E4_TIPO <> '9'  //Se cliente for 1/2/3/4/5/6 
	
		
		//Procurar regra que tenha classificação do cliente
	    //dbSelectArea('Z01')
	    //dbSetOrder(2)
	    //If dbSeek(xFilial('Z01')+SA1->A1_CLASCLI+M->C5_CONDPAG,.F.)
	    	//If SA1->A1_EST $ cEst
		      //  nDesc := Z01TEMP->Z01_DESC   //Adicional
		      //  nDesc2 := Z01TEMP->Z01_DESCCO//comercial
	    	//ElseIf SA1->A1_EST $ cNorte
		      //  nDesc := Z01TEMP->Z01_DESC7
		      //  nDesc2 := Z01TEMP->Z01_DESCO7
	    	//Else
		      //  nDesc := Z01TEMP->Z01_DES12
		      //  nDesc2 := Z01TEMP->Z01_DESC12
	    	//EndIf
	    //EndIf
	
	//Se classificação for 0 (Eventual) >>>> Busco pelo total do pedido
	//ElseIf SA1->A1_CLASCLI $ '0/8' .and. SE4->E4_TIPO <> '9' 
		//Faz somatório dos produtos do pedido de venda 
	  //	For I:=1 to Len(Acols) 
		//	If aCols[I,Len(aHeader)+1] == .F.//testo se esta deletado .t. eh deletado
		  //		nTot:=nTot+(aCols[I,nPPTab]*aCols[I,nPQuant])//valor de tabela*QUANT
				//nTot:=nTot+(aCols[I,nPPTab]*aCols[I,nPQuant])-(aCols[I,nPPTab]*(M->C5_DESC4/100)*aCols[I,nPQuant])//valor de tabela-DESCONTO *QUANT
			//    dbSelectArea('SB1')
			  //  dbSetOrder(1)
			  //  If dbSeek(xFilial('SB1')+aCols[I,nPCodPro],.f.)
			    //	nTotIpi := nTotIpi + ((SB1->B1_IPI/100)*aCols[I,nPPreco]*aCols[I,nPQuant])
			    //EndIf                         
		    //EndIf
		//next 
		
	    //Busca pela faixa de valor de pedido de venda
	    //dbSelectArea('Z01')
	    //dbSetOrder(2)
	    //If dbSeek(xFilial('Z01')+SA1->A1_CLASCLI+M->C5_CONDPAG,.F.)
	      //  dbSelectarea("Z01TEMP")
		//	dbgoTop()
	    //    cClas := SA1->A1_CLASCLI
	    //    cCond := M->C5_CONDPAG
	    //	Do While !EOF() //.and. Z01->Z01_CLASFI == cClas .and. Z01->Z01_CONDPA == cCond
	    //	   If nTot >= Z01TEMP->Z01_DE .and. nTot <= Z01TEMP->Z01_ATE
		//	    	If SA1->A1_EST $ cEst
		//		    	nDesc := Z01TEMP->Z01_DESC//ADICIONAL
		//		        nDesc2 := Z01TEMP->Z01_DESCCO //COMERCIAL
		//	    	ElseIf SA1->A1_EST $ cNorte
		//		    	nDesc := Z01TEMP->Z01_DESC7//ADICIONAL
		//		        nDesc2 := Z01TEMP->Z01_DESCO7//COMERCIAL
		//	    	Else
		//		        nDesc := Z01TEMP->Z01_DES12//ADICIONAL
		//		        nDesc2 := Z01TEMP->Z01_DESC12//COMERCIAL
		//	    	EndIf
		//	   EndIf
	    //	dbSkip()
	    //	EndDo
	    //EndIf
	//EndIf	
	
	//If nDesc < M->C5_DESC3 .and. SE4->E4_TIPO <> '9'    
	  //	MsgAlert('Desconto adicional não pode exceder: ' + Alltrim(Str(nDesc)) + '% ' )
	  //	lReturn := .f.
	// EndIf
	
	// If nDesc2 < M->C5_DESC2 .and. SE4->E4_TIPO <> '9'  
	 //	MsgAlert('Desconto comercial não pode exceder: ' + Alltrim(Str(nDesc2)) + '% ' )
	 //	lReturn := .f.
	// EndIf
	
	// nTot    := 0
	// ntotIpi := 0
	
	//If !SA1->A1_CLASCLI $ '7/ ' .and. SE4->E4_TIPO <> '9'    //Usado para não validar estas regras. Campo criado para ter a classificacao do cliente
	
		//Faz somatório dos produtos do pedido de venda 
		// For I:=1 to Len(Acols)
		//	If aCols[I,Len(aHeader)+1] == .F.//testo se esta deletado .t. eh deletado
		//		nTot:=nTot+(aCols[I,nPPTab]*aCols[I,nPQuant])//valor de tabela*QUANT			   
				//nTot:=nTot+(aCols[I,nPPreco]*aCols[I,nPQuant])
		  //	    dbSelectArea('SB1')
		  //	    dbSetOrder(1)
		  //	    If dbSeek(xFilial('SB1')+aCols[I,nPCodPro],.f.)
		  //	    	nTotIpi := nTotIpi + ((SB1->B1_IPI/100)*aCols[I,nPPreco]*aCols[I,nPQuant])
		  //	    EndIf
		   // EndIf
		//next
		
		//If M->C5_TPFRETE = 'C' //Se frete for CIF
		  //	If nTot+nTotIpi < nPedMinC
			//	MsgAlert('Pedido de venda deve ser maior que: ' + Alltrim(Str(nPedMinC)) + ' para frete CIF ')
			//	lReturn := .f.
			// EndIf
		// Else
			//If nTot+nTotIpi < nPedMin
			//	MsgAlert('Pedido de venda deve ser maior que: ' + Alltrim(Str(nPedMin)))
			//	lReturn := .f.
			//EndIf
		//EndIf
		
		//Validação para valor minimo por duplicata
		//AVENC := Condicao(nTot+nTotIpi,cCondicao,0)
		//For I:=1 to Len(aVenc)
		//	If aVenc[I][2] < nValDup
					//MsgAlert('Valor duplicata menor que: ' + Alltrim(Str(nValDup)) + ' na parcela ' + Alltrim(Str(I)))
		//			MsgAlert('Valor duplicata menor que: ' + Alltrim(Str(nValDup)) )
		//			lReturn := .f.
		//			Exit
		//	EndIf
		//Next
	//EndIf

	//Validação para não permitir sair do pedido sem rodar a função de desconto
	//If __lDesc == .F.
	//	MsgAlert('Obrigatório executar função de desconto')
	//	lReturn := .f.
	//EndIf

//Else
    //caso pedido seja complemento preco, ipi, icms, devolucao ou beneficiamento
   	//zero descontos
   	//M->C5_DESC3 := 0
    //M->C5_DESC2 := 0
//EndIf

//verifica se existe alguma tes que gera financeiro, se sim flag a variavel
For I:=1 to Len(Acols)
	If aCols[I,Len(aHeader)+1] == .F.//texto se esta deletado .t. eh deletado
       	dbSelectArea('SF4')
       	dbSetOrder(1)
       	If dbSeek(xFilial('SF4') + aCols[I,nTes],.f.)
	        If SF4->F4_DUPLIC == 'S'
		    	lGerFin := .T.
		    EndIf
	    EndIf
    EndIf
next
                                     
If Funname() != "FATA300"       // Rotina diferente de Oportunidades de venda
	If Empty(M->C5_NATUREZ) .and. lGerFin
		MsgAlert('Obrigatório preencher campo natureza!')
		lReturn := .f.
	EndIf
Endif	

//validacao para que for tipo 9 nao permite todos os valores zerados 
//pq senao ele nao gera duplicata. mesmo na tes dizendo SIM!!!
//If SE4->E4_TIPO == '9'
//	If !Empty(M->C5_DATA1) .and. Empty(M->C5_PARC1)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//	If !Empty(M->C5_DATA2) .and. Empty(M->C5_PARC2)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//	If !Empty(M->C5_DATA3) .and. Empty(M->C5_PARC3)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//	If !Empty(M->C5_DATA4) .and. Empty(M->C5_PARC4)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//	If !Empty(M->C5_DATA5) .and. Empty(M->C5_PARC5)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//	If !Empty(M->C5_DATA6) .and. Empty(M->C5_PARC6)  
//		MsgAlert('Preencha o valor da parcela, pois consta vencimento!')
//		lReturn := .f.
//	EndIf
//EndIf

//validacao para que for tipo 9 nao permite todos os valores zerados 
//pq senao ele nao gera duplicata. mesmo na tes dizendo SIM!!!
//If SE4->E4_TIPO == '9'
//	If Empty(M->C5_DATA1) .and. Empty(M->C5_PARC1) .And. ; 
//	   Empty(M->C5_DATA2) .and. Empty(M->C5_PARC2) .And. ; 
//	   Empty(M->C5_DATA3) .and. Empty(M->C5_PARC3) .And. ; 
//	   Empty(M->C5_DATA4) .and. Empty(M->C5_PARC4) .And. ; 
//	   Empty(M->C5_DATA5) .and. Empty(M->C5_PARC5) .And. ;  
//	   Empty(M->C5_DATA6) .and. Empty(M->C5_PARC6) 

//		MsgAlert('Para Cond. Pgto Tipo 9 é necessário vencimento!')
//		lReturn := .f.
//	EndIf
//EndIf


//If M->C5_TIPO == 'N' .and. M->C5_DESC2 == 0 
//	MsgAlert('Atenção, campo de desconto comercial zerado. Verifique!')
//EndIf

//Funções que fazem recálculo do getdados e rodapé
//a410Recalc()
//ma410rodap()

/*
U_JacF010()//tenho rodar novamente rotina, pois se o representante digitou um cliente que nao
//eh dele, funcao do campo c5_cliente atualizou o vendedor.
//If !Empty(cJacVen) //Variavel que me diz se eh representante, soh entro aqui quando eh representante           
//	If SA1->A1_VEND <> cJacVen
//		MsgInfo('Este cliente nao pertence ao representante')
//	   	M->C5_VEND1 := cJacVen //preciso atualizar o campo , porque a funcao do c5_cliente mudou-a
//	   	M->C5_DESC3 := 0 //preciso zerar, pois pode ser dado um desconto p/ cliente errado
//	    M->C5_DESC2 := 0 //preciso zerar, pois pode ser dado um desconto p/ cliente errado
//		__lDesc := .F. //Variável para forçar usuário a rodar botão desconto
//		lReturn := .f.		
//	EndIf
//EndIf
*/

//Z01TEMP->( dbCloseArea() )

Restarea( aAreaSF4 )
//Restarea( aAreaZ01 )
Restarea( aAreaSB1 )
Restarea( aAreaAtu )

Return(lReturn)
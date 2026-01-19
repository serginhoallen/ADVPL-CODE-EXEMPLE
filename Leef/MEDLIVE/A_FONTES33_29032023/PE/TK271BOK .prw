#Include 'Protheus.ch'

/*/{Protheus.doc} TK271BOK
Ponto de Entrada executado ao clicar no botão confirma.
Validar os itens e se contem o tipo de operação.
Validar as quantidades informadas X saldo disponível.

Executa o SIMFRETE.
Executa validação do cliente informado.

@author Everson da Costa Almeida
@since 24/02/2017
@version 1.0
@param nOpc, numérico, (Descrição do parâmetro)
@return ${return}, ${return_description}
@obs
	Adicionado no dia 24/02/2017 a validação das quantidades X o saldo disponível.
	[Everson 13/03/2017] Adicionado condição de que somente para Pedidos gerados por CallCenter é que sofrerão a validação. **Empty( SC5->C5_MDCONTR )
/*/
User Function TK271BOK( nOpc )
	Local _aArea	:=	GetArea()
	Local cCliCod	:=	""
	Local cCliLoja  :=	""
	Local lRet		:= .F.
	Local lSimFrete	:= GetMv("MV_LSIMFRE")
	Local nPosOper := 0
	Local nI := 0
	Local nPosQuant := 0
	Local nPosLocal := 0
	Local nPosProd := 0
	Local nPosItem := 0
	Local nPosTES := 0
	Local cAviso := ""
		
	If TkGetTipoAte() $ "145" 			//Telemarketing,  Ambos e TMK x TLV
		If (M->UC_ENTIDAD == "SA1")			//Cliente
			cCliCod   := SubStr(M->UC_CHAVE,1,TamSx3("A1_COD")[1])
			cCliLoja  := SubStr(M->UC_CHAVE,TamSx3("A1_COD")[1]+1,TamSx3("A1_LOJA")[1])
		ElseIf (M->UC_ENTIDAD == "SUS")		//Prospect
			cCliCod   := SubStr(M->UC_CHAVE,1,TamSx3("US_COD")[1])
			cCliLoja  := SubStr(M->UC_CHAVE,TamSx3("US_COD")[1]+1,TamSx3("US_LOJA")[1])
		Endif
	Elseif TkGetTipoAte() == "2" 		//Televendas
			
		SB2->( dbSetOrder( 1 ) )
		SB1->( dbSetOrder( 1 ) )
		SF4->( dbSetOrder( 1 ) )

		nPosOper := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_OPER" } )
		nPosQuant := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_QUANT" } )
		nPosLocal := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_LOCAL" } )
		nPosProd := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_PRODUTO" } )
		nPosItem := aScan( aHeader, {|x| AllTrim( x[2] )== "UB_ITEM" } )		
		nPosTES := aScan( aHeader, { |x| x[02] == PADR( "UB_TES", 10, "" ) } )
		
		For nI := 1 To Len( aCols )
		
			If !aCols[nI][Len( aHeader ) + 1]
			
				If Empty( AllTrim( aCols[nI][nPosOper] ) )
				
					MsgStop( "Informe o tipo de Operação na linha: " + cValToChar( nI ) + " !", "Atenção!" )
					
					Return .F.
				
				EndIf

				If SF4->( MsSeek( xFilial( "SF4" ) + aCols[nI][nPosTES] ) )
				
					If AllTrim( SF4->F4_ESTOQUE ) == "S"
				
						SB2->( MsSeek( xFilial( "SB2" ) + aCols[nI][nPosProd] + aCols[nI][nPosLocal] ) )
				
						nSaldo := SaldoSB2()
				
						If nSaldo < aCols[nI][nPosQuant]
					
							cAviso += "Atenção! O item: " + aCols[nI][nPosItem] + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." + CRLF
							//MsgInfo( "Atenção! O item: " + aCols[nI][nPosItem] + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
			
							//Return .F. A equipe da Medlive achou mais apropriado para o caso de inclusão de pedidos permitir finalizar a inclusão. 24/04/2017 por Everson da Costa Almeida
			
						Endif
				
					Endif
				
				Endif
			
			Endif
					
		Next nI
		
		/*
		If !Empty( cAviso )
			
			MsgInfo( cAviso , "Atenção!")
			
		Endif
		*/
		
		cCliCod	  := M->UA_CLIENTE
		cCliLoja  := M->UA_LOJA
		
		If lSimFrete //MsgYesNo("Deseja consultar transportadoras pelo SimFrete?")
			U_FB912FAT("SUA", "S")
		Endif
		

		// --  validacao de restricao de produtos
		// --  alisson r. teles
		if lRet
			lRet := fValRstr()
		endif
	
	ElseIf TkGetTipoAte() == "3" 		//Telecobranca
		cCliCod       := M->ACF_CLIENT
		cCliLoja      := M->ACF_LOJA
	Endif
	
	// Se for Telemarketing não realiza validação dos Clientes -- IF acrescentado 14/10/2015 Nicolas V.Chinellato
	If !(TkGetTipoAte() $ "1")
		lRet := U_FB001VLC(cCliCod,cCliLoja, 'C')
	Else
		lRet := .T.
	EndIf
	
	RestArea(_aArea)
	
Return lRet

Static Function fValRstr()
	Local lRet := .T.
	Local  _nIndex := 0

	for _nIndex := 1 to len(aCols) 
		lRet := U_FB902TMK("TMK_COL",_nIndex)

		if !lRet
			exit
		endif
	next _nIndex
Return lRet

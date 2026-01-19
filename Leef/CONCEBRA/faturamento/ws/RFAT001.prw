#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'

#DEFINE STR001 'INCLUSÃO DE PEDIDO DE VENDA E GERAÇÃO DO DOCUMENTO DE SAÍDA'

/*/{Protheus.doc} RFAT001
Classe REST para inclusão de Pedido de Venda e geração do seu Documento de Saída Correspondente.
@type Classe Rest
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSRESTFUL RFAT001 DESCRIPTION STR001 FORMAT APPLICATION_JSON

WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/RFAT001'

END WSRESTFUL

/*/{Protheus.doc} POST
Método POST do Web Service Rest
@type Method POST
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSMETHOD POST WSSERVICE RFAT001
	
	Local lRet    := .T.
	Local oPedido := Nil
	Local aCabec  := {}
	Local aItem   := {}
	Local aItens  := {}
	Local aErro   := {}
	Local nX      := 0
	Local cMsg    := '{ "LINHA":"Documento de Saída Gerado com Sucesso."}'
	Local cNumPed := ''
	Local cNumNf  := ''
	Local cSerie  := ''
	Local cGerada := 'true'
	Local dBkpDt  := dDataBase
	
	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.T.
	
	::SetContentType("application/json")
u_GwLog("rfata001.log","inicio" )	
	If FWJsonDeserialize( ::GetContent(), @oPedido )
u_GwLog("rfata001.log","puxou as informações" )		
	//	cNumPed   := GetSXENum( 'SC5', 'C5_NUM' )//GetSXENum("SC5","C5_NUM")                                                                                                       
		//dDataBase := CTOD(oPedido:DTINTR) //CTOD(oPedido:EMISSAO) Invertido campo ate correcao do Sheldon
		
		RollBAckSx8()
		
		//aAdd( aCabec, { 'C5_NUM'     , cNumPed               , Nil } )
		aAdd( aCabec, { 'C5_TIPO'    , 'N'                   , Nil } ) // Invertido campo ate correcao do Sheldon
		aAdd( aCabec, { 'C5_EMISSAO' , CTOD(oPedido:DTINTR) , Nil } ) //CTOD(oPedido:EMISSAO)		
		aAdd( aCabec, { 'C5_CLIENTE' , oPedido:CLIENTE       , Nil } )
		aAdd( aCabec, { 'C5_LOJACLI' , oPedido:LOJA          , Nil } )
		aAdd( aCabec, { 'C5_CONDPAG' , oPedido:CONDPGTO      , Nil } )
		aAdd( aCabec, { 'C5_NATUREZ' , oPedido:NATUREZA      , Nil } )
		aAdd( aCabec, { 'C5_RECIBO'  , oPedido:RECIBO        , Nil } )
		aAdd( aCabec, { 'C5_DTINTR'  , CTOD(oPedido:EMISSAO)  , Nil } ) // CTOD(oPedido:DTINTR) 
		aAdd( aCabec, { 'C5_SERSUBS' , oPedido:SERIE         , Nil } )		
		
		For nX := 1 To Len( oPedido:ITENS )
			
			aAdd( aItem, { 'C6_ITEM', StrZero(nX,2)                       , Nil } )
			aAdd( aItem, { 'C6_PRODUTO', oPedido:ITENS[nX]:ITEM:PRODUTO   , Nil } )
			aAdd( aItem, { 'C6_QTDVEN' , oPedido:ITENS[nX]:ITEM:QUANTIDADE, Nil } )
			aAdd( aItem, { 'C6_QTDLIB' , oPedido:ITENS[nX]:ITEM:QUANTIDADE, Nil } )
			aAdd( aItem, { 'C6_PRCVEN' , oPedido:ITENS[nX]:ITEM:PRECO     , Nil } )
			aAdd( aItem, { 'C6_TES'    , oPedido:ITENS[nX]:ITEM:TES       , Nil } )
			aAdd( aItem, { 'C6_CC'     , oPedido:ITENS[nX]:ITEM:CC        , Nil } )
			aAdd( aItem, { 'C6_CONTA'  , Posicione("SED",1,xFilial("SED") + oPedido:NATUREZA ,"ED_XCTAREC") , Nil } )
			
			aAdd( aItens, aClone( aItem ) )
			
			aSize( aItem, 0 )
			
		Next nX
				
		u_GwLog("rfata001ParseJson.log",VarInfo('aCab: ', aCabec ) + VarInfo('aItens: ', aItens ) )
		
		BeginTran()
			
			MSExecAuto( { | X, Y, Z | MATA410( X, Y, Z ) }, aCabec, aItens, 3 )
			
			u_GwLog("rfata001.log","MSExecAuto MATA410( X, Y, Z )" )
			
			If lMsErroAuto
				
				aErro := aClone( GetAutoGRLog() )
				
				cMsg := ''
				
				For nX := 1 To Len( aErro )
					
					cMsg += '{ "LINHA":"' + aErro[ nX ] + '"}'
					
					If nX < Len( aErro )
						
						cMsg += ','
						
					End If
					
				Next nX
				
				DisarmTransaction()
				
				cGerada := 'false'
				
				u_GwLog("rfata001.log",cMsg)
				
			Else
				cNumPed  := SC5->C5_NUM	
				u_FunLibPed(SC5->C5_FILIAL, SC5->C5_NUM) // Liberacao do PV					
				cNumNf   := u_GeraNota( SC5->C5_NUM, oPedido:SERIE )
				cSerie   := SC5->C5_SERIE
				dEmissao := SC5->C5_EMISSAO
				cGerada  := 'true'
				cMsg := '{ "LINHA": "Gerada NF ' + cNumNf + ' ,Serie ' + cSerie + ' e Emissao: ' + DtoC(dEmissao) + ' " }'				
				u_GwLog("rfata001.log", cMsg) 
				
			End If
			
		EndTran()
		
	Else
		
		cMsg := '{ "LINHA":"Erro no Parse do Arquivo JSON enviado."}'
		
		cGerada := 'false'
		
		u_GwLog("rfata001.log",cMsg)
		
	End If
	
	::SetResponse(EncodeUtf8('{"GERADA":' + cGerada + ', "PEDIDO": "' + cNumPed + '", "NF": "' + cNumNf + '", "SERIE": "' + cSerie + '", "MENSAGEM": [' + cMsg + ']}'))

	dDataBase := dBkpDt
	
Return lRet


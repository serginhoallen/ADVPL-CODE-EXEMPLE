#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'

#DEFINE STR001 'INCLUSÃO DO CADASTRO DE CLIENTES'

/*/{Protheus.doc} RFAT002
Classe REST para inclusão do cadastro de clientes.
@type Classe Rest
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSRESTFUL RFAT002 DESCRIPTION STR001 FORMAT APPLICATION_JSON

WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/RFAT002'

END WSRESTFUL

/*/{Protheus.doc} POST
Método POST do Web Service Rest
@type Method POST
@author Elton Teodoro Alves
@since 27/11/2017
@version 12.1.17
/*/
WSMETHOD POST WSSERVICE RFAT002
	
	Local lRet      := .T.
	Local oCliente  := Nil
	Local aCliente  := {}
	Local aErro     := {}
	Local nX        := 0
	Local cMsg      := '{ "LINHA":"Cliente incluído com Sucesso."}'
	Local cIncluido := 'true'
	
	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.T.
	
	::SetContentType("application/json")
	
	aArea := GetArea()
	aSA1  := SA1->(GetArea())
	
	If FWJsonDeserialize( ::GetContent(), @oCliente )
		
		aAdd( aCliente, { 'A1_COD'    , oCliente:CODIGO       , Nil } )
		aAdd( aCliente, { 'A1_LOJA'   , oCliente:LOJA         , Nil } )
		aAdd( aCliente, { 'A1_NOME'   , oCliente:NOME         , Nil } )
		aAdd( aCliente, { 'A1_END'    , oCliente:ENDERECO     , Nil } )
		aAdd( aCliente, { 'A1_NREDUZ' , oCliente:NOMEREDUZIDO , Nil } )
		aAdd( aCliente, { 'A1_TIPO'   , oCliente:TIPO         , Nil } )
		aAdd( aCliente, { 'A1_EST'    , oCliente:UF           , Nil } )
		aAdd( aCliente, { 'A1_COD_MUN', oCliente:CODMUNIBGE   , Nil } )

		aAdd( aCliente, { 'A1_BAIRRO', oCliente:BAIRRO   , Nil } )
		aAdd( aCliente, { 'A1_PESSOA', oCliente:PESSOA   , Nil } )
		aAdd( aCliente, { 'A1_CEP'   , oCliente:CEP   , Nil } )
		aAdd( aCliente, { 'A1_DDD'   , oCliente:DDD   , Nil } )
		aAdd( aCliente, { 'A1_TEL'   , oCliente:TEL   , Nil } )
		aAdd( aCliente, { 'A1_PAIS'  , oCliente:PAIS   , Nil } )
		aAdd( aCliente, { 'A1_CGC'   , oCliente:CGC   , Nil } )
		aAdd( aCliente, { 'A1_INSCR' , oCliente:INSCRE   , Nil } )
		aAdd( aCliente, { 'A1_INSCRM', oCliente:INSCRM   , Nil } )
		aAdd( aCliente, { 'A1_EMAIL',  oCliente:EMAIL   , Nil } )
		
		lAchou := SA1->( MSSeek(xFILIAL("SA1")+oCliente:CODIGO+oCliente:LOJA,.F.) )
		conout("conteudo da varial achou:" + transform(lachou,"!!!!!"))
		BeginTran()
			
			MSExecAuto( { | X, Y | MATA030( X, Y ) }, aCliente, iif(lAchou,4,3) )
			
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
				
				cIncluido := 'false'
				
			End If
			
		EndTran()
		
	Else
		
		cMsg := '{ "LINHA":"Erro no Parse do Arquivo JSON enviado."}'
		
		cIncluido := 'false'
		
	End If
	
	::SetResponse(EncodeUtf8('{"GERADA":' + cIncluido + ', "MENSAGEM": [' + cMsg + ']}'))
RestArea(aSA1)	
Return lRet

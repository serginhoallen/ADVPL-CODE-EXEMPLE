//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//Variáveis Estáticas
/*/{Protheus.doc} FBFAT05
Função para cadastros
@author Paulo Soares
@since 25/05/2022
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FBCNT04()
    @obs Os campos chave usado entre cabeçalho e grid são:
/*/
User Function FBFAT06(cFunction,aPametros,aRet)
	Local jRet
	Local cQuery:=" "
	Local nPos:=0
	Local cError:=' '
	Local CJSON:=' '
   Local aProdutos
	Local nX:=0
	Local nY:=0
	Local cEnter 
	DEFAULT cFunction :='Orders'
	DEFAULT aPametros:={}
	DEFAULT aRet:={}
	aProdutos:={}
	cEnter := CHR(13)+CHR(10)
	Do Case
		Case cFunction == "Orders"
			cQuery='{"query":"query orders{ \r\n  orders(\r\ncurrent_page:1'+;
				'   \r\nper_page:10   \r\nimported:false'+;
				'   \r\nstatus: ORDER_NOT_IMPORTED'+;
				'   \r\nindustry_code: \"FAB\"'+;
				'   \r\nfilter: {   '+;
				'   \r\nbegin_date:\"'+If(Ascan(aPametros,{|x|x[1]== 'nbegin_date' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'nbegin_date' })],'' ) +'\"'+;
				'   \r\nend_date:\"'+If(Ascan(aPametros,{|x|x[1]== 'nend_date' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'nend_date' })],'' ) +'\"'+;
				'   \r\n}\r\n \r\n  ) {\r\n    total\r\n    per_page\r\n    current_page\r\n'+;
				'    from\r\n    to\r\n    last_page\r\n    has_more_pages\r\n    data {\r\n'+;
				'      id\r\n      status\r\n      order_code\r\n      industry_code\r\n      customer_code\r\n'+;
				'      customer_alternative_code\r\n      customer_email\r\n      distribution_center_code\r\n '+;
				'      wholesaler_branch_code\r\n      wholesaler_code\r\n      order_payment_term\r\nscheduled_delivery_order\r\n'+;
				'      commercial_condition_code\r\n      customer_order_code\r\n      profit_share_margin\r\n      is_free_good_discount\r\n'+;
				'      recalculates_discount\r\n      customer_code_type\r\n      indicator\r\n      salesman_code\r\n'+;
				'      sends_either_value_or_discount\r\n      sends_only_discount\r\n      additional_information\r\n'+;
				'      products {\r\n        ean\r\n        amount\r\n        discount_percentage\r\n        net_value\r\n'+;
				'        monitored\r\n        payment_term\r\n      }\r\n    }\r\n  }\r\n}\r\n","variables":{}}'
			If funPost(cQuery,@cJson)
				oJSON := JSONObject():New()
				cError := oJSON:fromJSON(cJson)
				if Empty(cError)
					If oJSON:GetJSonObject('data')['orders']['total'] >0
						//Existe pedidos para serem lidos
						aRet:=oJSON:GetJSonObject('data')['orders']['data']

					EndIf
				EndIf
			EndIf
		Case cFunction == "responses"
			//{ Método responses }
			//Método consulta retorno do pedido
			//Descrição
			//A requisição responses é uma query utilizada para consultar somente o retorno do pedido.
			//Essa mesma requisição está agrupada na requisição Order informada acima. Sendo assim, é da escolha do desenvolvedor utilizar a requisição responses separada ou juntamente com a Order.


		Case cFunction == "invoices"
			//{ Método invoices  }
			//Método consulta nota do pedido
			//Descrição
			//A requisição invoices é uma query utilizada para consultar as notas de um pedido
			//?	Essa mesma requisição está agrupada na requisição Order informada acima. Sendo assim, é da escolha do desenvolvedor utilizar a requisição invoices separada ou juntamente com a Order.
			//?	É também utilizada para consultar Ressarcimento dos pedidos enviados no Wholesaler.
			//?	Nos campos de reimbursement_values é possível verificar o valor de ressarcimento.

		Case cFunction == "createInvoiceReversal"
			//{ Método createInvoiceReversal  }
			//Método realiza estorno da nota enviada
			//Descrição
			//A requisição createInvoiceReversal é uma Mutation utilizada para realizar o estorno da nota enviada, aonde deverá ser informado de qual pedido será cancelado a nota, e quais são os dados da nova nota.



		Case cFunction == "SetOrderAsImported"
			//{Método SetOrderAsImported }
			//Método marcar pedidos como importados
			//Descrição
			//A requisição SetOrderAsImported é uma Mutation utilizada para marcar quando o pedido já foi importado.
			// Para que o mesmo seja visualizado toda vez que utilizar a query Orders com o imported = false.
			cQuery:='{"query":"mutation setOrderAsImported{ \r\n  setOrderAsImported( \r\n'+;
				'order_code:' + If(Ascan(aPametros,{|x|x[1]== 'order_code' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'order_code' })],'' )+;
				' \r\n'+;
				'industry_code: \"' +If(Ascan(aPametros,{|x|x[1]== 'industry_code' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'industry_code' })],'' )+;
				'\" \r\n  ) \r\n  { \r\n    id \r\n'+;
				'order_code \r\n    customer_code \r\n    customer_alternative_code \r\n  } \r\n}\r\n","variables":{}}'

			If funPost(cQuery,@cJson)

			EndIf
		Case cFunction == "createResponse"
			//{ Método createResponse  }
			//Método para envio do retorno do pedido à Funcional
			//Descrição
			//A requisição createResponse é uma Mutation utilizada para o envio dos retornos do pedido à Funcional.
			//Essa requisição deverá ser enviada no caso de pedido aceito, parcialmente aceito ou não aceito.
			//O distribuidor tem até 1h para enviar o response.

			cQuery:='{"query":"mutation createResponse{ \r\n createResponse( \r\n   '+;
				'industry_code:\"'+If(Ascan(aPametros,{|x|x[1]== 'industry_code' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'industry_code' })],'FAB' )+'\" \r\n   '+;
				'order_code:'+If(Ascan(aPametros,{|x|x[1]== 'order_code' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'order_code' })],' ' )+' \r\n   '+;
				'wholesaler_code:\"'+If(Ascan(aPametros,{|x|x[1]== 'wholesaler_code' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'wholesaler_code' })],' ' )+'\" \r\n '+;
				'processed_at:\"'+If(Ascan(aPametros,{|x|x[1]== 'processed_at' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'processed_at' })],' ' )+'\" \r\n   '+;
				'reason: '+ If(Ascan(aPametros,{|x|x[1]== 'reason' })>0,aPametros[Ascan(aPametros,{|x|x[1]== 'reason' })],' ' ) + '\r\n    '
			cQuery+='products:['
			If (nPos:=Ascan(aPametros,{|x|x[1]== 'products' }))>0
			aProduto:={}
				aProduto:=aPametros[nPos]				
			Endif
			For nX:=1 to Len(aProduto)
				cQuery+='{ \r\n     ean:\"'+ If(Ascan(aProduto,{|x|x[1]== 'ean' })>0,aProduto[Ascan(aProduto,{|x|x[1]== 'ean' })],' ' ) +'\" \r\n '
				cQuery+='response_amount: '+ If(Ascan(aProduto,{|x|x[1]== 'response_amount' })>0,aProduto[Ascan(aProduto,{|x|x[1]== 'response_amount' })],' ' ) +' \r\n     '
				cQuery+='unit_discount_percentage:10.00 \r\n     '
				cQuery+='unit_discount_value:3.29 \r\n     '
				cQuery+='unit_net_value:29.69 \r\n     '
				cQuery+='monitored:false \r\n'
				cQuery+='industry_consideration: 000 \r\n   } \r\n '
			Next nX
			cQuery+=']\r\n  \r\n ){ \r\n   id \r\n   content \r\n   imported_at \r\n   outcome \r\n } \r\n} \r\n","variables":{}}'
		Case cFunction == "createInvoice"
			//{ Método createInvoice }
			//Método para envio da Nota do pedido à Funcional
			//Descrição
			//A requisição createInvoice  é uma Mutation utilizada para o envio das notas do pedido à Funcional
			//Essa requisição somente deverá ser enviada após o envio da mutation createResponse, o distribuidor tem até 48 horas para o envio da requisição

		Case cFunction == "createCancellation"
			//{ Método createCancellation  }
			//Método para envio do cancelamento do pedido à Funcional
			//Descrição
			//A requisição createCancellation é uma Mutation utilizada para o envio do cancelamento do pedido à Funcional
			//Essa requisição somente deverá ser enviada após o envio da mutation createResponse, o cancelamento será realizado de forma total, não há cancelamento parcial
		Case cFunction == "createBranchPrices"
			//{ Método createBranchPrices }
			//Método para envio do preço e estoque dos produtos à Funcional
			//Descrição
			//A requisição createBranchPrices é uma Mutation utilizada para o envio do preço e estoque dos produtos à Funcional.

		Otherwise
			// Otherwise é opcional.

	EndCase
Return jRet

Static Function funPost(cQuery,cJson)


	/*
Local cUrl := "http://www.google.com"
Local nTimeOut := 120
Local aHeadOut := {}
Local cHeadRet := ""
Local sPostRet := ""
aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
sPostRet := HttpPost(cUrl,"REQUEST=1212","EXAMPLEFIELD=DUMMY",nTimeOut,aHeadOut,@cHeadRet)
if !empty(sPostRet)
  //conout("HttpPost Ok")
  varinfo("WebPage", sPostRet)
else
  //conout("HttpPost Failed.")
  varinfo("Header", cHeadRet)
Endif
	Return*/
	Local cPostUrl      := "https://gateway-homologa.fidelize.com.br/graphql"
	Local nTimeOut      := 120
	Local headers      := {}
	Local cHeaderRet  := ''
	Local sPostRet      := ''
	Local _cPostData  :=''
	Local aHeadOut:={}
	Local cMens      := 'Message_Identifier=JD&Message_Type=TruckPostion'
	Local login:= 'ti@medlive.com.br'
	Local password:= '5k8oR1ir'
	Local cToken:=''
	Local cError
	Local lRet:=.F.
	DEFAULT cJson:=' '
	Aadd(aHeadOut,'Content-Type: application/json')
	// formatado em JSON pelo link https://jsonformatter.curiousconcept.com/
	_cPostData:='{"query":"mutation createToken{createToken(login:\"ti@medlive.com.br\",password:\"5k8oR1ir\") {token}}","variables":{}}'
	sPostRet := HttpPost(cPostUrl,,_cPostData,nTimeOut,aHeadOut,@cHeaderRet)
	if !empty(sPostRet)
		jJSON := JSONObject():New()
		cError := jJSON:fromJSON(sPostRet)
		if Empty(cError)
			cToken:=jJSON:GetJSonObject('data')['createToken']['token']
			aHeadOut:={}
			Aadd(aHeadOut,'Content-Type: application/json')
			Aadd(aHeadOut,'Authorization: Bearer '+ cToken)
			cJson := HttpPost(cPostUrl,,cQuery,nTimeOut,aHeadOut,@cHeaderRet)
			lRet:=.T.
		else
			lRet:=.F.
		EndIf
	else
		lRet:=.F.
	Endif
Return lRet

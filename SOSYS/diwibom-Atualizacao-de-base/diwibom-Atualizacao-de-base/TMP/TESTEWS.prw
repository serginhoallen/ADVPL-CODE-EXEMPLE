
#Include 'Protheus.ch'
#include "rwmake.ch"
#include "tbiconn.ch"
#INCLUDE "topconn.CH"

/*////////////////////////////////////
// 20180713
// Integração CRM Simples
////////////////////////////////////*/

user function ALPCRM01()

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00' MODULO "FAT"  TABLES 'SA1'
	Private CJSONPROD := ""
	/*
	//Local _cUrlBase := "https://private-anon-1960d2125c-crmsimples.apiary-proxy.com"
	//Local _cUrlBase := "https://api.crmsimples.com.br" // /API?method=saveContatoLote
	Local _cUrlBase := "https://api.crmsimples.com.br/API?method=saveContatoLote"
	LOCAL cJson
	
	
	oRClient := FWRest():New(_cUrlBase)
	
	aHeader := {} 
	//AADD(aHeader,"token:711ad004c12-c61b-42ef-b95a-770c00fd5863") 
	//AADD(aHeader,"Content-Type:application/json")
	
	AADD(aHeader,"token:711ad004c12-c61b-42ef-b95a-770c00fd5863") 
	AADD(aHeader,"Content-Type:application/json" ) 	
	
	_cJs:= U_MontaCli(cJson)
	
	//oRClient:setPath("/API?method=saveContatoLote")
	oRClient:setPath("")
	oRClient:SetPostParams(_cJs)
	oRClient:cHost := _cUrlBase
	
	If oRClient:Post(aHeader)
	   _cRetorno := oRClient:GetResult()
	   conout("POST", oRClient:GetResult())
	else
		conout("POST Error", oRClient:GetLastError())
	EndIf
	*/

	
	/////////////////////////////////////////////////////////////////////
	// 20180828 - Faz o envio para o Meus Pedidos
	/////////////////////////////////////////////////////////////////////	
	aHeader2 := {}
	Aadd(aHeader2, "ApplicationToken: 24f7c392-aa08-11e8-b7e3-6e66f188f04e")
	Aadd(aHeader2, "CompanyToken: 909b1988-aa07-11e8-840a-3e2e0886254c")
	Aadd(aHeader2, "Content-Type: application/json")
	
	MONJSONMP()
	
	cUrlBaseMP := "https://sandbox.meuspedidos.com.br/api/v1/clientes/3065930"
	alert(cUrlBaseMP)
	oRestcliAlt := FWRest():New(cUrlBaseMP)  
	oRestcliAlt:setPath("")
	oRestcliAlt:cHost := cUrlBaseMP
	If oRestcliAlt:Put(aHeader2, cJsonProd)
	   conout("PUT OK " + oRestcliAlt:GetResult())
	Else
	   conout("PUT N " + oRestcliAlt:GetLastError())
	EndIf
	
	RESET ENVIRONMENT

return

// Monta o Json para enviar na integração do Meus Pedidos
static function MONJSONMP()


	_lPrimeiro := .T. 
	// BUSCA TODOS OS CLIENTES, RETIRAR TOP 1
	_cQuery := " SELECT * FROM "+RetSqlTab("SA1")
	_cQuery += " WHERE D_E_L_E_T_='' AND A1_COD IN ('000005')"
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "TRB",.F.,.F.)
	
	Do While !Eof()
	
		cJsonProd := '{'
	    cJsonProd += '	"razao_social": "'+TRB->A1_NOME+'",'
	    cJsonProd += '	"nome_fantasia": "'+TRB->A1_NREDUZ+'",'
	    cJsonProd += '	"tipo": "'+TRB->A1_PESSOA+'",'
	    cJsonProd += '	"cnpj": "'+TRB->A1_CGC+'",'
	    cJsonProd += '	"inscricao_estadual": "'+TRB->A1_INSCR+'",'
	    cJsonProd += '	"suframa": "'+TRB->A1_SUFRAMA+'",'
	    cJsonProd += '	"rua": "'+TRB->A1_END+'",'
	    cJsonProd += '	"complemento": "'+TRB->A1_COMPLEM+'",'
	    cJsonProd += '	"bairro": "'+TRB->A1_BAIRRO+'",'
	    cJsonProd += '	"cep": "'+TRB->A1_CEP+'",'
	    cJsonProd += '	"cidade": "'+TRB->A1_MUN+'",'
	    cJsonProd += '	"estado": "'+TRB->A1_EST+'",'
	    cJsonProd += '	"observacao": "'+TRB->A1_NOME+'",'
	    
	    
	    _aEmails := StrTokArr( Alltrim(TRB->A1_EMAIL) , ";" )
	    if len(_aEmails) > 1
	    	cJsonProd += 	'"emails": ['
	    	for i := 1 to len(_aEmails)
	    		if i == 1 
	    			cJsonProd += ' {"email": "'+Alltrim(_aEmails[i])+'"}'	
	    		else
	    			cJsonProd += ', {"email": "'+Alltrim(_aEmails[i])+'"}'
	    		endif
	    	next	
	    	cJsonProd += 		'],'
	    else
	    	cJsonProd += 	'"emails": [{"email": "'+Alltrim(_aEmails[1])+'"}],'
	    endif
	    cJsonProd += '	"telefones": [{"numero":"'+SA1->A1_TEL+'" }],'
	    if empty(TRB->A1_CONTATO)
	    	_cNomeCont := TRB->A1_NREDUZ
	    else
	    	_cNomeCont := TRB->A1_CONTATO
	    endif
	    cJsonProd += '	"contatos":  [{"nome":"'+Alltrim(_cNomeCont)+'",'
		cJsonProd += '		         	  "cargo":"Contato",' //VER QUAL OC ARGO CORRETO
		cJsonProd += '		         	  "emails":[{"email": "'+Alltrim(_aEmails[1])+'" }],'
		cJsonProd += '		         	  "telefones":[{ "numero": "'+Alltrim(TRB->A1_TEl)+'" }]'
		cJsonProd += '		         }],'
	    cJsonProd += '	"enderecos_adicionais": [],'
	    cJsonProd += '	"nome_excecao_fiscal": "Isento",'
	    cJsonProd += '	"segmento_id": null,'
	    cJsonProd += '	"excluido": false'
		cJsonProd += '}'

		TRB->(DbSkip())	
    enddo
    TRB->(DbCloseArea())
	
return 


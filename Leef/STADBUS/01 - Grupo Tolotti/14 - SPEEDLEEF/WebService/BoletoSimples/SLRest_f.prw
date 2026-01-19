#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#Include 'FWMVCDEF.ch'



WSRESTFUL boletosimples DESCRIPTION "API/REST WebHook Boleto Simples"
	WSDATA count         AS INTEGER
	WSDATA startIndex    AS INTEGER
// WSMETHOD GET DESCRIPTION "Retorno Situação do Titulo pelo ID da BoletoSimples " WSSYNTAX "/boletosimples || /boletosimples/{id}"
	WSMETHOD POST DESCRIPTION "Entrada WebHook via ID da BoletoSimples" WSSYNTAX "/boletosimples/{cFilial}"
END WSRESTFUL

// cResponse := HTTPQuote ("http://localhost:8080/api/test", "PATCH", "a=1&b=2", '{?"id":1}?', 120, {?"Content-Type: application/json"}?, @cHeaderRet )
// cResponse := HTTPQuote ("https://api.rd.services/platform/contacts/email:aline@leef.com.br", "PATCH",,cPostParam,120,aHeadStr,@cHeaderRet)







// O metodo GET nao precisa necessariamente receber parametros de querystring, por exemplo:
// WSMETHOD GET WSSERVICE boletosimples 
/*
WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE boletosimples
Local i
Local aArea        := GetArea()
// define o tipo de retorno do mÃ©todo
::SetContentType("application/json")
// verifica se recebeu parametro pela URL
// exemplo: http://localhost:8080/boletosimples/1
	If Len(::aURLParms) > 0
   // insira aqui o cÃ³digo para pesquisa do parametro recebido
   conout("Pesquisando o ID " + cValToChar(::aURLParms[1]) +  "'"+ xFilial("YA1")+cValToChar(::aURLParms[1]) +"'")
   YA1->(dbSetOrder(6))
		If !YA1->(dbSeek(xFilial("YA1")+PAD(cValToChar(::aURLParms[1]),20)))
        conout("Nao encontrou na YA1 o ID " + cValToChar(::aURLParms[1]))
         ::SetResponse('{"id":' + ::aURLParms[1] + ', "name":"boletosimples1"}')
		else
      // exemplo de retorno de um objeto JSON
         ::SetResponse('{"id":' + ::aURLParms[1] + ', "name":"'+YA1->YA1_PORTAD+'"}')
		endif
   YA1->(DbCloseArea())
	Else
   // as propriedades da classe receberÃ£o os valores enviados por querystring
   // exemplo: http://localhost:8080/boletosimples?startIndex=1&count=10
   DEFAULT ::startIndex := 1, ::count := 5
    
   // exemplo de retorno de uma lista de objetos JSON
   ::SetResponse('[')
		For i := ::startIndex To ::count + 1
			If i > ::startIndex
         ::SetResponse(',')
			EndIf
      ::SetResponse('{"id":' + Str(i) + ', "name":"boletosimples"}')
		Next
   ::SetResponse(']')
	EndIf
restarea(aArea)
Return .T.
 */

/*
// WSMETHOD POST WSRECEIVE startIndex, count WSSERVICE boletosimples
WSMETHOD POST WSRECEIVE RECEIVE WSSERVICE boletosimples
Local lPost := .T.
Local cEvento
Local cBody 
cEvento:=::GetHeader("X-BoletoSimples-Event")

//HEADER do WebHook da Boleto Simples  - Evento -  Boleto Criado.
//POST http://www.stadtbus.com.br:8080/api/boletosimples
//X-BoletoSimples-Event: bank_billet.created
//X-Hub-Signature: sha1=01206acb93671e7e60aa127e34dfdbf53434015f
//X-BoletoSimples-Delivery-Id: c11afcc5-f931-44ef-96b1-6885df59dd90
//X-BoletoSimples-Environment: production
//User-Agent: BoletoSimples-Robot (production)
//Content-Type: application/json

// ::SetContentType("application/json")
cBody := Self:GetContent() 
conout("##SPEEDLEED - REST - POST ## PEgou o ::GetContent ")
::SetResponse('{"name":"boletosimples", "method":"post root"')
	If !Empty(cBody)
   ::SetResponse(',"body":"'+cBody+'"')
	Endif
::SetResponse('}')
Return lPost
*/

WSMETHOD POST WSSERVICE boletosimples
	Local lRet        := .T.         // Recebe o Retorno
	Local cEvento     := ::GetHeader("X-BoletoSimples-Event")
	Local cJson       := ''
	Local oJson       := NIL
	Local oEvent_code	:= NIL
	Local oWebhook	   := NIL
	Local oObject	   := NIL
	Local oChanges	   := NIL
	Private XcFilial   := ''
	If Len(::aURLParms) == 0
		Conout("XcFilial Necessária ")
		SetRestFault(400, "XcFilial Necessária ")
		Return
	endif
	XcFilial := ::aURLParms[1]
	conout("##SPEEDLEED - REST - POST ## INICNAOD COM FILIAL "+XcFilial )
/*
event_code	código do evento que originou a notificação.
webhook	informações do webhook para o qual a notificação foi criada.
object	informações do recurso relativo ao evento.
changes	mudanças realizadas no recurso (no caso dos eventos *.updated)
*/
	::SetContentType("application/json")
	cJson  := ::GetContent()         // Recebe o conteudo do Rest
	oJson     := JsonObject():New()
	cError  := oJson:FromJson(cJson)
	IF .NOT. Empty(cError)
		conout("##SPEEDLEED - REST - POST ## Erro  =  "+cError)
		ConErr(cError)
		setRestFault(400)
		lRet    := .F.
	else
		conout("##SPEEDLEED - REST - POST ## VAI TESTAR O JSON")
		oObject     := iif(Valtype(oJson['object'])<>'U',oJson['object'],Nil)  ; conout("##SPEEDLEED - REST - POST ## Montando Objeto oObejct")
		oWebhook	   := iif(Valtype(oJson['Webhook'])<>'U',oJson['Webhook'],Nil) ; conout("##SPEEDLEED - REST - POST ## Montando Objeto oWebHook")
		oChanges	   := iif(Valtype(oJson['Changes'])<>'U',oJson['Changes'],Nil) ; conout("##SPEEDLEED - REST - POST ## Montando Objeto oChanges")
		oEvent_code := iif(Valtype(oJson['event_code'])<>'U',oJson['event_code'],Nil) ; conout("##SPEEDLEED - REST - POST ## Montando Objeto oEvent_code")
	endif
	FreeObj(oJson)
	if lRet
		cTeVent := "("+cEvento+")"
		if 'bank_billet.updated'$cEvento  .or. 'bank_billet.generated'$cEvento
			SLUpdate(oObject,oWebhook,oChanges,oEvent_code)
			conout("##SPEEDLEED - REST - POST ## Boleto  Atualizado "+cEvento )
		elseif  'bank_billet.paid'$cEvento
			conout("##SPEEDLEED - REST - POST ## Boleto Pago "+cTeVent)
			SLPay(oObject,oWebhook,oChanges,oEvent_code)
		elseif  'bank_billet.created'$cEvento
			lFindYA1:=.F.
			cId := PAD(cValToChar(oObject['id']),20)
			cCtrNum:=Alltrim(cValToChar(oObject['control_number']))
			cPDFBOLETO := cValToChar(oObject['formats','pdf'])
			cURLBOLETO := cValToChar(oObject['url'])     // shorten_url - URL
			dbSelectArea("YA1")
			dbSetOrder(6)
			If !(dbSeek(/*xFilial("YA1")*/XcFilial+cId))
				conout("Nao encontrou na YA1 o ID " + cId + " com a chave "+ XcFilial+cId+ " PRocutando pelo Control Number ") 
				dbSelectArea("YA1")
				dbSetOrder(3)
				If (dbSeek(/*xFilial("YA1")*/XcFilial+cCtrNum))
					If Reclock('YA1', .F.)
						YA1->YA1_SPEED  := cId
      				YA1->YA1_URLBOL := alltrim(cURLBOLETO)
				      YA1->YA1_PDFBOL := alltrim(cPDFBOLETO)
						MSUNLOCK()
					endif
				endif
			else
				lFindYA1:=.T.
			endif
			if lFindYA1
				cSeek := YA1->(YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO)
				dbSelectArea("SE1")
				dbSetOrder(1)
				If DbSeek(cSeek)
					If Reclock('SE1', .F.)
						SE1->E1_ITSSIT  := "S8"
						MSUNLOCK()
					endif
				endif
				SE1->(DbCloseArea())
				conout("##SPEEDLEED - REST - POST ## Boleto Criado "+cEvento+" Titulo  "+YA1->YA1_NUM+" / "+YA1->YA1_PREFIX )
			endif
			YA1->(DbCloseArea())
		elseif 'bank_billet.canceled' $ cEvento
			lFindYA1:=.F.
			cId := PAD(cValToChar(oObject['id']),20)
			cCtrNum:=Alltrim(cValToChar(oObject['control_number']))
			cPDFBOLETO := cValToChar(oObject['formats','pdf'])
			cURLBOLETO := cValToChar(oObject['url'])     // shorten_url - URL
			dbSelectArea("YA1")
			dbSetOrder(6)
			If !(dbSeek(/*xFilial("YA1")*/XcFilial+cId))
				conout("Nao encontrou na YA1 o ID " + cId + " com a chave "+ XcFilial+cId+ " PRocutando pelo Control Number ")
				dbSelectArea("YA1")
				dbSetOrder(3)
				If (dbSeek(/*xFilial("YA1")*/XcFilial+cCtrNum))
					If Reclock('YA1', .F.)
						YA1->YA1_SPEED  := cId
      				YA1->YA1_URLBOL := alltrim(cURLBOLETO)
				      YA1->YA1_PDFBOL := alltrim(cPDFBOLETO)
						MSUNLOCK()
					endif
				endif
			else
				lFindYA1:=.T.
			endif
			if lFindYA1
				cSeek := YA1->(YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO)
				Reclock("YA1",.F.)
				DbDelete()
				Msunlock()
				dbSelectArea("SE1")
				dbSetOrder(1)
				If DbSeek(cSeek)
					If Reclock('SE1', .F.)
						SE1->E1_ITSSIT  := ''
						SE1->E1_IDSPEED := ''
						MSUNLOCK()
					endif
				endif
				SE1->(DbCloseArea())
				conout("##SPEEDLEED - REST - POST ## Boleto Cancelado  "+cEvento+" Titulo  "+YA1->YA1_NUM+" / "+YA1->YA1_PREFIX )
			endif
			YA1->(DbCloseArea())
		elseif 'bank_billet.registered' $ cEvento
			lFindYA1:=.F.
			cId := PAD(cValToChar(oObject['id']),20)
			cCtrNum:=Alltrim(cValToChar(oObject['control_number']))
			cPDFBOLETO := cValToChar(oObject['formats','pdf'])
			cURLBOLETO := cValToChar(oObject['url'])     // shorten_url - URL
			dbSelectArea("YA1")
			dbSetOrder(6)
			If !(dbSeek(/*xFilial("YA1")*/XcFilial+cId))
				conout("Nao encontrou na YA1 o ID " + cId + " com a chave "+ XcFilial+cId+ " PRocutando pelo Control Number ") 
				dbSelectArea("YA1")
				dbSetOrder(3)
				If (dbSeek(/*xFilial("YA1")*/XcFilial+cCtrNum))
					If Reclock('YA1', .F.)
						YA1->YA1_SPEED  := cId
				      YA1->YA1_URLBOL := alltrim(cURLBOLETO)
				      YA1->YA1_PDFBOL := alltrim(cPDFBOLETO)
						MSUNLOCK()
					endif
				endif
			else
				lFindYA1:=.T.
			endif
			if lFindYA1
				cSeek := YA1->(YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO)
				Reclock("YA1",.F.)
				YA1->YA1_ITSSIT := 'S5'
				Msunlock()
				dbSelectArea("SE1")
				dbSetOrder(1)
				If DbSeek(cSeek)
					If Reclock('SE1', .F.)
						SE1->E1_ITSSIT  := 'S5'
						MSUNLOCK()
					endif
				endif
				SE1->(DbCloseArea())
				conout("##SPEEDLEED - REST - POST ## Boleto Registrado   "+cEvento+" Titulo  "+YA1->YA1_NUM+" / "+YA1->YA1_PREFIX )
			endif
			YA1->(DbCloseArea())
		endif
	endif
Return lRet

Static Function SLPay(_oObject, _oWebhook, _oChanges, oEvent_code)
	Local cId := PAD(cValToChar(_oObject['id']),20)
	Local cSeek := ''
	conout("##SPEEDLEED - REST - POST ## FUNCAO SLPAY - Entrada  com o ID "+ cId )
	dbSelectArea("YA1")
	dbSetOrder(6)
	If !(dbSeek(/*xFilial("YA1")*/XcFilial+cId))
		conout("Nao encontrou na YA1 o ID " + cId + " com a chave "+ /*xFilial("YA1")*/XcFilial+cId)
	else
		cSeek := YA1->(YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO)
		Reclock("YA1",.F.)
		YA1->YA1_ITSSIT := 'S6'
		Msunlock()
		cDtBaixa   := cValToChar(_oObject["paid_at"])  // FORMATO "2020-12-02"
		dDtBaixa   := ctod(right(cDtBaixa,2)+"/"+SubStr(cDtBaixa,6,2)+"/"+left(cDtBaixa,4))
		nVlBaixa   := _oObject["paid_amount"]
		dbSelectArea("SE1")
		dbSetOrder(1)
		If DbSeek(cSeek)
			if REALIZAB(dDtBaixa,nVlBaixa)
				conout("##SPEEDLEED - REST - POST ## FUNCAO SLPAY - Achou o Titulo na SE1   ")
			endif
		endif
	endif
	SE1->(DbCloseArea())
return

Static Function REALIZAB(dDtBaixa,nVlBaixa)
	Local aTitulo    := {}
	conout("##SPEEDLEED - REST - POST ## FUNCAO REALIZAB  " )
	lMsErroAuto := .F.
	aTitulo := {{"E1_PREFIXO" , SE1->E1_PREFIXO  , Nil    },;
		{"E1_FILIAL"   , XcFilial                    , Nil    },;
		{"E1_NUM"      , SE1->E1_NUM                 , Nil    },;
		{"E1_PARCELA"  , SE1->E1_PARCELA             , Nil    },;
		{"E1_TIPO"     , SE1->E1_TIPO                , Nil    },;
		{"AUTMOTBX"    , "NOR"                       , Nil    },;
		{"AUTBANCO"    , YA1->YA1_PORTAD             , Nil    },;
		{"AUTAGENCIA"  , YA1->YA1_AGEDEP             , Nil    },;
		{"AUTCONTA"    , YA1->YA1_CONTA              , Nil    },;
		{"AUTDTBAIXA"  , dDtBaixa                    , Nil    },;
		{"AUTDTCREDITO", dDataBase                   , Nil    },;
		{"AUTHIST"     , "BAIXA SPEED LEEF"          , Nil    },;
		{"AUTJUROS"    , 0                           , Nil,.T.},;
		{"AUTVALREC"   , nVlBaixa /*SE1->E1_VALOR*/  , Nil    }}
	MSExecAuto({|x,y| Fina070(x,y)}, aTitulo, 3)
	If !lMsErroAuto
		U_SPEEDUPF(YA1->YA1_NRDOC) // ## Grava Situação na tabela SE1. Busca situacao da YA1 que nesse ponto deve ser S6 = Liquidado
		YA1->(DbCloseArea())
		Return .T.
	else
		cError := MostraErro("/dirdoc", "error.log") // ARMAZENA A MENSAGEM DE ERRO
		ConOut(PadC("Retorno erro na rotina automatica - FINA070", 80))
		ConOut("Erro: "+ cError)
		//  CONOUT("##SPEEDLEED - REST - POST ## FUNCAO REALIZAB Erro NA BAIXA do "+SE1->E1_NUM)
	EndIf
	SE1->(DbCloseArea())
Return .F.

Static Function SLUpdate(_oObject, _oWebhook, _oChanges, oEvent_code)
	Local cId := PAD(cValToChar(_oObject['id']),20)
	Local cSeek := ''
	Local cStatus := cValToChar(_oObject['status'])
	Local cSituacao := 'S1'
	Do Case
	Case  alltrim(cStatus) == 'generating'
		cSituacao := 'S1'
	Case  alltrim(cStatus) == 'generation_failed'
		cSituacao := 'S4'
	Case  alltrim(cStatus) == 'EMITIDO'
		cSituacao := 'S3'
	Case  alltrim(cStatus) == 'validation_failed'
		cSituacao := 'S4'
	Case  alltrim(cStatus) == 'opened'
		cSituacao := 'S3'
	Case  alltrim(cStatus) == 'paid'
		cSituacao := 'S6'
	Case  alltrim(cStatus) == 'canceled'
		cSituacao := 'S10' // Baixado boleto da Speed Leef
	end case
	conout("##SPEEDLEED - REST - POST ## FUNCAO SLUpdate - ID "+ cId )
	lFindYA1:=.F.
	cCtrNum:=Alltrim(cValToChar(_oObject['control_number']))
	cPDFBOLETO := cValToChar(_oObject['formats','pdf'])
	cURLBOLETO := cValToChar(_oObject['url'])     // shorten_url - URL
	dbSelectArea("YA1")
	dbSetOrder(6)
	If !(dbSeek(/*xFilial("YA1")*/XcFilial+cId))
		conout("Nao encontrou na YA1 o ID " + cId + " com a chave "+ XcFilial+cId + " PRocutando pelo Control Number ")
		dbSelectArea("YA1")
		dbSetOrder(3)
		If (dbSeek(/*xFilial("YA1")*/XcFilial+cCtrNum))
			If Reclock('YA1', .F.)
				YA1->YA1_SPEED  := cId
				YA1->YA1_URLBOL := alltrim(cURLBOLETO)
				YA1->YA1_PDFBOL := alltrim(cPDFBOLETO)
				MSUNLOCK()
			endif
		endif
	else
		lFindYA1:=.T.
	endif
	if lFindYA1
		cSeek := YA1->(YA1_FILIAL+YA1_PREFIX+YA1_NUM+YA1_PARCEL+YA1_TIPO)
		If Reclock('YA1', .F.)
			YA1->YA1_ITSSIT := cSituacao
			Msunlock()
		EndIf
		dbSelectArea("SE1")
		dbSetOrder(1)
		If DbSeek(cSeek)
			nWtTime := 0
			lYesBlock:=.F.
			do while nWtTime<15
				if Rlock()
					Msunlock()
					nWtTime:=20
					lYesBlock:=.T.
					Exit
				endif
				Sleep(1000)
				nWtTime++
			enddo
			if lYesBlock
				If Reclock('SE1', .F.)
					SE1->E1_ITSSIT  := cSituacao
					MSUNLOCK()
				endif
			else
				conout("##SPEEDLEED - REST - POST ## FUNCAO SLUpdate - ID "+ cId + " ** NAO CONSEGUIU BLOQUEAR SE1 ** ")
			endif
		endif
	endif
	YA1->(DbCloseArea())
	conout("##SPEEDLEED - REST - POST ## FUNCAO SLUpdate - ID "+ cId + " Liberando Tabela YA1")
	SE1->(DbCloseArea())
	conout("##SPEEDLEED - REST - POST ## FUNCAO SLUpdate - ID "+ cId + " Liberando Tabela SE1")
Return .T.

/*
WSMETHOD POST WSSERVICE Produtos1
local JretBS
local cError as char
local cJson as char
local cAlias as char
local lOk as logical
local aAreaSB1 as array
Self:SetContentType("application/json")
JretBS := JsonObject():New()
cError := JretBS:fromJson( self:getContent() )
lOk := .F.
	if Empty(cError)
    cAlias := Alias()
    aAreaSB1 := SB1->( GetArea() )
		if !SB1->( DbSeek( xFilial("SB1") + JretBS["CODPRODUTO"]) )
        oModel := FwLoadModel("MATA010")
        oModel:setOperation(MODEL_OPERATION_INSERT)
        oModel:Activate()
        oModel:setValue("SB1MASTER", "B1_COD", JretBS["CODPRODUTO"])
        oModel:setValue("SB1MASTER", "B1_DESC", JretBS["PRODDESC"])
        oModel:setValue("SB1MASTER", "B1_GRUPO", JretBS["CODGRUPO"])
        oModel:setValue("SB1MASTER", "B1_TIPO", JretBS["PRODTIPO"])
        oModel:setValue("SB1MASTER", "B1_UM", JretBS["PRODUM"])
        oModel:setValue("SB1MASTER", "B1_LOCPAD", JretBS["PRODLOCPAD"])
        oModel:setValue("SB1MASTER", "B1_ORIGEM", JretBS["PRODORIGEM"])
			if oModel:VldData()
            lOk := oModel:CommitData()
            cJson := '{"CODPRODUTO":"' + SB1->B1_COD + '"';
                    + ',"msg":"'  + "Sucesso"          + '"';
                    +'}'
            ::SetResponse(cJson)
			else
            ConErr(oModel:GetErrorMessage()[MODEL_MSGERR_MESSAGE])
            SetRestFault(400)
			endif
        oModel:Destroy()
        FreeObj(oModel)
		else
        SetRestFault(400, "Produto já cadastrado: " + SB1->B1_COD)
		endif
    RestAlias(aAreaSB1)
		if !Empty(cAlias)
        DBSelectArea(cAlias)
		endif
	else
    ConErr(cError)
    setRestFault(400)
	endif
return lOk
*/



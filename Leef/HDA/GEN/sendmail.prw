
// Programa:   SendMail
// Autor:      Robert Koch
// Data:       15/01/2004
// Cliente:    Generico
// Descricao:  Rotina de envio de e-mail
//
// Historico de alteracoes:
// 05/06/2006 - Robert - Passa a enviar tambem por WorkFlow (versao 8)
// 18/07/2006 - Robert - Criada possibilidade de anexar arquivos
// 31/05/2008 - Robert - Ajustado caminho do arquivo HTML.
// 24/06/2008 - Robert - Removida parte que nao usava workflow.
//                     - Converte quebras de linha do texto original para <p> em HTML.
// 21/07/2008 - Robert - Tratamento para chamadas com parametros incompletos.
//                     - Grava alguns dados adicionais no html.
// 30/07/2008 - Robert - Nao continua se nao conseguir criar objeto HTML.
// 24/06/2009 - Robert - Criada possibilidade de definir endereco de retorno (ReplyTo).
// 07/06/2010 - Robert - Verifica a existencia do arquivo HTML.
// 10/11/2010 - Robert - Passa a informar a empresa/filial no e-mail.
// 02/06/2011 - Robert - Quebras de linha eram trocadas por tags de paragrafo no HTML. Agora sao trocadas por tags de nova linha.
//

// Exemplo de uso:
// processa ({||U_SendMail ("robert.koch@novaalianca.coop.br", "teste", "teste de envio de e-mail pelo Siga", {"arq1.txt", "arq2.txt"}, "robert.koch@novaalianca.coop.br")})

// --------------------------------------------------------------------------
user Function SendMail (_sTo, _sSubject, _sBody, _aArq, _sReplyTo, _cCCO)
local _lContinua := .T.
local _oHtml     := NIL
local _oProcess  := NIL
local _sArqHTM   := "\workflow\fontes\email_generico.htm" 

_aArq     := iif (_aArq     == NIL, {}, _aArq)
_sSubject := iif (_sSubject == NIL, "", _sSubject)
_sBody    := iif (_sBody    == NIL, "", _sBody)
if empty (_sTo) .AND. empty (_cCCO)
	_lContinua = .F.
endif

if _lContinua .and. ! file (_sArqHTM)
	u_help ("Arquivo '" + _sArqHTM + "' necessario para o envio de e-mail nao foi encontrado.")
	_lContinua = .F.
endif


if _lContinua
	procregua (2)
	incproc ("Aguarde, enviando e-mail...")
	
	// Se o texto recebido tem quebras de linha, troca-as por tags de nova linha em HTML.
	_sBody = '<p><font face="Courier New" size="2">' + _sBody
	_sBody = strtran (_sBody, chr(10), "")
	_sBody = strtran (_sBody, chr(13), "<br>")
	_sBody = _sBody + "</p>"
	
	_oProcess := Nil
	_oProcess := TWFProcess():New("SendMail", "Envio de e-mail generico" )
	_oProcess:NewTask ("TSendMail", "\workflow\fontes\email_generico.htm")
	
	If FunName() == "MAILCOMIS"
		conout("Vai anexar XLS")
		For i:=1 to 10000000
			x:=x+1
		Next
		_oProcess:AttachFile("\system\comissao.xls")
	else
		_oProcess:AttachFile(_aArq)
	endif
//	_oProcess:AttachFile("\system\TEST.png")  //20180912 marcos
	_oProcess:cSubject := _sSubject
	_oHtml :=_oProcess:oHTML
	if valtype (_oHtml) == "O"
		_oHtml:ValByName ("TITULO", _sSubject)
		_oHtml:ValByName ("TEXTO", _sBody)
/*		_oHtml:ValByName ("DataHora", dtoc (date ()) + " - " + time ())
		_oHtml:ValByName ("Usuario", cUserName)
		_oHtml:ValByName ("Rotina", FunName ())
		_oHtml:ValByName ("Environment", GetEnvServer () + " Emp/filial: " + sm0 -> m0_nome, sm0 -> m0_filial)*/ //20180911 - Marcos
		_oProcess:cTo = _sTo
		_oProcess:cBCC := _cCCO
		if valtype (_sReplyTo) == "C" .and. ! empty (_sReplyTo)
			_oProcess:cFromAddr = _sReplyTo
		endif
		conout("antes start")
		_oProcess:Start()
		
		//Delay para anexar arquivo
		If FunName() == "MAILCOMIS"
			For i:=1 to 10000000
				x:=x+1
			Next
		Endif
	endif
	_oProcess:Free()
	
	//Delay para anexar arquivo
	If FunName() == "MAILCOMIS"
		For i:=1 to 10000000
			x:=x+1
		Next
	Endif
endif
Return



/*// Programa:   SendMail
// Autor:      Robert Koch
// Data:       15/01/2004
// Cliente:    Generico
// Descricao:  Rotina de envio de e-mail
//
// Historico de alteracoes:
// 05/06/2006 - Robert - Passa a enviar tambem por WorkFlow (versao 8)
// 18/07/2006 - Robert - Criada possibilidade de anexar arquivos
// 31/05/2008 - Robert - Ajustado caminho do arquivo HTML.
// 24/06/2008 - Robert - Removida parte que nao usava workflow.
//                     - Converte quebras de linha do texto original para <p> em HTML.
// 21/07/2008 - Robert - Tratamento para chamadas com parametros incompletos.
//                     - Grava alguns dados adicionais no html.
// 30/07/2008 - Robert - Nao continua se nao conseguir criar objeto HTML.
// 24/06/2009 - Robert - Criada possibilidade de definir endereco de retorno (ReplyTo).
// 07/06/2010 - Robert - Verifica a existencia do arquivo HTML.
// 10/11/2010 - Robert - Passa a informar a empresa/filial no e-mail.
// 02/06/2011 - Robert - Quebras de linha eram trocadas por tags de paragrafo no HTML. Agora sao trocadas por tags de nova linha.
//

// Exemplo de uso:
// processa ({||U_SendMail ("robert.koch@novaalianca.coop.br", "teste", "teste de envio de e-mail pelo Siga", {"arq1.txt", "arq2.txt"}, "robert.koch@novaalianca.coop.br")})

// --------------------------------------------------------------------------
user Function SendMail (_sTo, _sSubject, _sBody, _aArq, _sReplyTo)
local _lContinua := .T.
local _oHtml     := NIL
local _oProcess  := NIL
local _sArqHTM   := "\workflow\fontes\email_generico.htm"

_aArq     := iif (_aArq     == NIL, {}, _aArq)
_sSubject := iif (_sSubject == NIL, "", _sSubject)
_sBody    := iif (_sBody    == NIL, "", _sBody)
if empty (_sTo)
	_lContinua = .F.
endif

if _lContinua .and. ! file (_sArqHTM)
	u_help ("Arquivo '" + _sArqHTM + "' necessario para o envio de e-mail nao foi encontrado.")
	_lContinua = .F.
endif
if _lContinua
	procregua (2)
	incproc ("Aguarde, enviando e-mail...")
	
	// Se o texto recebido tem quebras de linha, troca-as por tags de nova linha em HTML.
	_sBody = '<p><font face="Courier New" size="2">' + _sBody
	_sBody = strtran (_sBody, chr(10), "")
	_sBody = strtran (_sBody, chr(13), "<br>")
	_sBody = _sBody + "</p>"
	
	_oProcess := Nil
	_oProcess := TWFProcess():New("SendMail", "Envio de e-mail generico" )
	_oProcess:NewTask ("SendMail", "\workflow\fontes\email_generico.htm")
	
	If FunName() == "MAILCOMIS"
		conout("Vai anexar XLS")
		For i:=1 to 10000000
			x:=x+1
		Next
		_oProcess:AttachFile("\system\comissao.xls")
	else
		_oProcess:AttachFile(_aArq)
	endif
	_oProcess:cSubject := _sSubject
	_oHtml :=_oProcess:oHTML
	if valtype (_oHtml) == "O"
		_oHtml:ValByName ("TITULO", _sSubject)
		_oHtml:ValByName ("TEXTO", _sBody)
		_oHtml:ValByName ("DataHora", dtoc (date ()) + " - " + time ())
		_oHtml:ValByName ("Usuario", cUserName)
		_oHtml:ValByName ("Rotina", FunName ())
		_oHtml:ValByName ("Environment", GetEnvServer () + " Emp/filial: " + sm0 -> m0_nome, sm0 -> m0_filial)
		_oProcess:cTo = _sTo
		if valtype (_sReplyTo) == "C" .and. ! empty (_sReplyTo)
			_oProcess:cFromAddr = _sReplyTo
		endif
		conout("antes start")
		_oProcess:Start()
		
		
		
		//Delay para anexar arquivo
		If FunName() == "MAILCOMIS"
			For i:=1 to 10000000
				x:=x+1
			Next
		Endif
	endif
	_oProcess:Free()
	
	//Delay para anexar arquivo
	If FunName() == "MAILCOMIS"
		For i:=1 to 10000000
			x:=x+1
		Next
	Endif
endif
Return
*/



#include "protheus.ch"
#include "totvs.ch"

/**
 * Objeto para Envio de Email com layout Html
 *
 * @author Victor Hugo
 * @since 26/07/2013
 */    
user function _HtmlMail(); return
class HtmlMail from SendMail
		
	data oWfHtml hidden	
	
	method getWfHtml()
	
	method newHtmlMail() constructor
	method setValue()
	method addTableValue()
	method sendMail()
	
endClass

/**
 * Getters/ Setters
 */
method getWfHtml() class HtmlMail
return ::oWfHtml

/**
 * Construtor
 */
method newHtmlMail(cHtml) class HtmlMail
	
	default cHtml := ""
	
	::newSendMail()

	::oWfHtml := TWfHtml():new(cHtml)		
	
return

/**
 * Define valores para o Html
 */
method setValue(cVar, xValor) class HtmlMail	
	
	::oWfHtml:valByName(cVar, xValor)
	
return 

/**
 * Define valores para tabelas do Html
 */
method addTableValue(cVar, xValor) class HtmlMail	
		
	aAdd((::oWfHtml:valByName(cVar)), xValor)
	
return

/**
 * Envia o e-mail
 */
method sendMail(cTo, cCCO, cSubject, cAttach) class HtmlMail	
	
	local lSendOk := .F.
	local cBody	  := ::oWfHtml:htmlCode()	 
	
	default cSubject := ""
	default cAttach  := ""	
	
	lSendOk := ::send(cTo, cCCO, cSubject, cBody, cAttach)
	
return lSendOk

#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"
#include "ap5mail.ch"

user Function SndMail2 (_sTo, _sSubject, _sBody, _aArq, _sReplyTo, _sCabec, _sCor)
local _lContinua := .T.
local _sArqHTM   := "\workflow\fontes\email_generico.htm"
_xEmail   := _sTo//_xEmail//"tiago@dwtti.com.br"
cPass     := GetMv("MV_RELPSW")
cAccount  := GetMv("MV_RELACNT")
cServer   := GetMv("MV_RELSERV")
cAssunto  := _sSubject//"Envio automatico de aviso"
lAuth     := GetMV( 'MV_RELAUTH' )


_aRetCorpo := monta_htm(_sSubject, _sBody, _sCabec, _sCor)
cMSG := _aRetCorpo

lResult := Nil
//CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass SSL Result lResult 
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass       Result lResult
// fazendo autenticacao

If lResult .And. lAuth
	lResult := MailAuth( cAccount, cPass )
	If !lResult
		lResult := QADGetMail() // funcao que abre uma janela perguntando o usuario e senha para fazer autenticacao
	EndIf
EndIf
    conout("autenticou!")
If !lResult
	ConOut ("Problemas na conexao com o servidor de e-mail")
	return
Endif

_aArq     := iif (_aArq     == NIL, {}, _aArq)
_sSubject := iif (_sSubject == NIL, "", _sSubject)
cMSG    := iif (cMSG    == NIL, "", cMSG)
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
	ConOut ("Aguarde, enviando e-mail...")
	// Se o texto recebido tem quebras de linha, troca-as por tags de nova linha em HTML.
	cMSG = '<p><font face="Courier New" size="2">' + cMSG
	cMSG = strtran (cMSG, chr(10), "")
	//		_sBody = strtran (_sBody, chr(13), "</p><p>")
	cMSG = strtran (cMSG, chr(13), "<br>")
	cMSG = cMSG + "</p>"
	
	cMsg := cMSG
	lResult := Nil
    
    ConOut("Emails para -> " + _xEmail)
	SEND MAIL FROM cAccount ;
	TO _xEmail ;
	SUBJECT cAssunto ;
	BODY cMsg ;                           
	RESULT lResult
	            
	//BCC "claudia.lionco@dwtti.com.br" ;		       
	//	ATTACHMENT _sArqHTM ;
	
	If !lResult
		ConOut ("Erro no envio do e-mail.")
		GET MAIL ERROR cError
		MsgAlert( 'Erro de Autenticacao no Envio de e-mail antes do envio: ' + cError)  
	
	endif
	DISCONNECT SMTP SERVER  
	

	
endif             

return

static function Monta_htm(_sSubject, _sBody, _sCabec, _sCor)

_aRetorno := ""
_cCorpo := _sBody
_cCabec := _sCabec   
_cCor := _sCor 
_nomeemp = SM0->M0_NOME

_aRetorno := '<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">'
_aRetorno += '<html>'
_aRetorno += '<head>'
_aRetorno += '<meta name="GENERATOR" content="PageBreeze Free HTML Editor (http://www.pagebreeze.com)">'
_aRetorno += '<meta http-equiv="Content-Type" content="text/html;charset=ISO-8859-1" >'
_aRetorno += '<title>generico</title>'
_aRetorno += '<style>'
_aRetorno += '<!--h1 { font-family: Arial, sans-serif; font-size: 30px; color: #004080;}'
_aRetorno += 'h2 { font-family: Arial, sans-serif; font-size: 18px; color: #004080;}'
_aRetorno += 'body,p,b,i,em,dt,dd,dl,sl,caption,th,td,tr,u,blink,select,option,form,div,li { font-family: Arial, sans-serif; font-size: 12px; }'
_aRetorno += '/* IE Specific */'
_aRetorno += 'body, textarea {'
_aRetorno += '  scrollbar-3dlight-color: #808080;' 
_aRetorno += '  scrollbar-highlight-color: #808080;'
_aRetorno += '  scrollbar-face-color: #004080;'
_aRetorno += '  scrollbar-shadow-color: #808080;'
_aRetorno += '  scrollbar-darkshadow-color: #805B32;'
_aRetorno += '  scrollbar-arrow-color: #000000;'
_aRetorno += '  scrollbar-track-color: #F8EFE2;'
_aRetorno += '}'
_aRetorno += '/* END IE Specific */'
_aRetorno += '-->'
_aRetorno += '</style>'
_aRetorno += '</head>'
_aRetorno += '<body bgcolor="#ffffff" >'
_aRetorno += '<p align="center">'
_aRetorno += '<div align="center">'
_aRetorno += '<table cellspacing="1" cellpadding="3" width="100%" bgcolor="'+ _cCor + '"' + "'" 
_aRetorno += 'border="0" style="WIDTH: 863px; HEIGHT: 329px">' 
_aRetorno += '  <tr>'
_aRetorno += '    <td>&nbsp;</td></tr>'
_aRetorno += '  <tr>'
_aRetorno += '    <td bgcolor="#ffffff">'
_aRetorno += '      <p align="center">&nbsp;</p>'
//_aRetorno += '		<h1 align="left"><font size="5">PERFILCOMP</font></h1>
_aRetorno += '      <h2 align="left"><font size="3">' + _nomeemp + ' </font></h2>'
_aRetorno += '      <h3 align="left"><font face="Verdana" size="3">' + _cCabec + ' </font><font size="3">'
_aRetorno += '		</font> </h3>'
_aRetorno += '      <p align="left"><font face="Verdana">' + _cCorpo + ' <br><br></font>'
_aRetorno += '      <hr>'                                        		
_aRetorno += '      <p></p>'
_aRetorno += '      <blockquote style="MARGIN-RIGHT: 0px" dir="ltr">'
_aRetorno += '      <p align="left"><span' 
_aRetorno += '        style="WIDOWS: 2; TEXT-TRANSFORM: none; TEXT-INDENT: 0px; BORDER-COLLAPSE: separate; FONT: medium "Times New Roman"; WHITE-SPACE: normal; ORPHANS: 2; LETTER-SPACING: normal; COLOR: rgb(0,0,0); WORD-SPACING: 0px; -webkit-border-horizontal-spacing: 0px; -webkit-border-vertical-spacing: 0px; -webkit-text-decorations-in-effect: none; -webkit-text-size-adjust: auto; -webkit-text-stroke-width: 0px" '
_aRetorno += '        class=Apple-style-span><font size="2" face="Verdana"' 
_aRetorno += '       >E-mail enviado' 
_aRetorno += '        automaticamente pelo sistema de gestão.<br>Data/hora do envio: ' + dtoc (date ()) + " - " + time () + '<br></font>'
_aRetorno += '		<font size="2" face="Verdana"' 
_aRetorno += '        >Usuário logado: ' + cUserName + ' <br>Rotina: ' + FunName() + '&nbsp;&nbsp; -&nbsp;&nbsp; Ambiente:' + GetEnvServer() + ' Emp/filial: ' + _nomeemp + "/" + sm0 -> m0_filial 
_aRetorno += '      </font></span><font face="Verdana">' 
_aRetorno += '      </font>  </p></blockquote></td></tr>'
_aRetorno += '  <tr>'
_aRetorno += '      <td >'
_aRetorno += '<p align="center"><font size="2" face="Verdana">Esta é uma mensagem automática, por favor não ' 
_aRetorno += 'responda a este e-mail.</font></p>'
_aRetorno += '</body>'
_aRetorno += '</html>'   


RETURN(_aRetorno) 
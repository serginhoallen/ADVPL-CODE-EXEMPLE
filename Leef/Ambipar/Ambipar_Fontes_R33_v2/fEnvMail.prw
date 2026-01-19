#Include 'Protheus.ch'

/*
* Funcao			: fEnvMail
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 14/05/2015
* Descrição		: Função responsável pelo envio do e-mail
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/                                                                                
USER FUNCTION fEnvMail(cPara,cCC,cAssunto,cHtml,cAnexo,cFrom)

	Default cFrom	:=	AllTrim(GetMv("MV_RELFROM"))	//protheus@grupoambipar.com.br
	
	oEmail := ExEmail():New()
	oEmail:cFrom	:= cFrom
	oEmail:cTo		:= cPara
	oEmail:cCC		:= cCC
	oEmail:cSubject	:= cAssunto
	oEmail:cBody	:= cHtml
	If !Empty(cAnexo)
		oEmail:cAnexos	:= cAnexo
	EndIf
	oEmail:Envia()
RETURN()
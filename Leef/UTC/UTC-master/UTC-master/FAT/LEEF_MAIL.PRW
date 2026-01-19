#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#include "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#include "parmtype.ch"
#include "tbiconn.ch"
#Include "TOPCONN.CH"
#include "fileio.ch"



// ##################################################################################
// LEEF TECNOLOGIA -                                                               ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 18/02/2021                                                          ##
// Objetivo..: Enviar email                                                        ##
// ##################################################################################

User Function SLMAIL(c_cPara,c_cAssunto,c_cCc,c_cCCO,c_aAnexo,c_cDe,c_sArqHtml,c_cTextoSimples)
    Default c_sArqHtml      := ''
    Default c_cDe           := ''
    Default c_cTextoSimples := ''
    Private oProcess
    Private cPara           := c_cPara    
    Private cAssunto        := c_cAssunto
    Private cCc             := c_cCc
    Private cCco            := alltrim( c_cCco)
    Private aAnexo          := c_aAnexo
    Private cDe             := c_cDe
    Private cArqHTML        := c_sArqHtml
    private cTextoSimples   := c_cTextoSimples
    //Private cSerie    := c_cSerie
    Private lRetMailLF      := .T.
    //cAssunto:="*** TESTE "+cAssunto+" TESTE ****"
    SLMOne()
    // SLMTwo()
Return(lRetMailLF)

Static Function SLMOne()
    Local cMailSer
    Local cMailConta
    Local cMailSenha
    Local lMailAuth   
    Local xRet
    Local cTxtBody := ""
    Local oMailServer
    Local oMessage
    Local mtarea    := getarea()
    Local cLogoD    := ""
    Local lMv_Logod := .T.
    Local _xn
    Default cAssunto:= ""
    cLogoD := GetSrvProfString("Startpath","") + "LGRL" + cEmpAnt + cFilAnt + ".BMP"
    cLogoUP:= "LGRL" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "LGRL" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
    cMailSer	:=    Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:=    Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:=    Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:=    .T.                               // SuperGetMv( "MV_RELAUTH",,.T. )
   
    oMailServer:= TMailManager():New()
    oMailServer:SetUseTLS( .T. ) 
    oMailServer:SetUseSSL( .T. )
    if ":"$cMailSer // remove a porta
        cMailSer:=left( cMailSer, at (":",cMailSer)-1 )
    endif
    nErro := oMailServer:Init( "", cMailSer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
    oMailServer:SetSmtpTimeout( 120 )
    nErro := oMailServer:smtpconnect()
    if nErro != 0
        conout("Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( lfRet )) 
        lRetMailLF := .F.
        return .F.
    endif
    nErro := oMailServer:SetSMTPTimeout( 120 ) //seta um tempo de time out com servidor
    if nErro != 0
        conout( "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
        Alert("Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
        lRetMailLF := .F.
        return
    endif 
    nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
    if nErro != 0
        conout( "Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ) )
        alert("Falha ao conectar")
        lRetMailLF := .F.
        return .F.
     endif
    if lMailAuth
        xRet := oMailServer:SmtpAuth( cMailConta, cMailsenha )  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
        if xRet <> 0
            conout( "Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet ))
            Alert("erro autenticação")
            oMailServer:SMTPDisconnect()
            lRetMailLF := .F.
            return
        endif
    Endif
    oMessage:= TMailMessage():New() //Apos a conexão, cria o objeto da mensagem
    oMessage:Clear()  
    oMessage:cFrom           := cDe
    oMessage:cTo             := cPara
    oMessage:cCc             := cCc
    oMessage:cBcc            := cCco
    oMessage:cSubject        := cAssunto 
    oMessage:MsgBodyType( "text/html" )
/*    
/    _nHdl	:=	MemoRead(cArqHTML)
	if len(alltrim(_nHdl))<1
		msgalert ("NAo foi possivel abrir o arquivo " +  _sArq)
    endif    
    cTxtBody := _nHdl   
/// como pegar o logo padrao
 */
if !empty (cTextoSimples) 
   cTxtBody:=cTextoSimples
else

   cTxtBody:= ""
   cTxtBody += '    <head>'
   cTxtBody += '	 <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
   cTxtBody += '	 <meta charset="utf-8">'
   cTxtBody += '	 </head>'
   cTxtBody += '     <html>'
   cTxtBody += '     <body>'
   cTxtBody += '		<section>'
   cTxtBody += '		<font face="Times, Times New Roman, serif" size="2" color="#242020">'
   cTxtBody += '			<table border="0" cellpadding="2" cellspacing="1" width="100%" >'

   cTxtBody += '				<tr height="70px">'
   cTxtBody += '				  <td width="20%">'
   cTxtBody += '					<img style="width: 181px; height: 74px;" alt="STDT" src="'
   if lMv_Logod
      cTxtBody += cLogoUP
   else    
      cTxtBody += ''
   endif
   cTxtBody += '">'
   cTxtBody += '				  </td>'
   cTxtBody += '				</tr>'
   cTxtBody += '			</table>'
   cTxtBody += '	 			<table border="0" cellpadding="2" cellspacing="1" width="100%" >'
   cTxtBody += '				<tr height="5px">'
   cTxtBody += '				  <td width="80%">'
   cTxtBody += '					<span class="titulo">' + "1 TEXTO OU VARIAVEL AQUI - SE VARIAVEL POE ELA SEM AS ASPAS ." + '</span><br>'
   cTxtBody += '					<span class="titulo">' + "2 TEXTO OU VARIAVEL AQUI - SE VARIAVEL POE ELA SEM AS ASPAS ." + '</span><br>'
   cTxtBody += '					<span class="titulo">' + "3 TEXTO OU VARIAVEL AQUI - SE VARIAVEL POE ELA SEM AS ASPAS ." + '</span><br>'
   cTxtBody += '				  </td>'
   cTxtBody += '				</tr>'
   cTxtBody += '			</table>'
   cTxtBody += '		</font>'
   cTxtBody += '		</section>'
   cTxtBody += '     </body>'
   cTxtBody += '     </html>'

endif
// Tratamento das variavéis - Antes buscava de um arquivo HTM.
//    cTxtBody:=Strtran(cTxtBody,'%cNomeEmp%' , alltrim(SM0->M0_NOMECOM))
// exemplo pra substituição 
    // memowrit('c:\TOTVS\HTM'+FWTimeStamp()+'.htm',cTxtBody)
    oMessage:AttachFile(cLogoD)
    For _xn:=1 to len(aAnexo)
        oMessage:AttachFile( aAnexo[_xn] )
    Next 
    oMessage:cBody := cTxtBody
    nErro := oMessage:Send( oMailServer ) //Envia o e-mail
    If( nErro !=  0 )
        conout( "Não enviou o e-mail.", oMailServer:GetErrorString( nErro ) )
        lRetMailLF := .F.
    else
        conout("envio com sucesso")
    endif  
    restarea(mtarea)    
    nErro := oMailServer:SmtpDisconnect()
    If( nErro != 0 )
        conout( "Não desconectou."+oMailServer:GetErrorString( nErro ) )
    EndIf 
Return 


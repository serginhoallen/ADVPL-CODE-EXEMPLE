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

User Function SLMAIL(c_cPara,c_aAnexo,c_cDoc,c_cSerie)
    Local Lret:= .T.
    Private oProcess
    Private cPara     := c_cPara    
    Private cAssunto  := " RPS: "+ c_cDoc +"-" + c_cSerie // c_cAssunto
    Private cCc       := '' // c_cCc
    Private cCco      := '' // c_cCco
    Private aAnexo    := c_aAnexo
    Private cDe       := '' //c_cDe
    Private cNumNF    := c_cDoc
    Private cSerie    := c_cSerie
    Private aVarHtm   := {}
    aADD(aVarHtm,{"cNomeEmp" , SM0->M0_NOMECOM})
    aADD(aVarHtm,{"cEndEmp"  , SM0->M0_ENDENT })					
    aADD(aVarHtm,{"cCNPJEmp" , transform(SM0->M0_CGC,"@R 99.999.999/9999-99")} )
    aADD(aVarHtm,{"cIEEmp"   , SM0->M0_INSC })
    aADD(aVarHtm,{"cTelEmp"  , if(!empty(SM0->M0_TEL),transform(SM0->M0_TEL,"@R (99) 9999-9999"),"")})
    aADD(aVarHtm,{"cNumNF"   , cNumNF} )
    Lret:= SLMOne()
    // SLMTwo()
Return(Lret)

Static Function SLMOne()
    Local cMailSer
    Local cMailConta
    Local cMailSenha
    Local lMailAuth   
    Local xRet
    Local lRet := .T.
    Local cTxtBody := ""
    Local oMailServer
    Local oMessage
    Local mtarea    := getarea()
    Local cLogoD    := ""
    Local lMv_Logod := .T.
    Local _xn
    Default cAssunto:= ""
    cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
    cMailSer	:=    "smtp.gmail.com"                  // Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:=    "leefremetente@gmail.com"         // Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:=    "23.368.068/0001-23"              // Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:=    .T.                               // SuperGetMv( "MV_RELAUTH",,.T. )
   
    oMailServer:= TMailManager():New()
    oMailServer:SetUseTLS( .T. ) 
    oMailServer:SetUseSSL( .F. )
    if ":"$cMailSer // remove a porta
        cMailSer:=left( cMailSer, at (":",cMailSer)-1 )
    endif
    nErro := oMailServer:Init( "", cMailSer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
    oMailServer:SetSmtpTimeout( 120 )
    nErro := oMailServer:smtpconnect()
    if nErro != 0
        conout("Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( lfRet )) 
        return .F.
    endif
    nErro := oMailServer:SetSMTPTimeout( 120 ) //seta um tempo de time out com servidor
    if nErro != 0
        conout( "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
        Alert("Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
         Return .f.
    endif 
    nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
    if nErro != 0
        conout( "Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ) )
        alert("Falha ao conectar")
        return .F.
     endif
    if lMailAuth
        xRet := oMailServer:SmtpAuth( cMailConta, cMailsenha )  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
        if xRet <> 0
            conout( "Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet ))
            Alert("erro autenticação")
            oMailServer:SMTPDisconnect()
            return .F.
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
    _sArq := "\workflow\htm\speedleef.htm"
    _nHdl	:=	MemoRead(_sArq)
	if len(alltrim(_nHdl))<1
		msgalert ("NAo foi possivel abrir o arquivo " +  _sArq)
    endif    
    cTxtBody := _nHdl   

/// como pegar o logo padrao
 */
   
cTxtBody:= ""
cTxtBody += '     <head>'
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
    cTxtBody += cLogoD
else   
    cTxtBody += 'http://www.stadtbus.com.br/capa/imagens/logo-azul.png'
endif
cTxtBody += '">'
cTxtBody += '				  </td>'
cTxtBody += '				  <td width="65%">'
cTxtBody += '					<span class="nome_emp">%cNomeEmp%</span><br>'
cTxtBody += '				  	<span class="end_emp">%cEndEmp%</span><br>'
cTxtBody += '				  	<span class="cid_emp">%cCidEmp% - %cEstEmp%</span><br>'
cTxtBody += '				  	<span class="cep_emp">%cCepEmp%</span><br>'
cTxtBody += '				  	<span class="cgc_emp">CNPJ: %cCNPJEmp% - IE: %cIEEmp% - Telefone: %cTelEmp% </span>'
cTxtBody += '					</td>'
cTxtBody += '				</tr>'
cTxtBody += '			</table>'
cTxtBody += '	 			<table border="0" cellpadding="2" cellspacing="1" width="100%" >'
cTxtBody += '				<tr height="5px">'
cTxtBody += '				  <td width="80%">'
cTxtBody += '					<span class="titulo">Segue abaixo a relação dos de RPS,XML e Boleto Nota Fiscal.</span><br>'
cTxtBody += '					<span class="titulo">Referentes a RPS Nº: %cNumNF% </span><br>'
cTxtBody += '					<span class="titulo">Para sua comodidade e também com a finalidade de contornar possíveis extravios, %cNomeEmp% disponibiliza em anexo, o boleto de cobrança.</span><br>'
cTxtBody += '					<span class="titulo">Dúvidas entre em contato conosco:  (51) 2107.2100.</span><br>'
cTxtBody += '					</br>'
cTxtBody += '					<span class="titulo">Financeiro %cNomeEmp%</span><br>'
cTxtBody += '					<span class="titulo">(51) 2107.2100</span><br>'
cTxtBody += '				  </td>'
cTxtBody += '				</tr>'
cTxtBody += '			</table>'
cTxtBody += '          <p><a href="http://www.stadtbus.com.br/"><font color="#43648B">www.stadtbus.com.br</font></a> / <a href="mailto:financeiro@stadtbus.com.br"><font color="#43648B">financeiro@stadtbus.com.br</font></a></p>'
cTxtBody += '		</font>'
cTxtBody += '		</section>'
cTxtBody += '     </body>'
cTxtBody += '     </html>'

// Tratamento das variavéis - Antes buscava de um arquivo HTM.
    cTxtBody:=Strtran(cTxtBody,'%cNomeEmp%' , alltrim(SM0->M0_NOMECOM))
    cTxtBody:=Strtran(cTxtBody,'%cEndEmp%'  , alltrim(SM0->M0_ENDENT))
    cTxtBody:=Strtran(cTxtBody,'%cCNPJEmp%' , transform(SM0->M0_CGC,"@R 99.999.999/9999-99"))
    cTxtBody:=Strtran(cTxtBody,'%cIEEmp%'   , SM0->M0_INSC)
    cTxtBody:=Strtran(cTxtBody,'%cCidEmp%'   , SM0->M0_CIDENT)
    cTxtBody:=Strtran(cTxtBody,'%cEstEmp%'   , SM0->M0_ESTENT)
    cTxtBody:=Strtran(cTxtBody,'%cCepEmp%'   , SM0->M0_CEPENT)
    cTxtBody:=Strtran(cTxtBody,'%cTelEmp%'  , if(!empty(SM0->M0_TEL),SM0->M0_TEL,""))
    cTxtBody:=Strtran(cTxtBody,'%cNumNF%'   , cNumNF)
    memowrit('c:\temp\HTM'+FWTimeStamp()+'.htm',cTxtBody)
    oMessage:AttachFile(cLogoD)
    For _xn:=1 to len(aAnexo)
        oMessage:AttachFile( aAnexo[_xn] )
    Next 
    oMessage:cBody := cTxtBody
    nErro := oMessage:Send( oMailServer ) //Envia o e-mail
    If( nErro !=  0 )
        conout( "Não enviou o e-mail.", oMailServer:GetErrorString( nErro ) )
        lRet := .F.
    else
        conout("envio com sucesso")
    endif  
    restarea(mtarea)    
    nErro := oMailServer:SmtpDisconnect()
    If( nErro != 0 )
        conout( "Não desconectou."+oMailServer:GetErrorString( nErro ) )
    EndIf 
Return lRet

/*
Static Function SLMTwo()
Local _xn
        oProcess := TWFProcess():New( "ENVIA_RPSCOB", "ENVIO EMAIL DE RPS E BOLETO" )
		oProcess:NewTask( "ENVIA RPSCOB", "\workflow\htm\speedleef.htm" )		
		oProcess:cSubject := " RPS: "+ cNumNF +"-" + cSerie
    	oProcess:cFromName := "SpeedLeef"
        For _xn:=1 to len(aAnexo)
		    oProcess:AttachFile(aAnexo[_xn] )
        Next
		oHTML := oProcess:oHTML
        oHtml:ValByName("cNomeEmp" , SM0->M0_NOMECOM)
        oHtml:ValByName("cEndEmp"  , SM0->M0_ENDENT)					
        oHtml:ValByName("cCNPJEmp" , transform(SM0->M0_CGC,"@R 99.999.999/9999-99"))
        oHtml:ValByName("cIEEmp"   , SM0->M0_INSC)
        oHtml:ValByName("cTelEmp"  , if(!empty(SM0->M0_TEL),transform(SM0->M0_TEL,"@R (99) 9999-9999"),""))
        oHtml:ValByName("cNumNF"   , cNumNF)
		oProcess:cTo := cPara
		oProcess:Start("\workflow\copia")			
		//oProcess:Free()
		//oProcess:Finish()
return 
*/

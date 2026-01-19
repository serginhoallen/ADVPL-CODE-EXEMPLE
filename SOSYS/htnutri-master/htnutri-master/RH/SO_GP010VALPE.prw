/*/{Protheus.doc} User Function nomeFunction
    (long_description)
    @type  Function
    @author user
    @since 22/07/2020
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
User Function GP010VALPE() //GP010AGRV()
    //parametros
    //email
    Local   cSMTP           := SuperGetMV("MV_SOSMT","smtp.gmail.com")
    Local   cPort           := SuperGetMV("MV_SOPOR","587")
    Local   cMail           := SuperGetMV("MV_SOMAI", "ht@htnutri.com.br")
    Local   cPass           := SuperGetMV("MV_SOPAS", "05252578") 
    //Local   cTemplate       := SuperGetMV("MV_SOTMP", "")
    Local   cAssunto        := SuperGetMV("MV_SOASS", "Troca de função")
    Local   cHeader         := SuperGetMV("MV_SOHEA", "Troca de funçãoo")
    Local   cCC             := SuperGetMV("MV_SOECC","christian.francisco@sosys.com.br") // ";tes@mail;test1@mail;test4@mail"
    Local   cFilName        := FWFilialName()
    //
    Local   cDest           := "juan.amarante@sosys.com.br"
    Local   cHtml           := ""
    Local   cMsg            := ""
    Local   nTimeout        := 0
    Local   xRet
    Local   oServer, oMessage
    Local   cFile           := "\RES_GP010VALPE\htnutri_logo.jpg"
    Local   cNL             += CHR(10) + CHR(13)
    
    Conout("Inicio do processo de envio de email sobre " + cAssunto + " para " +  "." )
    

    cHtml := ' <html> ' + cNL
    cHtml += '     <head> ' + cNL
    cHtml += '         <title>HT Nutri</title> ' + cNL
    cHtml += '         <style> ' + cNL
    cHtml += '             h3 { ' + cNL
    cHtml += '                 text-align: center ' + cNL
    cHtml += '             } ' + cNL
    cHtml += '         </style> ' + cNL
    cHtml += '     </head> ' + cNL
    cHtml += '     <body> ' + cNL
    cHtml += '         <img src="htnutri_logo.jpeg" alt="" width="50" height="50"> ' + cNL
    cHtml += '         <h4>'+ cFilName + '</h4> '  + cNL // filial + cNL
    cHtml += '         <form action="mailto:'+cDest+'" method="POST" name="FrontPage_Form1"> ' + cNL
    cHtml += '             <h3>'+cAssunto+'</h3> ' + cNL
    cHtml += '             <p>O funcionario '+ SRA->RA_NOME +' da matricula '+ SRA->RA_COD +' alterou da função ' + cNL
    cHtml += '                 '+SR7->R7_DESCFUN+' para a função '+M->R7_DESCFUN+' na data '+M->R7_DATA+'.          '  + cNL
    cHtml += '                    ' + cNL
    cHtml += '                    ' + cNL
    cHtml += '                 '+M->R7_DESCFUN+''  + cNL //função antiga
    cHtml += '             </p> '  + cNL
    cHtml += '             <input type="submit" name="B1" value="Enviar"> ' + cNL
    cHtml += '         </form> ' + cNL
    cHtml += '     </body> ' + cNL
    cHtml += ' </html> ' + cNL
    
    nTimeout := 60 // define the timout to 60 seconds
    
    oServer := TMailManager():New()
    
    oServer:SetUseSSL( .F. )
    oServer:SetUseTLS( .F. )
    
    if nSendSec == 0
        nSendPort := 25 //default port for SMTP protocol
    elseif nSendSec == 1
        nSendPort := 465 //default port for SMTP protocol with SSL
        oServer:SetUseSSL( .T. )
    else
        nSendPort := 587 //default port for SMTPS protocol with TLS
        oServer:SetUseTLS( .T. )
    endif
    
    // once it will only send messages, the receiver server will be passed as ""
    // and the receive port number won't be passed, once it is optional
    xRet := oServer:Init( "", cSMTP, cMail, cPass, , cPort )
    if xRet != 0
    cMsg := "Não foi possivel iniciar o servidor SMTP: " + oServer:GetErrorString( xRet )
    conout( cMsg )
    return
    endif
    
    // the method set the timout for the SMTP server
    xRet := oServer:SetSMTPTimeout( nTimeout )
    if xRet != 0
        cMsg := "Could not set " + cProtocol + " timeout to " + cValToChar( nTimeout )
        conout( cMsg )
    endif
    
    // estabilish the connection with the SMTP server
    xRet := oServer:SMTPConnect()
    if xRet <> 0
        cMsg := "Não foi possivel conectar ao servidor SMTP: " + oServer:GetErrorString( xRet )
        conout( cMsg )
        return
    endif
    
    // authenticate on the SMTP server (if needed)
    xRet := oServer:SmtpAuth( cMail, cPass )
    if xRet <> 0
        cMsg := "Não foi possivel autenticar com o servidor SMTP: " + oServer:GetErrorString( xRet )
        conout( cMsg )
        oServer:SMTPDisconnect()
        return
    endif
    
    oMessage := TMailMessage():New()
    oMessage:Clear()
    
    oMessage:cDate := cValToChar( Date() )
    oMessage:cFrom := cMail
    oMessage:cTo := cDest
    oMessage:cSubject := cAssunto
    oMessage:cBody := cHtml
    xRet := oMessage:AttachFile( cFile )
    if xRet < 0
        cMsg := "Não foi possivel inserir arquivo " + cFile
        conout( cMsg )
    endif
    
    xRet := oMessage:Send( oServer )
    if xRet <> 0
        cMsg := "Não foi possivel enviar a mensagem: " + oServer:GetErrorString( xRet )
        conout( cMsg )
    endif
    
    xRet := oServer:SMTPDisconnect()
    if xRet <> 0
        cMsg := "Não foi possivel desconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
        conout( cMsg )
    endif

Return

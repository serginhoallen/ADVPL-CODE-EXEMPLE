#Include "PROTHEUS.CH"
#include "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ CBRA030  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/04  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para notificar compradores caso nao tenha confirmacao¦¦¦
¦¦¦de recebimento                                                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function CBRA030
    local cQuery := ""
    Local cEoL   := chr(13)+chr(10)
    local nDif := GetMv("MV_XNTCOM",,0) // Quantidade de dias para notificar comprador o nao recebimento
    local dDataLim := DaySub(Date(),nDif)


    cQuery := "SELECT " + cEoL
    cQuery += "ZZH.ZZH_FILIAL, " + cEoL
    cQuery += "ZZH.ZZH_NUM, " + cEoL
    cQuery += "ZZH.ZZH_FORNEC, " + cEoL
    cQuery += "ZZH.ZZH_LOJA, " + cEoL
    cQuery += "ZZH.ZZH_EMAIL, " + cEoL
    cQuery += "ZZH.ZZH_EMISSA "+ cEoL
    cQuery += "FROM " +RetSqlName("ZZH")+ " ZZH" + cEoL
    cQuery += "WHERE ZZH.D_E_L_E_T_ <> '*' " + cEoL
    cQuery += "AND ZZH.ZZH_EMISSA < " + DtoS(dDataLim) + cEoL
    cQuery += "AND ZZH.ZZH_ELIMIN <> 'T' " + cEoL


    MemoWrite("C:\temp\CBRA030.TXT",cQuery)

    cQuery := ChangeQuery(cQuery)

    if Select("XZZH") > 0
        XZZH->(DbCloseArea())
    endif

    TcQuery cQuery New Alias "XZZH"

    While !XZZH->(EoF())
        fWorkFlow(XZZH->ZZH_FILIAL,XZZH->ZZH_NUM,XZZH->ZZH_FORNEC,XZZH->ZZH_LOJA,XZZH->ZZH_EMAIL,XZZH->ZZH_EMISSA)
        XZZH->(DbSkip())
    enddo

return

static function fWorkFlow(pdFilial,pdNumero,pdForn,pdLoja,Mail,dtEnvio)
    local aArea := GetArea()
    //Dados envio e-mail
    local oServer  := Nil
    local oMessage := Nil
    local nErr     := 0
    local cPopAddr  := ""   // Endereco do servidor POP3
    local cSMTPAddr := AllTrim(GetMv('MV_XNRSMTP',,"smtp.office365.com:587")) //AllTrim(GetMv('MV_RELSERV'))   // Endereco do servidor SMTP
    local cPOPPort  := GetMv("MV_XNRPOP",,995)            // Porta do servidor POP
    local cSMTPPort := GetMv("MV_XNRSMTP",,587)            // Porta do servidor SMTP
    local cUser     := AllTrim(GetMv('MV_XNRUSR',,"noreply@triunfoconcebra.com.br"))   //  AllTrim(GetMv('MV_RELACNT'))   // Usuario que ira realizar a autenticacao
    local cPass     := AllTrim(GetMV("MV_XNRPSS",,"C0nc@2020"))   //AllTrim(GetMV('MV_RELAPSW'))   // Senha do usuario
    local nSMTPTime := GetMV("MV_RELTIME")            // Timeout SMTP
    local lSSL      := GetMV("MV_XNRSSL",,.T.)             // SSL
    local lTLS		:= GetMV("MV_XNRTLS",,.T.)			  // TLS
    local lAuth     := GetMV("MV_XNRAUTH",,.T.)			 //  Auth?

    local cEvento := "986" //PEDIDO DE COMPRAS NAO RECEBIDO PELO FORNECEDOR

    local cAssunto :=  "Pedido de Compras "+pdFilial+"-"+pdNumero+" não foi recebido pelo fornecedor"
    local cCC  := ""
    local cBcc := ""
    local cFile := ""
    local cBody := ""
    local cMailRespo := getMv("MV_XERESP",,"marcelo.almeida@triunfoconcebra.com.br")

    local pdComprador
    local pdMailCom

    DbSelectArea("SC7")
    SC7->(DbSetOrder(1))//C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
    SC7->(DbGotop())

    if SC7->(DbSeek(pdFilial+pdNumero))
        pdComprador := alltrim(UsrFullName(SC7->C7_USER))
        pdMailCom := alltrim(UsrRetMail(SC7->C7_USER))
    endif

    cCC += pdMailCom + ";"
    //Evento
    DbSelectArea("SAN")
    SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

    if SAN->(DbSeek(xFilial("SAN") + cEvento ))


        while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + cEvento
            cCC += AllTrim(UsrRetMail(SAN->AN_USER)) + ";"
            SAN->(DbSkip())
        enddo
    endif


    cBody	 := " <html> "
    cBody	 += " <head> "
    cBody	 += " <meta charset='utf-8'> "
    cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "
    cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "
    cBody	 += " <title>Simple Theme</title> "
    cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "
    cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "
    cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "
    cBody	 += " <!--[if lt IE 9]> "
    cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "
    cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "
    cBody	 += "     <![endif]--> "
    cBody += '<style>'
    cBody += 'table, th, td {'
    cBody += 'border: 1px solid black;'
    cBody += 'border-collapse: collapse;'
    cBody += '} '
    cBody += 'th, td { '
    cBody += 'padding: 5px; '
    cBody += '} '
    cBody += '</style> '
    cBody	 += " </head> "
    cBody	 += " <body> "  // height: 149px; width: 1216px;
        //		cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-image: url(http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg); border: 0px solid black; '> "
    cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
    cBody	 += " <p> " + cAssunto + " </p>
    cBody	 += " </div > "
    cBody	 += " <div class='container' > "
    cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
    cBody	 += "       <table border='0'> "
    cBody	 += "         <tbody> "
    cBody	 += "           <tr> "
    cBody	 += "            <td width='159'>Pedido:</td> "
    cBody	 += "            <td width='448' style = ' font-size: 150%; color: blue'  > <b>" + pdFilial + " - " + pdNumero + " </b></td> "
    cBody	 += "        	</tr> "
    cBody	 += "        	<tr> "
    cBody	 += "            <td>Fornecedor:</td> "
    cBody	 += "            <td>" + pdForn + "/" + pdLoja + " - " + AllTrim(Posicione("SA2",1,xFilial("SA2")+pdForn + pdLoja,"A2_NOME")) + " </td> "
    cBody	 += "          	 <td>Data Envio:</td> "
    cBody	 += "          	 <td>" + DtoC(StoD(dtEnvio)) + "</td> "
    cBody	 += "      	    </tr> "
    cBody	 += "           <tr> "
    cBody	 += "            <td>Cnpj:</td> "
    cBody	 += "            <td>"+alltrim(transform(Posicione("SA2",1,xFilial("SA2")+pdForn + pdLoja,"A2_CGC"),"@R 99.999.999/9999-99"))+"</td> "
    cBody	 += "            <td>E-mail Fornecedor: </td> "
    cBody	 += "            <td><b>" + AllTrim(Mail) + "</b></td> "
    cBody	 += "           </tr> "
    cBody	 += "           <tr> "
    cBody	 += "            <td>Comprador:</td> "
    cBody	 += "            <td>"+alltrim(pdComprador)+"</td> "
    cBody	 += "            <td>E-mail Comprador: </td> "
    cBody	 += "            <td><b>" + AllTrim(pdMailCom) + "</b></td> "
    cBody	 += "           </tr> "

    cBody	 += "     </tbody> "
    cBody	 += "     </table> "
    cBody	 += " <br><br><i> <b>IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente. Caso tenha recebido por engano avisem-nos através do número (62)3623-8989 ou pelo e-mail: "+cMailRespo+". (CBRA030) </i><br><br>"
    cBody	 += " </body> "
    cBody	 += " </html> "

    nPos := At(":",cSMTPAddr)
    if nPos > 0
        cSMTPAddr := SubStr(cSMTPAddr,1,nPos - 1)
    endif

    nPos := At(":",cPopAddr)
    if nPos > 0
        cPopAddr := SubStr(cPopAddr,1,nPos - 1)
    endif

    // Instancia um novo TMailManager
    oServer := tMailManager():New()
    //oServer:set(lAuth)// Usa Auth?
    oServer:setUseSSL(lSSL)// SSL?
    oServer:SetUseTLS(lTLS)// TLS?
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

    // Define o Timeout SMTP
    if oServer:SetSMTPTimeout(nSMTPTime) != 0

        lEnvio := .F.
    endif

    // Conecta ao servidor
    nErr := oServer:smtpConnect()
    if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.
    endif

    // Realiza autenticacao no servidor
    nErr := oServer:smtpAuth(cUser, cPass)
    if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.

    endif

    // Cria uma nova mensagem (TMailMessage)
    oMessage 		  := tMailMessage():new()
    oMessage:clear()
    oMessage:cFrom    := AllTrim(cUser)
    oMessage:cTo      := cCC
    oMessage:cCC      := '' //AllTrim(GetMv("MV_RELFROM"))
    oMessage:cBCC     := cBcc
    oMessage:cSubject := cAssunto
    oMessage:cBody    := cBody

    if !Empty(cFile) .And. oMessage:AttachFile( cFile ) < 0
        lEnvio := .F.
    endif

    // Envia a mensagem
    nErr := oMessage:send(oServer)

    if nErr <> 0
        //if lGrvLog
        //    u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
        //endif
        //MsgInfo()
        oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")
        lEnvio := .F.

    endif

    // Disconecta do Servidor
    oServer:smtpDisconnect()

    restArea(aArea)
return
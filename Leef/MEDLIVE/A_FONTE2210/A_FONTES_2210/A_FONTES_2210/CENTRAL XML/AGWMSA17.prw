#include "topconn.ch"
#include "totvs.ch"
/*/{Protheus.doc} AGWMSA17
Função para enviar endereços do Protheus - De Para - WMS Spark
@type function
@version 
@author Marcelo Alberto Lauschner
@since 01/08/2020
@return return_type, return_description
/*/
User Function AGWMSA17()

    Local       cQry

    cQry := "SELECT B1_COD,BF_LOTECTL,BF_LOCALIZ,BF_QUANT"
    cQry += "  FROM " + RetSqlName("SBF") + " BF, " + RetSqlName("SB1") + " B1 "
    cQry += " WHERE B1.D_E_L_E_T_ =' ' "
    cQry += "   AND B1_COD = BF_PRODUTO "
    cQry += "   AND B1_FILIAL = '" + xFilial("SB1") + "' "
    cQry += "   AND BF.D_E_L_E_T_ = ' ' "
    cQry += "   AND BF_QUANT > 0 "
    cQry += "   AND BF_LOCALIZ NOT IN('WMS-SPARK')" 
    cQry += "   AND BF_LOCAL IN " + FormatIn(GetNewPar("MVSPARKARM","01#40"),"#")"
    cQry += "   AND BF_FILIAL = '"+ xFilial("SBF") + "' "
    // Soma com os endereços já migrados 
    cQry += "UNION ALL "
    cQry += "SELECT B1_COD,BF_LOTECTL,BF_LOCALIZ,BF_QUANT"
    cQry += "  FROM T_SPARK_SBF_01 BF, " + RetSqlName("SB1") + " B1 "
    cQry += " WHERE B1.D_E_L_E_T_ =' ' "
    cQry += "   AND B1_COD = BF_PRODUTO "
    cQry += "   AND B1_FILIAL = '" + xFilial("SB1") + "' "
    cQry += "   AND BF.D_E_L_E_T_ = ' ' "
    cQry += "   AND BF_QUANT > 0 "
    cQry += "   AND BF_LOCAL IN " + FormatIn(GetNewPar("MVSPARKARM","01#40"),"#")"
    cQry += "   AND BF_FILIAL = '"+ xFilial("SBF") + "' "
    cQry += " ORDER BY B1_COD,BF_LOCALIZ "

    TcQuery cQry New Alias "QSBF"

    While !Eof()

        DbSelectArea("SB1")
        DbSetOrder(1)
        If DbSeek(xFilial("SB1")+QSBF->B1_COD)
           // U_AGWMSA02(.T./*lExecAuto*/,.F. /*lIsNewPrd*/)

            sfcreateStockUnitOnStorageLocation(QSBF->BF_LOCALIZ,QSBF->B1_COD,QSBF->BF_LOTECTL,QSBF->BF_QUANT)
        Endif
        DbSelectArea("QSBF")
        DbSkip()
    Enddo
    QSBF->(DbCloseArea())
Return

/*/{Protheus.doc} sfcreateStockUnitOnStorageLocation
Função que chama o Webservice que executa o De/Para dos endereços e saldos de produtos 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInslName, character, param_description
@param cInArticleRef, character, param_description
@param cInLotRef, character, param_description
@param nInAmout, numeric, param_description
@return return_type, return_description
/*/
Static Function sfcreateStockUnitOnStorageLocation(cInslName,cInArticleRef,cInLotRef,nInAmout)

    // Variável Array
    Local	aOps
    Local	aReturn			:= {}
    // Variável Caractere
    Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
    Local	cUrl			:= cUrlWsSpark + "ManageInventoryBean?wsdl"
    Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time()
    Local	cSoapMsg		:= ""
    Local	cXml
    // Variável Numérica
    Local	nPosArticleRef	:= 1
    Local	nPosAmount		:= 2
    Local	nPosItem		:= 3
    Local	nPosBatchRef	:= 4
    Local 	nPosshopStorLoc	:= 5
    // Variável Numérica de Loop
    Local	iZ
    Local	iV
    // Variável Objeto
    Local	oWsdl 			:= TWsdlManager():New()
    Local	oXml
    // Variáel Indefinida
    Local	xRet

    If GetNewPar("MVSPARKSSL",.T.)
		oWsdl:lSSLInsecure := .T.
	Endif 

    oWsdl:SetAuthentication(cWsUsr , cWsPsw)

    xRet	:= oWsdl:ParseURL(cUrl)

    If !xRet
        //ConOut( "Erro ParserURL: " + oWsdl:cError )
        MsgAlert("Erro ParseURL: " + oWsdl:cError)
        Return .F.
    Endif

    aOps := oWsdl:ListOperations()

    If Len( aOps ) == 0
        //ConOut( "Erro ListOperations: " + oWsdl:cError )
        MsgAlert("Erro ListOperations: " + oWsdl:cError)
        Return .F.
    Endif

    xRet := oWsdl:SetOperation( "createStockUnitOnStorageLocation" )

    If !xRet
        //ConOut( "Erro SetOperation: " + oWsdl:cError )
        MsgAlert("Erro SetOperation: " + oWsdl:cError)
        Return .F.
    Endif



    cSoapMsg	:= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ws="http://ws.inventory.los.linogistix.de/">'
    cSoapMsg	+= '<soapenv:Header/>'
    cSoapMsg	+= ' <soapenv:Body>'
    cSoapMsg	+= '  <ws:createStockUnitOnStorageLocation>'

    // (String) username: usuário, exemplo: “admin”;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <username>'+cWsUsr+'</username>'

    // (String) password: senha, exemplo: “admin”;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <password>'+cWsPsw+'</password>'

    // clientRef (String): Nome do armazém\depósito cadastrado previamente no WMS (Solicitar o mesmo para a Spark no inicio da integração);
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <clientRef>'+cClientNumber+'</clientRef>'

    //slName(String): Endereço antigo do ERP;
    cSoapMsg    += '         <!--Optional:-->
    cSoapMsg	+= '         <slName>'+Alltrim(cInslName)+'</slName>'

    //articleRef(String): Código do produto
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <articleRef>'+Alltrim(cInArticleRef)+'</articleRef>'

    //lotRef(String): Lote do produto no endereço
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <lotRef>'+Alltrim(cInLotRef)+'</lotRef>'

    //amount(String): Quantidade do produto;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <amount>'+cValToChar(nInAmout)+'</amount>'

    //untiLoadRef(String): unitizador criado no WMS, deve ser passado o endereço do ERP novamente;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= '         <unitLoadRef>'+Alltrim(cInslName)+'</unitLoadRef>'

    cSoapMsg	+= '      </ws:createStockUnitOnStorageLocation>'
    cSoapMsg	+= '   </soapenv:Body>'
    cSoapMsg	+= '</soapenv:Envelope>'


    //ConOut("---------------------")
    //ConOut("SendSoapMsg - createStockUnitOnStorageLocation")
    //ConOut(cSoapMsg)
    //ConOut("---------------------")
    cTime	+= 	cSoapMsg

    // Envia a mensagem SOAP ao servidor
    xRet := oWsdl:SendSoapMsg(cSoapMsg)


    If !xRet
   /*     //ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
        Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),cTime,{"ok"},3)
        MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
        MemoWrite("c:\temp\send_soap_"+cInArticleRef+".txt",cSoapMsg)
        ShellExecute("open","c:\temp\send_soap_"+cInArticleRef+".txt","","c:\temp\send_soap_"+cInArticleRef+".txt",1)*/
        Return .F.
    Endif

    // Pega a mensagem de resposta
    //ConOut("---------------------")
    //ConOut("GetSoapResponse")
    oXML := TXMLManager():New()
    cXml	:= oWsdl:GetSoapResponse()

    cTime	+= 	cXml

    //ConOut( cXml )

    // Pega a mensagem de resposta parseada
    //ConOut("---------------------")
    //ConOut("GetParsedResponse")
    //ConOut( oWsdl:GetParsedResponse() )

    //MsgInfo(oWsdl:GetParsedResponse(),ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

    cTime	+= oWsdl:GetParsedResponse()
    //ConOut("---------------------")

    If !oXML:Parse( cXML )
        //ConOut( "Erro oXmlParse: " + oWsdl:cError )
        cTime	+= oWsdl:cError
        MsgAlert(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
        Return .F.
    Endif

    sfDebugXml(oXML,@aReturn,"return")

    // Exibe os retornos
    For iZ := 1 To Len(aReturn)
        If aReturn[iZ] == "true"

        ElseIf aReturn[iZ] == "false"
            MsgInfo("Erro para inclusão",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
        Endif

    Next

    cTime		+= CRLF+"Hora Fim " + DTOC(Date()) + " - " + Time()
    //ConOut(cTime)
    MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

Return .T.

/*/{Protheus.doc} sfDebugXml
Função que faz o Parser do XML retornardo pelo WMS 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param oXML, object, param_description
@param aReturn, array, param_description
@param cTagSearch, character, param_description
@return return_type, return_description
/*/
Static Function sfDebugXml(oXML,aReturn,cTagSearch)

    // Variável Caractere
    Local 	cTextOut	:= ""
    // Variável Lógica
    Local	lLoop
    Local	lRet1
    Local	lRet2
    // Variável Numérica
    Local	nLen
    Local 	nI
    // Variavel indefinida
    Local	xRet


    lLoop := .T.
    while lLoop
        cTextOut += "Name: " + oXML:CNAME + CRLF
        cTextOut += "Path: " + oXML:CPATH + CRLF
        cTextOut += "Value: " + oXML:CTEXT + CRLF
        If oXML:CNAME == cTagSearch
            Aadd(aReturn,oXML:CTEXT)
        Endif
        xRet := oXML:DOMHasAtt() //Retorna verdadeiro (.T.) caso possua algum atributo. Caso contrário, falso (.F.).
        if !xRet
            cTextOut += "No attributes" + CRLF
        else
            If  oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
                xRet := oXML:DOMGetAttArray()
                nLen := Len( xRet )
                cTextOut += cValToChar( nLen ) + " attributes:" + CRLF
                for nI := 1 to nLen
                    cTextOut += "Attribute " + cValToChar( nI ) + CRLF
                    cTextOut += "Name: " + xRet[nI][1] + CRLF
                    cTextOut += "Value: " + xRet[nI][2] + CRLF
                    cTextOut += ""
                next nI
            Endif
        endif
        xRet := oXML:DOMHasNextNode() //O método verifica na árvore do XML se existe um próximo nó no mesmo nível do nó atual
        cTextOut += "Next node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

        xRet := oXML:DOMHasPrevNode()
        cTextOut += "Previous node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

        xRet := oXML:DOMHasParentNode()
        cTextOut += "Parent node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

        xRet := oXML:DOMHasChildNode()
        cTextOut += "Children node: " + IIf( xRet == .T., "Yes", "No" ) + CRLF

        xRet := oXML:DOMChildCount()
        cTextOut += "# of Children: " + cValToChar( xRet ) + CRLF

        if oXML:DOMHasChildNode()
            xRet := oXML:DOMChildNode()
        elseif oXML:DOMHasNextNode()
            xRet := oXML:DOMNextNode()
        else
            lRet1 := oXML:DOMParentNode()
            if lRet1
                lRet2 := oXML:DOMNextNode()

                while !lRet2
                    lRet1 := oXML:DOMParentNode()
                    lRet2 := oXML:DOMNextNode()

                    if !lRet1 .And. !lRet2
                        //Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
                        Return
                    endif
                enddo
                loop
            else
                cTextOut += "Error not possible, once it came from a parent" + CRLF
                //Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
                Return
            endif
        Endif

        If xRet == .F.
            cTextOut += "Error: " + oXML:Error() + CRLF
            //Aviso("Leitura do XML - Debug!",cTextOut,{"Ok"},3)
            Return
        Endif
    Enddo

Return

#include "topconn.ch"
#include "totvs.ch"
/*/{Protheus.doc} AGWMSA16
Rotina para criação de lotes no WMS Spark a partir do ERP
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@return return_type, return_description
/*/
User Function AGWMSA16()

    Local       cQry
    Local       cProdLote   := ""
    Local       aLotePrd    := {}
    Local	    cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados


    cQry := "SELECT B1_COD,B8_LOTECTL,B8_DTVALID"
    cQry += "  FROM " + RetSqlName("SB8") + " B8, " + RetSqlName("SB1") + " B1 "
    cQry += " WHERE B1.D_E_L_E_T_ =' ' "
    cQry += "   AND B1_COD = B8_PRODUTO "
    cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
    cQry += "   AND B1_FILIAL = '" + xFilial("SB1") + "' "
    cQry += "   AND B8.D_E_L_E_T_ = ' ' "
    cQry += "   AND B8_SALDO > 0 "
    cQry += "   AND B8_LOCAL IN " + FormatIn(GetNewPar("MVSPARKARM","01#40"),"#")"
    cQry += "   AND B8_FILIAL = '"+ xFilial("SB8") + "' "
    cQry += " ORDER BY B1_COD,B8_LOTECTL"

    TcQuery cQry New Alias "QSB8"

    While QSB8->(!Eof())

        aLotePrd    := {}
        cProdLote   := QSB8->B1_COD

        Aadd(aLotePrd,{QSB8->B1_COD,QSB8->B8_LOTECTL,STOD(QSB8->B8_DTVALID)})

        DbSelectArea("SB1")
        DbSetOrder(1)
        If DbSeek(xFilial("SB1")+cProdLote)
          //  U_AGWMSA02(.T./*lExecAuto*/,.F. /*lIsNewPrd*/)
            sfInsertLot(cProdLote,aLotePrd)
        Endif

        DbSelectArea("QSB8")
        DbSkip()
    Enddo

    If Len(aLotePrd) >  0
        sfInsertLot(cProdLote,aLotePrd)
    Endif
    QSB8->(DbCloseArea())

Return
/*/{Protheus.doc} sfInsertLot
Função para inclusão dos lotes por produto no WMS Spark
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInPrdLotes, character, param_description
@param aInLotes, array, param_description
@return return_type, return_description
/*/
Static Function sfInsertLot(cInPrdLotes,aInLotes)

    // Variável Array
    Local	aOps
    Local	aReturn			:= {}
    // Variável Caractere
    Local	cClientNumber	:= GetNewPar("MVSPARKCLI","System")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cWsUsr			:= GetNewPar("MVSPARKUSR","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cWsPsw			:= GetNewPar("MVSPARKPSW","admin")		// 	Criar o parâmetro por Filial se tiver outro código de Cliente para o WMS
    Local	cUrlWsSpark		:= GetNewPar("MVSPARKURL","http://172.16.10.7:8080/webservice/")	// Criar o parâmetro se necessário para alterações de hospedagem
    Local	cUrl			:= cUrlWsSpark + "SparkLotWSBean?wsdl"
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

    xRet := oWsdl:SetOperation( "insertLot" )

    If !xRet
        //ConOut( "Erro SetOperation: " + oWsdl:cError )
        MsgAlert("Erro SetOperation: " + oWsdl:cError)
        Return .F.
    Endif



    cSoapMsg	:= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:spar="http://spark_lot.ws.inventory.los.linogistix.de/">'
    cSoapMsg	+= '<soapenv:Header/>'
    cSoapMsg	+= ' <soapenv:Body>'
    cSoapMsg	+= '  <spar:insertLot>'

    // (String) username: usuário, exemplo: “admin”;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= 			'<username>'+cWsUsr+'</username>'

    // (String) password: senha, exemplo: “admin”;
    cSoapMsg	+= '         <!--Optional:-->'
    cSoapMsg	+= 			'<password>'+cWsPsw+'</password>'

    // (String) client: número de cadastro do cliente, exemplo: “System”;
    cSoapMsg	+= 			'<!--Optional:-->'
    cSoapMsg	+= 			'<client>'+cClientNumber+'</client>'

    cSoapMsg	+= '         <!--Zero or more repetitions:-->'
    cSoapMsg	+= '         <list>'

    For iZ := 1 To Len(aInLotes)

        // (String) item: código do produto
        cSoapMsg	+= '            <!--Optional:-->'
        cSoapMsg	+= '            <item>'+Alltrim(aInLotes[iZ,1])+'</item>'

        // (String) name: código do lote
        cSoapMsg	+= '            <!--Optional:-->'
        cSoapMsg	+= '            <name>'+Alltrim(aInLotes[iZ,2])+'</name>'

        // (Data) useNotBefore: Data - não usar antes
        //cSoapMsg	+= '            <!--Optional:-->'
        //cSoapMsg	+= '            <useNotBefore></useNotBefore>'

        // (Data) bestBeforeEnd: Data de validade do lote
        cSoapMsg	+= '            <!--Optional:-->'
        cSoapMsg	+= '            <bestBeforeEnd>'+sfDTOSXml(aInLotes[iZ,3])+'</bestBeforeEnd>'

        // (int) lock: 0=Desbloqueado 202=Lote expirado 203=Lote Muito Novo 204=Recall Fabricante 205=Falha CQ
        cSoapMsg	+= '            <!--Optional:-->'
        cSoapMsg	+= '            <lock>0</lock>'

    Next
    cSoapMsg	+= '         </list>'
    cSoapMsg	+= '      </spar:insertLot>'
    cSoapMsg	+= '   </soapenv:Body>'
    cSoapMsg	+= '</soapenv:Envelope>'


    //ConOut("---------------------")
    //ConOut("SendSoapMsg - insertLot")
    //ConOut(cSoapMsg)
    //ConOut("---------------------")
    cTime	+= 	cSoapMsg

    // Envia a mensagem SOAP ao servidor
    xRet := oWsdl:SendSoapMsg(cSoapMsg)


    If !xRet
        /*    //ConOut( "Erro SendSoapMsg: " + oWsdl:cError )
        Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),cTime,{"ok"},3)
        MsgAlert("Erro SendSoapMsg: " + oWsdl:cError,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
        MemoWrite("c:\temp\send_soap_"+cInPrdLotes+".txt",cSoapMsg)
        ShellExecute("open","c:\temp\send_soap_"+cInPrdLotes+".txt","","c:\temp\send_soap_"+cInPrdLotes+".txt",1)*/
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
Função para decodificação do XML retornado do Spark WMS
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

/*/{Protheus.doc} sfDTOSXml
Função para converter uma Data Advpl em formato Data Serial UTC
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param dInDate, date, param_description
@param nInAddDay, numeric, param_description
@param cInTime, character, param_description
@return return_type, return_description
/*/
Static Function sfDTOSXml(dInDate,nInAddDay,cInTime)

    Local	cDateRet	:= Substr(DTOS( Date() ),1,4) + "-" + Substr(DTOS( Date() ),5,2) + "-" + Substr(DTOS( Date() ),7,2) +  "T"+ Time()
    Default	nDayAdd 	:= 0
    Default cInTime		:= "00:00:00"

    cDateRet	:= Substr(DTOS( dInDate+nDayAdd ),1,4) + "-" + Substr(DTOS( dInDate+nDayAdd ),5,2) + "-" + Substr(DTOS( dInDate+nDayAdd ),7,2) +  "T" + cInTime

Return cDateRet

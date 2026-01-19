//{IX} ================================================================================
//{IX} 000040 = User Function FB909FAT(aDados, aItens, aEmb)   //Rotina de simulação SimFrete.
//{IX} 000161 = Static Function getResponse(cResp)      //Recebe resposta do WebService e armazena em um vetor
//{IX} 000193 = Static Function getCont(aCont, cField)       //Busca e retorna informação do vetor.
//{IX} 000216 = Static Function getTransp(aResp)   //Retorna melhor transportadora.
//{IX} 000297 = Static Function doLogin()    //Executa método doLnogin.
//{IX} 000353 = Static Function getRespXml(cXmlResponse,cTagResp)
//{IX} 000410 = Static Function doCreateCot()   //Executa método doCreateCotacao.
//{IX} 000458 = Static Function doSetHead()      // Executa método doSetCotacaoHeader.
//{IX} 000565 = Static Function doAddRow()    // Executa método doSetCotacaoHeader.
//{IX} 000659 = Static Function doExecute(cAction)     //Executa método doCreateCotacao.
//{IX} 000729 = Static Function getCotacao()      // Executa método doCreateCotacao.
//{IX} 000776 = Static Function SelTransp(aTransp)  //"Selecionar Transportadora"
//{IX} 000843 = Static Function Troca(nIt, aArray)
//{IX} 000880 = Static Function MarkAll(aArray)
//{IX} 000893 = Static Function _ShowInfo(cTp)
//{IX} 000975 = Static Function _setPrazo()
//{IX} ================================================================================
#Include 'Protheus.ch'
#Include 'Fileio.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB909FAT ³ Autor ³Felipe S. Raota             ³ Data ³ 20/11/2015 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Rotina de simulação SimFrete.                                     ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB909FAT(aDados, aItens, aEmb)   //Rotina de simulação SimFrete.
   Local lAuxWs := .F.
   Local cPathWS := GetMV("MV_WSEND")
   Private _oWSDL := TWsdlManager():New()
   Private _aRetWS := {}
   Private _cToken := ""
   Private _aTransp := {}
   Private _cCnpj := ""
   Private _cJusTroc := ""
   Private _nValor := 0
   ///*
   //DEFAULT aDados := {"88633227000115",; // Desinatario
   //"07752236000123",; // Remetente
   //"",;               // Consignatário
   //"0",;              // identificadorPagador
   //"VERA CRUZ/RS",;   // localidadeOrigem
   //"CAXIAS DO SUL/RS",;// localidadeDestino
   //"0",;              // distanciaKm
   //"Centro",;         // bairroDestino
   //"true",;           // modalRodoviario
   //"true",;           // modalAereo
   //"true",;           // modalFerroviario
   //"true",;           // modalFluvialMaritmo
   //"0",;              // tipoTabelaRodoviario
   //"false",;          // comColetaAereo
   //"false",;          // comEntregaAereo
   //"0"}               // naturezaTransporte
   //
   //DEFAULT aItens := {{"999999999",;     // nfNumero
   //"20151221",;      // nfEmissao
   //"5000.00",;       // nfValor
   //"",;              // ctcNumero
   //"20151215",;      // ctcEmissao
   //"100.00",;        // ctcValor
   //"100",;           // peso
   //"0.0910",;        // volumem3
   //"0",;             // paletes
   //"3"}}             // qtdVolumes
   //*/
   DEFAULT aDados := {}
   DEFAULT aItens := {}
   DEFAULT aEmb := {}
   Private _aDados := aDados
   Private _aItens := aItens
   Private _aEmb := aEmb
   _oWSDL:lSSLInsecure := .T.
   //_oWSDL:cSSLCACertFile := "\certs\ca.pem"
   //_oWSDL:cSSLCertFile   := "\certs\cert.pem"
   //_oWSDL:cSSLKeyFile    := "\certs\key.pem"
   // Efetua conexão e faz o parser do WSDL
   lAuxWs := _oWSDL:ParseURL( cPathWS ) // "https://medilar.simfrete.com/CotacaoWS?wsdl"
   If !lAuxWs
      MsgAlert("Erro ao conectar WebService do SimFrete: " + _oWSDL:cError )
      Return
   Endif
   // Busca lista de operações disponíveis
   aOps := _oWSDL:ListOperations()
   If len(aOps) == 0
      MsgAlert("Lista de operações não encontrada.")
      Return
   Else
      //*****************************
      // 1 - Efetuar login (doLogin)
      //*****************************
      _cToken := doLogin()
      If Empty(_cToken)
         Return
      Endif
      //************************************
      // 2 - Gera Cotação (doCreateCotacao)
      //
      //   - doSetCotacaoHeader
      //   - doAddDataRow
      //************************************
      If doCreateCot()
         If doSetHead()
            If doAddRow()
               If .T.//_setPrazo()
                  If doExecute("130") // Calcular
                     If getCotacao()
                        If len(_aDados) > 0
                           //U_ShowArray(_aDados)
                        Endif
                     Else
                        If len(_aTransp) <> 0
                           MsgAlert("Método (getCotacao): " + getCont(_aRetWS, "msgText"))
                        Endif
                        Return
                     Endif
                  Else
                     MsgAlert("Método (doExecuteAction): " + getCont(_aRetWS, "msgText"))
                     Return
                  Endif
               Endif
            Else
               MsgAlert("Método (doAddRowData): " + getCont(_aRetWS, "msgText"))
               Return
            Endif
         Else
            MsgAlert("Método (doSetCotacaoHeader): " + getCont(_aRetWS, "msgText"))
            Return
         Endif
      Else
         MsgAlert("Método (doCreateCotacao): " + getCont(_aRetWS, "msgText"))
         Return
      Endif
   Endif
Return _aDados
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ getResponse³ Autor ³ Felipe S. Raota            ³ Data ³ 10/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Recebe resposta do WebService e armazena em um vetor.             ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function getResponse(cResp)      //Recebe resposta do WebService e armazena em um vetor
   Local cRet := cResp
   Local aAux := {}
   Local aRet := {}
   Local cField := ""
   Local cCont := ""
   Local nX := 0
   cRet := StrTran(cRet,Chr(9),"@ @")
   cRet := StrTran(cRet,Chr(13)+Chr(10),"")
   cRet := StrTran(cRet,Chr(13),"")
   cRet := StrTran(cRet,Chr(10),"")
   cRet := SubStr(cRet,At("@",cRet))
   aAux := StrTokArr(cRet,"@")
   For nX:=1 to len(aAux)
      cField := Left(aAux[nX],At(":",aAux[nX])-1)
      cCont := DecodeUTF8(SubStr(aAux[nX],At(":",aAux[nX])+1))
      aADD(aRet, {cField, cCont})
   Next
Return aRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ getCont    ³ Autor ³ Felipe S. Raota            ³ Data ³ 10/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca e retorna informação do vetor.                              ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function getCont(aCont, cField)       //Busca e retorna informação do vetor.
   Local nPos := aScan(aCont,{|x| Alltrim(x[1]) == Alltrim(cField) })
   Local cRet := " "
   If nPos > 0
      cRet := DecodeUTF8(aCont[nPos,2])
      If cRet == nil
         cRet := aCont[nPos,2]
      Endif
   Endif
Return cRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ getTransp  ³ Autor ³ Felipe S. Raota            ³ Data ³ 22/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Retorna melhor transportadora.                                    ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function getTransp(aResp)   //Retorna melhor transportadora.
   Local nPos := 0
   Local cRet := ""
   Local aRet := {}
   if len(aResp)>2
      aRet := aResp[3][2]
   endif
Return aRet
// Elimina o primeiro para nao duplicar
nPos := aScan(aResp,{|x| Alltrim(x[1]) == "trechos" })
If nPos > 0
   aResp[nPos,1] := "-----"
Endif
nPos := aScan(aResp,{|x| Alltrim(x[1]) == "trechos" })
If nPos > 0
   aResp[nPos,1] := "-----"
   aADD(aRet, {})
   While nPos > 0
      nPos++
      If !Empty(aResp[nPos,1])
         aADD(aRet[len(aRet)], { aResp[nPos,1], aResp[nPos,2] } )
      Else
         nPos := aScan(aResp,{|x| Alltrim(x[1]) == "trechos" })
         If nPos > 0
            aResp[nPos,1] := "-----"
            aADD(aRet, {})
         Endif
      Endif
   Enddo
Else
   MsgAlert("Nenhuma transportadora encontrada para a cotação.")
Endif
///*
//nPos := aScan(aResp,{|x| Alltrim(x[1]) == "resultadoSelecionado" })
//If nPos > 0
//
//While nPos > 0
//
//nPos++
//If !Empty(aResp[nPos,1])
//aADD(aRet, { aResp[nPos,1], aResp[nPos,2] } )
//Else
//nPos := 0
//Endif
//
//Enddo
//
//nPos := aScan(aResp,{|x| Alltrim(x[1]) == "trechos" })
//If nPos > 0
//
//While nPos > 0
//
//nPos++
//If !Empty(aResp[nPos,1])
//aADD(aRet, { aResp[nPos,1], aResp[nPos,2] } )
//Else
//nPos := 0
//Endif
//
//Enddo
//
//Endif
//
//Else
//MsgAlert("Nenhuma transportadora encontrada para a cotação.")
//Endif
//*/
Return aRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ doLogin    ³ Autor ³ Felipe S. Raota            ³ Data ³ 10/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doLnogin.                                           ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function doLogin()    //Executa método doLnogin.
   Local cRet := ""
   Local aSimple := {}
   Local nPos := 0
   Local lAuxWs := .F.
   Local cEmpresa := GetMV("MV_WSEMP")
   Local cLogin := GetMV("MV_WSUSER")
   Local cPass := GetMV("MV_WSPASS")
   If _oWSDL:SetOperation( "doLogin" )
      ///*aSimple := _oWSDL:SimpleInput()
      //
      //nPos := aScan( aSimple, {|x| x[2] == "company" } )
      //lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], cEmpresa )
      //
      //nPos := aScan( aSimple, {|x| x[2] == "username" } )
      //lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], cLogin )
      //
      //nPos := aScan( aSimple, {|x| x[2] == "password" } )
      //lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], cPass )
      //
      ////memowrite('c:\temp\doLogin.xml',_oWSDL:GetSoapMsg())
      //*/
      If .F.//!lAuxWs
         MsgAlert("Erro ao setar informações (doLogin): " + _oWSDL:cError )
      Else
         cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">''
         cSoap +='   <soapenv:Header/>'
         cSoap +='   <soapenv:Body>'
         cSoap +='      <web:doLogin>'
         cSoap +='         <company>' + cEmpresa+'</company>'
         cSoap +='         <username>'+ cLogin +'</username>'
         cSoap +='         <password>'+ cPass  +'</password>'
         cSoap +='      </web:doLogin>'
         cSoap +='   </soapenv:Body>'
         cSoap +='</soapenv:Envelope>'
         lAuxWs := _oWSDL:SendSoapMsg(cSoap)
         //memowrite("c:\temp\alisson_dologin.txt",cSoap)
         If !lAuxWs
            MsgAlert("Erro ao executar método (doLogin): " + _oWSDL:cError )
         Else
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'DOLOGIN')
            If getCont(_aRetWS, "msgNumber") == "0"
               cRet := getCont(_aRetWS, "msgText")
               cRet := getCont(_aRetWS, "token") //SubStr(cRet, At("token:",cRet) + 6)
               //MsgInfo("Login efetuado com sucesso! " + _cToken)
            Else
               MsgAlert("Método (doLogin): " + getCont(_aRetWS, "msgText"))
            Endif
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (doLogin): " + _oWSDL:cError)
   Endif
Return cRet
//*****************************************************
// -- autor: alisson r. teles
Static Function getRespXml(cXmlResponse,cTagResp)
   Local   aTRB   := GetArea()
   Local   aResponse := {}
   Local   cErro     := ""
   Local   cAviso    := ""
   Private oXml      := Nil
   Private _oCotacao := Nil
   oXml := XmlParser(cXmlResponse,"_",@cErro,@cAviso)
   if oXml <> nil
      _oXmlAux := &('oXml:_S_ENVELOPE:_S_BODY:_NS2_'+cTagResp+'RESPONSE:_RETURN')
      if Type("_oXmlAux:_msgnumber:TEXT") <> "U"
         aADD(aResponse,{_oXmlAux:_msgnumber:REALNAME,_oXmlAux:_msgnumber:TEXT})
      endif
      if Type("_oXmlAux:_msgtext:TEXT") <> "U"
         aADD(aResponse,{_oXmlAux:_msgtext:REALNAME,_oXmlAux:_msgtext:TEXT})
      endif
      if Type("_oXmlAux:_token:TEXT") <> "U"
         aADD(aResponse,{_oXmlAux:_token:REALNAME,_oXmlAux:_token:TEXT})
      endif
      if upper(cTagResp) == "GETCOTACAO"
         _oCotacao := _oXmlAux:_COTACAO
         if Type("_oCotacao:_RESULTS") <> "U"
            aADD(aResponse,{'trechos',{}})
            if valType(_oCotacao:_RESULTS) != 'A'
               _oCotacao := {_oCotacao:_RESULTS}
            Else
               _oCotacao := _oCotacao:_RESULTS
            endif
            _aTrechos := {}
            // -- busca cada resultado para montar resposta
            for _nX := 1 to len(_oCotacao)
               _aTrechos := {}
               aADD(_aTrechos,{_oCotacao[_nX]:_TRECHOS:_TRANSPORTADORA:REALNAME, _oCotacao[_nX]:_TRECHOS:_TRANSPORTADORA:TEXT })
               aADD(_aTrechos,{_oCotacao[_nX]:_FRETETOTAL:REALNAME, _oCotacao[_nX]:_FRETETOTAL:TEXT })
               aADD(_aTrechos,{_oCotacao[_nX]:_TRECHOS:_NOMETABELA:REALNAME, _oCotacao[_nX]:_TRECHOS:_NOMETABELA:TEXT })
               aADD(_aTrechos,{_oCotacao[_nX]:_TRECHOS:_VALOR:REALNAME, _oCotacao[_nX]:_TRECHOS:_VALOR:TEXT })
               aADD(_aTrechos,{_oCotacao[_nX]:_TRECHOS:_PRAZO:REALNAME, _oCotacao[_nX]:_TRECHOS:_PRAZO:TEXT })
               aAdd(aResponse[Len(aResponse),2],_aTrechos)
            Next _nX
         endif
      endif
   endif
   RestArea(aTRB)
Return aResponse
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ doCreateCot³ Autor ³ Felipe S. Raota            ³ Data ³ 10/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doCreateCotacao.                                   ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function doCreateCot()   //Executa método doCreateCotacao.
   Local lRet := .F.
   Local aSimple := {}
   If _oWSDL:SetOperation( "doCreateCotacao" )
      aSimple := _oWSDL:SimpleInput()
      nPos := aScan( aSimple, {|x| x[2] == "sessionId" } )
      lRet := _oWSDL:SetValue( aSimple[nPos][1], _cToken )
      //memowrite('c:\temp\doCreateCot.xml',_oWSDL:GetSoapMsg())
      If !lRet
         MsgAlert("Erro ao setar informações (doCreateCotacao): " + _oWSDL:cError )
      Else
         cSoap:='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">'
         cSoap+='   <soapenv:Header/>'
         cSoap+='   <soapenv:Body>'
         cSoap+='      <web:doCreateCotacao>'
         cSoap+='         <sessionId>'+_cToken+'</sessionId>'
         cSoap+='      </web:doCreateCotacao>'
         cSoap+='   </soapenv:Body>'
         cSoap+='</soapenv:Envelope>'
         lRet := _oWSDL:SendSoapMsg(cSoap)
         If !lRet
            MsgAlert("Erro ao executar método (doCreateCotacao): " + _oWSDL:cError )
         Else
            // Lista os tipos complexos da mensagem de output envolvida na operação
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'DOCREATECOTACAO')
            lRet := getCont(_aRetWS, "msgNumber") == "0"
            If !lRet
               MsgAlert("Método (doCreateCotacao): " + getCont(_aRetWS, "msgText"))
            Endif
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (doCreateCotacao): " + _oWSDL:cError)
   Endif
Return lRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ doSetHead  ³ Autor ³ Felipe S. Raota            ³ Data ³ 15/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doSetCotacaoHeader.                                ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function doSetHead()      // Executa método doSetCotacaoHeader.
   Local lRet := .T.
   If _oWSDL:SetOperation( "doSetCotacaoHeader" )
      If lRet .AND. !_oWSDL:SetValPar("sessionId"           ,{"doSetCotacaoHeader"}, _cToken)
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("identificadorPagador",{"doSetCotacaoHeader"}, _aDados[4])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("localidadeOrigem"    ,{"doSetCotacaoHeader"}, _aDados[5])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("localidadeDestino"   ,{"doSetCotacaoHeader"}, _aDados[6])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("distanciaKm"         ,{"doSetCotacaoHeader"}, _aDados[7])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("bairroDestino"       ,{"doSetCotacaoHeader"}, _aDados[8])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("modalRodoviario"     ,{"doSetCotacaoHeader"}, _aDados[9])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("modalAereo"          ,{"doSetCotacaoHeader"}, _aDados[10])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("modalFerroviario"    ,{"doSetCotacaoHeader"}, _aDados[11])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("modalFluvialMaritmo" ,{"doSetCotacaoHeader"}, _aDados[12])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("tipoTabelaRodoviario",{"doSetCotacaoHeader"}, _aDados[13])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("comColetaAereo"      ,{"doSetCotacaoHeader"}, _aDados[14])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("comEntregaAereo"     ,{"doSetCotacaoHeader"}, _aDados[15])
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("naturezaTransporte"  ,{"doSetCotacaoHeader"}, _aDados[16])
         lRet := .F.
      Endif
      //memowrite('c:\temp\doSetHead.xml',_oWSDL:GetSoapMsg())
      //If !lRet
      If .F.
         MsgAlert("Erro ao setar informações (doSetCotacaoHeader): " + _oWSDL:cError )
      Else
         xLn := chr(13) + chr(10)
         cSoap:= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">'+xLn
         cSoap+= '   <soapenv:Header/>'+xLn
         cSoap+= '   <soapenv:Body>'+xLn
         cSoap+= '      <web:doSetCotacaoHeader>'+xLn
         cSoap+= '         <sessionId>'+_cToken+'</sessionId>'+xLn
         //cSoap+= '         <remetente ativo="?" cep="?" cnpj="?" endereco="?" localidade="?" margem="?" margemMinimo="?" razaoSocial="?" telefone="?"/>'+xLn
         //cSoap+= '        <destinatario ativo="?" cep="?" cnpj="?" endereco="?" localidade="?" margem="?" margemMinimo="?" razaoSocial="?" telefone="?"/>'+xLn
         //cSoap+= '        <consignatario ativo="?" cep="?" cnpj="?" endereco="?" localidade="?" margem="?" margemMinimo="?" razaoSocial="?" telefone="?"/>'+xLn
         cSoap+= '        <identificadorPagador>'+_aDados[4]+'</identificadorPagador>'+xLn
         cSoap+= '        <localidadeOrigem>'+_aDados[5]+'</localidadeOrigem>'+xLn
         cSoap+= '        <localidadeDestino>'+_aDados[6]+'</localidadeDestino>'+xLn
         cSoap+= '        <distanciaKm>'+_aDados[7]+'</distanciaKm>'+xLn
         cSoap+= '        <bairroDestino>'+_aDados[8]+'</bairroDestino>'+xLn
         cSoap+= '        <modalRodoviario>'+_aDados[9]+'</modalRodoviario>'+xLn
         cSoap+= '        <modalAereo>'+_aDados[10]+'</modalAereo>'+xLn
         cSoap+= '        <modalFerroviario>'+_aDados[11]+'</modalFerroviario>'+xLn
         cSoap+= '        <modalFluvialMaritmo>'+_aDados[12]+'</modalFluvialMaritmo>'+xLn
         cSoap+= '        <tipoTabelaRodoviario>'+_aDados[13]+'</tipoTabelaRodoviario>'+xLn
         cSoap+= '        <comColetaAereo>'+_aDados[14]+'</comColetaAereo>'+xLn
         cSoap+= '        <comEntregaAereo>'+_aDados[15]+'</comEntregaAereo>'+xLn
         cSoap+= '        <naturezaTransporte>'+_aDados[16]+'</naturezaTransporte>'+xLn
         cSoap+= '     </web:doSetCotacaoHeader>'+xLn
         cSoap+= '  </soapenv:Body>'+xLn
         cSoap+= '</soapenv:Envelope>'+xLn
         //memowrite('c:\temp\doSetHead_forcado.xml',cSoap)
         If !(lRet := _oWSDL:SendSoapMsg(cSoap))
            MsgAlert("Erro ao executar método (doSetCotacaoHeader): " + _oWSDL:cError )
         Else
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'DOSETCOTACAOHEADER')
            If getCont(_aRetWS, "msgNumber") == "0"
               lRet := getCont(_aRetWS, "msgNumber") == "0"
               If !lRet
                  MsgAlert("Método (doSetCotacaoHeader): " + getCont(_aRetWS, "msgText"))
               Endif
            Else
               MsgAlert("Método (doSetCotacaoHeader): " + getCont(_aRetWS, "msgText"))
            Endif
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (doSetCotacaoHeader): " + _oWSDL:cError)
   Endif
Return lRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ doAddRow   ³ Autor ³ Felipe S. Raota            ³ Data ³ 15/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doSetCotacaoHeader.                                ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function doAddRow()    // Executa método doSetCotacaoHeader.
   Local lRet := .T.
   Local nX := 0
   Local aSimple := {}
   For nX:=1 to len(_aItens)
      If _oWSDL:SetOperation( "doAddDataRow" )
         aSimple := _oWSDL:SimpleInput()
         If lRet .AND. !_oWSDL:SetValPar("sessionId"   ,{"doAddDataRow"}, _cToken)
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("nfNumero"    ,{"doAddDataRow"}, _aItens[nX,1])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("nfEmissao"   ,{"doAddDataRow"}, _aItens[nX,2])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("nfValor"     ,{"doAddDataRow"}, _aItens[nX,3])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("ctcNumero"   ,{"doAddDataRow"}, _aItens[nX,4])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("ctcEmissao"  ,{"doAddDataRow"}, _aItens[nX,5])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("ctcValor"    ,{"doAddDataRow"}, _aItens[nX,6])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("peso"        ,{"doAddDataRow"}, _aItens[nX,7])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("volumem3"    ,{"doAddDataRow"}, _aItens[nX,8])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("paletes"     ,{"doAddDataRow"}, _aItens[nX,9])
            lRet := .F.
         Endif
         If lRet .AND. !_oWSDL:SetValPar("qtdVolumes"  ,{"doAddDataRow"}, _aItens[nX,10])
            lRet := .F.
         Endif
         //memowrite('c:\temp\doAddRow.xml',_oWSDL:GetSoapMsg())
         //If !lRet
         if .f.
            MsgAlert("Erro ao setar informações (doAddDataRow): " + _oWSDL:cError )
         Else
            cSoap:='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">'
            cSoap+='   <soapenv:Header/>'
            cSoap+='   <soapenv:Body>'
            cSoap+='      <web:doAddDataRow>'
            cSoap+='         <sessionId>'+_cToken+'</sessionId>'
            cSoap+='         <nfNumero>'+_aItens[nX,1]+'</nfNumero>'
            cSoap+='         <nfEmissao>'+_aItens[nX,2]+'</nfEmissao>'
            cSoap+='         <nfValor>'+_aItens[nX,3]+'</nfValor>'
            cSoap+='         <ctcNumero>'+_aItens[nX,4]+'</ctcNumero>'
            cSoap+='         <ctcEmissao>'+_aItens[nX,5]+'</ctcEmissao>'
            cSoap+='         <ctcValor>'+_aItens[nX,6]+'</ctcValor>'
            cSoap+='         <peso>'+_aItens[nX,7]+'</peso>'
            cSoap+='         <volumem3>'+_aItens[nX,8]+'</volumem3>'
            cSoap+='         <paletes>'+_aItens[nX,9]+'</paletes>'
            cSoap+='         <qtdVolumes>'+_aItens[nX,10]+'</qtdVolumes>'
            cSoap+='      </web:doAddDataRow>'
            cSoap+='   </soapenv:Body>'
            If !(lRet := _oWSDL:SendSoapMsg(cSoap))
               MsgAlert("Erro ao executar método (doAddDataRow): " + _oWSDL:cError )
            Else
               _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'DOADDDATAROW')
               If getCont(_aRetWS, "msgNumber") == "0"
                  lRet := getCont(_aRetWS, "msgNumber") == "0"
                  If !lRet
                     MsgAlert("Método (doAddDataRow): " + getCont(_aRetWS, "msgText"))
                  Endif
               Else
                  MsgAlert("Método (doAddDataRow): " + getCont(_aRetWS, "msgText"))
               Endif
            Endif
         Endif
      Else
         MsgAlert("Erro ao utilizar operação (doAddDataRow): " + _oWSDL:cError)
      Endif
   Next
Return lRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ doExecute  ³ Autor ³ Felipe S. Raota            ³ Data ³ 17/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doCreateCotacao.                                   ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function doExecute(cAction)     //Executa método doCreateCotacao.
   Local lRet := .T.
   Local aSimple := {}
   If _oWSDL:SetOperation( "doExecuteAction" )
      aSimple := _oWSDL:SimpleInput()
      //u_showArray(aSimple)
      If lRet .AND. !_oWSDL:SetValPar("sessionId"   ,{"doExecuteAction"}, _cToken)
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("codigoAcao"  ,{"doExecuteAction"}, cAction)
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("naoConformidade"  ,{"doExecuteAction"}, "")
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("selecao"  ,{"doExecuteAction"}, "0")
         lRet := .F.
      Endif
      If lRet .AND. !_oWSDL:SetValPar("diasPermanencia"  ,{"doExecuteAction"}, "0")
         lRet := .F.
      Endif
      //memowrite('c:\temp\doExecute.xml',_oWSDL:GetSoapMsg())
      //If !lRet
      if .F.
         MsgAlert("Erro ao setar informações (doExecuteAction): " + _oWSDL:cError )
      Else
         cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">''
         cSoap +='   <soapenv:Header/>'
         cSoap +='   <soapenv:Body>'
         cSoap +='      <web:doExecuteAction>'
         cSoap +='         <sessionId>'+_cToken+'</sessionId>'
         cSoap +='         <codigoAcao>'+cAction+'</codigoAcao>'
         cSoap +='         <naoConformidade>'+""+'</naoConformidade>'
         cSoap +='         <selecao>'+'0'+'</selecao>'
         cSoap +='         <diasPermanencia>'+'0'+'</diasPermanencia>'
         cSoap +='      </web:doExecuteAction>'
         cSoap +='   </soapenv:Body>'
         cSoap +='</soapenv:Envelope>'
         lRet := _oWSDL:SendSoapMsg(cSoap)
         If !lRet
            MsgAlert("Erro ao executar método (doExecuteAction): " + _oWSDL:cError )
         Else
            // Lista os tipos complexos da mensagem de output envolvida na operação
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'DOEXECUTEACTION')
            //u_showArray(_aRetWS)
            lRet := getCont(_aRetWS, "msgNumber") == "0"
            If !lRet
               MsgAlert("Método (doExecuteAction): " + getCont(_aRetWS, "msgText"))
            Endif
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (doExecuteAction): " + _oWSDL:cError)
   Endif
   //alert("final")
   //alert(lRet)
Return lRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ getCotacao ³ Autor ³ Felipe S. Raota            ³ Data ³ 17/12/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Executa método doCreateCotacao.                                   ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function getCotacao()      // Executa método doCreateCotacao.
   Local lRet := .T.
   Local aSimple := {}
   If _oWSDL:SetOperation( "getCotacao" )
      aSimple := _oWSDL:SimpleInput()
      If lRet .AND. !_oWSDL:SetValPar("sessionId"   ,{"getCotacao"}, _cToken)
         lRet := .F.
      Endif
      //memowrite('c:\temp\getCotacao.xml',_oWSDL:GetSoapMsg())
      //If !lRet
      if .F.
         MsgAlert("Erro ao setar informações (getCotacao): " + _oWSDL:cError )
      Else
         cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.simfreteV1.com.br/">'
         cSoap +='   <soapenv:Header/>'
         cSoap +='   <soapenv:Body>'
         cSoap +='      <web:getCotacao>'
         cSoap +='         <sessionId>'+_cToken+'</sessionId>'
         cSoap +='      </web:getCotacao>'
         cSoap +='   </soapenv:Body>'
         cSoap +='</soapenv:Envelope>'
         lRet := _oWSDL:SendSoapMsg(cSoap)
         If !lRet
            MsgAlert("Erro ao executar método (getCotacao): " + _oWSDL:cError )
         Else
            // Lista os tipos complexos da mensagem de output envolvida na operação
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'GETCOTACAO')
            lRet := getCont(_aRetWS, "msgNumber") == "0"
            If !lRet
               MsgAlert("Método (getCotacao): " + getCont(_aRetWS, "msgText"))
            Else
               _aTransp := getTransp(_aRetWS)
               SelTransp(_aTransp)
               If len(_aTransp) <> 0
                  _cCnpj  := getCont(_aRetWS, "transportadora")
                  _nValor := getCont(_aRetWS, "freteTotal")
               Else
                  lRet := .F.
               Endif
            Endif
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (getCotacao): " + _oWSDL:cError)
   Endif
Return lRet
//*****************************************************
Static Function SelTransp(aTransp)  //"Selecionar Transportadora"
   Local nX := 0
   Local oOk := LoadBitmap(GetResources(), "LBOK")
   Local oNo := LoadBitmap(GetResources(), "LBNO")
   Local oQual, oDlg := NIL
   Local aDados := {}
   Local lCont := .F.  
   Local cVar := ""
   Local lRunDblClick := .T.
   Local cCad := "Selecionar Transportadora"
   Local cCnpj := ""
   Local cTab := ""
   Local nValFrete := 0
   Local nPrazo := 0
   Local marcou :=.f.
   Private _cJust := ""
   aDados := {}
   dbSelectArea("SA4")
   SA4->(dbSetOrder(3)) // A4_FILIAL + A4_CGC
   For nX := 1 to len(aTransp)
      cCnpj := getCont(aTransp[nX], "transportadora")
      cTab := getCont(aTransp[nX], "nomeTabela")
      nValFrete := Val(getCont(aTransp[nX], "valor"))
      nPrazo := Val(getCont(aTransp[nX], "prazo"))
      If SA4->(MsSeek( xFilial("SA4") + cCnpj ))
         aADD(aDados,{IIF(nX==1,.T.,.F.),;
         SA4->A4_COD,;
         SA4->A4_NOME,;
         Alltrim(Transform(nPrazo," @E 999")),;
         Alltrim(Transform(nValFrete," @E 999,999.99"))})
      Endif
   Next
   If Len(aDados) > 0
      DEFINE MSDIALOG oDlg TITLE "Consulta SimFrete - Transportadoras" From 5,0 To 31,103 OF oMainWnd
      @0.5, 0.3 TO 13.6, 45.0 LABEL "Selecionar Transportadora" OF oDlg
      @1.0,.7 LISTBOX oQual VAR cVar Fields HEADER "",OemToAnsi("Transp."),OemToAnsi("Nome"),OemToAnsi("Prazo"),OemToAnsi("Frete") SIZE 350,170 ON DBLCLICK(aDados := Troca(oQual:nAt, aDados), oQual:Refresh()) NOSCROLL
      oQual:SetArray(aDados)
      oQual:bLine := { || { IIF(aDados[oQual:nAt, 1], oOk, oNo),aDados[oQual:nAt, 2],aDados[oQual:nAt, 3],aDados[oQual:nAt, 4],aDados[oQual:nAt, 5] }}
      oQual:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aVols, {|e| e[1] := !e[1]}),Nil), lRunDblClick := !lRunDblClick, oQual:Refresh()}
      oButton := tButton():New( 10,366,'Confirmar',oDlg,{|| lCont := .T. ,oDlg:End() },35,11,,,,.T.)
      oButton := tButton():New( 50,366,'Dados',oDlg,{|| _ShowInfo("C") },35,11,,,,.T.)
      oButton := tButton():New( 65,366,'Itens',oDlg,{|| _ShowInfo("I") },35,11,,,,.T.)
      oButton := tButton():New( 80,366,'Embalagens',oDlg,{|| _ShowInfo("E") },35,11,,,,.T.)
      oButton := tButton():New(178,366,'Fechar'   ,oDlg,{|| lCont := .F. ,oDlg:End() },35,11,,,,.T.)
      ACTIVATE MSDIALOG oDlg
   Else
      MsgAlert("Nenhuma transportadora encontrada!")
   Endif
   If lCont
      _aDados := {}
      For nX:=1 to len(aDados)
         If aDados[nX, 1]
            marcou:=.t.
            _aDados := {aDados[nX, 2], aDados[nX, 5], _cJust, aDados[1, 5], aDados[1, 2]}
            EXIT
         Endif
      Next
      if !marcou                                    
         MsgAlert("Nenhuma transportadora selecionada !")
      endif
   Else
      _aDados := {}
   Endif
   DeleteObject(oOk)
   DeleteObject(oNo)
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ Troca     ³ Felipe S. Raota         ³ Data ³ 28/12/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT - SimFrete                                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Troca(nIt, aArray)
   Local aRet := {}
   Local aParamBox := {}
   Local bOk := {|| .T. }
   Local aButtons := {}
   Local lCentered := .T.
   Local nPosX := 0
   Local nPosY := 0
   Local oDlg := nil
   Local cLoad := ""
   Local lCanSave := .F.
   Local lUserSave := .F.
   Local lRet := .F.
   Local cJustif := ""
   MarkAll(aArray)
   // Se trocar para outra transportadora, fora a primeira da lista, deve ter uma justificativa.
   If nIt <> 1
      aADD(aParamBox,{11,"Informe o motivo","",".T.",".T.",.T.})
      While .T.
         If ParamBox( aParamBox, "SimFrete", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
            cJustif := aRet[1]
            EXIT
         Endif
      Enddo
   Else
      cJustif := ""
   Endif
   aArray[nIt, 1]:= !aArray[nIt, 1]
   _cJust := cJustif
Return(aArray)
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ MarkAll     ³ Felipe S. Raota         ³ Data ³ 28/12/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT - SimFrete                                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MarkAll(aArray)
   Local nY := 0
   For nY := 1 to len(aArray)
      aArray[nY, 1] := .F.
   Next
Return(aArray)
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _ShowInfo   ³ Felipe S. Raota         ³ Data ³ 21/01/2016       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB909FAT - SimFrete                                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _ShowInfo(cTp)
   Local oDlgCons
   Local aItens := {}
   Local cNome := ""
   Local aInfo := {}
   Local aAuxEmb := {}
   Local nPos := 0
   If cTp == "C"
      cNome := "-> Cabeçalho"
      aADD(aInfo, {"Desinatario",          _aDados[1]})
      aADD(aInfo, {"Remetente",            _aDados[2]})
      aADD(aInfo, {"Consignatário",        _aDados[3]})
      aADD(aInfo, {"identificadorPagador", _aDados[4]})
      aADD(aInfo, {"localidadeOrigem",     _aDados[5]})
      aADD(aInfo, {"localidadeDestino",    _aDados[6]})
      aADD(aInfo, {"distanciaKm",          _aDados[7]})
      aADD(aInfo, {"bairroDestino",        _aDados[8]})
      aADD(aInfo, {"modalRodoviario",      _aDados[9]})
      aADD(aInfo, {"modalAereo",           _aDados[10]})
      aADD(aInfo, {"modalFerroviario",     _aDados[11]})
      aADD(aInfo, {"modalFluvialMaritmo",  _aDados[12]})
      aADD(aInfo, {"tipoTabelaRodoviario", _aDados[13]})
      aADD(aInfo, {"comColetaAereo",       _aDados[14]})
      aADD(aInfo, {"comEntregaAereo",      _aDados[15]})
      aADD(aInfo, {"naturezaTransporte",   _aDados[16]})
   ElseIf cTp == "I"
      cNome := "-> Itens"
      For nX:=1 to len(_aItens)
         aADD(aInfo, {"nfNumero",   _aItens[nX,1]})
         aADD(aInfo, {"nfEmissao",  DtoC(StoD(_aItens[nX,2]))})
         aADD(aInfo, {"nfValor",    _aItens[nX,3]})
         aADD(aInfo, {"ctcNumero",  _aItens[nX,4]})
         aADD(aInfo, {"ctcEmissao", DtoC(StoD(_aItens[nX,5]))})
         aADD(aInfo, {"ctcValor",   _aItens[nX,6]})
         aADD(aInfo, {"peso",       _aItens[nX,7]})
         aADD(aInfo, {"volumem3",   _aItens[nX,8]})
         aADD(aInfo, {"paletes",    _aItens[nX,9]})
         aADD(aInfo, {"qtdVolumes", _aItens[nX,10]})
         aADD(aInfo, {"-------------", ""})
      Next
   ElseIf cTp == "E"
      // Adicionado por Rhyan Macedo da Silva - 13/09/2016
      If (Empty(_aEmb))
         MsgInfo('Não há volumes para os itens especificados.')
         Return
      EndIf
      //
      cNome := "-> Embalagens"
      For nX := 1 to len(_aEmb)
         If (nPos := aScan(aAuxEmb,{|x| x[1] == _aEmb[nX,1] })) == 0
            aADD(aAuxEmb, {_aEmb[nX,1], 1})
         Else
            aAuxEmb[nPos, 2] += 1
         Endif
      Next
      dbSelectArea("CB3")
      CB3->(dbSetOrder(1))
      For nX := 1 to len(aAuxEmb)
         If CB3->(MsSeek( xFilial("CB3") + aAuxEmb[nX,1] ))
            aADD(aInfo, { CB3->CB3_CODEMB + "-" + Alltrim(CB3->CB3_DESCRI), aAuxEmb[nX,2] })
         Endif
      Next
      // Adicionado por Rhyan Macedo da Silva - 13/09/2016
      // If( Empty ( aInfo ))
      // AADD( aInfo , 'Sem volumes', 0)
      // EndIf
      //
   Endif
   // Cria Fonte para visualização
   oFont := TFont():New('Courier New',,-12,.T.)
   DEFINE MSDIALOG oDlgCons FROM 5, 5 TO 300, 410 PIXEL TITLE OemToAnsi("Informações SimFrete")
   oSay := TSay():New(002,002,{|| cNome },oDlgCons,,oFont,,,,.T.,CLR_BLUE,CLR_GREEN,200,20)
   DEFINE FONT oFont2 NAME "Mono AS" SIZE 6,15
   @ 012, 005 LISTBOX oList FIELDS HEADER "Campo","Dados" SIZE 196, 120 OF oDlgCons  PIXEL
   oList:SetArray(aInfo)
   oList:bLine:= {|| {aInfo[oList:nat,1],aInfo[oList:nat,2]}}
   oList:oFont := oFont
   oList:SetFocus()
   DEFINE SBUTTON FROM 135, 175  TYPE 1 ACTION (oDlgCons:End())  ENABLE
   ACTIVATE MSDIALOG oDlgCons CENTERED
Return
//*****************************************************
Static Function _setPrazo()
   Local lRet := .T.
   if _oWSDL:SetOperation("setPrazo")
      If lRet .AND. !_oWSDL:SetValPar("prazo",{"setPrazo"}, '99')
         lRet := .F.
      Endif
      // -- se deu erro manda mensagem senao executa web
      If !lRet
         MsgAlert("Erro ao setar informações (setPrazo): " + _oWSDL:cError )
      Else
         If !(lRet := _oWSDL:SendSoapMsg())
            MsgAlert("Erro ao executar método (setPrazo): " + _oWSDL:cError )
         Else
            _aRetWS := getRespXml(_oWSDL:GetSoapResponse(),'setPrazo')
            //U_ShowArray(_aRetWS)
         Endif
      Endif
   Else
      MsgAlert("Erro ao utilizar operação (setPrazo): " + _oWSDL:cError)
   Endif
Return lRet

#Include "Protheus.ch"
#Include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma MT116XMLCT Autor Willian Wamser    บ Data ณ  28/08/20         บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada utilizado na rotina de importa็ใo de XML  บฑฑ
ฑฑบDesc.     ณ de nota fiscal eletr๔nica referente a conhecimento de      บฑฑ
ฑฑบDesc.     ณ transporte que disponibiliza o objeto XML para             บฑฑ
ฑฑบDesc.     ณ implementa็๕es diversas do usuแrio.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*

OBSERVAวรO: Removido as altera็๕es para nใo afetar o sistema.

*/

User Function MT116XMLCT()

      //MT116XMLCT fun็ใo chadamada no arquivo MATA116I na linha 880, parโmetros repassados via Paramixb (oXML,cDoc,cSerie,cFornCTe,cLojaCTe,"T","PF")

      /*Local nAtual:= 0
      Local cMsg:=""
      Local cChave:=""

      Local cDoc:=""
      Local cSerie:=""
      Local cFornCTe:=""
      Local cLojaCTe:=""
      Local nVTotCte:=0
      Local nVUnCte:=0
      Local nPIcms:=0

      Private oXML:=Paramixb[1]
      Private oChaves:= Nil

      cDoc:=Paramixb[2]
      cSerie:=Paramixb[3]
      cFornCTe:=Paramixb[4]
      cLojaCTe:=Paramixb[5]

      If TYPE("oXML") == "O"

            oChaves := oXML:_InfCte:_InfCTeNorm:_InfDoc:_InfNFe
            If TYPE("oChaves") == "A" //Quando o n๓ esta como array significa que tem mais de uma tag igual, ou seja mais de uma nota referenciada.

                  nVTotCte:=Val(oXML:_InfCte:_VPrest:_VRec:Text)
                  nVUnCte:=Val(oXML:_InfCte:_VPrest:_VRec:Text)
                  nPIcms:=fGetPcICMS(oXML)

                  fDeleteSDT(cDoc,cSerie,cFornCTe,cLojaCTe)

                  For nAtual := 1 To Len(oChaves)

                        cChave:=oChaves[nAtual]:_Chave:Text

                        fAddSDT(nAtual,cDoc,cSerie,cFornCTe,cLojaCTe,nVUnCte,nVTotCte,cChave,nPIcms,Len(oChaves))

                        cMsg += "Chave: "+cChave+", "
                        cMsg += Chr(13)+Chr(10)
                  Next
            Else //Se nใo quer dizer que tem apenas uma.
                  nVTotCte:=Val(oXML:_InfCte:_VPrest:_VRec:Text)
                  nVUnCte:=Val(oXML:_InfCte:_VPrest:_VRec:Text)
                  nPIcms:=fGetPcICMS(oXML)
                  cChave:=oChaves:_Chave:Text

                  fDeleteSDT(cDoc,cSerie,cFornCTe,cLojaCTe)
                  fAddSDT(1,cDoc,cSerie,cFornCTe,cLojaCTe,nVUnCte,nVTotCte,cChave,nPIcms,1)
                  cMsg += "Chave: "+cChave
            EndIf
            fCriaArq(cMsg)

      endif*/

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  28/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo por criar aquivo pra log para analisar fun็ใo.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCriaArq(cTxt)

      Local nHandle := FCREATE("\Testfile.txt")

      if nHandle = -1
            conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
      else
            FWrite(nHandle, cTxt)
            FClose(nHandle)
      EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  28/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por adicionar os registros na SDT.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAddSDT(cItem,cDoc,cSerie,cFornCTe,cLojaCTe,nVUnCte,nVTotCte,cChave,nAliqICMS,nItens)

      Local aDadosForn:=fRtDadoFor(cFornCTe,cLojaCTe)
      Local cCnpjForne:=aDadosForn[1]
      Local cUfForn:=aDadosForn[2]
      Local cFrete:=""
      Local aDadoNfCom:={}

      aDadoNfCom:=fPesNotaF2(cChave)


      If(cUfForn=='RS' .or. cUfForn=='SC' .or. cUfForn=='PR' .or. cUfForn=='MS' .or. cUfForn=='MT'.or. cUfForn=='DF' .or. cUfForn=='GO')
            cFrete:="FRETE1"
      Elseif(cUfForn=='PB' .or. cUfForn=='MA' .or. cUfForn=='PI' .or. cUfForn=='AL' .or. cUfForn=='SE'.or. cUfForn=='PE' .or. cUfForn=='CE' .or. cUfForn=='RN' .or. cUfForn=='BA' .or. cUfForn=='AP' ;
      .or. cUfForn=='TO' .or. cUfForn=='PA')
      
            cFrete:="FRETE2"
      
      Elseif(cUfForn=='SP' .or. cUfForn=='MG' .or. cUfForn=='ES' .or. cUfForn=='RJ' .or. cUfForn=='AC'.or. cUfForn=='AM' .or. cUfForn=='RO' .or. cUfForn=='RR')
            cFrete:="FRETE3"
      EndIf

      RecLock("SDT",.T.)
      SDT->DT_FILIAL	:= xFilial("SDT")						// Filial
      SDT->DT_ITEM	:= StrZero(cItem,TamSX3("DT_ITEM")[1])		// Item
      
      SDT->DT_COD		:=cFrete						      // Codigo do produto
      
      SDT->DT_FORNEC	:= cFornCTe							// Forncedor
      SDT->DT_LOJA	:= cLojaCTe							// Loja
      SDT->DT_DOC		:= cDoc							// Docto
      SDT->DT_SERIE	:= cSerie 					   		// Serie
      SDT->DT_CNPJ	:= cCnpjForne	                        	// Cnpj do Fornecedor
      SDT->DT_QUANT	:= 1								// Quantidade
      SDT->DT_VUNIT	:= Round(nVUnCte/nItens,2)                      // Valor Unitแrio
      SDT->DT_TOTAL	:= Round(nVUnCte/nItens,2)                      // Vlor Total
      SDT->DT_CHVNFO    := cChave

      If(Len(aDadoNfCom)>0)
            SDT->DT_NFORI     :=aDadoNfCom[1][1]
            SDT->DT_SERIORI   :=aDadoNfCom[1][2]
      EndIf

      If nAliqICMS>0
            SDT->DT_PICM := nAliqICMS
      EndIf

      SDT->(MsUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  01/09/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar o numero de nota e serie   บฑฑ
ฑฑบDesc.     ณ da nota pesquisada via chave pelo parโmetro.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesNotaF2(cChave)

      Local cQuery:=""
      Local aRetorno:={}
      
      cQuery+=" SELECT "
      cQuery+="  F2_DOC, "
      cQuery+="  F2_SERIE "
      cQuery+=" FROM  "
      cQuery+=" "+RetSqlName("SF2")+" "
      cQuery+=" WHERE "
      cQuery+="  F2_CHVNFE='"+cChave+"' "
      cQuery+="  AND "
      cQuery+="  F2_FILIAL='"+xFilial("SF2")+"' "
      cQuery+="  AND "
      cQuery+="  D_E_L_E_T_<>'*' "

      If Select("QRYSF2") <> 0
		QRYSF2->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
      TCQUERY cQuery NEW ALIAS "QRYSF2"

	While QRYSF2->(!Eof())
		aadd(aRetorno,{QRYSF2->F2_DOC,QRYSF2->F2_SERIE})	
		QRYSF2->(Dbskip())
	End

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  28/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo por criar aquivo pra log para analisar fun็ใo.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetPcICMS(oXML)

      Local nZ:=0
      Local nBaseICMS:=0
      Local lBaseICMS:=.F.
      Local nValICMS:=0
      Local lValICMS:=.F.
      Local nAliqICMS:=0
      Local lAliqICMS:=.F.

      Private oICMSTipo:=Nil
      Private oICMSNode:=Nil

      // Apuracao do ICMS para as diversas situacoes tributarias
      If ValType(XmlChildEx(oXML:_InfCte:_imp,"_ICMS")) <> "U"
            If ( oICMS := oXML:_INFCTE:_IMP:_ICMS ) != Nil
                  If ( oICMSTipo := XmlGetChild( oICMS, 1 )) != Nil
                        For nZ := 1 To 5	// O nivel maximo para descer dentro da tag que define o tipo do ICMS para obter tanto base quanto valor ้ 5, conforme manual de orientacao do CTe
                              If ( oICMSNode := XmlGetChild( oICMSTipo, nZ )) != Nil
                                    If "vBC" $ oICMSNode:REALNAME
                                          nBaseICMS := Val(oICMSNode:TEXT)
                                          lBaseICMS := .T.
                                    ElseIf "vICMS" $ oICMSNode:REALNAME
                                          nValICMS := Val(oICMSNode:TEXT)
                                          lValICMS := .T.
                                    ElseIf "pICMS" $ oICMSNode:REALNAME
                                          nAliqICMS := Val(oICMSNode:TEXT)
                                          lAliqICMS := .T.
                                    EndIf
                                    If lBaseICMS .And. lValICMS .And. lAliqICMS
                                          Exit
                                    EndIf
                              EndIf
                        Next nZ
                  EndIf
            EndIf
      EndIf
Return nAliqICMS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  28/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para obter o cnpj e estado da transportadora.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRtDadoFor(cCodFornec,cLjFornec)

      Local aRetorno:={}

      DbSelectArea("SA2")
      DBSetOrder(1)
      DBSeek(xFilial("SA2")+cCodFornec+cLjFornec)
      AAdd(aRetorno,SA2->A2_CGC)
      AAdd(aRetorno,SA2->A2_EST)
      DBCloseArea("SA2")

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  MT116XMLCT  บAutor  Willian Wamser    บ Data ณ  28/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para deletar o ๚nico registro criado pelo    บฑฑ
ฑฑบDesc.     ณ Protheus na SDT referente a nota que esta sendo importada. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteSDT(cDoc,cSerie,cFornCTe,cLojaCTe)

      Local cQryDel:=""
      Local nStatusDel:=0
      Local aDadosForn:={}
      Local cCnpjForne:=""
      Local lErro:=.F.

      aDadosForn:=fRtDadoFor(cFornCTe,cLojaCTe)
      cCnpjForne:=aDadosForn[1]

      cQryDel+=" UPDATE "
      cQryDel+="        "+RetSqlName("SDT")+" "
      cQryDel+=" SET "
      cQryDel+="        D_E_L_E_T_='*', "
      cQryDel+="        R_E_C_D_E_L_=R_E_C_N_O_ "
      cQryDel+=" WHERE "
      cQryDel+=" 	      DT_FILIAL='"+xFilial("SDT")+"' "
      cQryDel+=" 	      AND "
      cQryDel+=" 	      DT_CNPJ='"+cCnpjForne+"' "
      cQryDel+=" 	      AND "
      cQryDel+=" 	      DT_FORNEC='"+cFornCTe+"' "
      cQryDel+=" 	      AND "
      cQryDel+=" 	      DT_LOJA='"+cLojaCTe+"' "
      cQryDel+=" 	      AND "
      cQryDel+=" 	      DT_DOC='"+cDoc+"' "
      cQryDel+=" 	      AND "
      cQryDel+=" 	      DT_SERIE='"+cSerie+"' "

      nStatusDel := TCSqlExec(cQryDel)

      if (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
            lErro:=.T.
      endif

Return lErro

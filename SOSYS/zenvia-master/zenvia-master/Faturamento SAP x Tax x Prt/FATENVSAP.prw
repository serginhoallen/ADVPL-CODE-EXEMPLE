*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | FATENVSAP | Autor |     SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 17/01/2024	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Função de ENVIO DE CT2   AO SAP                             |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 17/01/2024  |      Criação da funcao             |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*


#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"
#DEFINE  ENTER CHR(13)+CHR(10) 


User Function FATENVSAP(ObjRegua)

Local cPerg	   := "FATENVSAP"
Local aArea    := GetArea()



    If !Pergunte(cPerg,.T.)
		Return nil
	EndIf

    FWMsgRun(, {|oSay| process(oSay) }, "Processando", "Processando dados aguarde...")

    RestArea(aArea)
Return

Static Function Process(oSay)


Local cSql     := ""
Local aArea    := GetArea()
Local cJson    := ""
Local aCre     := {}
Local aDeb     := {}
Local nI       := 1
Local aRecno   := {}
Local nAtual   := 0 
Local aNotas   := {}
Local oFWMSEx  := FWMsExcel():New()
Local oExcel

//---------------------------Sérgio--------------------------//
	Local cXml     := ""                                     //
	Local cTag     := ""                                     //
	Local cNSAP    := ""                                     //
	Local cSZWXml  := ""                                     //
	Local cDeb     := ""                                     //
	Local cCred    := ""                                     //
	Local cLine    := ""                                     //
	Local cKey     := ""                                     //
//-----------------------------------------------------------//

    cSQL += " SELECT COUNT(*) OVER (PARTITION BY ' ') NTOT, CT2_FILIAL, CT2_AT04DB, CT2_DATA, CT2_LOTE, CT2_HIST, CT2_SBLOTE, CT2_DOC, " + ENTER
    cSQL += " CT2_LINHA, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_CCD, CT2_DC , CT2_CCC, CT2_KEY,R_E_C_N_O_ AS RECNO FROM  "+  RetSqlName("CT2") + " " + ENTER
    cSQL += " WHERE CT2_FLGSAP  = 'F' AND "  + ENTER
    cSQL += " D_E_L_E_T_ = '' " + ENTER
    cSQL += " AND CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+ "' AND '"  + DTOS(MV_PAR02) + "' " + ENTER
    If alltrim(cFilant) == "0601"
        cSQL += " AND CT2_FILIAL = '0601' AND CT2_DC <> '4' AND CT2_LOTE = '008850' " + ENTER
    Else 
        cSQL += " AND CT2_FILIAL = '0104' AND CT2_DC <> '4' "
        if (MV_PAR03) == 1
            cSQL += " AND CT2_LOTE = '008820' " + ENTER
        elseif (MV_PAR03) == 2
            cSQL += " AND CT2_LOTE = '008850' " + ENTER
        Endif
    Endif
    cSQL += " ORDER BY RECNO,CT2_DATA, CT2_LINHA "

    cArqExc := Alltrim(MV_PAR04)

    If Empty(cArqExc)
        MSGSTOP( "Por favor preencha o caminho para salvar o arquivo resultado em excel", "Erro!" )
        Return 
    Endif

    dbUseArea(.T., "TOPCONN",TCGENQRY(,,cSQL), "TMP01", .F.,.T.)
    nTotal := TMP01->NTOT
    While TMP01->(!EOF()) 

		cLOTE    := TMP01->CT2_LOTE
		cSbLote  := TMP01->CT2_SBLOTE
		cDoc     := TMP01->CT2_DOC
		cDeb     := TMP01->CT2_DEBITO
		cCred    := TMP01->CT2_CREDITO
		cLine    := TMP01->CT2_LINHA
        cData    := TMP01->CT2_DATA
        cValor   := TMP01->CT2_VALOR
        If TMP01->CT2_DC <> '4'
            If  cLOTE == '008820'
                cNota  := substr(TMP01->CT2_AT04DB,5)
                cSerie := substr(TMP01->CT2_AT04DB,1,3)
            else 
                cNota  := Alltrim(TMP01->CT2_AT04DB)
                cSerie := 'RSC'
            Endif
        Endif
        nAtual++
        
        
		cKey     := Substr(TMP01->CT2_KEY,7,6)
        cJson := ""
        aCre  := {}
        aDeb  := {}
        cJson += ' { "COMP_CODE": "ZEBR", ' + ENTER

        cJson += '"ANO_PROTHEUS": "'+SUBSTRING(CT2_DATA,1,4) +'",'  + ENTER//Pegar os ultimos 4 dígitos do campo CT2_DATA + ENTER

        cJson += '"DOC_TYPE": "TV", ' + ENTER

        cJson += '"DOC_DATE": "'  + TMP01->CT2_DATA +'",'+ ENTER // CT2_AT04DB, posiciona na SF2 e Informa campo F2_EMISSAO + ENTER

        cJson += '"PSTNG_DATE": "' + TMP01->CT2_DATA +'",' + ENTER

        cJson += '"DOC_PROTHEUS": "'+TMP01->CT2_LOTE+TMP01->CT2_SBLOTE+TMP01->CT2_DOC +'",' + ENTER

        cJson += '"USR_PROTHEUS": "TTPROTHEUS",' + ENTER

        cJson += '"GLO_REF1_HD": "MOV. Total Voice",' + ENTER

        cJson += '"HEADER_TXT": "MOV. Total Voice",' + ENTER
        //cJson += '"HEADER_TXT": "'+TMP01->CT2_HIST+'",' + ENTER

        aRecno := {}
        While cLOTE == TMP01->CT2_LOTE .and. cSbLote == TMP01->CT2_SBLOTE .and. cDoc == TMP01->CT2_DOC

            If TMP01->CT2_DC = '1'  
                aadd(aDeb,{PadL(alltrim(TMP01->CT2_LINHA),5,'0'), PadL(alltrim(TMP01->CT2_DEBITO),10,'0'), TMP01->CT2_LOTE+TMP01->CT2_SBLOTE+TMP01->CT2_DOC , TMP01->CT2_DATA,CVALTOCHAR(ROUND((TMP01->CT2_VALOR),2)),Alltrim(TMP01->CT2_HIST),Alltrim(TMP01->CT2_CCD)})
            Elseif TMP01->CT2_DC = '2' 
                aadd(aCre,{PadL(alltrim(TMP01->CT2_LINHA),5,'0'), PadL(alltrim(TMP01->CT2_CREDIT),10,'0'), TMP01->CT2_LOTE+TMP01->CT2_SBLOTE+TMP01->CT2_DOC , TMP01->CT2_DATA,CVALTOCHAR(ROUND((TMP01->CT2_VALOR),2)),Alltrim(TMP01->CT2_HIST),Alltrim(TMP01->CT2_CCC)})
            Elseif TMP01->CT2_DC = '3'
                aadd(aDeb,{PadL(alltrim(TMP01->CT2_LINHA),5,'0'), PadL(alltrim(TMP01->CT2_DEBITO),10,'0'), TMP01->CT2_LOTE+TMP01->CT2_SBLOTE+TMP01->CT2_DOC , TMP01->CT2_DATA,CVALTOCHAR(ROUND((TMP01->CT2_VALOR),2)),Alltrim(TMP01->CT2_HIST),Alltrim(TMP01->CT2_CCD)}) 
                aadd(aCre,{PadL(alltrim(TMP01->CT2_LINHA),5,'0'), PadL(alltrim(TMP01->CT2_CREDIT),10,'0'), TMP01->CT2_LOTE+TMP01->CT2_SBLOTE+TMP01->CT2_DOC , TMP01->CT2_DATA,CVALTOCHAR(ROUND((TMP01->CT2_VALOR),2)),Alltrim(TMP01->CT2_HIST),Alltrim(TMP01->CT2_CCC)})
            Endif
            aadd(aRecno,TMP01->RECNO)
            nAtual++
            TMP01->(dbSkip())
        end

        If !Empty(aDeb)
                cJson += ' "debito":[ { ' + ENTER 
                For nI := 1 to len(aDeb)
                    cJson += jsonitem(aDeb[nI][1],aDeb[nI][2],aDeb[nI][3],aDeb[nI][4],aDeb[nI][5],aDeb[nI][6],aDeb[nI][7])
                    If nI < len(aDeb)
                        cJson += "},{" + ENTER
                    else 
                        cJson += "}],"  + ENTER
                    Endif
                Next Ni 
            Endif

        If !Empty(aCre)
            cJson += ' "credito":[ { ' + ENTER
            For nI := 1 to len(aCre)
                cJson += jsonitem(aCre[nI][1],aCre[nI][2],aCre[nI][3],aCre[nI][4],aCre[nI][5],aCre[nI][6],aCre[nI][7]) 
                If nI < len(aCre)
                    cJson += "},{" + ENTER
                else 
                    cJson += "}]"  + ENTER
                Endif
            Next Ni 
        Endif
            
        cJson += "}"

        

        //Pega o texto e transforma em objeto
        oJson := JsonObject():New()
        cErro := oJson:FromJson(cJson)

        nTimeOut := 120 
        aHeadOut := {} 
        cHeadRet := "" 
        sPostRet := ""                   

        aAdd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')') 
        aadd(aHeadOut,'Content-Type: application/xml') 
        //aAdd(aHeadOut , "Authorization: Basic "+Encode64("sb-fd56a3bd-2306-44f0-9eb8-54ef88fd8c26!b873|it-rt-zenvia-cpidev!b106"+":"+"b419ab6c-abeb-4605-9478-fc73a471c57f$Gh2gm9ZQYIG-Bn30rWI5gCzrNHrufQcTTVzgex9GxxY=" ) ) //TESTE SAP
        aAdd(aHeadOut , "Authorization: Basic "+Encode64("sb-dc106991-e438-4d0c-bf88-93531d561cf1!b1466|it-rt-zenvia-cpiprd!b106"+":"+"df43721e-39e2-4f43-9725-2561146106d9$bmqz9j5vLgXyF7Gmzgxg1F2_65Z3T9vqsUrKWblp1PI=" ) ) //PRD SAP
        //cUrl1 := ("https://zenvia-cpidev.it-cpi008-rt.cfapps.br10.hana.ondemand.com/http/Protheus/S4H/createAccountTV") //TESTE SAP 
        cUrl1 := ("https://zenvia-cpiprd.it-cpi008-rt.cfapps.br10.hana.ondemand.com/http/Protheus/S4H/createAccountTV")  //PRD 

        _cResult  := HTTPPost(cUrl1, "",cJson,nTimeOut,aHeadOut,@cHeadRet)

//=====================================================-Sérgio-==============================================================//

		/*cQuery:="SELECT CT2_FILIAL, CT2_AT04DB, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_SEQIDX, CT2_MOEDLC, CT2_FILORI, CT2_EMPORI,"  + ENTER                                                                                                              //
		cQuery+=" CT2_LINHA, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_CCD, CT2_DC , CT2_CCC, CT2_KEY, CT2_LOGSAP,CT2_TPSALD"  + ENTER
		cQuery+=" FROM "+RetSqlName("CT2")+" "      + ENTER                                                                  //                                                                    
		cQuery+=" WHERE CT2_FLGSAP  = 'F' "         + ENTER                                                                  //                                                                    
		cQuery+=" AND D_E_L_E_T_ = '' "             + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_FILIAL = '0104' "         + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_LOTE   = '"+cLOTE+"' "    + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_SBLOTE = '"+cSbLote+"' "  + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_DOC    = '"+cDoc+"' "     + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_DEBITO = '"+cDeb+"' "     + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_CREDIT = '"+cCred +"' "   + ENTER                                                                  //                                                                    
		cQuery+=" AND CT2_LINHA  = '"+cLine+"' "                                                                             //                                                         
                                                                                                                             //         
		dbUseArea(.T., "TOPCONN",TCGENQRY(,,cQuery),cAliasNew, .T.,.T.)                                                      //                                                                                
                                                                                                                             //         
		cT2Data:=(cAliasNew)->CT2_DATA                                                                                       //                                               
		cT2Emp :=(cAliasNew)->CT2_EMPORI                                                                                     //                                                 
		cT2Fil :=(cAliasNew)->CT2_FILORI                                                                                     //                                                 
		cT2Moed:=(cAliasNew)->CT2_MOEDLC                                                                                     //                                                 
		cT2SEQ :=(cAliasNew)->CT2_SEQIDX                                                                                     //                                                 
		cT2TPS :=(cAliasNew)->CT2_TPSALD  */                                                                                   //                                                 
                                                                                                                             //         
		oJson:FromJson(_cResult)                                                                                             //                                         
                                                                                                                             //         
		If ValType(_cResult) <> 'C'                                                                                          //                                            
                                                                                                                             //         
			For nI := 1 to Len(aRecno)                                                                                                                //         
                DBSELECTAREA("CT2")                                                                                              //                                        
                DBSETORDER(1)                                                                                                    //                                  
                DBGOTO( aRecno[nI])                  //                                                                                                                    
                Reclock("CT2",.F.)                                                                                           //                                           
                    CT2->CT2_LOGSAP := "Ocorreu um erro na plataforma SAP"                                                                                    //                                                 
                MsUnlock()                                                                                                   //                                   
               
            Next nI                                                                                                                  //                          
		Else                                                                                                                 //                                                                                                                                      //
			                                                                                                                 //
			if oJson['status'] == 'S'                                                                                        //
				cNSAP := oJson['numerodocumento']                                                                            //
                                                                                                                             //                                                                                                
				DBSELECTAREA("CT2")                                                                                          //                                                                                                                    
				DBSETORDER(1)   
                For nI := 1 to Len(aRecno)                                                                                             //                                                                                                              
                    DBGOTO( aRecno[nI])                    //                                                                                                                                                                                         
                    Reclock("CT2",.F.) 
                        CT2->CT2_FLGSAP := .T.                                                                                        //                                                                                                                     
                        CT2->CT2_LOGSAP := "Numero SAP: "+cNSAP                                                                  //                                                                                                                                            
                    MsUnlock()                                                                                               //                                                                                                               
 
                Next nI                                                                                                        //                                                                                                                                                                                                              
                                                                                                                             //                                                                                 
				cTag  := "<SAP_NUMBER>"+cValtoChar(cNSAP)+"</SAP_NUMBER>"                                                    //                                                                                                                                                                                                             
                                                                                                                             //                                                                                                                                                                                                              //                                                                                                                                                                                                              
				if cLOTE == "008820"                                                                           //
					DBSELECTAREA('SZW')                                                                                      //
					DBSETORDER(1)
					if DBSEEK(xFilial('SZW')+ cSerie + cNota)        //
					//IF DBSEEK(xFilial('SZW')+cKey) 
						cSZWXml := SZW->ZW_XML        //Pegando o XML                                                        //                                                                       //
						RecLock("SZW",.F.)                                                                                   //
						SZW->ZW_NUMSAP := cNSAP      //string ou numero/ inserindo o numero SAP                              //
						MsUnLock()                                                                                           //

                        if !Empty(cSZWXml) 
                            cError  := ""                                                                                      //
                            cXml    := Strtran(cSZWXml,'<NFe xmlns="">','<NFe xmlns="">'+ctag) //inserindo a tag no xml          //                                                      											 //                                                                                                                 //                                                                                                                                                                      //
                            nHandle := FCREATE("\Xml_SAP\"+alltrim(cNota)+".xml")                                                                                                //
                            FWRITE(nHandle,cXml)                                                                                  //
                            FCLOSE(nHandle)
                            
                            nStatus := SFTPUpld1("\Xml_SAP\"+alltrim(cNota)+".xml","/"+alltrim(cNota)+".xml", "172.22.129.80",;
                            "svc_protheusexporter","&0cdkd*#YRcVZq$V",@cError)
                            if (nStatus != 0)
                                SZW->ZW_LOG := ("Falha ao transferir : "+cError)
                            endif                                                                                                //
                        EndIf                                                                                                    //
					Endif                                                                                                         //
				EndIf                                                                                                        //
			Else 
                For nI := 1 to Len(aRecno)                                                                                                                //         
                    DBSELECTAREA("CT2")                                                                                              //                                        
                    DBSETORDER(1)                                                                                                    //                                  
                    DBGOTO( aRecno[nI])                                                               
                    Reclock("CT2",.F.)                                                                                           //                                           
                        CT2->CT2_LOGSAP := _cResult                                                                                     //                                                 
                    MsUnlock()                                                                                                   //                                   
               
                Next nI
            Endif                                                                                                                //
		EndIf                                                                                                                //
		aadd(aNotas,{cNota,cData,IF(cLOTE=='008820',"EMISSAO/CANCELAMENTO EMISSAO","BAIXA/CANCELAMENTO BAIXA"),cValor,IF(oJson['status']=='S',cNSAP,"ERRO AO ENVIAR SAP")})                                                                                                                    //
//===========================================================================================================================//
        oSay:SetText("Enviando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
    End
    TMP01->(dbCloseArea())


    If !Empty(aNotas)
        cArq := cArqExc+'SAPRESULT_'+FWTIMESTAMP()+'.xml'
         //Criando a SAP RESULT
        oFWMSEx:AddworkSheet("SAP RESULT")
        //Adicionando a tabela
        oFWMSEx:AddTable ("SAP RESULT","Resultado SAP")
        //Adicionando as colunas
        oFWMSEx:AddColumn("SAP RESULT","Resultado SAP","Nota",1,1)
        oFWMSEx:AddColumn("SAP RESULT","Resultado SAP","Data",2,2)
        oFWMSEx:AddColumn("SAP RESULT","Resultado SAP","LOTE",1,1)
        oFWMSEx:AddColumn("SAP RESULT","Resultado SAP","VALOR",1,1)
        oFWMSEx:AddColumn("SAP RESULT","Resultado SAP","SAP",1,1)

        For nI := 1 to Len(aNotas)
            oFWMSEx:AddRow("SAP RESULT","Resultado SAP",{aNotas[nI][1],aNotas[nI][2],aNotas[nI][3],aNotas[nI][4],aNotas[nI][5]})
        Next nI

        oFWMSEx:Activate()
        oFWMSEx:GetXMLFile(cArq)
     
        //Abrindo o excel e abrindo o arquivo xml
        oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
        oExcel:WorkBooks:Open(cArq)           //Abre uma planilha
        oExcel:SetVisible(.T.)                 //Visualiza a planilha
        oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
    Endif
    RestArea(aArea)
    
Return


Static Function Jsonitem (cLinha,cConta,cChave,cData,cValor,cHist,cCC)

Local cJson := ""
Local cSap  := ""

    cJson += '"POSNR_ACC": "'+ cLinha +'",' + ENTER

    
    cJson += '"GL_ACCOUNT": "'+cConta +'",' + ENTER
	//cJson += '"GL_ACCOUNT": "0021600039",' + ENTER

    cJson += '"ITEM_TEXT": "'+alltrim(cHist)+'", ' + ENTER

    cJson += '"ALLOC_NMBR": "'+ cChave +'",' + ENTER

    cJson += '"Efetiva": "'+ cData  +'",' + ENTER

    cJson += '"AMT_DOCCUR": "'+cValor +'",' + ENTER

    //cJson += '"COSTCENTER": "CPUEX80202", '+ ENTER
    cSAP  := Posicione('CTT', 1, FWxFilial('CTT') + cCC, 'CTT_SAP')

    iF empty(cSAP) 
        cJson += '"COSTCENTER": "CPUEX80202", '+ ENTER
    else
        cJson += '"COSTCENTER": "' + ALLTRIM(cSAP) +'",' + ENTER
    endif

    cJson += '"PROFIT_CTR": "CPEXPS",' + ENTER

    cJson += '"ORDERID": "", ' + ENTER

    cJson += '"BUS_AREA": "" '+ ENTER


Return cJson


User function SUPLOGPRT()

Local cURL    := "https://api.superlogica.net/v2/financeiro/notafiscal" //MV_SUPLOG
Local oRest   := Nil
Local aHeader := {}
Local cDtini  := dtos(FirstDate(date())) //cDtini  := '20240401'
Local cDtFim  := dtos(date())
Local cStatus := '0' // 0 = emitidas   -1 = canceladas
Local stEnvio := 'convertidas'
Local nPagina := 1
Local cItPag  := '1'
Local cLog    := ""
Local lFim    := .T.
Local oJson   := JsonObject():new()
Local cError   := ""
Local cWarning := ""
Local lCriaNota:= .F.
Local nI      := 1
Local aCabec   := {}
Local aItens   := {}
Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.


    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0104" //TABLES "SZW", "SF2", "SC5","SC6", "SE1"


    cNatEx    := SUPERGETMV("MV_NEXML",.F., "1015")
    cProdEx   := SUPERGETMV("MV_PEXML",.F., "000647")
    cTesEx    := SUPERGETMV("MV_TEXML",.F., "503")
    cCCEx     := SUPERGETMV("MV_CCEXML",.F., "3010201")//"3010602")
    cProdIn   := SUPERGETMV("MV_PIXML", .F., "000630")
    cTesIn    := SUPERGETMV("MV_TIXML",.F., "501")
    cNatIn    := SUPERGETMV("MV_NIXML", .F., "1014")
    cCCIn     := SUPERGETMV("MV_CCIXML",.F., "3010201")//"301060admin	1")

    aAdd(aHeader,'User-Agent: PostmanRunTime/7.36.0')
    aAdd(aHeader,'Accept-Encoding: application/gzip, deflate, br')
    aAdd(aHeader,'Accept:*/*')
    aAdd(aHeader,'Connection: keep-alive')
    aAdd(aHeader,'app_token: 60aa3e93-17c9-42b6-b9ca-6a57ee41ca10')
    aAdd(aHeader,'access_token: 196ec15f-a89b-4b5a-952d-0b88c2f01818')

    oRest := FWRest():New(cURL)

	//setfunname("SUPLOGPRT")

    While lFim 
        aCabec := {}
        aLinha := {}
        aItens := {}
        lCrianota := .F.
        oRest:setPath("?dtInicio="+cDtini+"&dtFim="+cDtFim+"&status="+cStatus+"&statusEnvio="+stEnvio+"&tipo=&pagina="+aLLTRIM(STR(nPagina))+"&itensPorPagina="+cItPag)

        If oRest:Get(aHeader)
            ConOut("GET", oRest:GetResult())
        Else
            ConOut("GET", oRest:GetLastError())
            Return
        EndIf

        cResult := decodeUtf8(oRest:getResult())

        If cResult == "[]"
            lFim := .F. // sai do loop
        Endif

        If lFim
            cErro := FwJSONDeserialize(oREST:cResult, @oJSON)

            If !cErro
                ConOut("GET", oRest:GetLastError())
                Return
            Endif
            
            cLog := "Leu com Sucesso API "
            cEmisNot := STod(SUBSTR( oJson[1]:DT_SAIDA_NOT, 7, 4)+SUBSTR( oJson[1]:DT_SAIDA_NOT, 1, 2)+SUBSTR( oJson[1]:DT_SAIDA_NOT, 4, 2))
            DBSELECTAREA( "SZW" )
            SZW->(Dbsetorder(1))
            if !(SZW->(DBseek(xFilial("SZW") + "RSC" + oJson[1]:NM_NFSE_NOT )))
                Reclock("SZW",.T.)
                SZW->ZW_XML      := oJson[1]:TX_NFSEXML_NOT
                SZW->ZW_NOTA     := oJson[1]:NM_NFSE_NOT
                SZW->ZW_DATA     := date()
                SZW->ZW_HORA     := Time()
                SZW->ZW_STPRT    := '1'
                SZW->ZW_LOG      := cLog + ENTER
                SZW->ZW_PREFIXO  := "RSC"

                MsUnlock()

                lCrianota:= .T.
    
            Endif
                
            cLog += "Realizando o Parser XML "    
            oXml := XmlParser( oJson[1]:TX_NFSEXML_NOT, "_", @cError, @cWarning )

            If (oXml == NIL )
                cLog += "Falha ao gerar Objeto XML : "+cError+" / "+cWarning
                Reclock("SZW",.F.)
                SZW->ZW_LOG      += cLog + ENTER
                MsUnlock()
                nPagina++
                Loop
            Endif

            SA1->(dbSetOrder(3)) 
            
            If AttIsMemberOf(oXml:_NFE:_CPFCNPJTOMADOR, "_CPF")
                cCGC := oXml:_NFE:_CPFCNPJTOMADOR:_CPF:TEXT 
            Else 
                cCGC := oXml:_NFE:_CPFCNPJTOMADOR:_CNPJ:TEXT
            Endif 


			If SA1->(! MsSeek(xFilial("SA1") + cCGC))
                cLog += "Cliente nao encontrado sera feito o cadastro" + ENTER
                cLog += CliXml2(oXml) 
                If !('sucesso' $ cLog) 
                    Reclock("SZW",.F.)
                    SZW->ZW_LOG      += cLog + ENTER
                    MsUnlock()
                    nPagina++
                    Loop
                Else 
                    SA1->(dbSetOrder(3)) 
					If SA1->(!MsSeek(xFilial("SA1") + cCGC ))
                        cLog += "CPF/CNPJ não encontrado do Xml apos o cadastro. Verifique"
                        Reclock("SZW",.F.)
                        SZW->ZW_LOG      += cLog + ENTER
                        MsUnlock()
                        nPagina++
                        Loop
                    Endif    
                Endif
            Else 
                cLog += "Cliente ja cadastrado" + ENTER
            Endif 

            If lCrianota

                cNum := GetSxeNum("SC5", "C5_NUM")
                //cNum := GetSxeNum("SC5","SC5010")  
                ConfirmSx8()
                aadd(aCabec, {"C5_NUM"      , cNum                                  , Nil })
                aadd(aCabec, {"C5_TIPO"     , "N"                                   , NIL })
                aadd(aCabec, {"C5_CLIENTE"  , SA1->A1_COD                           , Nil })
                aadd(aCabec, {"C5_LOJACLI"  , SA1->A1_LOJA                          , Nil })
                if(SA1->A1_PAIS <> "105")
                    aadd(aCabec, {"C5_NATUREZ"  , cNatEx                            , Nil })
                Else 
                    aadd(aCabec, {"C5_NATUREZ"  , cNatIn                            , Nil })
                EndIf 
                aAdd(aCabec, {"C5_MOEDTIT"	, 1	                                    , Nil })
                aAdd(aCabec, {"C5_MOEDA"	, 1                                     , Nil })
                aAdd(aCabec, {"C5_EMISSAO"	, cEmisNot                          	, Nil })
                aAdd(aCabec, {"C5_TIPOCLI"	, "F"                                   , Nil })
                aAdd(aCabec, {"C5_ZENIMP"	, "S"                                   , Nil })
                if empty(SA1->A1_COND)
                    aadd(aCabec, {"C5_CONDPAG", "519"                               , Nil })
                else
                    aadd(aCabec, {"C5_CONDPAG", SA1->A1_COND						, Nil })
                endif
                aadd(aCabec, {"C5_XMLNUM", oJson[1]:NM_NFSE_NOT                    , Nil })
                aadd(aCabec, {"C5_XMLDAT", cEmisNot                                , Nil })
                bCliEx := .F.

                iF (SA1->A1_PAIS <> "105")
                    bCliEx := .T.
                endif
                cNumItem := '00'
                For nI := 1 To len(oJson[1]:SERVICOS)
                    cNumItem := Soma1(cNumItem)
					aLinha := {}
                    aadd(aLinha,{"C6_ITEM"       , cNumItem , Nil})
                    if (bCliEx) 
                        aadd(aLinha,{"C6_PRODUTO", cProdEx  , Nil})
                        aadd(aLinha,{"C6_TES"    , cTesEx   , Nil})
                        aadd(aLinha,{"C6_CONTA"  , cCCEx    , Nil})
                    else
                        aadd(aLinha,{"C6_PRODUTO", cProdIn  , Nil})
                        aadd(aLinha,{"C6_TES"    , cTesIn   , Nil})
                        aadd(aLinha,{"C6_CONTA"  , cCCIn    , Nil})
                    endif

                    aadd(aLinha,{"C6_QTDVEN" , val(oJson[1]:SERVICOS[nI]:QUANTIDADE)                      , Nil })
                    aadd(aLinha,{"C6_PRCVEN" , val(oJson[1]:SERVICOS[nI]:VALOR_UNITARIO) , Nil })
                    aadd(aLinha,{"C6_VALOR"  , val(oJson[1]:SERVICOS[nI]:QUANTIDADE) *val(oJson[1]:SERVICOS[nI]:VALOR_UNITARIO), Nil })
                    aAdd(aLinha,{"C6_QTDLIB" , val(oJson[1]:SERVICOS[nI]:QUANTIDADE)    , Nil })
                    aadd(aItens, aLinha)
                Next nI

                aRet :=  U_SO_MTA410I(aCabec, aItens, 3, .F.)

                if aRet[1]    
                    cLog += "Pedido incluido com sucesso. NUMERO: " + cNum + ENTER
                        
                    cDoc := Z030DOC( 3,cNum,aItens ) // Inclusao do Documento de Saida - Leandro Marquardt 31/05/2016
                    cLog += "Documentos de Saída Numero:  " + cDoc + " incluido com sucesso." + ENTER
                    Reclock("SZW",.F.)
                        SZW->ZW_LOG      += cLog + ENTER
                    MsUnlock()
                        
                Else 
                    cLog += "Erro na inclusao do pedido de venda " 
                    Reclock("SZW",.F.)
                        SZW->ZW_LOG      += cLog + ENTER
                    MsUnlock()
                Endif
                
            Endif
			aCabec := {}
			aItens := {}
            oJson   := nIl
            nPagina++ 
        Endif
        
    End 

    //agora verifico cancelamentos

    nPagina := 1
    cStatus := '-1'
    lFim    := .T.
    While lFim 
        oRest:setPath("?dtInicio="+cDtini+"&dtFim="+cDtFim+"&status="+cStatus+"&statusEnvio="+stEnvio+"&tipo=&pagina="+aLLTRIM(STR(nPagina))+"&itensPorPagina="+cItPag)

        If oRest:Get(aHeader)
            ConOut("GET", oRest:GetResult())
        Else
            ConOut("GET", oRest:GetLastError())
			nPagina++ 
            Loop
        EndIf

        cResult := decodeUtf8(oRest:getResult())

        If cResult == "[]"
            lFim := .F. // sai do loop
        Endif

        If lFim
            cErro := FwJSONDeserialize(oREST:cResult, @oJSON)

            If !cErro
                ConOut("GET", oRest:GetLastError())
                nPagina++  
				Loop
            Endif
            
            cEmisNot := STod(SUBSTR( oJson[1]:DT_EMISSAO_NOT, 7, 4)+SUBSTR( oJson[1]:DT_EMISSAO_NOT, 1, 2)+SUBSTR( oJson[1]:DT_EMISSAO_NOT, 4, 2))
            DBSELECTAREA( "SZW" )
            SZW->(Dbsetorder(1))
            if (SZW->(DBseek(xFilial("SZW") + "RSC" + oJson[1]:NM_NFSE_NOT ))) //tem que existir nota na SZW 
                //verifico se existe na SF2
                DBSELECTAREA( "SF2" )
                SF2->(Dbsetorder(1))
                if (SF2->(DBseek(xFilial("SF2") +padr(oJson[1]:NM_NFSE_NOT,TAMSX3("F2_DOC")[1]) + "RSC"))) //tem que existir nota na SF2
                    lDel := U_delxml(oJson[1]:NM_NFSE_NOT)
                    If lDel == .T.
                        RecLock('SZW', .F.)
                            SZW->(DbDelete())
                        SZW->(MsUnlock())
                    else 
                        ConOut("GET", "Erro ao excluir a nota")
                    Endif
                Else
                    ConOut("GET", "Nota nao existe na SF2")
                Endif
            else 
                ConOut("GET", "Nota nao foi integrada no sistema ou ja esta cancelada")

            Endif
        Endif
        nPagina++ 
        oJson   := nIl
    End
    RESET ENVIRONMENT // Fecha o ambiente
Return 




Static function CliXML2(oXml)


Local aSA1Auto  := {}
Local aRegCC2   := {}
Local nOpcAuto  := 3//MODEL_OPERATION_INSERT
Local nRet      := 0
Local cNum      := ""
Local cPais     := ""
//Local cEstrang  := ""
Local cCodPais  := ""
Local cDdd      := ""
Local cTel      := ""
Local cQuery    := ""
Local cNome     := ""
Local cCodMun   := ""
Local cEst      := ""
Local cCGC      := (IIf (AttIsMemberOf(oXml:_NFE:_CPFCNPJTOMADOR, "_CPF"),oXml:_NFE:_CPFCNPJTOMADOR:_CPF:TEXT,oXml:_NFE:_CPFCNPJTOMADOR:_CNPJ:TEXT)) 
Local cCep      := ""
Local cTipo     := ""
Local cEmail    := ""
Local cComplem  := ""
Local cBairro   := ""
Local cEnd      := ""
Local cPessoa   := (IIf (AttIsMemberOf(oXml:_NFE:_CPFCNPJTOMADOR, "_CPF"),"F","J"))
Local cMun      := ""
Local cNomeFant := ""
Local cEstado   := ""

Private lMsErroAuto := .F.
    
    cNum := GetSxeNum("SA1", "A1_COD")

    IIF( Select('T_CC2')  !=0, T_CC2->(DbCLoseArea()  ), ) // Pegando dados da cidade
	cQuery := " SELECT CC2_EST, CC2_CODMUN, CC2_MUN FROM " + RetSqlName("CC2") + " WHERE D_E_L_E_T_ <> '*' 
    cQuery += " AND CC2_CODMUN = '"+SUBSTR(oXml:_NFE:_ENDERECOTOMADOR:_CIDADE:TEXT,3)+"' "
    cQuery += " AND CC2_EST = '"+oXml:_NFE:_ENDERECOTOMADOR:_UF:TEXT+"' "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_CC2", .F., .T.)

    aRegCC2 := {} 							// Limpa Array
	WHILE T_CC2->(!EOF()) 					// Salva o Índice 1
        Aadd(aRegCC2,{T_CC2->CC2_EST,T_CC2->CC2_CODMUN,T_CC2->CC2_MUN})
        T_CC2->(dbSkip()) 					// Próximo registro
    EndDo
    T_CC2->(dbCloseArea())

    If len(aRegCC2) == 1 // Se encontra a cidade, pega o estado
        cPais    := "105"
        cCodPais := "01058"
        cTipo    := "F"
        cEst     := aRegCC2[1][1]
        cCodMun  := aRegCC2[1][2]
        cMun     := alltrim(aRegCC2[1][3])
        
        If !Empty(oXml:_NFE:_RAZAOSOCIALTOMADOR:TEXT)
            cNomeFant := SubStr(UPPER(oXml:_NFE:_RAZAOSOCIALTOMADOR:TEXT),0,20)
        endif 

        If Empty(cEnd)
            cEnd := UPPER(oXml:_NFE:_ENDERECOTOMADOR:_LOGRADOURO:TEXT)
            IIF(Empty(cEnd), cEnd := "NAO INFO NO XML", )
        EndIf

        If Empty(cBairro)
            cBairro := UPPER(oXml:_NFE:_ENDERECOTOMADOR:_BAIRRO:TEXT)
            IIF(Empty(cBairro), cBairro := "NAO INFO NO XML", )
        EndIf

        If Empty(cComplem) .and. AttIsMemberOf(oXml:_NFE:_ENDERECOTOMADOR, "_COMPLEMENTOENDERECO")
            cComplem := UPPER(oXml:_NFE:_ENDERECOTOMADOR:_COMPLEMENTOENDERECO:TEXT)
        EndIf

        If Empty(cEmail) .and. AttIsMemberOf(oXml:_NFE, "_EMAILTOMADOR")
            cEmail := oXml:_NFE:_EMAILTOMADOR:TEXT
        EndIf

        If Empty(cNome) 
            cNome := UPPER(oXml:_NFE:_RAZAOSOCIALTOMADOR:TEXT)
        EndIf

        If Empty(cCep)
            cCep := UPPER(oXml:_NFE:_ENDERECOTOMADOR:_CEP:TEXT)
        Endif

        iF eMPTY(cEstado)
            cEstado := Alltrim(UPPER(oXml:_NFE:_ENDERECOTOMADOR:_UF:TEXT))
        Endif

        // Dados do Cliente
        aAdd(aSA1Auto,{"A1_COD"     , cNum      , Nil })
        aAdd(aSA1Auto,{"A1_LOJA"    , "01"      , Nil })
        aAdd(aSA1Auto,{"A1_NATUREZ" , "1000"    , Nil })
        aAdd(aSA1Auto,{"A1_TIPO"    , cTipo     , Nil })
        aAdd(aSA1Auto,{"A1_NREDUZ"  , cNomeFant , Nil }) 
        aAdd(aSA1Auto,{"A1_EST"     , cEst      , Nil })
        aAdd(aSA1Auto,{"A1_COD_MUN" , cCodMun   , Nil }) // Deve ser colocado após o estado
        aAdd(aSA1Auto,{"A1_PAIS"    , cPais     , Nil })
        aAdd(aSA1Auto,{"A1_CODPAIS" , cCodPais  , Nil })
        aAdd(aSA1Auto,{"A1_NOME"    , cNome     , Nil })
        aAdd(aSA1Auto,{"A1_PESSOA"  , cPessoa   , Nil })
        aAdd(aSA1Auto,{"A1_END"     , cEnd      , Nil }) 
        aAdd(aSA1Auto,{"A1_BAIRRO"  , cBairro   , Nil }) 
        aAdd(aSA1Auto,{"A1_MUN"     , cMun      , Nil })
        aAdd(aSA1Auto,{"A1_COMPLEM" , cComplem  , Nil })
        aAdd(aSA1Auto,{"A1_CGC"     , cCGC      , Nil })
        aAdd(aSA1Auto,{"A1_EMAIL"   , cEmail    , Nil })
        aAdd(aSA1Auto,{"A1_CEP"     , cCep      , Nil })
        aAdd(aSA1Auto,{"A1_EST"     , cEstado   , Nil })

        MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,nOpcAuto)  // Chamada para cadastrar o cliente.

        If lMsErroAuto 
            cLog := "Erro ao incluir cliente. Verifique os dados" + ENTER
            //mostraerro()
        Else
            cLog := "Cliente incluído com sucesso!" + ENTER
        EndIf
    else
        cLog := "Não foi possivel encontrar a cidade" + ENTER
    Endif


Return cLog



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Z030DOC  ³ Autor ³ Leandro Marquardt     ³ Data ³31/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que gera o Documento de Saida.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Z030DOC( nExp01,cExp01,aExp01 )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 - Opcao de inclusao                                 ³±±
±±³          ³ cExp01 - Numero do PV                                      ³±±
±±³          ³ aExp01 - Array com os itens do PV                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cNota - Numero da NF                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Z030DOC( nOpc,cNumPed,aItens )

	Local aPvlNfs := {}
	Local nI      := 0

	Local cNota   := ""
	Local cSerie  := "RSC"
	
	nOpc := Iif( nOpc == Nil,3,nOpc )
	
	If nOpc == 3
	
		For nI := 1 to Len( aItens )

	    	SC9->(dbSetOrder(1))
			SC9->(dbSeek(xFilial("SC9") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial("SC5") + cNumPed ) )                             //FILIAL+NUMERO
			SC6->(dbSetOrder(1))
			SC6->(dbSeek(xFilial("SC6") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
			SE4->(dbSetOrder(1))
			SE4->(dbSeek(xFilial("SE4") + SC5->C5_CONDPAG) )                      //FILIAL+CONDPAG
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + aItens[nI][2][2]) )                     //FILIAL+PRODUTO
			SB2->(dbSetOrder(1))
			SB2->(dbSeek(xFilial("SB2") + aItens[nI][2][2] + SC6->C6_LOCAL) )     //FILIAL+PRODUTO+LOCAL
			SF4->(dbSetOrder(1))
			SF4->(dbSeek(xFilial("SF4") + SC6->C6_TES ))                          //FILIAL+CODIGO

			aAdd( aPvlNfs , { cNumPed      ,;     //NUMERO PEDIDO
			                  aItens[nI][1][2] ,; //ITEM PEDIDO
			                  aItens[nI][1][2] ,; //SEQUENCIA
			                  aItens[nI][5][2] ,; //QUANTIDADE
			                  aItens[nI][6][2] ,; //PRECO VENDA
			                  aItens[nI][2][2] ,; //PRODUTO
			                  .F.              ,;
			                  SC9->(RecNo())   ,;
			                  SC5->(RecNo())   ,;
			                  SC6->(RecNo())   ,;
			                  SE4->(RecNo())   ,;
			                  SB1->(RecNo())   ,;
			                  SB2->(RecNo())   ,;
			                  SF4->(RecNo()) })			
                                                                           
		Next nI

        cNota   := MaPvlNfs(aPvlNfs,cSerie,.F.,.F.,.F.,.F.,.F.,0,0,.F.,.F.)
		aPvlNfs := {}

	EndIf

Return( cNota )



//a funcao abaixo é para enviar apenas para o SFTP titulos que por alguma consequencia nao foram integrados


User function SFTPSAP()

Local aTit := {} //aqui colocar os titulos
Local nI   := 1

PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0104" TABLES 'SZW'


    aTit := {'304442',;
        '304540',;
        '304541',;
        '304542',;
        '304543',;
        '304544',;
        '304545',;
        '304546',;
        '304547',;
        '304548',;
        '304549',;
        '304550',;
        '304551',;
        '304552',;
        '304553',;
        '304554',;
        '304555',;
        '304556',;
        '304557',;
        '304558',;
        '304559',;
        '304560',;
        '304561',;
        '304562',;
        '304563',;
        '304564',;
        '304565',;
        '304566',;
        '304567',;
        '304568',;
        '304569'}

    For nI := 1 to len(aTit)

        DBSELECTAREA('SZW')                                                                                      //
		DBSETORDER(1)
        
		if DBSEEK(xFilial('SZW')+ "RSC" + aTit[nI])
            cNSAP := SZW->ZW_NUMSAP
            cTag  := "<SAP_NUMBER>"+cValtoChar(cNSAP)+"</SAP_NUMBER>"          //
			//IF DBSEEK(xFilial('SZW')+cKey) 
			cSZWXml := SZW->ZW_XML        //Pegando o XML                                                        //                                                                       //
            if !Empty(cSZWXml) 
                cError  := ""                                                                                      //
                cXml    := Strtran(cSZWXml,'<NFe xmlns="">','<NFe xmlns="">'+cTag) //inserindo a tag no xml          //                                                      											 //                                                                                                                 //                                                                                                                                                                      //
                nHandle := FCREATE("\Xml_SAP\"+alltrim(aTit[nI])+".xml")                                                                                                //
                FWRITE(nHandle,cXml)                                                                                  //
                FCLOSE(nHandle)
                            
                nStatus := SFTPUpld1("\Xml_SAP\"+alltrim(aTit[nI])+".xml","/"+alltrim(aTit[nI])+".xml", "172.22.129.80",;
                            "svc_protheusexporter","&0cdkd*#YRcVZq$V",@cError)
                if (nStatus != 0)
                        SZW->ZW_LOG := ("Falha ao transferir : "+cError)
                endif                                                                                                //
            EndIf                                                                                                    //
		Endif  
    Next nI         


RESET ENVIRONMENT 
Return

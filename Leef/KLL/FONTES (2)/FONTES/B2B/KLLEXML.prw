#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} XMLB2BMnu
Função que será chamada via Menu para que seja enviado por e-mail os arquivos XML da NFE e B2B.
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
/*/
User Function XMLB2BMnu()

    Local aFiltroNFE := {}
    Local aPergs     := {}
    Local aNFE       := {}
    Local nDoc       := 0

    aAdd(aPergs,{1,"Número" ,Space(9),"","","SF2VEI","",0,.T.})
    aAdd(aPergs,{1,"Serie"  ,Space(3),"","",""      ,"",0,.T.})
    aAdd(aPergs,{1,"Cliente",Space(6),"","","SA1"   ,"",0,.F.})
    aAdd(aPergs,{1,"Loja"   ,Space(2),"","",""      ,"",0,.F.})

    If !ParamBox( aPergs, "Filtrar NFE", @aFiltroNFE, ,,,,,,"XMLB2BMnu", .T., .T. )
    	Return
    EndIf

    aNFE := RetNFE( .T., FWxFilial("SF2"), aFiltroNFE[1], aFiltroNFE[2], aFiltroNFE[3], aFiltroNFE[4] )

    For nDoc := 1 To Len( aNFE )

        DbSelectArea("SF2")
        DbSetOrder(1)
        DbSeek( FWxFilial("SF2") + aNFE[nDoc,1] + aNFE[nDoc,2] + aNFE[nDoc,3] + aNFE[nDoc,4] ) 

        GeraXMLB2B( .T. )
    Next

Return


/*/{Protheus.doc} XMLB2BSCH
Função que será chamada via Schedule para que seja enviado por e-mail os arquivos XML da NFE e B2B.
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param aParam, array, Empresa e Filial para a geração da rotina
/*/
User Function XMLB2BSCH( aParam )

    Local aTabelas := { "SA1,SF2,SD2,DA3,DA4,SA4" }
    Local nDoc     := 0

    RPCSetType(3)  //Nao consome licensas
    
    RpcSetEnv( aParam[1], aParam[2], /*Usuário*/, /*Senha*/, "FAT", "XMLB2BSCH", aTabelas )

        aNFE := RetNFE( .F., aParam[2] )

        For nDoc := 1 To Len( aNFE )

            DbSelectArea("SF2")
            DbSetOrder(1)
            DbSeek( aParam[2] + aNFE[nDoc,1] + aNFE[nDoc,2] + aNFE[nDoc,3] + aNFE[nDoc,4] ) 

            GeraXMLB2B( .F. )
        Next
    
    RpcClearEnv()

Return


/*/{Protheus.doc} RetNFE
Retornar os dados da NFE para consulta
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param lManual, logical, Rotina executada via Menu ou Schedule
@param cFil, character, Filial
@param cDoc, character, Número da NF
@param cSerie, character, Serie da NF
@param cCliente, character, Cliente da NF
@param cLoja, character, Loja da NF
@return array, Dados da NF
/*/
Static Function RetNFE( lManual, cFil, cDoc, cSerie, cCliente, cLoja )

    Local lTemCmpB2B := .F.
    Local lAdd   := .T.
    Local aNFE   := {}
    Local cQuery := ""
    Local cNFE   := GetNextAlias()
    Local cClilib:= "000309/002933"
    If cCliente $ cClilib
       cClilib := cCliente
    else
       cClilib :="000309"
    Endif
    DbSelectArea("SF2")
    lTemCmpB2B := ( FIELDPOS( "F2_DTB2B" ) > 0 .And. FIELDPOS( "F2_HRB2B" ) > 0 )

    cQuery +=  "SELECT F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_CHVNFE "
    If lTemCmpB2B
    	cQuery += ", F2_DTB2B, F2_HRB2B "
    EndIf
    cQuery +=    "FROM " + RetSqlName("SF2") + " "
    cQuery +=   "WHERE D_E_L_E_T_ = ' ' "
    cQuery +=     "AND F2_FILIAL = '" + cFil + "' "
   // cQuery +=     "AND F2_CLIENTE = '000309' " // Somente para o Cliente MBB
    cQuery +=     "AND F2_CLIENTE = '"+cClilib+"'"// Somente para o Cliente MBB
    cQuery +=     "AND F2_LOJA = '01' "
    cQuery +=     "AND F2_EMISSAO >= '20200310' " // Data de Corte
    cQuery +=     "AND F2_TIPO = 'N' " // Somente notas de Venda
    
    If lManual 
        cQuery += "AND F2_DOC = '" + cDoc + "' "
        cQuery += "AND F2_SERIE = '" + cSerie + "' "
    Else
        If lTemCmpB2B
            cQuery += "AND TRIM( F2_DTB2B ) IS NULL "   // Campo customizado com a Data de envio do e-mail do XML do B2B
            cQuery += "AND TRIM( F2_HRB2B ) IS NULL "   // Campo customizado com a Hora de envio do e-mail do XML do B2B
        EndIf
        cQuery += "AND TRIM( F2_CHVNFE ) IS NOT NULL " // Somente NFE Autorizada pelo Sefaz
    EndIf

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cNFE, .F., .F. )

    If (cNFE)->( EOF() )
        IIF( lManual, Alert( "Não foi localizada a NFE para o envio !" ), NIL )
    EndIf

    While (cNFE)->( !EOF() )

        lAdd := .T.
        
        If lManual
        
            If Empty( (cNFE)->F2_CHVNFE ) .Or. Len( (cNFE)->F2_CHVNFE ) <> 44
                
                Alert( "NF " + (cNFE)->F2_DOC + " não foi autorizada pela Sefaz !" )
                lAdd := .F.

            ElseIf lTemCmpB2B
            
            	If !Empty( (cNFE)->F2_DTB2B )
	            
	                If !MSGYESNO( "Já foi enviado o XML B2B do documento " + (cNFE)->F2_DOC + ", deseja reenviar ?", "Reenvio do XML B2B" )
	                    lAdd := .F.
	                EndIf
                EndIf
            
            EndIf
        
        EndIf

        If lAdd
            AADD( aNFE, { (cNFE)->F2_DOC, (cNFE)->F2_SERIE, (cNFE)->F2_CLIENTE, (cNFE)->F2_LOJA } )
        EndIf

        (cNFE)->( DbSkip() )
    EndDo
    (cNFE)->( DbCloseArea() )

Return( aNFE )


/*/{Protheus.doc} GeraXMLB2B
Envio do e-mail com o XML da NFE e do B2B.
@type function
@author Jorge Alberto - Solutio
@since 10/03/2020
@param lManual, logical, Se a rotina está sendo chamada do Menu ( customizado ) ou se está sendo executada via Schedule
@return logical, Verdadeiro se o e-mail foi enviado com os anexos
/*/
Static Function GeraXMLB2B( lManual )

    Local lRet          := .F.
    Local dDtB2B        := CtoD("")
    Local cChvNFE       := ""
    Local cArqNFE       := ""
    Local cDir          := AllTrim( SuperGetMV("ES_EXPB2B",,"\B2B\") )
    Local cError        := ""
    Local cWarning      := ""
    Local cMsg          := ""
    Local cDescVeic     := ""
    Local cTpDoc        := ""
    Local cCNH          := ""
    Local cTpTransp     := ""
    Local cCGCTransp    := ""
    Local cTpTrpRedesp  := ""
    Local cCGCTrpRedesp := ""
    Local cXMLB2B       := ""
    Local aDadosMail    := {}
    Local oXMLB2B

    Begin Sequence

        If Right( cDir, 1 ) <> "\"
            cDir := cDir + "\"
        EndIf

        If !ExistDir( cDir )
            MakeDir( cDir )
        EndIf

        cChvNFE := SF2->F2_CHVNFE
        dDtB2B  := IIF( SF2->(FIELDPOS( "F2_DTB2B" )) > 0, SF2->F2_DTB2B, dDtB2B )

        DbSelectArea("SA1")
        DbSetOrder( 1 )
        DbSeek( FWxFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA )

        If !Empty( SF2->F2_VEICUL1 )
            DbSelectArea("DA3")
            DbSetOrder(1)
            DbSeek( FWxFilial("DA3") + SF2->F2_VEICUL1 )
            cDescVeic  := AllTrim( DA3->DA3_DESC )

            If !Empty( DA3->DA3_MOTORI )
                DbSelectArea("DA4")
                DbSetOrder(1)
                DbSeek( FWxFilial("DA4") + DA3->DA3_MOTORI )
                // 001 - CNH,   002 - CPF,   003 - RG
                cTpDoc :=          IIF( !Empty( DA4->DA4_REGCNH ), "001"          , IIF( Len(AllTrim(DA4->DA4_CGC)) == 11, "002", "003" ) )
                cCNH   := AllTrim( IIF( !Empty( DA4->DA4_REGCNH ), DA4->DA4_REGCNH, DA4->DA4_CGC  ) )
            EndIf
        EndIf

        If !Empty( SF2->F2_TRANSP )
            DbSelectArea("SA4")
            DbSetOrder(1)
            DbSeek( FWxFilial("SA4") + SF2->F2_TRANSP )
            If !Empty( SA4->A4_CGC )
                cTpTransp  := IIF( Len( AllTrim(SA4->A4_CGC) ) == 11, "002", "001" )
                cCGCTransp := AllTrim( SA4->A4_CGC )
            EndIf
        EndIf

        If !Empty( SF2->F2_REDESP )
            DbSelectArea("SA4")
            DbSetOrder(1)
            DbSeek( FWxFilial("SA4") + SF2->F2_REDESP )
            If !Empty( SA4->A4_CGC )
                cTpTrpRedesp  := IIF( Len( AllTrim(SA4->A4_CGC) ) == 11, "002", "001" )
                cCGCTrpRedesp := AllTrim( SA4->A4_CGC )
            EndIf
        EndIf

        // Retorna a string do XML B2B no padrão ANFAVEA
        cXMLB2B := CriaXML( cChvNFE, "", lManual, cDescVeic, cTpDoc, cCNH, cTpTransp, cCGCTransp, cTpTrpRedesp, cCGCTrpRedesp, dDtB2B )
        
        // Rotina padrão que valida a string XML com o XSD
        If !XmlSVldSch( cXMLB2B, "NFeb2b_v1.20.xsd", @cError, @cWarning )
        	// Se deu erro, gera um XML com o texto que nao foi validado 
        	MEMOWRITE( cDir + "B2B-ANFAVEA-" + AllTrim( SF2->F2_DOC ) + "-" + AllTrim( SF2->F2_SERIE ) + ".xml", cXMLB2B )
            IIF( lManual, Alert( "Arquivo do XML B2B não foi validado conforme as regras do Schema."+CRLF+"Para a NFe número " + SF2->F2_DOC +CRLF+CRLF+ "Erro: " + cError ), NIL )
            Break
        EndIf

        // Consulta e Baixa o arquivo XML validado pela Sefaz.
        cArqNFE := BuscaXML( lManual, cDir, cChvNFE )

        If ( Empty( cArqNFE ) .Or. At( ".xml", cArqNFE ) <= 0 )
            IIF( lManual, Alert( "XML não localizado (SPED050)" ), NIL )
            Break
        EndIf

        cXMLB2B := ""
        // Chamo novamente a mesma rotina porem agora ira montar o XML que serah enviado 
        // sendo que o arquivo NAO estah no formato da ANFAVEA.
        cXMLB2B := CriaXML( cChvNFE, cArqNFE, lManual, cDescVeic, cTpDoc, cCNH, cTpTransp, cCGCTransp, cTpTrpRedesp, cCGCTrpRedesp, dDtB2B )

        // Apaga o arquivo XML da NFE
        FERASE( cArqNFE )
        
        oXMLB2B := XmlParser( cXMLB2B, "_", @cError, @cWarning )

        If oXMLB2B == NIL
            MEMOWRITE( cDir + "B2B-ERRO-" + AllTrim( SF2->F2_DOC ) + "-" + AllTrim( SF2->F2_SERIE ) + ".xml", cXMLB2B )
            IIF( lManual, Alert( "Problemas na criação do XML B2B:" +CRLF+ "Erro: " + cError +CRLF+ "Alerta: "+ cWarning ), NIL )
            Break
        EndIf

        // Grava o arquivo no diretório \B2B\ a partir do rootPath
        //SAVE oXMLB2B XMLFILE cDir + "B2B-" + cChvNFE + ".xml" // Esse comando retira o cabeçalho <?xml version="1.0" encoding="ISO-8859-1"?>
        MEMOWRITE( cDir + "B2B-" + AllTrim( SF2->F2_DOC ) + "-" + AllTrim( SF2->F2_SERIE ) + ".xml", cXMLB2B )

        aAdd( aDadosMail, SF2->F2_DOC  )
        aAdd( aDadosMail, SF2->F2_SERIE)
        aAdd( aDadosMail, cDir + "B2B-" + AllTrim( SF2->F2_DOC ) + "-" + AllTrim( SF2->F2_SERIE ) + ".xml" )

		// Monta o texto do e-mail que será enviado.
        cMsg := MontaMsg( lManual, aDadosMail )

		// Envia o e-mail anexando os arquivos
        If EnvMail( lManual, cMsg, aDadosMail )
            
            IIF( lManual, MSGINFO( "E-mail enviado com sucesso !", "XML B2B" ), NIL )

            // Atualiza os campos customizados da NF com os dados do Envio do XML.
            DbSelectArea( "SF2" )

            If ( FIELDPOS( "F2_DTB2B" ) > 0 .And. FIELDPOS( "F2_HRB2B" ) > 0 )
                RecLock( "SF2", .F. )
                    SF2->F2_DTB2B := Date()
                    SF2->F2_HRB2B := Left( Time(), 5 )
                MsUnLock()
            EndIf

            lRet := .T.
        EndIf

        // Apaga o arquivo XML do servidor
        FERASE( aDadosMail[ 3 ] )
        
    End Sequence

    FREEOBJ( oXMLB2B )
    
Return( lRet )



/*/{Protheus.doc} BuscaXML
Consultar e baixar o arquivo XML da NFE.
@type function
@author Jorge Alberto - Solutio
@since 10/03/2020
@param cDir, character, Diretório para geração do XML
@param cChave, character, Chave do XML
@return character, Texto do nome do arquivo
/*/
Static Function BuscaXML( lManual, cDir, cChave )

	Local cServer := ALLTRIM(GETMV("ES_B2BITSS")) //IP do DBAccess TSS
	Local cBanco  := ALLTRIM(GETMV("ES_B2BSTSS")) + "/" + ALLTRIM(GETMV("ES_B2BBTSS")) //SGDB + Base TSS
	Local cSql    := ""
	Local cArq    := ""
    Local cChNFE  := GetNextAlias()
	Local nPorta  := GETMV("ES_B2BPTSS") //Porta do TSS 
	Local nHndERP := AdvConnection()
	Local nConTSS := 0
	
	// Abre a conexão com o TSS da filial
	nConTSS := TCLINK( AllTrim( cBanco ), AllTrim( cServer ), nPorta )
	
	If nConTSS < 0
		IIf( lManual, Alert('Não foi possivel conectar no servidor do TSS !'), NIL )
	Else
	
		TCSetConn( nConTSS )
	
		cSql := "SELECT UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,0001)) AS XML1, "
		cSql += 	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,2001)) AS XML2, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,4001)) AS XML3, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,6001)) AS XML4, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,8001)) AS XML5, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,10001)) AS XML6, "
        cSql += 	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,12001)) AS XML7, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,14001)) AS XML8, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,16001)) AS XML9, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,18001)) AS XML10, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,20001)) AS XML11, "
        cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,22001)) AS XML12, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(XML_SIG,2000,24001)) AS XML13, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(S54.XML_PROT,2000,0001)) AS AUT1, "
		cSql +=  	   "UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(S54.XML_PROT,2000,2001)) AS AUT2 "
		cSql +=   "FROM SPED050 S50 "
	    cSql +=   "INNER JOIN SPED054 S54 ON ( S50.NFE_ID = S54.NFE_ID AND S54.CSTAT_SEFR = '100' ) "  
	    cSql +=  "WHERE DOC_CHV = '" + cChave + "' "
	    cSql +=    "AND STATUS = '6'"//Autorizada
		  
		DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cSql ), cChNFE, .F., .F. )
		(cChNFE)->( DbGoTop() )

        If (cChNFE)->( !EOF() )
        
            cArq := cChave + ".xml"

            // Grava no servidor o xml da Nota.
		    Memowrit( cDir + cArq, Alltrim( (cChNFE)->XML1 ) +;
		     						Alltrim( (cChNFE)->XML2 ) +;
		     						Alltrim( (cChNFE)->XML3 ) +;
		     						Alltrim( (cChNFE)->XML4 ) +;
		     						Alltrim( (cChNFE)->XML5 ) +;
		     						Alltrim( (cChNFE)->XML6 ) +;
                                    Alltrim( (cChNFE)->XML7 ) +;
		     						Alltrim( (cChNFE)->XML8 ) +;
		     						Alltrim( (cChNFE)->XML9 ) +;
		     						Alltrim( (cChNFE)->XML10 ) +;
		     						Alltrim( (cChNFE)->XML11) +;
                                    Alltrim( (cChNFE)->XML12 ) +;
		     						Alltrim( (cChNFE)->XML13) +;
		     						Alltrim( (cChNFE)->AUT1 ) +;
		     						Alltrim( (cChNFE)->AUT2 ) )
        EndIf
		(cChNFE)->( DbCloseArea() )
		
		// Fecha a conexão com o TSS
		TCUnlink( nConTSS )
	EndIf

	// Volta para a conexao com o ERP
	TCSetConn( nHndERP )

Return( cDir + cArq )


/*/{Protheus.doc} CriaXML
Montagem do XML B2B.
@type function
@author Jorge Alberto - Solutio
@since 10/03/2020
@param cChvNFE, character, Chave da NFE
@param cArqNFE, character, Arquivo da NFE
@param lManual, logical, Se a rotina está sendo executada de formal manual
@return character, string do XML B2B
/*/
Static Function CriaXML( cChvNFE, cArqNFE, lManual, cDescVeic, cTpDoc, cCNH, cTpTransp, cCGCTransp, cTpTrpRedesp, cCGCTrpRedesp, dDtB2B )

    Local nPosIni   := 0
    Local nPosFim   := 0
    Local nError    := 0
    Local aEmpKLL   := FWArrFilAtu() // Função padrão
    Local cCGC      := AllTrim( aEmpKLL[ SM0_CGC ] ) // define SM0_CGC em FWCOMMAND.CH - arquivo padrão na release 25
    Local cTextoNFE := ''
    //Local cPedCompra := ''
    Local cDataEmis := DtoS( SF2->F2_EMISSAO )
    Local cScript   := ''
    Local lVldXmlB2B := Empty( cArqNFE )

    If !lVldXmlB2B
	    // Abre o arquivo XML do NFE, para pegar parte do que já está gravado
	    nHandle := fOpen( cArqNFE, FO_READ + FO_COMPAT,,.T. )
	    nError  := fError()
		If ( nError == 0 )
			FSEEK( nHandle, 0, 0 )
			nTamArq := FSEEK( nHandle, 0, FS_END )
			FSEEK( nHandle, 0, 0 )
			cTextoNFE := Space( nTamArq )
			FREAD( nHandle, @cTextoNFE, nTamArq )
			fClose( nHandle )
	
	        nPosIni := At( "<NFe" , cTextoNFE )
	        nPosFim := At( "</protNFe>", cTextoNFE )+10
		Else
	        IIF( lManual, Alert( "Problemas na leitura do arquivo XML NFE:" +CRLF+ "Erro: " + Str( nError, 4 ) ), NIL )
	    EndIf
	EndIf

    cScript += '<?xml version="1.0" encoding="UTF-8"?>'
    If !lVldXmlB2B
    	cScript += '<nfeProcB2B>'
    EndIf

    // Adiciono na string TODA a tag NFEPROC da NFE
    If nPosIni > 0
    	cScript += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
    		cScript += SubStr( cTextoNFE, nPosIni, nPosFim )

            // Jorge Alberto - Solutio - 09/07/2021 - #30232 - Correção na tag sem espaço
            If At( 'TransformAlgorithm', cScript ) > 0
                cScript := Replace( cScript, 'TransformAlgorithm', 'Transform Algorithm' )
            EndIf
            // Douglas F. e Daniel Assis - 08/02/2023 - 64511 - Correção na tag sem espaço  
            If At( 'ReferenceURI', cScript ) > 0
                cScript := Replace( cScript, 'ReferenceURI', 'Reference URI')
            EndIf
            // Douglas F. e Douglas B. - 24/02/2023 - 64687 - Correção na tag sem espaço 
            If At( 'SignedInfoxmlns', cScript ) > 0
                cScript := Replace( cScript, 'SignedInfoxmlns', 'SignedInfo xmlns')
            EndIf

    	cScript += '</nfeProc>'
    EndIf

    cScript += '<NFeB2B'+IIF(!lVldXmlB2B, ' xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="NFeb2b_v1.20.xsd"', '')+'>'
    cScript += '<iCab versao="1.20">'
        If Empty( dDtB2B )
            cScript += '<fMensg>9</fMensg>' // Original, usado no primeiro envio
        Else
            cScript += '<fMensg>5</fMensg>' // Substituicao
        EndIf
        cScript += '<nDoc>' + PadL( AllTrim( SF2->F2_DOC ), 10, "0" ) + '</nDoc>'
        cScript += '<dEmiDoc>' + Left(cDataEmis,4) +"-"+ Substr(cDataEmis,5,2) +"-"+ Right(cDataEmis,2) + "T" + SF2->F2_HORA + ':00' + '</dEmiDoc>'
        cScript += '<tpNF>380</tpNF>'
        cScript += '<nNF>' + cValToChar( Val( SF2->F2_DOC ) ) + '</nNF>'
        cScript += '<serie>' + AllTrim( SF2->F2_SERIE ) + '</serie>'
        cScript += '<dEmi>' + Left(cDataEmis,4) +"-"+ Substr(cDataEmis,5,2) +"-"+ Right(cDataEmis,2) + '</dEmi>'
        cScript += '<dhPrevEntrega>' + Left(cDataEmis,4) +"-"+ Substr(cDataEmis,5,2) +"-"+ Right(cDataEmis,2) + "T" + SF2->F2_HORA + ':00' + '</dhPrevEntrega>'
        //cPedCompra := BuscaPedCompra( SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA )
        //cScript += '<xForn>' + cPedCompra + '</xForn>'

        cScript += '<chNFe>' + cChvNFE + '</chNFe>'
        //cScript += '<vProd>' + StrTran( Alltrim(Transform(SF2->F2_VALBRUT,"@E 999999999.99")), ",", "") + '</vProd>'

        cScript += '<partes>'
            cScript += RetEmit( cCGC )
            cScript += RetEmbarque( cCGC )
            cScript += RetEntrega( SA1->A1_CGC )
            cScript += RetComprador( SA1->A1_CGC )
            cScript += RetFaturado( SA1->A1_CGC )
            cScript += RetPagador( SA1->A1_CGC )
            cScript += RetFabricante( cCGC )
            cScript += RetComissionada( cCGC )
        cScript += '</partes>'

        cScript += RetTransp( SF2->F2_TPFRETE, cTpDoc, cCNH, cDescVeic, cTpTransp, cCGCTransp )

        If !Empty( cTpTrpRedesp )
            cScript += RetTranspRedesp( cTpTrpRedesp, cCGCTrpRedesp )
        EndIf

        cScript += RetProd( SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA )

        //cScript += RetInfEncDesc()

    cScript += '</iCab>'
    cScript += '</NFeB2B>'
    If !lVldXmlB2B
    	cScript += '</nfeProcB2B>'
    EndIf

Return( cScript )
        

// Static Function BuscaPedCompra( cDoc, cSerie, cCliente, cLoja )

//     Local cPedido   := ""
//     Local cTmp      := ""
//     Local nIt       := 0
//     Local aProd     := {}
    
//     aProd := GetProd( cDoc, cSerie, cCliente, cLoja )

//     For nIt := 1 To Len( aProd )
//         cTmp += aProd[ nIt, 4 ] + ", "
//     Next

//     // Retirar a última virgula
//     If !Empty( cTmp )
//         cPedido := SubStr( cTmp, 1, Len( cTmp ) - 2 )
//     EndIf

// Return( cPedido )

/*/{Protheus.doc} RetEmit
Retorna a TAG Emitente
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCGC, character, CGC do Emitente
@return character, tag do Emitente
/*/
Static Function RetEmit( cCGC )
    
    Local cRetEmit := ''
    
    cRetEmit += '<emit>'
        cRetEmit += '<tpEmit>001</tpEmit>'
        cRetEmit += '<cEmit>' + cCGC + '</cEmit>'
    cRetEmit += '</emit>'

Return( cRetEmit )



/*/{Protheus.doc} RetEmbarque
Retorna a tag do Embarque
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCGC, character, CGC do emitente do embarque
@return character, tag do Embarque
/*/
Static Function RetEmbarque( cCGC )
    Local cRetEmb := ''
    
    cRetEmb += '<embarque>'
        cRetEmb += '<tpEmbarque>005</tpEmbarque>'
        cRetEmb += '<cEmbarque>' + cCGC + '</cEmbarque>'
    cRetEmb += '</embarque>'

Return( cRetEmb )


/*/{Protheus.doc} RetEntrega
Retorna a Tag da Entrega
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCPFCli, character, CPF ou CGC do Cliente
@return character, tag da Entrega
/*/
Static Function RetEntrega( cCPFCli )
    Local cRetEnt := ''
    
    cRetEnt += '<entrega>'
        cRetEnt += '<tpEntrega>006</tpEntrega>'
        cRetEnt += '<cEntrega>' + cCPFCli + '</cEntrega>'
    cRetEnt += '</entrega>'
    
Return( cRetEnt )


/*/{Protheus.doc} RetComprador
Retorna a tag do Comprador
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCPFCli, character, CPF/CNPJ do Comprador
@return character, tag do Comprador
/*/
Static Function RetComprador( cCPFCli )
    Local cRetComp := ''
    
    cRetComp += '<comprador>'
        cRetComp += '<tpComprador>006</tpComprador>'
        cRetComp += '<cComprador>' + cCPFCli + '</cComprador>'
    cRetComp += '</comprador>'

Return( cRetComp )


/*/{Protheus.doc} RetFaturado
Retorna a tag para quem será a Fatura
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCPFCli, character, CPF/CNPJ do Cliente
@return character, tag da Fatura
/*/
Static Function RetFaturado( cCPFCli )
    Local cRetFat := ''
    
    cRetFat += '<faturado>'
        cRetFat += '<tpfaturado>006</tpfaturado>'
        cRetFat += '<cfaturado>' + cCPFCli + '</cfaturado>'
    cRetFat += '</faturado>'

Return( cRetFat )


/*/{Protheus.doc} RetPagador
Retorna a tag de quem irá pagar
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCPFCli, character, CPF/CNPJ do Pagador
@return character, tag do Pagador
/*/
Static Function RetPagador( cCPFCli )
    Local cRetPag := ''
    
    cRetPag += '<pagador>'
        cRetPag += '<tppagador>006</tppagador>'
        cRetPag += '<cpagador>' + cCPFCli + '</cpagador>'
    cRetPag += '</pagador>'

Return( cRetPag )


/*/{Protheus.doc} RetFabricante
Retorna a tag do Fabricante
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCGC, character, CGC do Fabricante'
@return character, tag do Fabricante
/*/
Static Function RetFabricante( cCGC )
    Local cRetFab := ''
    
    cRetFab += '<fabricante>'
        cRetFab += '<tpFabricante>005</tpFabricante>'
        cRetFab += '<cFabricante>' + cCGC + '</cFabricante>'
    cRetFab += '</fabricante>'

Return( cRetFab )


/*/{Protheus.doc} RetComissionada
Retorna a tag da comissão (deverá ser o próprio emitente)
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cCGC, character, CNPJ do emitente
@return character, tag Comissionada
/*/
Static Function RetComissionada( cCGC )
    Local cRetComiss := ''

    cRetComiss += '<comissionada>'
        cRetComiss += '<tpComissionada>005</tpComissionada>'
        cRetComiss += '<cComissionada>' + cCGC + '</cComissionada>'
    cRetComiss += '</comissionada>'

Return( cRetComiss )


/*/{Protheus.doc} RetTransp
Retorna a tag do Transporte
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cTpFrete, character, Frete CIF ou FOC
@return character, tag Transp
/*/
Static Function RetTransp( cTpFrete, cTpDoc, cCNH, cDescVeic, cTpTransp, cCGCTransp )
    Local cRetTransp := ''
    
    cRetTransp += '<transp>'
        
        cRetTransp += '<codEntrega>' + IIF( cTpFrete=='F', 'FOB', 'CIF') + '</codEntrega>'
        If !Empty( cTpDoc )
	        cRetTransp += '<motorista>'
	            cRetTransp += '<tpDocMotorista>' + cTpDoc + '</tpDocMotorista>'
	            cRetTransp += '<docMotorista>' + cCNH + '</docMotorista>'
	        cRetTransp += '</motorista>'
	    EndIf
	    
	    If !Empty( cDescVeic )
	        cRetTransp += '<tipMTransp>'
	            cRetTransp += '<tpTrans>31</tpTrans>'
	            cRetTransp += '<descTpTrans>' + cDescVeic + '</descTpTrans>'
	        cRetTransp += '</tipMTransp>'
	    EndIf
	    
        If !Empty( cTpTransp )
            cRetTransp += '<transportadora>'
                cRetTransp += '<tpTransportadora>' + cTpTransp + '</tpTransportadora>'
                cRetTransp += '<cTransportadora>' + cCGCTransp + '</cTransportadora>'
            cRetTransp += '</transportadora>'
        EndIf

    cRetTransp += '</transp>'

Return( cRetTransp )



/*/{Protheus.doc} RetTranspRedesp
Retorna a tag do Redespacho
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cTpTrpRedesp, character, Tipo da Transportadora
@param cCGCTrpRedesp, character, CNPJ da Transportadora'
@return character, tag transpRedesp
/*/
Static Function RetTranspRedesp( cTpTrpRedesp, cCGCTrpRedesp )
    Local cRetTrpRedesp := ''
    
    cRetTrpRedesp += '<redesp>'
        cRetTrpRedesp += '<transpRedesp>'
            cRetTrpRedesp += '<tpTranspRedesp>' + cTpTrpRedesp + '</tpTranspRedesp>'
            cRetTrpRedesp += '<cTranspRedesp>' + cCGCTrpRedesp + '</cTranspRedesp>'
        cRetTrpRedesp += '</transpRedesp>'
    cRetTrpRedesp += '</redesp>'

Return( cRetTrpRedesp )


/*/{Protheus.doc} RetInfEncDesc
Retona a tag das informações de Encargos e/ou Descontos
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@return character, tag infEncDesc
/*/
// Static Function RetInfEncDesc()
//     Local cRetInfED := ''
    
//     cRetInfED += '<infEncDesc>'
//         cRetInfED += '<cAbatEnc>N</cAbatEnc>'
//         cRetInfED += '<tpAbatEnc>TD</tpAbatEnc>'
//     cRetInfED += '</infEncDesc>'

// Return( cRetInfED )


/*/{Protheus.doc} RetProd
Retorna a tag dos Produtos
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cDoc, character, Número da NF
@param cSerie, character, Serie da NF
@param cCliente, character, Cliente da NF
@param cLoja, character, Loja da NF
@return character, tag Prod
/*/
Static Function RetProd( cDoc, cSerie, cCliente, cLoja )
    Local cRetProd := ''
    Local nItem    := 0
    Local aProd    := GetProd( cDoc, cSerie, cCliente, cLoja )
    
    For nItem := 1 To Len(aProd)
        cRetProd += '<prod>'
            cRetProd += '<nLin>' + cValTochar( nItem ) + '</nLin>'
            cRetProd += '<cProd>' + aProd[ nItem, 1 ] + '</cProd>'
            cRetProd += '<cAdicProdClie>' + aProd[ nItem, 2 ] + '</cAdicProdClie>'
            If !Empty( aProd[ nItem, 5 ] )
                cRetProd += '<npComp>' + aProd[ nItem, 5 ] + '</npComp>'
            EndIf
            cRetProd += '<unidMedProd>' + aProd[ nItem, 3 ] + '</unidMedProd>'
            cRetProd += '<automotivo>'
            cRetProd += '<tpFornec>' + aProd[ nItem, 6 ] + '</tpFornec>'
            cRetProd += '</automotivo>'
        cRetProd += '</prod>'
    Next
    
Return( cRetProd )


/*/{Protheus.doc} GetProd
Retorna um array com os Produtos
@type function
@author Jorge Alberto - Solutio
@since 11/03/2020
@param cDoc, character, Número da NF
@param cSerie, character, Serie da NF
@param cCliente, character, Cliente da NF
@param cLoja, character, Loja da NF
@return array, dados dos produtos
/*/
Static Function GetProd( cDoc, cSerie, cCliente, cLoja )

    Local cPrdCliente := ""
    local cPedCompra  := ""
    Local cTpFornec   := ""
    Local aProd       := {}

    DbSelectArea("SA7") // Produto X Cliente
    DbSetOrder(1) // A7_FILIAL + A7_CLIENTE + A7_LOJA + A7_PRODUTO

    DbSelectArea("SC5")
    DbSetOrder(1) // C5_FILIAL + C5_NUM

    DbSelectArea("SC6")
    DbSetOrder(2) // C6_FILIAL + C6_PRODUTO + C6_NUM

    DbSelectArea("SD2")
    DbSetOrder(3)
    If DbSeek( FWxFilial("SD2") + cDoc + cSerie + cCliente + cLoja )
        While SD2->( !EOF() .And. SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA == cDoc + cSerie + cCliente + cLoja )
            
            cPrdCliente := ""
            If SA7->( DbSeek( FWxFilial("SA7") + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD ) )
                cPrdCliente := AllTrim( SA7->A7_CODCLI )
            EndIf

            cPedCompra := ""
            If SC6->( DbSeek( FWxFilial("SC6") + SD2->D2_COD + SD2->D2_PEDIDO ) )
                cPedCompra := SC6->C6_PEDCLI
            EndIf

            cTpFornec := ""
            If SC5->( DbSeek( FWxFilial("SC5") + SD2->D2_PEDIDO ) )
                cTpFornec := SC5->C5_TPFORNE
            EndIf

            AADD( aProd, { AllTrim( SD2->D2_COD ), cPrdCliente, SD2->D2_UM, SD2->D2_PEDIDO, AllTrim( cPedCompra ), cTpFornec } )

            SD2->( DbSkip() )
        EndDo
    EndIf

Return( aProd )



/*/{Protheus.doc} MontaMsg
Monta o texto do e-mail com os arquivos XML.
@type function
@author Jorge Alberto - Solutio
@since 10/03/2020
@param aDadosMail, array, Caminho e nome do arquivo XML e possível erro
@param lManual, logico, Indica se esa sendo executado manualmente(via menu) ou via Schedule
@return Texto, corpo do e-mail
/*/
Static Function MontaMsg( lManual, aDadosMail )

	Local cMensagem := ""

	cMensagem += '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> '
    cMensagem += '<html> '
    cMensagem += '<head> '
    cMensagem += '  <meta content="text/html; charset=ISO-8859-1" http-equiv="content-type"> '
    cMensagem += '  <title>B2B</title> '
    cMensagem += '</head> '
    cMensagem += '<body> '
    cMensagem += '<br> '
    cMensagem += 'Email com a geração do arquivo XML da NF Eletrônica e do B2B unificado.'
    cMensagem += '<br> '
    cMensagem += 'Referente ao documento número / série <b>' + aDadosMail[ 1 ] + ' / ' + aDadosMail[ 2 ] + ' </b> 
    cMensagem += '<br> '
    cMensagem += '<br> '
    cMensagem += '<br> '
    
    If lManual
    	cMensagem += 'E-mail enviado automaticamente, favor não responder. <br> '
    EndIf
    
    cMensagem += '<br> '
    cMensagem += 'Processado em ' + DtoC( Date() ) + ' às ' + Time() + ' hr '
    cMensagem += '<br> '
    cMensagem += '</body> '
    cMensagem += '</html> '

Return(cMensagem)



/*/{Protheus.doc} EnvMail
Envio do e-mail sobre o B2B.
@type function
@author Jorge Alberto - Solutio
@since 10/03/2020
@param lManual, logical, Se a rotina está sendo executada de formal manual
@param cMsg, character, corpo do e-mail
@param aDadosMail, array, dados da NF, Série e diretório com nome dos arquivos
@return Logico, Enviou ou não o e-mail
/*/
Static Function EnvMail( lManual, cMsg, aDadosMail )

	Local oServer
	Local oMessage
    Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
    Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
    Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
    Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
    Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
    Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
    Local lSSL      := GETMV( "MV_RELTLS")  	// Usa SSL
    Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
    Local lAuth     := GETMV( "MV_RELAUTH")     // Usa Autenticação SMTP
    Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
    Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
	Local cAssunto	:= "B2B - KLL"
	Local cDestin	:= SUPERGETMV("ES_MAILB2B",,"")
	Local cCopia	:= ""
	Local cBcc		:= "alice.graciano@safholland.com.br;juliana.nobre@safholland.com.br"

    If Empty( cDestin )
        IIF( lManual, Alert( 'Parâmetro "ES_MAILB2B" deverá ser preenchido com o E-mail do Destinatário.' ), NIL )
	    Return( .F. )
	EndIf

	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )
    oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	If oServer:SetSMTPTimeout(nSMTPTime) != 0
        IIF( lManual, Alert( "Não foi possível setar o timeout" ), NIL )
	    Return( .F. )
	EndIf

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
        IIF( lManual, Alert( "Erro na conexão no servidor" ), NIL )
	    oServer:smtpDisconnect()
	    Return( .F. )
	EndIf

	// Realiza autenticacao no servidor
    If lAuth
        nErr := oServer:smtpAuth(cUser, cPass)
        If nErr <> 0
            IIF( lManual, Alert( "Erro na Autenticação SMTP no servidor" ), NIL )
            oServer:smtpDisconnect()
            Return( .F. )
	    EndIf
	EndIf

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsg
    
    If oMessage:AttachFile( aDadosMail[ 3 ] ) < 0
        IIF( lManual, Alert( "Não foi possível anexar o arquivo " + aDadosMail[ 3 ] ), NIL )
        //Return( .F. )
    EndIf

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	If nErr <> 0
	    IIF( lManual, Alert( "Não foi possível enviar o e-mail." ), NIL )
	    oServer:smtpDisconnect()
	    Return( .F. )
	EndIf

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return( .T. )

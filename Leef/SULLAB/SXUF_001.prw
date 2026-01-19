//{IX} ================================================================================
//{IX} 000092 = User Function SXUF_001()
//{IX} 000522 = Static Function SXSF_001()
//{IX} 000580 = User Function SXUF_002()
//{IX} 000587 = User Function SXUF_004()
//{IX} 000642 = User Function SXUF_006()
//{IX} 000797 = User Function SXUF_012()
//{IX} 000830 = Static Function SXSF_008()
//{IX} 000857 = Static Function SXSF_007( nNewOpt, nAtuOpt )
//{IX} 000864 = Static Function SXSF_009( cServerE, cServerS, cPortaE, cPortaS, cConta, cSenha, lAutCon, lSSLCon, lTLSCon, cProt, cFolder )
//{IX} 000942 = User Function SXUF_007()
//{IX} 001019 = Static Function SXSF_010( aSet )
//{IX} 001054 = User Function SXUF_008( nTip )
//{IX} 001082 = Static Function SXSF_011( cChaveNFe, cIdEnt, lBlind, lJob )
//{IX} 001131 = Static Function SXSF_012( lUsaColab )
//{IX} 001189 = Static function SXSF_017( lSincAll, lReSincr )
//{IX} 001202 = User Function SXUF_009( cDir, lRegua, lMens, lVldSef, cDirSouce )
//{IX} 001330 = Static Function SXSF_026( cTipo, cChvXml, lValSef )
//{IX} 001353 = Static Function SXSF_027( cCodRet, cChvNfe )
//{IX} 001944 = Static Function SXSF_030( cProdFor, cDescFor, lMenu, cTpNf )
//{IX} 002004 = Static Function SXSF_031( cCodPro, cProFor, cForn, cLoja, cTipNf )
//{IX} 002039 = Static Function SXSF_029( cCNPJ, cAlias, cTpNF )
//{IX} 002130 = Static Function SXSF_028( cCodRet )
//{IX} 002584 = Static Function SXSF_024()
//{IX} 002732 = Static Function SXSF_025( cXMLPath )
//{IX} 002757 = User Function SXUF_010( cAlias, nReg, nOpcx )
//{IX} 002780 = Static Function SXSF_032()
//{IX} 002806 = Static Function SXSF_033( oDlg, bOk, bCancel, nOpc )
//{IX} 002818 = User Function SXUF_005()
//{IX} 002842 = Static Function SXSF_044()
//{IX} 003267 = Static Function SXSF_035( cMarca )
//{IX} 003288 = Static Function SXSF_036()
//{IX} 003314 = User Function SXUF_013()
//{IX} 003475 = Static Function SXSF_040( nOp )
//{IX} 003647 = Static Function SXSF_043( aProdutos, aCabec )
//{IX} 003665 = Static Function SXSF_042()
//{IX} 003682 = Static Function SXSF_038( cTipEnt )
//{IX} 003873 = Static Function SXSF_041( nTipo )
//{IX} 003892 = User Function SXUF_014()
//{IX} 003971 = User Function SXUF_015()
//{IX} 003989 = User Function SXUF_011()
//{IX} 004009 = Static Function SXSF_046()
//{IX} 004125 = Static Function SXSF_045( aOptions )
//{IX} 004147 = User Function SXUF_016( cAlias, nReg, nOpcx )
//{IX} 004211 = User Function SXUF_017()
//{IX} 004242 = User Function SXUF_019( aParam )
//{IX} 004256 = Static Function SXSF_047()
//{IX} 004320 = Static Function SXSF_048( cBody, cEmailTo, cMailCC, cAssunto, cMailFrom )
//{IX} 004365 = User Function SXUF_020()
//{IX} 004390 = User function LFMNUXML
//{IX} 004397 = Static Function SXUF020A( cChavNFe, cChavCTe, lMens )
//{IX} 004420 = Static Function SXSF_049( cChave )
//{IX} 004446 = User Function SXUF_021()
//{IX} 004463 = Static Function SXSF_050( aNotRef, aItmRet, aDetPrd )
//{IX} 004524 = User Function SXUF_022( cTipo, CCliFor, cLoja )
//{IX} 004531 = Static Function SXSF_051( cFilePfx, cPass )
//{IX} 004547 = Static Function SXSF_052( cFilePfx, cPass )
//{IX} 004563 = Static function SXSF_053( cFilePfx, cPass )
//{IX} 004579 = User Function SXUF_023( cChavCTe )
//{IX} 004863 = User Function SXUF_024()
//{IX} 005081 = Static Function SXSF_055( cChave, lDownload )
//{IX} 005174 = Static Function SXSF_054( cChave, cEvento, cCnpj )
//{IX} 005249 = Static Function SXSF_056( cXML, cTag, cKey, cCert, cPassCert, cURI )
//{IX} 005320 = Static Function SXSF_058( cFile, lHSM )
//{IX} 005351 = Static Function SXSF_057( cUri, cDigest )
//{IX} 005366 = Static Function SXSF_059()
//{IX} 005389 = Static Function SXSF_060( nAcao, aItem )
//{IX} 005465 = User Function A103CND2()
//{IX} 005486 = Static Function FillCond( cCondic, lAtuBrw )
//{IX} 005513 = User Function AtuArrParc()
//{IX} 005523 = User Function DelArrParc()
//{IX} 005535 = User Function ValLinParc()
//{IX} 005557 = User Function ReplOper( cCampo )
//{IX} 005572 = Static Function AtuResNfe()
//{IX} 005593 = Static Function AvalPcIt( cChvNfDiv )
//{IX} 005640 = Static Function MailDiv( aDiverg, cMailDiv, lDivCom, lDivFor )
//{IX} ================================================================================
#INCLUDE "TOTVS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PARMTYPE.CH"
///*
//Gestor XML - SOLUTIO IT - 2018
//Para detalhes do programa ver descritivo técnico
//*/
User Function SXUF_001()
   Local _lRet := .T.
   Local cBanco := Alltrim( Upper( TCGetDb() ) )
   Private _cAlias1  := "ZX1"
   Private _cAlias2  := "ZX2"
   Private cLog      := ""
   Private cWorkDir  := ""
   Private lBxXmlAnt := .F.
   Private lORACLE   := "ORACLE" $ cBanco
   Private lMSSQL    := "MSSQL"  $ cBanco
   Private aTesIntOp := {}
   Private lTesIntOp := .F.
   Private cNomFile  := "" // Variável utilizada no download de arquivo único
   Private cPedComp  := "" // Valida pedidos (importação ou classificação)
   Private cValProd  := "" // Valida produtos (importação ou classificação)
   Private cPrdFrtV  := "" // Produto utilizado no frete sobre vendas/remessas
   Private cTesFrtV  := "" // Tes utilizado no frete sobre vendas/remessas
   Private cTesFrtC  := "" // Tes utilizado no frete sobre compras
   Private cPagFrtV  := "" // Condição utilizado no frete sobre vendas/remessas
   Private cPagFrtC  := "" // Condição utilizado no frete sobre compras
   Private lCadFImp  := .T.// Flag se cadastra fornecedor/cliente na importação
   Private nDiasJob  := 7  // Dias a considerar na validação das notas feita pelo job
   Private cMailJob  := "" // Conterá o(s) email(s) para onde será enviado o resultado do Job
   Private cCondPad  := "" // Condição de pagamento padrão para permitir a execução da rotina Execauto
   Private XMLCFCLI  := "" // CFOP que exige cadastro de cliente na entrada (tipo B)
   Private XMLCFRET  := "" // CFOPs de retorno (fornecedor, com nota referenciada)
   Private cPathPFX  := "" // Path do certificado pfx exportado
   Private cPassPFX  := "" // Senha do certificado em base64
   Private cCertPEM  := "" // Path do certificado em formato PEM
   Private cPKeyPEM  := "" // Path da chave privada em formato PEM
   Private cCaPEM    := "" // Path da autoridade certificadora em formato PEM
   Private cNsuCTe   := "" // NSU atual do CT-e
   Private cNsuNFe   := "" // NSU atual da NF-e
   Private cLoteEv   := "" // Lote atual do envio de eventos de manifestação
   Private cUsaLote  := "" // Usa lote nos documentos de entrada (lê a tag de lote e validade)
   Private cCodFMax  := "" // Maior código de fornecedor possível na inclusão automática
   Private cCodCMax  := "" // Maior código de cliente possível na inclusão automática
   Private cHorVer   := "" // Horario de verão
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" INICIO "+TIME())
   dbSelectArea( _cAlias2 )
   dbSelectArea( _cAlias1 )
   // Verificação do parâmetro do diretório de trabalho
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML003" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML003"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Diretorio de trabalho do Gestor Xml"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "\system\gestorxml\"+AllTrim(SM0->M0_CGC)+"\"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   // Diretorio de trabalho do programa
   cWorkDir := SuperGetMv("SOL_XML003",.F.,"\system\gestorxml\")
   // Se não existir, cria o diretório de trabalho e o de backup dos arquivos importados
   // Se não existir, cria o diretório de trabalho e o de backup dos arquivos importados por empresa cadastrada
   If !ExistDir( cWorkDir )
      MakeDir( cWorkDir )
      MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\" )
      MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\importados\" )
      MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\log\" )
      MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\problemas\" )
      MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\certs\" )
   Else
      If !ExistDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\" )
         MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\" )
         MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\importados\" )
         MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\log\" )
         MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\problemas\" )
         MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\certs\" )
      Else
         If !ExistDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\importados\" )
            MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\importados\" )
         EndIf
         If !ExistDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\log\" )
            MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\log\" )
         EndIf
         If !ExistDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\problemas\" )
            MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\problemas\" )
         EndIf
         If !ExistDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\certs\" )
            MakeDir( cWorkDir + AllTrim(SM0->M0_CGC) +"\certs\" )
         EndIf
      EndIf
   EndIf
   // Parâmetro que indica se deve baixar o XML dos registros da C00 já manifestados anteriormente
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML005" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML005"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Baixa XML de manifestos anteriores"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "N"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   lBxXmlAnt := SuperGetMv("SOL_XML005",.F.,"N") == "S"
   // Parâmetro que indica o momento que será feita a validação do pedido de compras (importação ou classificação)
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML006" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML006"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Momento de validação do PC"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "C"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //cPedComp := "C"
   //Else
   //cPedComp := AllTrim( SuperGetMv("SOL_XML006",.F.,"N") )
   //EndIf*/
   cPedComp := AllTrim( SuperGetMv("SOL_XML006",.F.,"N") )
   // Parâmetro que indica o momento que será feita a validação dos produtos (importação ou classificação)
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML007" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML007"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Momento de validação dos produtos"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "I"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //cValProd := "I"
   //Else
   //cValProd := AllTrim( SuperGetMv("SOL_XML007",.F.,"N") )
   //EndIf*/
   cValProd := AllTrim( SuperGetMv("SOL_XML007",.F.,"N") )
   // Parâmetro que indica se cadastra cliente / fornecedor na tela de importação
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML008" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML008"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Cadastra cliente/fornecedor na importação"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "S"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //lCadFImp := .T.
   //Else
   //lCadFImp := AllTrim( SuperGetMv("SOL_XML008",.F.,"N") ) == "S"
   //EndIf*/
   lCadFImp := AllTrim( SuperGetMv("SOL_XML008",.F.,"N") ) == "S"
   // Parâmetro que indica o produto do frete sobre venda/remessa
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML009" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML009"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Produto do frete sobre venda/remessa"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cPrdFrtV := AllTrim( SuperGetMv("SOL_XML009",.F.,"") )
   //EndIf*/
   cPrdFrtV := AllTrim( SuperGetMv("SOL_XML009",.F.,"") )
   // Parâmetro que indica a tes do frete sobre venda/remessa
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML010" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML010"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Tes do frete sobre venda/remessa"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cTesFrtV := AllTrim( SuperGetMv("SOL_XML010",.F.,"") )
   //EndIf*/
   cTesFrtV := AllTrim( SuperGetMv("SOL_XML010",.F.,"") )
   // Parâmetro que indica a condição de pagamento do frete sobre venda/remessa
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML011" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML011"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Cond.Pag. do frete sobre venda/remessa"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cPagFrtV := PadR( SuperGetMv("SOL_XML011",.F.,""), 3 )
   //EndIf*/
   cPagFrtV := PadR( SuperGetMv("SOL_XML011",.F.,""), 3 )
   // Parâmetro que indica a tes do frete sobre compra
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML012" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML012"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Tes do frete sobre compra"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cTesFrtC := AllTrim( SuperGetMv("SOL_XML012",.F.,"") )
   //EndIf*/
   cTesFrtC := AllTrim( SuperGetMv("SOL_XML012",.F.,"") )
   // Parâmetro que indica a condição de pagamento do frete sobre compra
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML013" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML013"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Cond.Pag. do frete sobre compra"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cPagFrtC := Padr( SuperGetMv("SOL_XML013",.F.,""), 3 )
   //EndIf*/
   cPagFrtC := Padr( SuperGetMv("SOL_XML013",.F.,""), 3 )
   // Dias a considerar na validação das notas feita pelo job
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML014" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML014"
   //SX6->X6_TIPO    := "N"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Dias a retroceder para validar no Job"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //nDiasJob := SuperGetMv("SOL_XML014",.F., 7 )
   //EndIf*/
   nDiasJob := SuperGetMv("SOL_XML014",.F., 7 )
   // E-mail para enviar o resultado do Job
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML015" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML015"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "E-mail para enviar o resultado do Job"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //Else
   //cMailJob := SuperGetMv("SOL_XML015",.F., "" )
   //EndIf*/
   cMailJob := SuperGetMv("SOL_XML015",.F., "" )
   // Parâmetro que indica a condição de pagamento padrão de documentos de entrada
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML016" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML016"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Condição pagamento padrao NFE"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "001"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cCondPad := AllTrim( SuperGetMv("SOL_XML016",.F.,"001") )
   // Parâmetro que contém as CFOPs para tipo B e cadastro de cliente
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML017" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML017"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "CFOPs para tipo B e cadastro de cliente"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "901/"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   XMLCFCLI := AllTrim( SuperGetMv("SOL_XML017",.F.,"901/") )
   // Parâmetro que contém as CFOPs de retorno (fornecedor, com nota referenciada)
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML018" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML018"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "CFOPs de retorno ,nota referenciada, fornecedor"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "902/903/921"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   XMLCFRET := AllTrim( SuperGetMv("SOL_XML018",.F.,"902/903/921/") )
   // Path do certificado pfx exportado
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML019" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML019"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado pfx exportado"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cPathPFX := AllTrim( SuperGetMv("SOL_XML019",.F.,"") )
   // Senha do certificado em base64
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML020" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML020"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Senha do certificado em base64"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cPassPFX := AllTrim( SuperGetMv("SOL_XML020",.F.,"") )
   // Path do certificado em formato PEM
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML021" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML021"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado em formato PEM"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cCertPEM := AllTrim( SuperGetMv("SOL_XML021",.F.,"") )
   // Path da chave privada em formato PEM
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML022" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML022"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da chave privada em formato PEM"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cPKeyPEM := AllTrim( SuperGetMv("SOL_XML022",.F.,"") )
   // Path da autoridade certificadora em formato PEM
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML023" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML023"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da autoridade certificadora em formato PEM"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := ""
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cCaPEM := AllTrim( SuperGetMv("SOL_XML023",.F.,"") )
   // NSU atual do CT-e
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML024" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML024"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "NSU atual do CT-e"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "000000000000000"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cNsuCTe := AllTrim( SuperGetMv("SOL_XML024",.F.,"000000000000000") )
   // Maior código de fornecedor possível na inclusão automática
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML025" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML025"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Maior código de fornecedor na inclusão automática"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := Replicate( "9", Len( SA2->A2_COD ) )
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cCodFMax := AllTrim( SuperGetMv("SOL_XML025",.F.,Replicate( "9", Len( SA2->A2_COD ) ) ) )
   // Maior código de cliente possível na inclusão automática
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML026" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML026"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Maior código de cliente na inclusão automática"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := Replicate( "9", Len( SA1->A1_COD ) )
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cCodCMax := AllTrim( SuperGetMv("SOL_XML026",.F.,Replicate( "9", Len( SA1->A1_COD ) ) ) )
   // Considera lote do XML
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML027" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML027"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Considera leitura de lote do XML"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "N"
   //SX6->X6_PROPRI  := "U"
   //SX6->( MsUnlock() )
   //EndIf*/
   cUsaLote := AllTrim( SuperGetMv("SOL_XML027",.F., "N" ) )
   // NSU atual da NF-e
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML028" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML028"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "NSU atual da NF-e"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "000000000000000"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cNsuNFe := AllTrim( GetMv("SOL_XML028",.F.,"000000000000000") )
   // Numeração dos lotes de envio de eventos (manifestação)
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML029" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML029"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Numeração dos lotes de envio de eventos"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "000000000000000"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cLoteEv := AllTrim( SuperGetMv("SOL_XML029",.F.,"000000000000000") )
   // Horário de verão (S/N)
   ///*dbSelectArea("SX6")
   //If !SX6->( DbSeek( xFilial("SD1") + "SOL_XML030" ) )
   //RecLock("SX6", .T.)
   //SX6->X6_VAR     := "SOL_XML030"
   //SX6->X6_TIPO    := "C"
   //SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Horario de verão ativo"
   //SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "S"
   //SX6->X6_PROPRI  := 'U'
   //SX6->( MsUnlock() )
   //EndIf*/
   cHorVer := AllTrim( SuperGetMv("SOL_XML030",.F.,"N") )
   // Função de browse
   If _lRet
      SXSF_001()
   Else
      MsgAlert("Não foi possível acessar, verifique com o administrador!")
   EndIf
Return
//--------------------------------------------------------------------------------------
// Função de browse dos XML's
//--------------------------------------------------------------------------------------
Static Function SXSF_001()
   Local aCores  := {}
   Local aCorAux := {}
   Local aRot1   := {}
   Local aRot2   := {}
   Local _nCor   := 0
   Private aLegenda  := {}
   Private cCadastro := "Gestor XML"
   Private cString   := _cAlias1
   Private cMark     := GetMark(,"ZX1","ZX1_OK")
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Funcao de browse dos XMLs")
   If Empty( cString )
      MsgAlert("Estrutura de dados não definida!")
      Return
   EndIf
   dbSelectArea(cString)
   dbSetOrder(1)
   aCorAux := {{ "ZX1_STATUS=='5'", "BR_BRANCO"  , "Resumo NF-e"        },;
   { "ZX1_STATUS=='0'", "BR_VERDE"   , "XML Importado"      },;
   { "ZX1_STATUS=='1'", "BR_AMARELO" , "Pré-Nota Gerada"    },;
   { "ZX1_STATUS=='2'", "BR_VERMELHO", "Doc. Classificado"  },;
   { "ZX1_STATUS=='3'", "BR_AZUL"    , "Falta Produto/TES " },;
   { "ZX1_STATUS=='8'", "BR_MARROM"  , "Doc. Recusado"      },;
   { "ZX1_STATUS=='9'", "BR_PRETO"   , "Cancelado no Sefaz" } }
   //{ "1=1", "BR_BRANCO"  , "Nome Legenda 6" },;
   For _nCor := 1 To Len( aCorAux )
      aAdd( aCores  , { aCorAux[ _nCor, 1 ], aCorAux[ _nCor, 2 ] } )
      aAdd( aLegenda, { aCorAux[ _nCor, 2 ], aCorAux[ _nCor, 3 ] } )
   Next ni
   aRot1  := { { "Classificar"      , "U_SXUF_005"   , 0, 4, 0, Nil },;
   { "Gera Pré-Nota"    , "U_SXUF_011"   , 0, 4, 0, Nil },;
   { "Consulta Doc."    , "U_SXUF_008(2)", 0, 4, 0, Nil },;
   { "Pedido de Compras", "U_SXUF_013"   , 0, 4, 0, Nil },;
   { "Produtos"         , "U_SXUF_014"   , 0, 4, 0, Nil },;
   { "Conferencia TES"  , "U_SXUF_016"   , 0, 4, 0, Nil },;
   { "Excluir XML"      , "U_SXUF_021"   , 0, 4, 0, Nil },;
   { "Recusar"          , "U_SXUF_015"   , 0, 4, 0, Nil } }
   aRot2  := { { "Download XML"  , "U_SXUF_020"   , 0, 3, 0, Nil },;
   { "Ler XML de Pasta", "U_LFMNUXML()", 0, 3, 0, Nil },;
   { "Consulta Chave", "U_SXUF_008(1)", 0, 3, 0, Nil },;
   { "Status Sefaz"  , "SpedNFeStatus", 0, 3, 0 ,NIL } }
   Private aRotina := {{ "Pesquisar"     , "AxPesqui"     , 0, 1, 0, Nil },;
   { "Exportar"      , "U_SXUF_004"   , 0, 4, 0, Nil },;
   { "Visualizar"    , "U_SXUF_010"   , 0, 2, 0, Nil },;
   { "Documento"     , aRot1          , 0, 3, 0, Nil },;
   { "Sefaz"         , aRot2          , 0, 3, 0 ,NIL },;
   { "Configurações" , "U_SXUF_006"   , 0, 3, 0, Nil },;
   { "Legenda"       , "U_SXUF_002"   , 0, 3, 0, Nil } }
  
   //{ "Importar XML"  , "U_SXUF_012"   , 0, 3, 0, Nil },;
  
  
   //{ "Incluir"   , "AxInclui"  , 0, 3, 0, Nil },;
   //{ "Alterar"   , "AxAltera"  , 0, 4, 0, Nil },;
   //{ "Excluir"   , "AxDeleta"  , 0, 5, 0, .F. },;
   //mBrowse( 6, 1, 22, 75, cString,,,,,, aCores )
   MarkBrow( cString,"ZX1_OK","!ZX1->ZX1_STATUS$'123895 '",,.F.,cMark,,,,,,,,,aCores )
Return
//--------------------------------------------------------------------------------------
// Função de exibição da legenda
//--------------------------------------------------------------------------------------
User Function SXUF_002()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Funcao de exibicao da legenda")
   BrwLegenda( cCadastro, "Legenda", aLegenda )
Return(.T.)
//-------------------------------------------------------------------
// Exportação de XML
//-------------------------------------------------------------------
User Function SXUF_004()
   Local _cXML  := ""
   Local _cSave := ""
   Local cQuery := ""
   Local cAlias := ""
   //Local _cDir  := cGetFile( 'Pastas|*.*' , 'Salvar Arquivo', 1, "", .T., GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY )
   Local _cDir  := cGetFile( 'Pastas|*.*' , 'Salvar Arquivo', 1)
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Exportacao de XML")
   If !Empty( _cDir )
      If MsgYesNo("Exportar apenas o documento selecionado?")
         _cXML := ZX1->ZX1_XML
         _cSave := _cDir + ZX1->ZX1_CHVNFE +"-"+ ZX1->ZX1_TPDOC +".xml"
         If !File( _cSave )
            MemoWrite( _cSave, _cXML )
         EndIf
      Else
         If Pergunte("XMLEXP    ")
            cQuery := "SELECT "
            If lORACLE
               cQuery += "SUBSTR(REPLACE(REPLACE(UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(ZX1_XML,1000,1)),CHR(13),''),CHR(10),''),268,8) ZX1_XML,"
            ElseIf lMSSQL
               cQuery += "ISNULL(CONVERT(VARCHAR(2047),CONVERT(VARBINARY(2047),ZX1_XML)),'') ZX1_XML,"
            EndIf
            cQuery += " ZX1_CHVNFE, ZX1_TPDOC FROM " + RetSqlName("ZX1")
            cQuery += " WHERE ZX1_FILIAL  = '"+ xFilial("ZX1") +"'"
            cQuery += "   AND ZX1_EMISSA BETWEEN '"+ DtoS( mv_par01 ) +"' AND '"+ DtoS( mv_par02 ) +"'"
            cQuery += "   AND ZX1_DOC    BETWEEN '"+ mv_par04 +"' AND '"+ mv_par05 +"'"
            cQuery += "   AND ZX1_SERIE  BETWEEN '"+ mv_par06 +"' AND '"+ mv_par07 +"'"
            cQuery += "   AND ZX1_CLIFOR BETWEEN '"+ mv_par08 +"' AND '"+ mv_par09 +"'"
            cQuery += "   AND ZX1_LOJA   BETWEEN '"+ mv_par10 +"' AND '"+ mv_par11 +"'"
            cQuery += "   AND ZX1_CHVNFE BETWEEN '"+ mv_par12 +"' AND '"+ mv_par13 +"'"
            cQuery += "   AND ZX1_DTIMP  BETWEEN '"+ DtoS( mv_par14 ) +"' AND '"+ DtoS( mv_par15 ) +"'"
            If mv_par03 < 3
               cQuery += " AND ZX1_TPDOC = '"+ Iif( mv_par03 == 1, "CTE", "NFE" ) +"'"
            Endif
            cQuery += " AND D_E_L_E_T_ = ' ' "
            TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
            While !(cAlias)->( Eof() )
               _cXML := (cAlias)->ZX1_XML
               _cSave := _cDir + (cAlias)->ZX1_CHVNFE +"-"+ (cAlias)->ZX1_TPDOC +".xml"
               If !File( _cSave )
                  MemoWrite( _cSave, _cXML )
               EndIf
               (cAlias)->( dbSkip() )
            End
            (cAlias)->( DbCloseArea() )
         EndIf
      EndIf
   Else
      MsgAlert("É necessário escolher um diretório para salvar os arquivos exportados!")
   EndIf
Return
//-------------------------------------------------------------------
// Configurações da rotina
//-------------------------------------------------------------------
User Function SXUF_006()
   Local oSBtn1, oSBtn2, oBtn1, oSay1
   Local oSayE1, oSayE2, oSayE3, oSayE4, oSayE5, oSayE6, oSayE8, oSayE9
   Local _cPathXML := cWorkDir
   Local aSettings := U_SXUF_007()
   Local lChkPath  := .F.
   Local lImpSef   := aSettings[13]=="S"
   Local lSincAll  := aSettings[14]=="S"
   Local lReSincr  := aSettings[15]=="S"
   Local lSSLCon   := aSettings[11]=="S"
   Local lTLSCon   := aSettings[12]=="S"
   Local lAutCon   := aSettings[10]=="S"
   Local lImpMail  := aSettings[01]=="S"
   Local lTesInt   := aSettings[16]=="S"
   Local lDivFor   := aSettings[18]=="S"
   Local lDivCom   := aSettings[19]=="S"
   Local _cMailDiv := PadR( aSettings[20], 150 )
   Local _nOptImp  := 0
   Local _cTmpPath := ""
   Local _cValPCo  := cPedComp
   Local _cValPro  := cValProd
   Local lIncEnt   := lCadFImp
   Local _cProto   := PadR( aSettings[02], 04 )
   Local _cConta   := PadR( aSettings[03], 60 )
   Local _cSenha   := PadR( aSettings[04], 25 )
   Local _cServerE := PadR( aSettings[06], 60 )
   Local _cServerS := PadR( aSettings[08], 60 )
   Local _cPortaE  := PadR( aSettings[07], 05 )
   Local _cPortaS  := PadR( aSettings[09], 05 )
   Local _cRemFol  := PadR( aSettings[05], 20 )
   Local bSavConf  := {|| SXSF_010( { Iif(lImpMail,"S","N"),_cProto,_cConta,_cSenha,_cRemFol,_cServerE,_cPortaE,_cServerS,_cPortaS,Iif(lAutCon,"S","N"),Iif(lSSLCon,"S","N"),Iif(lTLSCon,"S","N"), Iif(lImpSef,"S","N"),Iif(lSincAll,"S","N"),Iif(lReSincr,"S","N"), Iif(lTesInt,"S","N"), cLinConf, Iif(lDivFor,"S","N"), Iif(lDivCom,"S","N"), _cMailDiv } ) }
   Private oDlgImp, oFolder1, oGetPath, oCBoxDef, oSayE7
   Private aFolder1 := {"&Diretório","&E-mail","&Sefaz","&Geral","&Tes Inteligente","Di&vergencias"}
   Private _nDefOpt := 1
   Private _cPrdFrV := Iif( Empty( cPrdFrtV ), Space( Len( SB1->B1_COD ) ), cPrdFrtV )
   Private _cTesFrV := Iif( Empty( cTesFrtV ), Space( Len( SD1->D1_TES ) ), cTesFrtV )
   Private _cPagFrV := Iif( Empty( cPagFrtV ), Space( Len( SF1->F1_COND ) ), cPagFrtV )
   Private _cTesFrC := Iif( Empty( cTesFrtC ), Space( Len( SD1->D1_TES ) ), cTesFrtC )
   Private _cPagFrC := Iif( Empty( cPagFrtC ), Space( Len( SF1->F1_COND ) ), cPagFrtC )
   Private _nDiaJob := Iif( nDiasJob == 0, 1, nDiasJob )
   Private _cMailJb := Iif( Empty( cMailJob ), Space( 150 ), cMailJob )
   Private cLinConf := aSettings[17]
   Private aBrwTesI := {}
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Configuracoes da rotina")
   oDlgImp  := MSDialog():New( 137,360,443,1025,"Configurações de Importação",,,.F.,,,,,,.T.,,,.T. )
   oFolder1 := TFolder():New( 001,002,aFolder1,{},oDlgImp,,,,.T.,.F.,330,122)
   oSBtn1   := SButton():New( 130,296,1,{|| _nOptImp := 1, oDlgImp:End() },oDlgImp,,"", )
   oSBtn2   := SButton():New( 130,267,2,{|| _nOptImp := 0, oDlgImp:End() },oDlgImp,,"", )
   oFolder1:bSetOption := ( { |nNewOption| SXSF_007( nNewOption, oFolder1:nOption ) } )
   oGetPath := TGet():New( 024,020,{|u| Iif( PCount() > 0, _cPathXML := u, _cPathXML ) },oFolder1:aDialogs[1],248,008,'@!',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_cPathXML")
   oSay1    := TSay():New( 009,020,{|| "Selecione o diretório de origem dos arquivos XML para importação"},oFolder1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,240,008)
   oCBoxDef := TCheckBox():New( 048,020,"Definir como padrão",{|o| Iif( PCount() > 0, lChkPath := o, lChkPath ) },oFolder1:aDialogs[1],104,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   //oBtn1    := TButton():New( 024,272," ... ",oFolder1:aDialogs[1],{|| _cTmpPath := "", _cTmpPath := cGetFile( 'Pastas|*.*' , 'Diretório XML', 1, _cPathXML, .T., GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY ), _cPathXML := AllTrim( Iif( Empty( _cTmpPath ), _cPathXML, _cTmpPath ) ), oGetPath:Refresh() },020,010,,,,.T.,,"",,,,.F. )
   oBtn1    := TButton():New( 024,272," ... ",oFolder1:aDialogs[1],{|| _cTmpPath := "", _cTmpPath := cGetFile( 'Pastas|*.*' , 'Diretório XML', 1, _cPathXML, .T.,  ), _cPathXML := AllTrim( Iif( Empty( _cTmpPath ), _cPathXML, _cTmpPath ) ), oGetPath:Refresh() },020,010,,,,.T.,,"",,,,.F. )
   oGetPath:lReadOnly := .T. // Não permite digitação no campo, apenas seleção do diretório pelo botão
   oCBoxE1 := TCheckBox():New( 007,012,"Importar de e-mail",{|o| Iif( PCount() > 0, lImpMail := o, lImpMail ) },oFolder1:aDialogs[2],056,008,,{|| oSBtn1:SetFocus(), oCBoxE1:SetFocus() },,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oBtnE2  := TButton():New( 007,300,"Salvar",oFolder1:aDialogs[2],{|| MsgRun('Salvando', 'Aguarde... ', bSavConf )},025,008,,,,.T.,,"",,,,.F. )
   oSayE1  := TSay():New( 023,012,{||"Protocolo"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oCBoxE2 := TComboBox():New( 032,012,{|o| Iif( PCount() > 0, _cProto := o, _cProto )},{"POP","IMAP","MAPI","SMTP"},042,010,oFolder1:aDialogs[2],,,,CLR_BLACK,CLR_WHITE,.T.,,,,{||lImpMail},,,,,"_cProto" )
   oSayE2  := TSay():New( 023,066,{||"Conta de e-mail"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oGetE1  := TGet():New( 032,066,{|u| Iif( PCount() > 0, _cConta  := u, _cConta  ) },oFolder1:aDialogs[2],100,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cConta")
   oSayE3  := TSay():New( 023,180,{||"Senha"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetE2  := TGet():New( 032,180,{|u| Iif( PCount() > 0, _cSenha  := u, _cSenha  ) },oFolder1:aDialogs[2],050,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cSenha")
   oGetE2:lPassword := .T.
   oSayE6  := TSay():New( 023,240,{||"Pasta remota"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetE5  := TGet():New( 032,240,{|u| Iif( PCount() > 0, _cRemFol := u, _cRemFol ) },oFolder1:aDialogs[2],060,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cRemFol")
   oSayE4  := TSay():New( 048,012,{||"Servidor Entrada"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oGetE3  := TGet():New( 057,012,{|u| Iif( PCount() > 0, _cServerE := u, _cServerE ) },oFolder1:aDialogs[2],105,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cServerE")
   oSayE5  := TSay():New( 048,130,{||"Porta"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetE4  := TGet():New( 057,130,{|u| Iif( PCount() > 0, _cPortaE  := u, _cPortaE  ) },oFolder1:aDialogs[2],030,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cPortaE")
   oSayE8  := TSay():New( 048,170,{||"Servidor Saída"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oGetE6  := TGet():New( 057,170,{|u| Iif( PCount() > 0, _cServerS := u, _cServerS ) },oFolder1:aDialogs[2],105,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cServerS")
   oSayE9  := TSay():New( 048,288,{||"Porta"},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetE7  := TGet():New( 057,288,{|u| Iif( PCount() > 0, _cPortaS  := u, _cPortaS  ) },oFolder1:aDialogs[2],030,008,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||lImpMail},.F.,.F.,,.F.,.F.,"","_cPortaS")
   oCBoxE5 := TCheckBox():New( 085,012,"Autenticação",{|o| Iif( PCount() > 0, lAutCon := o, lAutCon ) },oFolder1:aDialogs[2],050,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, {||lImpMail} )
   oCBoxE3 := TCheckBox():New( 085,080,"SSL",{|o| Iif( PCount() > 0, lSSLCon := o, lSSLCon ) },oFolder1:aDialogs[2],032,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, {||lImpMail} )
   oCBoxE4 := TCheckBox():New( 085,115,"TLS",{|o| Iif( PCount() > 0, lTLSCon := o, lTLSCon ) },oFolder1:aDialogs[2],036,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, {||lImpMail} )
   oBtnE1  := TButton():New( 083,160,"Testar Conexão",oFolder1:aDialogs[2],{|| MsgRun('Teste conexão e-mail', 'Aguarde... ',{|| SXSF_009(_cServerE,_cServerS,_cPortaE,_cPortaS,_cConta,_cSenha,lAutCon,lSSLCon,lTLSCon,_cProto,_cRemFol) })},051,012,,,,.T.,,"",,{||lImpMail},,.F. )
   oSayE7  := TSay():New( 85,215,{||""},oFolder1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
   oCBoxS1 := TCheckBox():New( 007,012,"Importar da Sefaz                             ",{|o| Iif( PCount() > 0, lImpSef  := o, lImpSef  ) },oFolder1:aDialogs[3],200,008,,{|| oCBoxS2:SetFocus(), oCBoxS1:SetFocus()},,,,,,.T.,"Marque esta caixa para importar o xml diretamente da Sefaz (últimos 3 meses)",, )
   oCBoxS2 := TCheckBox():New( 027,012,"Sincronizar resumos de notas                  ",{|o| Iif( PCount() > 0, lSincAll := o, lSincAll ) },oFolder1:aDialogs[3],200,008,,,,,,,,.T.,"Esta opção atualiza os resumos de nota para notas completas.",,{||.T.})
   //oCBoxS3 := TCheckBox():New( 047,012,"Refaz a sincronização dos documentos.         ",{|o| Iif( PCount() > 0, lReSincr := o, lReSincr ) },oFolder1:aDialogs[3],200,008,,,,,,,,.T.,"Esta opção irá refazer a sincronização de todos os documentos disponíveis na Sefaz.",,{||lImpSef})
   //oBtnS1  := TButton():New( 007,300,"Testar",oFolder1:aDialogs[3],{|| MsgAlert( IIF( CTIsReady(), "Ambiente configurado e OK", "Executar a configuração do ambiente" ) ) },025,008,,,,.T.,,"",,,,.F. )
   oGrpG   := TGroup():New( 007,004,090,130,"|   Validações   |",oFolder1:aDialogs[4],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrpG1  := TGroup():New( 007,140,090,230,"| Frete Venda/Remessa |",oFolder1:aDialogs[4],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrpG2  := TGroup():New( 007,240,065,300,"| Frete Compras |",oFolder1:aDialogs[4],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrpG3  := TGroup():New( 070,240,098,320,"| Dias/Mail para o Job |",oFolder1:aDialogs[4],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay2G  := TSay():New( 027,008,{||"Pedido de Compras"},oGrpG,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay1G  := TSay():New( 045,008,{||"Produtos         "},oGrpG,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oCBoxG1 := TCheckBox():New( 063,008,"Cadastra cliente/fornecedor na importação",{|o| Iif( PCount() > 0, lIncEnt := o, lIncEnt  ) },oGrpG,120,008,,,,,,,,.T.,"Marque esta caixa para cadastrar automaticamente cliente ou fornecedor na importação",, )
   oCBox1G := TComboBox():New( 024,060,{|o| Iif( PCount() > 0, _cValPCo := o, _cValPCo )},{"I=Importação","C=Classificação"},060,010,oGrpG,,,,CLR_BLACK,CLR_WHITE,.T.,,,,{||.T.},,,,,"_cValPCo" )
   oCBox2G := TComboBox():New( 042,060,{|o| Iif( PCount() > 0, _cValPro := o, _cValPro )},{"I=Importação","C=Classificação"},060,010,oGrpG,,,,CLR_BLACK,CLR_WHITE,.T.,,,,{||.T.},,,,,"_cValPro" )
   oGetG1 := TGet():New( 021,150,{|u| If(Pcount()>0,_cPrdFrV:=u,_cPrdFrV)},oGrpG1,060,008,'@!',{|| Vazio().Or.ExistCpo("SB1",_cPrdFrV) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","_cPrdFrV" ,,,,.F.,.F.,,"Produto",1)
   oGetG2 := TGet():New( 042,150,{|u| If(Pcount()>0,_cTesFrV:=u,_cTesFrV)},oGrpG1,015,008,'@!',{|| Vazio().Or.ExistCpo("SF4",_cTesFrV) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SF4","_cTesFrV" ,,,,.F.,.F.,,"Tes",1)
   oGetG3 := TGet():New( 063,150,{|u| If(Pcount()>0,_cPagFrV:=u,_cPagFrV)},oGrpG1,015,008,'@!',{|| Vazio().Or.ExistCpo("SE4",_cPagFrV) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","_cPagFrV" ,,,,.F.,.F.,,"Cond.Pagamento",1)
   oGetG4 := TGet():New( 021,250,{|u| If(Pcount()>0,_cTesFrC:=u,_cTesFrC)},oGrpG2,015,008,'@!',{|| Vazio().Or.ExistCpo("SF4",_cTesFrC) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SF4","_cTesFrC" ,,,,.F.,.F.,,"Tes",1)
   oGetG5 := TGet():New( 042,250,{|u| If(Pcount()>0,_cPagFrC:=u,_cPagFrC)},oGrpG2,015,008,'@!',{|| Vazio().Or.ExistCpo("SE4",_cPagFrC) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","_cPagFrC" ,,,,.F.,.F.,,"Cond.Pagamento",1)
   oGetG6 := TGet():New( 082,250,{|u| If(Pcount()>0,_nDiaJob:=u,_nDiaJob)},oGrpG3,015,008,'99',{|| NaoVazio()                          },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""   ,"_nDiaJob" ,,,,.F.,.F.,,"",1)
   oGetG7 := TGet():New( 082,265,{|u| If(Pcount()>0,_cMailJb:=u,_cMailJb)},oGrpG3,050,008,''  ,{|| .T.                                 },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""   ,"_cMailJb" ,,,,.F.,.F.,,"",1)
   oCBoxTI1 := TCheckBox():New( 007,012,"Utiliza Tes Inteligente",{|o| Iif( PCount() > 0, lTesInt := o, lTesInt ) },oFolder1:aDialogs[5],060,008,,{|| oSBtn1:SetFocus(), oCBoxTI1:SetFocus(), oBrwTesI:lActive := lTesInt },,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oBtnTI1  := TButton():New( 007,220,"Incluir",oFolder1:aDialogs[5],{|| SXSF_060(1), oBrwTesI:DrawSelect() },025,010,,,,.T.,,"",,{||lTesInt},,.F. )
   oBtnTI2  := TButton():New( 007,260,"Excluir",oFolder1:aDialogs[5],{|| SXSF_060(2, aBrwTesI[ oBrwTesI:nAt ]), oBrwTesI:DrawSelect() },025,010,,,,.T.,,"",,{||lTesInt},,.F. )
   oBtnTI3  := TButton():New( 007,300,"Salvar ",oFolder1:aDialogs[5],{|| MsgRun('Salvando', 'Aguarde... ', bSavConf )},025,010,,,,.T.,,"",,,,.F. )
   oBrwTesI := TWBrowse():New( 20, 04, 330, 080,,{' Operação',' CFOPs a considerar'},{20,80},oFolder1:aDialogs[5],,,,,{||},,,,,,,.F.,,.T.,,.F.)
   aBrwTesI := SXSF_059()
   oBrwTesI:SetArray( aBrwTesI )
   oBrwTesI:bLine := {|| { aBrwTesI[ oBrwTesI:nAt, 01 ], aBrwTesI[ oBrwTesI:nAt, 02 ] } }
   oBrwTesI:bLDblClick := {|| SXSF_060(3, aBrwTesI[ oBrwTesI:nAt ] ), oBrwTesI:DrawSelect()  }
   oBrwTesI:lHScroll := .F.
   oBrwTesI:lActive := lTesInt
   oCBoxDIV1 := TCheckBox():New( 007,012,"Avisa fornecedor por e-mail",{|o| Iif( PCount() > 0, lDivFor := o, lDivFor ) },oFolder1:aDialogs[6],120,010,,{|| oSBtn1:SetFocus(), oCBoxDIV1:SetFocus() },,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oCBoxDIV2 := TCheckBox():New( 022,012,"Avisar comprador por e-mail",{|o| Iif( PCount() > 0, lDivCom := o, lDivCom ) },oFolder1:aDialogs[6],120,010,,{|| oSBtn1:SetFocus(), oCBoxDIV2:SetFocus() },,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oSayDIV   := TSay():New( 037,012,{||"Enviar cópia para:"},oFolder1:aDialogs[6],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,080,010)
   oGetDIV   := TGet():New( 050,012,{|u| Iif( PCount() > 0, _cMailDiv  := u, _cMailDiv  ) },oFolder1:aDialogs[6],250,012,'',{||.T.},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_cMailDiv")
   oDlgImp:Activate(,,,.T.,{|| SXSF_008() } )
   If _nOptImp == 1
      If _cPathXML != cWorkDir
         cWorkDir := _cPathXML
         If lChkPath
            PutMv( "SOL_XML003", cWorkDir )
         EndIf
      EndIf
      // Salva todas as informações no arquivo de configuração
      Eval( bSavConf )
      aTesIntOp := SXSF_059() // Atualizo o array global da aplicação com estas informaçoes
      lTesIntOp := lTesInt  // Atualizo o flag de uso da TES inteligente para integração
      If _cValPCo == "I" .And. _cValPro == "C"
         MsgAlert("Não é possível selecionar os pedidos antes de configurar os produtos, portanto também será configurado para validar na classificação do documento!")
         _cValPCo := "C"
      EndIf
      PutMv( "SOL_XML006", _cValPCo )
      PutMv( "SOL_XML007", _cValPro )
      PutMv( "SOL_XML008", Iif( lIncEnt, "S", "N" ) )
      PutMv( "SOL_XML009", _cPrdFrV )
      PutMv( "SOL_XML010", _cTesFrV )
      PutMv( "SOL_XML011", _cPagFrV )
      PutMv( "SOL_XML012", _cTesFrC )
      PutMv( "SOL_XML013", _cPagFrC )
      PutMv( "SOL_XML014", _nDiaJob )
      PutMv( "SOL_XML015", _cMailJb )
      // Atualiza as variáveis privadas principais
      cValProd := _cValPro
      cPedComp := _cValPCo
      lCadFImp := lIncEnt
      cPrdFrtV := _cPrdFrV
      cTesFrtV := _cTesFrV
      cPagFrtV := _cPagFrV
      cTesFrtC := _cTesFrC
      nDiasJob := _nDiaJob
      cMailJob := _cMailJb
   EndIf
Return
//----------------------------------------------------------------------------
// Inicia o processo de importação, verificando sefaz, e-mail e diretório
//----------------------------------------------------------------------------
User Function SXUF_012()
   Local aSettings := U_SXUF_007()
   Local lImpSef   := aSettings[13]=="S"
   Local lSincAll  := aSettings[14]=="S"
   Local lReSincr  := aSettings[15]=="S"
   Local lImpMail  := aSettings[01]=="S"
   Private oProcReg
   Private cLinConf := aSettings[17]
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Inicia o processo de importacao, verificando sefaz, e-mail e diretorio")
   aTesIntOp := SXSF_059() // Carrega as informações de Tes Inteligente ( CFOP x Operação )
   // A primeira ação deve ser atualizar as notas resumidas que estão cadastradas
   If lSincAll
      oProcReg := MsNewProcess():New( {|| AtuResNfe() },"Atualizando Notas Resumidas","Importando arquivos completos",.F. )
      oProcReg:Activate()
   EndIf
   // Importar do e-mail e salvar no diretório
   If lImpMail
      oProcReg := MsNewProcess():New( {|| SXSF_024() },"Importação de E-mail","Importando arquivos XML de e-mail",.F. )
      oProcReg:Activate()
   EndIf
   // Importar da Sefaz e salvar no diretório
   If lImpSef
      oProcReg := MsNewProcess():New( {|| SXSF_017(lSincAll,lReSincr) },"Importação da Sefaz","Importando arquivos XML da Sefaz",.F. )
      oProcReg:Activate()
   EndIf
   // Importar do diretório, tratar o arquivo e salvar o XML
   oProcReg := MsNewProcess():New( {|| U_SXUF_009( cWorkDir + AllTrim(SM0->M0_CGC) + "\",,,,,oProcReg ) },"Importação do XML","Importando arquivos XML do diretório",.F. )
   oProcReg:Activate()
   MBrChgLoop(.F.) // Evita que o comando de inclusão do mbrowse se repita automaticamente
Return()

User Function  SXUF012S(aParam)

RpcSetEnv(aParam[1],aParam[2])

   U_SXUF_024()
   AtuResNfe()

RpcClearEnv()


Return
//-----------------------------------------------------------------------
// Validação da tela de configurações ao clicar em OK
//-----------------------------------------------------------------------
Static Function SXSF_008()
   Local _lRet := .T.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Validacao da tela de configuracoes ao clicar em OK")
   If _nDefOpt == Nil .Or. ValType( _nDefOpt ) != "N" .Or. _nDefOpt <= 0 .Or. _nDefOpt > 6
      _lRet := .F.
   Else
      Do Case
         Case _nDefOpt == 1
            If !ExistDir( cWorkDir )
               MsgAlert("Diretório informado não é válido!")
               _lRet := .F.
            EndIf
         Case _nDefOpt == 2
         Case _nDefOpt == 3
         Case _nDefOpt == 4
         Case _nDefOpt == 5
         Case _nDefOpt == 6
            OtherWise
            _lRet := .F.
      EndCase
   EndIf
Return( _lRet )
//-------------------------------------------------------------------
// Validação do folder da tela de importação de xml para a base
// nNewOpt = Aba que foi clicada
// nAtuOpt = Aba que está atualmente selecionada
//-------------------------------------------------------------------
Static Function SXSF_007( nNewOpt, nAtuOpt )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Validacao do folder da tela de importacao de xml para a base")
   _nDefOpt := nNewOpt
Return( .T. )
//----------------------------------------------------------------------------
// Efetua teste de conexão de conta de e-mail configurada para download de xml
//----------------------------------------------------------------------------
Static Function SXSF_009( cServerE, cServerS, cPortaE, cPortaS, cConta, cSenha, lAutCon, lSSLCon, lTLSCon, cProt, cFolder )
   Local oMail  := TMailManager():New()
   Local nDelay := 0
   Local nConn  := 0
   Local nStat  := 0
   Local cRet   := ""
   Local lFld   := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" teste de conexao de conta de e-mail configurada para download de xml")
   cProt  := AllTrim( cProt )
   oSayE7:SetText(" ")
   oSayE7:Refresh()
   // Segurança SSl e TLS
   If lSSLCon .And. lTLSCon
      oMail:SetUseSSL( lSSLCon )
      oMail:SetUseTLS( lTLSCon )
   EndIf
   // Inicialização do objeto
   nStat := oMail:Init( AllTrim( cServerE ), AllTrim( cServerS ), AllTrim( cConta ), AllTrim( cSenha ), Val( cPortaE ), Val( cPortaS ) )
   If nStat > 0
      cRet := 'Problema na inicialização'
   EndIf
   If Empty( cRet )
      // TimeOut
      If cProt == 'SMTP'
         nDelay := oMail:GetSMTPTimeOut()
         nDelay := Iif( nDelay != 0, nDelay, 60 )
         oMail:SetSMTPTimeout( nDelay )
      Else
         nDelay := oMail:GetPOPTimeOut()
         nDelay := Iif( nDelay != 0, nDelay, 60 )
         oMail:SetPOPTimeout( nDelay )
      EndIf
      // Conectar ao e-mail
      If cProt == 'POP'
         nConn := oMail:POPConnect()
      ElseIf cProt == 'MAPI' .Or. cProt == 'IMAP'
         nConn := oMail:IMAPConnect()
      ElseIf cProt == 'SMTP'
         nConn := oMail:SmtpConnect()
      EndIf
      If nConn == 0
         // Autenticação
         If lAutCon .And. cProt == 'SMTP'
            nStat := oMail:SMTPAuth( AllTrim( cConta ), AllTrim( cSenha ) )
            If nStat > 0
               cRet := 'Problema na autenticação'
            EndIf
         EndIf
         // Localização de pasta remota
         If cProt == 'IMAP' .And. Empty( cRet ) .And. nStat == 0 .And. !Empty( cFolder )
            lFld := oMail:ChangeFolder( AllTrim( cFolder ) )
            If !lFld
               cRet := 'Erro pasta remota'
            EndIf
         EndIf
         // Desconexão do e-mail
         If cProt == 'IMAP'
            oMail:IMAPDisconnect()
         ElseIf cProt == 'POP '
            oMail:POPDisconnect()
         ElseIf cProt == 'MAPI'
            oMail:SMTPDisconnect()
         ElseIf cProt == 'SMTP'
            oMail:SMTPDisconnect()
         EndIf
         If Empty( cRet )
            cRet := 'Conectado com Sucesso'
         EndIf
      Else
         cRet := 'Houve um problema: '+ Alltrim( oMail:GetErrorString( nConn ) )
      EndIf
   EndIf
   oSayE7:SetText( cRet )
   oSayE7:Refresh()
Return()
//----------------------------------------------------------------------------
// Retorna os valores contidos no arquivo de configuração de e-mail e Sefaz
//----------------------------------------------------------------------------
User Function SXUF_007()
   Local aRetConf := {}
   Local aConfigs := {}
   Local nPos     := 0
   Local cLinha   := ""
   Local cArqTxt  := cEmpAnt + cFilAnt +"_xmlconfigmail.icx"
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Retorna os valores contidos no arquivo de configuracao de e-mail e Sefaz")
   // Valida se o arquivo selecionado existe
   If !File( cArqTxt )
      SXSF_010( {"N","IMAP","","","Caixa de Entrada","","143","","25","N","N","N","N","N","N","S","","N","N",""} ) // Cria o arquivo de configuração com os valores default
   EndIf
   // Abre o arquivo
   nHandle := Ft_Fuse( cArqTxt )
   // Valida erro de abertura do arquivo
   If nHandle == -1
      MsgAlert("Ocorreu um erro na abertura do arquivo de configuração, valores padrão selecionados.", "Atencao!")
      aRetConf := {"N","IMAP","","","Caixa de Entrada","","143","","25","N","N","N","N","N","N","S","","N","N",""}
      Return( aRetConf )
   EndIf
   // Posiciono no início da primeira linha do arquivo
   Ft_FGoTop()
   // Percorre todas linhas do arquivo
   Do While !Ft_FEof()
      // Lê a linha
      cLinha := Ft_FReadLn()
      // Armazena as informações no array
      aTmp := StrTokArr2( AllTrim( cLinha ), "=", .T. )
      aAdd( aConfigs, aTmp )
      // Passa para a próxima linha
      FT_FSkip()
   EndDo
   // Libera o arquivo lido
   FT_FUse()
   nPos := aScan( aConfigs, {|o| o[1] == "HABILITA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "PROTOCOLO" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "IMAP" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "CONTA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SENHA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "PASTAREMOTA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "Caixa de Entrada" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SERVERENTRADA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "PORTAENTRADA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "143" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SERVERSAIDA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "PORTASAIDA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "25" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "AUTENTICA" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SSL" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "TLS" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SEFAZ" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "SINCALL" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "RESINC" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "TESINTELIG" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "S" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "OPERCFOP" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "DIVFORMAIL" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "DIVCOMMAIL" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "N" ) )
   nPos := aScan( aConfigs, {|o| o[1] == "DIVOUTMAIL" } )
   aAdd( aRetConf, Iif( nPos > 0, aConfigs[ nPos, 2 ], "" ) )
Return( aRetConf )
//---------------------------------------------------------------------------------------
// Cria o arquivo de configuração de e-mail e Sefaz com valores padrão ou predeterminados
//---------------------------------------------------------------------------------------
Static Function SXSF_010( aSet )
   Local cArqDes   := cEmpAnt + cFilAnt +"_xmlconfigmail.icx"
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Cria o arquivo de configuracao de e-mail e Sefaz com valores padrao ou predeterminados")
   nArqDes := FCreate( cArqDes )
   If nArqDes < 1
      MsgAlert("Erro na criação do arquivo de configuração!","Atencao!")
      Return
   EndIf
   // Grava a linha no arquivo destino
   fWrite( nArqDes, 'HABILITA='+      aSet[ 01 ] + CRLF )
   fWrite( nArqDes, 'PROTOCOLO='+     aSet[ 02 ] + CRLF )
   fWrite( nArqDes, 'CONTA='+         aSet[ 03 ] + CRLF )
   fWrite( nArqDes, 'SENHA='+         aSet[ 04 ] + CRLF )
   fWrite( nArqDes, 'PASTAREMOTA='+   aSet[ 05 ] + CRLF )
   fWrite( nArqDes, 'SERVERENTRADA='+ aSet[ 06 ] + CRLF )
   fWrite( nArqDes, 'PORTAENTRADA='+  aSet[ 07 ] + CRLF )
   fWrite( nArqDes, 'SERVERSAIDA='+   aSet[ 08 ] + CRLF )
   fWrite( nArqDes, 'PORTASAIDA='+    aSet[ 09 ] + CRLF )
   fWrite( nArqDes, 'AUTENTICA='+     aSet[ 10 ] + CRLF )
   fWrite( nArqDes, 'SSL='+           aSet[ 11 ] + CRLF )
   fWrite( nArqDes, 'TLS='+           aSet[ 12 ] + CRLF )
   fWrite( nArqDes, 'SEFAZ='+         aSet[ 13 ] + CRLF )
   fWrite( nArqDes, 'SINCALL='+       aSet[ 14 ] + CRLF )
   fWrite( nArqDes, 'RESINC='+        aSet[ 15 ] + CRLF )
   fWrite( nArqDes, 'TESINTELIG='+    aSet[ 16 ] + CRLF )
   fWrite( nArqDes, 'OPERCFOP='+      aSet[ 17 ] + CRLF )
   fWrite( nArqDes, 'DIVFORMAIL='+    aSet[ 18 ] + CRLF )
   fWrite( nArqDes, 'DIVCOMMAIL='+    aSet[ 19 ] + CRLF )
   fWrite( nArqDes, 'DIVOUTMAIL='+    aSet[ 20 ] + CRLF )
   // Libero o arquivo gerado
   fClose( nArqDes )
Return
//-------------------------------------------------------------------------
// Exibe interface para consulta de nota fiscal por meio da chave de acesso
//-------------------------------------------------------------------------
User Function SXUF_008( nTip )
   Local oDlgKey, oBtnOut, oBtnCon
   Local cIdEnt    := ""
   Local cChaveNFe := If( nTip == 1, Space(44), ZX1->ZX1_CHVNFE )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Exibe interface para consulta de nota fiscal por meio da chave de acesso")
   If CTIsReady()
      cIdEnt := SXSF_012() // Retorna o código da Entidade no TSS
      If !Empty(cIdEnt)
         If nTip == 1
            DEFINE MSDIALOG oDlgKey TITLE "Consulta NF-e" FROM 0,0 TO 150,305 PIXEL OF GetWndDefault()
            @ 12,008 SAY "Informe a Chave de acesso da NF-e: " PIXEL OF oDlgKey
            @ 20,008 MSGET cChaveNFe SIZE 140,10 PIXEL OF oDlgKey
            @ 46,035 BUTTON oBtnCon PROMPT "&Consultar" SIZE 38,11 PIXEL ACTION SXSF_011( cChaveNFe, cIdEnt )
            @ 46,077 BUTTON oBtnOut PROMPT "&Sair" SIZE 38,11 PIXEL ACTION oDlgKey:End()
            ACTIVATE DIALOG oDlgKey CENTERED
         Else
            SXSF_011( cChaveNFe, cIdEnt )
         EndIf
      Else
         Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção.",{"OK"},3)
      EndIf
   Else
      Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção.",{"OK"},3)
   EndIf
Return
//-----------------------------------------------------------------
// Efetua a consulta e retorna o resultado
//-----------------------------------------------------------------
Static Function SXSF_011( cChaveNFe, cIdEnt, lBlind, lJob )
   Local cURL     := PadR(GetNewPar("MV_SPEDURL","http://"),250)
   Local cMensagem:= ""
   Local oWS
   Default lBlind := .F.
   Default lJob   := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Efetua a consulta e retorna o resultado")
   // Cria o objeto da classe NFE
   oWs:= WsNFeSBra():New()
   oWs:cUserToken := "TOTVS"
   oWs:cID_ENT    := cIdEnt
   ows:cCHVNFE    := cChaveNFe
   oWs:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
   // Chama o método de consulta pela chave da nota
   If oWs:ConsultaChaveNFE()
      cMensagem := ""
      If !Empty( oWs:oWSCONSULTACHAVENFERESULT:cVERSAO )
         cMensagem += "Versão: "+ oWs:oWSCONSULTACHAVENFERESULT:cVERSAO+CRLF
      EndIf
      cMensagem += "Ambiente: "   + Iif(oWs:oWSCONSULTACHAVENFERESULT:nAMBIENTE==1,"Produção","Homologação")+CRLF
      cMensagem += "Cód.Retorno: "+ oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE+CRLF
      cMensagem += "Situação: "   + oWs:oWSCONSULTACHAVENFERESULT:cMSGRETNFE+CRLF
      If !Empty( oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO )
         cMensagem += "Protocolo: "+ oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO+CRLF
      EndIf
      If !Empty( oWs:oWSCONSULTACHAVENFERESULT:cDIGVAL )
         cMensagem += "Digest Value: "+ oWs:oWSCONSULTACHAVENFERESULT:cDIGVAL+CRLF
      EndIf
      If !lBlind
         Aviso("SPED",cMensagem,{"OK"},3)
      Else
         If lJob
            // { AMBIENTE, CÓDIGO RETORNO, SITUAÇÃO }
            Return( {oWs:oWSCONSULTACHAVENFERESULT:nAMBIENTE, oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE, oWs:oWSCONSULTACHAVENFERESULT:cMSGRETNFE } )
         Else
            Return( AllTrim( oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE ) )
         EndIf
      EndIf
   Else
      If !lBlind
         Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
      Else
         Return("")
      EndIf
   EndIf
Return
//-----------------------------------------------------------------
// Retorna o código da entidade cadastrada na configuração do TSS
//-----------------------------------------------------------------
Static Function SXSF_012( lUsaColab )
   //Local aArea      := GetArea()
   //Local aEndereco  := FisGetEnd(SM0->M0_ENDENT)
   //Local aTelefone  := FisGetTel(SM0->M0_TEL)
   //Local cFax       := FisGetTel(SM0->M0_FAX)[3]
   Local cURL       := PadR(GetNewPar("MV_SPEDURL","http://"),250)
   Local lUsaGesEmp := IIF(FindFunction("FWFilialName") .And. FindFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)
   Local lEnvCodEmp := GetNewPar("MV_ENVCDGE",.F.)
   Local cGetIdEnt  := ""
   Local oWs
   Default lUsaColab := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Retorna o codigo da entidade cadastrada na configuracao do TSS")
   If !Empty( AllTrim( cURL ) )
      oWS := WsSPEDAdm():New()
      oWS:cUSERTOKEN := "TOTVS"
      oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
      oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
      oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
      oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM
      oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
      oWS:oWSEMPRESA:cFANTASIA   := IIF(lUsaGesEmp,FWFilialName(),Alltrim(SM0->M0_NOME))
      oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
      oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
      oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
      oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
      oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
      oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
      oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
      oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
      oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
      oWS:oWSEMPRESA:cCEP_CP     := Nil
      oWS:oWSEMPRESA:cCP         := Nil
      oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
      oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
      oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
      oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
      oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
      oWS:oWSEMPRESA:dDTRE       := SM0->M0_DTRE
      oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
      oWS:oWSEMPRESA:cINDSITESP  := ""
      oWS:oWSEMPRESA:cID_MATRIZ  := ""
      If lUsaGesEmp .And. lEnvCodEmp
         oWS:oWSEMPRESA:CIDEMPRESA:= FwGrpCompany()+FwCodFil()
      EndIf
      oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
      oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
      If oWs:ADMEMPRESAS()
         cGetIdEnt  := oWs:cADMEMPRESASRESULT
      Else
         Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Aviso"},3)
      EndIf
      FreeObj(oWs)
      oWs := nil
   EndIf
Return( cGetIdEnt )
//-------------------------------------------------------------------------
// Prepara os dados para o manifesto de ciência e a baixa dos arquivos XML
//-------------------------------------------------------------------------
Static function SXSF_017( lSincAll, lReSincr )
   Private oWs  := Nil
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Prepara os dados para o manifesto de ciencia e a baixa dos arquivos XML")
   // Baixa os arquivos que foram manifestados com sucesso
   oProcReg:IncRegua1("Realizando o download dos arquivos...")
   Processa({|| U_SXUF_024() },"Processando","Aguarde, realizando download de NF-e",.T.)
   // Realiza a comunicação com o Sefaz para download do CT-e
   oProcReg:IncRegua1("Realizando o download de CT-e...")
   Processa({|| U_SXUF_023() },"Processando","Aguarde, realizando download de CT-e",.T.)
Return
//--------------------------------------------------------------------------------------------
// Faz a leitura do diretório de trabalho do XML e importa as informações para a base de dados
//--------------------------------------------------------------------------------------------
User Function SXUF_009( cDir, lRegua, lMens, lVldSef, cDirSouce,oProcReg )
   Local _cDir    := Iif( !Empty( cDir ),cDir,"\system\gestorxml\" + AllTrim(SM0->M0_CGC) + "\")
   Local cXMLPath := ""
   Local _cErr    := ""
   Local _cWrn    := ""
   Local cArqLog  := ""
   local txtLog := ''
   Local _n       := 0
   Local nStFile  := 0
   Local aXML     := {}
   Local _lOk     := .T.
   Local cChvPrv  := "" // Chave provisória quando for importação e não tiver TAG de protocolo
   Private _oXml   := Nil
   Private cBuffer := ""
   Default lRegua  := .T.
   Default lMens   := .T.
   Default lVldSef := .T.
   Default cDirSouce := ''
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Faz a leitura do diretorio de trabalho do XML e importa as informacoes para a base de dados")
   if len(cDirSouce)>0
      cDirSouce:=alltrim(cDirSouce)
      cDirSouce:=cDirSouce+iif(right(cDirSouce,1)='\','','\')
      aXML := DIRECTORY( cDirSouce + "*.XML" )
      txtLog := ''
      For _n := 1 To Len( aXML )
         cXMLPath := cDirSouce + aXML[ _n, 1 ]
         lCpyTmp := CpyT2S( cXMLPath , _cDir , .F. )
         sleep(500)
         If !File( _cDir + aXML[ _n, 1 ] )
            txtLog += CXMLPATH + " | Ocorreu uma falha ao tentar mover o arquivo para a pasta de xml par aser importado " + CHR(13) + CHR(10)
         Else
            FErase( cXMLPath )
         EndIf
      next _n
      if len(aXML) =0
         MsgAlert("Nenhum arquivo xml na Pasta "+cDirSouce)
      endif
      if len(alltrim(txtlog))>0
         cDirLog :=cWorkDir + AllTrim(SM0->M0_CGC) + "\log\"
         cArqLog := Dtos( dDataBase ) + StrTran( Time(), ":", "" ) +".txt"
         MemoWrite( cDirLog + cArqLog, txtlog )
         lCpyTmp := CpyS2T( cDirLog + cArqLog, "c:\temp", .F.  )
         If lCpyTmp .And. MsgYesNo( "Deseja visualizar o Log com os problemas da importação realizada ?", "Importar XML" )
            ShellExecute("open", "C:\TEMP\"+ cArqLog, "", "C:\TEMP\", 1 )
         EndIf
      endif
   endif
   aXML := DIRECTORY( _cDir + "*.XML" )
   If lRegua
      oProcReg:SetRegua1( Len( aXML ) )
   EndIf
   For _n := 1 To Len( aXML )
      If lRegua
         oProcReg:IncRegua1("Processando arquivo "+ cValToChar( _n ) +" de "+ cValToChar( Len( aXML ) ) )
      EndIf
      cXMLPath := _cDir + aXML[ _n, 1 ]
      _lOk     := .F.
      nStFile  := 0
      If File( Alltrim( cXMLPath ) )
         _oXml := Nil
         // Cria o objeto XML
         _aObjXml := SXSF_025( Alltrim( cXMLPath ) )
         If Len( _aObjXml ) > 0
            _cErr := _aObjXml[ 1 ]
            _cWrn := _aObjXml[ 2 ]
         EndIf
         If _oXml != Nil
            If &("Type('_oXml:_NFEPROC') == 'U'") .And. &("Type('_oXml:_CTEPROC') == 'U'")
               // Formato de XML inválido!
               cLog += CXMLPATH + " | Formato de XML inválido" + CHR(13) + CHR(10)
            Else
               If ( &("Type('_oXml:_NFEPROC') != 'U'") .And. !(_oXml:_NFEPROC:_VERSAO:TEXT $ "3.10/4.00") ) .Or. ( &("Type('_oXml:_CTEPROC') != 'U'") .And. !(_oXml:_CTEPROC:_VERSAO:TEXT $ "3.00/2.00/4.00") )
                  cLog += CXMLPATH + " | Versão de documento não suportada: "+ Iif( &("Type('_oXml:_NFEPROC') != 'U'"),_oXml:_NFEPROC:_VERSAO:TEXT, Iif( &("Type('_oXml:_CTEPROC') != 'U'"), _oXml:_CTEPROC:_VERSAO:TEXT, "" ) ) + CHR(13) + CHR(10)
                  Loop
               EndIf
               // Processa as informações do XML
               If &("Type('_oXml:_NFEPROC') != 'U'")
                  If Type("_oXml:_NFEPROC:_PROTNFE") != "U"
                     cChvPrv := _oXml:_NFEPROC:_PROTNFE:_INFPROT:_CHNFE:TEXT
                  Else
                     cChvPrv := Right( _oXml:_NFEPROC:_NFE:_INFNFE:_ID:TEXT, 44 )
                  EndIf
                  _lOk := SXSF_026( "NFE", cChvPrv, lVldSef )
               ElseIf &("Type('_oXml:_CTEPROC') != 'U'")
                  _lOk := SXSF_026("CTE",_oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT,.F.)
               EndIf
            EndIf
         Else
            cLog += CXMLPATH + " | Ocorreu um erro ao tentar carregar o arquivo" + CHR(13) + CHR(10)
         EndIf
      EndIf
      If _lOk
         If !File( _cDir +"importados\"+ aXML[ _n, 1 ] )
            nStFile := frename( cXMLPath, _cDir +"importados\"+ aXML[ _n, 1 ] )
            If nStFile == -1
               cLog += CXMLPATH + " | Ocorreu uma falha ao tentar mover o arquivo para a pasta de xml importados" + CHR(13) + CHR(10)
            Endif
         Else
            FErase( cXMLPath )
         EndIf
      Else
         If !File( _cDir +"problemas\"+ aXML[ _n, 1 ] )
            nStFile := frename( cXMLPath, _cDir +"problemas\"+ aXML[ _n, 1 ] )
            If nStFile == -1
               cLog += CXMLPATH + " | Ocorreu uma falha ao tentar mover o arquivo para a pasta de xml com problemas" + CHR(13) + CHR(10)
            Endif
         Else
            FErase( cXMLPath )
         EndIf
      EndIf
   Next
   If !Empty( cLog )
      cDirLog :=cWorkDir + AllTrim(SM0->M0_CGC) + "\log\"
      cArqLog := Dtos( dDataBase ) + StrTran( Time(), ":", "" ) +".txt"
      MemoWrite( cDirLog + cArqLog, cLog )
      cLog := ""
      // Jorge Alberto - Solutio - 25/06/2019 - Incluida a pergunta e a abertura do arquivo log gerado.
      If lMens
         lCpyTmp := CpyS2T( cDirLog + cArqLog, "c:\temp", .F.  )
         If lCpyTmp .And. MsgYesNo( "Deseja visualizar o Log com os problemas da importação realizada ?", "Importar XML" )
            ShellExecute("open", "C:\TEMP\"+ cArqLog, "", "C:\TEMP\", 1 )
         EndIf
      EndIf
   EndIf
Return()
//--------------------------------------------------------------------
// Função que analisa o conteúdo do xml e direciona para as validações
//--------------------------------------------------------------------
Static Function SXSF_026( cTipo, cChvXml, lValSef )
   Local cCodRet := ""
   Local _lRet   := .F.
   //Local cIdEnt  := SXSF_012() // Retorna o código da Entidade no TSS
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" analisa o conteudo do xml e direciona para as validacoes")
   If cTipo == "CTE"
      cCodRet := "100" /* Na importação do CTe não será preciso */ //SXSF_011( cChvXml, cIdEnt, .T. ) // Retorna situação no Sefaz
   ElseIf cTipo == "NFE"
      cCodRet := "100" // Iif( lValSef, SXSF_055( cChvXml, .F. ), "100" ) // Verifica se nota está disponível
   EndIf
   If cCodRet $ "100/101"
      If cTipo == "NFE"
         _lRet := SXSF_027( cCodRet, cChvXml )
      ElseIf cTipo == "CTE"
         _lRet := SXSF_028( cCodRet )
      EndIf
   Else
      cLog += cTipo + "-"+ cChvXml + " | Documento não localizado no SEFAZ" + CHR(13) + CHR(10)
   EndIf
Return( _lRet )
//------------------------------------------
// Função que valida o documento fiscal NF-e
//------------------------------------------
Static Function SXSF_027( cCodRet, cChvNfe )
   Local nQtdEnt    := 0
   Local cQtdNF     := 0
   Local nBaseICM   := 0
   Local nValICM    := 0
   Local nPICM      := 0
   Local nBaseICMST := 0
   Local nValICMST  := 0
   Local nPICMST    := 0
   Local nBaseIPI   := 0
   Local nValIPI    := 0
   Local nValII     := 0
   Local nPIPI      := 0
   Local nItNoPrd   := 0
   Local nItNoTes   := 0
   Local nTamSer    := 0
   Local _nCF       := 0
   Local _nX        := 0
   Local nY         := 0
   Local _nPosCf    := 0
   Local _nLot      := 0
   Local aDet       := {}
   Local aLotes     := {}
   Local aNfRef     := {}
   Local cTpNf      := ""
   Local cFinNFe    := ""
   Local cTpAmb     := ""
   Local cNf        := ""
   Local cSerie     := ""
   Local cUf        := ""
   Local cF1_STATUS := ""
   Local cCodTes    := Space(3)
   Local cInfAdic   := ""
   Local cCST       := ""
   Local cCFOPCod   := ""
   Local cChvLog    := ""
   Local cPedXml    := ""
   Local cItPedXml  := ""
   Local lOkEnt     := .T.
   Local lPnOk      := .F.
   Local lNfOk      := .F.
   Local lCfopRet   := .F.
   Local lCfopCli   := .F.
   Local lIncEnt    := lCadFImp
   Local cValPro    := cValProd
   Local cValPed    := cPedComp
   Local lUsaLote   := ( cUsaLote == "S" )
   Local aProds     := {}
   Local aCFOPItm   := {}
   Local aItemRet   := {}
   Local dDtEmi     := CtoD("//")
   Local aSitTrib   := {"00","10","20","30","40","41","45","50","51","60","70","90"}
   Local lResNfe    := .F.
   Local nRecZX1    := 0
   Local oDlg1For, oBtn1For, oGet1For, oGet2For
   Local cForImp := Space( TamSX3("A2_COD")[1] )
   Local cLojImp := Space( TamSX3("A2_LOJA")[1] )
   Private aRetEnt := {}
   Private cTipoNf := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" valida o documento fiscal NF-e")
   oNF       := _oXml:_NFEPROC:_NFE
   oIdent    := oNF:_INFNFE:_IDE
   oEmitente := oNF:_INFNFE:_EMIT
   oDestino  := oNF:_INFNFE:_DEST
   oDet      := oNF:_INFNFE:_DET
   oTransp   := Iif( Type("oNF:_INFNFE:_TRANSP") == "U", Nil, oNF:_INFNFE:_TRANSP )
   oTotal    := Iif( Type("oNF:_INFNFE:_TOTAL") == "U", Nil, oNF:_INFNFE:_TOTAL )
   oDuplic   := Iif( Type("oNF:_INFNFE:_COBR") == "U", Nil, oNF:_INFNFE:_COBR )
   oInfAdic  := Iif( Type("oNF:_INFNFE:_INFADIC") == "U", Nil, oNF:_INFNFE:_INFADIC )
   oRefNfe   := Iif( Type("oIdent:_NFREF:_REFNFE") == "U", Nil, oIdent:_NFREF:_REFNFE )
   cUf       := Iif( Type("oEmitente:_ENDEREMIT:_UF") == "U", " ", oEmitente:_ENDEREMIT:_UF:TEXT )
   cInfAdic  := Iif( Type("oInfAdic:_INFCPL") == "U", " ", AllTrim( oInfAdic:_INFCPL:TEXT ) )
   oProtNfe  := Iif( Type("_oXml:_NFEPROC:_PROTNFE") != "U", _oXml:_NFEPROC:_PROTNFE:_INFPROT, Nil )
   cChvLog   := cChvNfe
   aDet    := Iif( ValType( oDet ) == "O", {oDet}, oDet ) // Produtos
   aNfRef  := Iif( oRefNfe == Nil, {}, Iif( ValType( oRefNfe ) == "O", {oRefNfe}, oRefNfe ) ) // Notas referenciadas
   cTpNf   := oIdent:_TPNF:TEXT
   cFinNFe := oIdent:_FINNFE:TEXT
   cTpAmb  := oIdent:_TPAMB:TEXT
   dDtEmi  := StoD( StrTran( Left( oIdent:_DHEMI:TEXT, 10 ), "-", "" ) )
   lCfopCli := .F. // flag que define se a CFOP da nota exige cliente ao invés de fornecedor na entrada
   lCfopRet := .F. // flag que indica se a CFOP da nota é de retorno, com nota referenciada
   // Verificar se a nota foi emitida em ambiente de produção na Sefaz
   If cTpAmb == "2"
      cLog += cChvLog + " | Documento emitido em ambiente de homologação" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verifica a tag do CNPJ Emissor
   If Type("oEmitente:_CNPJ:TEXT") == "U"
      cLog += cChvLog + " | Tag CNPJ do emitente não existe " + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verificar o CNPJ do destinatário, considerando que a nota pode ser de importação (no caso do emitente)
   dbSelectArea("SM0")
   If oIdent:_IDDEST:TEXT == "3" .And. SM0->M0_CGC != oEmitente:_CNPJ:TEXT
      cLog += cChvLog + " | CNPJ do destinatário diferente de "+ SM0->M0_CGC + CHR(13) + CHR(10)
      Return( .F. )
   ElseIf oIdent:_IDDEST:TEXT != "3" .And. SM0->M0_CGC != oDestino:_CNPJ:TEXT
      cLog += cChvLog + " | CNPJ do destinatário diferente de "+ SM0->M0_CGC + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verifica se é uma nota de saída (uma nota de saída emitida no sistema não precisa ser importada e uma nota de entrada de outras
   // empresas não deve ser importada). Uma nota de entrada de importação deve ser importada.
   If Type("oIdent:_TPNF:TEXT") == "U"
      cLog += cChvLog + " | Tag TPNF inexistente" + CHR(13) + CHR(10)
      Return( .F. )
   Else
      If oIdent:_IDDEST:TEXT == "3" // 1 - Operação interna; 2 - Operação interestadual; 3 - Operação com exterior.
         // Na importação a nota é de entrada e o destinatario é o fornecedor
         oEmitente := oNF:_INFNFE:_DEST
         oDestino  := oNF:_INFNFE:_EMIT
      ElseIf oIdent:_TPNF:TEXT == "0" // Nota de entrada e não é importação
         ZX1->( dbSetOrder(1) )
         If ( ZX1->( dbSeek( xFilial("ZX1") + cChvLog ) ) )
            ZX1->( RecLock("ZX1", .F.) )
            ZX1->( dbDelete() )
            ZX1->( MsUnLock() )
         EndIf
         cLog += cChvLog + " | Documento não é uma nota de saída" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   // Procuro também pela chave da nfe caso esteja com formato numerico diferente do numero na SF1
   cQuery := "SELECT COUNT(*) AS TOT, F1_STATUS FROM " + RetSqlName("SF1")
   cQuery += " WHERE F1_CHVNFE  = '"+ cChvNfe +"'"
   cQuery += " AND D_E_L_E_T_ = ' ' "
   cQuery += "GROUP BY F1_STATUS"
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF     := (cAlias)->TOT
   cF1_STATUS := (cAlias)->F1_STATUS
   (cAlias)->( DbCloseArea() )
   // Também pesquiso pela chave na tabela de XML
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_CHVNFE  = '"+ cChvNfe +"'"
   cQuery += " AND ZX1_STATUS <> '5' "
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdXml := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   // Verificar se tem resumo de NFe cadastrado = Status 5
   lResNfe := .F.
   nRecZX1 := 0
   cQuery := "SELECT R_E_C_N_O_ AS RECZX1 FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_CHVNFE  = '"+ cChvNfe +"'"
   cQuery += " AND ZX1_STATUS = '5' "
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   If !(cAlias)->(Eof())
      lResNfe := .T.
      nRecZX1 := (cAlias)->RECZX1
   EndIf
   (cAlias)->( DbCloseArea() )
   If cQtdXml > 0
      cLog += cChvLog + " | XML já foi importado " + CHR(13) + CHR(10)
      Return( .F. )
   Else
      If cQtdNF > 0 .And. !Empty( cF1_STATUS )
         lNfOk := .T.
      ElseIf cQtdNF > 0 .And. Empty( cF1_STATUS )
         lPnOk := .T.
      EndIf
   EndIf
   // Verifica se é devolução e prepara os dados para fazer o link com a nota original
   For _nCF := 1 To Len( aDet )
      cCFOPCod := AllTrim( aDet[_nCF]:_PROD:_CFOP:TEXT ) // Código da CFOP do item
      If Right( cCFOPCod, 3 ) $ XMLCFCLI // Se CFOP faz parte do grupo de CFOPs que exigem cliente na entrada, altera o flag
         lCfopCli := .T.
      EndIf
      If Right( cCFOPCod, 3 ) $ XMLCFRET // Se CFOP faz parte do grupo de CFOPs de retorno com nota referenciada, altera o flag
         lCfopRet := .T.
         aAdd( aItemRet, .T. ) // Marca que este item do XML prevê amarração de retorno com nota original
      Else
         aAdd( aItemRet, .F. ) // Este item não tem CFOP de retorno e não precisa de amarração
      EndIf
      _nPosCf := aScan( aCFOPItm, {|o| o == cCFOPCod } ) // Verifica se CFOP já está no array
      If _nPosCf == 0 // Se não estiver no array de CFOPs insere a mesma
         aAdd( aCFOPItm, cCFOPCod )
      EndIf
   Next
   // Verifica o tipo de nota
   cTipoNf := Iif( cFinNFe == "4", Iif( lCfopCli, "D", "N" ), Iif( cFinNFe == "2", "C", Iif( cFinNFe == "1", Iif( lCfopCli, "B", "N" ), " "  ) ) )
   // Valida quando é nota de devolução de venda (cliente)
   If cTipoNf =="D"
      // Sem notas Nf-e referenciadas
      If Len( aNfRef ) == 0
         cLog += cChvLog + " | Nota de devolução sem nota referenciada" + CHR(13) + CHR(10)
         Return(.F.)
      EndIf
   EndIf
   // Verificar se existe o fornecedor ou o cliente cadastrado, através do CNPJ.
   If oIdent:_IDDEST:TEXT != "3" // Quando for importação não terá como identificar o fornecedor
      If cTipoNf $ "CN"
         cQuery := "SELECT A2_COD, A2_LOJA, A2_NOME FROM "+ RetSqlName("SA2") +" WHERE A2_CGC = '"+ oEmitente:_CNPJ:TEXT +"' AND D_E_L_E_T_ = ' ' "
      Else
         cQuery := "SELECT A1_COD, A1_LOJA, A1_NOME FROM "+ RetSqlName("SA1") +" WHERE A1_CGC = '"+ oEmitente:_CNPJ:TEXT +"' AND D_E_L_E_T_ = ' ' "
      EndIf
      aAreaTmp := GetArea()
      If cTipoNf $ "CN"
         dbSelectArea("SA2")
         If FieldPos("A2_MSBLQL") > 0
            cQuery +=" AND A2_MSBLQL <> '1'"
         EndIf
      Else
         dbSelectArea("SA1")
         If FieldPos("A1_MSBLQL") > 0
            cQuery +=" AND A1_MSBLQL <> '1'"
         EndIf
      EndIf
      RestArea( aAreaTmp )
      TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
      While !(cAlias)->( Eof() )
         nQtdEnt++
         (cAlias)->( dbSkip() )
      End
      (cAlias)->( dbGoTop() )
      If nQtdEnt == 0
         If lIncEnt
            If cTipoNf $ "CN"
               lOkEnt := SXSF_038("F")
            Else
               lOkEnt := SXSF_038("C")
            EndIf
            If !lOkEnt
               cLog += cChvLog + " | Cliente ou forncedor não foi cadastrado (2)" + CHR(13) + CHR(10)
               Return .F.
            EndIf
         Else
            cLog += cChvLog + " | Cliente ou fornecedor não cadastrado (1)" + CHR(13) + CHR(10)
            Return .F.
         Endif
      EndIf
      // Caso tenha mesmo CNPJ mais de uma vez no cadastro, selecionar qual fornecedor/cliente
      If nQtdEnt > 1
         aRetEnt := SXSF_029( oEmitente:_CNPJ:TEXT, cAlias, cTipoNf )
      Else
         If cTipoNf $ "CN"
            dbSelectArea("SA2")
            dbSetOrder(3)
            If dbSeek( xFilial("SA2") + oEmitente:_CNPJ:TEXT )
               aRetEnt := { { A2_COD, A2_LOJA } }
            Else
               cLog += cChvLog + " | Fornecedor não cadastrado (3)" + CHR(13) + CHR(10)
               Return( .F. )
            EndIf
         Else
            dbSelectArea("SA1")
            dbSetOrder(3)
            If dbSeek( xFilial("SA1") + oEmitente:_CNPJ:TEXT )
               aRetEnt := { { A1_COD, A1_LOJA } }
            Else
               cLog += cChvLog + " | Cliente não cadastrado (3)" + CHR(13) + CHR(10)
               Return( .F. )
            EndIf
         EndIf
      EndIf
      // Verifica se existe algum valor no array
      If Empty( aRetEnt[ 1 ][ 1 ] )
         cLog += cChvLog + " | Cliente ou fornecedor não cadastrado (4)" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   Else // Tratamento específico quando for importação
      aRetEnt := {}
      oDlg1For := MSDialog():New( 240,299,321,631,"Fornecedor da Importação",,,.F.,,,,,,.T.,,,.T. )
      oGet1For := TGet():New( 016,004,{|u| If(Pcount()>0,cForImp:=u,cForImp)},oDlg1For,060,008,"@!",{|| ExistCpo("SA2",cForImp + Iif(!Empty(cLojImp),cLojImp,"") ) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2","cForImp",,,,.F.,.F.,,"Fornecedor",1)
      oGet2For := TGet():New( 016,076,{|u| If(Pcount()>0,cLojImp:=u,cLojImp)},oDlg1For,020,008,"@!",{|| ExistCpo("SA2",cForImp + cLojImp ) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLojImp",,,,.F.,.F.,,"Loja",1)
      oBtn1For := SButton():New( 016,124,1,{||oDlg1For:End()},oDlg1For,,"", )
      oDlg1For:Activate(,,,.T.)
      // Faz a validação
      If !Empty( cForImp ) .And. !Empty( cLojImp )
         aAdd( aRetEnt, { cForImp, cLojImp } )
      Else
         cLog += cChvLog + " | Fornecedor da importação não informado" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   If Select( cAlias ) > 0
      (cAlias)->( DbCloseArea() )
   EndIf
   // Já com o código de cliente ou fornecedor definido, avalio os itens de retorno ou devolução
   If lCfopRet // Existe nos itens pelo menos um com CFOP de retorno
      If Len( aNfRef ) > 0 // Tenho que avaliar se no XML existe nota referenciada por ser retorno
         aRetRes := SXSF_050( aNfRef, aItemRet, aDet ) // Faz as devidas amarrações com a nota original
      Else
         cLog += cChvLog + " | Existe nos itens pelo menos um com CFOP de retorno e sem nota referenciada" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   // Verificar se a nota fiscal já consta cadastrada no sistema
   If Type("oIdent:_NNF") == "O"
      cNf := StrZero( Val( oIdent:_NNF:TEXT ), TamSx3("F1_DOC")[ 1 ] )
   EndIf
   If Type("oIdent:_SERIE") == "O"
      nTamSer := TamSx3("F1_SERIE")[ 1 ]
      cSerie  := Right( Replicate( "0", nTamSer ) + AllTrim( oIdent:_SERIE:TEXT ), nTamSer )//PadR( AllTrim( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] )
   EndIf
   // Pesquisa na tabela de XML
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"'"
   cQuery += " AND ZX1_DOC      = '"+ cNf +"'"
   cQuery += " AND ZX1_SERIE    = '"+ cSerie +"'"
   cQuery += " AND ZX1_CLIFOR   = '"+ aRetEnt[ 1 ][ 1 ] +"'"
   cQuery += " AND ZX1_LOJA     = '"+ aRetEnt[ 1 ][ 2 ] +"'"
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   If cQtdNF > 0
      cLog += cChvLog + " | Nota já cadastrada no sistema (ZX1)" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verificando os itens
   If ValType( aDet ) != "A"
      cLog += cChvLog + " | Documento sem itens identificados (1)" + CHR(13) + CHR(10)
      Return( .F. )
   Else
      If Len( aDet ) == 0
         cLog += cChvLog + " | Documento sem itens identificados (2)" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   // Verificar se os produtos estão cadastrados no Produto x Fornecedor (SA5) ou Produto x Cliente (SA7)
   If cTipoNf $ "CN"
      dbSelectArea("SA5")
      dbSetOrder(14)
   Else
      dbSelectArea("SA7")
      dbSetOrder(3)
   EndIf
   lErro := .F.
   For _nX := 1 To Len( aDet )
      oProd    := aDet[ _nX ]
      cCodProd := Space( TamSX3("B1_COD")[ 1 ] )
      cCodPrf  := ""
      cDescPrf := ""
      cCodPrf  := oProd:_PROD:_CPROD:TEXT // Pego o código de produto do fornecedor/cliente
      cDescPrf := oProd:_PROD:_XPROD:TEXT // Pego a descrição do produto do fornecedor/cliente
      If !Empty( cCodPrf )
         If cTipoNf $ "CN"
            SA5->( dbSetOrder(14) )
         Else
            SA7->( dbSetOrder(3) )
         EndIf
         If ( cTipoNf $ "CN" .And. SA5->( dbSeek( xFilial("SA5") + aRetEnt[ 1 ][ 1 ] + aRetEnt[ 1 ][ 2 ] + cCodPrf ) ) ) .Or. ( cTipoNf $ "D" .And. SA7->( dbSeek( xFilial("SA7") + aRetEnt[ 1 ][ 1 ] + aRetEnt[ 1 ][ 2 ] + cCodPrf ) ) )
            // Usa o código cadastrado na tabela SA5/SA7
            While !eof() .and. Alltrim(xFilial("SA5")+ aRetEnt[ 1 ][ 1 ] + aRetEnt[ 1 ][ 2 ] + cCodPrf)  == Alltrim(SA5->A5_FILIAL + SA5->A5_FORNECE + SA5->A5_LOJA + SA5->A5_CODPRF)

               SB1->( dbSetOrder(1) )
               SB1->( dbSeek( xFilial("SB1") + SA5->A5_PRODUTO ) )
               If SB1->B1_MSBLQL = "1"
                  DBSelectArea("SA5")
                  DBSkip()
                  Loop
               else
                 cCodProd := Iif( cTipoNf $ "CN", SA5->A5_PRODUTO, SA7->A7_PRODUTO )
                 exit                
               Endif
            Enddo
         Else
            // Incluir item no cadastro Produto x Fornecedor (SA5) / Cliente (SA7)
            If cValPro == "I" // Valida na Importação
               cCodProd := SXSF_030( cCodPrf, cDescPrf, .F., cTipoNf )
            EndIf
         EndIf
      EndIf
      If aScan( aProds, {|o| AllTrim( o[1] ) == AllTrim( cCodPrf ) } ) == 0
         aAdd( aProds, { cCodPrf, cCodProd, cDescPrf } )
      EndIf
   Next
   Begin Transaction
      // Gravar ZX2
      For _nX := 1 To Len( aDet )
         oProd    := aDet[ _nX ]
         // Verificação dos impostos
         nBaseICM   := 0
         nValICM    := 0
         nPICM      := 0
         nBaseICMST := 0
         nValICMST  := 0
         nPICMST    := 0
         nBaseIPI   := 0
         nValIPI    := 0
         nPIPI      := 0
         nValII     := 0
         If &("Type('oProd:_IMPOSTO') == 'O'")
            If &("Type('oProd:_IMPOSTO:_ICMS') == 'O'")
               // Verifica em todas as situações tributárias
               For nY := 1 To Len( aSitTrib )
                  If &("Type('oProd:_IMPOSTO:_ICMS:_ICMS'+ aSitTrib[ nY ] ) == 'O'") // Verifica a tag de cada situação tributária
                     cCST := "0"+ &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_CST:TEXT")
                     If &("Type('oProd:_IMPOSTO:_ICMS:_ICMS'+ aSitTrib[ nY ] +':_VBC') == 'O'") // Verifica se tem a tag da base de cálculo do ICMS
                        nBaseICM := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBC:TEXT") )
                        If &("Type('oProd:_IMPOSTO:_ICMS:_ICMS'+ aSitTrib[ nY ] +':_VICMSOP') == 'O'") // Verifica qual tag de imposto existe
                           nValICM  := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VICMSOP:TEXT") )
                        Else
                           nValICM  := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VICMS:TEXT") )
                        EndIf
                        If &("Type('oProd:_IMPOSTO:_ICMS:_ICMS'+ aSitTrib[ nY ] +':_PICMS') == 'O'")
                           nPICM    := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMS:TEXT") )
                        EndIf
                     EndIf
                     If Type("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBCST") == "O" // Verifica se tem a tag da base de cálculo do ICMS ST
                        nBaseICMST := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBCST:TEXT") )
                        nValICMST  := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VICMSST:TEXT") )
                        nPICMST    := Val( &("oProd:_IMPOSTO:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMSST:TEXT") )
                     EndIf
                  EndIf
               Next nY
            EndIf
            // Verifica o IPI
            If &("Type('oProd:_IMPOSTO:_IPI') == 'O'")
               If &("Type('oProd:_IMPOSTO:_IPI:_IPITRIB:_VIPI') == 'O'")
                  nValIPI := Val( oProd:_IMPOSTO:_IPI:_IPITRIB:_VIPI:TEXT )
               EndIf
               If &("Type('oProd:_IMPOSTO:_IPI:_IPITRIB:_PIPI') == 'O'")
                  nPIPI := Val( oProd:_IMPOSTO:_IPI:_IPITRIB:_PIPI:TEXT )
               EndIf
               If &("Type('oProd:_IMPOSTO:_IPI:_IPITRIB:_VBC') == 'O'")
                  nBaseIPI := Val( oProd:_IMPOSTO:_IPI:_IPITRIB:_VBC:TEXT )
               EndIf
            EndIf
            // Verifica o Imposto de Importação
            If &("Type('oProd:_IMPOSTO:_II') == 'O'")
               If &("Type('oProd:_IMPOSTO:_II:_VII') == 'O'")
                  nValII := Val( oProd:_IMPOSTO:_II:_VII:TEXT )
               EndIf
            EndIf
         EndIf
         cCodPrf  := oProd:_PROD:_CPROD:TEXT // Pego o código de produto do fornecedor
         cCodProd := Space( TamSX3("B1_COD")[ 1 ] )
         _nPos    := aScan( aProds, {|o| AllTrim( o[1] ) == AllTrim( cCodPrf ) } )
         cTesInt  := ""
         If lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0
            cCodProd := aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 5 ]
            SB1->( dbSetOrder(1) )
            SB1->( dbSeek( xFilial("SB1") + cCodProd ) )
         ElseIf _nPos > 0
            cCodProd := aProds[ _nPos, 2 ]
            SB1->( dbSetOrder(1) )
            SB1->( dbSeek( xFilial("SB1") + cCodProd ) )
         EndIf
         If !Empty( cCodProd )
            If lTesIntOp // Integrado ao TES inteligente
               If ValType( aTesIntOp ) == "A" .And. Len( aTesIntOp ) > 0 .And. !Empty( aTesIntOp[ 1, 1 ] )
                  // Pesquiso pela CFOP qual a operação a utilizar para identificar a TES
                  nPosOp := aScan( aTesIntOp, {|o| AllTrim( oProd:_PROD:_CFOP:TEXT ) $ AllTrim( o[2] ) } )
                  If nPosOp > 0
                     cTesInt := MaTesInt( 1, AllTrim( aTesIntOp[ nPosOp, 1 ] ), aRetEnt[ 1 ][ 1 ], aRetEnt[ 1 ][ 2 ], Iif( cTipoNf $ "CN", "F", "C" ), cCodProd, Nil )
                  EndIf
               EndIf
            EndIf
            cCodTES := Iif( !Empty( cTesInt ), cTesInt, cCodTES )
         EndIf
         If Empty( cCodTES )
            cCodTES := Iif( Empty( cCodProd ), Space( Len( SD1->D1_TES ) ), SB1->B1_TE ) // TES de entrada padrão do produto
         EndIf
         // Tratamento do numero do pedido e item do pedido de compras
         If &("Type('oProd:_PROD:_XPED') == 'O'") //.And. &("Type('oProd:_PROD:_NITEMPED') == 'O'")
            cPedXml   := AllTrim( oProd:_PROD:_XPED:TEXT )
            //cItPedXml := AllTrim( oProd:_PROD:_NITEMPED:TEXT )
            If !Empty( cPedXml ) //.And. !Empty( cItPedXml )
               cPedXml := StrZero( Val( cPedXml ), TamSX3("C7_NUM")[1] )
               //cItPedXml := StrZero( Val( cItPedXml ), TamSX3("C7_ITEM")[1] )
               //SC7->( dbSetOrder(1) )
               //If !SC7->( dbSeek( xFilial("SC7") + cPedXml + cItPedXml ) )
               //   cPedXml   := ""
               //   cItPedXml := ""
               //EndIf
            EndIf
         EndIf

         aPOSPED := {}
         APOSPEDQ:= {}
         // Tratamento para leitura de lote
         If lUsaLote .And. &("Type('oProd:_PROD:_RASTRO') != 'U'")
            oLotes := oProd:_PROD:_RASTRO
            aLotes := Iif( oLotes != Nil, Iif( ValType( oLotes ) == "O", {oLotes}, oLotes ), {} ) // Lotes
         EndIf
         nItNoPrd += Iif( Empty( cCodProd ), 1, 0 )
         nItNoTes += Iif( Empty( cCodTES ), 1, 0 )
         If lUsaLote .And. Len( aLotes ) > 0
            nBIPIOr   := nBaseIPI
            nVIPIOr   := nValIPI
            nBICMOr   := nBaseICM
            nVICMOr   := nValICM
            nBICMSTOr := nBaseICMST
            nVICMSTOr := nValICMST
            nVIIOr    := nValII
            For _nLot := 1 To Len( aLotes )
               nBaseIPI   := Iif( nBIPIOr   > 0, ( nBIPIOr   / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nValIPI    := Iif( nVIPIOr   > 0, ( nVIPIOr   / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nBaseICM   := Iif( nBICMOr   > 0, ( nBICMOr   / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nValICM    := Iif( nVICMOr   > 0, ( nVICMOr   / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nBaseICMST := Iif( nBICMSTOr > 0, ( nBICMSTOr / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nValICMST  := Iif( nVICMSTOr > 0, ( nVICMSTOr / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               nValII     := Iif( nVIIOr    > 0, ( nVIIOr    / Val( oProd:_PROD:_QTRIB:TEXT ) ) * Val( aLotes[ _nLot ]:_QLOTE:TEXT ), 0 )
               dbSelectArea("ZX2")
               RecLock("ZX2",.T.)
               ZX2->ZX2_FILIAL := xFilial("ZX2")
               ZX2->ZX2_ITEM   := StrZero( Val( oProd:_NITEM:TEXT ), 4 )
               ZX2->ZX2_COD    := cCodProd
               ZX2->ZX2_CODFOR := cCodPrf
               ZX2->ZX2_DESCF  := Iif( Empty( cCodProd ), aProds[ _nPos, 3 ], SB1->B1_DESC )
               ZX2->ZX2_QUANT  := Val( aLotes[ _nLot ]:_QLOTE:TEXT )
               ZX2->ZX2_VUNIT  := Val( oProd:_PROD:_VUNCOM:TEXT )
               ZX2->ZX2_TOTAL  := Val( aLotes[ _nLot ]:_QLOTE:TEXT ) * Val( oProd:_PROD:_VUNCOM:TEXT )
               ZX2->ZX2_CF     := oProd:_PROD:_CFOP:TEXT
               ZX2->ZX2_UM     := Iif( Empty( cCodProd ), oProd:_PROD:_UCOM:TEXT, SB1->B1_UM )
               ZX2->ZX2_BASIPI := nBaseIPI
               ZX2->ZX2_VALIPI := nValIPI
               ZX2->ZX2_PERIPI := nPIPI
               ZX2->ZX2_VALII  := nValII
               ZX2->ZX2_BASICM := nBaseICM
               ZX2->ZX2_VALICM := nValICM
               ZX2->ZX2_PERICM := nPICM
               ZX2->ZX2_BICMST := nBaseICMST
               ZX2->ZX2_VICMST := nValICMST
               ZX2->ZX2_PICMST := nPICMST
               ZX2->ZX2_CHVNFE := cChvNfe
               ZX2->ZX2_TES    := cCodTES
               ZX2->ZX2_CST    := cCST
               ZX2->ZX2_NFSORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 2 ], Space( Len( ZX2->ZX2_NFSORI ) ) )
               ZX2->ZX2_SERORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 3 ], Space( Len( ZX2->ZX2_SERORI ) ) )
               ZX2->ZX2_ITMORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 4 ], Space( Len( ZX2->ZX2_ITMORI ) ) )
               
               If !Empty( cPedXml ) .And. !Empty( cItPedXml )
                  SC7->( dbSetOrder(1) )
                  If SC7->( dbSeek( xFilial("SC7") + cPedXml + cItPedXml ) )
                     If cCodProd == C7_PRODUTO
                        ZX2->ZX2_PC     := cPedXml
                        ZX2->ZX2_ITEMPC := cItPedXml
                     Endif
                  Endif
               EndIf

               /*
               SC7->( dbSetOrder(4) )
               If SC7->( dbSeek( xFilial("SC7") + cCodProd + cPedXml) )
                  While !Eof() .AND. Alltrim(cCodProd) == Alltrim(SC7->C7_PRODUTO ).AND. Alltrim(SC7->C7_NUM) == Alltrim(cPedXml)
                     
                     
                     If ascan(aPOSPED,cCodProd+cPedXml+cItPedXml) == 0
                        AADD(aPOSPED,cCodProd+cPedXml+cItPedXml)
                        AADD(aPOSPEDQ,{cCodProd+cPedXml+cItPedXml,(SC7->C7_QUANT-Val( aLotes[ _nLot ]:_QLOTE:TEXT )),Val( aLotes[ _nLot ]:_QLOTE:TEXT )})
                        ZX2->ZX2_PC     := cPedXml
                        ZX2->ZX2_ITEMPC := cItPedXml
                     Else
                        If aPOSPEDQ[ascan(aPOSPED,cCodProd+cPedXml+cItPedXml)][2] > 0
                           ZX2->ZX2_PC     := cPedXml
                           ZX2->ZX2_ITEMPC := cItPedXml
                           aPOSPEDQ[ascan(aPOSPED,cCodProd+cPedXml+cItPedXml)][2] -= Val( aLotes[ _nLot ]:_QLOTE:TEXT )
                        Endif
                     Endif
                     Dbskip()
                  Enddo
               Endif
               */
               ZX2->ZX2_LOTECT := aLotes[ _nLot ]:_NLOTE:TEXT
               ZX2->ZX2_DTVLOT := StoD( StrTran( aLotes[ _nLot ]:_DVAL:TEXT, "-", "" ) )
               ZX2->ZX2_DTFLOT := StoD( StrTran( aLotes[ _nLot ]:_DFAB:TEXT, "-", "" ) )
               ZX2->ZX2_QTDLOT := Val( aLotes[ _nLot ]:_QLOTE:TEXT )
               ZX2->( MsUnLock() )
            Next
         Else
            dbSelectArea("ZX2")
            RecLock("ZX2",.T.)
            ZX2->ZX2_FILIAL := xFilial("ZX2")
            ZX2->ZX2_ITEM   := StrZero( Val( oProd:_NITEM:TEXT ), 4 )
            ZX2->ZX2_COD    := cCodProd
            ZX2->ZX2_CODFOR := cCodPrf
            ZX2->ZX2_DESCF  := Iif( Empty( cCodProd ), aProds[ _nPos, 3 ], SB1->B1_DESC )
            If !Empty( cCodProd ) .And. !Empty( SB1->B1_SEGUM ) .And. SB1->B1_CONV > 0
               ZX2->ZX2_QUANT  := ConvUm( cCodProd, 0, Val( oProd:_PROD:_QTRIB:TEXT  ), 1 )
               ZX2->ZX2_VUNIT  := Round( Val( oProd:_PROD:_VUNCOM:TEXT ) / ConvUm( cCodProd, 0, Val( oProd:_PROD:_QTRIB:TEXT  ), 1 ), TamSX3("ZX2_VUNIT")[2] )
            Else
               ZX2->ZX2_QUANT  := Val( oProd:_PROD:_QTRIB:TEXT  )
               ZX2->ZX2_VUNIT  := Val( oProd:_PROD:_VUNCOM:TEXT )
            EndIf
            ZX2->ZX2_TOTAL  := Val( oProd:_PROD:_VPROD:TEXT  )
            ZX2->ZX2_CF     := oProd:_PROD:_CFOP:TEXT
            ZX2->ZX2_UM     := Iif( Empty( cCodProd ), oProd:_PROD:_UCOM:TEXT, SB1->B1_UM )
            ZX2->ZX2_BASIPI := nBaseIPI
            ZX2->ZX2_VALIPI := nValIPI
            ZX2->ZX2_PERIPI := nPIPI
            ZX2->ZX2_VALII  := nValII
            ZX2->ZX2_BASICM := nBaseICM
            ZX2->ZX2_VALICM := nValICM
            ZX2->ZX2_PERICM := nPICM
            ZX2->ZX2_BICMST := nBaseICMST
            ZX2->ZX2_VICMST := nValICMST
            ZX2->ZX2_PICMST := nPICMST
            ZX2->ZX2_CHVNFE := cChvNfe
            ZX2->ZX2_TES    := cCodTES
            ZX2->ZX2_CST    := cCST
            ZX2->ZX2_NFSORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 2 ], Space( Len( ZX2->ZX2_NFSORI ) ) )
            ZX2->ZX2_SERORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 3 ], Space( Len( ZX2->ZX2_SERORI ) ) )
            ZX2->ZX2_ITMORI := Iif( lCfopRet .And. aItemRet[ _nX ] .And. aScan( aRetRes, {|o| o[1] == _nX } ) > 0, aRetRes[ aScan( aRetRes, {|o| o[1] == _nX } ), 4 ], Space( Len( ZX2->ZX2_ITMORI ) ) )
            If !Empty( cPedXml ) .And. !Empty( cItPedXml )
               SC7->( dbSetOrder(1) )
               If SC7->( dbSeek( xFilial("SC7") + cPedXml + cItPedXml ) )
                  If cCodProd == C7_PRODUTO
                     ZX2->ZX2_PC     := cPedXml
                     ZX2->ZX2_ITEMPC := cItPedXml
                  Endif
               Endif
            EndIf
            ZX2->( MsUnLock() )
         EndIf
      Next
      If lResNfe .And. nRecZX1 > 0
         ZX1->( dbGoTo( nRecZX1 ) )
      EndIf
      // Gravar ZX1
      dbSelectArea("ZX1")
      RecLock("ZX1", !lResNfe)
      ZX1->ZX1_FILIAL := xFilial("ZX1")
      ZX1->ZX1_TPDOC  := "NFE"
      ZX1->ZX1_TIPO   := cTipoNf
      ZX1->ZX1_DOC    := cNf
      ZX1->ZX1_SERIE  := cSerie
      ZX1->ZX1_CLIFOR := aRetEnt[ 1 ][ 1 ]
      ZX1->ZX1_LOJA   := aRetEnt[ 1 ][ 2 ]
      ZX1->ZX1_EMISSA := dDtEmi
      ZX1->ZX1_EST    := cUf
      ZX1->ZX1_ESPECI := "SPED "
      ZX1->ZX1_STATUS := Iif( cCodRet == "101", "9", Iif( lNfOk, "2", Iif( lPnOk, "1", Iif( nItNoPrd > 0, "3", "0" ) ) ) )
      ZX1->ZX1_CHVNFE := cChvNfe
      ZX1->ZX1_XML    := cBuffer
      ZX1->ZX1_DTIMP  := dDataBase
      ZX1->ZX1_XMLAUT := cInfAdic
      ZX1->ZX1_TOTAL  := Iif( Type("oTotal:_ICMSTOT:_VNF") <> "U", Val( oTotal:_ICMSTOT:_VNF:TEXT ), 0 )
      ZX1->( MsUnLock() )
   End Transaction
   // Verifica se valida a inserção de pedido de compra na importação
   If cTipoNf $ "N" .And. cValPed == "I"
      U_SXUF_013()
   EndIf
Return( .T. )
//------------------------------------------------------------------------------------------------------
// Função para inclusão do produto no cadastro SA5 - Produto x Fornecedor ou SA7 - Produto x Cliente
//------------------------------------------------------------------------------------------------------
Static Function SXSF_030( cProdFor, cDescFor, lMenu, cTpNf )
   Local cCodFor   := cProdFor
   Local cNomFor   := cDescFor
   Local cCodPro   := Space( TamSX3("B1_COD")[ 1 ] )
   Local _lRetorno := .F.
   Local aRet      := {}
   Local _nOpca    := 0
   Local _nLin     := 24
   Local cForn     := Iif( lMenu, ZX1->ZX1_CLIFOR, aRetEnt[ 1 ][ 1 ] )
   Local cLoja     := Iif( lMenu, ZX1->ZX1_LOJA  , aRetEnt[ 1 ][ 2 ] )
   Local cTipoNf   := cTpNf
   Local bOk       := { || _nOpca := 1, aRet := SXSF_031( cCodPro, cCodFor, cForn, cLoja, cTipoNf ), _lRetorno := aRet[1].Or.aRet[2], oDlgSA5:End() }
   Local bCancel   := { || cCodPro := "", oDlgSA5:End() }
   Local oGet1
   Local oGet2
   Local oGet3
   Private oGet4
   Private cNomPro := Space( TamSX3("B1_DESC")[ 1 ] )
   Private oDlgSA5
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" inclusao do produto no cadastro SA5 - Produto x Fornecedor ou SA7 - Produto x Cliente")
   Define MsDialog oDlgSA5 Title "Cadastro Produto X "+ Iif( cTipoNf $ "CN", "Fornecedor", "Cliente" ) From 178,181 To 475,695 Pixel
   @011+_nLin,002 TO 064+_nLin,250 LABEL "[ Produto do "+ Iif( cTipoNf $ 'CN', 'Fornecedor', 'Cliente' ) +" ]" Pixel Of oDlgSA5
   @070+_nLin,002 TO 122+_nLin,250 LABEL "[     Nosso Produto     ]" COLOR CLR_BLUE Pixel Of oDlgSA5
   @021+_nLin,006 Say "Codigo do Produto"          Size 060,008 COLOR CLR_BLACK Pixel Of oDlgSA5
   @029+_nLin,006 MsGet oGet1 Var cCodFor When .F. Size 100,009 COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5
   @042+_nLin,006 Say "Descrição do Produto"       Size 070,008 COLOR CLR_BLACK Pixel Of oDlgSA5
   @050+_nLin,006 MsGet oGet2 Var cNomFor When .F. Size 240,009 COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5
   @079+_nLin,006 Say "Código do Produto" Size 060,008 COLOR CLR_BLUE Pixel Of oDlgSA5
   @087+_nLin,006 MsGet oGet3 Var cCodPro Size 100,009 COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5 F3("SB1") Valid( ExistCpo( "SB1", cCodPro ) ) On Change ( cNomPro := Posicione("SB1", 1, xFilial("SB1") + cCodPro, "B1_DESC"), oGet4:Refresh() )
   @100+_nLin,006 Say "Descrição Produto" Size 060,008 COLOR CLR_BLUE Pixel Of oDlgSA5
   @108+_nLin,006 MsGet oGet4 Var cNomPro When .F. Size 240,009 COLOR CLR_BLUE Picture "@!" Pixel Of oDlgSA5
   Activate MsDialog oDlgSA5 On Init ( EnchoiceBar( oDlgSA5, bOk, bCancel,, ) ) Centered Valid _lRetorno
   If _nOpca == 1 .And. aRet[1]
      If cTipoNf $ "CN"
         dbSelectArea("SA5")
         RecLock( "SA5", .T. )
         A5_FILIAL  := xFilial("SA5")
         A5_FORNECE := cForn
         A5_LOJA    := cLoja
         A5_NOMEFOR := Posicione("SA2", 1, xFilial("SA2") + cForn + cLoja, "A2_NREDUZ")
         A5_PRODUTO := cCodPro
         A5_NOMPROD := cNomPro
         A5_CODPRF  := cCodFor
         MsUnLock()
      Else
         dbSelectArea("SA7")
         RecLock( "SA7", .T. )
         A7_FILIAL  := xFilial("SA7")
         A7_CLIENTE := cForn
         A7_LOJA    := cLoja
         A7_PRODUTO := cCodPro
         A7_DESCCLI := cNomPro
         A7_CODCLI  := cCodFor
         MsUnLock()
      EndIf
   EndIf
Return( cCodPro )
//---------------------------------------------------------------------------------------
// Valida o produto selecionado no cadastro do Produto x Fornecedor ou Produto x Cliente
//---------------------------------------------------------------------------------------
Static Function SXSF_031( cCodPro, cProFor, cForn, cLoja, cTipNf )
   Local _lInclui := .T.
   Local _lAltera := .F.
   Local _cCodEnt := ""
   Local _cAlias  := Iif( cTipNf $ "CN", "SA5", "SA7" )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Valida o produto selecionado no cadastro do Produto x Fornecedor ou Produto x Cliente")
   dbSelectArea(_cAlias)
   dbSetOrder(1)
   If !( (_cAlias)->( dbSeek( xFilial(_cAlias) + cForn + cLoja + cCodPro ) ) )
      _lInclui := .T.
   Else
      _lInclui := .F.
      _cCodEnt := Iif( cTipNf $ "CN", SA5->A5_CODPRF, SA7->A7_CODCLI )
      If Empty( _cCodEnt )
         _lAltera := .T.
         RecLock(_cAlias,.F.)
         If cTipNf $ "CN"
            SA5->A5_CODPRF := cProFor
         Else
            SA7->A7_CODCLI := cProFor
         EndIf
         MsUnLock()
         Aviso( "Atenção", "Este produto já foi utilizado para este "+ Iif( cTipNf $ "CN", "fornecedor", "cliente" ) +", mas o código do produto do "+ Iif( cTipNf $ "CN", "fornecedor", "cliente" ) +" estava em branco e foi atualizado.", { "Ok" } )
      ElseIf !Empty( _cCodEnt ) .And. AllTrim( cProFor ) != AllTrim( _cCodEnt )
         Aviso( "Atenção", "Este produto já foi utilizado para este "+ Iif( cTipNf $ "CN", "fornecedor", "cliente" ) +" com o código "+ AllTrim( _cCodEnt ) +".", { "Ok" } )
         _lInclui := .F.
         _lAltera := .F.
      Else
         _lAltera := .T.
      EndIf
   EndIf
Return( { _lInclui, _lAltera } )
//-----------------------------------------------------------------
// Selecionar o cliente ou fornecedor quando cnpj estiver duplicado
//-----------------------------------------------------------------
Static Function SXSF_029( cCNPJ, cAlias, cTpNF )
   Local _lRetorno := .F.
   Local _nOpca    := 0
   Local bOk       := {|| _nOpca:=1, _lRetorno := SXSF_036(), oDlgF:End() }
   Local bCancel   := {|| _nOpca:=0, oDlgF:End() }
   Local _cArqEmp  := ""  //Arquivo temporário com os fornecedores/clientes
   Local _aStruTrb := {}  //Estrutura do temporario
   Local _aBrowse  := {}  //Array do Browse para seleção dos fornecedores/clientes
   Local aRetEnt   := {}  //Array de retorno com o fornecedor/cliente escolhido
   Private lInverte := .F. //Variaveis para o MsSelect
   Private cMarca   := ""  //Variaveis para o MsSelect
   Private oBrwTrb         //Objeto do MsSelect
   Private oDlgF
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Selecionar o cliente ou fornecedor quando cnpj estiver duplicado")
   If cTpNf $ "CN"
      aAdd( _aStruTrb, { "A2_COD" , "C", TamSX3("A2_COD" )[1] } )
      aAdd( _aStruTrb, { "A2_LOJA", "C", TamSX3("A2_LOJA")[1] } )
      aAdd( _aStruTrb, { "A2_NOME", "C", TamSX3("A2_NOME")[1] } )
      aAdd( _aStruTrb, { "A2_OK"  , "C", 02 } )
      aAdd( _aBrowse, { "A2_OK"  , "", ""      } )
      aAdd( _aBrowse, { "A2_COD" , "", "Código"} )
      aAdd( _aBrowse, { "A2_LOJA", "", "Loja  "} )
      aAdd( _aBrowse, { "A2_NOME", "", "Nome  "} )
   Else
      aAdd( _aStruTrb, { "A1_COD" , "C", TamSX3("A1_COD" )[1] } )
      aAdd( _aStruTrb, { "A1_LOJA", "C", TamSX3("A1_LOJA")[1] } )
      aAdd( _aStruTrb, { "A1_NOME", "C", TamSX3("A1_NOME")[1] } )
      aAdd( _aStruTrb, { "A1_OK"  , "C", 02 } )
      aAdd( _aBrowse, { "A1_OK"  , "", ""      } )
      aAdd( _aBrowse, { "A1_COD" , "", "Código"} )
      aAdd( _aBrowse, { "A1_LOJA", "", "Loja  "} )
      aAdd( _aBrowse, { "A1_NOME", "", "Nome  "} )
   EndIf
   If Select("TRBENT") > 0
      TRBENT->( DbCloseArea() )
   Endif
   _cArqEmp := CriaTrab( _aStruTrb )
   dbUseArea( .T., __LocalDriver, _cArqEmp, "TRBENT" )
   While (cAlias)->( !Eof() )
      RecLock("TRBENT",.T.)
      If cTpNf $ "CN"
         TRBENT->A2_OK   := " "
         TRBENT->A2_COD  := (cAlias)->A2_COD
         TRBENT->A2_LOJA := (cAlias)->A2_LOJA
         TRBENT->A2_NOME := (cAlias)->A2_NOME
      Else
         TRBENT->A1_OK   := " "
         TRBENT->A1_COD  := (cAlias)->A1_COD
         TRBENT->A1_LOJA := (cAlias)->A1_LOJA
         TRBENT->A1_NOME := (cAlias)->A1_NOME
      EndIf
      MsUnlock()
      ( cAlias )->( dbSkip() )
   Enddo
   cMarca := GetMark( .F., "TRBENT", Iif( cTpNf $ "CN", "A2_OK", "A1_OK" ) ) // Define a marca para o campo
   cEnt   := Iif( cTpNf $ "CN", "Fornecedor", "Cliente" )
   Define MsDialog oDlgF Title cEnt +" com o mesmo CNPJ: "+ Transform( cCNPJ, PesqPict("SA2","A2_CGC") ) From C(001),C(001) To C(300),C(600) Pixel
   @ 2.5,002 SAY OemToAnsi("Selecione o "+ cEnt +" que deseja utilizar")
   oBrwTrb := MsSelect():New("TRBENT",Iif( cTpNf $ "CN", "A2_OK", "A1_OK" ),"",_aBrowse,@lInverte,@cMarca,{042,001,190,380})
   oBrwTrb:bMark := { || SXSF_035( cMarca ) }
   Eval(oBrwTrb:oBrowse:bGoTop)
   oBrwTrb:oBrowse:Refresh()
   Activate MsDialog oDlgF On Init ( EnchoiceBar( oDlgF, bOk, bCancel,,) ) Centered Valid _lRetorno
   TRBENT->( DbGotop() )
   If _nOpca == 1
      dbSelectArea("TRBENT")
      TRBENT->(dbGoTop())
      Do While TRBENT->( !Eof() )
         If cTpNf $ "CN"
            If !Empty( TRBENT->A2_OK )//se usuario marcou o registro
               aAdd( aRetEnt, { TRBENT->A2_COD, TRBENT->A2_LOJA } )
            EndIf
         Else
            If !Empty( TRBENT->A1_OK )//se usuario marcou o registro
               aAdd( aRetEnt, { TRBENT->A1_COD, TRBENT->A1_LOJA } )
            EndIf
         EndIf
         TRBENT->( DbSkip() )
      EndDo
   Else
      aAdd( aRetEnt, { "", "" } )
   Endif
   If Select("TRBENT") > 0
      DbSelectArea("TRBENT")
      TRBENT->(DbCloseArea())
      Ferase( _cArqEmp + OrdBagExt() )
   Endif
Return( aRetEnt )
//------------------------------------------
// Função que valida o documento fiscal CT-e
//------------------------------------------
Static Function SXSF_028( cCodRet )
   Local cCST     := ""
   Local cTpAmb   := ""
   Local cToma    := ""
   Local cCnpjT   := ""
   Local cCt      := ""
   Local cSerie   := ""
   Local cUf      := ""
   Local cCodEnt  := ""
   Local cLojEnt  := ""
   Local cQuery   := ""
   Local cAlias := ""
   Local cAliZX1 := ""
   Local cTpFrete := ""
   Local cTiposFor := "NC"
   Local cTiposCli := "BD"
   Local cChvLog   := ""
   Local _cNfRef  := "("
   Local nTamSer   := 0
   Local nQtdEnt  := 0
   Local nBaseICM := 0
   Local nValICM  := 0
   Local nPICM    := 0
   Local nBaseICMST := 0
   Local nValICMST  := 0
   Local nPICMST  := 0
   Local nVTPrest := 0
   Local _nNf  := 0
   Local _nF  := 0
   Local nY  := 0
   Local lNfOk    := .F.
   Local lOkEnt   := .F.
   Local lIncEnt   := lCadFImp
   Local lTpCli    := .F.
   Local lTpFor    := .F.
   Local aRetEnt  := {}
   Local aNfRef   := {}
   Local aTipos   := {}
   Local aDadosCli := Array(2)
   Local aDadosFor := Array(2)
   Local aSitTrib  := {"00","20","45","60","90"}
   Local dDtEmi    := CtoD("//")
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" valida o documento fiscal CT-e")
   aDadosCli[1] := CriaVar("A1_COD",.F.)
   aDadosCli[2] := CriaVar("A1_LOJA",.F.)
   aDadosFor[1] := CriaVar("A2_COD",.F.)
   aDadosFor[2] := CriaVar("A2_LOJA",.F.)
   oNF       := _oXml:_CTEPROC:_CTE
   oIdent    := oNF:_INFCTE:_IDE
   oEmitente := oNF:_INFCTE:_EMIT
   oRemet    := Iif( Type("oNF:_INFCTE:_REM") == "U", Nil, oNF:_INFCTE:_REM )
   oIDE      := Iif( Type("oNF:_INFCTE:_IDE") == "U", Nil, oNF:_INFCTE:_IDE )
   oDestino  := Iif( Type("oNF:_INFCTE:_DEST") == "U", Nil, oNF:_INFCTE:_DEST )
   oExped    := Iif( Type("oNF:_INFCTE:_EXPED") == "U", Nil, oNF:_INFCTE:_EXPED )
   oReceb    := Iif( Type("oNF:_INFCTE:_RECEB") == "U", Nil, oNF:_INFCTE:_RECEB )
   oVPrest   := Iif( Type("oNF:_INFCTE:_VPREST") == "U", Nil, oNF:_INFCTE:_VPREST )
   oCompl    := Iif( Type("oNF:_INFCTE:_COMPL") == "U", Nil, oNF:_INFCTE:_COMPL )
   oImposto  := Iif( Type("oNF:_INFCTE:_IMP") == "U", Nil, oNF:_INFCTE:_IMP )
   oInfNorma := Iif( Type("oNF:_INFCTE:_INFCTENORM") == "U", Nil, oNF:_INFCTE:_INFCTENORM )
   oInfCompl := Iif( Type("oNF:_INFCTE:_INFCTECOMP") == "U", Nil, oNF:_INFCTE:_INFCTECOMP ) // Jean Rehermann - 28/08/2019 - Relação de CT-e complementados
   oNfRef    := Iif( Type("oInfNorma:_INFDOC:_INFNFE") == "U", Nil, oInfNorma:_INFDOC:_INFNFE ) // Jean Rehermann - 28/08/2019 - Relação de documentos referenciados
   oProtNfe  := _oXml:_CTEPROC:_PROTCTE:_INFPROT
   cChvLog   := oProtNfe:_CHCTE:TEXT
   cUf       := Iif( Type("oEmitente:_ENDEREMIT:_UF") == "U", " ", oEmitente:_ENDEREMIT:_UF:TEXT )
   // Jorge Alberto - 19/06/2019 - Item 1 - Alterada a variavel oNfRef para oInfCompl, na linha abaixo
   aNfRef := Iif( oInfCompl == Nil, {}, Iif( ValType( oInfCompl ) == "O", {oInfCompl}, oInfCompl ) ) // CTEs complementados
   // Jean Rehermann - 28/08/2019 - Documentos fiscais referenciados no CT-e (notas fiscais)
   aNfeRef := Iif( oNfRef == Nil, {}, Iif( ValType( oNfRef ) == "O", {oNfRef}, oNfRef ) ) // Notas Referenciadas
   // Jorge Alberto - 19/06/2019 - Item 1 - Incluida a validação se o Tipo de Nota é Complementar ( tag TpCte = 1 )
   If Type("oNF:_INFCTE:_IDE") <> "U"
      If ( oIDE:_TPCTE:TEXT == "1" .And. Len( aNfRef ) <= 0 )
         cLog += cChvLog + " | Nenhum documento referenciado no frete" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   dDtEmi  := StoD( StrTran( Left( oIdent:_DHEMI:TEXT, 10 ), "-", "" ) )
   cTpAmb  := oIdent:_TPAMB:TEXT
   cToma   := Iif( Type("oIdent:_TOMA3") == "U", Iif( Type("oIdent:_TOMA4") == "U", "", oIdent:_TOMA4:_TOMA:TEXT ), oIdent:_TOMA3:_TOMA:TEXT )
   // Verificar se a nota foi emitida em ambiente de produção na Sefaz
   If cTpAmb == "2"
      cLog += cChvLog + " | Documento emitido em ambiente de homologação" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Procuro pela chave da cte no sistema para ver se foi importada anteriormente
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
   cQuery += " WHERE F1_CHVNFE  = '"+ oProtNfe:_CHCTE:TEXT +"'"
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   If cQtdNF > 0
      lNfOk := .T.
   EndIf
   // Também pesquiso pela chave na tabela de XML
   cQuery := "SELECT COUNT(*) AS TOT "
   cQuery +=  " FROM " + RetSqlName("ZX1") + " "
   cQuery += " WHERE ZX1_CHVNFE  = '"+ oProtNfe:_CHCTE:TEXT +"' "
   cQuery +=   " AND ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
   // Jorge Alberto - Solutio - 25/06/2019 - Validar se o registro já foi processado, pois no download do arquivo já é criado o registro porem sem o TPDOC
   cQuery +=   " AND ZX1_TPDOC = 'CTE' "
   cQuery +=   " AND ZX1_STATUS <> ' ' "
   cQuery +=   " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   If cQtdNF > 0
      cLog += cChvLog + " | CTE já importado" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verificar se conseguiu identificar o tomador
   If Empty( cToma )
      cLog += cChvLog + " | Não consegui identificar o tomador do frete (1)" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Define qual entidade é o tomador ( 0-Remetente, 1-Expedidor, 2-Recebedor, 3-Destinatário ou 4-Outros )
   If cToma == "0"
      oToma := oRemet
   ElseIf cToma == "1"
      oToma := oExped
   ElseIf cToma == "2"
      oToma := oReceb
   ElseIf cToma == "3"
      oToma := oDestino
   ElseIf cToma == "4"
      oToma := Iif( Type("oIdent:_TOMA4") == "U", Nil, oIdent:_TOMA4 )
   EndIf
   // Verificar se conseguiu identificar o tomador
   If oToma == Nil
      cLog += cChvLog + " | Não consegui identificar o tomador do frete (2)" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   cCnpjT := AllTrim( Iif( Type("oToma:_CNPJ") == "U", Iif( Type("oToma:_CPF") == "U", "", oToma:_CPF:TEXT ), oToma:_CNPJ:TEXT ) )
   If Empty( cCnpjT )
      cLog += cChvLog + " | Não consegui identificar o CNPJ do tomador do frete (1)" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verificar o CNPJ do tomador
   dbSelectArea("SM0")
   If SM0->M0_CGC != cCnpjT
      ZX1->( dbSetOrder(1) )
      If ( ZX1->( dbSeek( xFilial("ZX1") + cChvLog ) ) )
         ZX1->( RecLock("ZX1", .F.) )
         ZX1->( dbDelete() )
         ZX1->( MsUnLock() )
      EndIf
      cLog += cChvLog + " | Tomador diferente de "+ SM0->M0_CGC + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verifica a tag do CNPJ Emissor
   If Type("oEmitente:_CNPJ:TEXT") == "U"
      cLog += cChvLog + " | Tag do CNPJ do emitente não encontrada" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   // Verificar se existe o fornecedor do emitente cadastrado, através do CNPJ.
   cQuery := "SELECT A2_COD, A2_LOJA, A2_NOME FROM "+ RetSqlName("SA2") +" WHERE A2_CGC = '"+ oEmitente:_CNPJ:TEXT +"' AND D_E_L_E_T_ = ' ' "
   aAreaTmp := GetArea()
   dbSelectArea("SA2")
   If SA2->( FieldPos("A2_MSBLQL") ) > 0
      cQuery +=" AND A2_MSBLQL <> '1'"
   EndIf
   RestArea( aAreaTmp )
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   While !(cAlias)->( Eof() )
      nQtdEnt++
      (cAlias)->( dbSkip() )
   End
   (cAlias)->( dbGoTop() )
   If nQtdEnt == 0
      If lIncEnt
         lOkEnt := SXSF_038("F")
         If !lOkEnt
            (cAlias)->( dbCloseArea() )
            cLog += cChvLog + " | Transportadora não cadastrada" + CHR(13) + CHR(10)
            Return( .F. )
         EndIf
      Else
         (cAlias)->( dbCloseArea() )
         cLog += cChvLog + " | Transportadora não cadastrada" + CHR(13) + CHR(10)
         Return( .F. )
      Endif
   EndIf
   // Caso tenha mesmo CNPJ mais de uma vez no cadastro, selecionar qual fornecedor
   If nQtdEnt > 1
      aRetEnt := SXSF_029( oEmitente:_CNPJ:TEXT, cAlias, "C" )
   Else
      (cAlias)->( dbCloseArea() )
      dbSelectArea("SA2")
      dbSetOrder(3)
      If dbSeek( xFilial("SA2") + oEmitente:_CNPJ:TEXT )
         aRetEnt := { { A2_COD, A2_LOJA } }
      Else
         cLog += cChvLog + " | Transportadora não encontrada (1)" + CHR(13) + CHR(10)
         Return( .F. )
      EndIf
   EndIf
   // Verifica se existe algum valor no array
   If Empty( aRetEnt[ 1 ][ 1 ] )
      cLog += cChvLog + " | Transportadora não encontrada (2)" + CHR(13) + CHR(10)
      Return( .F. )
   EndIf
   If Select( cAlias ) > 0
      (cAlias)->( DbCloseArea() )
   EndIf
   // Verificar se o cte já consta cadastrado no sistema
   If Type("oIdent:_NCT") == "O"
      cCt := StrZero( Val( oIdent:_NCT:TEXT ), TamSx3("F1_DOC")[ 1 ] )
   EndIf
   If Type("oIdent:_SERIE") == "O"
      nTamSer := TamSx3("F1_SERIE")[ 1 ]
      cSerie  := Right( Replicate( "0", nTamSer ) + AllTrim( oIdent:_SERIE:TEXT ), nTamSer )//PadR( AllTrim( oIdent:_SERIE:TEXT ), TamSx3("F1_SERIE")[ 1 ] )
   EndIf
   // Pesquisa na tabela de notas de entrada
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("SF1")
   cQuery += " WHERE F1_FILIAL  = '"+ xFilial("SF1") +"'"
   cQuery += " AND F1_DOC       = '"+ cCt +"'"
   cQuery += " AND F1_SERIE     = '"+ cSerie +"'"
   cQuery += " AND F1_FORNECE   = '"+ aRetEnt[ 1 ][ 1 ] +"'"
   cQuery += " AND F1_LOJA      = '"+ aRetEnt[ 1 ][ 2 ] +"'"
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   If cQtdNF > 0
      lNfOk := .T.
   EndIf
   // Pesquisa na tabela de XML
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"'"
   cQuery += " AND ZX1_DOC      = '"+ cCt +"'"
   cQuery += " AND ZX1_SERIE    = '"+ cSerie +"'"
   cQuery += " AND ZX1_CLIFOR   = '"+ aRetEnt[ 1 ][ 1 ] +"'"
   cQuery += " AND ZX1_LOJA     = '"+ aRetEnt[ 1 ][ 2 ] +"'"
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   cQtdNF := (cAlias)->TOT
   (cAlias)->( DbCloseArea() )
   If cQtdNF > 0
      lNfOk := .T.
   EndIf
   // Verificar o CNPJ do remetente das notas
   cCnpjR := AllTrim( Iif( Type("oRemet:_CNPJ") == "U", Iif( Type("oRemet:_CPF") == "U", "", oRemet:_CPF:TEXT ), oRemet:_CNPJ:TEXT ) )
   // Preciso verificar se o remetente é a própria empresa para saber o tipo de frete
   // Se sim, significa que as notas contidas no conhecimento sao notas de saida (venda, devolucao de compras ou devolucao de remessa para beneficiamento)
   // Se nao, significa que as notas contidas no conhecimento sao notas de entrada (notas de compra, devolucao de vendas ou remessa para beneficiamento)
   If AllTrim(SM0->M0_CGC) == (cCnpjR)
      // CNPJ do destinatário
      cCnpjX := AllTrim( Iif( Type("oDestino:_CNPJ") == "U", Iif( Type("oDestino:_CPF") == "U", "", oDestino:_CPF:TEXT ), oDestino:_CNPJ:TEXT ) )
      cTpFrete := "F" // Faturamento (frete sobre saídas)
      // Armazena a nota fiscal referenciada quando a nota for de venda
      If Len( aNfeRef ) > 0
         For _nNf := 1 To Len( aNfeRef )
            RecLock("ZX3",.T.)
            ZX3->ZX3_FILIAL := xFilial("ZX3")
            ZX3->ZX3_TIPO   := "NFE"
            ZX3->ZX3_SERIE  := SubStr( aNfeRef[ _nNf ]:_CHAVE:TEXT, 23, 03 )
            ZX3->ZX3_DOC    := SubStr( aNfeRef[ _nNf ]:_CHAVE:TEXT, 26, 09 )
            ZX3->ZX3_CNPJ   := SubStr( aNfeRef[ _nNf ]:_CHAVE:TEXT, 07, 14 )
            ZX3->ZX3_CHAVE  := oProtNfe:_CHCTE:TEXT
            ZX3->ZX3_CHVREF := aNfeRef[ _nNf ]:_CHAVE:TEXT
            ZX3->( MsUnLock() )
         Next
      EndIf
      // Armazena o CT-e referenciado quando CT-e é do tipo complementar
      If Len( aNfRef ) > 0
         For _nNf := 1 To Len( aNfRef )
            RecLock("ZX3",.T.)
            ZX3->ZX3_FILIAL := xFilial("ZX3")
            ZX3->ZX3_TIPO   := "CTE"
            ZX3->ZX3_SERIE  := SubStr( aNfRef[ _nNf ]:_CHCTE:TEXT, 23, 03 )
            ZX3->ZX3_DOC    := SubStr( aNfRef[ _nNf ]:_CHCTE:TEXT, 26, 09 )
            ZX3->ZX3_CNPJ   := SubStr( aNfRef[ _nNf ]:_CHCTE:TEXT, 07, 14 )
            ZX3->ZX3_CHAVE  := oProtNfe:_CHCTE:TEXT
            ZX3->ZX3_CHVREF := aNfRef[ _nNf ]:_CHCTE:TEXT
            ZX3->( MsUnLock() )
         Next
      EndIf
   Else
      // CNPJ do remetente
      cCnpjX := cCnpjR
      cTpFrete := "C" // Compras (frete sobre entradas)
      // Idenficar se o destinatário é fornecedor ou cliente
      SA1->( dbSetOrder(3) )
      If SA1->( dbSeek( xFilial("SA1") + cCnpjX ) )
         aDadosCli[1] := SA1->A1_COD
         aDadosCli[2] := SA1->A1_LOJA
      EndIf
      SA2->( dbSetOrder(3) )
      If SA2->( dbSeek( xFilial("SA2") + cCnpjX ) )
         aDadosFor[1] := SA2->A2_COD
         aDadosFor[2] := SA2->A2_LOJA
      EndIf
      If Empty( aDadosCli[1] ) .And. !Empty( aDadosFor[1] )
         cCodEnt := aDadosFor[1]
         cLojEnt := aDadosFor[2]
      ElseIf !Empty( aDadosCli[1] ) .And. Empty( aDadosFor[1] )
         cCodEnt := aDadosCli[1]
         cLojEnt := aDadosCli[2]
      ElseIf !Empty( aDadosCli[1] ) .And. !Empty( aDadosFor[1] )
         If Len( aNfeRef ) > 0
            // Verificar as notas de entrada pois tem tanto fornecedor quanto cliente com o CNPJ do remetente
            For _nF := 1 To Len( aNfeRef )
               _cNfRef += "'"+ aNfeRef[ _nF ]:_CHAVE:TEXT +"',"
            Next
            _cNfRef := Left( _cNfRef, Len( _cNfRef ) - 1 ) + ")"
            cQuery := "SELECT F1_TIPO "
            cQuery +=  " FROM "+ RetSqlName("SF1") + " "
            cQuery += " WHERE F1_CHVNFE IN "+ _cNfRef + " "
            cQuery +=   " AND F1_FILIAL = '"+ xFilial("SF1") +"' "
            cQuery +=   " AND D_E_L_E_T_ <> '*' "
            cQuery += " GROUP BY F1_TIPO "
            TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
            (cAlias)->( dbGotop() )
            While !(cAlias)->( Eof() )
               aAdd( aTipos, F1_TIPO ) // Todos os tipos das notas referenciadas
               (cAlias)->( dbSkip() )
            End
            (cAlias)->( dbCloseArea() )
         Else
            aTipos := {}
         EndIf
         If Len( aTipos ) == 0
            cLog += cChvLog + " | Problema em determinar o tipo da nota referenciada" + CHR(13) + CHR(10)
            cCodEnt := ""
            cLojEnt := ""
         ElseIf Len( aTipos ) == 1
            If aTipos[1] $ cTiposFor // "NC"
               cCodEnt := aDadosFor[1]
               cLojEnt := aDadosFor[2]
            ElseIf aTipos[1] $ cTiposCli // "BD"
               cCodEnt := aDadosCli[1]
               cLojEnt := aDadosCli[2]
            EndIf
         ElseIf Len( aTipos ) > 1
            For _nF := 1 To Len( aTipos )
               If aTipos[_nF] $ cTiposFor // "NC"
                  lTpFor :=.T.
               ElseIf aTipos[_nF] $ cTiposCli // "BD"
                  lTpCli :=.T.
               EndIf
            Next
            If lTpCli .And. !lTpFor
               cCodEnt := aDadosCli[1]
               cLojEnt := aDadosCli[2]
            ElseIf !lTpCli .And. lTpFor
               cCodEnt := aDadosFor[1]
               cLojEnt := aDadosFor[2]
            ElseIf (!lTpCli .And. !lTpFor) .Or. (lTpCli .And. lTpFor)
               cLog += cChvLog + " | Problema em determinar o tipo da nota referenciada" + CHR(13) + CHR(10)
               cCodEnt := ""
               cLojEnt := ""
            EndIf
         EndIf
      Endif
   EndIf
   // Gravar ZX1
   Begin Transaction
      // Jorge Alberto - Solutio - 25/06/2019 - Se não existir registro com a chave, vai criar um novo
      cQuery := "SELECT R_E_C_N_O_ AS REGZX1 "
      cQuery +=  " FROM " + RetSqlName("ZX1") + " "
      cQuery += " WHERE ZX1_CHVNFE  = '"+ oProtNfe:_CHCTE:TEXT +"' "
      cQuery +=   " AND ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
      cQuery +=   " AND D_E_L_E_T_ = ' ' "
      TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
      If (cAliZX1)->( EOF() )
         dbSelectArea("ZX1")
         RecLock("ZX1",.T.)
         ZX1->ZX1_FILIAL := xFilial("ZX1")
         ZX1->ZX1_TPDOC  := "CTE"
         ZX1->ZX1_TIPO   := Iif( cTpFrete == "F", "N", "C" )
         ZX1->ZX1_DOC    := cCt
         ZX1->ZX1_SERIE  := cSerie
         ZX1->ZX1_CLIFOR := aRetEnt[ 1 ][ 1 ]
         ZX1->ZX1_LOJA   := aRetEnt[ 1 ][ 2 ]
         ZX1->ZX1_EMISSA := dDtEmi
         ZX1->ZX1_EST    := cUf
         ZX1->ZX1_ESPECI := "CTE  "
         ZX1->ZX1_STATUS := Iif( cCodRet == "101", "9", Iif( lNfOk, "2", "0" ) )
         ZX1->ZX1_CHVNFE := oProtNfe:_CHCTE:TEXT
         ZX1->ZX1_XML    := cBuffer
         ZX1->ZX1_CGCREM := cCnpjX
         ZX1->ZX1_TPFRET := cTpFrete
         ZX1->ZX1_CODENT := cCodEnt // Entidade é o fornecedor ou cliente destinatário do frete
         ZX1->ZX1_LOJENT := cLojEnt // É o código e loja que será utilizado no filtro do execauto da rotina de conhecimento de frete
         ZX1->ZX1_DTIMP  := dDataBase
         ZX1->ZX1_TOTAL  := Iif( Type("OVPREST:_VTPREST") <> "U", Val( OVPREST:_VTPREST:TEXT ), 0 )
         ZX1->( MsUnLock() )
      Else
         While (cAliZX1)->( !EOF() )
            ZX1->( DbGoTo( (cAliZX1)->REGZX1 ) )
            RecLock("ZX1",.F.)
            ZX1->ZX1_TIPO   := Iif( cTpFrete == "F", "N", "C" )
            ZX1->ZX1_DOC    := cCt
            ZX1->ZX1_SERIE  := cSerie
            ZX1->ZX1_CLIFOR := aRetEnt[ 1 ][ 1 ]
            ZX1->ZX1_LOJA   := aRetEnt[ 1 ][ 2 ]
            ZX1->ZX1_EMISSA := dDtEmi
            ZX1->ZX1_EST    := cUf
            ZX1->ZX1_ESPECI := "CTE  "
            ZX1->ZX1_STATUS := Iif( cCodRet == "101", "9", Iif( lNfOk, "2", "0" ) )
            ZX1->ZX1_XML    := cBuffer
            ZX1->ZX1_CGCREM := cCnpjX
            ZX1->ZX1_TPFRET := cTpFrete
            ZX1->ZX1_CODENT := cCodEnt // Entidade é o fornecedor ou cliente destinatário do frete
            ZX1->ZX1_LOJENT := cLojEnt // É o código e loja que será utilizado no filtro do execauto da rotina de conhecimento de frete
            ZX1->ZX1_DTIMP  := dDataBase
            ZX1->( MsUnLock() )
            (cAliZX1)->( DbSkip() )
         EndDo
      EndIf
      If Type('oNf:_INFCTE:_IMP:_ICMS') == 'O'
         // Verifica em todas as situações tributárias
         For nY := 1 To Len( aSitTrib )
            If &("Type('oNf:_INFCTE:_IMP:_ICMS:_ICMS'+ aSitTrib[ nY ] ) == 'O'") // Verifica a tag de cada situação tributária
               cCST := "0"+ &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_CST:TEXT")
               If &("Type('oNf:_INFCTE:_IMP:_ICMS:_ICMS'+ aSitTrib[ nY ] +':_VBC') == 'O'") // Verifica se tem a tag da base de cálculo do ICMS
                  nBaseICM := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBC:TEXT") )
                  nValICM  := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VICMS:TEXT") )
                  nPICM    := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMS:TEXT") )
               EndIf
               If &("Type('oNf:_INFCTE:_IMP:_ICMS:_ICMS'+ aSitTrib[ nY ] +':_VBCSTRET') == 'O'") // Verifica se tem a tag da base de cálculo do ICMS ST
                  nBaseICMST := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VBCSTRET:TEXT") )
                  nValICMST  := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_VICMSSTRET:TEXT") )
                  nPICMST    := Val( &("oNf:_INFCTE:_IMP:_ICMS:_ICMS"+ aSitTrib[ nY ] +":_PICMSSTRET:TEXT") )
               EndIf
            EndIf
         Next nY
      EndIf
      nVTPrest := IIF( Type("oNf:_INFCTE:_VPREST:_VTPREST")=='O', Val( oNf:_INFCTE:_VPREST:_VTPREST:TEXT ), 0 )
      dbSelectArea("ZX2")
      RecLock("ZX2",.T.)
      ZX2->ZX2_FILIAL := xFilial("ZX2")
      ZX2->ZX2_ITEM   := StrZero( 1, 4 )
      ZX2->ZX2_COD    := Iif( cTpFrete == "F", cPrdFrtV, "" )
      ZX2->ZX2_DESCF  := Iif( cTpFrete == "F", Posicione("SB1",1,xFilial("SB1")+cPrdFrtV,"B1_DESC"), "" )
      ZX2->ZX2_QUANT  := Iif( cTpFrete == "F", 1, 0 )
      ZX2->ZX2_VUNIT  := nVTPrest
      ZX2->ZX2_TOTAL  := nVTPrest
      ZX2->ZX2_CF     := Posicione( "SF4", 1, xFilial("SF4") + Iif( cTpFrete == "F", cTesFrtV, cTesFrtC ), "F4_CF" )
      ZX2->ZX2_UM     := Iif( cTpFrete == "F", Posicione("SB1",1,xFilial("SB1")+cPrdFrtV,"B1_UM"), "" )
      ZX2->ZX2_CHVNFE := oProtNfe:_CHCTE:TEXT
      ZX2->ZX2_BASICM := nBaseICM
      ZX2->ZX2_VALICM := nValICM
      ZX2->ZX2_PERICM := nPICM
      ZX2->ZX2_BICMST := nBaseICMST
      ZX2->ZX2_VICMST := nValICMST
      ZX2->ZX2_PICMST := nPICMST
      ZX2->ZX2_CST    := cCST
      ZX2->ZX2_TES    := Iif( cTpFrete == "F", cTesFrtV, cTesFrtC )
      ZX2->( MsUnLock() )
   End Transaction
Return( .T. )
//-----------------------------------------------
// Função que baixa arquivos xml anexos em e-mail
//-----------------------------------------------
Static Function SXSF_024()
   Local oMail    := TMailManager():New()
   Local nConn    := 0
   Local nStat    := 0
   Local nQtMsg   := 0
   Local nMess    := 0
   Local nResul   := 0
   Local nAtach   := 0
   Local nDelay   := 0
   Local nNOK     := 0
   Local nOK      := 0
   Local cRet     := ""
   Local lFld     := .F.
   Local lSave    := .F.
   Local lDelMsg  := .T.
   Local aAttInfo := {}
   Local aConfigs := U_SXUF_007() // Retorna as configurações de e-mail
   Local lAutCon  := aConfigs[10] == "S"
   Local lSSLCon  := aConfigs[11] == "S"
   Local lTLSCon  := aConfigs[12] == "S"
   Local cServerE := PadR( aConfigs[06], 60 )
   Local cServerS := PadR( aConfigs[08], 60 )
   Local cConta   := PadR( aConfigs[03], 60 )
   Local cSenha   := PadR( aConfigs[04], 25 )
   Local cProt    := PadR( aConfigs[02], 04 )
   Local cPortaE  := PadR( aConfigs[07], 05 )
   Local cPortaS  := PadR( aConfigs[09], 05 )
   Local cFolder  := PadR( aConfigs[05], 20 )
   Local cRPath   := GetSrvProfString( "RootPath", "" )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" baixa arquivos xml anexos em e-mail")
   oProcReg:SetRegua1(5)
   If Right( cRPath, 1 ) <> '\'
      If Left( cWorkDir, 1 ) != '\'
         cRPath += '\'
      EndIf
   Endif
   cRPath += cWorkDir + AllTrim(SM0->M0_CGC) + "\" // Diretório root do Protheus + Diretório de trabalho do XML
   // Segurança SSl e TLS
   If lSSLCon .And. lTLSCon
      oMail:SetUseSSL( lSSLCon )
      oMail:SetUseTLS( lTLSCon )
   EndIf
   oProcReg:IncRegua1("Inicializando objeto de e-mail...")
   // Inicialização do objeto
   nStat := oMail:Init( AllTrim( cServerE ), AllTrim( cServerS ), AllTrim( cConta ), AllTrim( cSenha ), Val( cPortaE ), Val( cPortaS ) )
   If nStat > 0
      cRet := 'Problema na inicialização'
   EndIf
   If Empty( cRet )
      // TimeOut
      If cProt == 'SMTP'
         nDelay := oMail:GetSMTPTimeOut()
         nDelay := Iif( nDelay != 0, nDelay, 60 )
         oMail:SetSMTPTimeout( nDelay )
      Else
         nDelay := oMail:GetPOPTimeOut()
         nDelay := Iif( nDelay != 0, nDelay, 60 )
         oMail:SetPOPTimeout( nDelay )
      EndIf
      oProcReg:IncRegua1("Conectando...")
      // Conectar ao e-mail
      If cProt == 'POP'
         nConn := oMail:POPConnect()
      ElseIf cProt == 'MAPI' .Or. cProt == 'IMAP'
         nConn := oMail:IMAPConnect()
      ElseIf cProt == 'SMTP'
         nConn := oMail:SmtpConnect()
      EndIf
      If nConn == 0
         // Autenticação
         oProcReg:IncRegua1("Autenticando...")
         If lAutCon .And. cProt == 'SMTP'
            nStat := oMail:SMTPAuth( AllTrim( cConta ), AllTrim( cSenha ) )
            If nStat > 0
               cRet := 'Problema na autenticação'
            EndIf
         EndIf
         // Localização de pasta remota
         If cProt == 'IMAP' .And. Empty( cRet ) .And. nStat == 0 .And. !Empty( cFolder )
            lFld := oMail:ChangeFolder( AllTrim( cFolder ) )
            If !lFld
               cRet := 'Erro pasta remota'
            EndIf
         EndIf
         If Empty( cRet )
            oProcReg:IncRegua1("Processando mensagens de e-mail...")
            //Conta quantas mensagens há no servidor
            oMail:GetNumMsgs(@nQtMsg)
            IF ( nQtMsg > 0 )
               oProcReg:SetRegua2(nQtMsg)
               oMessage := TMailMessage():New()
               //Verifica todas mensagens no servidor
               For nMess := 1 To nQtMsg
                  oMessage:Clear()
                  lDelMsg := .T.
                  nResul := oMessage:Receive( oMail, nMess )
                  If ( nResul == 0 ) //Recebido com sucesso
                     oProcReg:IncRegua2("Processando mensagem "+ cValToChar(nMess) +" de "+ cValToChar(nQtMsg) +" com "+ cValToChar(oMessage:getAttachCount()) +" anexos...")
                     //Verifica todos anexos da mensagem
                     For nAtach := 1 To oMessage:getAttachCount()
                        aAttInfo := oMessage:getAttachInfo( nAtach )
                        If aAttInfo != Nil .And. ValType( aAttInfo ) == "A" .And. Len( aAttInfo ) > 0 .And. ".XML" $ Upper( aAttInfo[ 1 ] )
                           If !File( cRPath + aAttInfo[ 1 ] )
                              lSave := oMessage:SaveAttach( nAtach, cRPath + aAttInfo[ 1 ] )
                              If !lSave
                                 nNOK++
                                 lDelMsg := .F.
                              Else
                                 nOK++
                              EndIf
                           Else
                              nNOK++
                           EndIf
                        EndIf
                     Next
                     oMessage:SetConfirmRead(.T.)
                     // Deleta mensagem
                     If lDelMsg
                        //oMail:DeleteMsg( nMess )
                     EndIf
                  EndIf
               Next
            EndIf
         Else
            MsgAlert( cRet )
         EndIf
      Else
         cRet := 'Houve um problema ao tentar baixar do e-mail: '+ Alltrim( oMail:GetErrorString( nConn ) )
         MsgAlert( cRet )
      EndIf
   Else
      MsgAlert( cRet )
   EndIf
   oProcReg:IncRegua1("Desconectando da conta de e-mail...")
   // Desconexão do e-mail
   If cProt == 'IMAP'
      oMail:IMAPDisconnect()
   ElseIf cProt == 'POP '
      oMail:POPDisconnect()
   ElseIf cProt == 'MAPI'
      oMail:SMTPDisconnect()
   ElseIf cProt == 'SMTP'
      oMail:SMTPDisconnect()
   EndIf
Return()
//--------------------------------------------------------
// Função que retorna o objeto xml do conteúdo do arquivo
//--------------------------------------------------------
Static Function SXSF_025( cXMLPath )
   Local _cErr     := ""
   Local _cWrn     := ""
   Local nHandle   := 0
   Local nTamArq   := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" retorna o objeto xml do conteudo do arquivo")
   nHandle := fOpen( cXMLPath, FO_READ + FO_COMPAT,,.T. )
   If ( fError() == 0 )
      FSEEK( nHandle, 0, 0 )
      nTamArq := FSEEK( nHandle, 0, FS_END )
      FSEEK( nHandle, 0, 0 )
      cBuffer := Space( nTamArq )
      FREAD( nHandle, @cBuffer, nTamArq )
      fClose( nHandle )
      // SULLAB - Tratamento para xml de importação recebidas do desembaraço fora do padrão SEFAZ
      If At('<idDest>3</idDest>', cBuffer ) > 0 .And. At('<nfeProc', cBuffer ) == 0
         cBuffer := StrTran( cBuffer, '<NFe ', '<nfeProc versao="4.00" xmlns="http://www.portalfiscal.inf.br/nfe"><NFe ' )
         cBuffer := StrTran( cBuffer, '</NFe>', '</NFe></nfeProc>' )
      EndIf
      _oXml := XmlParser( cBuffer, "_", @_cErr, @_cWrn ) // Crio o objeto XML
   EndIf
Return( { _cErr, _cWrn } )
//--------------------------------------------
// Função que cria a interface de visualização
//--------------------------------------------
User Function SXUF_010( cAlias, nReg, nOpcx )
   Local oDlg
   Private aHeader := {}
   Private aCols   := {}
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Funcao que cria a interface de visualizacao")
   SetKey( VK_F11, { || SXSF_049(ZX1->ZX1_CHVNFE) } )
   FillGetDados(nOpcx,"ZX2",1,,,,{"ZX2_FILIAL","ZX2_CHVNFE"},,,,{|| SXSF_032() },.F.,,,,,,)
   aSize := MsAdvSize()
   aObjects := {}
   AAdd( aObjects, { 100, 050, .t., .t. } )
   AAdd( aObjects, { 100, 050, .t., .t. } )
   aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
   aPosObj := MsObjSize( aInfo, aObjects )
   DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
   EnChoice( cAlias, nReg, nOpcx, , , , , aPosObj[1],,3,,,,,,,,,,)
   MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,,,"",,,,,,,,,,,)
   oDlg:lMaximized := .T.
   ACTIVATE MSDIALOG oDlg On INIT SXSF_033( oDlg,{||oDlg:End()},{||oDlg:End()},nOpcx)
   SetKey( VK_F11, Nil )
Return( nOpcx )
//--------------------------------------------------------------------
// Monta o array aCols com os itens na visualização e exclusão de NFE
//--------------------------------------------------------------------
Static Function SXSF_032()
   Local _nI    := 0
   Local nUsado := Len( aHeader )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Monta o array aCols com os itens na visualizacao e exclusao de NFE")
   aCols := {}
   dbSelectArea("ZX2")
   dbSetOrder(1)
   dbSeek( xFilial("ZX2") + ZX1->ZX1_CHVNFE )
   While !ZX2->( Eof() ) .And. ZX2->ZX2_FILIAL + ZX2->ZX2_CHVNFE == xFilial("ZX2") + ZX1->ZX1_CHVNFE
      aAdd( aCols, Array( nUsado + 1 ) )
      For _ni := 1 to nUsado - 3
         If AllTrim( aHeader[ _ni, 2 ] ) == "ZX2_OPER"
            aCols[ Len( aCols ), _ni ] := Space(2)
         Else
            aCols[ Len( aCols ), _ni ] := FieldGet( FieldPos( aHeader[ _ni, 2 ] ) )
         EndIf
      Next
      aCols[ Len( aCols ) ][ nUsado - 1 ] := "ZX2"
      aCols[ Len( aCols ) ][ nUsado     ] := ZX2->( Recno() )
      aCols[ Len( aCols ) ][ nUsado + 1 ] := .F.
      ZX2->( dbSkip() )
   End
Return
//---------------------------------------
// Cria opções no menu Ações Relacionadas
//---------------------------------------
Static Function SXSF_033( oDlg, bOk, bCancel, nOpc )
   Local aButtons   := {}
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Cria opcoes no menu Acoes Relacionadas")
   ///*
   //If nOpc == 1
   //AAdd( aButtons, { "S4WB004N", { || ZeraTudo() }, "&Zerar", "ZERAR TELA" } )
   //EndIf
   //*/
Return( EnchoiceBar( oDlg, bOK, bcancel,, aButtons ) )
//-------------------------------------
// Classificação de documento fiscal
//-------------------------------------
               
Static Function PARCTE
Local aRet := {}

If !Pergunte("CTEPAR")
   Aviso("Atenção","Para processamento em lote dos CTE e necessario confirmar os parametros.",{"Ok"},1)
   While !Pergunte("CTEPAR")
      Aviso("Atenção","Para processamento em lote dos CTE e necessario confirmar os parametros.",{"Ok"},1)
   Enddo
   While Alltrim(MV_PAR01) == "" .OR. Alltrim(DTOS(MV_PAR02)) == "" .OR. IIF(MV_PAR03==1,MV_PAR04 == "" .OR. MV_PAR05 == 0,.F.)
      Aviso("Atenção","Ha parametros invalidos.",{"Ok"},1)
      While !Pergunte("CTEPAR")
         Aviso("Atenção","Para processamento em lote dos CTE e necessario confirmar os parametros.",{"Ok"},1)
      Enddo
   Enddo
Else
   While Alltrim(MV_PAR01) == "" .OR. Alltrim(DTOS(MV_PAR02)) == "" .OR. IIF(MV_PAR03==1,MV_PAR04 == "" .OR. MV_PAR05 == 0,.F.)
      Aviso("Atenção","Ha parametros invalidos.",{"Ok"},1)
      While !Pergunte("CTEPAR")
         Aviso("Atenção","Para processamento em lote dos CTE e necessario confirmar os parametros.",{"Ok"},1)
      Enddo
   Enddo
Endif

If Aviso("Atenção","Deseja confirma o processamento em lote dos CTE com os parametros informados",{"Sim","Nao"},2)==1
   AADD(aRet,{MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06})
Else
   AADD(aRet,{"",DATE(),0,"",0,""})
Endif
Return aRet
User Function SXUF_005()
   Local cQuery := ""
   Local cAlias := ""
   Local bLote  := ""
   Private aRetPER  := {}
   Private cCondPg := ""
   Private cCndFor := ""
   Private nTotParc := 0
   Private nTotDup  := 0



   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Classificacao de documento fiscal")
   cQuery := "SELECT R_E_C_N_O_ FROM "+ RetSqlName("ZX1") +" WHERE ZX1_OK = '"+ cMark +"' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   If (cAlias)->( Eof() )
      aRetPER := {}
      AADD(aRetPER,{"",DATE(),0,"",0,""})
      Processa({|| SXSF_044(aRetPER,.T.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
   Else
      While !(cAlias)->( Eof() )
         ZX1->( dbGoTo( (cAlias)->R_E_C_N_O_ ) )
         If ZX1->ZX1_TPDOC == "CTE" 
            If bLote == ""
               //If Aviso("Atenção","Deseja processamento em lote para os CTE",{"Parametros","Padrao"},2) == 1
                  bLote := "LOTE"
                  aRetPER := PARCTE()
                  Processa({|| SXSF_044(aRetPER,.F.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
               /*
               Else
                  bLote := "NAO"
                  aRetPER := {}
                  AADD(aRetPER,{"",DATE(),0,"",0,""})
                  Processa({|| SXSF_044(aRetPER,.T.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
               Endif*/
            Else
               If bLote == "LOTE"
                  Processa({|| SXSF_044(aRetPER,.F.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
               Else
                  aRetPER := {}
                  AADD(aRetPER,{"",DATE(),0,"",0,""})
                  Processa({|| SXSF_044(aRetPER,.T.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
               Endif 
            Endif
         
         else
            aRetPER := {}
            AADD(aRetPER,{"",DATE(),0,"",0,""})
            Processa({|| SXSF_044(aRetPER,.T.) },"Executando Ação","Aguarde, classificando documento "+ZX1->ZX1_DOC,.F.)
         Endif

         
         (cAlias)->( dbSkip() )
      End
   EndIf
   (cAlias)->( DbCloseArea() )
Return
//-------------------------------------------
// Classifica o documento individualmente
//-------------------------------------------
Static Function SXSF_044(aRetPER,Btela)
   Local cTipDoc := ZX1->ZX1_TPDOC  // Tipo de documento (NF-e ou CT-e)
   Local cTpFrete:= ZX1->ZX1_TPFRET // Tipo de frete
   Local cCodEnt := ZX1->ZX1_CODENT // Código do remetente (pode ser fornecedor ou cliente)
   Local cLojEnt := ZX1->ZX1_LOJENT // Loja do remetente
   Local cCnpjX  := ZX1->ZX1_CGCREM // CNPJ do remetente
   Local cForCTe := ZX1->ZX1_CLIFOR
   Local cLojCTe := ZX1->ZX1_LOJA
   Local lDevBen := .F. // Se é devolução ou beneficiamento
   Local lComp   := .F. // Se é CT-e complementar
   Local lTemPN  := .F.
   Local nTamFil := 0
   Local _nX   := 0
   Local lNoOk   := .F.
   Local _cErr   := ""
   Local _cWrn   := ""
   Local cTpAmb  := ""
   Local cToma   := ""
   Local cCnpjT  := ""
   Local cAlias  := ""
   Local cQuery  := ""
   Local cTmpCond:= ""
   Local cCodRet := ""
   Local cCondEnt:= Iif( cTipDoc == "NFE" .And. ZX1->ZX1_TIPO $ "NC", Posicione("SA2",1,xFilial("SA2")+cForCTe+cLojCTe,"A2_COND"), Space( Len( SF1->F1_COND ) ) )
   Local cChaveNF:= "" // Chave da nota associada ao Cte
   Local aItens116 := {} // Itens para o execauto (nfs)
   Local aCabec116 := {} // Cabeçalho para filtro no ExecAuto
   Local aCabec    := {}
   Local aLinha    := {}
   Local aItens    := {}
   Local aCondPag  := {}
   Local _oXml     := XmlParser( ZX1->ZX1_XML, "_", @_cErr, @_cWrn ) // Crio o objeto XML
   //Local cIdEnt    := SXSF_012() // Retorna o código da Entidade no TSS
   Local cChavCTE  := ""
   Local oDlgPG, oSBtnPG, oGetPG
   Local aHead2    := {} // Array a ser tratado internamente na MsNewGetDados como aHeader
   Local aCol2     := {} // Array a ser tratado internamente na MsNewGetDados como aCols
   Local oFontC    := TFont():New('Courier new',,22,,.T.)
   Local _aTmpParc := {}
   Local aCtRef    := {}
   Local _oParcDup
   Private oGetDados2
   Private oTotParc
   Private _aParcNfe := {}
   Private lMsErroAuto := .F.
   Private lMsHelpAuto := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Classifica o documento individualmente")
   If !( ZX1->ZX1_STATUS $ "0" ) // Verifica o status
      Return(.F.)
   EndIf
   SF1->( dbSetOrder(8) )
   If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_CHVNFE ) .And. !Empty( SF1->F1_STATUS ) ) // Nota já classificada
      Return(.F.)
   EndIf
   If cTipDoc == "CTE"
      cCodRet := "100" /* Na importação não será necessário */ //SXSF_011( ZX1->ZX1_CHVNFE, cIdEnt, .T. ) // Retorna situação no Sefaz
   Else
      cCodRet := SXSF_055( ZX1->ZX1_CHVNFE, .F. ) // Verifica se nota está disponível
   EndIf
   If cCodRet == "101" // Rejeição
      RecLock("ZX1",.F.)
      ZX1->ZX1_STATUS := "9"
      MsUnLock()
      Return( .F. )
   ElseIf cCodRet <> "100" // Não apto
      Return(.F.)
   EndIf
   // Verifica se pode mudar de status (preenchidos todos os produtos e todos os tipos de entrada)
   If ZX1->ZX1_TPDOC == "CTE" .And. ZX1->ZX1_TIPO == "C"
      cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' ' AND ZX2_TES = ' ' "
   Else
      cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' ' AND ( ZX2_COD = ' ' OR ZX2_TES = ' ' )"
   EndIf
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   lNoOk := (cAlias)->TOT > 0
   (cAlias)->( DbCloseArea() )
   If lNoOk // Tem itens a serem revisados, ajusta o status
      ZX1->( RecLock("ZX1",.F.) )
      ZX1->ZX1_STATUS := "3"
      ZX1->( MsUnLock() )
      Return(.F.)
   EndIf
   If cTipDoc == "NFE"
      SF1->( dbSetOrder(8) )
      If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_CHVNFE ) .And. Empty( SF1->F1_STATUS ) ) // prénota
         lTemPN := .T.
      EndIf
      cQuery := "SELECT * FROM "+ RetSqlName("ZX2")
      cQuery += " WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' "
      cQuery += " AND D_E_L_E_T_ = ' ' "
      TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
      While !(cAlias)->( Eof() )
         aLinha := {}
         aAdd( aLinha, { "D1_COD"    , (cAlias)->ZX2_COD   , Nil, Nil } )
         aAdd( aLinha, { "D1_QUANT"  , (cAlias)->ZX2_QUANT , Nil, Nil } )
         aAdd( aLinha, { "D1_VUNIT"  , (cAlias)->ZX2_VUNIT , Nil, Nil } )
         aAdd( aLinha, { "D1_TOTAL"  , (cAlias)->ZX2_TOTAL , Nil, Nil } )

         aAdd( aLinha, { "D1_TES"    , (cAlias)->ZX2_TES   , Nil, Nil } )
         
         ///* // CAMPO CUSTOMIZADO DE CLIENTE ESPECÍFICO
         //cNaturez := Posicione("SB1",1,xFilial("SB1")+(cAlias)->ZX2_COD,"B1_NATUREZ")
         //If !Empty( cNaturez )
         //aAdd( aLinha, { "D1_NATUREZ", cNaturez, Nil, Nil } )
         //EndIf
         //*/
         
         If !Empty( (cAlias)->ZX2_PERICM )
            aAdd( aLinha, { "D1_VALICM" , (cAlias)->ZX2_VALICM, Nil, Nil } )
            aAdd( aLinha, { "D1_PICM"   , (cAlias)->ZX2_PERICM, Nil, Nil } )
            aAdd( aLinha, { "D1_BASEICM", (cAlias)->ZX2_BASICM, Nil, Nil } )
         EndIf
         
         If !Empty( (cAlias)->ZX2_VICMST )
            aAdd( aLinha, { "D1_ICMSRET", (cAlias)->ZX2_VICMST, Nil, Nil } )
         EndIf
         If !Empty( (cAlias)->ZX2_PERIPI )
            aAdd( aLinha, { "D1_VALIPI" , (cAlias)->ZX2_VALIPI, Nil, Nil } )
            aAdd( aLinha, { "D1_IPI"    , (cAlias)->ZX2_PERIPI, Nil, Nil } )
            aAdd( aLinha, { "D1_BASEIPI", (cAlias)->ZX2_BASIPI, Nil, Nil } )
         EndIf
         If !Empty( (cAlias)->ZX2_VALII )
            aAdd( aLinha, { "D1_II", (cAlias)->ZX2_VALII, Nil, Nil } )
         EndIf
         If !Empty( (cAlias)->ZX2_PC )
            aAdd( aLinha, { "D1_PEDIDO", (cAlias)->ZX2_PC    , Nil, Nil } )
            aAdd( aLinha, { "D1_ITEMPC", (cAlias)->ZX2_ITEMPC, Nil, Nil } )
            If aScan( aCondPag, { |o| o[1] == (cAlias)->ZX2_PC } ) == 0
               cTmpCond := Posicione("SC7", 1, xfilial("SC7") + (cAlias)->ZX2_PC, "C7_COND")
               If !Empty( cTmpCond )
                  aAdd( aCondPag, { (cAlias)->ZX2_PC, cTmpCond } )
               EndIf
            EndIf
         EndIf
         If !Empty( (cAlias)->ZX2_NFSORI )
            aAdd( aLinha, { "D1_NFORI"   , (cAlias)->ZX2_NFSORI, Nil, Nil } )
            aAdd( aLinha, { "D1_SERIORI" , (cAlias)->ZX2_SERORI, Nil, Nil } )
            aAdd( aLinha, { "D1_ITEMORI" , (cAlias)->ZX2_ITMORI, Nil, Nil } )
         EndIf
         If !Empty( (cAlias)->ZX2_LOTECT )
            aAdd( aLinha, { "D1_LOTECTL", (cAlias)->ZX2_LOTECT, Nil, Nil } )
            aAdd( aLinha, { "D1_DTVALID", StoD( (cAlias)->ZX2_DTVLOT ), Nil, Nil } )
            aAdd( aLinha, { "D1_DFABRIC", Iif( Empty( (cAlias)->ZX2_DTFLOT ), dDataBase, StoD( (cAlias)->ZX2_DTFLOT ) ), Nil, Nil } )
         EndIf
         aAdd( aItens, aLinha )
         (cAlias)->( dbSkip() )
      End
      (cAlias)->( dbCloseArea() )
      cCondEnt := Iif( Empty( cCondEnt ), cCondPad, cCondEnt )
      cTmpCond := Iif( Len( aCondPag ) > 1, SXSF_045( aCondPag ), Iif( Len( aCondPag ) == 1, aCondPag[ 1, 2 ], cCondEnt ) )
      aAdd( aCabec, { "F1_TIPO"   , ZX1->ZX1_TIPO  , Nil, Nil } )
      aAdd( aCabec, { "F1_FORMUL" , "N"            , Nil, Nil } )
      aAdd( aCabec, { "F1_DOC"    , ZX1->ZX1_DOC   , Nil, Nil } )
      aAdd( aCabec, { "F1_CHVNFE" , ZX1->ZX1_CHVNFE, Nil, Nil } )
      aAdd( aCabec, { "F1_SERIE"  , ZX1->ZX1_SERIE , Nil, Nil } )
      aAdd( aCabec, { "F1_EMISSAO", ZX1->ZX1_EMISSA, Nil, Nil } )
      aAdd( aCabec, { "F1_FORNECE", ZX1->ZX1_CLIFOR, Nil, Nil } )
      aAdd( aCabec, { "F1_LOJA"   , ZX1->ZX1_LOJA  , Nil, Nil } )
      aAdd( aCabec, { "F1_ESPECIE", ZX1->ZX1_ESPECI, Nil, Nil } )
         If !Empty( cTmpCond )
            aAdd( aCabec, { "F1_COND", cTmpCond } )
         EndIf
      // Tratamento das parcelas
      If XmlChildEx( _oXml:_NFEPROC:_NFE:_INFNFE, "_COBR" ) != Nil
         If XmlChildEx( _oXml:_NFEPROC:_NFE:_INFNFE:_COBR, "_DUP" ) != Nil
            _oParcDup := _oXml:_NFEPROC:_NFE:_INFNFE:_COBR:_DUP
            _aTmpParc := Iif( _oParcDup == Nil, {}, Iif( ValType( _oParcDup ) == "O", {_oParcDup}, _oParcDup ) ) // Duplicatas /Parcelas
            _aParcNfe := {}
            For _nX := 1 To Len( _aTmpParc )
               aAdd( _aParcNfe, { StoD( StrTran( _aTmpParc[ _nX ]:_DVENC:TEXT, "-", "" ) ), Val( _aTmpParc[ _nX ]:_VDUP:TEXT ) } )
            Next
         EndIf
      EndIf
      Begin Transaction
         SetKey( VK_F5 , { || A103ForF4(NIL,NIL,.F.,.F.,{},{},{},{},.F.,0)})
         SetKey( VK_F6 , { || A103ItemPC(NIL,NIL,NIL,.F.,.F.,{},{},,.F.,0)})
         MSExecAuto( { | w, x, y, z | MATA103( w, x, y, z ) }, aCabec, aItens, Iif( lTemPN, 4, 3 ), Btela )
         SetKey(VK_F5,Nil)
         SetKey(VK_F6,Nil)
         If lMsErroAuto
            DisarmTran()
            If MsgYesNo("Ocorreu um problema na execução automática. Deseja ver o erro?")
               MostraErro()
            EndIf
         Else
            SF1->( dbSetOrder(8) )
            If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_CHVNFE ) )
               ZX1->( RecLock("ZX1",.F.) )
               ZX1->ZX1_STATUS := "2" // Documento Classificado
               ZX1->( MsUnLock() )
            EndIf
         EndIf
      End Transaction
   ElseIf cTipDoc == "CTE"
      oNF       := _oXml:_CTEPROC:_CTE
      oIdent    := oNF:_INFCTE:_IDE
      oEmitente := oNF:_INFCTE:_EMIT
      oRemet    := Iif( Type("oNF:_INFCTE:_REM") == "U", Nil, oNF:_INFCTE:_REM )
      oDestino  := Iif( Type("oNF:_INFCTE:_DEST") == "U", Nil, oNF:_INFCTE:_DEST )
      oExped    := Iif( Type("oNF:_INFCTE:_EXPED") == "U", Nil, oNF:_INFCTE:_EXPED )
      oReceb    := Iif( Type("oNF:_INFCTE:_RECEB") == "U", Nil, oNF:_INFCTE:_RECEB )
      oVPrest   := Iif( Type("oNF:_INFCTE:_VPREST") == "U", Nil, oNF:_INFCTE:_VPREST )
      oCompl    := Iif( Type("oNF:_INFCTE:_COMPL") == "U", Nil, oNF:_INFCTE:_COMPL )
      oImposto  := Iif( Type("oNF:_INFCTE:_IMP") == "U", Nil, oNF:_INFCTE:_IMP )
      oInfNorma := Iif( Type("oNF:_INFCTE:_INFCTENORM") == "U", Nil, oNF:_INFCTE:_INFCTENORM )
      oInfCompl := Iif( Type("oNF:_INFCTE:_INFCTECOMP") == "U", Nil, oNF:_INFCTE:_INFCTECOMP ) // Relação de CTe complementados
      oNfRef    := Iif( Type("oInfNorma:_INFDOC:_INFNFE") == "U", Nil, oInfNorma:_INFDOC:_INFNFE ) // Jean Rehermann - 28/08/2019 - Relação de documentos referenciados
      // Jorge Alberto - 19/06/2019 - Item 1 - Alterada a variavel oNfRef para oInfCompl, na linha abaixo
      // Cte complementar
      aNfRef := Iif( oInfCompl == Nil, {}, Iif( ValType( oInfCompl ) == "O", {oInfCompl}, oInfCompl ) )
      // Jean Rehermann - 28/08/2019 - Documentos fiscais referenciados no CT-e (notas fiscais)
      aNfeRef := Iif( oNfRef == Nil, {}, Iif( ValType( oNfRef ) == "O", {oNfRef}, oNfRef ) ) // Notas Referenciadas
      cTpAmb := oIdent:_TPAMB:TEXT
      // Verificar se a nota foi emitida em ambiente de produção na Sefaz
      If cTpAmb == "2"
         MsgAlert("CT-e emitido em ambiente de homologação")
         Return( .F. )
      EndIf
      cChavCTE := ZX1->ZX1_CHVNFE
      // Consulta ao Sefaz a situação da nota na importação
      cCodRet := "100" // /* Na classificação do CTe não será preciso */SXSF_011( cChavCTE, cIdEnt, .T. ) // Retorna situação no Sefaz
      If cCodRet == "101" // Rejeição
         RecLock("ZX1",.F.)
         ZX1->ZX1_STATUS := "9"
         MsUnLock()
         Return( .F. )
      ElseIf cCodRet <> "100" // Não apto
         Return(.F.)
      EndIf
      // Verifica se CTe é do tipo complementar
      If Type("oNF:_INFCTE:_INFCTECOMP") != "U"
         lComp := .T.
         // Quando for CTE complementar, informa a chave do CTE original
         aCtRef := Iif( ValType(oNF:_INFCTE:_INFCTECOMP) == "O", {oNF:_INFCTE:_INFCTECOMP}, oNF:_INFCTE:_INFCTECOMP )
      EndIf
      // Verificar se conseguiu identificar o tomador
      cToma   := Iif( Type("oIdent:_TOMA3") == "U", Iif( Type("oIdent:_TOMA4") == "U", "", oIdent:_TOMA4:_TOMA:TEXT ), oIdent:_TOMA3:_TOMA:TEXT )
      If Empty( cToma )
         MsgAlert("Tag do tomador [ TOMA3 ou TOMA4 ] vazia ou inexistente")
         Return( .F. )
      EndIf
      // Define qual entidade é o tomador ( 0-Remetente, 1-Expedidor, 2-Recebedor, 3-Destinatário ou 4-Outros )
      If cToma == "0"
         oToma := oRemet
      ElseIf cToma == "1"
         oToma := oExped
      ElseIf cToma == "2"
         oToma := oReceb
      ElseIf cToma == "3"
         oToma := oDestino
      ElseIf cToma == "4"
         oToma := Iif( Type("oIdent:_TOMA4") == "U", Nil, oIdent:_TOMA4 )
      EndIf
      // Verificar se conseguiu identificar o tomador
      If oToma == Nil
         MsgAlert("Tomador do frete não foi identificado")
         Return( .F. )
      EndIf
      // Verificar o CNPJ do tomador do frete
      cCnpjT := AllTrim( Iif( Type("oToma:_CNPJ") == "U", Iif( Type("oToma:_CPF") == "U", "", oToma:_CPF:TEXT ), oToma:_CNPJ:TEXT ) )
      If Empty( cCnpjT )
         MsgAlert("CNPJ do tomador não identificado")
         Return( .F. )
      EndIf
      // Verificar o CNPJ do remetente das notas
      If Empty( cCnpjX )
         MsgAlert("CNPJ do remetente não identificado")
         Return( .F. )
      EndIf
      ZX2->( dbSetOrder(1) )
      ZX2->( dbSeek( xFilial("ZX2") + ZX1->ZX1_CHVNFE ) )
      // Limpa filtro da tabela SF1 para pesquisar pelo fornecedor correto
      SF1->( dbClearFilter() )
      If Len( aNfeRef ) > 0
         If cTpFrete == "C"
            // Verificar cada nota referenciada para o filtro
            For _nX := 1 To Len( aNfeRef )
               SF1->( dbSetOrder(8) )
               cChaveNF := Padr( AllTrim( aNfeRef[ _nX ]:_CHAVE:TEXT ), TamSX3("F1_CHVNFE")[1] )
               //Verifica existência da nota
               If SF1->( dbSeek( xFilial("SF1") + cChaveNF ) ) //Se nota existir, preenche informações do Remetente com dados da nota
                  cCodEnt  := SF1->F1_FORNECE
                  cLojaRem := SF1->F1_LOJA
                  lDevBen  := SF1->F1_TIPO $ "D*B"
               Else
                  MsgAlert("Nota original ainda não classificada no sistema! ["+ cChaveNF +"]")
                  Return( .F. )
               EndIf
               //-- Registra notas que farao parte do conhecimento
               SF1->( dbSetOrder(1) )
               nTamFil := Len( xFilial("SF1") )
               aAdd( aItens116,{ { "PRIMARYKEY", SubStr( SF1->&( IndexKey() ), nTamFil + 1 ) } } )
            Next _nX

            // Escolha/confirmação da condição de pagamento e das parcelas (possibilidade de ajuste de valores e vencimentos)
            If Alltrim(aRetPER[1][1])==""
                  
               cCndFor := Posicione("SA2",1,xFilial("SA2")+cForCTe+cLojCTe,"A2_COND")
               cCondPg := Iif( !Empty( cCndFor ), cCndFor, Iif( !Empty( cPagFrtC ), PadR( cPagFrtC, 3 ), Space(3) ) )
               nTotParc := ZX2->ZX2_TOTAL
               nTotDup  := ZX2->ZX2_TOTAL
               aAdd( aHead2, { "Parcela   "      , "PARCEL", PesqPict("SE2","E2_PARCELA"), TamSX3("E2_PARCELA")[1], 0                    , ""              ,, "C" } )
               aAdd( aHead2, { "Vencimento"      , "VENCTO", PesqPict("SE2","E2_VENCTO") , TamSX3("E2_VENCTO")[1] , 0                    , "U_AtuArrParc()",, "D" } )
               aAdd( aHead2, { "Valor da Parcela", "VALORE", PesqPict("SE2","E2_VALOR")  , TamSX3("E2_VALOR")[1]  , TamSX3("E2_VALOR")[2], "U_AtuArrParc()",, "N" } )
               aAdd( aCol2, { "", CtoD(""), 0, .F. } )
               oDlgPG := MSDialog():New( 092,232,366,694,"Condição de Pagamento",,,.F.,,,,,,.T.,,,.T. )
               oDlgPG:lEscClose := .F.
               oSBtnPG  := SButton():New( 108,188,1,{||oDlgPG:End() },oDlgPG,,"", {|| nTotParc == nTotDup } )
               oGetPG   := TGet():New( 010,008,{|u| If(Pcount()>0,cCondPg:=u,cCondPg)},oDlgPG,060,008,"@!",{|| IF( ExistCpo("SE4",cCondPg), FillCond( cCondPg, .T. ), .F. ) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","cCondPg",,,,.F.,.F.,,"Condição de Pagamento",1)
               oGetDados2 := MsNewGetDados():New(036,008,096,216,GD_INSERT+GD_DELETE+GD_UPDATE,"U_ValLinParc()","AllwaysTrue","+PARCEL",{"VENCTO","VALORE"},0,999,"AllwaysTrue","","U_DelArrParc()",oDlgPG,aHead2,aCol2)
               oTotParc := TSay():New(018,088, {|| "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) },oDlgPG,,oFontC,,,,.T.,CLR_GREEN,CLR_WHITE,100,20)
               If !Empty( cCondPg )
                  FillCond( cCondPg, .T. )
               EndIf
               If Alltrim(aRetPER[1][1])<>""
                  cCondPg := aRetPER[1][1]
               ENdif
               oDlgPG:Activate(,,,.T.,{|| !Empty(cCondPg) } )
            Else
               cCondPg := aRetPER[1][1]
            Endif

            If aRetPER[1][3] == 1
               cTesFrtC := aRetPER[1][4]
               cCondPg  := aRetPER[1][1]
            Endif
            
            // Preenchimento do cabeçalho do frete
            aAdd( aCabec116, { ""          , dDataBase-120                  }) // Data inicial para filtro das notas (atual até 120 dias atrás)
            aAdd( aCabec116, { ""          , dDataBase                      }) // Data final para filtro das notas
            aAdd( aCabec116, { ""          , 2                              }) // 2-Inclusao ; 1=Exclusao
            aAdd( aCabec116, { ""          , IIf( lComp, cForCTe, cCodEnt ) }) // Remetente das notas contidas no conhecimento
            aAdd( aCabec116, { ""          , IIf( lComp, cLojCTe, cLojEnt ) }) // Loja do remetente das notas contidas no conhecimento
            aAdd( aCabec116, { ""          , IIf( lDevBen, 2, 1 )           }) // Tipo das notas contidas no conhecimento: 1=Normal ; 2=Devol/Benef
            aAdd( aCabec116, { ""          , 2                              }) // 1=Aglutina itens ; 2=Nao aglutina itens
            aAdd( aCabec116, { "F1_EST"    , ""                             }) // UF das notas contidas no conhecimento
            aAdd( aCabec116, { ""          , ZX2->ZX2_TOTAL                 }) // Valor do conhecimento
            aAdd( aCabec116, { "F1_FORMUL" , 1                              }) // Formulario proprio: 1=Nao ; 2=Sim
            aAdd( aCabec116, { "F1_DOC"    , ZX1->ZX1_DOC                   }) // Numero da nota de conhecimento
            aAdd( aCabec116, { "F1_SERIE"  , ZX1->ZX1_SERIE                 }) // Serie da nota de conhecimento
            aAdd( aCabec116, { "F1_FORNECE", cForCTe                        }) // Fornecedor da nota de conhecimento
            aAdd( aCabec116, { "F1_LOJA"   , cLojCTe                        }) // Loja do fornecedor da nota de conhecimento
            aAdd( aCabec116, { ""          , cTesFrtC                       }) // TES a ser utilizada nos itens do conhecimento
            aAdd( aCabec116, { "F1_BASERET", ZX2->ZX2_BICMST                }) // Valor da base de calculo do ICMS retido
            aAdd( aCabec116, { "F1_ICMRET" , ZX2->ZX2_VICMST                }) // Valor do ICMS retido
            aAdd( aCabec116, { "F1_COND"   , cCondPg                        }) // Condicao de pagamento
            aAdd( aCabec116, { "F1_EMISSAO", ZX1->ZX1_EMISSA                }) // Data de emissao do conhecimento
            aAdd( aCabec116, { "F1_ESPECIE", ZX1->ZX1_ESPECI                }) // Especie do documento
            aAdd( aCabec116, { "F1_NATUREZ", "40113"                        }) // Natureza
            aAdd( aCabec116, { "DT_PICM"   , 0                              }) // DT_PICM
            aAdd( aCabec116, { "F1_CHVNFE" , cChavCte                       }) // Chave Sefaz
            aAdd( aCabec116, { "F1_TPCTE"  , "N"                            }) // Tipo de CT-e (N/C/S/A)
            aAdd( aCabec116, { "COLAB"     , IIf(Len(aCtRef) > 0, "C", "N") }) // Totvs Colaboração - Não
            Begin Transaction
               // Executa a ExecAuto do MATA116 para gravar o frete
               MsExecAuto( { |x,y| MATA116( x, y ) }, aCabec116, aItens116 )
               If lMsErroAuto
                  DisarmTran()
                  If MsgYesNo("Ocorreu um problema na execução automática. Deseja ver o erro?")
                     MostraErro()
                  EndIf
               Else
                  SF1->( dbSetOrder(8) )
                  If SF1->( dbSeek( xFilial("SF1") + cChavCte ) )
                     ZX1->( RecLock("ZX1",.F.) )
                     ZX1->ZX1_STATUS := "2" // Documento Classificado
                     ZX1->( MsUnLock() )
                  EndIf
               EndIf
            End Transaction
         Else
            // Frete quando remetente é a própria empresa (venda/remessa/devolução)
            cTmpCond := Iif( Len( aCondPag ) > 1, SXSF_045( aCondPag ), Iif( Len( aCondPag ) == 1, aCondPag[ 1, 2 ], cPagFrtV ) )
            aAdd( aCabec, { "F1_TIPO"   , ZX1->ZX1_TIPO  , Nil, Nil } )
            aAdd( aCabec, { "F1_FORMUL" , "N"            , Nil, Nil } )
            aAdd( aCabec, { "F1_DOC"    , ZX1->ZX1_DOC   , Nil, Nil } )
            aAdd( aCabec, { "F1_CHVNFE" , ZX1->ZX1_CHVNFE, Nil, Nil } )
            aAdd( aCabec, { "F1_SERIE"  , ZX1->ZX1_SERIE , Nil, Nil } )
            aAdd( aCabec, { "F1_EMISSAO", ZX1->ZX1_EMISSA, Nil, Nil } )
            aAdd( aCabec, { "F1_FORNECE", ZX1->ZX1_CLIFOR, Nil, Nil } )
            aAdd( aCabec, { "F1_LOJA"   , ZX1->ZX1_LOJA  , Nil, Nil } )
            aAdd( aCabec, { "F1_ESPECIE", ZX1->ZX1_ESPECI, Nil, Nil } )
            
            If Alltrim(aRetPER[1][1])<>""
               cTmpCond := Iif( Len( aCondPag ) > 1, SXSF_045( aCondPag ), Iif( Len( aCondPag ) == 1, aCondPag[ 1, 2 ], aRetPER[1][1] ) )
               //cTmpCond := aRetPER[1][1]
            ENdif

            If !Empty( cTmpCond )
               aAdd( aCabec, { "F1_COND", cTmpCond } )
            EndIf
            
            aLinha := {}
            aAdd( aLinha, { "D1_COD"    , ZX2->ZX2_COD   , Nil, Nil } )
            aAdd( aLinha, { "D1_QUANT"  , ZX2->ZX2_QUANT , Nil, Nil } )
            aAdd( aLinha, { "D1_VUNIT"  , ZX2->ZX2_VUNIT , Nil, Nil } )
            aAdd( aLinha, { "D1_TOTAL"  , ZX2->ZX2_TOTAL , Nil, Nil } )




            If aRetPER[1][3] == 1 .AND. Alltrim(aRetPER[1][4]) <> ""
               aAdd( aLinha, { "D1_TES"    , aRetPER[1][4]   , Nil, Nil } )
            Else
               aAdd( aLinha, { "D1_TES"    , ZX2->ZX2_TES   , Nil, Nil } )
            Endif

            If aRetPER[1][3] == 1 .AND. Alltrim(aRetPER[1][6]) <> ""
               aAdd( aLinha, { "D1_CF"    , aRetPER[1][6]   , Nil, Nil } )
            ENdif

            If aRetPER[1][3] == 1 .AND. aRetPER[1][5] <> 0
               If ZX2->ZX2_BASICM == 0
                  aAdd( aLinha, { "D1_VALICM" , (ZX2->ZX2_TOTAL*aRetPER[1][5])/100, Nil, Nil } )
                  aAdd( aLinha, { "D1_PICM"   , aRetPER[1][5], Nil, Nil } )
                  aAdd( aLinha, { "D1_BASEICM", ZX2->ZX2_TOTAL, Nil, Nil } )
               Else
                  aAdd( aLinha, { "D1_VALICM" , (ZX2->ZX2_BASICM*aRetPER[1][5])/100, Nil, Nil } )
                  aAdd( aLinha, { "D1_PICM"   , aRetPER[1][5], Nil, Nil } )
                  aAdd( aLinha, { "D1_BASEICM", ZX2->ZX2_BASICM, Nil, Nil } )
               Endif
            Else
               If !Empty( ZX2->ZX2_PERICM )
                  aAdd( aLinha, { "D1_VALICM" , ZX2->ZX2_VALICM, Nil, Nil } )
                  aAdd( aLinha, { "D1_PICM"   , ZX2->ZX2_PERICM, Nil, Nil } )
                  aAdd( aLinha, { "D1_BASEICM", ZX2->ZX2_BASICM, Nil, Nil } )
               EndIf
            ENdif
            If !Empty( ZX2->ZX2_VICMST )
               aAdd( aLinha, { "D1_ICMSRET", ZX2->ZX2_VICMST, Nil, Nil } )
            EndIf
            If !Empty( ZX2->ZX2_PC )
               aAdd( aLinha, { "D1_PEDIDO", ZX2->ZX2_PC    , Nil, Nil } )
               aAdd( aLinha, { "D1_ITEMPC", ZX2->ZX2_ITEMPC, Nil, Nil } )
               If aScan( aCondPag, { |o| o[1] == ZX2->ZX2_PC } ) == 0
                  cTmpCond := Posicione("SC7", 1, xfilial("SC7") + ZX2->ZX2_PC, "C7_COND")
                  If !Empty( cTmpCond )
                     aAdd( aCondPag, { ZX2->ZX2_PC, cTmpCond } )
                  EndIf
               EndIf
            Else
               // Campo Tipo de Frete na aba: DANFE não poderá ser preenchido quando houver pedido vinculado a nota
               aAdd( aCabec, { "F1_MODAL"  , "01", Nil, Nil } )
               aAdd( aCabec, { "F1_TPFRETE", "C" , Nil, Nil } )
               aAdd( aCabec, { "F1_TPCTE"  , IIf(Len(aCtRef) > 0, "C", "N"), Nil, Nil } )
            EndIf
            aAdd( aItens, aLinha )
            Begin Transaction
               SetKey( VK_F5 , { || A103ForF4(NIL,NIL,.F.,.F.,{},{},{},{},.F.,0)})
               SetKey( VK_F6 , { || A103ItemPC(NIL,NIL,NIL,.F.,.F.,{},{},,.F.,0)})
               MSExecAuto( { | w, x, y, z | MATA103( w, x, y, z ) }, aCabec, aItens, 3, .F. )
               SetKey(VK_F5,Nil)
               SetKey(VK_F6,Nil)
               If lMsErroAuto
                  DisarmTran()
                  If MsgYesNo("Ocorreu um problema na execução automática. Deseja ver o erro?")
                     MostraErro()
                  EndIf
               Else
                  SF1->( dbSetOrder(8) )
                  If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_CHVNFE ) )
                     ZX1->( RecLock("ZX1",.F.) )
                     ZX1->ZX1_STATUS := "2" // Documento Classificado
                     ZX1->( MsUnLock() )
                  EndIf
               EndIf
            End Transaction
         EndIf
      Else
         MsgAlert("Não existe nota fiscal eletrônica referenciada")
      EndIf
   EndIf
Return()
//------------------------------------------------------------------
// Função para marcar apenas uma linha no MsSelect dos fornecedores
//------------------------------------------------------------------
Static Function SXSF_035( cMarca )
   Local nReg := TRBENT->( Recno() )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Funcao para marcar apenas uma linha no MsSelect dos fornecedores")
   If TRBENT->A2_OK ==  cMarca
      dbSelectArea('TRBENT')
      dbGotop()
      While !TRBENT->( Eof() )
         If TRBENT->( Recno() ) != nReg
            RecLock( 'TRBENT', .F. )
            TRBENT->A2_OK := Space(2)
            MsUnLock()
         EndIf
         TRBENT->( dbSkip() )
      EndDo
      TRBENT->( dbGoto( nReg ) )
   EndIf
   oBrwTrb:oBrowse:Refresh()
Return
//--------------------------------------------------------------------
// Função para validar que exista somente um fornecedor marcado
//--------------------------------------------------------------------
Static Function SXSF_036()
   Local _lOk  := .F.
   Local _nReg := TRBENT->( Recno() )
   Local _nSel := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" validar que exista somente um fornecedor marcado")
   DbSelectArea("TRBENT")
   dbGoTop()
   While !TRBENT->( Eof() )
      If !Empty( TRBENT->A2_OK )
         _nSel++
      EndIf
      TRBENT->( dbSkip() )
   End
   If _nSel == 0
      MsgAlert("Nenhum fornecedor selecionado!")
   ElseIf _nSel > 1
      MsgAlert("Selecionar apenas um fornecedor!")
   Else
      _lOk := ( _nSel == 1 )
   EndIf
   TRBENT->( dbGoTo( _nReg ) )
   oBrwTrb:oBrowse:Refresh()
Return _lOk
//-------------------------------------------------------------------
// Abre a janela com os itens para associar o pedido de compras
//-------------------------------------------------------------------
User Function SXUF_013()
   Local oSize
   Local aDimen := {}
   Local aCols  := {}
   Local aHead  := {}
   Local aButt  := {}
   Local aStru  := {}
   Local nOpcA  := 0
   Local nItem  := 0
   Local _nP    := 0
   Local nX     := 0
   Local nY     := 0
   Local _nPPc  := 0
   Local _nPPIt := 0
   Local cAlias := "ZX2TMP"
   Local _cSX3  := GetNextAlias()
   Private oGetDad
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Abre a janela com os itens para associar o pedido de compras")
   If ZX1->ZX1_TPDOC == "CTE" .And. ZX1->ZX1_TIPO == "C"
      MsgAlert("Pedido de compras apenas para NF-e ou CT-e de saída")
      Return
   EndIf
   If !IsInCallStack("U_SXSF_027") // Se não foi chamado automaticamente pela importação
      If ZX1->ZX1_STATUS == "9"
         MsgAlert("Documento cancelado no Sefaz")
         Return( .F. )
      ElseIf ZX1->ZX1_STATUS == "8"
         MsgAlert("Esta nota já foi recusada, não pode mais ser alterada")
         Return( .F. )
      ElseIf ZX1->ZX1_STATUS == "2"
         MsgAlert("Esta nota já foi classificada")
         Return( .F. )
      EndIf
   EndIf
   SetKey( VK_F5, { || SXSF_040(0) } )
   SetKey( VK_F6, { || SXSF_040(1) } )
   aAdd( aButt, { "PEDIDO", {|| SXSF_040(0) }, "Pedido de Compra" } )
   aAdd( aButt, { "PEDIDO", {|| SXSF_040(1) }, "Item Pedido de Compra" } )
   aAdd( aButt, { "PEDIDO", {|| SXSF_041(0) }, "Limpar Pedidos" } )
   aAdd( aButt, { "PEDIDO", {|| SXSF_041(1) }, "Limpar Pedido Item" } )
   ///*dbSelectArea("SX3")
   //dbSetOrder(1)
   //MsSeek("ZX2")
   //While ( !EOF() .And. SX3->X3_ARQUIVO == "ZX2" )
   //If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !AllTrim(SX3->X3_CAMPO)$"ZX2_FILIAL#ZX2_CHVNFE"
   //aAdd(aHead,{ TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT})
   //EndIf
   //SX3->( dbSkip() )
   //EndDo*/
   OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
   lOpen := Select(_cSX3) > 0
   If (lOpen)
      dbSelectArea(_cSX3)
      (_cSX3)->(dbSetOrder(1)) //X3_CAMPO
      (_cSX3)->(dbSeek("ZX2"))
      While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == "ZX2" )
         If (X3USO(&("(_cSX3)->X3_USADO")) .AND. cNivel >= &("(_cSX3)->X3_NIVEL") .And. !AllTrim(&("(_cSX3)->X3_CAMPO"))$"ZX2_FILIAL#ZX2_CHVNFE")
            x01:=&("(_cSX3)->X3_Titulo")
            x02:=&("(_cSX3)->X3_CAMPO")
            x03:=&("(_cSX3)->X3_PICTURE")
            x04:=&("(_cSX3)->X3_TAMANHO")
            x05:=&("(_cSX3)->X3_DECIMAL")
            x06:=&("(_cSX3)->X3_VALID")
            x07:=&("(_cSX3)->X3_USADO")
            x08:=&("(_cSX3)->X3_TIPO")
            x09:=&("(_cSX3)->X3_F3")
            x10:=&("(_cSX3)->X3_CONTEXT")
            aAdd(aHead,{ TRIM(&("(_cSX3)->X3_Titulo")),;
            &("(_cSX3)->X3_CAMPO"),;
            &("(_cSX3)->X3_PICTURE"),;
            &("(_cSX3)->X3_TAMANHO"),;
            &("(_cSX3)->X3_DECIMAL"),;
            &("(_cSX3)->X3_VALID"),;
            &("(_cSX3)->X3_USADO"),;
            &("(_cSX3)->X3_TIPO"),;
            &("(_cSX3)->X3_F3"),;
            &("(_cSX3)->X3_CONTEXT")})
         EndIf
         (_cSX3)->(DBSkip())
      EndDo
   Endif
   (_cSX3)->(dbCloseArea())
   ADHeadRec( "ZX2", aHead ) // Campos adicionais
   _nPPc  := aScan( aHead, {|o| AllTrim( o[2] ) == "ZX2_PC" } )
   _nPPIt := aScan( aHead, {|o| AllTrim( o[2] ) == "ZX2_ITEMPC" } )
   _nPPrd := aScan( aHead, {|o| AllTrim( o[2] ) == "ZX2_COD" } )
   _nPItm := aScan( aHead, {|o| AllTrim( o[2] ) == "ZX2_ITEM" } )
   aStru  := ZX2->( dbStruct() )
   cQuery := "SELECT ZX2.*,ZX2.R_E_C_N_O_ ZX2RECNO "
   cQuery += "FROM "+RetSqlName("ZX2")+" ZX2 "
   cQuery += "WHERE ZX2_FILIAL='"+xFilial("ZX2")+"' AND "
   cQuery += "ZX2.ZX2_CHVNFE='"+ZX1->ZX1_CHVNFE+"' AND "
   cQuery += "ZX2.D_E_L_E_T_=' ' "
   cQuery += "ORDER BY ZX2.ZX2_ITEM "
   cQuery := ChangeQuery(cQuery)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
   For nX := 1 To Len(aStru)
      If aStru[ nX, 2 ] <> "C"
         TcSetField( cAlias, aStru[ nX, 1 ], aStru[ nX, 2 ], aStru[ nX, 3 ], aStru[ nX, 4 ] )
      EndIf
   Next nX
   dbSelectArea(cAlias)
   While (cAlias)->( !Eof() )
      nItem++
      aAdd( aCols, Array( Len( aHead ) + 1 ) )
      For nY := 1 to Len( aHead )
         If IsHeadRec( aHead[ nY ][ 2 ] )
            aCols[ nItem ][ nY ] := (cAlias)->ZX2RECNO
         ElseIf IsHeadAlias( aHead[ nY ][ 2 ] )
            aCols[ nItem ][ nY ] := "ZX2"
         ElseIf ( aHead[ nY ][ 10 ] <> "V" )
            aCols[ nItem ][ nY ] := (cAlias)->( FieldGet( FieldPos( aHead[nY][2] ) ) )
         Else
            aCols[ nItem ][ nY ] := (cAlias)->( CriaVar( aHead[nY][2] ) )
         EndIf
         aCols[ nItem ][ Len( aHead ) + 1 ] := .F.
      Next nY
      (cAlias)->( dbSkip() )
   EndDo
   (cAlias)->( dbCloseArea() )
   oSize := FwDefSize():New()
   oSize:aMargins  := { 3, 3, 3, 3 }
   oSize:aWorkArea := {000,000, 350, 160 }
   oSize:AddObject( "CAB", 100, 10, .T., .T. )
   oSize:AddObject( "GET", 100, 80, .T., .T. )
   oSize:AddObject( "ROD", 100, 10, .T., .T. )
   oSize:lProp := .T.
   oSize:Process()
   aAdd( aDimen, { oSize:GetDimension("CAB","LININI")+30, oSize:GetDimension("CAB","COLINI"), 0, 0 } )
   aAdd( aDimen, { oSize:GetDimension("GET","LININI")+28, oSize:GetDimension("GET","COLINI"), oSize:GetDimension("GET","LINEND"), oSize:GetDimension("GET","COLEND") } )
   aAdd( aDimen, { oSize:GetDimension("ROD","LININI"), oSize:GetDimension("ROD","COLINI"), 0, 0 } )
   DEFINE MSDIALOG oDlg FROM 000,000 TO 300,700 TITLE "Associar Pedido de Compras aos Itens" Of oMainWnd PIXEL
   @aDimen[1][1],aDimen[1][2]    SAY "Documento: "+ ZX1->ZX1_DOC +"/"+ ZX1->ZX1_SERIE Of oDlg PIXEL SIZE 90 ,9
   @aDimen[1][1],aDimen[1][2]+120 SAY Posicione("SA2", 1, xFilial("SA2")+ZX1->ZX1_CLIFOR+ZX1->ZX1_LOJA,"A2_NREDUZ") Of oDlg PIXEL SIZE 250,009
   oGetDad := MsNewGetDados():New(aDimen[2][1],aDimen[2][2],aDimen[2][3],aDimen[2][4],0,"","","",,,Len(aCols),,,,oDlg,aHead,aCols)
   //@aDimen[3][1],aDimen[3][2]     Say "INFO1" FONT oDlg:oFont OF oDlg PIXEL
   //@aDimen[3][1],aDimen[3][2]+40  Say oInfo1 VAR nInfo1 Picture "999" FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
   //@aDimen[3][1],aDimen[3][2]+160 Say "INFO2" FONT oDlg:oFont OF oDlg PIXEL
   //@aDimen[3][1],aDimen[3][2]+214 Say oInfo2 VAR nInfo2 Picture "999" FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
   ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg,{|| Iif( oGetDad:TudoOk(),( nOpcA:=1,oDlg:End() ),( nOpcA:=0 ) ) },{|| oDlg:End() },,aButt )
   If nOpcA == 1
      For _nP := 1 To Len( aCols )
         If _nPPc > 0 .And. _nPPIt > 0 .And. _nPPrd > 0 .And. _nPItm > 0 // .And. !Empty( oGetDad:aCols[ _nP, _nPPc ] ) .And. !Empty( oGetDad:aCols[ _nP, _nPPIt ] )
            ZX2->( dbSetOrder(3) )
            If ZX2->( dbSeek( xFilial("ZX2") + ZX1->ZX1_CHVNFE + oGetDad:aCols[ _nP, _nPPrd ] + oGetDad:aCols[ _nP, _nPItm ] ) )
               ZX2->( RecLock( "ZX2", .F. ) )
               ZX2->ZX2_PC     := oGetDad:aCols[ _nP, _nPPc ]
               ZX2->ZX2_ITEMPC := oGetDad:aCols[ _nP, _nPPIt ]
               ZX2->( MsUnLock() )
            EndIf
         EndIf
      Next
      // Avalia as divergências e envia e-mail de notificação
      Processa({|| AvalPcIt(ZX1->ZX1_CHVNFE) },"Aguarde","Avaliando se há divergências...",.T.)
   EndIf
   SetKey( VK_F5, Nil )
   SetKey( VK_F6, Nil )
Return
//----------------------------------------------
// Seleciona o pedido de compras
//----------------------------------------------
Static Function SXSF_040( nOp )
   Local cQuery    := ""
   Local _nOpca    := 0
   Local nItem     := 0
   Local bOk       := { || _nOpca:=1, _lRetorno:=.T., oDlgF5:End() }
   Local bCancel   := { || _nOpca:=0, oDlgF5:End() }
   Local aButtons  := {}
   Local _aStruTrb := {}  //Estrutura do temporario
   Local _aBrowse  := {}  //Array do Browse para seleção dos pedidos
   Local cMarca    := ""  //Variaveis para o MsSelect
   Local _cArqEmp  := ""  //Arquivo temporário
   Local lInverte  := .F. //Variaveis para o MsSelect
   Local _lRetorno := .F.
   Local nPIte     := aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_ITEM" } )
   Local nPPco     := aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_PC" } )
   Local nPPit     := aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_ITEMPC" } )
   Private oBrwF5 //Objeto do MsSelect
   Private oDlgF5
   Private TRB := GetNextAlias() //Alias Tabela Temporária
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Seleciona o pedido de compras")
   aAdd( aButtons, { "HISTORIC", { || SXSF_042() }, "Visualizar Pedido", "Visualizar Pedido" , { || .T. } } )
   If nOp == 0
      aAdd( _aStruTrb, { "PC_OK"     , "C", 02 ,0} )
      aAdd( _aStruTrb, { "PC_NUM"    , "C", TamSX3("C7_NUM" )[1] ,0 } )
      aAdd( _aStruTrb, { "PC_EMISSAO", "D", 08 ,0} )
      aAdd( _aStruTrb, { "PC_COND"   , "C", 03 ,0} )
      aAdd( _aStruTrb, { "PC_CONTATO", "C", 20 ,0} )
      aAdd( _aStruTrb, { "PC_TOTAL"  , "C", 03 ,0} )
      aAdd( _aBrowse, { "PC_OK"     , "", ""        } )
      aAdd( _aBrowse, { "PC_NUM"    , "", "Número"  } )
      aAdd( _aBrowse, { "PC_EMISSAO", "", "Emissão" } )
      aAdd( _aBrowse, { "PC_COND"   , "", "Condição"} )
      aAdd( _aBrowse, { "PC_CONTATO", "", "Contato" } )
      aAdd( _aBrowse, { "PC_TOTAL"  , "", "Itens"   } )
   Else
      aAdd( _aStruTrb, { "PC_OK"     , "C", 02                     , 0 } )
      aAdd( _aStruTrb, { "PC_NUM"    , "C", TamSX3("C7_NUM")[1]    , 0 } )
      aAdd( _aStruTrb, { "PC_ITEM"   , "C", TamSX3("C7_ITEM")[1]   , 0 } )
      aAdd( _aStruTrb, { "PC_PRODUTO", "C", TamSX3("C7_PRODUTO")[1], 0 } )
      aAdd( _aStruTrb, { "PC_PRECO"  , "N", TamSX3("C7_PRECO")[1]  , TamSX3("C7_PRECO")[2] } )
      aAdd( _aStruTrb, { "PC_SALDO"  , "N", TamSX3("C7_QUANT")[1]  , TamSX3("C7_QUANT")[2] } )
      aAdd( _aStruTrb, { "PC_DATPRF" , "D", 08                     , 0 } )
      aAdd( _aBrowse, { "PC_OK"     , "", ""              } )
      aAdd( _aBrowse, { "PC_NUM"    , "", "Número"        } )
      aAdd( _aBrowse, { "PC_ITEM"   , "", "Item"          } )
      aAdd( _aBrowse, { "PC_PRODUTO", "", "Produto"       } )
      aAdd( _aBrowse, { "PC_PRECO"  , "", "Preço Unit."   } )
      aAdd( _aBrowse, { "PC_SALDO"  , "", "Saldo do Item" } )
      aAdd( _aBrowse, { "PC_DATPRF" , "", "Prev.Entrega"  } )
   EndIf
   If Select("TRB") > 0
      TRB->(DbCloseArea())
   Endif
   //_cArqEmp := CriaTrab(_aStruTrb)
   //dbUseArea(.T.,__LocalDriver,_cArqEmp,"TRB")
   //-------------------
   //Criação do objeto
   //-------------------
   If (Select(TRB) > 0)
      oTRB:Delete()
   EndIf
   oTRB := FWTemporaryTable():New( TRB, _aStruTrb )
   oTRB:AddIndex("01", { "PC_NUM" } )
   oTRB:Create()
   If nOp == 1
      cQuery := "SELECT C7_NUM, C7_ITEM, C7_PRODUTO, C7_PRECO, ( C7_QUANT - C7_QUJE - C7_QTDACLA ) SALDO, C7_DATPRF "
   Else
      cQuery := "SELECT C7_NUM, C7_EMISSAO, C7_COND, C7_CONTATO, COUNT(*) TOTAL "
   EndIf
   cQuery += " FROM "+ RetSqlName("SC7")
   cQuery += " WHERE "
   cQuery += " C7_FORNECE = '"+ ZX1->ZX1_CLIFOR +"' AND C7_LOJA = '"+ ZX1->ZX1_LOJA +"' AND "
   cQuery += " ( C7_QUANT - C7_QUJE - C7_QTDACLA ) > 0 AND "
   cQuery += " C7_RESIDUO = ' ' AND "
   cQuery += " C7_TPOP <> 'P' AND "
   cQuery += " C7_FILIAL = '"+ xFilial("SC7") +"' AND "
   If nOp == 1
      cQuery += " C7_PRODUTO = '"+ oGetDad:aCols[ oGetDad:nAt ][ aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_COD" } ) ] +"' AND "
   EndIf
   cQuery += " D_E_L_E_T_ = ' ' "
   If nOp != 1
      cQuery += "GROUP BY C7_NUM, C7_EMISSAO, C7_COND, C7_CONTATO "
   EndIf
   If nOp == 1
      cQuery += "ORDER BY C7_DATPRF "
   Else
      cQuery += "ORDER BY C7_NUM "
   EndIf
   TCQuery cQuery new Alias ( cAlias:=GetNextAlias() )
   If (cAlias)->( Eof() )
      If nOp == 0
         Aviso( "Atenção", "Não há pedidos com saldo para este fornecedor!", { "Ok" } )
      Else
         Aviso( "Atenção", "Não há pedidos com saldo para este fornecedor e produto!", { "Ok" } )
      EndIf
   Else
      While (cAlias)->( !Eof() )
         (TRB)->(DBAppend()) //RecLock("TRB",.T.)
         If nOp == 0
            (TRB)->PC_OK      := " "
            (TRB)->PC_NUM     := (cAlias)->C7_NUM
            (TRB)->PC_EMISSAO := StoD( (cAlias)->C7_EMISSAO )
            (TRB)->PC_COND    := (cAlias)->C7_COND
            (TRB)->PC_CONTATO := (cAlias)->C7_CONTATO
            (TRB)->PC_TOTAL   := StrZero( (cAlias)->TOTAL, 3 )
         Else
            (TRB)->PC_OK      := " "
            (TRB)->PC_NUM     := (cAlias)->C7_NUM
            (TRB)->PC_ITEM    := (cAlias)->C7_ITEM
            (TRB)->PC_PRODUTO := (cAlias)->C7_PRODUTO
            (TRB)->PC_PRECO   := (cAlias)->C7_PRECO
            (TRB)->PC_SALDO   := (cAlias)->SALDO
            (TRB)->PC_DATPRF  := StoD( (cAlias)->C7_DATPRF )
         EndIf
         (TRB)->(DBCommit()) //MsUnlock()
         (cAlias)->( DbSkip() )
      Enddo
      cMarca := GetMark(.F.,(TRB),"PC_OK") // Define a marca para o campo
      Define MsDialog oDlgF5 Title Iif( nOp == 1, "Item do ", "" ) +"Pedido de Compra" From C(001),C(001) To C(300),C(600) Pixel
      @ 2.5,002 SAY OemToAnsi("Selecione o pedido que deseja utilizar")
      oBrwF5 := MsSelect():New( (TRB),"PC_OK","",_aBrowse,@lInverte,@cMarca,{042,001,190,380} )
      oBrwF5:bMark := { || Nil }
      Eval( oBrwF5:oBrowse:bGoTop )
      oBrwF5:oBrowse:Refresh()
      Activate MsDialog oDlgF5 On Init ( EnchoiceBar( oDlgF5, bOk, bCancel,, aButtons ) ) Centered Valid _lRetorno
      (TRB)->( DbGotop() )
   EndIf
   (cAlias)->(DbCloseArea())
   If _nOpca == 1
      dbSelectArea(TRB)
      (TRB)->(dbGoTop())
      Do While (TRB)->( !Eof() )
         If !Empty( (TRB)->PC_OK )//se usuario marcou o registro
            aArea1 := GetArea()
            dbSelectArea("SC7")
            dbSetOrder(1)
            If dbSeek( xFilial("SC7") + (TRB)->PC_NUM + Iif( nOp == 1, (TRB)->PC_ITEM, "" ) )
               If nOp != 1
                  While !SC7->( Eof() ) .And. SC7->C7_FILIAL + SC7->C7_NUM == xFilial("SC7") + (TRB)->PC_NUM
                     aItpc := SXSF_043( oGetDad:aCols, oGetDad:aHeader )
                     If aItpc[ 1 ] .And. ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ) > 0 .And. SC7->C7_RESIDUO = ' '
                        nItem := aScan( oGetDad:aCols,{|o| AllTrim( o[ nPIte ] ) == aItpc[ 2 ] } )
                        If Empty( oGetDad:aCols[ nItem ][ nPPco ] )
                           oGetDad:aCols[ nItem ][ nPPco ] := SC7->C7_NUM
                           oGetDad:aCols[ nItem ][ nPPit ] := SC7->C7_ITEM
                        EndIf
                     EndIf
                     oGetDad:Refresh() // Atualiza o browse dos itens
                     SC7->( dbSkip() )
                  End
               Else
                  If ( SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA ) > 0 .And. SC7->C7_RESIDUO = ' '
                     oGetDad:aCols[ oGetDad:nAt ][ nPPco ] := SC7->C7_NUM
                     oGetDad:aCols[ oGetDad:nAt ][ nPPit ] := SC7->C7_ITEM
                  EndIf
                  oGetDad:Refresh() // Atualiza o browse dos itens
               EndIf
            EndIf
            RestArea( aArea1 )
         EndIf
         (TRB)->( DbSkip() )
      EndDo
   Endif
   If Select(TRB) > 0
      DbSelectArea(TRB)
      (TRB)->(DbCloseArea())
      fErase( _cArqEmp + OrdBagExt() )
   Endif
Return
//--------------------------------------------------------------------------------------
// Verifica a cada item do pedido selecionado, se existe produto correspondente na nota
//--------------------------------------------------------------------------------------
Static Function SXSF_043( aProdutos, aCabec )
   Local _lRet := .F.
   Local _cIte := ""
   Local nPIte := aScan( aCabec, { |o| AllTrim( o[2] ) == "ZX2_ITEM" } )
   Local nPPro := aScan( aCabec, { |o| AllTrim( o[2] ) == "ZX2_COD" } )
   Local nX    := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Verifica se existe produto correspondente na nota")
   For nX := 1 To Len( aProdutos )
      If AllTrim( aProdutos[ nX, nPPro ] ) == AllTrim( SC7->C7_PRODUTO )
         _lRet := .T.
         _cIte := aProdutos[ nX, nPIte ]
         Exit
      EndIf
   Next
Return { _lRet, _cIte }
//---------------------------------------------------------------------------
// Função que vizualiza o pedido de compras na caixa de seleção de pedidos
//---------------------------------------------------------------------------
Static Function SXSF_042()
   Local aArea := GetArea()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" vizualiza o pedido de compras na caixa de seleção de pedidos")
   dbSelectArea("SC7")
   dbSetOrder(1)
   If dbSeek( xFilial("SC7") + TRB->PC_NUM )
      Mata120( 1, Nil,, 2, .T. )
   Else
      MsgAlert("Não foi possível encontrar o pedido solicitado para visualização!")
   EndIf
   RestArea( aArea )
   SetKey( VK_F5, { || SXSF_040(0) } )
   SetKey( VK_F6, { || SXSF_040(1) } )
Return
//-------------------------------------------------------------------
// Função para efetuar o cadastro automático de fornecedor/cliente
//-------------------------------------------------------------------
Static Function SXSF_038( cTipEnt )
   Local aArea
   Local PARAMIXB2 := 3
   Local PARAMIXB1 := {}
   Local aButtons := {} // Array de botoes do EnchoiceBar
   Local aAcho  := {}
   Local aCpos  := {}
   Local aEdit     := {}
   Local bOK       := {|| Iif( A020TudoOk(),( nOpt := 1, oDlg:End() ), Nil ) }
   Local bCancel   := {|| nOpt := 0, Iif( MsgYesNo("Se cancelar esta tela, o XML atual não será importado!"+CHR(13)+CHR(10)+"Tem certeza que deseja sair?"), oDlg:End(), Nil ) }
   Local cCod      := ""
   Local cTipo     := "J"
   Local cQuery    := cAliasCad := ""
   Local cEntidade := Iif( cTipEnt == "F", "SA2", "SA1" )
   Local cLoja     := StrZero( 1, TamSX3(Iif(cTipEnt=="F","A2_LOJA","A1_LOJA"))[1] )
   Local nLoops    := 0
   Local _lRet     := lLoop := .T.
   Local cCnpj     := oEmitente:_CNPJ:TEXT
   Local cNome     := PadR( oEmitente:_XNOME:TEXT, TamSX3(Iif(cTipEnt=="F","A2_NOME","A1_NOME"))[1] )
   Local cNRed     := PadR( Iif( Type("oEmitente:_XFANT:TEXT") <> "U", oEmitente:_XFANT:TEXT, oEmitente:_XNOME:TEXT ), TamSX3(Iif(cTipEnt=="F","A2_NREDUZ","A1_NREDUZ"))[1] )
   Local cEnd      := PadR( AllTrim( oEmitente:_ENDEREMIT:_XLGR:TEXT ), TamSX3(Iif(cTipEnt=="F","A2_END","A1_END"))[1] )
   Local cCep      := PadR( oEmitente:_ENDEREMIT:_CEP:TEXT, TamSX3(Iif(cTipEnt=="F","A2_CEP","A1_CEP"))[1] )
   Local cBairro   := PadR( oEmitente:_ENDEREMIT:_XBAIRRO:TEXT, TamSX3(Iif(cTipEnt=="F","A2_BAIRRO","A1_BAIRRO"))[1] )
   Local cEst      := oEmitente:_ENDEREMIT:_UF:TEXT
   Local cMun      := PadR( oEmitente:_ENDEREMIT:_XMUN:TEXT, TamSX3(Iif(cTipEnt=="F","A2_MUN","A1_MUN"))[1] )
   Local cMunIbge  := SubStr( oEmitente:_ENDEREMIT:_CMUN:TEXT, 3, 5 )
   Local cTel      := PadR( Iif( Type("oEmitente:_ENDEREMIT:_FONE") <> "U", oEmitente:_ENDEREMIT:_FONE:TEXT, " " ), TamSX3(Iif(cTipEnt=="F","A2_TEL","A1_TEL"))[1] )
   Local cInscr    := PadR( oEmitente:_IE:TEXT, TamSX3(Iif(cTipEnt=="F","A2_INSCR","A1_INSCR"))[1] )
   Local cPais     := Iif( Type("oEmitente:_ENDEREMIT:_CPAIS:TEXT") <> "U", oEmitente:_ENDEREMIT:_CPAIS:TEXT, "1058" )
   Local nOpt      := 0
   Local nX  := 0
   Local oEnChoice
   Local oSize
   Local _cSX3  := GetNextAlias()
   Private oDlg
   Private Inclui      := .T.
   Private lMsErroAuto := .F.
   Private lCGCValido  := .F.
   Private aCmps       := {}
   Private LINTLOX     := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" efetua o cadastro automatico de fornecedor/cliente")
   aArea := GetArea()
   // Define o código a ser utilizado
   If cTipEnt == "F"
      cQuery := "SELECT MAX(A2_COD) CODIGO FROM "+ RetSqlName("SA2") +" WHERE A2_FILIAL = '"+ xFilial("SA2") +"' AND A2_COD <= '"+ cCodFMax +"' "
   Else
      cQuery := "SELECT MAX(A1_COD) CODIGO FROM "+ RetSqlName("SA1") +" WHERE A1_FILIAL = '"+ xFilial("SA1") +"' AND A1_COD <= '"+ cCodCMax +"' "
   Endif
   TCQuery cQuery New Alias ( cAliasCad := GetNextAlias() )
   cCod := (cAliasCad)->CODIGO
   (cAliasCad)->( DbCloseArea() )
   dbSelectArea( cEntidade )
   dbSetOrder(1)
   While lLoop
      If dbSeek( xFilial( cEntidade ) + cCod )
         nLoops++
         cCod := Soma1( cCod )
      Else
         lLoop := .F.
      EndIf
      If lLoop .And. nLoops == 100 // Tento encontrar 100 códigos que não existam e que estejam na sequencia
         lLoop := .F.
         cCod := Space(6)
      EndIf
   End
   RestArea( aArea )
   If cTipEnt == "F"
      aEdit := {"A2_COD","A2_LOJA","A2_NOME","A2_NREDUZ","A2_END","A2_EST","A2_MUN","A2_COD_MUN","A2_CEP","A2_BAIRRO","A2_CGC","A2_TIPO","A2_PAIS","A2_CODPAIS","A2_TEL","A2_INSCR"}
   Else
      aEdit := {"A1_COD","A1_LOJA","A1_NOME","A1_NREDUZ","A1_END","A1_EST","A1_MUN","A1_COD_MUN","A1_CEP","A1_BAIRRO","A1_CGC","A1_TIPO","A1_PAIS","A1_CODPAIS","A1_TEL","A1_INSCR"}
   Endif
   ///*dbSelectArea("SX3")
   //dbSetOrder(1)
   //dbSeek(cEntidade)
   //
   //While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == cEntidade
   //
   //If X3Usado( SX3->X3_CAMPO )
   //
   //aAdd( aAcho, SX3->X3_CAMPO )
   //
   //If X3Obrigat( SX3->X3_CAMPO ) .Or. aScan( aEdit, {|o| o == AllTrim( SX3->X3_CAMPO ) } ) > 0
   //aAdd( aCpos, SX3->X3_CAMPO )
   //EndIf
   //
   //EndIf
   //
   //SX3->( dbSkip() )
   //End*/
   OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
   lOpen := Select(_cSX3) > 0
   If (lOpen)
      dbSelectArea(_cSX3)
      (_cSX3)->(dbSetOrder(1))
      (_cSX3)->(dbSeek(cEntidade))
      While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == cEntidade )
         If (X3USO(&("(_cSX3)->X3_USADO")))
            aAdd( aAcho, &("(_cSX3)->X3_CAMPO") )
            If X3Obrigat( &("(_cSX3)->X3_CAMPO") ) .Or. aScan( aEdit, {|o| o == AllTrim( &("(_cSX3)->X3_CAMPO") ) } ) > 0
               aAdd( aCpos, &("(_cSX3)->X3_CAMPO") )
            Endif
         EndIf
         (_cSX3)->(DBSkip())
      EndDo
   Endif
   (_cSX3)->(dbCloseArea())
   oSize := FwDefSize():New()       //Criação de objeto para tamanhos pre definidos
   oSize:AddObject( "MGET", 090, 090, .T., .T. ) //Criação do tamanho do MsMGet
   oSize:lProp := .T.        //Variavel de valor proporcional
   oSize:Process()         //Processamento da proporção dos tamanhos
   DEFINE MSDIALOG oDlg TITLE "Cadastrar "+ Iif( cTipEnt=="F"," fornecedor"," cliente" ) FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
   dbselectarea(cEntidade)
   RegToMemory( cEntidade, .T.)
   oEnChoice:= MsMGet():New(  cEntidade, 0, 3, , , ,aAcho , ;
   { oSize:GetDimension("MGET","LININI"),;
   oSize:GetDimension("MGET","COLINI"),;
   oSize:GetDimension("MGET","LINEND"),;
   oSize:GetDimension("MGET","COLEND")},;
   aCpos, 1, , , ,oDlg, .F., .T. )
   For nX := 1 To Len( aCpos )
      Do Case
         Case "_COD" $ aCpos[ nX ].And.!"_COD_MUN" $ aCpos[ nX ].And.!"_CODPAIS" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cCod
         Case "_LOJA" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cLoja
         Case "_NOME" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cNome
         Case "_NREDUZ" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cNRed
         Case "_END" $ aCpos[ nX ] .And. !"_NR_END" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := AllTrim( cEnd )
         Case "_NR_END" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := PadR( AllTrim( oEmitente:_ENDEREMIT:_NRO:TEXT ), 6 )
         Case "_EST" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cEst
         Case "_MUN" $ aCpos[ nX ].And.!"_COD_MUN" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := AllTrim( cMun )
         Case "_COD_MUN" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cMunIbge
         Case "_CEP" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cCep
         Case "_BAIRRO" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := AllTrim( cBairro )
         Case "_CGC" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cCnpj
         Case "_TIPO" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := cTipo
         Case "_PAIS" $ aCpos[ nX ].And.!"_CODPAIS" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := Left( cPais, 3 )
         Case "_CODPAIS" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := "0"+ cPais
         Case "_TEL" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := AllTrim( cTel )
         Case "_INSCR" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := AllTrim( cInscr )
         Case "_NATUREZ" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := "204001    "
         Case "_CONTA" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := "211000001           "
         Case "_TPESSOA" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := "OS"
         Case "_CONTRIB" $ aCpos[ nX ]
            &("M->"+ aCpos[ nX ] ) := "1"
      EndCase
   Next
   ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnchoiceBar( oDlg, bOK, bCancel, .F., aButtons ) } )
   If nOpt == 1
      Begin Transaction
         PARAMIXB1 := {}
         For nX := 1 To Len( aCpos )
            aAdd( PARAMIXB1, { aCpos[ nX ], &("M->"+ aCpos[ nX ] ), Nil } )
         Next
         If cTipEnt == "F"
            MSExecAuto( { | x, y | MATA020( x, y ) }, PARAMIXB1, PARAMIXB2 )
         Else
            MSExecAuto( { | x, y | MATA030( x, y ) }, PARAMIXB1, PARAMIXB2 )
         EndIf
         _lRet := !lMsErroAuto
         If lMsErroAuto
            If MsgYesNo("Ocorreu um problema na execução automática. Deseja ver o erro?")
               MostraErro()
            EndIf
         EndIf
      End Transaction
   Else
      _lRet := .F.
   EndIf
Return _lRet
//----------------------------------------------------------
// Remove um pedido de compras anteriormente associado
//----------------------------------------------------------
Static Function SXSF_041( nTipo )
   Local _nV   := 0
   Local nPPco := aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_PC" } )
   Local nPPit := aScan( oGetDad:aHeader, { |o| AllTrim( o[2] ) == "ZX2_ITEMPC" } )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Remove um pedido de compras anteriormente associado")
   If nTipo == 1
      oGetDad:aCols[ oGetDad:nAt ][ nPPco ] := Space( Len( SC7->C7_NUM ) )
      oGetDad:aCols[ oGetDad:nAt ][ nPPit ] := Space( Len( SC7->C7_ITEM ) )
   Else
      For _nV := 1 To Len( oGetDad:aCols )
         oGetDad:aCols[ _nV ][ nPPco ] := Space( Len( SC7->C7_NUM ) )
         oGetDad:aCols[ _nV ][ nPPit ] := Space( Len( SC7->C7_ITEM ) )
      Next
   EndIf
   oGetDad:Refresh()
Return
//----------------------------------------------------------
// Faz a avaliação dos produtos sem amarração no SA5/SA7
//----------------------------------------------------------
User Function SXUF_014()
   Local nNoTes := 0
   Local nNoPrd := 0
   Local cQuery := ""
   Local cAlias := ""
   Local cTpNf  := ZX1->ZX1_TIPO
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Faz a avaliacao dos produtos sem amarracao no SA5/SA7")
   If ZX1->ZX1_TPDOC == "CTE"
      MsgAlert("Associar produtos apenas para NF-e")
      Return
   EndIf
   If ZX1->ZX1_STATUS == "9"
      MsgAlert("Documento cancelado no Sefaz")
      Return( .F. )
   ElseIf ZX1->ZX1_STATUS == "8"
      MsgAlert("Esta nota já foi recusada, não pode mais ser alterada")
      Return( .F. )
   ElseIf ZX1->ZX1_STATUS == "2"
      MsgAlert("Esta nota já foi classificada")
      Return( .F. )
   EndIf
   cQuery := "SELECT ZX2_COD, ZX2_CODFOR, ZX2_DESCF, R_E_C_N_O_, ZX2_TES FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' '"
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   While !(cAlias)->( Eof() )
      If Empty( (cAlias)->ZX2_COD )
         cCodProd := Space( TamSX3("B1_COD")[1] )
         If !Empty( (cAlias)->ZX2_CODFOR )
            If cTpNf $ "CN"
               SA5->( dbSetOrder(14) )
            Else
               SA7->( dbSetOrder(3) )
            EndIf
            If ( cTpNf $ "CN" .And. SA5->( dbSeek( xFilial("SA5") + ZX1->ZX1_CLIFOR + ZX1->ZX1_LOJA + (cAlias)->ZX2_CODFOR ) ) ) .Or.;
               ( cTpNf $ "DB" .And. SA7->( dbSeek( xFilial("SA7") + ZX1->ZX1_CLIFOR + ZX1->ZX1_LOJA + (cAlias)->ZX2_CODFOR ) ) )
               // Usa o código cadastrado na tabela SA5 ou SA7
               cCodProd := Iif( cTpNf $ "CN", SA5->A5_PRODUTO, SA7->A7_PRODUTO )
            Else
               // Incluir item no cadastro Produto x Fornecedor (SA5) ou Produto x Cliente (SA7)
               cCodProd := SXSF_030( (cAlias)->ZX2_CODFOR, (cAlias)->ZX2_DESCF, .T., cTpNf )
            EndIf
         EndIf
         If !Empty( cCodProd )
            SB1->( dbSetOrder(1) )
            SB1->( dbSeek( xFilial("SB1") + cCodProd ) )
            ZX2->( dbGoTo( (cAlias)->R_E_C_N_O_ ) )
            ZX2->( RecLock("ZX2",.F.) )
            ZX2->ZX2_COD := cCodProd
            ZX2->ZX2_TES := Iif( Empty( ZX2->ZX2_TES ), SB1->B1_TE, ZX2->ZX2_TES )
            If !Empty( SB1->B1_SEGUM ) .And. SB1->B1_CONV > 0
               ZX2->ZX2_QUANT  := ConvUm( cCodProd, 0, ZX2->ZX2_QUANT, 1 )
               ZX2->ZX2_VUNIT  := Round( ZX2->ZX2_VUNIT / ConvUm( cCodProd, 0, ZX2->ZX2_QUANT, 1 ), TamSX3("ZX2_VUNIT")[2] )
               ZX2->ZX2_UM     := SB1->B1_UM
            EndIf
            ZX2->( MsUnLock() )
         Else
            nNoPrd++
         EndIf
         If Empty( (cAlias)->ZX2_TES )
            nNoTes++
         EndIf
      Else
         If Empty( (cAlias)->ZX2_TES )
            nNoTes++
         EndIf
      EndIf
      (cAlias)->( dbSkip() )
   End
   (cAlias)->( DbCloseArea() )
   // Verifica se pode mudar de status (preenchidos todos os produtos e todos os tipos de entrada)
   cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' ' AND ( ZX2_COD = ' ' OR ZX2_TES = ' ' )"
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   ZX1->( RecLock("ZX1",.F.) )
   ZX1->ZX1_STATUS := Iif( (cAlias)->TOT == 0, "0", "3" )
   ZX1->( MsUnLock() )
   (cAlias)->( DbCloseArea() )
Return
//------------------------------
// Recusa de documento fiscal
//------------------------------
User Function SXUF_015()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Recusa de documento fiscal")
   If ZX1->ZX1_STATUS $ '2'
      MsgAlert("Documento já foi classificado, não é possível recusar!")
      Return(.F.)
   EndIf
   If MsgYesNo("Tem certeza que quer recusar o documento e manifestar ao Sefaz?")
      // Faz o manifesto de operação não reconhecida
      SXSF_054( ZX1->ZX1_CHVNFE, '210220', SM0->M0_CGC )
      // Atualiza o status do documento
      ZX1->( RecLock( "ZX1", .F. ) )
      ZX1->ZX1_STATUS := "8"
      ZX1->( MsUnLock() )
   EndIf
Return
//-------------------------
// Gera pré-nota de NF-e
//-------------------------
User Function SXUF_011()
   Local cQuery := ""
   Local cAlias := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Gera pre-nota de NF-e")
   cQuery := "SELECT R_E_C_N_O_ FROM "+ RetSqlName("ZX1") +" WHERE ZX1_OK = '"+ cMark +"' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   If (cAlias)->( Eof() )
      SXSF_046()
   Else
      While !(cAlias)->( Eof() )
         ZX1->( dbGoTo( (cAlias)->R_E_C_N_O_ ) )
         SXSF_046()
         (cAlias)->( dbSkip() )
      End
   EndIf
   (cAlias)->( DbCloseArea() )
Return
//-------------------------
// Gera pré-nota de NF-e
//-------------------------
Static Function SXSF_046()
   Local cTipDoc := ZX1->ZX1_TPDOC  // Tipo de documento (NF-e ou CT-e)
   Local lNoOk   := .F.
   Local cAlias  := ""
   Local cQuery  := ""
   Local cCodRet := ""
   Local aCabec    := {}
   Local aLinha    := {}
   Local aItens    := {}
   Private lMsErroAuto := .F.
   Private lMsHelpAuto := .F.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Gera pre-nota de NF-e")
   SF1->( dbSetOrder(8) )
   If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_CHVNFE ) )
      MsgAlert("Nota fiscal ou pré nota já foi gerada no sistema!")
      Return(.F.)
   EndIf
   If cTipDoc != "NFE"
      MsgAlert("Documento não é nota fiscal!")
      Return(.F.)
   EndIf
   //cCodRet := SXSF_011( ZX1->ZX1_CHVNFE, cIdEnt, .T. ) // Retorna situação no Sefaz
   cCodRet := SXSF_055( ZX1->ZX1_CHVNFE, .F. ) // Verifica se nota está disponível
   If cCodRet == "101" // Rejeição
      RecLock("ZX1",.F.)
      ZX1->ZX1_STATUS := "9"
      MsUnLock()
      Return( .F. )
   EndIf
   // Verifica se o código de produto foi informado (a tes não é necessária para a pré-nota
   cQuery := "SELECT COUNT(*) AS TOT FROM " + RetSqlName("ZX2")
   cQuery += " WHERE ZX2_COD  = ' '"
   cQuery += " AND ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' "
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   lNoOk := (cAlias)->TOT > 0
   (cAlias)->( DbCloseArea() )
   If lNoOk // Tem itens a serem revisados, ajusta o status
      ZX1->( RecLock("ZX1",.F.) )
      ZX1->ZX1_STATUS := "3"
      ZX1->( MsUnLock() )
      Return(.F.)
   EndIf
   cQuery := "SELECT * FROM "+ RetSqlName("ZX2")
   cQuery += " WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' "
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   While !(cAlias)->( Eof() )
      aLinha := {}
      aAdd( aLinha, { "D1_ITEM"   , Strzero( Len( aItens ) + 1, TamSX3("D1_ITEM")[1] ), Nil, Nil } )
      aAdd( aLinha, { "D1_COD"    , (cAlias)->ZX2_COD   , Nil, Nil } )
      aAdd( aLinha, { "D1_QUANT"  , (cAlias)->ZX2_QUANT , Nil, Nil } )
      aAdd( aLinha, { "D1_VUNIT"  , (cAlias)->ZX2_VUNIT , Nil, Nil } )
      aAdd( aLinha, { "D1_TOTAL"  , (cAlias)->ZX2_TOTAL , Nil, Nil } )
      If !Empty( (cAlias)->ZX2_PERICM )
         aAdd( aLinha, { "D1_VALICM" , (cAlias)->ZX2_VALICM, Nil, Nil } )
         aAdd( aLinha, { "D1_PICM"   , (cAlias)->ZX2_PERICM, Nil, Nil } )
         aAdd( aLinha, { "D1_BASEICM", (cAlias)->ZX2_BASICM, Nil, Nil } )
      EndIf
      If !Empty( (cAlias)->ZX2_VICMST )
         aAdd( aLinha, { "D1_ICMSRET", (cAlias)->ZX2_VICMST, Nil, Nil } )
      EndIf
      If !Empty( (cAlias)->ZX2_PERIPI )
         aAdd( aLinha, { "D1_VALIPI" , (cAlias)->ZX2_VALIPI, Nil, Nil } )
         aAdd( aLinha, { "D1_IPI"    , (cAlias)->ZX2_PERIPI, Nil, Nil } )
         aAdd( aLinha, { "D1_BASEIPI", (cAlias)->ZX2_BASIPI, Nil, Nil } )
      EndIf
      If !Empty( (cAlias)->ZX2_VALII )
         aAdd( aLinha, { "D1_II", (cAlias)->ZX2_VALII, Nil, Nil } )
      EndIf
      If !Empty( (cAlias)->ZX2_PC )
         aAdd( aLinha, { "D1_PEDIDO", (cAlias)->ZX2_PC    , Nil, Nil } )
         aAdd( aLinha, { "D1_ITEMPC", (cAlias)->ZX2_ITEMPC, Nil, Nil } )
      EndIf
      If !Empty( (cAlias)->ZX2_LOTECT )
         aAdd( aLinha, { "D1_LOTECTL", (cAlias)->ZX2_LOTECT, Nil, Nil } )
         aAdd( aLinha, { "D1_LOTEFOR", (cAlias)->ZX2_LOTECT, Nil, Nil } )
         aAdd( aLinha, { "D1_DTVALID", StoD( (cAlias)->ZX2_DTVLOT ), Nil, Nil } )
         aAdd( aLinha, { "D1_DFABRIC", Iif( Empty( (cAlias)->ZX2_DTFLOT ), dDataBase, StoD( (cAlias)->ZX2_DTFLOT ) ), Nil, Nil } )
      EndIf
      aAdd( aItens, aLinha )
      (cAlias)->( dbSkip() )
   End
   (cAlias)->( dbCloseArea() )
   aAdd( aCabec, { "F1_TIPO"   , ZX1->ZX1_TIPO  , Nil, Nil } )
   aAdd( aCabec, { "F1_FORMUL" , "N"            , Nil, Nil } )
   aAdd( aCabec, { "F1_DOC"    , ZX1->ZX1_DOC   , Nil, Nil } )
   aAdd( aCabec, { "F1_CHVNFE" , ZX1->ZX1_CHVNFE, Nil, Nil } )
   aAdd( aCabec, { "F1_SERIE"  , ZX1->ZX1_SERIE , Nil, Nil } )
   aAdd( aCabec, { "F1_EMISSAO", ZX1->ZX1_EMISSA, Nil, Nil } )
   aAdd( aCabec, { "F1_FORNECE", ZX1->ZX1_CLIFOR, Nil, Nil } )
   aAdd( aCabec, { "F1_LOJA"   , ZX1->ZX1_LOJA  , Nil, Nil } )
   aAdd( aCabec, { "F1_ESPECIE", ZX1->ZX1_ESPECI, Nil, Nil } )
   Begin Transaction
      MSExecAuto( { | v,w,x,y,z | MATA140( v,w,x,y,z ) }, aCabec, aItens, 3, .F., 1 )
      If lMsErroAuto
         DisarmTran()
         If MsgYesNo("Ocorreu um problema na execução automática. Deseja ver o erro?")
            MostraErro()
         EndIf
      Else
         SF1->( dbSetOrder(1) )
         If SF1->( dbSeek( xFilial("SF1") + ZX1->ZX1_DOC + ZX1->ZX1_SERIE + ZX1->ZX1_CLIFOR + ZX1->ZX1_LOJA ) )
            ZX1->( RecLock("ZX1",.F.) )
            ZX1->ZX1_STATUS := "1" // Pré-Nota incluída
            ZX1->( MsUnLock() )
            SF1->( RecLock("SF1",.F.) )
            SF1->F1_CHVNFE := ZX1->ZX1_CHVNFE
            SF1->( MsUnLock() )
         EndIf
      EndIf
   End Transaction
Return
//-------------------------------------------------------------------
// Selecionar condição de pagamento dos pedidos de compra informados
//-------------------------------------------------------------------
Static Function SXSF_045( aOptions )
   Local oDlgPgt
   Local oListBox1
   Local aListBox1 := {}
   Local cOptEsc   := Space(3)
   Local nX  := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Selecionar condicao de pagamento dos pedidos de compra informados")
   DEFINE MSDIALOG oDlgPgt TITLE "Condições de Pagamento" FROM C(327),C(448) TO C(456),C(869) PIXEL
   @ C(003),C(004) Say "Várias condições de pagamento nos pedidos de compras selecionados. Escolha uma das opções." Size C(203),C(015) COLOR CLR_BLACK PIXEL OF oDlgPgt
   @ C(027),C(162) Button "Cancelar" Size C(037),C(012) Action( cOptEsc := aOptions[ 1, 2 ], oDlgPgt:End() ) PIXEL OF oDlgPgt
   @ C(044),C(162) Button "Selecionar" Size C(037),C(012) Action( cOptEsc := aOptions[ oListBox1:nAt, 2 ], oDlgPgt:End() ) PIXEL OF oDlgPgt
   For nX := 1 To Len( aOptions )
      aAdd( aListBox1, { aOptions[ nX, 1 ], aOptions[ nX, 2 ], Posicione("SE4", 1, xFilial("SE4") + aOptions[ nX, 2 ], "E4_DESCRI") } )
   Next
   @ C(021),C(005) ListBox oListBox1 Fields HEADER "Pedido","Condição","Descrição da condição" Size C(147),C(036) Of oDlgPgt Pixel ColSizes 20,80
   oListBox1:SetArray( aListBox1 )
   oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ], aListBox1[ oListBox1:nAT, 03 ] } }
   ACTIVATE MSDIALOG oDlgPgt CENTERED
Return( cOptEsc )
//-------------------------------
// Tela de conferência das TES
//-------------------------------
User Function SXUF_016( cAlias, nReg, nOpcx )
   Local nRet      := 0
   Local _nX       := 0
   Local nPosRec   := 0
   Local nPosTes   := 0
   Local aArea     := GetArea()
   Private oDlg
   Private aHeader := {}
   Private aCols   := {}
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Tela de conferencia das TES")
   If ZX1->ZX1_STATUS == "9"
      MsgAlert("Documento cancelado no Sefaz")
      Return( .F. )
   ElseIf ZX1->ZX1_STATUS == "8"
      MsgAlert("Esta nota já foi recusada, não pode mais ser alterada")
      Return( .F. )
   ElseIf ZX1->ZX1_STATUS == "5"
      MsgAlert("Este documento é um resumo, ainda não foi realizado o download do XML")
      Return( .F. )
   ElseIf ZX1->ZX1_STATUS == "2"
      MsgAlert("Esta nota já foi classificada")
      Return( .F. )
   EndIf
   FillGetDados(nOpcx,"ZX2",1,,,,{"ZX2_FILIAL","ZX2_CHVNFE","ZX2_PC","ZX2_ITEMPC"},,,,{|| SXSF_032() },.F.,,,,,,)
   aSize := MsAdvSize()
   aObjects := {}
   AAdd( aObjects, { 100, 050, .t., .t. } )
   AAdd( aObjects, { 100, 050, .t., .t. } )
   aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
   aPosObj := MsObjSize( aInfo, aObjects )
   DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
   RegToMemory( cAlias, .F., .F. )
   EnChoice( cAlias, nReg, nOpcx, , , , , aPosObj[1],,3,,,)
   MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"U_SXUF_017","","",,,,,,,,,,,)
   oDlg:lMaximized := .T.
   ACTIVATE MSDIALOG oDlg On INIT SXSF_033( oDlg,{|| nRet:=1,oDlg:End()},{|| nRet:=0,oDlg:End()},nOpcx)
   If nRet == 1
      nPosRec := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_REC_WT" } )
      nPosTes := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_TES" } )
      nPosPrd := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_COD" } )
      If nPosRec > 0
         For _nX := 1 To Len( aCols )
            ZX2->( dbGoTo( aCols[ _nX, nPosRec ] ) )
            ZX2->( RecLock("ZX2",.F.) )
            ZX2->ZX2_COD := aCols[ _nX, nPosPrd ]
            ZX2->ZX2_TES := aCols[ _nX, nPosTes ]
            ZX2->( MsUnLock() )
         Next
         RestArea( aArea )
      EndIf
      // Verifica se pode mudar de status (preenchidos todos os produtos e todos os tipos de entrada)
      If ZX1->ZX1_TPDOC == "CTE" .And. ZX1->ZX1_TIPO == "C"
         cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' ' AND ZX2_TES = ' ' "
      Else
         cQuery := "SELECT COUNT(*) TOT FROM "+ RetSqlName("ZX2") +" WHERE ZX2_CHVNFE = '"+ ZX1->ZX1_CHVNFE +"' AND D_E_L_E_T_ = ' ' AND ( ZX2_COD = ' ' OR ZX2_TES = ' ' )"
      EndIf
      TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
      ZX1->( RecLock("ZX1",.F.) )
      ZX1->ZX1_STATUS := Iif( (cAlias)->TOT == 0, "0", "3" )
      ZX1->( MsUnLock() )
      (cAlias)->( DbCloseArea() )
   EndIf
Return( nOpcx )
//------------------------------------------------------
// Valida a linha atual da tela de conferência das TES
//------------------------------------------------------
User Function SXUF_017()
   Local nPosTes := 0
   Local lRet    := .T.
   Local aArea   := GetArea()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Valida a linha atual da tela de conferencia das TES")
   nPosTes := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_TES" } )
   If nPosTes > 0 .and. ReadVar() = "ZX2_TES"
      dbSelectArea("SF4")
      dbSetOrder(1)
      If !Empty( aCols[ n, nPosTes ] )
         If !dbSeek( xFilial("SF4") + aCols[ n, nPosTes ] )
            MsgAlert("TES informado não existe no cadastro")
            lRet := .F.
         Else
            If SF4->F4_MSBLQL == "1"
               MsgAlert("TES bloqueado para uso!")
               lRet := .F.
            ElseIf SF4->F4_TIPO != "E"
               MsgAlert("TES informado não é de entrada!")
               lRet := .F.
            EndIf
         EndIf
      Else
         MsgAlert("Informar a TES no item "+ cValToChar(n) )
      EndIf
   elseif ReadVar() = "ZX2_COD"

      nPosPrd := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_COD" } )
      If nPosPrd > 0
         dbSelectArea("SB1")
         dbSetOrder(1)
         If !Empty( aCols[ n, nPosPrd ] )
            If !dbSeek( xFilial("SB1") + aCols[ n, nPosPrd ] )
               MsgAlert("Produto informado não existe no cadastro")
              lRet := .F.
            Else
              If SB1->B1_MSBLQL == "1"
                  MsgAlert("Produto bloqueado para uso!")
                  lRet := .F.
              EndIf
           EndIf
         Else
           MsgAlert("Informar o Produto no item "+ cValToChar(n) )
         EndIf
      EndIf
   Endif
   RestArea( aArea )
Return( lRet )
//*******************************************************************************
// Job que verifica a situação da nota via chave de acesso da base de XML local
//*******************************************************************************
User Function SXUF_019( aParam )
   Prepare Environment Empresa aParam[01] Filial aParam[02] Modulo "COM" tables "ZX1","SX6"
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Job que verifica a situacao da nota via chave de acesso da base de XML local")
   Conout( "Rotina SXUF_019()" )
   Conout( "Empresa logada: " + aParam[01] )
   Conout( "Filial logada: " + aParam[02] )
   Conout( "SXUF_019 - " + DtoC( Date() ) + " - " + Time() + " - Processando verificação de chaves na Sefaz..." )
   SXSF_047()
   Conout( "SXUF_019 - Verificação finalizada!" )
   Reset Environment
Return NIL
//***********************************************************************
// Chamado pelo Job de verificação das chaves de acesso
//***********************************************************************
Static Function SXSF_047()
   Local cQuery  := ""
   Local cAlias  := ""
   Local cIdEnt  := ""
   Local cLinhas := ""
   Local cTab1   := ""
   Local lTss    := .T.
   Local aRet    := {}
   Local nDias   := SuperGetMv("SOL_XML014",.F., 7 )
   Local cMailTo := SuperGetMv("SOL_XML015",.F., "" )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Chamado pelo Job de verificacao das chaves de acesso")
   If CTIsReady()
      cIdEnt := SXSF_012() // Retorna o código da Entidade no TSS
      If !Empty(cIdEnt)
         cTab1 := "<html><head></head><body><p><b>Verificação Agendada de Notas Fiscais Eletrônicas</b></p><br />"
         cTab1 += "<table width='100%'><tr><th>Nota Fiscal</th><th>Série</th><th>Emissão</th><th>Cli/For</th>"
         cTab1 += "<th>Nome</th><th>Retorno</th><th>Situação</th><th>Chave</th></tr>"
         cQuery := "SELECT F1_FILIAL, F1_CHVNFE, F1_DOC, F1_SERIE, F1_EMISSAO, F1_FORNECE, F1_LOJA "
         cQuery += " FROM "+ RetSqlName("SF1")
         cQuery += " WHERE F1_FILIAL='"+ xFilial("F1") +"' "
         cQuery += " AND D_E_L_E_T_ = ' ' "
         cQuery += " AND F1_EMISSAO > '"+ DtoS( dDataBase - nDias ) +"' "
         cQuery += " AND F1_CHVNFE <> ' ' "
         TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
         (cAlias)->( dbGotop() )
         While !(cAlias)->( Eof() )
            // aRet = [1]Ambiente, [2]Código, [3]Situação
            aRet := SXSF_011( (cAlias)->F1_CHVNFE, cIdEnt, .T., .T. )
            If aRet[1] == 1 .And. aRet[2] != "100"
               cLinhas += "<tr><td>"+ (cAlias)->F1_DOC +"</td>"
               cLinhas += "<td>"+ (cAlias)->F1_SERIE +"</td>"
               cLinhas += "<td>"+ DtoC( StoD( (cAlias)->F1_SERIE ) ) +"</td>"
               cLinhas += "<td>"+ (cAlias)->F1_FORNECE +"/"+(cAlias)->F1_LOJA +"</td>"
               cLinhas += "<td>"+ Posicione("SA2",1,(cAlias)->F1_FILIAL + (cAlias)->F1_FORNECE + (cAlias)->F1_LOJA,"A2_NREDUZ") +"</td>"
               cLinhas += "<td>"+ aRet[2] +"</td>"
               cLinhas += "<td>"+ aRet[3] +"</td>"
               cLinhas += "<td>"+ (cAlias)->F1_CHVNFE +"</td></tr>"
            EndIf
            (cAlias)->( dbSkip() )
         End
         (cAlias)->( dbCloseArea() )
      Else
         lTss := .F.
         cLinhas += "<tr><td>Não foi possivel identificar a entidade no TSS</td></tr>"
      EndIf
   Else
      lTss := .F.
      cLinhas += "<tr><td>O serviço do TSS está indisponível ou não está configurado</td></tr>"
   EndIf
   If !Empty( cLinhas )
      If lTss
         cLinhas := cTab1 + cLinhas +"</table></body></html>"
      Else
         cLinhas := "<html><head></head><body><table width='100%'><tr><th>Problemas na conexão ao TSS</th></tr>"+ cLinhas +"</table></body></html>"
      EndIf
      If !Empty( cMailTo )
      cAssunto := "Schedule Chave Sefaz - "+ Iif( lTss, "Existe(m) nota(s) com problema!", "Problema no TSS" )
         SXSF_048( cLinhas, cMailTo, "", cAssunto )
      EndIf
   EndIf
Return
//*********************************************************
// Faz o envio de e-mail com as notas canceladas no sefaz
//*********************************************************
Static Function SXSF_048( cBody, cEmailTo, cMailCC, cAssunto, cMailFrom )
   Local cServer   := AllTrim( GetMV("MV_RELSERV") )
   Local cAccount  := AllTrim( GetMV("MV_RELACNT") )
   Local cPassword := AllTrim( GetMV("MV_RELPSW")  )
   //Local cEmailFrom:= AllTrim( GetMV("MV_RELACNT") )
   Local lAuth     := GetMV("MV_RELAUTH")
   Local lResult   := .F.
   Local cError    := ""
   Default cMailFrom := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Faz o envio de e-mail com as notas canceladas no sefaz")
   CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult
   If lResult .And. lAuth
      lResult := MailAuth( cAccount, cPassword )
      If !lResult
         GET MAIL ERROR cError
         Conout("SXUF_001 - Erro de autenticacao email : "+ cError )
         Return Nil
      Endif
   Else
      If !lResult
         GET MAIL ERROR cError
         Conout("SXUF_001 - Erro de conexao com servidor SMTP : "+ cError )
         Return Nil
      Endif
   EndIf
   If lResult
      SEND MAIL;
      FROM cAccount;
      TO cEmailTo;
      CC cMailCC;
      SUBJECT cAssunto;
      BODY cBody;
      RESULT lResult
      If !lResult
         GET MAIL ERROR cError
         Conout("SXUF_001 - Erro no envio do e-mail : "+ cError )
      EndIf
      DISCONNECT SMTP SERVER
   Else
      Conout('SXUF_001 - Ocorreu um erro durante o envio do Email!')
   EndIf
Return
//*****************************************************
// Efetua o download de um arquivo específico
//*****************************************************
User Function SXUF_020()
   Local oDlgKey, oBtnOut, oBtnCon
   Local cChavNFe := space(44) //Iif( ZX1->ZX1_STATUS == '5' .And. ZX1->ZX1_TPDOC == 'NFE', ZX1->ZX1_CHVNFE, Space(44) )
   Local cChavCTe := space(44) //Iif( ZX1->ZX1_TPDOC == 'CTE', ZX1->ZX1_CHVNFE, Space(44) )
   Local nOpc     := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Efetua o download de um arquivo especifico")
   DEFINE MSDIALOG oDlgKey TITLE "Download XML" FROM 0,0 TO 150,305 PIXEL OF GetWndDefault()
   // Jorge Alberto - Solutio - 24/06/2019 - Desabilitando o campo para edição.
   @ 06,008 SAY "Informe a Chave de acesso da NF-e: " PIXEL OF oDlgKey
   @ 14,008 MSGET cChavNFe SIZE 140,10 PIXEL OF oDlgKey //WHEN Empty(cChavCTe)
   // Jorge Alberto - Solutio - 24/06/2019 - Incluindo o campo para que o usuário possa informar o CT-e.
   @ 32,008 SAY "Informe a Chave de acesso da CT-e: " PIXEL OF oDlgKey
   @ 40,008 MSGET cChavCTe SIZE 140,10 PIXEL OF oDlgKey //WHEN Empty(cChavNFe)
   @ 59,035 BUTTON oBtnCon PROMPT "&Download" SIZE 38,11 PIXEL ACTION (nOpc:=1,oDlgKey:End())
   @ 59,077 BUTTON oBtnOut PROMPT "&Sair" SIZE 38,11 PIXEL ACTION oDlgKey:End()
   ACTIVATE DIALOG oDlgKey CENTERED
   If nOpc == 1
      // Assis ssomente TESTE
      // IncProc("Aguarde, importando XML...")
      // U_SXUF_009( "C\Temp\", .F.,.T., .F. , "C\Temp\")
      // return
      // Assis
      U_SXUF_024(cChavNFe)
      Processa( {|| SXUF020A( cChavNFe, cChavCTe, .T. ) }, "Processando as requisições...", "Aguarde..." )
   EndIf
Return
User function LFMNUXML
   //Local cPasta:= cGetFile('Arquivos XML(*.XML)|*.XML','Buscar Xml de',0,'',.T., GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_NETWORKDRIVE,.F.,.T.)
   Local cPasta:= "C:\XMLTST\" // cGetFile('Arquivos XML(*.XML)|*.XML','Buscar Xml de',0,'',.T., ,.F.,.T.)
   Private oProcReg := MsNewProcess():New( {|| U_SXUF_009( cWorkDir + AllTrim(SM0->M0_CGC) + "\",,,,,oProcReg ) },"Importação do XML","Importando arquivos XML do diretório",.F. )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" dialogo de arquivos cPasta:="+cPasta)
   IncProc("Aguarde, importando XML...")
   //oProcReg := MsNewProcess():New( {|| U_SXUF_009( "", .T.,.T., .F. , cPasta) },"Importação do XML","Importando arquivos XML do diretório",.F. )
   

   oProcReg := MsNewProcess():New( {|| U_SXUF_009( "", .T.,.T., .F. , cPasta, oProcReg) },"Importação do XML","Importando arquivos XML do diretório",.F. )
   oProcReg:Activate()
   

   return
Static Function SXUF020A( cChavNFe, cChavCTe, lMens )
   Local nQtdXML   := 2
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" cChavNFe "+cChavNfe+" cChavCte "+cChavCTe)
   If !IsBlind()     
      ProcRegua( nQtdXML )
   Endif
   // Faz o download do arquivo XML da chave lida
   If !Empty( cChavNFe )
      If !IsBlind()     
         IncProc("Aguarde, realizando download NF-e...")
      Endif
      SXSF_055( cChavNFe )
   EndIf
   // Jorge Alberto - Solutio - 24/06/2019 - Download do CT-e
   // Faz o download do arquivo XML da chave lida
   
   If !Empty( cChavCTe )
      If !IsBlind()   
         IncProc("Aguarde, realizando download CT-e...")
      Endif
      U_SXUF_023( cChavCTe )
   EndIf

   // Importa o arquivo do diretório
   If !IsBlind()
      IncProc("Aguarde, importando XML...")
   Endif
   U_SXUF_009( "", .F., lMens, .F. )
   //SXUF_009( cDir, lRegua, lMens, lVldSef, cDirSouce )
Return
//*******************************************************
// Mostra as observações da nota fiscal
//*******************************************************
Static Function SXSF_049( cChave )
   Local cQuery := ""
   Local _cObs  := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Mostra as observacoes da nota fiscal")
   cQuery := "SELECT "
   If lORACLE
      cQuery += "SUBSTR(REPLACE(REPLACE(UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(ZX1_XMLAUT,1000,1)),CHR(13),''),CHR(10),''),268,8) ZX1_OBS "
   ElseIf lMSSQL
      cQuery += "ISNULL(CONVERT(VARCHAR(2047),CONVERT(VARBINARY(2047),ZX1_XMLAUT)),'') ZX1_OBS "
   EndIf
   cQuery += " FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"'"
   cQuery += "   AND ZX1_CHVNFE = '"+ cChave +"'"
   cQuery += "   AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   _cObs := (cAlias)->ZX1_OBS
   (cAlias)->( DbCloseArea() )
   Define MsDialog oDlg01 Title "Informacoes complementares da Nota"  From 001,001 TO 200,630 PIXEL
   @ 008,010 Say OemToAnsi("Observacoes") Size 050,008 of oDlg01  PIXEL
   @ 018,010 Get _cObs MEMO Size 300,050 of oDlg01 PIXEL HSCROLL READONLY
   @ 075,270 Button 'Ok' Size 030,010 of oDlg01 PIXEL Action ( oDlg01:End() )
   ACTIVATE MSDIALOG oDlg01 CENTERED
Return
//*************************************
// Exclusão do XML da base de dados
//*************************************
User Function SXUF_021()
   Local cChave := ZX1->ZX1_CHVNFE
   Local cSql   := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Exclusao do XML da base de dados")
   MsgAlert("Excluir o XML não afeta o lançamento do documento no sistema."+CHR(13)+CHR(10)+"Este XML pode ser re-importado a qualquer tempo.")
   If MsgYesNo("Tem certeza que quer excluir este XML da base?")
      cSql := "UPDATE "+ RetSqlName("ZX2") +" SET D_E_L_E_T_ = '*' WHERE ZX2_CHVNFE = '"+ cChave +"' AND D_E_L_E_T_ = ' ' "
      TcSqlExec( cSql )
      // Elimina o registro do cabeçalho
      ZX1->( RecLock( "ZX1", .F. ) )
      ZX1->( dbDelete() )
      ZX1->( MsUnLock() )
   EndIf
Return
//********************************************************************************
// Verifica as notas originais dos itens no retorno com nota referenciada
//********************************************************************************
Static Function SXSF_050( aNotRef, aItmRet, aDetPrd )
   Local aNfeRef := {}
   Local _aItens := {}
   Local _cNfRef := "("
   Local _nN     := 0
   Local _nG     := 0
   Local cQuery  := ""
   Local cAlias  := ""
   Local cCodPrf := ""
   Local cDescPrf:= ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Verifica as notas originais dos itens no retorno com nota referenciada")
   For _nN := 1 To Len( aNotRef )
      _cNfRef += "'"+ aNotRef[ _nN ]:TEXT +"',"
   Next
   _cNfRef := Left( _cNfRef, Len( _cNfRef ) - 1 ) + ")"
   cQuery := "SELECT F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, D2_ITEM, D2_COD, D2_QUANT, D2_PRCVEN, D2_CF "
   cQuery += "  FROM "+ RetSqlName("SF2") +" SF2 "
   cQuery += " INNER JOIN "+ RetSqlName("SD2") +" SD2 "
   cQuery += " ON F2_FILIAL = D2_FILIAL AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE AND F2_CLIENTE = D2_CLIENTE AND F2_LOJA = D2_LOJA "
   cQuery += " WHERE F2_CHVNFE IN "+ _cNfRef
   cQuery += "   AND SF2.D_E_L_E_T_ <> '*' AND SD2.D_E_L_E_T_ <> '*' "
   cQuery += "   AND F2_FILIAL = '"+ xFilial("SF2") +"' "
   cQuery += " ORDER BY F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, D2_ITEM "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   (cAlias)->( dbGotop() )
   While !(cAlias)->( Eof() )
      aAdd( _aItens, { F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, D2_ITEM, D2_COD, D2_QUANT, D2_PRCVEN, D2_CF } ) // Todos os itens das notas referenciadas
      (cAlias)->( dbSkip() )
   End
   (cAlias)->( dbCloseArea() )
   For _nN := 1 To Len( aDetPrd ) // Percorrer o array de itens do XML
      If aItmRet[ _nN ] // Se este item tem CFOP de devolução
         cCodPrf  := aDetPrd[ _nN ]:_PROD:_CPROD:TEXT
         cDescPrf := aDetPrd[ _nN ]:_PROD:_XPROD:TEXT
         If !Empty( cCodPrf )
            If cTipoNf $ "CN"
               SA5->( dbSetOrder(14) )
            Else
               SA7->( dbSetOrder(3) )
            EndIf
            If ( cTipoNf $ "CN" .And. SA5->( dbSeek( xFilial("SA5") + aRetEnt[ 1 ][ 1 ] + aRetEnt[ 1 ][ 2 ] + cCodPrf ) ) ) .Or. ( cTipoNf $ "DB" .And. SA7->( dbSeek( xFilial("SA7") + aRetEnt[ 1 ][ 1 ] + aRetEnt[ 1 ][ 2 ] + cCodPrf ) ) )
               // Usa o código cadastrado na tabela SA5/SA7
               cCodProd := Iif( cTipoNf $ "CN", SA5->A5_PRODUTO, SA7->A7_PRODUTO )
            Else
               // Incluir item no cadastro Produto x Fornecedor (SA5) / Cliente (SA7)
               cCodProd := SXSF_030( cCodPrf, cDescPrf, .F., cTipoNf )
            EndIf
         EndIf
         For _nG := 1 To Len( _aItens ) // Percorro o array dos itens das notas referenciadas
            // Se o preço na remessa foi igual ao do retorno e código do produto corresponder com o da nota de remessa
            If Val( aDetPrd[ _nN ]:_PROD:_VUNCOM:TEXT ) == _aItens[ _nG, 8 ] .And. cCodProd == _aItens[ _nG, 6 ]
               aAdd( aNfeRef, { _nN, _aItens[ _nG, 1 ], _aItens[ _nG, 2 ], _aItens[ _nG, 5 ], _aItens[ _nG, 6 ] } ) // Adiciono o item com as informações da nota
               Exit // Na primeira ocorrência já sai do loop
            EndIf
         Next
      EndIf
   Next
Return( aNfeRef )
//*********************************************************************
// Inicializador do browse do campo de nome do fornecedor ou cliente
//*********************************************************************
User Function SXUF_022( cTipo, CCliFor, cLoja )
   Local cNome := Left( Iif( cTipo $ "BD", Posicione("SA1",1,xFilial("SA1")+CCliFor+cLoja,"A1_NREDUZ"), Posicione("SA2",1,xFilial("SA2")+CCliFor+cLoja,"A2_NREDUZ") ), 30 )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Inicializador do browse do campo de nome do fornecedor ou cliente")
Return cNome
//*********************************************************************
// Função que extrai o certificado PEM do PFX
//*********************************************************************
Static Function SXSF_051( cFilePfx, cPass )
   Local cCert  := cWorkDir + AllTrim(SM0->M0_CGC) + "\certs\cert.pem"
   Local cError := ""
   Local lRet
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" extrai o certificado PEM do PFX")
   If !File( cCert )
      lRet := PFXCERT2PEM( cFilePfx, cCert, @cError, cPass )
      If !lRet
         MsgAlert("Não foi possível extrair o certificado PEM. [" + AllTrim( cError ) + "]" )
         cCert := ""
      EndIf
   EndIf
Return cCert
//*********************************************************************
// Função que extrai a chave privada PEM do PFX
//*********************************************************************
Static Function SXSF_052( cFilePfx, cPass )
   Local cKey   := cWorkDir + AllTrim(SM0->M0_CGC) + "\certs\key.pem"
   Local cError := ""
   Local lRet
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" extrai a chave privada PEM do PFX")
   If !File( cKey )
      lRet := PFXKEY2PEM( cFilePfx, cKey, @cError, cPass )
      If !lRet
         MsgAlert("Não foi possível extrair a chave privada PEM. [" + AllTrim( cError ) + "]")
         cKey := ""
      EndIf
   EndIf
Return cKey
//*********************************************************************
// Função que extrai a cadeia de certificação PEM do PFX
//*********************************************************************
Static function SXSF_053( cFilePfx, cPass )
   Local cCA    := cWorkDir + AllTrim(SM0->M0_CGC) + "\certs\ca.pem"
   Local cError := ""
   Local lRet
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" extrai a cadeia de certificacao PEM do PFX")
   If !File( cCA )
      lRet := PFXCA2PEM( cFilePfx, cCA, @cError, cPass )
      If !lRet
         MsgAlert("Não foi possível extrair a cadeia de certificação PEM. [" + AllTrim( cError ) + "]" )
         cCA := ""
      EndIf
   EndIf
Return cCA
//********************************************************************************
// Faz a comunicação com a SEFAZ via webservice para download dos CTe
//********************************************************************************
User Function SXUF_023( cChavCTe )
 
   Local _nC       := 0
   Local cPass     := Decode64( cPassPFX )
   Local cPFX      := cPathPFX
   Local cKey      := cPKeyPEM
   Local cCert     := cCertPEM
   Local cCA       := cCaPEM
   Local cPath     := cWorkDir + AllTrim(SM0->M0_CGC) + "\"
   Local cUltNSU   := cNsuCTe
   Local cUrl      := 'https://www1.cte.fazenda.gov.br/CTeDistribuicaoDFe/CTeDistribuicaoDFe.asmx'
   Local aHeadOut  := {'SOAPAction: http://www.portalfiscal.inf.br/cte/wsdl/CTeDistribuicaoDFe/cteDistDFeInteresse','Content-Type:text/xml; charset=utf-8','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
   Local cSoapSend := ""
   Local XMLHeadRet:= ""
   Local cXmlRes   := ""
   Local cMaxNSU   := ""
   Local _cNSU     := ""
   Local _cTpZip   := ""
   Local _cTxt     := ""
   Local _cErr     := ""
   Local _cWrn     := ""
   Local cAliZX1   := ""
   Local cQuery    := ""
   Local cAliAtu := Alias()
   Local aAreaZX1 := ZX1->( GetArea() )
   Local aDocs     := {}
   Local lContinua := .T.
   Local lAchouCTe := .F.
   Local _lDecGz   := .F.
   Local oXml
   Default cChavCTe := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Faz a comunicacao com a SEFAZ via webservice para download dos CTe")
   // Verifica o arquivo PEM com o corpo do certificado
   If Empty( cCert ) .Or. !File( cCert )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cCert    := SXSF_051( cPFX, cPass )
         cCertPEM := cCert
         PutMv( "SOL_XML021", cCertPEM )
      Else
         MsgAlert("Não foi possível gerar o certificado digital - CT-e")
         lContinua := .F.
      EndIf
   EndIf
   // Verifica o arquivo PEM com a chave privada
   If Empty( cKey ) .Or. !File( cKey )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cKey     := SXSF_052( cPFX, cPass )
         cPKeyPEM := cKey
         PutMv( "SOL_XML022", cPKeyPEM )
      Else
         MsgAlert("Não foi possível gerar a chave privada do certificado digital - CT-e")
         lContinua := .F.
      EndIf
   EndIf
   // Verifica o arquivo PEM com a cadeia de autoridades de certificação (Certificate Authority)
   If Empty( cCA ) .Or. !File( cCA )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cCA    := SXSF_053( cPFX, cPass )
         cCaPEM := cCA
         PutMv( "SOL_XML023", cCaPEM )
      Else
         MsgAlert("Não foi possível extrair a autoridade certificadora do certificado digital - CT-e")
         lContinua := .F.
      EndIf
   EndIf
   // Jorge Alberto - Solutio - 24/06/2019 - Se para a Chave informada já existe o NSU, usa esse código para baixar o arquivo.
   If !Empty( cChavCTe )
      cQuery := "SELECT ZX1_NSU "
      cQuery +=  " FROM " + RetSqlName("ZX1") + " "
      cQuery += " WHERE ZX1_CHVNFE  = '"+ cChavCTe +"' "
      cQuery +=   " AND ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
      cQuery +=   " AND ZX1_TPDOC <> ' ' "
      cQuery +=   " AND D_E_L_E_T_ = ' ' "
      TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
      If (cAliZX1)->( !EOF() )
         cUltNSU := (cAliZX1)->ZX1_NSU
      Else
         MsgAlert("NSU do CT-e não está na base de dados local")
         //lContinua := .F.
      EndIf
      (cAliZX1)->( DbCloseArea() )
   EndIf
   While lContinua
      // Monta a requisição SOAP
      cSoapSend := '<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">'
      cSoapSend += '<soap:Body>'
      cSoapSend += '<cteDistDFeInteresse xmlns="http://www.portalfiscal.inf.br/cte/wsdl/CTeDistribuicaoDFe">'
      cSoapSend += '<cteDadosMsg>'
      cSoapSend += '<distDFeInt versao="1.00" xmlns="http://www.portalfiscal.inf.br/cte">'
      cSoapSend += '<tpAmb>1</tpAmb>'
      cSoapSend += '<cUFAutor>43</cUFAutor>'
      cSoapSend += '<CNPJ>'+ SM0->M0_CGC +'</CNPJ>'
      // Jorge Alberto - Solutio - 24/06/2019 - Se para a Chave informada já existe o NSU, usa esse código para baixar o arquivo.
      If !Empty( cChavCTe )
         cSoapSend += '<consNSU><NSU>'+ cChavCTE +'</NSU></consNSU>'
      Else
         cSoapSend += '<distNSU><ultNSU>'+ cUltNSU +'</ultNSU></distNSU>'
      EndIf
      cSoapSend += '</distDFeInt>'
      cSoapSend += '</cteDadosMsg>'
      cSoapSend += '</cteDistDFeInteresse>'
      cSoapSend += '</soap:Body>'
      cSoapSend += '</soap:Envelope>'
      //  MemoWrite( "c:\Temp\XML\"+cUltNSU+"-"+DtoS(dDataBase)+"-"+StrTran(Time(),":","")+"-soapsend_cte.xml", cSoapSend )
      // Estabelece o canal de conexão segura SSL com o certificado
      HTTPSSLClient( 1, 1, 1, cPass, cCert, cKey, 0, , , 1, , cCA )
      Sleep(1000)
      // Faz a requisição via POST e recebe o conteúdo do retorno
      XMLPostRet := HTTPSPost( cUrl, cCert, cKey, cPass, "", cSoapSend, 150, aHeadOut, @XMLHeadRet )
      Sleep(1000)
      //  MemoWrite( "c:\Temp\XML\"+cUltNSU+"-"+DtoS(dDataBase)+"-"+StrTran(Time(),":","")+"-SoapSend.xml", cSoapSend + CHR(13) + Chr(10) +;
      //     "Pass: " + cPass  + CHR(13) + Chr(10) +;
      //     "Cert: " + cCert  + CHR(13) + Chr(10) +;
      //     "Key: " + cKey  + CHR(13) + Chr(10) +;
      //     "CA: " + cCA  )
      If Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
         // Crio um objeto XML com toda a resposta da requisição
         oXml := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
         Sleep(1000)
         If ValType( oXml ) <> "O"
            cLog += "Erro no retorno da requisição com o Sefaz" + chr(13)+chr(10)
            //MemoWrite( "\cprova\"+cUltNSU+"-"+DtoS(dDataBase)+"-"+StrTran(Time(),":","")+"-SoapSend.xml", "Erro no retorno da requisição com o Sefaz" )
         ElseIf XmlChildEx( oXml, "_HTML" ) <> NIL
            If "403" $ oXml:_HTML:_HEAD:_TITLE:TEXT
               MsgAlert( "Acesso negado ao Sefaz, favor verificar a validade do Certificado Digital." )
               lContinua := .F.
            Else
               MsgAlert( "Erro na estrutura de retorno do Sefaz." )
            EndIf
         ElseIf XmlChildEx( oXml, "_SOAP_ENVELOPE" ) <> NIL
            If oXml:_SOAP_ENVELOPE:_SOAP_BODY:_CTEDISTDFEINTERESSERESPONSE:_CTEDISTDFEINTERESSERESULT:_RETDISTDFEINT:_CSTAT:TEXT == "656"
               FreeObj( oXml )
               lContinua := .F.
               MsgAlert( "Rejeicao do Sefaz por consumo indevido, favor aguardar 1 minuto para fazer uma nova consulta." )
            Else
               // Se existir a tag LOTEDISTDFEINT no Buffer de retorno significa que a comunicação ocorreu com sucesso e que há documentos a processar
               oXml := Iif( At( "<LOTEDISTDFEINT>", Upper( XMLPostRet ) ) > 0, oXml:_SOAP_ENVELOPE:_SOAP_BODY:_CTEDISTDFEINTERESSERESPONSE:_CTEDISTDFEINTERESSERESULT:_RETDISTDFEINT, Nil )
            EndIf
         EndIf
      Else
         MemoWrite( "c:\Temp\XML\"+cUltNSU+"-"+DtoS(dDataBase)+"-"+StrTran(Time(),":","")+"-Erro_comunicacao_sefaz.xml", ""  )
         //MsgInfo( "Erro de comunicação com a Sefaz" )
         lContinua := .F.
      EndIf
      // Se o objeto XML for NIL é poque não há o que processar
      If (oXml <> Nil .and. lContinua)
         // Código de retorno 138 - Documento localizado
         If oXml:_CSTAT:TEXT == "138"
            cMaxNSU := oXml:_MAXNSU:TEXT // Processar requisições até chegar a este NSU
            cUltNSU := oXml:_ULTNSU:TEXT // Último NSU retornado na requisição
            // Quando o último NSU for igual ao NSU máximo, não continua requisitando
            lContinua := cMaxNSU != cUltNSU
            If ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "O"
               aDocs := {oXml:_LOTEDISTDFEINT:_DOCZIP}
            ElseIf ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "A"
               aDocs := oXml:_LOTEDISTDFEINT:_DOCZIP
            Else
               aDocs := {}
               MsgInfo( "Sem retorno DocZip do Sefaz" )
            EndIf
            For _nC := 1 To Len( aDocs )
               _cErr := ""
               _cWrn := ""
               oXml := Nil
               oXml := aDocs[ _nC ]
               _cTpZip := oXml:_SCHEMA:TEXT // procEventoCTe_v9.99.xsd ou procCTe_v9.99.xsd
               _cNSU   := oXml:_NSU:TEXT    // Numero sequencial unico deste documento
               _cTxt   := oXml:TEXT
               cXmlRes := ""
               _lDecGz := GzStrDecomp( Decode64( _cTxt ), Len( _cTxt ), @cXmlRes )
               If _lDecGz // Convertido com sucesso
                  // Tratamento para o tipo de schema
                  If !( "evento" $ Lower( _cTpZip ) )
                     // Crio um objeto XML com o documento apenas para extrair a chave do mesmo
                     oXml := XmlParser( cXmlRes, "_", @_cErr, @_cWrn )
                     // Se criou o objeto corretamente, uso a chave como nome do arquivo, senão uso o NSU
                     If oXml != Nil
                        // Jorge Alberto - Solutio - 24/06/2019 - Valida se a chave informada é a mesma do documento.
                        If !Empty( cChavCTe )
                           If cChavCTe == oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT
                              MemoWrite( cPath + oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT +"-procCte.xml", cXmlRes )
                              aDocs := {} // Para sair do For _nC := 1 To Len( aDocs )
                              lContinua := .F. // Para sair do While lContinua
                              lAchouCTe := .T.
                           EndIf
                        Else
                           MemoWrite( cPath + oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT +"-procCte.xml", cXmlRes )
                        EndIf
        /* _cCodRet := oXml:_CSTAT:TEXT
         _cChavCTe := oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT
      conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" cCodRet"+_cCodRet+" cChavCte "+_cChavCTe)*/
   
                        // Jorge Alberto - Solutio - 24/06/2019 - Atualiza o NSU ou cria um novo registro
                        cAliZX1 := ""
                        cQuery := "SELECT R_E_C_N_O_ AS REGZX1 "
                        cQuery +=  " FROM " + RetSqlName("ZX1") + " "
                        cQuery += " WHERE ZX1_CHVNFE  = '"+ oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT +"' "
                        cQuery +=   " AND ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
                        cQuery +=   " AND D_E_L_E_T_ = ' ' "
                        TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
                        If (cAliZX1)->( !EOF() )
                           ZX1->( DbGoTo( (cAliZX1)->REGZX1 ) )
                           If Empty( ZX1->ZX1_NSU )
                              RecLock("ZX1", .F.)
                              ZX1->ZX1_NSU := _cNSU
                              MsUnLock()
                           EndIf
                        Else
                           RecLock("ZX1",.T.)
                           ZX1->ZX1_FILIAL := xFilial("ZX1")
                           ZX1->ZX1_CHVNFE := oXml:_CTEPROC:_PROTCTE:_INFPROT:_CHCTE:TEXT
                           ZX1->ZX1_NSU := _cNSU
                           ZX1->ZX1_DTIMP  := dDataBase
                           ZX1->ZX1_TPDOC  := 'CTE'
                           MsUnLock()
                        EndIf
                        (cAliZX1)->( DbCloseArea() )
                     Else
                        MemoWrite( cPath + _cNSU +"-procCte.xml", cXmlRes )
                     EndIf
                  Else // If ( "evento" $ Lower( _cTpZip ) )
                     ///*
                     //// Jorge Alberto - Solutio - 24/06/2019 - Grava o Evento
                     //cAliZX1 := ""
                     //cQuery := "SELECT R_E_C_N_O_ AS REGZX1 "
                     //cQuery +=  " FROM " + RetSqlName("ZX1") + " "
                     //cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
                     //cQuery +=   " AND ZX1_NSU = '"+ _cNSU +"' "
                     //cQuery +=   " AND ZX1_TPDOC = 'EVE' "
                     //cQuery +=   " AND D_E_L_E_T_ = ' ' "
                     //
                     //TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
                     //If (cAliZX1)->( !EOF() )
                     //
                     //DbSelectArea("ZX1")
                     //ZX1->( DbGoTo( (cAliZX1)->REGZX1 ) )
                     //
                     //If Empty( ZX1->ZX1_XMLEVE )
                     //RecLock("ZX1", .F.)
                     //ZX1->ZX1_TPDOC  := "EVE"
                     //ZX1->ZX1_XMLEVE := cXmlRes
                     //MsUnLock()
                     //EndIf
                     //Else
                     //RecLock("ZX1",.T.)
                     //ZX1->ZX1_FILIAL := xFilial("ZX1")
                     //ZX1->ZX1_TPDOC  := "EVE"
                     //ZX1->ZX1_NSU := _cNSU
                     //ZX1->ZX1_XMLEVE := cXmlRes
                     //ZX1->ZX1_DTIMP  := dDataBase
                     //MsUnLock()
                     //EndIf
                     //(cAliZX1)->( DbCloseArea() )
                     //*/
                  EndIf
               Else // If _lDecGz
                  MsgInfo( "Erro na conversao do NSU " + _cNSU )
               EndIf
               cNsuCTe := _cNSU
               // Jorge Alberto - Solutio - 24/06/2019 - Se não informou uma chave, então poderá atualiazar o parâmetro
               If Empty( cChavCTe )
                  PutMv( "SOL_XML024", cNsuCTe )
               EndIf
                FreeObj( oXml )
            Next
         Else // If oXml:_CSTAT:TEXT == "138"
            MsgInfo( "Erro no retorno do Sefaz: " + oXml:_CSTAT:TEXT )
         EndIf
      Else
         lContinua := .F. // Força saida no laço quando não obter os detalhes do danfe
      EndIf
    // Aguarda 5 segundos entre cada chamada para que o Sefaz não rejeita novas solicitações por consumo indevido.
      If lContinua
         Sleep( 5000 )
      EndIf
   EndDo // While lContinua
   // Jorge Alberto - Solutio - 24/06/2019 - Se achou o arquivo, informa ao usuário
   If !Empty( cChavCTe )
      If lAchouCTe
         MsgInfo( "Foi realizado o download do CT-e informado." )
      Else
         MsgInfo( "Não foi localizado o CT-e informado." )
      EndIf
   EndIf
   If !Empty( cAliAtu )
      DbSelectArea( cAliAtu )
   EndIf
   RestArea(aAreaZX1)
Return
//********************************************************************************
// Faz a comunicação com a SEFAZ via webservice para download da NF-e
//********************************************************************************
User Function SXUF_024(cParCNFE)
   Local _cErr     := ""
   Local _cWrn     := ""
   Local cCnpj     := AllTrim(SM0->M0_CGC)
   Local cPass     := Decode64( cPassPFX )
   Local cPFX      := cPathPFX
   Local cKey      := cPKeyPEM
   Local cCert     := cCertPEM
   Local cCA       := cCaPEM
   Local cPath     := cWorkDir + cCnpj + "\"
   Local cUltNSU   := if(Empty(cParCNFE),cNsuNFe,cParCNFE)
   Local cUrl      := 'https://www1.nfe.fazenda.gov.br/NFeDistribuicaoDFe/NFeDistribuicaoDFe.asmx'
   Local aHeadOut  := {'SOAPAction: http://www.portalfiscal.inf.br/nfe/wsdl/NFeDistribuicaoDFe/nfeDistDFeInteresse','Content-Type:text/xml; charset=utf-8','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
   Local cSoapSend := ""
   Local XMLHeadRet:= ""
   Local cXmlRes   := ""
   //Local cMaxNSU   := ""
   Local _cNSU     := ""
   Local _cTpZip   := ""
   Local _cTxt     := ""
   Local cChave    := ""
   Local aDocs     := {}
   Local aManif    := {}
   Local aDwlNfe   := {}
   Local lContinua := .T.
   Local _nC  := 0
   Local _nD  := 0
   Local oXml
   Local oXmlParse
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Faz a comunicacao com a SEFAZ via webservice para download da NF-e")
   // Verifica o arquivo PEM com o corpo do certificado
   If Empty( cCert ) .Or. !File( cCert )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cCert    := SXSF_051( cPFX, cPass )
         cCertPEM := cCert
         PutMv( "SOL_XML021", cCertPEM )
      Else
         MsgAlert("Não foi possível gerar o certificado digital - NF-e")
         lContinua := .F.
      EndIf
   EndIf
   // Verifica o arquivo PEM com a chave privada
   If Empty( cKey ) .Or. !File( cKey )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cKey     := SXSF_052( cPFX, cPass )
         cPKeyPEM := cKey
         PutMv( "SOL_XML022", cPKeyPEM )
      Else
         MsgAlert("Não foi possível gerar a chave privada do certificado digital - NF-e")
         lContinua := .F.
      EndIf
   EndIf
   // Verifica o arquivo PEM com a cadeia de autoridades de certificação (Certificate Authority)
   If Empty( cCA ) .Or. !File( cCA )
      If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
         cCA    := SXSF_053( cPFX, cPass )
         cCaPEM := cCA
         PutMv( "SOL_XML023", cCaPEM )
      Else
         MsgAlert("Não foi possível extrair a autoridade certificadora do certificado digital - NF-e")
         lContinua := .F.
      EndIf
   EndIf
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" NSU NFE INICIOU EM (SOL_XML028) "+cUltNSU)
   While lContinua
      // Monta a requisição SOAP
      cSoapSend := '<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">'
      cSoapSend += '<soap:Body>'
      cSoapSend += '<nfeDistDFeInteresse xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NFeDistribuicaoDFe">'
      cSoapSend += '<nfeDadosMsg>'
      cSoapSend += '<distDFeInt versao="1.01" xmlns="http://www.portalfiscal.inf.br/nfe">'
      cSoapSend += '<tpAmb>1</tpAmb>'
      cSoapSend += '<cUFAutor>43</cUFAutor>'
      cSoapSend += '<CNPJ>'+ cCnpj +'</CNPJ>'
      if Empty(cParCNFE)
         cSoapSend += '<distNSU><ultNSU>'+ cUltNSU +'</ultNSU></distNSU>'
      else
         cSoapSend += '<consChNFe><chNFe>'+ cParCNFE +'</chNFe></consChNFe>'
      endif
      cSoapSend += '</distDFeInt>'
      cSoapSend += '</nfeDadosMsg>'
      cSoapSend += '</nfeDistDFeInteresse>'
      cSoapSend += '</soap:Body>'
      cSoapSend += '</soap:Envelope>'
      //MemoWrite( "c:\Temp\XML\"+cUltNSU+"-soapsend_nfe.xml", cSoapSend )
      // Estabelece o canal de conexão segura SSL com o certificado
      HTTPSSLClient( 1, 1, 1, cPass, cCert, cKey, 0, , , 1, , cCA )
      oXmlParse := Nil
      oXml      := Nil
      Sleep(1000)
      // Faz a requisição via POST e recebe o conteúdo do retorno
      XMLPostRet := HTTPSPost( cUrl, cCert, cKey, cPass, "", cSoapSend, 90, aHeadOut, @XMLHeadRet )
      If &("Type('XMLPostRet') != 'U'") .And. &("ValType( XMLPostRet ) == 'C'")
         //   MemoWrite( "c:\Temp\XML\"+cUltNSU+"-xmlpostret_nfe.xml", XMLPostRet + CHR(13) + Chr(10) +;
         //      "cPass: " + cPass  + CHR(13) + Chr(10) +;
         //      "cCert: " + cCert  + CHR(13) + Chr(10) +;
         //      "cKey: " + cKey  + CHR(13) + Chr(10) +;
         //      "cCA: " + cCA )
         // Crio um objeto XML com toda a resposta da requisição
         oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
         // Se existir a tag LOTEDISTDFEINT no Buffer de retorno significa que a comunicação ocorreu com sucesso e que há documentos a processar
         oXml := Iif( At( "<LOTEDISTDFEINT>", Upper( XMLPostRet ) ) > 0, oXmlParse:_SOAP_ENVELOPE:_SOAP_BODY:_NFEDISTDFEINTERESSERESPONSE:_NFEDISTDFEINTERESSERESULT:_RETDISTDFEINT, Nil )
      EndIf
      // Se o objeto XML for NIL é poque não há o que processar
      If oXml != Nil
         // Código de retorno 138 - Documento localizado
         If oXml:_CSTAT:TEXT == "138"
            //cMaxNSU := oXml:_MAXNSU:TEXT // Processar requisições até chegar a este NSU
            //cUltNSU := oXml:_ULTNSU:TEXT // Último NSU retornado na requisição
            // Quando o último NSU for igual ao NSU máximo, não continua requisitando
            lContinua := .t. //cMaxNSU != cUltNSU
            If ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "O"
               aDocs := {oXml:_LOTEDISTDFEINT:_DOCZIP}
            ElseIf ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "A"
               aDocs := oXml:_LOTEDISTDFEINT:_DOCZIP
            Else
               aDocs := {}
            EndIf
            For _nC := 1 To Len( aDocs )
               oXml := Nil
               oXml := aDocs[ _nC ]
               _cTpZip := oXml:_SCHEMA:TEXT // resEvento_v1.00.xsd, procEventoNFe_v1.00.xsd, resNFe_v1.00.xsd, procNFe_v3.10.xsd
               _cNSU   := oXml:_NSU:TEXT    // Numero sequencial unico deste documento
               _cTxt   := oXml:TEXT
               cXmlRes := ""
               _lDecGz := GzStrDecomp( Decode64( _cTxt ), Len( _cTxt ), @cXmlRes )
               If _lDecGz // Convertido com sucesso
                  // Salvo o xml de NF-e, gravo os dados de resumo de NF-e, eventos ainda não
                  If !( "evento" $ Lower( _cTpZip ) )
                     If "resnfe" $ Lower( _cTpZip ) // Resumo da nota fiscal, precisa ser manifestada
                        // Crio um objeto XML do resumo para pegar a chave e manifestar
                        oXml := XmlParser( cXmlRes, "_", @_cErr, @_cWrn )
                        If oXml != Nil
                           cChave := oXml:_RESNFE:_CHNFE:TEXT
                           If aScan( aManif, cChave ) == 0
                              aAdd( aManif, cChave ) // Chaves para manifestar
                              aAdd( aDwlNfe, cChave )// Chaves para download
                           EndIf
                           cAliZX1 := ""
                           cQuery := "SELECT R_E_C_N_O_ AS REGZX1 "
                           cQuery +=  " FROM " + RetSqlName("ZX1") + " "
                           cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
                           cQuery +=   " AND ( ZX1_NSU = '"+ _cNSU +"' OR ZX1_CHVNFE = '"+ cChave +"' ) "
                           cQuery +=   " AND D_E_L_E_T_ = ' ' "
                           TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
                           If (cAliZX1)->( !EOF() )
                              DbSelectArea("ZX1")
                              ZX1->( DbGoTo( (cAliZX1)->REGZX1 ) )
                           EndIf
                           dbSelectArea("ZX1") // Gravar ZX1
                           RecLock("ZX1", (cAliZX1)->( EOF() ) )
                           ZX1->ZX1_FILIAL := xFilial("ZX1")
                           ZX1->ZX1_TPDOC  := "NFE"
                           ZX1->ZX1_EMISSA := StoD( StrTran( Left( oXml:_RESNFE:_DHEMI:TEXT, 10 ), "-", "" ) )
                           ZX1->ZX1_STATUS := "5"
                           ZX1->ZX1_CHVNFE := cChave
                           ZX1->ZX1_DTIMP  := dDataBase
                           ZX1->ZX1_NSU    := _cNSU
                           ZX1->( MsUnLock() )
                           (cAliZX1)->( DbCloseArea() )
                        EndIf
                     Else
                        // Crio um objeto XML com o documento apenas para extrair a chave do mesmo
                        oXml := XmlParser( cXmlRes, "_", @_cErr, @_cWrn )
                        // Se criou o objeto corretamente, uso a chave como nome do arquivo, senão uso o NSU
                        If oXml != Nil
                           MemoWrite( cPath + oXml:_NFEPROC:_PROTNFE:_INFPROT:_CHNFE:TEXT +"-procNfe.xml", cXmlRes )
                        Else
                           MemoWrite( cPath + _cNSU +"-procNfe.xml", cXmlRes )
                        EndIf
                     EndIf
                  Else // If ( "evento" $ Lower( _cTpZip ) )
                     ///*
                     //// Jorge Alberto - Solutio - 24/06/2019 - Grava o Evento
                     //cAliZX1 := ""
                     //cQuery := "SELECT R_E_C_N_O_ AS REGZX1 "
                     //cQuery +=  " FROM " + RetSqlName("ZX1") + " "
                     //cQuery += " WHERE ZX1_FILIAL = '"+ xFilial("ZX1") +"' "
                     //cQuery +=   " AND ZX1_NSU = '"+ _cNSU +"' "
                     //cQuery +=   " AND D_E_L_E_T_ = ' ' "
                     //
                     //TCQuery cQuery New Alias ( cAliZX1 := GetNextAlias() )
                     //If (cAliZX1)->( !EOF() )
                     //
                     //DbSelectArea("ZX1")
                     //ZX1->( DbGoTo( (cAliZX1)->REGZX1 ) )
                     //
                     //If Empty( ZX1->ZX1_XMLEVE )
                     //RecLock("ZX1", .F.)
                     //ZX1->ZX1_TPDOC  := "EVE"
                     //ZX1->ZX1_XMLEVE := cXmlRes
                     //MsUnLock()
                     //EndIf
                     //Else
                     //RecLock("ZX1",.T.)
                     //ZX1->ZX1_FILIAL := xFilial("ZX1")
                     //ZX1->ZX1_TPDOC  := "EVE"
                     //ZX1->ZX1_NSU := _cNSU
                     //ZX1->ZX1_XMLEVE := cXmlRes
                     //ZX1->ZX1_DTIMP  := dDataBase
                     //MsUnLock()
                     //EndIf
                     //(cAliZX1)->( DbCloseArea() )
                     //*/
                  EndIf
               EndIf

               if Empty(cParCNFE)
                  cNsuNFe := _cNSU
                  PutMv( "SOL_XML028", cNsuNFe )
               endif

            Next

            //Atualiza a variavel para obter mais NF-e
            cUltNSU := GetMV("SOL_XML028")

            For _nD := 1 To Len( aManif )
               SXSF_054( aManif[ _nD ], '210210', cCnpj ) // Envia a manifestação de ciência (Sem TSS)
            Next
            aManif := {}

            if (!Empty(cParCNFE))
               lContinua := .F. //forcando saida se passada chave via parametro 
            endif

         EndIf
      Else
         lContinua := .F.
      EndIf
   End
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" NSU NFE FICOU (SOL_XML028) "+cNsuNFe)
   For _nD := 1 To Len( aDwlNfe )
      SXSF_055( aDwlNfe[ _nD ] ) // Efetua o download da nota fiscal completa (sem TSS)
   Next
Return
// Efetua o download da nota fiscal completa (sem TSS)
Static Function SXSF_055( cChave, lDownload )
   Local _cErr     := ""
   Local _cWrn     := ""
   Local cCnpj     := AllTrim(SM0->M0_CGC)
   Local cPass     := Decode64( cPassPFX )
   Local cKey      := cPKeyPEM
   Local cCert     := cCertPEM
   Local cCA       := cCaPEM
   Local cPath     := cWorkDir + cCnpj + "\"
   Local cUrl      := 'https://www1.nfe.fazenda.gov.br/NFeDistribuicaoDFe/NFeDistribuicaoDFe.asmx'
   Local aHeadOut  := {'SOAPAction: http://www.portalfiscal.inf.br/nfe/wsdl/NFeDistribuicaoDFe/nfeDistDFeInteresse','Content-Type:text/xml; charset=utf-8','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
   Local cSoapSend := ""
   Local XMLHeadRet:= ""
   Local cXmlRes   := ""
   Local _cTpZip   := ""
   Local _cTxt     := ""
   Local _nC  := 0
   Local oXml
   Private oXmlParse
   Default lDownload := .T.
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Efetua o download da nota fiscal completa (sem TSS)")
   // Monta a requisição SOAP
   cSoapSend := '<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">'
   cSoapSend += '<soap:Body>'
   cSoapSend += '<nfeDistDFeInteresse xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NFeDistribuicaoDFe">'
   cSoapSend += '<nfeDadosMsg>'
   cSoapSend += '<distDFeInt versao="1.01" xmlns="http://www.portalfiscal.inf.br/nfe">'
   cSoapSend += '<tpAmb>1</tpAmb>'
   cSoapSend += '<cUFAutor>43</cUFAutor>'
   cSoapSend += '<CNPJ>'+ cCnpj +'</CNPJ>'
   cSoapSend += '<consChNFe><chNFe>'+ cChave +'</chNFe></consChNFe>'
   cSoapSend += '</distDFeInt>'
   cSoapSend += '</nfeDadosMsg>'
   cSoapSend += '</nfeDistDFeInteresse>'
   cSoapSend += '</soap:Body>'
   cSoapSend += '</soap:Envelope>'
   // Estabelece o canal de conexão segura SSL com o certificado
   HTTPSSLClient( 1, 1, 1, cPass, cCert, cKey, 0, , , 1, , cCA )
   SLEEP( 1000 )
   // Faz a requisição via POST e recebe o conteúdo do retorno
   XMLPostRet := HTTPSPost( cUrl, cCert, cKey, cPass, "", cSoapSend, 90, aHeadOut, @XMLHeadRet )
   SLEEP( 1000 )
   If Type("XMLPostRet") != "U" .And. ValType( XMLPostRet ) == "C"
      // Crio um objeto XML com toda a resposta da requisição
      oXmlParse := XmlParser( XMLPostRet, "_", @_cErr, @_cWrn )
      // Se existir a tag LOTEDISTDFEINT no Buffer de retorno significa que a comunicação ocorreu com sucesso e que há documentos a processar
      oXml := Iif( At( "<LOTEDISTDFEINT>", Upper( XMLPostRet ) ) > 0, oXmlParse:_SOAP_ENVELOPE:_SOAP_BODY:_NFEDISTDFEINTERESSERESPONSE:_NFEDISTDFEINTERESSERESULT:_RETDISTDFEINT, Nil )
   EndIf
   // Se o objeto XML for NIL é poque não há o que processar
   If oXml != Nil
      If !lDownload
         If oXml:_CSTAT:TEXT == "138"
            Return("100")
         ElseIf oXml:_CSTAT:TEXT == "653"
            Return("101")
         Else
            Return("999")
         EndIf
      EndIf
      // Código de retorno 138 - Documento localizado
      If oXml:_CSTAT:TEXT == "138"
         If ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "O"
            aDocs := {oXml:_LOTEDISTDFEINT:_DOCZIP}
         ElseIf ValType( oXml:_LOTEDISTDFEINT:_DOCZIP ) == "A"
            aDocs := oXml:_LOTEDISTDFEINT:_DOCZIP
         Else
            aDocs := {}
         EndIf
         For _nC := 1 To Len( aDocs )
            oXml := Nil
            oXml := aDocs[ _nC ]
            _cTpZip := oXml:_SCHEMA:TEXT // resEvento_v1.00.xsd, procEventoNFe_v1.00.xsd, resNFe_v1.00.xsd, procNFe_v3.10.xsd
            //_cNSU   := oXml:_NSU:TEXT    // Numero sequencial unico deste documento
            _cTxt   := oXml:TEXT
            cXmlRes := ""
            _lDecGz := GzStrDecomp( Decode64( _cTxt ), Len( _cTxt ), @cXmlRes )
            If _lDecGz .And. "procnfe" $ Lower( _cTpZip ) // Convertido com sucesso e se trata de documento completo
               // Crio um objeto XML com o documento apenas para extrair a chave do mesmo
               oXml := XmlParser( cXmlRes, "_", @_cErr, @_cWrn )
               // Se criou o objeto corretamente, uso a chave como nome do arquivo, senão uso o NSU
               If oXml != Nil
                  MemoWrite( cPath + oXml:_NFEPROC:_PROTNFE:_INFPROT:_CHNFE:TEXT +"-procNfe.xml", cXmlRes )
               Else
               //   MemoWrite( cPath + _cNSU +"-procNfe.xml", cXmlRes )
               EndIf
            Elseif "procnfe" $ Lower( _cTpZip ) 

            EndIf
         Next
      EndIf
   Else
      lContinua := .F.
      if oXmlParse:_SOAP_ENVELOPE:_SOAP_BODY:_NFEDISTDFEINTERESSERESPONSE:_NFEDISTDFEINTERESSERESULT:_RETDISTDFEINT:_CSTAT:TEXT == "656" .and.;
        procname(8)  $ "U_SXUF_020"
         MsgAlert(oXmlParse:_SOAP_ENVELOPE:_SOAP_BODY:_NFEDISTDFEINTERESSERESPONSE:_NFEDISTDFEINTERESSERESULT:_RETDISTDFEINT:_XMOTIVO:TEXT)
      endif
   EndIf
Return("999")
// Envia a manifestação de destinatario (sem TSS)
Static Function SXSF_054( cChave, cEvento, cCnpj )
   Local XMLHeadRet := ""
   Local cXml       := ""
   Local cXmlRet    := ""
   Local cXmltoSign := ""
   Local cIdEvento  := ""
   Local cDescEv    := ""
   Local cKey       := cPKeyPEM
   Local cCert      := cCertPEM
   Local cCA        := cCaPEM
   Local cPass      := Decode64( cPassPFX )
   Local lSumTime   := ( cHorVer == "S" )
   Local cLote      := StrZero( Val( cLoteEv ) + 1, 15 )
   Local cTag       := 'infEvento'
   Local cUrl       := 'https://www.nfe.fazenda.gov.br/NFeRecepcaoEvento4/NFeRecepcaoEvento4.asmx'
   Local cSoap1     := '<soap12:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap12="http://www.w3.org/2003/05/soap-envelope"><soap12:Body><nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NFeRecepcaoEvento4">'
   Local cSoap2     := '</nfeDadosMsg></soap12:Body></soap12:Envelope>'
   Local aHeadOut   := {'SOAPAction:http://www.portalfiscal.inf.br/nfe/wsdl/NFeRecepcaoEvento4/nfeRecepcaoEventoNF','Content-Type:text/xml; charset=utf-8','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
   //
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Envia a manifestacao de destinatario (sem TSS)")
   //
   cXmltoSign := '<envEvento xmlns="http://www.portalfiscal.inf.br/nfe" versao="1.00">'
   cXmltoSign += '<idLote>##IDLOTE##</idLote>'
   cXmltoSign += '<evento versao="1.00">'
   cXmltoSign += '<infEvento Id="##IDEVENTO##">'
   cXmltoSign += '<cOrgao>91</cOrgao>'
   cXmltoSign += '<tpAmb>1</tpAmb>'
   cXmltoSign += '<CNPJ>##CNPJ##</CNPJ>'
   cXmltoSign += '<chNFe>##CHAVE##</chNFe>'
   cXmltoSign += '<dhEvento>##YEAR##-##MONTH##-##DAY##T##HOUR##:##MIN##:##SEC##-##ZTIME##:00</dhEvento>'
   cXmltoSign += '<tpEvento>##EVENTCODE##</tpEvento>'
   cXmltoSign += '<nSeqEvento>1</nSeqEvento>'
   cXmltoSign += '<verEvento>1.00</verEvento>'
   cXmltoSign += '<detEvento versao="1.00">'
   cXmltoSign += '<descEvento>##EVENTDESC##</descEvento>'
   cXmltoSign += '</detEvento>'
   cXmltoSign += '</infEvento>'
   cXmltoSign += '</evento>'
   cXmltoSign += '</envEvento>'
   // Atualiza a variável global e o parâmetro do lote de evento
   cLoteEv := cLote
   PutMv( "SOL_XML029", cLoteEv )
   cIdEvento := "ID"+ cEvento + cChave +"01"
   Do Case
      Case cEvento == "210200"
         cDescEv := "Confirmacao da Operacao"
      Case cEvento == "210210"
         cDescEv := "Ciencia da Operacao"
      Case cEvento == "210220"
         cDescEv := "Desconhecimento da Operacao"
      Case cEvento == "210240"
         cDescEv := "Operacao nao Realizada"
   End Case
   cXmltoSign := StrTran( cXmltoSign, '##IDLOTE##'   , cLote )
   cXmltoSign := StrTran( cXmltoSign, '##IDEVENTO##' , cIdEvento )
   cXmltoSign := StrTran( cXmltoSign, '##CNPJ##'     , cCnpj )
   cXmltoSign := StrTran( cXmltoSign, '##CHAVE##'    , cChave )
   cXmltoSign := StrTran( cXmltoSign, '##YEAR##'     , cValToChar( Year( dDataBase ) ) )
   cXmltoSign := StrTran( cXmltoSign, '##MONTH##'    , StrZero( Month( dDataBase ), 2 ) )
   cXmltoSign := StrTran( cXmltoSign, '##DAY##'      , StrZero( Day( dDataBase ), 2 ) )
   cXmltoSign := StrTran( cXmltoSign, '##HOUR##'     , Left( Time(), 2 ) )
   cXmltoSign := StrTran( cXmltoSign, '##MIN##'      , SubStr( Time(), 4, 2 ) )
   cXmltoSign := StrTran( cXmltoSign, '##SEC##'      , Right( Time(), 2 ) )
   cXmltoSign := StrTran( cXmltoSign, '##ZTIME##'    , Iif( lSumTime, "02", "03" ) )
   cXmltoSign := StrTran( cXmltoSign, '##EVENTCODE##', cEvento )
   cXmltoSign := StrTran( cXmltoSign, '##EVENTDESC##', cDescEv )
   // Assina o XML para envio do evento de manifestação
   cXmlRet := SXSF_056( cXmltoSign, cTag, cKey, cCert, cPass, cIdEvento )
   // Envelopa o XML assinado para envio ao webservice de eventos da sefaz
   cXml := cSoap1 + cXmlRet + cSoap2
   // Cria a conexão SSL e faz o envio do xml da manifestação
   HTTPSSLClient( 1, 1, 1, cPass, cCert, cKey, 0, , , 1, , cCA )
   XMLPostRet := HTTPSPost( cUrl, cCert, cKey, cPass, "", cXml, 90, aHeadOut, @XMLHeadRet )
Return
// Assina o XML para envio do evento de manifestação
Static Function SXSF_056( cXML, cTag, cKey, cCert, cPassCert, cURI )
   Local cXmlToSign  := ""
   Local cMacro      := ""
   Local cError      := ""
   Local cWarning    := ""
   Local cDigest     := ""
   Local cSignature  := ""
   Local cSignInfo   := ""
   Local cIniXml     := ""
   Local cFimXml     := ""
   Local cNameSpace  := ""
   Local cNewTag     := ""
   Local nAt         := 0
   Default cURI      := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Assina o XML para envio do evento de manifestacao")
   If FindFunction("EVPPrivSign")
      cXmlToSign := XmlC14N(cXml, "", @cError, @cWarning)
      cXmlToSign := StrTran(cXmlToSign,"&lt;/","</")
      cXmlToSign := StrTran(cXmlToSign,"/&gt;","/>")
      cXmlToSign := StrTran(cXmlToSign,"&lt;","<")
      cXmlToSign := StrTran(cXmlToSign,"&gt;",">")
      cXmlToSign := StrTran(cXmlToSign,"<![CDATA[[ ","<![CDATA[")
      If Empty( cError ) .And. Empty( cWarning )
         nAt        := At( "<"+ cTag, cXmlToSign )
         cIniXML    := SubStr( cXmlToSign, 1, nAt - 1 )
         cXmlToSign := SubStr( cXmlToSign, nAt )
         nAt        := At( "</"+ cTag +">", cXmltoSign )
         cFimXML    := SubStr( cXmltoSign, nAt + Len( cTag ) + 3 )
         cXmlToSign := SubStr( cXmlToSign, 1, nAt + Len( cTag ) + 2 )
         cNewTag    := AllTrim(cIniXml)
         cNewTag    := SubStr( cIniXml, 2, At( " ", cIniXml ) - 2 )
         cNameSpace := StrTran( cIniXml, "<"+ cNewTag, "" )
         cNameSpace := AllTrim( StrTran( cNameSpace, ">", "" ) )
         nAtver := At( "versao", cNameSpace )
         If nAtver > 0
            cNameSpace := SubStr( cNameSpace, 1, nAtver - 1 ) // -2 por causa do espaco
            cNameSpace := RTrim( cNameSpace )
         Endif
         // Calcula o DigestValue da assinatura
         cDigest := StrTran( cXmlToSign, "<"+ cTag +" ", "<"+ cTag +" "+ cNameSpace +" " )
         cDigest := XmlC14N( cDigest, "", @cError, @cWarning)
         cMacro  := "EVPDigest"
         cDigest := Encode64( &cMacro.( cDigest , 3 ) )
         // Calcula o SignedInfo  da assinatura
         cSignInfo := SXSF_057( cUri, cDigest )
         cSignInfo := XmlC14N( cSignInfo, "", @cError, @cWarning )
         // Assina o XML
         cMacro   := "EVPPrivSign"
         cSignature := &cMacro.( cKey, cSignInfo, 3, cPassCert, @cError )
         cSignature := Encode64( cSignature )
         // Envelopa a assinatura
         cXmlToSign += '<Signature xmlns="http://www.w3.org/2000/09/xmldsig#">'
         cXmltoSign += cSignInfo
         cXmlToSign += '<SignatureValue>'+ cSignature +'</SignatureValue>'
         cXmltoSign += '<KeyInfo>'
         cXmltoSign += '<X509Data>'
         cXmltoSign += '<X509Certificate>'+ SXSF_058( cCert, .F. ) +'</X509Certificate>'
         cXmltoSign += '</X509Data>'
         cXmltoSign += '</KeyInfo>'
         cXmltoSign += '</Signature>'
         cXmlToSign := cIniXML + cXmlToSign + cFimXML
      Else
         cXmlToSign := cXml
         MsgAlert("Sign Error thread: "+ cError +"/"+ cWarning )
      EndIf
   Else
      cXmlToSign := "Falha"
      MsgAlert("Falha ao tentar assinar xml de manifestação.","Necessario Build "+ GetBuild() +" ou superior.")
   EndIf
Return( cXmlToSign )
// Obtém o conteúdo do certificado PEM
Static Function SXSF_058( cFile, lHSM )
   Local cCertificado := cFile
   Local nAT          := 0
   Local nRAT         := 0
   Local nHandle      := 0
   Local nBuffer      := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Obtem o conteudo do certificado PEM")
   If File( cfile )
      nHandle   := FOpen( cFile, 0 )
      nBuffer   := FSEEK(nHandle,0,FS_END)
      FSeek( nHandle, 0 )
      FRead( nHandle , cCertificado , nBuffer )
      FClose( nHandle )
      nAt := AT( "BEGIN CERTIFICATE", cCertificado )
      If ( nAt > 0 )
         nAt := nAt + 22
         cCertificado := SubStr( cCertificado, nAt )
      EndIf
      nRat := AT( "END CERTIFICATE", cCertificado )
      If ( nRAt > 0 )
         nRat := nRat - 6
         cCertificado := SubStr( cCertificado, 1, nRat )
      EndIf
      cCertificado := StrTran( cCertificado, CHR(13), "" )
      cCertificado := StrTran( cCertificado, CHR(10), "" )
      cCertificado := StrTran( cCertificado, CHR(13) + CHR(10), "" )
   Else
      MsgAlert("Certificado nao encontrado no diretorio Certs.")
   EndIf
Return( cCertificado )
// Calcula o SignedInfo  da assinatura
Static Function SXSF_057( cUri, cDigest )
   Local cSignedInfo := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Calcula o SignedInfo  da assinatura")
   cSignedInfo += '<SignedInfo xmlns="http://www.w3.org/2000/09/xmldsig#">'
   cSignedInfo += '<CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315"></CanonicalizationMethod>'
   cSignedInfo += '<SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"></SignatureMethod>'
   cSignedInfo += '<Reference URI="#'+ cUri +'">'
   cSignedInfo += '<Transforms>'
   cSignedInfo += '<Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"></Transform>'
   cSignedInfo += '<Transform Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315"></Transform>'
   cSignedInfo += '</Transforms>'
   cSignedInfo += '<DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"></DigestMethod>'
   cSignedInfo += '<DigestValue>'+ cDigest +'</DigestValue></Reference></SignedInfo>'
Return( cSignedInfo )
// Gera o array de Operações x Tes Inteligente na tela de configurações
Static Function SXSF_059()
   Local aRet  := {}
   Local aTmp1 := {}
   Local aTmp2 := {}
   Local _nC   := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Gera o array de Operacoes x Tes Inteligente na tela de configuracoes")
   If Empty( cLinConf )
      aRet := { { Space(2), Space(10) } }
   Else
      aTmp1 := StrTokArr2( AllTrim( cLinConf ), "|", .F. )
      For _nC := 1 To Len( aTmp1 )
         aTmp2 := StrTokArr2( aTmp1[ _nC ], "_", .T. )
         If Len( aTmp2 ) > 0
            aAdd( aRet, { aTmp2[ 1 ], aTmp2[ 2 ] } )
         EndIf
      Next
   EndIf
   // Garantindo que o retorno será em formato de array
   If Len( aRet ) == 0
      aRet := { { Space(2), Space(10) } }
   EndIf
Return( aRet )
// Atualiza o browse das operações x CFOP
Static Function SXSF_060( nAcao, aItem )
   Local cLCTemp := "|"
   Local aLCTemp := {}
   Local lOk     := .F.
   Local cOper   := Space(2)
   Local cCFOP   := Space(250)
   Local oDlg1, oSay1, oSay2, oGet1, oGet2, oBtn1
   Local bOkButI := {|| Iif( !Empty(cOper).And.ExistCpo("SX5","DJ"+AllTrim(cOper)).And.aScan( aBrwTesI,{|o| AllTrim(o[1]) == AllTrim(cOper) } )==0, ( lOk := .T., oDlg1:End() ), MsgAlert( "Verificar a operação", "ATENÇÃO" ) ) }
   Local bOkButA := {|| lOk := .T., oDlg1:End() }
   Local _nC   := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Atualiza o browse das operacoes x CFOP")
   If nAcao == 1 // Inclusão
      oDlg1 := MSDialog():New( 212,260,295,777,"Operação X CFOP - INCLUIR",,,.F.,,,,,,.T.,,,.T. )
      oSay1 := TSay():New( 008,004,{||"Operação"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay2 := TSay():New( 008,043,{||"CFOP's"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oGet1 := TGet():New( 019,005,{|u| If(Pcount()>0,cOper:=u,cOper)},oDlg1,027,008,'@!',{|| .T. },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DJ","",,)
      oGet2 := TGet():New( 019,043,{|u| If(Pcount()>0,cCFOP:=u,cCFOP)},oDlg1,165,008,'@!',{|| .T. },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
      oBtn1 := TButton():New( 008,220,"OK",oDlg1,bOkButI,024,016,,,,.T.,,"",,,,.F. )
      oDlg1:Activate(,,,.T.,{||},,{||})
      If lOk
         aAdd( aBrwTesI, { cOper, AllTrim( cCFOP ) } )
         cLCTemp := cLinConf + cOper +"_"+ AllTrim( cCFOP ) +"|"
      Else
         cLCTemp := cLinConf
      EndIf
      aLCTemp := aBrwTesI
   ElseIf nAcao == 2 // Exclusão
      If ValType( aItem ) == "A" .And. Len( aItem ) > 0 .And. !Empty( aItem[ 1 ] )
         If MsgYesNo("Confirmar exclusão do relacionamento da operação "+ AllTrim( aItem[ 1 ] ) )
            For _nC := 1 To Len( aBrwTesI )
               If AllTrim( aBrwTesI[ _nC, 1 ] ) != AllTrim( aItem[ 1 ] )
                  cLCTemp += aBrwTesI[ _nC, 1 ] +"_"+ AllTrim( aBrwTesI[ _nC, 2 ] ) +"|"
                  aAdd( aLCTemp, aBrwTesI[ _nC ] )
               EndIf
            Next
         Else
            cLCTemp := cLinConf
            aLCTemp := aBrwTesI
         EndIf
      Else
         cLCTemp := cLinConf
         aLCTemp := aBrwTesI
      EndIf
   ElseIf nAcao == 3 // Alteração
      If !Empty( aItem[ 1 ] )
         cLCTemp := "|"
         cOper := aItem[ 1 ]
         cCFOP := AllTrim( aItem[ 2 ] ) + Space(50)
         oDlg1 := MSDialog():New( 212,260,295,777,"Operação X CFOP - ALTERAR",,,.F.,,,,,,.T.,,,.T. )
         oSay1 := TSay():New( 008,004,{||"Operação"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
         oSay2 := TSay():New( 008,043,{||"CFOP's"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
         oGet1 := TGet():New( 019,005,{|| cOper  },oDlg1,027,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||.F.},.F.,.F.,,.F.,.F.,"DJ","",,)
         oGet2 := TGet():New( 019,043,{|u| If(Pcount()>0,cCFOP:=u,cCFOP)},oDlg1,165,008,'@!',{|| .T. },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
         oBtn1 := TButton():New( 008,220,"OK",oDlg1,bOkButA,024,016,,,,.T.,,"",,,,.F. )
         oDlg1:Activate(,,,.T.,{||},,{||})
         If lOk
            aLCTemp := aBrwTesI
            aLCTemp[ aScan( aBrwTesI,{|o| AllTrim(o[1]) == AllTrim( aItem[ 1 ] ) } ), 2 ] := cCFOP
            For _nC := 1 To Len( aLCTemp )
               cLCTemp += aBrwTesI[ _nC, 1 ] +"_"+ AllTrim( aBrwTesI[ _nC, 2 ] ) +"|"
            Next
         Else
            cLCTemp := cLinConf
            aLCTemp := aBrwTesI
         EndIf
      Else
         cLCTemp := cLinConf
         aLCTemp := aBrwTesI
      EndIf
   EndIf
   aBrwTesI := aLCTemp // Atualizo o array do browse
   cLinConf := cLCTemp // Atualizo a string que vai gravar no arquivo de configuração
   oBrwTesI:SetArray( aBrwTesI )
   oBrwTesI:bLine := {|| { aBrwTesI[ oBrwTesI:nAt, 01 ], aBrwTesI[ oBrwTesI:nAt, 02 ] } }
Return
// Ponto de entrada A103CND2 para ajuste da condição de pagamento
User Function A103CND2()
   Local _aParcXml := {}
   Local _aParcRet := PARAMIXB
   Local _nX  := 0
   //DEFAULT aRetPER := {}

   If Alltrim(FUNNAME()) == "SXUF_001" 
      If Alltrim(aRetPER[1][1])<>""
      //If ZX1->ZX1_TPDOC == "CTE"
      //If Len(aRetPER) <> 0
      //   If Alltrim(aRetPER[1][1])==""
      /*
            conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Ponto de entrada A103CND2 para ajuste da condicao de pagamento")
            If ( Type("l116Auto") == "L" .And. l116Auto ) .And. IsInCallStack("U_SXUF_001") .And. Type("oGetDados2") == "O"
               For _nX := 1 To Len( oGetDados2:aCols )
                  If !oGetDados2:aCols[ _nX ][ Len( oGetDados2:aCols[ _nX ] ) ]
                     aAdd( _aParcXml, { DataValida( oGetDados2:aCols[ _nX ][ 2 ] ), oGetDados2:aCols[ _nX ][ 3 ] } )
                  EndIf
               Next
               If Len( _aParcXml ) > 0
                  _aParcRet := _aParcXml
               EndIf
            ElseIf ( Type("l103Auto") == "L" .And. l103Auto ) .And. !IsInCallStack("MATA140") .And. Type("_aParcNfe") == "A"
               If Len( _aParcNfe ) > 0
                  _aParcRet := _aParcNfe
               EndIf
            EndIf
         Else*/
            Nvlr := _aParcRet[1][2]
            _aParcRet := {}
            AADD(_aParcRet,{aRetPER[1][2],Nvlr})
         //ENdif
      Else
         conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Ponto de entrada A103CND2 para ajuste da condicao de pagamento")
         If ( Type("l116Auto") == "L" .And. l116Auto ) .And. IsInCallStack("U_SXUF_001") .And. Type("oGetDados2") == "O"
            For _nX := 1 To Len( oGetDados2:aCols )
               If !oGetDados2:aCols[ _nX ][ Len( oGetDados2:aCols[ _nX ] ) ]
                  aAdd( _aParcXml, { DataValida( oGetDados2:aCols[ _nX ][ 2 ] ), oGetDados2:aCols[ _nX ][ 3 ] } )
               EndIf
            Next
            If Len( _aParcXml ) > 0
               _aParcRet := _aParcXml
            EndIf
         ElseIf ( Type("l103Auto") == "L" .And. l103Auto ) .And. !IsInCallStack("MATA140") .And. Type("_aParcNfe") == "A"
            If Len( _aParcNfe ) > 0
               _aParcRet := _aParcNfe
            EndIf
         EndIf
      Endif
   else
      conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Ponto de entrada A103CND2 para ajuste da condicao de pagamento")
      If ( Type("l116Auto") == "L" .And. l116Auto ) .And. IsInCallStack("U_SXUF_001") .And. Type("oGetDados2") == "O"
         For _nX := 1 To Len( oGetDados2:aCols )
            If !oGetDados2:aCols[ _nX ][ Len( oGetDados2:aCols[ _nX ] ) ]
               aAdd( _aParcXml, { DataValida( oGetDados2:aCols[ _nX ][ 2 ] ), oGetDados2:aCols[ _nX ][ 3 ] } )
            EndIf
         Next
         If Len( _aParcXml ) > 0
             _aParcRet := _aParcXml
         EndIf
      ElseIf ( Type("l103Auto") == "L" .And. l103Auto ) .And. !IsInCallStack("MATA140") .And. Type("_aParcNfe") == "A"
         If Len( _aParcNfe ) > 0
            _aParcRet := _aParcNfe
         EndIf
      EndIf
   Endif
Return _aParcRet
// Função que atualiza o array das parcelas de acordo com a condição selecionada
Static Function FillCond( cCondic, lAtuBrw )
   Local aVencto := Iif( lAtuBrw, Condicao( nTotDup, cCondic, 0 /*Valor IPI*/, dDataBase ), oGetDados2:aCols )
   Local nTotVal := 0
   Local nX      := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" atualiza o array das parcelas de acordo com a condicao selecionada")
   If Len( aVencto ) > 0
      If lAtuBrw
         oGetDados2:aCols := {}
      EndIf
      For nX := 1 To Len( aVencto )
         If lAtuBrw
            aAdd( oGetDados2:aCols, { AllTrim( StrZero( nX, 3 ) ), aVencto[ nX, 1 ], aVencto[ nX, 2 ], .F. } )
            nTotVal += aVencto[ nX, 2 ]
         Else
            If !aVencto[ nX, Len( aVencto[ nX ] ) ]
               nTotVal += Iif( nX == oGetDados2:nAt, Iif( !( "VALORE" $ ReadVar() ), aVencto[ nX, 3 ], M->VALORE ), aVencto[ nX, 3 ] )
            EndIf
         EndIf
      Next
      nTotParc := nTotVal // nTotVal é a variável private que armazena o valor da soma das pacelas a cada atualização do browse
      oGetDados2:Refresh()
      oTotParc:SetText( "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) )
      oTotParc:nClrText := Iif( nTotParc != nTotDup, CLR_RED, CLR_GREEN )
      oTotParc:CtrlRefresh()
   EndIf
Return .T.
// Função para completar os campos do acols de parcelas de pagamento
User Function AtuArrParc()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Funcao para completar os campos do acols de parcelas de pagamento")
   oGetDados2:Refresh()
   If Empty( oGetDados2:aCols[ oGetDados2:nAt, 1 ] )
      oGetDados2:aCols[ oGetDados2:nAt, 2 ] := Iif( "VENC" $ ReadVar(), &( ReadVar() ), CtoD("") )
      oGetDados2:aCols[ oGetDados2:nAt, 3 ] := Iif( "VALO" $ ReadVar(), &( ReadVar() ), 0 )
   EndIf
   FillCond("",.F.)
Return .T.
// Função para atualizar o valor na deleção de parcela de pagamento
User Function DelArrParc()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" atualizar o valor na delecao de parcela de pagamento")
   If !oGetDados2:aCols[ oGetDados2:nAt, Len( oGetDados2:aCols[ oGetDados2:nAt ] ) ]
      nTotParc -= oGetDados2:aCols[ oGetDados2:nAt, 3 ]
   Else
      nTotParc += oGetDados2:aCols[ oGetDados2:nAt, 3 ]
   EndIf
   oTotParc:SetText( "R$ "+ Transform( nTotParc, "@E 99,999,999.99" ) )
   oTotParc:nClrText := Iif( nTotParc != nTotDup, CLR_RED, CLR_GREEN )
   oTotParc:CtrlRefresh()
Return .T.
// Função para validar a mudança de linha nas parcelas a pagar
User Function ValLinParc()
   Local _nLin := oGetDados2:nAt
   Local _lRet := !oGetDados2:aCols[ _nLin, Len( oGetDados2:aCols[ _nLin ] ) ]
   Local _cEmi := dDataBase
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" validar a mudanca de linha nas parcelas a pagar")
   If _lRet .And. oGetDados2:aCols[ _nLin, 3 ] <= 0
      MsgAlert("Valor precisa ser Positivo!")
      _lRet := .F.
   EndIf
   If _lRet .And. oGetDados2:aCols[ _nLin, 2 ] == Ctod("")
      MsgAlert("Vencimento precisa ser informado!")
      _lRet := .F.
   EndIf
   If _lRet .And. oGetDados2:aCols[ _nLin, 2 ] != Ctod("") .And. oGetDados2:aCols[ _nLin, 2 ] < _cEmi
      MsgAlert("Vencimento não pode ser menor que emissão do documento!")
      _lRet := .F.
   EndIf
   If _lRet .And. oGetDados2:aCols[ _nLin, 2 ] != Ctod("") .And. oGetDados2:aCols[ _nLin, 2 ] < dDataBase
      _lRet := MsgYesNo("Vencimento menor que a data atual! Confirma?")
   EndIf
Return _lRet
// Função de replicação de TES nos itens
User Function ReplOper( cCampo )
   Local nPosTes := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_TES" } )
   Local nPosPro := aScan( aHeader, {|o| AllTrim(o[2]) == "ZX2_COD" } )
   Local cTes    := ""
   Local _nX     := 0
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" replicacao de TES nos itens")
   cTes := Iif( cCampo == "O", MaTesInt( 1, M->ZX2_OPER, M->ZX1_CLIFOR, M->ZX1_LOJA, Iif( M->ZX1_TIPO $ 'CN', 'F', 'C' ), aCols[ n, nPosPro ] ), M->ZX2_TES )
   If !Empty( cTes ) .And. Len( aCols ) > 1 .And. MsgYesNo("Deseja replicar o tes "+ cTes +" para os itens SEM tes informado?")
      For _nX := 1 To Len( aCols )
         If Empty( aCols[ _nX, nPosTes ] )
            aCols[ _nX, nPosTes ] := cTes
         EndIf
      Next
   EndIf
Return cTes
Static Function AtuResNfe()
   Local cQuery := ""
   Local cAlias := ""
   local nzx    :=0
   cQuery := "SELECT ZX1_CHVNFE FROM " + RetSqlName("ZX1")
   cQuery += " WHERE ZX1_CHVNFE  <> ' ' "
   cQuery += " AND ZX1_TPDOC = 'NFE' "
   cQuery += " AND ZX1_STATUS = '5' "
   cQuery += " AND ZX1_EMISSA LIKE '"+ left(dtos(ddatabase),6)+"%' "
   cQuery += " AND D_E_L_E_T_ = ' ' "
   TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
   dbgotop()
   count to nzx
   dbgotop()
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" "+padl(nzx,5,'0')+" registros")
   While !(cAlias)->( Eof() )
      SXUF020A( (cAlias)->ZX1_CHVNFE, "", .F. )
      (cAlias)->( dbSkip() )
   End
   (cAlias)->( DbCloseArea() )
Return
// Analisa as diferenças de quantidade e preço entre a nota e o pedido de compras
Static Function AvalPcIt( cChvNfDiv )
   Local aDiverg := {} // -- { PEDIDO, ITEM, TIPO DIV, #NF, #PEDIDO, ITEM NF, PRODUTO, PROD.FORN, UM, R$TOTAL }
   Local aPedido := {} // -- { PEDIDO, ITEM, SALDO, QUANT.NF, PREÇO PC, PREÇO NF, ITEM NF, PRODUTO, PROD.FORN, UM }
   Local nPosPC  := 0
   Local nX      := 0
   Local aSettings := U_SXUF_007()
   Local lDivFor   := aSettings[18]=="S"
   Local lDivCom   := aSettings[19]=="S"
   Local cMailDiv  := AllTrim( aSettings[20] )
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Analisa as diferencas de quantidade e preco entre a nota e o pedido de compras")
   If Empty( cMailDiv ) .And. !( lDivCom .And. lDivFor )
      Return
   EndIf
   dbSelectArea("ZX2")
   dbSetOrder(1)
   dbSeek( xFilial("ZX2") + cChvNfDiv )
   While !ZX2->( Eof() ) .And. ZX2->ZX2_CHVNFE == cChvNfDiv
      If !Empty( ZX2->ZX2_PC ) .And. !Empty( ZX2->ZX2_ITEMPC )
         nPosPC := aScan( aPedido, {|o| o[1] == ZX2->ZX2_PC .And. o[2] == ZX2->ZX2_ITEMPC } )
         If nPosPC == 0
            aAdd( aPedido, { ZX2->ZX2_PC, ZX2->ZX2_ITEMPC, 0, ZX2->ZX2_QUANT, 0, ZX2->ZX2_VUNIT, ZX2->ZX2_ITEM, ZX2->ZX2_COD, AllTrim(ZX2->ZX2_CODFOR), AllTrim(ZX2->ZX2_UM) } )
         else
            aPedido[ nPosPC, 4 ] += ZX2->ZX2_QUANT
         EndIf
      EndIf
      ZX2->( dbSkip() )
   End
   For nX := 1 To Len( aPedido )
      SC7->( dbSetOrder(1) )
      If SC7->( dbSeek( xFilial("SC7") + aPedido[ nX, 1 ] + aPedido[ nX, 2 ] ) )
         aPedido[ nX, 3 ] := ( SC7->C7_QUANT - SC7->C7_QUJE )
         aPedido[ nX, 5 ] := SC7->C7_PRECO
      EndIf
   Next
   For nX := 1 To Len( aPedido )
      If aPedido[ nX, 4 ] > aPedido[ nX, 3 ]
         aAdd( aDiverg, { aPedido[ nX, 1 ], aPedido[ nX, 2 ], "Q", aPedido[ nX, 4 ], aPedido[ nX, 3 ], aPedido[ nX, 7 ], aPedido[ nX, 8 ], aPedido[ nX, 9 ], aPedido[ nX, 10 ], ( aPedido[ nX, 5 ] * ( aPedido[ nX, 4 ] - aPedido[ nX, 3 ] ) ) } )
      Endif
      If aPedido[ nX, 6 ] > aPedido[ nX, 5 ]
         aAdd( aDiverg, { aPedido[ nX, 1 ], aPedido[ nX, 2 ], "V", aPedido[ nX, 6 ], aPedido[ nX, 5 ], aPedido[ nX, 7 ], aPedido[ nX, 8 ], aPedido[ nX, 9 ], aPedido[ nX, 10 ], ( aPedido[ nX, 4 ] * ( aPedido[ nX, 6 ] - aPedido[ nX, 5 ] ) ) } )
      Endif
   Next
   If Len( aDiverg ) > 0
      MailDiv( aDiverg, cMailDiv, lDivCom, lDivFor )
   EndIf
Return
// Envia o e-mail de divergências
Static Function MailDiv( aDiverg, cMailDiv, lDivCom, lDivFor )
   Local nX      := 0
   Local nTotDiv := 0
   Local cTop    := ""
   Local cLines  := ""
   Local cBottom := ""
   Local cBody   := ""
   Local cAssunto:= ""
   Local cMailCom:= ""
   Local cFrom   := ""
   conout("[SXUF] "+procname()+" "+padl(procline(),4,'0')+" Envia o e-mail de divergencias")
   // Montagem do corpo do e-mail com as informações da nota e das divergências encontradas
   cTop := "<html><head><style>table, th, td {border: 1px solid black;}table {width: 100%; font-family: Arial;font-size:0.8em;}td {padding: 5px 5px 5px 5px;}</style></head><body><table><tbody>"
   cTop += "<tr style='background-color: #0000cc; font-weight: bolder; color: #ffffff;'><td colspan='11'>SULLAB - Relat&oacute;rio de diverg&ecirc;ncias de nota fiscal</td></tr>"
   cTop += "<tr style='background-color: #dde1e0;'><td colspan='11'>Dados da Nota Fiscal</td></tr>"
   cTop += "<tr style='background-color: #eef0f0;'><td>N&uacute;mero</td><td>S&eacute;rie</td><td>Emiss&atilde;o</td><td colspan='8'>Chave</td></tr>"
   cTop += "<tr><td>"+ ZX1->ZX1_DOC +"</td><td>"+ ZX1->ZX1_SERIE +"</td><td>"+ DtoC( ZX1->ZX1_EMISSA ) +"</td><td colspan='8'>"+ ZX1->ZX1_CHVNFE +"</td></tr>"
   cTop += "<tr style='background-color: #dde1e0;'><td colspan='11'>Itens com diverg&ecirc;ncia</td></tr>"
   cTop += "<tr style='background-color: #eef0f0;'><td>Item NF</td><td>Produto</td><td>Prod.Forn.</td><td>Descri&ccedil;&atilde;o</td><td>Tipo Div.</td><td>Pedido</td><td>Item PC</td><td>Qtd/Vlr PC</td><td>Qtd/Vlr NF</td><td>Diferen&ccedil;a</td><td><b>Total R$</b></td></tr>"
   // -- aDiverg { PEDIDO, ITEM, TIPO DIV, #NF, #PEDIDO, ITEM NF, PRODUTO, PROD.FORN, UM, R$TOTAL }
   For nX := 1 To Len( aDiverg )
      cLines += "<tr>"
      cLines += "<td align='center' width='5%'>"+ aDiverg[ nX, 6 ] +"</td>"
      cLines += "<td>"+ aDiverg[ nX, 7 ] +"</td>"
      cLines += "<td>"+ aDiverg[ nX, 8 ] +"</td>"
      cLines += "<td>"+ AllTrim( Posicione("SB1",1,xFilial("SB1")+aDiverg[ nX, 7 ],"B1_DESC") ) +"</td>"
      cLines += "<td align='center'>"+ Iif( aDiverg[ nX, 3 ] == "Q", "Quantidade", "Valor" ) +"</td>"
      cLines += "<td align='center'>"+ aDiverg[ nX, 1 ] +"</td>"
      cLines += "<td align='center'>"+ aDiverg[ nX, 2 ] +"</td>"
      cLines += "<td align='right'>"+ Iif( aDiverg[ nX, 3 ] == "V", "R$ ", "" ) + Transform( aDiverg[ nX, 5 ], "@E 999,999.99" ) + Iif( aDiverg[ nX, 3 ] == "Q", aDiverg[ nX, 9 ], "" ) +"</td>"
      cLines += "<td align='right'>"+ Iif( aDiverg[ nX, 3 ] == "V", "R$ ", "" ) + Transform( aDiverg[ nX, 4 ], "@E 999,999.99" ) + Iif( aDiverg[ nX, 3 ] == "Q", aDiverg[ nX, 9 ], "" ) +"</td>"
      cLines += "<td align='right'>"+ Iif( aDiverg[ nX, 3 ] == "V", "R$ ", "" ) + Transform( aDiverg[ nX, 4 ] - aDiverg[ nX, 5 ], "@E 999,999.99" ) + Iif( aDiverg[ nX, 3 ] == "Q", aDiverg[ nX, 9 ], "" ) +"</td>"
      cLines += "<td align='right'><b>R$ "+ Transform( aDiverg[ nX, 10 ], "@E 999,999.99" ) +"</b></td>"
      cLines += "</tr>"
      nTotDiv += aDiverg[ nX, 10 ]
      // Avaliar o comprador no loop pois pode ter mais de um pedido
      SC7->( dbSetOrder(1) )
      If SC7->( dbSeek( xFilial("SC7") + aDiverg[ nX, 1 ] + aDiverg[ nX, 2 ] ) )
         SY1->( dbSetOrder(3) )
         If SY1->( dbSeek( xFilial("SY1") + SC7->C7_USER ) )
            If !Empty( SY1->Y1_EMAIL ) .And. !( AllTrim( SY1->Y1_EMAIL ) $ cMailCom )
               If lDivCom
                  cMailCom += ";"+ AllTrim( SY1->Y1_EMAIL )
               Endif
               cFrom := Iif( Empty( cFrom ), SY1->Y1_EMAIL, cFrom )
            EndIf
         EndIf
      EndIf
   Next
   cBottom := "<tr style='line-height: 5px;'><td colspan='11'>&nbsp;</td></tr>"
   cBottom += "<tr style='background-color: #dde1e0;'>"
   cBottom += "<td colspan='5'>Total de diverg&ecirc;ncias: "+ cValToChar( Len( aDiverg ) ) +"</td>"
   cBottom += "<td colspan='5' align='right'><b>Impacto Financeiro Total</b></td>"
   cBottom += "<td align='right'><b>R$ "+ Transform( nTotDiv, "@E 999,999.99" ) +"</b></td></tr>"
   cBottom += "</tbody></table><p>Aten&ccedil;&atilde;o: este e-mail foi gerado automaticamente pelo sistema</p></body></html>"
   cBody := cTop + cLines + cBottom
cAssunto := "SULLAB - Divergencias da nota "+ ZX1->ZX1_DOC +" / "+ ZX1->ZX1_SERIE
   cMailTo := Iif( Len( cMailCom ) > 0, SubStr( cMailCom, 2 ), cMailCom )
   If lDivFor
      SA2->( dbSetOrder(1) )
      If SA2->( dbSeek( xFilial("SA2") + ZX1->ZX1_CLIFOR + ZX1->ZX1_LOJA ) )
         If Empty( cMailTo )
            cMailTo := AllTrim( SA2->A2_EMAIL )
         ElseIf !( AllTrim( SA2->A2_EMAIL ) $ cMailDiv )
            cMailDiv += Iif( Empty( cMailDiv ), AllTrim( SA2->A2_EMAIL ), ";"+ AllTrim( SA2->A2_EMAIL ) )
         EndIf
      EndIf
   EndIf
   If Empty( cMailTo ) .And. !Empty( cMailDiv ) .And. !lDivCom .And. !lDivFor
      cMailTo := cMailDiv
      cMailDiv := ""
   EndIf
   // Realiza o envio do e-mail com as divergências
   SXSF_048( cBody, cMailTo, cMailDiv, cAssunto, cFrom )
Return

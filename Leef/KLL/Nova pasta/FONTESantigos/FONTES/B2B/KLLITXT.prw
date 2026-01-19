#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

#DEFINE POS_CAB_FILIAL   1
#DEFINE POS_CAB_CLIENTE  2
#DEFINE POS_CAB_LOJA     3
#DEFINE POS_CAB_TABPRECO 4
#DEFINE POS_CAB_CONDPG   5
#DEFINE POS_CAB_TPFORNEC 6
#DEFINE POS_CAB_TRANSP   7
#DEFINE POS_CAB_FRETE    8
#DEFINE POS_CAB_ITENS    9
#DEFINE POS_CAB_TAMANHO  9 

#DEFINE POS_IT_NUMPV     1
#DEFINE POS_IT_ITEMPV    2
#DEFINE POS_IT_PROD      3
#DEFINE POS_IT_LOCAL     4
#DEFINE POS_IT_QTDE      5
#DEFINE POS_IT_PRECO     6
#DEFINE POS_IT_VALOR     7
#DEFINE POS_IT_DTENTREG  8
#DEFINE POS_IT_PEDCLI    9
#DEFINE POS_IT_ELIMRES   10
#DEFINE POS_IT_TAMANHO   10


/*/{Protheus.doc} KLLImpTxt
Importação de Arquivo TXT e geração de PV, sendo que essa chamada é realizada via MENU.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 31/08/2020
/*/
User Function KLLImpTxt()

    If MSGYESNO( "Confirma a leitura do(s) arquivo(s) TXT'(s) para geração do(s) Pedido(s) de Venda ?", "Importação TXT - B2B" )
        Processa( {|| KLLImp( .T., "" ) },  "Lendo arquivos TXT's...", "Incluindo / Alterando PV's..." )
    EndIf

Return


/*/{Protheus.doc} KLLImpSche
Importação de Arquio TXT e geração de PV, sendo que essa chamada é relizada via Schedule.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param aParam, array, Usuario e Senha do Schedule
/*/
User Function KLLImpSche( aParam )

    Local aTabelas := { "SC5,SC6,SC9,SA1,SA2,SB1,SE4" }

    RPCSetType(3)  //Nao consome licensas
    
    RpcSetEnv( aParam[1], aParam[2], /*Usuário*/, /*Senha*/, "FAT", "KLLITXT", aTabelas )

        KLLImp( .F., aParam[2] )
    
    RpcClearEnv()
	
Return


/*/{Protheus.doc} KLLImp
Rotina que fará a leitura dos arquivos TXT no diretório B2B do Servidor.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param lManual, logical, Indica se o processamento é Manual ( Menu ) ou Automático ( Schedule )
@param cFilProc, character, Filial do processamento
/*/
Static Function KLLImp( lManual, cFilProc )

    Local cDirB2B := SuperGetMV( "ES_IMPB2B",, "\b2b\" )
    Local cDirProc   := "\processados\"
    Local cLinha     := ""
    Local cErro      := ""
    Local cDoc       := ""
    Local cCGC       := ""
    Local cDtHrProc  := ""
    Local cObs		 := ""
    Local cNumPVAtu  := ""
    Local cOperacao  := "01"
    Local lLinITP    := .F.
    Local lLinPE1    := .F.
    Local lLinPE2    := .F.
    Local lLinFTP    := .F.
    Local nItem      := 1
    Local nArq       := 0
    Local nReg       := 0
    Local nQtdLinTxt := 0
    Local nTamC6ITEM := TamSX3("C6_ITEM")[1]
    Local dDtEntItem := CtoD('')
    Local aNovoPV    := {}
    Local aAlteraPV  := {}
    Local aArqs      := {}
    Local aDados     := {}
    Local aCabSC5    := {}
    Local aItemSC6   := {}
    Local aItemTmp   := {}
    Local aLogProc   := {}
    Local aEmpKLL    := FWArrFilAtu() // Função padrão

    Private cPVJaCarregado := ""
    Private nPsNum   := 0
    Private nPsObs   := 0
    Private nPsDtEnt := 0

    cCGC := AllTrim( aEmpKLL[ SM0_CGC ] ) // define SM0_CGC em FWCOMMAND.CH - arquivo padrão na release 25
    If Empty( cFilProc )
        cFilProc := AllTrim( aEmpKLL[ SM0_CODFIL ] ) // define SM0_CGC em FWCOMMAND.CH - arquivo padrão na release 25
    EndIf

    If Right( cDirB2B, 1 ) <> "\"
        cDirB2B := cDirB2B + "\"
    EndIf

    cDirProc := cDirB2B + "\processados\"

    If !ExistDir( cDirB2B )
        MakeDir( cDirB2B )
    EndIf

    If !ExistDir( cDirProc )
        MakeDir( cDirProc )
    EndIf

    aArqs := DIRECTORY( cDirB2B + "*.txt", "D" )
    
    If Len( aArqs ) <= 0
    	IIF( lManual, MsgInfo("Nao existem arquivos TXT no diretorio " + cDirB2B, "Importacao TXT - B2B"), NIL )
    EndIf

    dbSelectArea("SC5")
    dbSetOrder(1)
    
    dbSelectArea("SC6")
    dbSetOrder(1)
    

    // Faz a leitura de todos os arquivos que ainda nao foram lidos
    For nArq := 1 To Len( aArqs )

        cDtHrProc := DtoS( dDataBase ) + "-" + Replace( Left( Time(), 5 ), ":", "" ) + "-"

        nHdl := FT_FUse( cDirB2B + aArqs[ nArq, 1 ] ) // Abre o arquivo
        If nHdl <= 0
            IIf( lManual, Alert( "Arquivo " + cDirB2B + aArqs[ nArq, 1 ] + " não pode ser aberto ! " ), NIl )
            Loop
        EndIf
        
        aDados     := Array( POS_CAB_TAMANHO )
        aDados[POS_CAB_FILIAL]   := ""
        aDados[POS_CAB_CLIENTE]  := ""
        aDados[POS_CAB_LOJA]     := ""
        aDados[POS_CAB_TABPRECO] := ""
        aDados[POS_CAB_CONDPG]   := ""
        aDados[POS_CAB_TPFORNEC] := ""
        aDados[POS_CAB_TRANSP]   := ""
        aDados[POS_CAB_FRETE]    := ""
        aDados[POS_CAB_ITENS]    := {}
        aCabSC5         := {}
        aItemSC6        := {}
        aItemTmp        := {}
        aNovoPV         := {}
        aAlteraPV       := {}
        aLogProc        := {}
        cPVJaCarregado  := ""
        cErro           := ""
        cDoc	        := ""
        cObs            := ""
        nQtdLinTxt      := 0
        nItem           := 1
        lLinITP         := .F.
        lLinPE1         := .F.
        lLinPE2         := .F.
        lLinFTP         := .F.

        FT_FGOTOP()

        While !FT_FEof()

            // Linha com os 1022 Bytes do arquivo
            cLinha := FT_FReadln()
            nQtdLinTxt := nQtdLinTxt + 1

            If !Empty( cLinha )

                /*
                IDENTIF. INDICADOR
                REG      DE USO  OCORR. SUBORD.        NOME DO REGISTRO

                ITP        M       1             INICIO DA TRANSMISSAO PROCESSO
                PE1        M       N      ITP    Dados do Item                 
                PE2        M       1      PE1    Inform. de Entregas/Embarque  
                PE9        O       N      PE1                                  
                PE3        O       N      PE1    CRONOGRAMA DE ENTREGA/EMBARQUE
                PE5        O       N      PE3    COMPL CRONOGR ENTREGA/EMBARQUE
                PE6        O       N      PE1    DADOS COMPLEMENTARES DO ITEM  
                PE7        O       1      PE1    DADOS DA EMB. PRIM. DO CLIENTE
                PE8        O       1      PE1    DADOS DA EMB. SEC. DO CLIENTE 
                PE4        O       1      PE1    DADOS DA EMBALAGEM            
                TE1        O       1      PE1    TEXTO LIVRE                   
                FTP        M       1      TE1    TERMINO TRANSMISSAO PROCESSO  
                */

                If Left( cLinha, 3 ) == "ITP"
                    // Verifica os dados do Cabeçalho como CNPJ de Origem e Destino.
                    cErro += TpRegITP( cLinha, @aDados, cCGC, cFilProc )
                    lLinITP := .T.
                EndIf

                If Left( cLinha, 3 ) == "PE1"
                    // Verifica os dados do Item ( Produto ).
                    cErro += TpRegPE1( cLinha, @aDados, cOperacao )
                    lLinPE1 := .T.
                EndIf

                If Left( cLinha, 3 ) == "PE2"
                    // Verifica os dados das Entregas.
                    cErro += TpRegPE2( cLinha )
                    lLinPE2 := .T.
                EndIf

                If Left( cLinha, 3 ) == "PE3"
                    // Verifica o Cronograma de entregas, aqui terao as Quantidades e Datas de Entregas.
                    cErro += TpRegPE3( cLinha, @aDados )
                    lLinPE2 := .T.
                EndIf

                If Left( cLinha, 3 ) == "FTP"
                    // Verifica os dados do Termino do arquivo.
                    cErro += TpRegFTP( cLinha, nQtdLinTxt )
                    lLinFTP := .T.
                EndIf

            EndIf

            FT_FSkip()
        Enddo

        If !lLinITP
            cErro += "Não foi localizada a linha do Cabecalho do arquivo."+CRLF
        EndIf

        If !lLinPE1
            cErro += "Não foi localizada a linha com os dados do Item ( Produto )."+CRLF
        EndIf

        If !lLinPE2
            cErro += "Não foi localizada a linha com os dados das Entregas."+CRLF
        EndIf

        If !lLinFTP
            cErro += "Não foi localizada a linha do Termino do arquivo."+CRLF
        EndIf

        FT_FUse() // Fecha o arquivo

        If Empty( cErro )

            // Realiza a Eliminação de Resíduo
            Begin Transaction
                For nReg := 1 To Len( aDados[POS_CAB_ITENS] )

                    If aDados[POS_CAB_ITENS,nReg,POS_IT_ELIMRES] == "S"

                        SC5->( DbSeek( aDados[POS_CAB_FILIAL] + aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] ) ) 
                        
                        SC6->( DbSeek( aDados[POS_CAB_FILIAL] + aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] + aDados[POS_CAB_ITENS,nReg,POS_IT_ITEMPV] ) ) 

                        If MaResDoFat( nil, .F./*Item sem Bloqueio*/, .T./*Verifica as liberações do PV*/, 0, .F./*Nao contabiliza*/, .F./*Nao mostra a contabilizacao*/ )
                            AADD( aLogProc, "Eliminado o residuo do PV e Item " + aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] + " / " + aDados[POS_CAB_ITENS,nReg,POS_IT_ITEMPV] + CRLF )
                            // Limpa os dados para que possa ser feita a inclusão do PV
                            aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV]   := ""
                            aDados[POS_CAB_ITENS,nReg,POS_IT_ITEMPV]  := ""
                            aDados[POS_CAB_ITENS,nReg,POS_IT_ELIMRES] := ""
                        Else
                            cErro += "Erro na Eliminacao de Residuo do PV e Item " + aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] + " / " + aDados[POS_CAB_ITENS,nReg,POS_IT_ITEMPV]  + CRLF
                            DisarmTransaction()
                            Break // Segue para o proximo comando apos o End Transaction
                        EndIf

                    EndIf
                Next
            End Transaction
        
        EndIf

        If Empty( cErro )

            // O cabecalho do PV incluido ou alterado serah sempre igual... pois todos os PV`s sao do Cliente MBB.            
            aAdd( aCabSC5, {"C5_FILIAL" , aDados[POS_CAB_FILIAL]                          , Nil} )
            aAdd( aCabSC5, {"C5_NUM"    , cDoc                                            , Nil} )
            aAdd( aCabSC5, {"C5_TIPO"   , "N"                                             , Nil} )
            aAdd( aCabSC5, {"C5_CLIENTE", aDados[POS_CAB_CLIENTE]                         , Nil} )
            aAdd( aCabSC5, {"C5_LOJACLI", aDados[POS_CAB_LOJA]                            , Nil} )
            aAdd( aCabSC5, {"C5_TABELA" , aDados[POS_CAB_TABPRECO]                        , Nil} )
            aAdd( aCabSC5, {"C5_CONDPAG", aDados[POS_CAB_CONDPG]                          , Nil} )
            aAdd( aCabSC5, {"C5_PEDREPO", IIF(aDados[POS_CAB_TPFORNEC]=="R", "S", "N")    , Nil} )
            aAdd( aCabSC5, {"C5_VEND1"  , "000001"					                      , Nil} )
            aAdd( aCabSC5, {"C5_OBS"    , cObs						                      , Nil} )
            aAdd( aCabSC5, {"C5_EMISSAO", dDataBase 				                      , Nil} )
            aAdd( aCabSC5, {"C5_FECENT" , dDataBase 				                      , Nil} )
            // Jorge Alberto - Solutio - 24/02/2021 - #26412 - Incluído aqui para não bloquear no PE_MT410TOK.prw
            aAdd( aCabSC5, {"C5_TPFORNE", "P"       				                      , Nil} )
            aAdd( aCabSC5, {"C5_SEGMENT", IIF(aDados[POS_CAB_TPFORNEC]=="R", "005", "001"), Nil} )
            aAdd( aCabSC5, {"C5_TRANSP" , aDados[ POS_CAB_TRANSP]                         , Nil} )
            aAdd( aCabSC5, {"C5_TPFRETE", aDados[ POS_CAB_FRETE]                          , Nil} )

            // Aqui vamos separar o que sera um Novo PV e o PV deverah ser Alterado !
            For nReg := 1 To Len( aDados[POS_CAB_ITENS] )

                If Empty( aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] )
                    AADD( aNovoPV, aClone( aDados[POS_CAB_ITENS,nReg] ) )
                // Só vai alterar o PV quando o Item não teve Eliminação de Resíduo
                ElseIf aDados[POS_CAB_ITENS,nReg,POS_IT_ELIMRES] <> "S"
                    AADD( aAlteraPV, aClone( aDados[POS_CAB_ITENS,nReg] ) )
                EndIf

            Next

            nPsNum   := aScan(aCabSC5,{|x| x[1] = "C5_NUM"})
            nPsObs   := aScan(aCabSC5,{|x| x[1] = "C5_OBS"})
            nPsDtEnt := aScan(aCabSC5,{|x| x[1] = "C5_FECENT"})
            dDtEntItem := CtoD('')

            // ############################################################################################
            // INICIO - Processamento do array aNovoPV com todos os Itens dos novos PV que serao INCLUIDOS
            // ############################################################################################

            // Ordeno o array pelas Datas de Entregas, pois será gerado UM PV para cada data de entrega.
            aSort( aNovoPV,,, { |x,y| x[POS_IT_DTENTREG] < y[POS_IT_DTENTREG] } )

            // Processa os Dados para gerar os PV's
            For nReg := 1 To Len( aNovoPV )

                If aNovoPV[nReg,POS_IT_QTDE] <= 0
                    Loop
                EndIf

                // Pego a primeira data de entrega
                If Empty( dDtEntItem )
                    dDtEntItem := aNovoPV[ 1, POS_IT_DTENTREG]
                EndIf

                aItemTmp := {}

                aAdd( aItemTmp, {"C6_FILIAL" , aDados[POS_CAB_FILIAL]           , Nil} )
                aAdd( aItemTmp, {"C6_ITEM"   , StrZero( nItem, nTamC6ITEM )     , Nil} )
                aAdd( aItemTmp, {"C6_PRODUTO", aNovoPV[nReg,POS_IT_PROD]	    , Nil} )
                aAdd( aItemTmp, {"C6_LOCAL"  , aNovoPV[nReg,POS_IT_LOCAL]	    , Nil} )
                aAdd( aItemTmp, {"C6_QTDVEN" , aNovoPV[nReg,POS_IT_QTDE]	    , Nil} )
                aAdd( aItemTmp, {"C6_QTDLIB" , 0                                , Nil} ) // Pedido incluido Bloqueado
                aAdd( aItemTmp, {"C6_PRCVEN" , aNovoPV[nReg,POS_IT_PRECO]	    , Nil} )
                aAdd( aItemTmp, {"C6_VALOR"  , aNovoPV[nReg,POS_IT_VALOR]	    , Nil} )
                aAdd( aItemTmp, {"C6_ENTREG" , aNovoPV[nReg,POS_IT_DTENTREG]    , Nil} )
                aAdd( aItemTmp, {"C6_OPER"   , cOperacao                        , Nil} )
                aAdd( aItemTmp, {"C6_PEDCLI" , aNovoPV[nReg,POS_IT_PEDCLI]      , Nil} )

                aAdd( aItemSC6, aItemTmp )
                nItem := nItem + 1

                // Verifica se a proxima Data de Entrega eh diferente, entao cria o PV.
                If dDtEntItem <> aNovoPV[ MIN(nReg+1,Len( aNovoPV ) ), POS_IT_DTENTREG]

                    AADD( aLogProc, CriaPV( aArqs[nArq,1], aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc ) )

                    aItemTmp := {}
                    aItemSC6 := {}
                    nItem    := 1

                    dDtEntItem := aNovoPV[ MIN(nReg+1,Len( aNovoPV ) ), POS_IT_DTENTREG]
                EndIf

            Next

            // Casos em que tenha uma ultima data
            If Len( aItemSC6 ) > 0
                AADD( aLogProc, CriaPV( aArqs[nArq,1], aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc ) )
            EndIf

            // ############################################################################################
            // FIM - Processamento do array aNovoPV com todos os Itens dos novos PV que serao INCLUIDOS
            // ############################################################################################


            // ############################################################################################
            // INICIO - Processamento do array aAlteraPV com todos os Itens dos PV que serao ALTERADOS
            // ############################################################################################

            aItemTmp := {}
            aItemSC6 := {}
            
            // Ordeno o array pelas Codigo e item do PV
            aSort( aAlteraPV,,, { |x,y| x[POS_IT_NUMPV] + x[POS_IT_ITEMPV] < y[POS_IT_NUMPV] + y[POS_IT_ITEMPV] } )

            // Pegoo primeio PV
            If Len( aAlteraPV ) > 0
                cNumPVAtu := aAlteraPV[ 1, POS_IT_NUMPV]
            EndIf

            // Processa os Dados para Alterar os PV's
            For nReg := 1 To Len( aAlteraPV )

                aItemTmp := {}
                
                aAdd( aItemTmp, {"LINPOS"    , "C6_ITEM"                        , aAlteraPV[nReg,POS_IT_ITEMPV]} )

                // Quantidde Zero, então deleta o item
                If aAlteraPV[nReg,POS_IT_QTDE] <= 0
                    aAdd( aItemTmp, {"AUTDELETA" , "S"                          , Nil} )
                Else
                    aAdd( aItemTmp, {"AUTDELETA" , "N"                          , Nil} )
                EndIf

                aAdd( aItemTmp, {"C6_ITEM"   , aAlteraPV[nReg,POS_IT_ITEMPV]    , Nil} )
                aAdd( aItemTmp, {"C6_PRODUTO", aAlteraPV[nReg,POS_IT_PROD]	    , Nil} )
                aAdd( aItemTmp, {"C6_LOCAL"  , aAlteraPV[nReg,POS_IT_LOCAL]	    , Nil} )
                aAdd( aItemTmp, {"C6_QTDVEN" , aAlteraPV[nReg,POS_IT_QTDE]	    , Nil} )
                aAdd( aItemTmp, {"C6_QTDLIB" , 0                                , Nil} ) // Pedido incluido Bloqueado
                aAdd( aItemTmp, {"C6_PRCVEN" , aAlteraPV[nReg,POS_IT_PRECO]	    , Nil} )
                aAdd( aItemTmp, {"C6_VALOR"  , aAlteraPV[nReg,POS_IT_VALOR]	    , Nil} )
                aAdd( aItemTmp, {"C6_ENTREG" , aAlteraPV[nReg,POS_IT_DTENTREG]  , Nil} )
                aAdd( aItemTmp, {"C6_OPER"   , cOperacao                        , Nil} )
                aAdd( aItemTmp, {"C6_PEDCLI" , aAlteraPV[nReg,POS_IT_PEDCLI]    , Nil} )

                aAdd( aItemSC6, aItemTmp )

                dDtEntItem := aAlteraPV[nReg,POS_IT_DTENTREG]

                // Verifica se a proxima Data de Entrega eh diferente, entao cria o PV.
                If cNumPVAtu <> aAlteraPV[ MIN(nReg+1,Len( aAlteraPV ) ), POS_IT_NUMPV]

                    AADD( aLogProc, AlteraPV( aArqs[nArq,1], aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc, cNumPVAtu ) )

                    aItemTmp := {}
                    aItemSC6 := {}

                    cNumPVAtu := aAlteraPV[ MIN(nReg+1,Len( aAlteraPV ) ), POS_IT_NUMPV]
                EndIf

            Next

            // Casos em que tenha uma ultima data 
            If Len( aItemSC6 ) > 0
                AADD( aLogProc, AlteraPV( aArqs[nArq,1], aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc, cNumPVAtu ) )
            EndIf

            // ############################################################################################
            // FIM - Processamento do array aAlteraPV com todos os Itens dos PV que serao ALTERADOS
            // ############################################################################################

        EndIf

        // Crio um arquivo de LOG com os dados dos PV incluidos/alterados OU com os dados dos erros.
        GeraLog( cDirProc + cDtHrProc + Left( aArqs[nArq,1], Len(aArqs[nArq,1]) -4 ) + ".log" , cErro, aLogProc )

        // Move o arquivo para o diretório \processados\
        If frename( cDirB2B + aArqs[ nArq, 1 ], cDirProc + cDtHrProc + aArqs[ nArq, 1 ] ) <> 0
            If lManual
                MsgAlert( "Erro para copiar o arquivo " + aArqs[ nArq, 1 ] )
            Else
                MemoWrit( cDirB2B + cDtHrProc + Left( aArqs[nArq,1], Len(aArqs[nArq,1]) -4 ) + ".log", "Erro para copiar o arquivo " + aArqs[ nArq, 1 ] )
            EndIf
        EndIf

        // Fim da leitura do Arquivo e geração dos PV !
    Next

Return

/*/{Protheus.doc} CriaPV
Incluir o PV no Protheus
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cArqTXT, character, Caminho do arquivo TXT processado
@param aCabSC5, array, Cabeçalho do PV
@param aItemSC6, array, Itens do PV
@param lManual, logical, Indica se o processamento é via Menu ou Schedule
@param dDtEntItem, date, Data de Entrega prevista
@param cDirProc, character, Caminho do log gerado quando tiver erro no processamento via Schedule
@param cDtHrProc, character, Data e Hora do processamento
@return character, Informa o processamento da Inclusao do PV
/*/
Static Function CriaPV( cArqTXT, aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc )

    Local cDoc     := ""
    Local cObs     := ""
    Local cLogProc := ""
    
    cDoc := GetSxeNum("SC5","C5_NUM")
    RollBackSx8()

    cObs := "PV criado automaticamente em " + DtoC( dDataBase ) + " as " + Time() + " conforme arquivo " + cArqTXT

    aCabSC5[nPsNum,2]   := cDoc
    aCabSC5[nPsObs,2]   := cObs
    aCabSC5[nPsDtEnt,2] := dDtEntItem

    lMsErroAuto := .F.
    MSExecAuto( { | x, y, z | MATA410( x, y, z ) }, aCabSC5, aItemSC6, 3 )

    If lMsErroAuto
        cLogProc := "Erro na Inclusao do PV " + cDoc + CRLF

        //If lManual
            //MostraErro()
        //Else
            MostraErro( cDirProc, cDtHrProc + "Erro-Inclusao-PV_" + Left( cArqTXT, Len(cArqTXT) -4 ) + ".log" )
        //EndIf
        
    Else
        cLogProc := "Foi Incluida na Filial " + aCabSC5[1,2] + " o PV " + cDoc + " para Entrega em " + DtoC( dDtEntItem ) + CRLF
    EndIf
    
Return( cLogProc )



/*/{Protheus.doc} AlteraPV
Alterar o PV no Protheus
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cArqTXT, character, Caminho do arquivo TXT processado
@param aCabSC5, array, Cabeçalho do PV
@param aItemSC6, array, Itens do PV
@param lManual, logical, Indica se o processamento é via Menu ou Schedule
@param dDtEntItem, date, Data de Entrega prevista
@param cDirProc, character, Caminho do log gerado quando tiver erro no processamento via Schedule
@param cDtHrProc, character, Data e Hora do processamento
@param cNumPVAtu, character, Número do PV que já existe no Protheus para o Pedido de Compra e produto
@return character, Informa o processamento da Alteracao do PV
/*/
Static Function AlteraPV( cArqTXT, aCabSC5, aItemSC6, lManual, dDtEntItem, cDirProc, cDtHrProc, cNumPVAtu )

    Local cObs     := ""
    Local cObsAtual:= ""
    Local cLogProc := ""

    cObs := "PV atualizado automaticamente em " + DtoC( dDataBase ) + " as " + Time() + " conforme arquivo " + cArqTXT

    aCabSC5[nPsNum,2] := cNumPVAtu

    cObsAtual := Posicione( "SC5", 1, xFilial("SC5") + cNumPVAtu, "C5_OBS" )
    If !Empty( cObsAtual )
        aCabSC5[nPsObs,2] := cObsAtual + CRLF + cObs
    Else
        aCabSC5[nPsObs,2] := cObs
    EndIf
    aCabSC5[nPsDtEnt,2] := dDtEntItem
    
    lMsErroAuto := .F.
    MSExecAuto( { | x, y, z | MATA410( x, y, z ) }, aCabSC5, aItemSC6, 4 /*Alteracao*/ )
    // Para alterar PV tem umas Regras diferentes
    // https://tdn.totvs.com/pages/releaseview.action?pageId=6784012
    // https://centraldeatendimento.totvs.com/hc/pt-br/articles/360026905931-MP-ADVPL-Exemplo-de-rotina-autom%C3%A1tica-MATA410-exclus%C3%A3o-de-item-e-inclus%C3%A3o-de-outro

    If lMsErroAuto
        cLogProc := "Erro na Alteracao do PV " + cNumPVAtu + CRLF

        //If lManual
            //MostraErro()
        //Else
            MostraErro( cDirProc, cDtHrProc + "Erro-Alteracao-PV_" + cNumPVAtu + "-" + Left( cArqTXT, Len(cArqTXT) -4 ) + ".log" )
        //EndIf
        
    Else
        cLogProc := "Foi alterado na Filial " + aCabSC5[1,2] + " o PV " + cNumPVAtu + " para Entrega em " + DtoC( dDtEntItem ) + CRLF
    EndIf

Return( cLogProc )


/*/{Protheus.doc} GeraLog
Gera o Log do processamento do arquivo da MBB
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cArq, character, Diretorio e Nome do arquivo de log que serah criado
@param cErro, character, Texto com o erro durante o processamento
@param aLogProc, array, Array com as informacoes geradas durante o processamento
/*/
Static Function GeraLog( cArq, cErro, aLogProc )
    
    Local nHdl := 0
    Local nReg := 0
    
    nHdl := fCreate( cArq, 0,,.F. )

    If !Empty( cErro )
        fWrite( nHdl, cErro + CRLF )
    EndIf

    For nReg := 1 To Len( aLogProc )
        fWrite( nHdl, aLogProc[nReg] )
    Next

    fClose( nHdl )
Return


/*/{Protheus.doc} TpRegITP
Verifica os dados do Cabeçalho como CNPJ de Origem e Destino.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cLinha, character, Texto com a linha que está no arquivo TXT
@param aDados, array, Array com os dados do cabeçalho do PV
@param cCGC, character, CGC da Filial do Protheus
@param cFilLogado, character, Filial logado
@return character, Texto com o erro das validações realizadas
/*/
Static Function TpRegITP( cLinha, aDados, cCGC, cFilLogado )

    Local cTabela    := ""
    Local cCondPG    := ""
    Local cErroEstru := ""
    Local cCNPJTxt   := SubStr( cLinha, 26, 14 )

    If Val( SubStr( cLinha, 4, 3 ) ) <= 0
        cErroEstru := 'ITP Nao identificado codigo de Processo. Conteudo atual "' + SubStr( cLinha, 4, 3 ) + '" e conteudo esperado deve ser um numero maior do que zero.'+CRLF

    ElseIf Val( SubStr( cLinha, 7, 2 ) ) <= 0
        cErroEstru := 'ITP Nao identificada a Versao do arquivo. Conteudo atual "' + SubStr( cLinha, 7, 2 ) + '" e conteudo esperado deve ser um numero maior do que zero.'+CRLF

    ElseIf Empty( AjustaDtEntg( SubStr( cLinha, 14, 6 ) ) )
        cErroEstru := 'ITP Nao identificada a Data da geracao do aquivo. Conteudo atual "' + SubStr( cLinha, 14, 6 ) + '".'+CRLF

    ElseIf ( Val( SubStr( cLinha, 20, 2 ) ) <= 0 .Or. Val( SubStr( cLinha, 20, 2 ) ) > 24 )
        cErroEstru := 'ITP Nao identificada a Hora da geracao do aquivo. Conteudo atual "' + SubStr( cLinha, 20, 2 ) + '".'+CRLF

    ElseIf ( Val( SubStr( cLinha, 22, 2 ) ) < 0 .Or. Val( SubStr( cLinha, 22, 2 ) ) >= 60 )
        cErroEstru := 'ITP Nao identificados os Minutos da geracao do aquivo. Conteudo atual "' + SubStr( cLinha, 22, 2 ) + '".'+CRLF

    ElseIf ( Val( SubStr( cLinha, 24, 2 ) ) < 0 .Or. Val( SubStr( cLinha, 24, 2 ) ) >= 60 )
        cErroEstru := 'ITP Nao identificados os Segundos da geracao do aquivo. Conteudo atual "' + SubStr( cLinha, 24, 2 ) + '".'+CRLF

    ElseIf cCNPJTxt <> "59104273000129" // CNPJ da MBB no Protheus da KLL
        cErroEstru := 'ITP Nao identificado CNPJ do Tranmissor. Conteudo atual "' + cCNPJTxt + '" e conteudo esperado deve ser o CNPJ da MBB no Protheus.'+CRLF

    ElseIf ( !Empty( SubStr( cLinha, 40, 14 ) ) .And. SubStr( cLinha, 40, 14 ) <> cCGC )
        cErroEstru := 'ITP Nao identificado CNPJ do Receptor ( Empresa no Protheus ). Conteudo atual "' + SubStr( cLinha, 40, 14 ) + '".'+CRLF

    EndIf

    If Empty( cErroEstru )
        DbSelectArea("SA1")
        DbSetOrder(3) // A1_FILIAL + A1_CGC
        If SA1->( DbSeek( FWxFilial("SA1") + cCNPJTxt ) )

            cTabela := SA1->A1_TABELA

            If Empty( cTabela )
                cCondPG := SA1->A1_COND

                If Empty( cTabela ) .And. Empty( cCondPG )
                    cErroEstru += "Tabela de Preco e Condicao de Pagamento nao foram informados para o cliente."+CRLF
                EndIf
            Else
                DbSelectArea("DA0")
                DbSetOrder( 1 ) // DA0_FILIAL + DA0_CODTAB
                If DbSeek( FWxFilial("DA0") + cTabela )

                    If DA0->DA0_ATIVO <> "1"
                        cErroEstru += "Tabela de Preco " + cTabela + " inativa."+CRLF
                    EndIf

                    If Empty( DA0->DA0_CONDPG )
                        cErroEstru += "Nao existe Condicao de Pagamento para a Tabela de Preco " + cTabela + CRLF
                    Else
                        cCondPG := DA0->DA0_CONDPG
                    EndIf
                Else
                    cErroEstru += "Tabela de Preco " + cTabela + " nao localizada no cadastro."+CRLF
                EndIf
            EndIf

            aDados[ POS_CAB_FILIAL  ] := cFilLogado
            aDados[ POS_CAB_CLIENTE ] := SA1->A1_COD
            aDados[ POS_CAB_LOJA    ] := SA1->A1_LOJA
            aDados[ POS_CAB_TABPRECO] := cTabela
            aDados[ POS_CAB_CONDPG  ] := cCondPG
            aDados[ POS_CAB_TRANSP  ] := SA1->A1_TRANSP
            aDados[ POS_CAB_FRETE   ] := SA1->A1_TPFRET
            aDados[ POS_CAB_ITENS   ] := {}
        Else
            cErroEstru := 'ITP Nao localizado o Cliente e Loja com o CNPJ "' + cCNPJTxt + '".'+CRLF
        EndIf
    EndIf

Return( cErroEstru )



/*/{Protheus.doc} TpRegPE1
Verifica os dados do Item ( Produto ).
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cLinha, character, Texto com a linha que está no arquivo TXT
@param aDados, array, Array com os dados do cabeçalho do PV
@param cOperacao, character, Código com a Operação usada para encontrar o TES 
@return character, Texto com o erro das validações realizadas
/*/
Static Function TpRegPE1( cLinha, aDados, cOperacao )

    Local cErroEstru      := ""
    Local cTes            := ""
    Local cProd           := AllTrim(SubStr( cLinha, 37, 30 ))
    Local cPedCli         := SubStr( cLinha, 97, 12 )
    Local cTpFornecimento := SubStr( cLinha, 128, 1 )
    Local nPreco          := 0
    
    If Val( SubStr( cLinha, 4, 3 ) ) <= 0
        cErroEstru := 'PE1 Nao identificado o codigo da Fabrica de Destino. Conteudo atual "' + SubStr( cLinha, 4, 3 ) + '" e conteudo esperado deve ser um numero maior do que zero.'+CRLF

    ElseIf ( Val( SubStr( cLinha, 7, 9 ) ) <= 0 .Or. Empty( SubStr( cLinha, 7, 9 ) ) )
        cErroEstru := 'PE1 Nao identificado o Programa da peca/material. Conteudo atual "' + SubStr( cLinha, 7, 9 ) + '".'+CRLF

    ElseIf Empty( AjustaDtEntg( SubStr( cLinha, 16, 6 ) ) )
        cErroEstru := 'PE1 Nao identificada a Data de emissao do Programa da peca/material. Conteudo atual "' + SubStr( cLinha, 16, 6 ) + '".'+CRLF

    ElseIf Empty( cProd )
        cErroEstru := 'PE1 Nao identificado o Codigo interno atribuido pelo cliente para os itens que adquire do fornecedor. Conteudo atual "' + cProd + '".'+CRLF

    ElseIf ( Val( cPedCli ) <= 0 .Or. Empty( cPedCli ) )
        cErroEstru := 'PE1 Nao identificado numero do Pedido de Compra. Conteudo atual "' + cPedCli + '".'+CRLF

    ElseIf Empty( SubStr( cLinha, 125, 2 ) )
        cErroEstru := 'PE1 Nao identificado o codigo da Unidade de Medida. Conteudo atual "' + SubStr( cLinha, 125, 2 ) + '".'+CRLF

    ElseIf ! ( cTpFornecimento $ "P/R/T/E/X/A/F" )
        cErroEstru := 'PE1 Nao identificado o Tipo de Fornecimento. Conteudo atual "' + cTpFornecimento + '" e conteudo esperado deve ser uma dessas letras "P/R/T/E/X/A/F".'+CRLF

    EndIf

    /*
    Tipo de Fornecimento:
    P=Producao 
    R=Reposicao 
    T=Triangulacao 
    E=Exportacao
    X=Outros 
    A=Amostra 
    F=Ferramentas e Solucoes.                
    */
    aDados[POS_CAB_TPFORNEC] := cTpFornecimento

    If !Empty( cProd )
        DbSelectArea("SA7")
        DbSetOrder( 3 ) // A7_FILIAL + A7_CLIENTE + A7_LOJA + A7_CODCLI
        If DbSeek( FWxFilial( "SA7") + aDados[POS_CAB_CLIENTE] + aDados[POS_CAB_LOJA] + cProd )
            
            DbSelectArea("SB1")
            DbSetOrder(1)
            DbSeek( FWxFilial("SB1") + SA7->A7_PRODUTO )

            If Empty( aDados[ POS_CAB_TABPRECO] )
                nPreco := SA7->A7_PRECO01
            Else
                nPreco := TabPrecoMBB( aDados[POS_CAB_TABPRECO], SA7->A7_PRODUTO )
            EndIf

            If nPreco <= 0
                cErroEstru += 'PE1 Nao foi localizado Preco de Venda no cadastro de "Tabela de Preco" e no cadastro "Produto X Cliente", para o Produto ' + SA7->A7_PRODUTO + '.'+CRLF
            Else
                aPV := GetNumPV( cPedCli, SA7->A7_PRODUTO )

                If Empty( aPV[3] )

                    // Função Local para adicionar Produtos no array aDados
                    // O Armazem/Local estah fixo com o valor 40 porque existe um Gatilho do C6_PRODUTO e Sequencia 011 que deixa fixo esse valor.
                    AddProd( @aDados, SA7->A7_PRODUTO, "40"/*SB1->B1_LOCPAD*/, 0 /* nQtd */, nPreco, CtoD("") /* dDtEntreg */, cPedCli )
                Else
                    cErroEstru += "PE1 Pedido de Compra " + AllTrim( cPedCli ) + " e Produto " + AllTrim(SA7->A7_PRODUTO) + " nao pode ser incluido/alterado pois a Nota Fiscal " + aPV[3] + " ja foi gerada." + CRLF
                EndIf
            EndIf
        Else
            cErroEstru += 'PE1 Nao foi localizado o Produto ' + cProd + ' no cadastro de Produto x Cliente (SA7).'+CRLF
        EndIf

        If !Empty( aDados[POS_CAB_CLIENTE] )
            cTes := MaTesInt(2,cOperacao,aDados[POS_CAB_CLIENTE],aDados[POS_CAB_LOJA],"C",SA7->A7_PRODUTO,NIL)
            If Empty( cTes )
                cErroEstru += "Nao foi possivel localizar TES Inteligente para o Cliente " + aDados[POS_CAB_CLIENTE]+" / "+aDados[POS_CAB_LOJA] + " e Produto " + AllTrim(SA7->A7_PRODUTO) + '.' + CRLF
            EndIf
        EndIf

    EndIf

Return( cErroEstru )



/*/{Protheus.doc} TabPrecoMBB
Função que retorna a tabela de preço do cliente
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cCodTab, character, Código da Tabela de preço
@param cProd, character, Código do Produto
@return numeric, Preço do Produto
/*/
Static Function TabPrecoMBB( cCodTab, cProd )

    Local nPrc := 0
    Local cAliasDA1 := ""
    Local cQuery := ""
    Local aTmPrcVen := TamSX3("DA1_PRCVEN" )

    cAliasDA1 := GetNextAlias()
    cQuery += "SELECT DA1_DATVIG, DA1_PRCVEN "
    cQuery += "FROM " + RetSqlName( "DA1" ) + " "
    cQuery += "WHERE D_E_L_E_T_ = ' ' "
    cQuery += "AND DA1_FILIAL = '" + xFilial("DA1") + "' "
    cQuery += "AND DA1_CODTAB = '" + cCodTab + "' "
    cQuery += "AND DA1_CODPRO = '" + cProd + "' "
    cQuery += "AND DA1_DATVIG <= '" + DtoS( dDataBase ) + "' "
    cQuery += "AND DA1_ATIVO = '1' "
    cQuery += "ORDER BY DA1_DATVIG DESC "
    cQuery := ChangeQuery( cQuery )

    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasDA1,.F.,.T. )
    TcSetField((cAliasDA1), "DA1_DATVIG", "D", 8, 0)
    TcSetField((cAliasDA1), "DA1_PRCVEN", "N", aTmPrcVen[1], aTmPrcVen[2])

    If (cAliasDA1)->( !EOF() )
        nPrc := (cAliasDA1)->DA1_PRCVEN
    EndIf
    (cAliasDA1)->( DbCloseArea() )

Return( nPrc )


/*/{Protheus.doc} TpRegPE2
Verifica os dados das Entregas.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cLinha, character, Linha do TXT que está sendo processada
@return character, Texto com o erro das validações realizadas
/*/
Static Function TpRegPE2( cLinha )

    Local cErroEstru := ""

    If( ! ( SubStr( cLinha, 105, 1 ) $ "1/2" ) .And. !Empty( SubStr( cLinha, 105, 1 ) ) )
        cErroEstru := 'PE2 Nao identificada o Tipo de Programacao ( Posicao 105 ). Conteudo atual "' + SubStr( cLinha, 105, 1 ) + '" e conteudo esperado deve ser 1 ou 2.'+CRLF

    EndIf

Return( cErroEstru )


/*/{Protheus.doc} TpRegPE3
Verifica as Quantidades e Datas de Entregas
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cLinha, character, Linha do TXT que está sendo processada
@param aDados, array, Array com os dados do cabeçalho do PV
@return character, Texto com o erro das validações realizadas
/*/
Static Function TpRegPE3( cLinha, aDados )

    Local cErroEstru := ""
    Local dDtEntreg  := CtoD("")    
    Local aEntregas  := {}
    Local nTmC6VALOR := TamSX3("C6_VALOR")[2]
    Local nEnt       := 0
    Local nQtd       := 0
    Local nReg       := Len( aDados[POS_CAB_ITENS] )
    Local lAdicProd  := .F.

    // #################################################
    // No arquivo existem 7 Datas de Entregas possiveis
    // sendo que somente a primeira data eh obrigatoria.
    // #################################################
    AADD( aEntregas, {  04,  12 } ) // 1a
    AADD( aEntregas, {  21,  29 } ) // 2a
    AADD( aEntregas, {  38,  46 } ) // 3a
    AADD( aEntregas, {  55,  63 } ) // 4a
    AADD( aEntregas, {  72,  80 } ) // 5a
    AADD( aEntregas, {  89,  97 } ) // 6a
    AADD( aEntregas, { 106, 114 } ) // 7a
   
    For nEnt := 1 To Len( aEntregas )
        
        lAdicProd  := .F.
        dDtEntreg := AjustaDtEntg( SubStr( cLinha, aEntregas[ nEnt, 1 ], 6 ) ) // Coluna 1 do array tem a posicao da Data
        nReg      := Len( aDados[POS_CAB_ITENS] )

        If Empty( dDtEntreg )
            Loop
        EndIf

        If nReg <= 0
            Exit
        EndIf

        If nEnt ==  1
            // A primeira data eh obrigatoria, as demais nao!!
            If Empty( dDtEntreg )
                cErroEstru += '"PE3" Data informada invalida. Conteudo atual ' + SubStr( cLinha, aEntregas[ nEnt, 1 ], 6 ) + '.' + CRLF
                Exit
            EndIf
        EndIf

        nQtd := Val( SubStr( cLinha, aEntregas[ nEnt, 2 ], 9 ) ) // Coluna 2 do array tem a posicao da Quantidade
        If nQtd > 0
            // Se tem a Data de Entrega, entao irah criar um novo registro com nova data de entrega
            lAdicProd := !Empty( aDados[POS_CAB_ITENS,nReg,POS_IT_DTENTREG] )
        EndIf

        If lAdicProd
            // Chama funcao local para incluir um novo registro com Nova quantidade e Nova data de entrega
            AddProd( @aDados,;
                    aDados[POS_CAB_ITENS,nReg,POS_IT_PROD],;
                    aDados[POS_CAB_ITENS,nReg,POS_IT_LOCAL],;
                    nQtd,;
                    aDados[POS_CAB_ITENS,nReg,POS_IT_PRECO],;
                    dDtEntreg,;
                    aDados[POS_CAB_ITENS,nReg,POS_IT_PEDCLI] )

            nReg := Len( aDados[POS_CAB_ITENS] )

        Else //If nQtd > 0
            aDados[POS_CAB_ITENS,nReg,POS_IT_DTENTREG] := dDtEntreg
            aDados[POS_CAB_ITENS,nReg,POS_IT_QTDE]     := nQtd
            aDados[POS_CAB_ITENS,nReg,POS_IT_VALOR]    := Round( nQtd * aDados[POS_CAB_ITENS,nReg,POS_IT_PRECO], nTmC6VALOR )
        EndIf

        // Tem PV mas a quantidade que veio no arquivo é zero, então será feita a "Eliminação de resíduo"
        If !Empty( aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV] ) .And. nQtd <= 0
            aDados[POS_CAB_ITENS,nReg,POS_IT_ELIMRES] := "S"
        EndIf

    Next

Return( cErroEstru )



/*/{Protheus.doc} TpRegFTP
Valida o Final do arquivo 
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cLinha, character, Linha do TXT que está sendo processada
@param nQtdLinTxt, numeric, Quantidade de linhas processadas
@return character, Texto com o erro das validações realizadas
/*/
Static Function TpRegFTP( cLinha, nQtdLinTxt )

    Local cErroEstru := ""

    if Val( SubStr( cLinha, 9, 9) ) <> nQtdLinTxt
        cErroEstru := 'FTP Diferenca na Quantidade Total no final do arquivo com a Quantidade de Linhas do arquivo.'+CRLF
    endif

Return( cErroEstru )



/*/{Protheus.doc} AddProd
Função para adicionar Produtos no array aDados
Essa rotina é chamada 2 vezes pra cada Produto, pois existem dados que estão no PE1 e outros dados que estão na PE3.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param aDados, array, Array principal com todos os dados do arquivo
@param cProd, character, Código do Produto
@param cLocal, character, Local padrão do Produto
@param nQtd, numeric, Quantidade a ser gerada no PV conforme arquivo
@param nPrcVen, numeric, Preço de Venda conforme tabela de Preço
@param dDtEntreg, date, Data de Entrega conforme arquivo
@param cPedCli, character, Código do Pedido do Cliente (MBB)
/*/
Static Function AddProd( aDados, cProd, cLocal, nQtd, nPrcVen, dDtEntreg, cPedCli )

    Local nReg     := 0
    Local aDadosPV := {}

    // Cria as posicoes do Item, pois no Arquivo texto poderao ter mais de um Produto
    AADD( aDados[POS_CAB_ITENS], Array( POS_IT_TAMANHO ) )
    nReg := Len( aDados[POS_CAB_ITENS] )

    aDadosPV := GetNumPV( cPedCli, cProd )

    If !Empty( aDadosPV[1] )
        cPVJaCarregado += aDadosPV[1] + aDadosPV[2] + "/"
    EndIf

    aDados[POS_CAB_ITENS,nReg,POS_IT_NUMPV]   := aDadosPV[1]
    aDados[POS_CAB_ITENS,nReg,POS_IT_ITEMPV]  := aDadosPV[2]
    aDados[POS_CAB_ITENS,nReg,POS_IT_PROD]    := cProd
    aDados[POS_CAB_ITENS,nReg,POS_IT_LOCAL]   := cLocal
    aDados[POS_CAB_ITENS,nReg,POS_IT_QTDE]    := nQtd
    aDados[POS_CAB_ITENS,nReg,POS_IT_PRECO]   := nPrcVen
    aDados[POS_CAB_ITENS,nReg,POS_IT_VALOR]   := IIF( nQtd <= 0, 0, Round( (nQtd * nPrcVen), TamSX3("C6_VALOR")[2] ) )
    aDados[POS_CAB_ITENS,nReg,POS_IT_DTENTREG]:= dDtEntreg
    aDados[POS_CAB_ITENS,nReg,POS_IT_PEDCLI]  := cPedCli
    aDados[POS_CAB_ITENS,nReg,POS_IT_ELIMRES] := aDadosPV[4]


Return



/*/{Protheus.doc} GetNumPV
Consultar o Numero do PV no Protheus, com base no Produto e Pedido de Compra da MBB.
@type function
@version 12.1.25 
@author Jorge Alberto - Solutio
@since 31/08/2020
@param cPedCli, character, Código do Pedido de Compra do cliente
@param cProd, character, Código do Produto
@return array, Número, Item e NF do PV ou vazio
/*/
Static Function GetNumPV( cPedCli, cProd )

    Local aPV      := Array(4)
    Local cAliasPV := ""
    Local cQuery   := ""
    Local lPrim    := .T.

    cAliasPV := GetNextAlias()
    cQuery += "SELECT SC6.C6_NUM, SC6.C6_ITEM, SC6.C6_BLQ, SC6.C6_NOTA, SC6.C6_QTDEMP, SC6.C6_RESERVA, SF4.F4_PODER3 "
    cQuery += "FROM " + RetSqlName( "SC6" ) + " SC6 "
    cQuery += "INNER JOIN " + RetSqlName( "SF4" ) + " SF4 ON ( SF4.F4_CODIGO = SC6.C6_TES AND SF4.D_E_L_E_T_ = ' ' ) "
    cQuery += "WHERE SC6.D_E_L_E_T_ = ' ' "
    //Pode ser em qualquer Filial
    //cQuery += "AND SC6.C6_FILIAL = '" + xFilial("SC6") + "' "
    cQuery += "AND SC6.C6_PEDCLI = '" + cPedCli + "' "
    cQuery += "AND SC6.C6_PRODUTO = '" + cProd + "' "
    cQuery += "AND SC6.C6_BLQ NOT IN ( 'R ', 'S ') "
    cQuery += "AND SC6.C6_QTDVEN - SC6.C6_QTDENT > 0 "
    If !Empty( cPVJaCarregado )
        cQuery += "AND SC6.C6_NUM||SC6.C6_ITEM NOT IN " + FormatIn( cPVJaCarregado, "/" ) + " "
    EndIf
    cQuery += "ORDER BY SC6.C6_NUM DESC, SC6.C6_ITEM"
    cQuery := ChangeQuery( cQuery )
    MemoWrit( "c:\temp\GetNumPV"+AllTrim(cProd)+".sql", cQuery )

    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasPV,.F.,.T. )
    While (cAliasPV)->( !EOF() )
        aPV[1] := (cAliasPV)->C6_NUM
        aPV[2] := (cAliasPV)->C6_ITEM
        aPV[3] := (cAliasPV)->C6_NOTA

        If lPrim // O PV mais novo não vai eliminar o resíduo
            aPV[4] := "N" 
        Else
            // Algumas regras da rotina padrão Elimina Resíduo ( MATA500 )
            If( (cAliasPV)->C6_QTDEMP == 0 .And. Empty((cAliasPV)->C6_RESERVA)  .And. ( (cAliasPV)->F4_PODER3 == "N" .Or. (cAliasPV)->F4_PODER3 == "R" ) )
                aPV[4] := "S"
            Else
                aPV[4] := "N"
            EndIf
        EndIf
        lPrim := .F.

        (cAliasPV)->( DbSKip() )
    EndDo
    (cAliasPV)->( DbCloseArea() )

Return( aPV )



/*/{Protheus.doc} AjustaDtEntg
Ajusta a string para uma Data Válida, pois no arquivo o DIA da data poderá vir com valor ZERO.
Todas as datas tem o formato de AAMMDD
@type function
@author Jorge Alberto - Solutio
@since 29/07/2020
@param cDtEntreg, character, string com a data que será ajustada
@return date, Data ajustada
/*/
Static Function AjustaDtEntg( cDtEntreg )

    Local dData  := CtoD("")
    Local cNewDt := ""

    // No arquivo podera ter data 000000 e nesses casos desconsidera a 'entrega'
    If Val( cDtEntreg ) > 0
        
        // Mudo o formato para DD/MM/AA 
        cNewDt := SubStr( cDtEntreg, 5, 2 ) +"/"+ SubStr( cDtEntreg, 3, 2 ) +"/"+ SubStr( cDtEntreg, 1, 2 )

        If Left( cNewDt, 2 ) == "00"
            // Retorna o último dia UTIL do mes
            dData := LastDay( CtoD( "01" + SubStr( cNewDt, 3, 6 ) ), 2 )
        Else
            dData := CtoD( cNewDt )
        EndIf
    EndIf

Return( dData )

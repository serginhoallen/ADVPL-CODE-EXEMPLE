#INCLUDE 'Protheus.ch'
#INCLUDE 'totvs.ch'
#INCLUDE "TopConn.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: DepVotorantim.PRW                                                         ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						##
// Data......: 18/05/2020                                                           ##
// Objetivo..: Busca depositos de um arquivo pelo CNPJ e Valor para dar baixa        ##
//             manual por execauto e gerar um relatório dessas baixas     			##
// 																					##
// ###################################################################################

User Function BaixaVot() // Recebe o arquivo com as baixas

    Processa({|| BaixVot()}, "Processando Faturas Votorantim...")      // Tela de carregamento
Return

Static Function BaixVot()
    
    Local cDiretorio  := "C:\Zenvia\"                                        // Diretorio onde ficam os arquivos
    Local cNomeArq    := "Zenvia *"                                          // Nome inicial do arquivo
    Local cDestino    := "C:\Zenvia\Baixados\"                               // Diretório de arquivos baixados
    Local cLine       := ""                                                  // Trata a linha do arquivo
    Local cBusca      := ""                                                  // Busca Sql
    Local cHist       := ""                                                  // Recebe o histórico da baixa
    Local nTst        := -1                                                  // Valida abertura do arquivo
    Local nI,nJ,nK,nL := 0                                                   // Contadores
    Local aArq        := {}                                                  // Recebe o nome do arquivo na pasta
    Local aLinha      := {}                                                  // Recebe um array com a linha em colunas
    Local aBaixadas   := {}                                                  // Recebe as faturas baixadas
    Local aFaturas    := {}                                                  // Faturas abertas com o valor e CNPJ do arquivo
    Local aPagamento  := {}                                                  // Recebe a fatura para pagar no execauto
    Local aNaoEncon   := {}                                                  // Recebe as faturas não encontradas para o relatório
    Local nValor      := 0
    Local cEmissao    := ""
    Local cNome       := ""
    Local lBaixa      := .F.                                                 // Valida baixas em pares
    Private lMsErroAuto := .F.                                               // Valida ExecAuto
    
    ConOut("== DepVotorantim - Inicio ==")
    aArq := Directory(cDiretorio+cNomeArq)                                   // Nome inicial dos arquivos
    If Len(aArq) <> 0
        nTst := FT_FUse(cDiretorio+aArq[1][1])                               // Abre o arquivo
    Else 
        Alert("Nenhum arquivo encontrado. Diretório procurado: "+cDiretorio+".      Nome inicial do arquivo: "+cNomeArq)
        Return
    EndIf 
    If nTst == -1                                                            // Se houver erro de abertura abandona processamento
        MsgAlert("Arquivo não pode ser aberto.")
        ConOut("1 - Arquivo nao pode ser aberto.")
        Return
    Else
        FT_FGoTop()                                                          // Posiciona na primeria linha
        FT_FSKIP()                                                           // Pula a linha de cabecalho
        nLast := FT_FLastRec()                                               // Retorna o numero de linhas do arquivo
        ConOut("1 - Arquivo aberto. Lendo Arquivo: " + aArq[1][1] + " Numero de Linhas: "+AllTrim(Str(nLast)))
        //Aadd(aLinha,{StrTokArr2( cLine,";",.T. )})                       // Coloca em um array as linhas do arquivo
        /*Doc_Favorecido; 1
        Nome_Favorecido; 2
        Banco_Favorecido; 3
        Agencia_Favorecido; 4 
        Conta_Favorecido; 5 
        Tipo_Transacao; 6 
        Data_Movimento; 7
        Tipo_Pessoa; 8
        Doc_Remetente; 9 
        Nome_Remetente; 10
        Banco_Remetente; 11
        Agencia_Remetente; 12
        Conta_Remetente; 13
        Valor  14 */  
        For nI := 1 to nLast                                                 // Estrutura para ler as linhas sema última em branco
            cLine := FT_FReadLn()                                            // Recebe a linha atual
            Aadd(aLinha,{SubStr(cLine, 66, 14),; // cnpj
            SubStr(cLine, 51, 15),; // valor
            SubStr(cLine, 34, 8),; // data
            SubStr(cLine, 80, 30)}) // nome cli
            FT_FSKIP()                                                       // Pula a linha
        Next nI
        FT_FUSE()                                                            // Fecha o Arquivo

        nL := len(aLinha)                                                    // Recebe o total de linhas para tela de processamento
        ProcRegua(nL)

        For nJ := 1 to len(aLinha)                                           // Busca os titulos para baixar na SE1
            IncProc("Baixa Votorantim: Processando Fatura " + cValToChar(nJ) + " de " + cValToChar(nL) + "...")
            Do Case 
                Case len(aLinha[nJ][01]) == 13                           // Valida CNPJ para adicionar '0' na busca
                    aLinha[nJ][01] := "0"+aLinha[nJ][01]
                Case len(aLinha[nJ][01]) == 12
                    aLinha[nJ][01] := "00"+aLinha[nJ][01]
                Case len(aLinha[nJ][01]) == 10                           // Valida CPF para adicionar '0' na busca
                    aLinha[nJ][01] := "0"+aLinha[nJ][01]
                Case len(aLinha[nJ][01]) == 09
                    aLinha[nJ][01] := "00"+aLinha[nJ][01]
            EndCase

            nValor   := VAL(SubStr(aLinha[nJ][02], 1, 13) + "." + SubStr(aLinha[nJ][02], -2))
            cEmissao := aLinha[nJ][03]  //DtoS(CtoD(SubStr(aLinha[nJ][03],1,10)))

            IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )           // Tira a ',' e transforma em '.' para a query 
            cBusca := "SELECT * FROM " + RetSqlName("SE1") + " SE1  WHERE D_E_L_E_T_ <> '*' AND E1_VALOR = '" + AllTrim(STR(nValor)) + "' AND "
            cBusca += "E1_ZENCNPJ LIKE '" + SubStr(aLinha[nJ][01],1,8) + "%' AND E1_BAIXA = '' AND E1_EMISSAO <= '"+ cEmissao +"' "
            cBusca += "AND E1_VENCREA < '20300101' AND E1_PREFIXO <> 'MAN' ORDER BY E1_VENCREA"
            dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.) // Busca o cnpj pela raiz
            
            aFaturas := {}
            WHILE T_SE1->(!EOF())                        
                Aadd(aFaturas,{T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_TIPO,T_SE1->E1_PARCELA,T_SE1->E1_LOJA,T_SE1->E1_CLIENTE,;
                cEmissao, nValor,T_SE1->E1_NUMBOR,T_SE1->E1_NOMCLI})
                T_SE1->(dbSkip())
            EndDo

            If len(aFaturas) > 0                                             // Caso tenha mais de uma fatura se dara baixa na mais antiga
                lMsErroAuto := .F.                                           // Reseta o MsErroAuto para a próxima Baixa
                ConOut("2 - Tentativa de baixa. Fatura: "+aFaturas[1][2])    // aFaturas sempre com [1][x] para baixar a mais antiga
                cHist := "VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA"
                aPagamento := {{"E1_PREFIXO"  , aFaturas[1][1]       , Nil },;
                               {"E1_NUM"      , aFaturas[1][2]       , Nil },;
                               {"E1_TIPO"     , aFaturas[1][3]       , Nil },;
                               {"E1_PARCELA"  , aFaturas[1][4]       , Nil },;
                               {"E1_LOJA"     , aFaturas[1][5]       , Nil },;
                               {"E1_CLIENTE"  , aFaturas[1][6]       , Nil },;
                               {"AUTMOTBX"    , "NOR"                , Nil },;
                               {"AUTBANCO"    , "655"                , Nil },;
                               {"AUTAGENCIA"  , "0001 "              , Nil },;
                               {"AUTCONTA"    , "1020516   "         , Nil },;
                               {"AUTDTBAIXA"  , StoD(aFaturas[1][7]) , Nil },;
                               {"AUTDTCREDITO", StoD(aFaturas[1][7]) , Nil },;
                               {"AUTHIST"     , cHist                , Nil },;
                               {"AUTVALREC"   , aFaturas[1][8]       , Nil }}
                MSExecAuto({|x,y| Fina070(x,y)},aPagamento,3)

                If lMsErroAuto                                                // ExecAuto altera a variável em caso de erro
                    Alert("Fatura "+aFaturas[1][2]+" apresentou erro.")
                    Mostraerro()                                              // Exibe janela com erro do ExecAuto
                    ConOut("3 - Erro no Exec Auto")
                Else 
                    ConOut("3 - Fatura Paga")
                    
                    DbSelectArea("SE1")                                       // Altera registro de Status para buscar no relatório
	    			DbSetOrder(5)                                             // E1_FILIAL+E1_NUMBOR+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
                    If dbseek(xFilial("SE1")+aFaturas[1][9]+aFaturas[1][10]+aFaturas[1][1]+aFaturas[1][2]+aFaturas[1][4]+aFaturas[1][3])
	    				If SE1->E1_ZENFMRC <> "5"
                            RecLock("SE1",.F.)
                                SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                                SE1->E1_ZENFMRC := "5"                        // Altera a Forma de Recebimento para Depósito
                                SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                                SE1->E1_FMRCALT := "X"                        // Se foi alterado o E1_ZENFMRC
                                SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                            MsUnLock()
                            aadd(aBaixadas,{aFaturas[1][9],aFaturas[1][10],aFaturas[1][1],aFaturas[1][2],aFaturas[1][4],aFaturas[1][3]})
                        Else 
                            RecLock("SE1",.F.)
                                SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                                SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                                SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                            MsUnLock()
                            aadd(aBaixadas,{aFaturas[1][9],aFaturas[1][10],aFaturas[1][1],aFaturas[1][2],aFaturas[1][4],aFaturas[1][3]})
                        Endif
	    			SE1->(dbCloseArea())
                    EndIf
                EndIf
            ElseIf len(aFaturas) == 0
                lBaixa := .F.
                
                IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), )
                cBusca := "SELECT * FROM " + RetSqlName("SE1") + " SE1  WHERE D_E_L_E_T_ <> '*' AND "
                cBusca += "E1_ZENCNPJ LIKE '" + SubStr(aLinha[nJ][01],1,8) + "%' AND E1_BAIXA = '' AND E1_EMISSAO <= '"+ cEmissao +"' "
                cBusca += "AND E1_VENCREA < '20300101' AND E1_PREFIXO <> 'MAN' ORDER BY E1_VENCREA"
                dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.)
                ConOut(cBusca)

                While T_SE1->(!EOF()) .AND. lBaixa == .F.
                    DbSelectArea("SE1") // Busca
	    			DbSetOrder(32)
                    If dbseek(xFilial("SE1") + AllTrim(Str(T_SE1->E1_ZENCHVU)) ) .AND. T_SE1->E1_SALDO <> 0 .AND. AllTrim(Str(T_SE1->E1_ZENCHVU)) <> '0'
                        aFaturas := {}
                        nValTot := 0
                        While T_SE1->E1_ZENCHVU == SE1->E1_ZENCHVU
                            nValTot := SE1->E1_VALOR + nValTot
                            Aadd(aFaturas,{SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_TIPO,SE1->E1_PARCELA,SE1->E1_LOJA,SE1->E1_CLIENTE,;
                            cEmissao,SE1->E1_SALDO,SE1->E1_NUMBOR,SE1->E1_NOMCLI})
                            SE1->(dbSkip())
                        EndDo 

                        If nValor == nValTot
                            For nH := 1 to len(aFaturas) 
                                lMsErroAuto := .F. // Reseta o MsErroAuto para a próxima Baixa
                                ConOut("2 - Tentativa de baixa conjunta. Fatura: "+aFaturas[nH][2])
                                cHist := "VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA"
                                aPagamento := {}
                                aPagamento := {{"E1_PREFIXO"  , aFaturas[nH][1]       , Nil },;
                                               {"E1_NUM"      , aFaturas[nH][2]       , Nil },;
                                               {"E1_TIPO"     , aFaturas[nH][3]       , Nil },;
                                               {"E1_PARCELA"  , aFaturas[nH][4]       , Nil },;
                                               {"E1_LOJA"     , aFaturas[nH][5]       , Nil },;
                                               {"E1_CLIENTE"  , aFaturas[nH][6]       , Nil },;
                                               {"AUTMOTBX"    , "NOR"                , Nil },;
                                               {"AUTBANCO"    , "655"                , Nil },;
                                               {"AUTAGENCIA"  , "0001 "              , Nil },;
                                               {"AUTCONTA"    , "1020516   "         , Nil },;
                                               {"AUTDTBAIXA"  , StoD(aFaturas[nH][7]) , Nil },;
                                               {"AUTDTCREDITO", StoD(aFaturas[nH][7]) , Nil },;
                                               {"AUTHIST"     , cHist                , Nil },;
                                               {"AUTVALREC"   , aFaturas[nH][8]       , Nil }}
                                MSExecAuto({|x,y| Fina070(x,y)},aPagamento,3)

                                If lMsErroAuto                                                // ExecAuto altera a variável em caso de erro
                                    Alert("Fatura "+aFaturas[nH][2]+" apresentou erro.")
                                    Mostraerro()                                              // Exibe janela com erro do ExecAuto
                                    ConOut("3 - Erro no Exec Auto")
                                Else 
                                    lBaixa := .T.
                                    ConOut("3 - Fatura Paga")

                                    DbSelectArea("SE1")                                       // Altera registro de Status para buscar no relatório
	    		                	DbSetOrder(5)                                             // E1_FILIAL+E1_NUMBOR+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
                                    If dbseek(xFilial("SE1")+aFaturas[nH][9]+aFaturas[nH][10]+aFaturas[nH][1]+aFaturas[nH][2]+aFaturas[nH][4]+aFaturas[nH][3])
	    		                		If SE1->E1_ZENFMRC <> "5"
                                            RecLock("SE1",.F.)
                                                SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                                                SE1->E1_ZENFMRC := "5"                        // Altera a Forma de Recebimento para Depósito
                                                SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                                                SE1->E1_FMRCALT := "X"                        // Se foi alterado o E1_ZENFMRC
                                                SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                                            MsUnLock()
                                            aadd(aBaixadas,{aFaturas[nH][9],aFaturas[nH][10],aFaturas[nH][1],aFaturas[nH][2],aFaturas[nH][4],aFaturas[nH][3]})
                                        Else 
                                            RecLock("SE1",.F.)
                                                SE1->E1_HIST    := cHist                      // Adiciona o Histórico que não estava passando no ExecAuto
                                                SE1->E1_BXVOTOR := Date()                     // Data de baixa do arquivo para relatório
                                                SE1->E1_STATUS  := "X"                        // Altera Status para buscar no relatório
                                            MsUnLock()
                                            aadd(aBaixadas,{aFaturas[nH][9],aFaturas[nH][10],aFaturas[nH][1],aFaturas[nH][2],aFaturas[nH][4],aFaturas[nH][3]})
                                        Endif
	    		                	    SE1->(dbCloseArea())
                                    EndIf
                                EndIf
                            Next nH
                        EndIf
                    EndIf
                    T_SE1->(DbSkip())
                EndDo

                If lBaixa == .F. 
                   cNome := aLinha[nJ][4]
                    ConOut("3 - Fatura nao encontrada para o CNPJ/CPF: "+AllTrim(aLinha[nJ][01]))
                    aadd(aNaoEncon,{cEmissao,cNome,AllTrim(aLinha[nJ][01]),AllTrim(Str(nValor))})
                EndIf
            Else
                cNome := aLinha[nJ][4]
                ConOut("3 - Fatura nao encontrada para o CNPJ/CPF: "+AllTrim(aLinha[nJ][01]))
                aadd(aNaoEncon,{cEmissao,cNome,AllTrim(aLinha[nJ][01]),AllTrim(Str(nValor))})
            EndIf
        T_SE1->(dbCloseArea())
        Next nJ
    EndIf
    
    ConOut("4 - Envio de Relatorio")
    RBaixVot(aNaoEncon)                                                      // Chama o relatorio das baixas
    
    For nK := 1 to len(aBaixadas)
        DbSelectArea("SE1")                                                    // Altera registro de Status
	    DbSetOrder(5)                                                          // E1_FILIAL+E1_NUMBOR+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
        If dbseek(xFilial("SE1")+aBaixadas[nK][1]+aBaixadas[nK][2]+aBaixadas[nK][3]+aBaixadas[nK][4]+aBaixadas[nK][5]+aBaixadas[nK][6])
            RecLock("SE1",.F.)
                SE1->E1_STATUS  := "B"                                         // Devolve o Status para Baixado depois do relatório
            MsUnLock()
        EndIf
        SE1->(dbCloseArea())
    Next nK

    If _CopyFile(cDiretorio+aArq[1][1], cDestino+aArq[1][1])                 // Copia o arquivo para pasta de Histórico
        ConOut("5 - Arquivo copiado")
        Ferase(cDiretorio+aArq[1][1])
    Else 
        Alert("Não foi possível copiar o arquivo para pasta de arquivos baixados")
        ConOut("5 - Arquivo não foi copiado")
    EndIf
    ConOut("== DepVotorantim - Fim ==")
Return

Static Function RBaixVot(aNaoEncon)

    Local aArea      := GetArea()
    Local cQuery     := ""							                 // Busca SQL
	Local cArquivo   := "C:\Zenvia\"+"RBaixaVot"+DtoS(Date())+".xml" // Diretório de destino
	Local nI 		 := 0 							                 // Contador
    Local oFWMsExcel 		
    Local oExcel		
 
    IIF( Select('QRYPRO')  !=0, QRYPRO->(DbCLoseArea()  ), )
    cQuery := "SELECT E1_PREFIXO,E1_TIPO,E1_NUM,E1_ZENCTRO,E1_NOMCLI,E1_VALOR,E1_LOJA,E1_CLIENTE,E1_EMISSAO,E1_VENCREA,E1_BAIXA,E1_NFELETR,E1_FMRCALT FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += "WHERE D_E_L_E_T_ <> '*' AND E1_HIST = 'VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA' AND E1_BXVOTOR = '"+DtoS(Date())+"' AND E1_STATUS = 'X' ORDER BY E1_FMRCALT"                                                       
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYPRO", .F., .T.)
    
    oFWMsExcel := FWMSExcel():New() // Criando o objeto que irá gerar o conteúdo do Excel
     
    oFWMsExcel:AddworkSheet("Baixadas") // Aba 01 - Faturas
    oFWMsExcel:AddTable("Baixadas","Faturas") //Criando a Tabela
    
    oFWMsExcel:AddColumn("Baixadas","Faturas","Prefixo"     ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Tipo"        ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Fatura"      ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Contrato"    ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Nome Cliente",1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Valor"       ,3,3)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Loja"        ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Cliente"     ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Emissão"     ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Vencimento"  ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","Baixa"       ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","NFe"         ,1,1)
    oFWMsExcel:AddColumn("Baixadas","Faturas","FR Alterado" ,1,1)
    
    While !(QRYPRO->(EoF())) 																// Criando as Linhas... Enquanto não for fim da query
        oFWMsExcel:AddRow("Baixadas","Faturas",{QRYPRO->E1_PREFIXO,QRYPRO->E1_TIPO,QRYPRO->E1_NUM,QRYPRO->E1_ZENCTRO,AllTrim(QRYPRO->E1_NOMCLI),;
        QRYPRO->E1_VALOR,QRYPRO->E1_LOJA,QRYPRO->E1_CLIENTE,DtoC(Stod(QRYPRO->E1_EMISSAO)),DtoC(Stod(QRYPRO->E1_VENCREA)),DtoC(Stod(QRYPRO->E1_BAIXA)),;
        AllTrim(QRYPRO->E1_NFELETR),QRYPRO->E1_FMRCALT})
        QRYPRO->(DbSkip()) // Pulando Registro
    EndDo

    oFWMsExcel:AddworkSheet("Não Encontrados") 												// Cria outra aba com as baixas não encontradas do arquivo
    oFWMsExcel:AddTable("Não Encontrados","Faturas não Encontradas") 						//Criando a Tabela

    oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Nome Cliente"  ,1,1)  //Criando Colunas //1,1 = Modo Texto 2,2 = Valor sem R$ 3,3 = Valor com R$
    oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","CNPJ/CPF"      ,1,1)
    oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Valor"         ,3,3)
    oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Data Movimento",1,1)

    For nI := 1 to len(aNaoEncon)//Criando as Linhas
    	oFWMsExcel:AddRow("Não Encontrados","Faturas não Encontradas",{aNaoEncon[nI][2],aNaoEncon[nI][3],aNaoEncon[nI][4],aNaoEncon[nI][1]})
	Next nI

    oFWMsExcel:Activate() // Ativando o arquivo e gerando o xml
    oFWMsExcel:GetXMLFile(cArquivo)
    oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
    oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
    oExcel:SetVisible(.T.)                 //Visualiza a planilha
    oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
     
    QRYPRO->(DbCloseArea())
    RestArea(aArea)
Return

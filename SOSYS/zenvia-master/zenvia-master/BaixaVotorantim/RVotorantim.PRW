#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "totvs.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RVotorantim.PRW                         	                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 18/05/2020                                                           ##
// Objetivo..: Gera um Relatório das baixas automáticas do Votorantim				##
//			   e pode ler um arquivo para verificar as baixas	    				##
// 																					##
// ###################################################################################

User Function RelBxVot()
	
	Private oGet1					// Objeto do Get1
	Private oGet2					// Objeto do Get2	
	Private oCheckBo1				// Ojeto do chheckbox
	Private dGet1 	 := Date()		// Data inicial
	Private dGet2 	 := Date()		// Data Final
	Private cDataIni := ""			// Recebe a data inicial digitada
	Private cDataFin := ""  		// Recebe a data final digitada
	Private lCheckBo1 := .F.	    // Checkbox

	Static oDlg						// Objeto da tela de datas
	
	DEFINE MSDIALOG oDlg TITLE "Relatório - Baixa Automática Votorantim" FROM 000, 000  TO 150, 225 COLORS 0, 16777215 PIXEL 				// Cria a tela e subtitulo 	
  	@ 010, 002 SAY oMsg PROMPT "Selecione o Período de Baixa Desejado" SIZE 150, 020 OF oDlg COLORS 0, 16777215 PIXEL 						// Cria subtítulo
    @ 025, 005 MSGET oGet1 VAR dGet1 SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL															// Recebe a data inicial
    @ 025, 057 MSGET oGet2 VAR dGet2 SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL 														// Recebe a data Final
	@ 038, 010 CHECKBOX oCheckBo1 VAR lCheckBo1 PROMPT "Ler Arquivo C:\Zenvia\" SIZE 070, 010 OF oDlg COLORS 0, 16777215 PIXEL              // Check para ler arquivo
    @ 050, 030 BUTTON oButton1 PROMPT "Buscar" SIZE 050, 015 OF oDlg ACTION (IIF(lCheckBo1 == .T.,LeArq(),Relatorio()), oDlg:End()) PIXEL	// Botão de pesquisa
    ACTIVATE MSDIALOG oDlg CENTERED 																										// Chama o objeto ativando a tela

Return
	
Static Function Relatorio()
	
    Local cQuery     := ""							         // Busca SQL
	Local cArquivo   := "C:\Zenvia\"+'RBaixaVot.xml'         // Diretório de destino
	Local nI,nJ		 := 0 							         // Contador
    Local oFWMsExcel := Nil                                  // Objeto do Excel
    Local oExcel	 := Nil                                  // Objeto do Excel
 
	cDataIni := DtoS(dGet1)                                  // Converte as datas digitadas
	cDataFin := DtoS(dGet2)                                  // Converte as datas digitadas

    IIF( Select('QRYPRO')  !=0, QRYPRO->(DbCLoseArea()  ), ) // Busca as baixas do dia selecionado
    cQuery := "SELECT E1_PREFIXO,E1_TIPO,E1_NUM,E1_ZENCTRO,E1_NOMCLI,E1_VALOR,E1_LOJA,E1_CLIENTE,E1_EMISSAO,E1_VENCREA,E1_BAIXA,E1_NFELETR,E1_FMRCALT FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += "WHERE D_E_L_E_T_ <> '*' AND E1_HIST = 'VALOR RECEBIDO S/ TITULO-BAIXAAUTOMATICA' AND E1_BXVOTOR BETWEEN '"+cDataIni+"' AND '"+cDataFin+"' ORDER BY E1_FMRCALT"                                                        
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYPRO", .F., .T.)
    
    oFWMsExcel := FWMSExcel():New()                               // Criando o objeto que irá gerar o conteúdo do Excel
     
    oFWMsExcel:AddworkSheet("Baixadas")                           // Abre uma Workspace do Excel
    oFWMsExcel:AddTable("Baixadas","Faturas")                     // Cria uma tabela
    
    oFWMsExcel:AddColumn("Baixadas","Faturas","Prefixo"     ,1,1) // Adicionando as colunas
    oFWMsExcel:AddColumn("Baixadas","Faturas","Tipo"        ,1,1) // 1,1 = Modo Texto 2,2 = Valor sem R$ 3,3 = Valor com R$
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
    
    While !(QRYPRO->(EoF()))                                      // Adiciona uma linha na Workspace/Tabela
        oFWMsExcel:AddRow("Baixadas","Faturas",{QRYPRO->E1_PREFIXO,QRYPRO->E1_TIPO,QRYPRO->E1_NUM,QRYPRO->E1_ZENCTRO,AllTrim(QRYPRO->E1_NOMCLI),;
        QRYPRO->E1_VALOR,QRYPRO->E1_LOJA,QRYPRO->E1_CLIENTE,DtoC(Stod(QRYPRO->E1_EMISSAO)),DtoC(Stod(QRYPRO->E1_VENCREA)),DtoC(Stod(QRYPRO->E1_BAIXA)),;
        AllTrim(QRYPRO->E1_NFELETR),QRYPRO->E1_FMRCALT})
        QRYPRO->(DbSkip())                                        // Pulando Registro
    EndDo

	If lCheckBo1 // Caso a checkbox para ler arquivo tenha sido marcada
    	oFWMsExcel:AddworkSheet("Não Encontrados") 												// Cria uma nova aba
    	oFWMsExcel:AddTable("Não Encontrados","Faturas não Encontradas") 						// Criando a Tabela
	
    	oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Nome Cliente"  ,1,1)  // Criando Colunas 
    	oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","CNPJ/CPF"      ,1,1)
    	oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Valor"         ,3,3)
    	oFWMsExcel:AddColumn("Não Encontrados","Faturas não Encontradas","Data Movimento",1,1)
	
    	For nI := 1 to len(aNaoEncon) // Criando as Linhas
    		oFWMsExcel:AddRow("Não Encontrados","Faturas não Encontradas",{aNaoEncon[nI][2],aNaoEncon[nI][3],aNaoEncon[nI][4],aNaoEncon[nI][1]})
		Next nI

        oFWMsExcel:AddworkSheet("Faturas Encontradas") 								// Cria uma nova aba
    	oFWMsExcel:AddTable("Faturas Encontradas","Faturas") 						// Criando a Tabela

        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Prefixo"     ,1,1)    // Criando Colunas
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Tipo"        ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Fatura"      ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Contrato"    ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Nome Cliente",1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Valor"       ,3,3)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Loja"        ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Cliente"     ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Emissão"     ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","Vencimento"  ,1,1)
        oFWMsExcel:AddColumn("Faturas Encontradas","Faturas","NFe"         ,1,1) 

        For nJ := 1 to len(aEncontrada) // Criando as Linhas
    		oFWMsExcel:AddRow("Faturas Encontradas","Faturas",{aEncontrada[nJ][1],aEncontrada[nJ][2],aEncontrada[nJ][3],aEncontrada[nJ][4],AllTrim(aEncontrada[nJ][5]),;
            aEncontrada[nJ][6],aEncontrada[nJ][7],aEncontrada[nJ][8],DtoC(Stod(aEncontrada[nJ][9])),DtoC(Stod(aEncontrada[nJ][10])),AllTrim(aEncontrada[nJ][11])})
		Next nJ
    EndIf

    oFWMsExcel:Activate()                                                    // Ativando o arquivo e gerando o xml
    oFWMsExcel:GetXMLFile(cArquivo)
    oExcel := MsExcel():New()                                                // Abre uma nova conexão com Excel
    oExcel:WorkBooks:Open(cArquivo)                                          // Abre uma planilha
    oExcel:SetVisible(.T.)                                                   // Visualiza a planilha
    oExcel:Destroy()                                                         // Encerra o processo do gerenciador de tarefas
     
    QRYPRO->(DbCloseArea())
Return

Static Function LeArq() // Faz a leitura do arquivo

	Local cDiretorio  := "C:\Zenvia\"                                        // Diretorio onde ficam os arquivos
    Local cNomeArq    := "Zenvia *"                                          // Nome inicial do arquivo
    Local cLine       := ""                                                  // Trata a linha do arquivo
    Local cBusca      := ""                                                  // Busca Sql
    Local nTst        := 0                                                   // Valida abertura do arquivo
    Local nI,nJ       := 0                                                   // Contadores
    Local aArq        := {}                                                  // Recebe o nome do arquivo na pasta
    Local aLinha      := {}                                                  // Recebe um array com a linha em colunas
    Local aFaturas    := {}                                                  // Faturas abertas com o valor e CNPJ do arquivo
    Local nValor      := 0
    Local cEmissao    := ""
    Local cNome       := ""
    Local lBaixa      := .F.
    Private aEncontrada := {}                                                // Faturas que seriam baixadas
    Private aNaoEncon   := {}                                                // Recebe as faturas não encontradas para o relatório

    ConOut("== Relatorio Votorantim - Inicio ==")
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
        For nI := 2 to nLast                                                 // Estrutura para ler as linhas sema última em branco
            cLine := FT_FReadLn()  
            /*Doc_Favorecido;
            Nome_Favorecido;
            Banco_Favorecido;
            Agencia_Favorecido;
            Conta_Favorecido;
            Tipo_Transacao;
            Data_Movimento;
            Tipo_Pessoa;
            Doc_Remetente;
            Nome_Remetente;
            Banco_Remetente;
            Agencia_Remetente;
            Conta_Remetente;
            Valor*/                                     
            // Recebe a linha atual
            Aadd(aLinha,{SubStr(cLine, 66, 14),; // cnpj
            SubStr(cLine, 51, 15),; // valor
            SubStr(cLine, 34, 8),; // data
            SubStr(cLine, 80, 30)}) // nome cli

                        /* SubStr(cLine, 65, 14),;         // 01 remetente CPF/CNPJ x
                        SubStr(cLine, 79, 30),;         // 02 nome do remetente x
                        SubStr(cLine, 109, 3),;         // 03 banco origem
                        SubStr(cLine, 112, 4),;         // 04 agencia origem
                        SubStr(cLine, 1, 14,);          // 05 cnpj cliente 
                        SubStr(cLine, 15, 4),;          // 06 agencia cliente
                        SubStr(cLine, 19, 13),;         // 07 CONTA/DAC Cliente
                        SubStr(cLine, 32, 2),;          // 08 tipo reg 10
                        SubStr(cLine, 34, 8),;          // 09 data de lancamento
                        SubStr(cLine, 42, 8),;          // 10 numero documento
                        SubStr(cLine, 116, 1),;         // 11 tipo de documento
                        VAL(SubStr(cLine, 50, 15)),;})  // 12  valor
                        SubStr(cLine, 117, 44),;        // 13 reservado   
                        Doc_Favorecido;  */ 
                        // Coloca em um array as linhas do arquivo
            FT_FSKIP()                                                       // Pula a linha
        Next nI
        FT_FUSE()                                                            // Fecha o Arquivo
        
        For nJ := 1 to len(aLinha)                                           // Busca os titulos para baixar na SE1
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
            cBusca := "SELECT * FROM " + RetSqlName("SE1") + " SE1  WHERE D_E_L_E_T_ <> '*' AND E1_VALOR = '" + STR(nValor) + "' AND "
            cBusca += "E1_ZENCNPJ LIKE '" + SubStr(aLinha[nJ][01],1,8) + "%' AND E1_BAIXA = '' AND E1_EMISSAO <= '"+ cEmissao +"' AND E1_VENCREA < '20300101' ORDER BY E1_VENCREA "
            dbUseArea(.T., "TOPCONN", TCGenQry(,,cBusca), "T_SE1", .F., .T.) // Busca o cnpj pela raiz
            
            aFaturas := {}
            WHILE T_SE1->(!EOF())                        
                Aadd(aFaturas,{T_SE1->E1_PREFIXO,T_SE1->E1_TIPO,T_SE1->E1_NUM,T_SE1->E1_ZENCTRO,T_SE1->E1_NOMCLI,T_SE1->E1_VALOR,;
                T_SE1->E1_LOJA,T_SE1->E1_CLIENTE,T_SE1->E1_EMISSAO,T_SE1->E1_VENCREA,T_SE1->E1_NFELETR})
                T_SE1->(DbSkip())                                            // Pulando Registro
            EndDo

            If len(aFaturas) > 0                                             // Caso tenha mais de uma fatura se dara baixa na mais antiga
				ConOut("2 - Fatura "+aFaturas[1][3]+" encontrada")
                aAdd(aEncontrada,{aFaturas[1][1],aFaturas[1][2],aFaturas[1][3],aFaturas[1][4],aFaturas[1][5],aFaturas[1][6],;
                aFaturas[1][7],aFaturas[1][8],aFaturas[1][9],aFaturas[1][10],aFaturas[1][11]})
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
                            Aadd(aFaturas,{SE1->E1_PREFIXO,SE1->E1_TIPO,SE1->E1_NUM,SE1->E1_ZENCTRO,SE1->E1_NOMCLI,SE1->E1_VALOR,;
                            SE1->E1_LOJA,SE1->E1_CLIENTE,SE1->E1_EMISSAO,SE1->E1_VENCREA,SE1->E1_NFELETR})
                            SE1->(dbSkip())
                        EndDo 

                        If nValor == nValTot
                            For nK := 1 to Len(aFaturas)
                                ConOut("2 - Fatura "+aFaturas[1][3]+" encontrada")
                                aAdd(aEncontrada,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],;
                                aFaturas[nK][7],aFaturas[nK][8],DtoS(aFaturas[nK][9]),DtoS(aFaturas[nK][10]),aFaturas[nK][11]})
                                lBaixa := .T.
                            Next nK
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
		Next nJ
	EndIf
	Relatorio()
Return

#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"

// ######################################################################################
// ----------------------------------------------------------------------------------- ##
// Fonte: apiMobile.PRW                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                   ##
// ----------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Rafael  - Sosys Business Insight            		   ##
// Data......: 01/09/2020                                                              ##
// Objetivo..: Fonte responsavel por integrar API do expensemob com o protheus         ## 
// 																					   ##
// ######################################################################################
// status na busca por despesas                                                        ##
// 00 –Todas       01– Em aberto                           02 –Aguardando aprovação    ##
// 03 –Aprovadas   04 –Reprovadas                          05 –Aprovadas Parcialmente  ##
// 06 –Em Revisão  07 –Aprovadas e Aprovadas Parcialmente  08 –Cancelado9 –Encerrado   ##
// 10 –Estornado   11 –Pago                                12 –Aguard. Conversão Moeda ##
//                                                                                     ##
// ######################################################################################
User function IntegraExp()
    Local nContar   := 0
    Local aConsulta := {}
    
    Private aTituloOk        := {}   // Recebe o título já criado com sucesso
    Private aTituloErro      := {}   // Recebe o titulo nao integrado
    
    Private aTitulos  := {}

    PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101" TABLES 'SE2,SEV,SEZ' MODULO "FIN" // Conecta o ambiente

    If GetJson()                // Funcao que pega o Json da API
        aConsulta  := Separa(spostret,',',.f.)
        nIndiceTit := 0

        For nContar = 1 to Len(aConsulta)
            If U_P_OCCURS(aConsulta[nContar], 'response', 1) == 0 
               _Titulo := U_P_CORTA(Strtran(Strtran(Strtran(aConsulta[nContar], '\"', ''), '"[{',''), '{', ''), ':', 1)
            Else   
               _Titulo := U_P_CORTA(Strtran(Strtran(Strtran(aConsulta[nContar], '\"', ''), '"[{',''), '{', '') , ':', 2)
            Endif

            If _Titulo == "idstatusaprovacao"
               nIndiceTit := nIndiceTit + 1
            Endif   

            aAdd( aTitulos, {nIndiceTit, _Titulo})

        Next nContar 

        if FormatJson(sPostRet) // Formata a resposta Json da API
            IncluiContas()      // Inclui as despesas no Protheus
            GerExcelRes()       // GeraExcel e envia email
        else
            conout("Nao existem dados para serem integrados")
        endif
    else
        conout("Falha na Integracao da API Com Protheus")
    Endif

    RESET ENVIRONMENT // Fecha o ambiente
return

Static Function GetJson() // Funcao que pega o Json da Api

    Local cUrl       := "https://wsv.expensemobi.com.br/ExpenseMobilityFinal/integracao" // Url do aplicativo
    Local cHeadRet   := ""                                                               // String que conterá o header de resposta HTTP enviado pelo servidor requisitado
    Local cJson      := ""                                                               // Json de solicitação de despesas entre datas
    Local cDataAtual := FWTimeStamp(4,date()-1)+'000'                                    // Início do dia atual em segundos
    Local cDataFim   := Cvaltochar(VAL(FWTimeStamp(4)+'000')+86400000)                   // Adiciona 1 dia em segundos da data atual
    Local nTimeOut   := 120                                                              // Indica, em segundos, o máximo de inatividade permitido
    Local aHeadOut   := {}                                                               // Array que contêm as strings que serão acrescentadas no header da requisição
    Local lOk        := .T.                                                              // Validação

    Static sPostRet                                                                      // Resposta da API

    cDataAtual := FWTimeStamp(4,FirstDate(date()))+'000'                                // Data inicial específica
    cDataFim   := FWTimeStamp(4,date())+'000'                                // Data final específica

    aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
    aadd(aHeadOut,'Content-Type: application/json')
    aadd(aHeadOut,'key: p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k')
    cJson :="{'method': 'listarDespesas','key': 'p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k','param': {'chaveempresa': '495D142B-A45C-4398-A28A-B239968EEA8A',"
    cJson +="'datainicio':"+cDataAtual+", 'datafim':"+cDataFim+",'statusdespesa':3,'tipodata':'DATAAPROVACAO'}}" // Status 3 –Aprovadas / 
    sPostRet := DecodeUTF8(HttpPost(cUrl,,cJson,nTimeOut,aHeadOut,@cHeadRet))            // Recebe a resposta da API para a solicitação

    if !empty(sPostRet) // Caso tenha uma resposta da API
        conout("Acesso a API realizado com sucesso......")
    else
        conout("Erro, Resposta da API vazia, revise os dados de acesso ou disponibilidade da API")
        lOk := .F.
    endif
return lOk

Static Function FormatJson(sPostRet) // Funcao que formata os dados para o formato de objeto para o protheus
    
    Local ret          // Json object convertido da resposta da API
    Local lOk := .T.   // Validação

    Static jJsonA      // Json object com o 'response'
    Static jJsonB      // Json object convertido por despesas
    Static nTam        // Tamanho do Json Object 
    Static oJson       // Conversão por FWJsonDeserialize
    Static cChar := "" // String convertida com Json de despesas

    if AT("errorcode", sPostRet ) == 0             // Valida se existem despesas na resposta da API
        jJsonA := JsonObject():New()               // Declara o JsonObject
        jJsonB := JsonObject():New()               // Declara o JsonObject
        
        jJsonA:FromJson(sPostRet)                  // Converte Resposta da API            // DESABILITAR para testes
        nTam := len(jJsonA['response'])            // Tamanho do Json dentro do response  // DESABILITAR para testes
        ret := jJsonB:FromJson(jJsonA['response']) // Recebe o Json do response           // DESABILITAR para teste 
        //cChar := '[Json de Teste aqui]'          // Ativar com Json de teste aqui
        //ret := jJsonB:FromJson(cChar)            // Ativar para testes
        
        if ValType(ret) == "C"                     // Caso não seja possível realizar a conversão
            conout("Falha ao transformar texto em objeto json. Erro: " + ret)
            lOk := .F.

            U_ZENA010( "",;                                     // Campos Chave
			    "APIMOBILE",;							        // Rotina executada
			    Date(),;								        // Data da execucao
			    Time(),;								        // Hora da execucao
			    "Falha ao transformar texto em objeto json",;	// Mensagem resumida
			    ret,;								            // Mensagem detalhada ou Estrutura Json enviada
			    "POST",;								        // Tipo de operacao
			    "2",;								            // Tipo de ocorrencia (1 = OK, 2 = Erro)
                "")	 						                    // Estrutura Json enviada na requisicao

        else
            conout("Json Transformado em objeto com sucesso")
            
            FWJsonDeserialize( sPostRet, @oJson ) // Deserializa Json do response para usar funções no código // DESABILITAR para testes
            cChar := oJson:response               // Recebe o Json do response                                // DESABILITAR para teste

            If FWJsonDeserialize( cChar, @oJson ) // Deserializa os Jsons do response
                ConOut("Json Deserializado com sucesso")
            Else 
                lOk := .F.

                U_ZENA010( "",;                     // Campos Chave
			        "APIMOBILE",;					// Rotina executada
			        Date(),;					    // Data da execucao
			        Time(),;					    // Hora da execucao
			        "Erro ao deserializar Json",;	// Mensagem resumida
			        cChar,;                         // Mensagem detalhada ou Estrutura Json enviada
			        "POST",;					    // Tipo de operacao
			        "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
                    "")	 						    // Estrutura Json enviada na requisicao
            EndIf 
        endif
    ElseIf AT("Dados não encontrados", sPostRet ) <> 0  
        ConOut("Sem despesas encontradas")
        lOk := .F.
    else
        lOk := .F.

        U_ZENA010( "",;                 // Campos Chave
			"APIMOBILE",;				// Rotina executada
			Date(),;					// Data da execucao
			Time(),;					// Hora da execucao
			"Errorcode",;	            // Mensagem resumida
			sPostRet,;                  // Mensagem detalhada ou Estrutura Json enviada
			"POST",;					// Tipo de operacao
			"1",;						// Tipo de ocorrencia (1 = OK, 2 = Erro))	
            "")	 						    // Estrutura Json enviada na requisicao 			    
    endif
Return lOk

Static Function IncluiContas() // Funcao que inclui contas a pagar
    
    Local aData     := {}  // Array com os Jsons de uma despesa
    Local aMultinat := {}  // Array com o Json de uma despesa
    Local i,k       := 0   // Contadores
    Local lOk       := .T. // Validação
    Local aTitulo   := {}

    AglutinaIdRelatorio() // Função que aglutina todas as despesas recebidas da API

    for k := 1 to len(aAresult)
        if VALTYPE(aAresult[k][2]) == 'A'
            for i := 1 to len(aAresult[k][2])
                AADD( aMultinat, oJson[aAresult[k][2][i]])
            next i
            aTitulo := U_incMulti(aMultinat,aTitulo)          // Chama o fonte da inclusao de título
            /*conout("Titulo incluido")
            else
                conout("Nao incluiu o titulo")
            endif*/
            aMultinat := {}
        Else
            aadd(aData,oJson[aAresult[k][2]])
            aTitulo := U_incMulti(aData,aTitulo)              // Chama o fonte da inclusao de título
            /*    conout("Incluiu o titulo")
            else
                conout("Nao incluiu o titulo")
            endif*/
        endif

        If len(aTitulo[k]) = 10 
            aaDD(aTituloErro,aTitulo[k])
        Else 
            aaDD(aTituloOk,aTitulo[k])
        Endif
        aData := {}
        

        
    next 
return lOk

Static Function AglutinaIdRelatorio() // Funcao que alglutina os id relatórios 

    Local n,i       := 0  // Contadores
    Local aAglutin  := {} // Array auxiliar par aglutinar os relatórios
    Local aIdDesp   := {} // Recebe o id relatório
    Static aAresult := {} // Array com o resultado da Aglutinação

    for n := 1 to len(oJson)
        //If n == 3 //.OR. n ==9 .OR. n ==10 .OR. n ==15 
        aadd(aIdDesp, {jJsonB[n]['idrelatoriodespesa'], n})
        //EndIf 
    Next n 
    //aadd(aIdDesp, {jJsonB[6]['idrelatoriodespesa'], 6})

    n := 0
    aIdDesp := ASORT(aIdDesp, , , {|x,y|x[1] < y[1]} )
   
    for i := 1 to len(aIdDesp)  // Funcao que aglutina os titulos
        if i == len(aIdDesp)    // ULTIMO CASO
            if n > 0
                aadd(aAglutin,aIdDesp[i][2])
                n := 0
                aadd(aAresult,{aIdDesp[i][1],aAglutin})
                aAglutin := {}
            else
                aadd(aAresult,{aIdDesp[i][1],aIdDesp[i][2]})
            endif
        else
            if aIdDesp[i][1] == aIdDesp[i+1][1]
                n++
                aadd(aAglutin,aIdDesp[i][2])
            else
                if n > 0
                    aadd(aAglutin,aIdDesp[i][2])
                    n := 0
                    aadd(aAresult,{aIdDesp[i][1],aAglutin})
                    aAglutin := {}
                else
                    aadd(aAresult,{aIdDesp[i][1],aIdDesp[i][2]})
                endif
            endif
        endif
    next
return aAresult

// Função que gera arquivo Excel para envio de Email
Static Function GerExcelRes()
	
    Local cArqBaixa  := "/APIMOBILE/relintegra.xml" // Diretório de destino
    Local oFWMsExcel := Nil                              // Objeto do Excel
    Local oExcel	 := Nil                              // Objeto do Excel
    Local nI         := 0                                // Contadores

    // Verifica se é a última rodagem do dia. Se for, ai gera o excel e envia por email
    // Esse processo será executado 3 x ao dia sendo gerado o Excel dos resultados somente 
    // na 3 execução.
    //If Substr(time(),01,05) < "18:00"
    //   Return(.T.)
    //Endif   

    // Elabora o arquivo Excel para os títulos Baixados
    oFWMsExcel := FWMSExcel():New()                               // Criando o objeto que irá gerar o conteúdo do Excel

    oFWMsExcel:AddworkSheet("INTEGRADOS")                           // Abre uma Workspace do Excel
    oFWMsExcel:AddTable("INTEGRADOS","Faturas")                     // Cria uma tabela

    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Tipo"        ,1,1) // Adicionando as colunas
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Fatura"      ,1,1) // 1,1 = Modo Texto 2,2 = Valor sem R$ 3,3 = Valor com R$
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Nome Fornecedor",1,1)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Valor"       ,3,3)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Loja"        ,1,1)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Cod Fornecedor"  ,1,1)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Emissão"     ,1,1)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Vencimento"  ,1,1)
    oFWMsExcel:AddColumn("INTEGRADOS","Faturas","Mensagem"  ,1,1)


    // Pesquisa as baixas para a data 
    If len(aTituloOk) > 0  
        For nI := 1 to Len(aTituloOk)
            oFWMsExcel:AddRow("INTEGRADOS","Faturas",{aTituloOk[nI][01],;
                                                    aTituloOk[nI][02],; 
                                                    aTituloOk[nI][03],; 
                                                    aTituloOk[nI][04],; 
                                                    aTituloOk[nI][05],; 
                                                    aTituloOk[nI][06],; 
                                                    aTituloOk[nI][07],; 
                                                    aTituloOk[nI][08],; 
                                                    aTituloOk[nI][09]})
        Next nI
    Endif
    // Elabora a aba de Título não integrados
    oFWMsExcel:AddworkSheet("NÃO INTEGRADOS") 											  	          // Cria uma nova aba
    oFWMsExcel:AddTable("NÃO INTEGRADOS","Faturas não Integradas") 						       // Criando a Tabela

    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Tipo"         ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","ID Despesas"    ,1,1)  // Criando Colunas 
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Nome Fornecedor" ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Valor"    ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Loja"    ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","COD/CPF fornecedor"    ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Emissao"    ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Vencimento"    ,1,1)
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Motivo Erro"           ,1,1) 
    oFWMsExcel:AddColumn("NÃO INTEGRADOS","Faturas não Integradas","Motivo Erro execauto"           ,1,1) 
    
    If len(aTituloErro) > 0
        For nI = 1 to len(aTituloErro) // Criando as Linhas
            oFWMsExcel:AddRow("NÃO INTEGRADOS","Faturas não Integradas",{aTituloErro[nI][01],;
                                                                           aTituloErro[nI][02],; 
                                                                           aTituloErro[nI][03],; 
                                                                           aTituloErro[nI][04],; 
                                                                           aTituloErro[nI][05],; 
                                                                           aTituloErro[nI][06],; 
                                                                           aTituloErro[nI][07],; 
                                                                           aTituloErro[nI][08],; 
                                                                           aTituloErro[nI][09],;
                                                                           aTituloErro[nI][10]})
        Next nI
    Endif

    oFWMsExcel:Activate()                                                    // Ativando o arquivo e gerando o xml
    oFWMsExcel:GetXMLFile(cArqBaixa)
    oExcel := MsExcel():New()                                                // Abre uma nova conexão com Excel
    oExcel:WorkBooks:Open(cArqBaixa)                                         // Abre uma planilha
    oExcel:SetVisible(.T.)                                                   // Visualiza a planilha
    oExcel:Destroy()                                                         // Encerra o processo do gerenciador de tarefas

    // Envia Email com o arquivo em anexo
    cPara    := SuperGetMV("ZEN_EXPM", .F., '')
    cAssunto := "Titulos Integrados  ref. a " + Dtoc(dDatabase)  // + " Até: " + Dtoc(cDataFin)
    cCorpo   := "Segue em anexo, arquivo com relação de titulos integrados do expensemobi  realizadas em " + Dtoc(dDatabase) // + " a " + Dtoc(cDataFin)
    cAnexos  := cArqBaixa + "|"
    lErro    := .F.
    lUsaTLS  := .T.

    // Envia para o programa que envia o email
    If !Empty(Alltrim(cPara))
       U_zzEnvMail(cPara, cAssunto, cCorpo, cAnexos, lErro, lUsaTLS)
    Endif   */

Return(.T.)

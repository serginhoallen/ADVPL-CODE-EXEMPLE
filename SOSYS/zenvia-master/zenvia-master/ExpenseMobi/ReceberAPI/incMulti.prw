#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: IncMulti.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Rafael  - Sosys Business Insight                             		##
// Data......: 01/09/2020                                                           ##
// Objetivo..: Fonte responsavel por chamar a rotina padrao de inclusao de contas   ##
//             a pagar com multinaturezas(FINA050)                                  ##
// 																					##
// ###################################################################################

User function incMulti(aMultinat,aTitulo)

    Local aCab              := {}   // Recebe o cabeçalho da despesa
    Local aRatEvEz          := {}   // Recebe o rateio multinaturezas
    Local aNatureza         := {}   // Recebe as Naturezas
    Local aAuxNat           := {}   // Array auxilial das Naturezas
    Local aAuxCC            := {}   // Array auxilial dos Centros de Custo
    Local aNatCC            := {}   // Array auxilial das Naturezas e Centros de Custo
    Local aAuxEz            := {}   // Recebe o cabeçalho da tabela SEZ
    Local aAuxEv            := {}   // Recebe o cabeçalho da tabela SEV
    Local aRatEz            := {}   // Recebe o Rateio na EZ
    Local aCentro           := Nil  // Recebe os Centro de Custo da Natureza 
    Local aValorEZ          := Nil  // Array auxilial dos valores da SEZ
    Local nSoma             := 0    // Soma o valor da despesa
    Local nI,nJ,n,nK,x,y,nL := 0    // Contadores
    Local cRateio           := ""   // Rateio 1 - sim / 2 - Não
    Local cErro             := ""   // Recebe a mensagem de erro no ExecAuto
    Local cIdDesp           := ""   // Recebe os id's das despesas em um idrelatoriodespesa
    Local lOk               := .F.  // Retorno de criação da despesa para o apiMobile
    Local nContar        := 0
    //Local lExisteTag     := .F.

    Static aIgual := {{.T.,.T.}} // Valida se Naturezas e Centros de Custo são iguais
    
    Private lMsErroAuto := .F.   // Retorno da execução do ExecAuto

    for x := 1 to len(aMultinat) // Pela quantidade de despesas soma o valor das despesas
        nSoma = nSoma + aMultinat[x]["valordespesa"]
    next

    For nI := 1 to len(aMultinat) // Pela quantidade de despesas recebe os Centros de Custo e define as Naturezas no RegrasApi
        aCentro := u_FormataCC(aMultinat[nI]["centrodecusto"])
        //aNatureza := U_GetNatureza(aCentro, aMultinat[nI]["tipodespesa"])

        // Verifica se existe a TAG codigocontacontabil
        /*lExisteTag := .F.
        For nContar = 1 to Len(aTitulos)
            If aTitulos[nContar,1] <> nI  
               Loop 
            Endif
            If Alltrim(aTitulos[nContar,2]) == "codigocontacontabil"
               lExisteTag := .T.
               Exit
            Endif
        Next nContar      */ 

        If AttIsMemberOf(aMultinat[nI],"codigocontacontabil")
            aNatureza := U_GetNatureza(aCentro, aMultinat[nI]["codigocontacontabil"],.T.,aMultinat[nI]["TIPODESPESA"])        
        Else
            aNatureza := U_GetNatureza(aCentro, "",.F.,aMultinat[nI]["TIPODESPESA"])
        EndIf 

        If Empty(aNatureza)           
            aadd(aTitulo,{'RD',aMultinat[1]['idrelatoriodespesa'],"",nSoma,"",cValToChar(aMultinat[1]['cpf']),"","","Não integrado - Erro ao localizar natureza",""})
            U_ZENA010("CODIGOCONTACONTABIL"                              ,; // Campos Chave
	   		          "INCMULTI"                                         ,; // Rotina executada
			          Date()                                             ,; // Data da execucao
			          Time()                                             ,; // Hora da execucao
			          "Natureza não encontrada nem por descrição"        ,; // Mensagem resumida
			          "Posição não localizada: " + Alltrim(Str(nContar)) ,; // Mensagem detalhada ou Estrutura Json enviada
			          "INCLUSÃO DE TÍTULO"                               ,; // Tipo de operacao
			          "2")						                            // Tipo de ocorrencia (1 = OK, 2 = Erro))

           Return aTitulo
           Loop
           
        Endif   

        For nK := 1 to len(aNatureza)
            aadd(aAuxNat,aNatureza[nK][1])
        Next nK
        aadd(aNatCC,{aNatureza,aMultinat[nI]["valordespesa"]})
        For nJ := 1 to len(aCentro)
            aadd(aAuxCC,aCentro[nJ])
        Next nJ
    Next nI 

    cRateio := '2' // Rateio só é alterado se tiver mais de um tipo de Natureza ou CC

    aIgual := {{.T.,.T.}}
    If len(aAuxNat) > 1 .OR. len(aAuxCC) > 1 // Caso tenha mais de uma natureza ou CC
        aIgual := U_Iguais(aAuxNat,aAuxCC) // Função que indica se todas as Naturezas e CC são iguais
        aNatCC := U_AgluNat(aNatCC) // Aglutina Naturezas e CC
    EndIf

    cIdDesp := ''
    For nL := 1 to len(aMultinat)
        Do Case 
            Case len(aMultinat) == 1
                cIdDesp += cValToChar(aMultinat[nL]['iddespesa'])
            Case nL == len(aMultinat)
                cIdDesp += cValToChar(aMultinat[nL]['iddespesa'])
            Case nL < len(aMultinat)
                cIdDesp += cValToChar(aMultinat[nL]['iddespesa']) + ', '
        EndCase
    Next nL 

    If AttIsMemberOf(aMultinat[1],"cpf")
        cCPF := (aMultinat[1]['cpf'])
    else
        aadd(aTitulo,{'RD',aMultinat[1]['idrelatoriodespesa'],"",nSoma,"","","","","Não integrado - Erro CPF nao localizado",""})
            U_ZENA010("CPF"                              ,; // Campos Chave
	   		          "INCMULTI"                                         ,; // Rotina executada
			          Date()                                             ,; // Data da execucao
			          Time()                                             ,; // Hora da execucao
			          "Cpf nao encontrado "        ,; // Mensagem resumida
			          "Posição não localizada: " + Alltrim(Str(nContar)) ,; // Mensagem detalhada ou Estrutura Json enviada
			          "INCLUSÃO DE TÍTULO"                               ,; // Tipo de operacao
			          "2")						                            // Tipo de ocorrencia (1 = OK, 2 = Erro))

        Return aTitulo
    Endif

    If Len(cCPF) <= 11
        cCPF := StrZero( Val(cCPF), 11 )
    ElseIf Len(cCPF) >= 12
        cCPF := StrZero( Val(cCPF), 14 )
    EndIf 

    DbSelectArea("SA2") // Busca o fornecedor pelo CPF
    DbSetOrder(3)
    if DbSeek( xFilial("SA2") + cCPF )
        conout("Fornecedor Localizado: " + SA2->A2_COD + " - " + SA2->A2_LOJA + " COM CPF: "+ cValToChar(aMultinat[1]['cpf']))
        
        DbSelectArea("SE2") // Busca pela ddespesa PadR( SF2->F2_SERIE, TamSX3("E1_PREFIXO")[01] )
        DbSetOrder(1) // FILIAL + PREFIXO + NUM + PARCELA + TIPO + FORNECE + LOJA   
        If !DbSeek(xFilial("SE2")+'   '+PadR(AllTrim(Str(aMultinat[1]['idrelatoriodespesa'])), TamSX3("E2_NUM")[01])+'01'+'RD '+SA2->A2_COD+'01')
            // Cria o cabeçalho do título Contas a Pagar
            aadd( aCab ,{"E2_NUM"     , aMultinat[1]['idrelatoriodespesa']                            , Nil }) // Número do Id Relatório
            aadd( aCab ,{"E2_PARCELA" , '01'                                                          , Nil }) // Junta cada Id relatório em uma parcela
            aadd( aCab ,{"E2_TIPO"    , 'RD'                                                          , Nil }) // Sempre tipo RD
            aadd( aCab ,{"E2_NATUREZ" , aNatureza[1][1]                                               , Nil }) // Cabecalho do titulo vai a primeira natureza
            aadd( aCab ,{"E2_FORNECE" , SA2->A2_COD                                                   , Nil }) // Código do Fornecedor no protheus
            aadd( aCab ,{"E2_LOJA"    , SA2->A2_LOJA                                                  , Nil }) // Loja do Fornecedor
            aadd( aCab ,{"E2_EMISSAO" , dDataBase                                                     , Nil }) // Data de emissão
            aadd( aCab ,{"E2_EMIS1"   , dDataBase                                                     , Nil }) // Data de emissão
            aadd( aCab ,{"E2_VENCTO"  , u_GetDataPagamento()                                          , Nil }) // Data de Vencimento baseado nas regras de recebimento da Zenvia
            aadd( aCab ,{"E2_VALOR"   , nSoma                                                         , Nil }) // Soma de todos os relatórios com mesmo IdRelatorio
            aadd( aCab ,{"E2_MULTNAT" , IIF(aIgual[1][1] .AND. aIgual[1][2], '2', '1')                , Nil }) // Rateio multinatureza caso tenha mais de uma Natureza ou CC e uma tem que ser diferente
            aadd( aCab ,{"E2_ITEMCTB" , U_GetItemC(aMultinat[1]["codigoprojeto"])                     , Nil }) // Busca o Item contábil pela descrição enviado no relatório
            aadd( aCab ,{"E2_ENVAPP"  , '0'                                                           , Nil }) // Envio para o APP pendente
            aadd( aCab ,{"E2_IDDESPE" , cIdDesp                                                       , Nil }) // Adiciona todas as Id's das despesas de um relatório depesa

            If aIgual[1][1] == .F. .OR. aIgual[1][2] == .F. // Caso uma Natureza ou CC for diferente dos outros, abre-se multi naturezas
                cRateio := '1' // Sempre que abrir multinatureza se rateia com o CC
                for y := 1 to len(aNatCC) // Pela quantidade de Naturezas
                    aadd( aAuxEv ,{"EV_NATUREZ" , padr((aNatCC[y][1]),tamsx3("EV_NATUREZ")[1])        , Nil }) // Natureza a ser rateada
                    aadd( aAuxEv ,{"EV_VALOR"   , aNatCC[y][2]                                        , Nil }) // Valor das Naturezas Aglutinadas
                    aadd( aAuxEv ,{"EV_PERC"    , SubStr(AllTrim(Str((aNatCC[y][2]/nSoma)*100)),0,10) , Nil }) // Percentual do rateio na natureza
                    aadd( aAuxEv ,{"EV_RATEICC" , cRateio                                             , Nil }) // Indicando que há rateio por centro de custo
                    aValorEZ := U_ValEVEZ(aNatCC[y][2],len(aNatCC[y][3])) // Distribui o valor da Natureza pelos CC
                    for n := 1 to len(aNatCC[y][3]) // Pela quantidade de Centros de Custo
                        aAuxEz:={}
                        aadd( aAuxEz ,{"EZ_CCUSTO"  , aNatCC[y][3][n]                                 , Nil }) // Centro de custo da natureza
                        aadd( aAuxEz ,{"EZ_VALOR"   , aValorEZ[n]                                     , Nil }) // Valor do rateio neste centro de custo
                        aadd( aAuxEz ,{"EZ_ITEMCTA" , U_GetItemC(aMultinat[1]["codigoprojeto"])         , Nil }) // Item Contabil do CC atual
                        aadd(aRatEz,aAuxEz)
                    next n 

                    aadd(aAuxEv,{"AUTRATEICC" , aRatEz, Nil }) // Recebendo dentro do array da natureza os multiplos centros de custo
                    aAdd(aRatEvEz,aAuxEv) // Adicionando a natureza ao rateio de multiplas naturezas
                    aAuxEv:={} // Array auxiliar do rateio multinaturezas
                    aAuxEz:={} // Array auxiliar de multiplos centros de custo
                    aRatEz:={} // Array do rateio de centro de custo em multiplas naturezas
                Next y   
                aAdd(aCab,{"AUTRATEEV", aRatEvEz                                                      , Nil }) // Adicionando ao vetor aCab o vetor do rateio,
            Else // Caso a Natureza e CC sejam iguais
                aadd( aCab ,{"E2_CCUSTO"  , aCentro[1]                                                , Nil }) // Adiciona o CC na SE2 se não tiver rateio
            endif
        else // Grava erro na SZ0 caso não encontre o fornecedor
                        //          01             02          03            04         05           06              07              08
            aadd(aTitulo,{SE2->E2_TIPO,SE2->E2_NUM,SE2->E2_NOMFOR,SE2->E2_VALOR,SE2->E2_LOJA,SE2->E2_FORNECE,SE2->E2_EMISSAO,SE2->E2_VENCREA,"Não Integrado, Titulo ja existente",""})
            conout("Titulo ja incluido - Titulo: " + AllTrim(Str(aMultinat[1]['idrelatoriodespesa'])))
            lOk := .F.
            Return  aTitulo
        EndIf 
    else // Grava erro na SZ0 caso não encontre o fornecedor
        conout("Erro ao localizar fornecedor - CPF: " + cValToChar(aMultinat[1]['cpf']))
        aadd(aTitulo,{'RD',aMultinat[1]['idrelatoriodespesa'],"",nSoma,"",cValToChar(aMultinat[1]['cpf']),"","","Não integrado - Erro ao localizar fornecedor",""})
        lOk := .F.
        U_ZENA010( "CPF",;                              // Campos Chave
			"APIMOBILE",;				                // Rotina executada
			Date(),;					                // Data da execucao
			Time(),;					                // Hora da execucao
			"Erro ao localizar fornecedor",;	        // Mensagem resumida
			"CPF - "+cValToChar(aMultinat[1]['cpf']),;  // Mensagem detalhada ou Estrutura Json enviada
			"POST",;					                // Tipo de operacao
			"2",;						                // Tipo de ocorrencia (1 = OK, 2 = Erro))
            "")	 						                // Estrutura Json enviada na requisicao
        Return  aTitulo
    EndIf
    
    MsExecAuto( { |x,y,z| FINA050(x,y,z)} , aCab, ,3) // ExecAuto para inclusão de despesa 3 - Inclusao

    If lMsErroAuto
        cErro := Mostraerro("APIMOBILE","Erro_APIMOBILE.txt") // Recebe o erro sem exibir a tela de erro salvando um txt em uma pasta na raiz
        aadd(aTitulo,{'RD',aMultinat[1]['idrelatoriodespesa'],SA2->A2_NOME,nSoma,SA2->A2_LOJA,cValToChar(aMultinat[1]['cpf']),"","","Não integrado - Erro Execauto",cvaltochar(cErro)})
        lOk := .F. // Grava na SZ0 o erro ao criar a despesa
        U_ZENA010( "",;                 // Campos Chave
			"APIMOBILE",;				// Rotina executada
			Date(),;					// Data da execucao
			Time(),;					// Hora da execucao
			"Erro no ExecAuto",;	    // Mensagem resumida
			cErro,;                     // Mensagem detalhada ou Estrutura Json enviada
			"POST",;					// Tipo de operacao
			"2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro))
            "")                         // Estrutura Json enviada na requisicao
    Else
        lOk := .T. // Retorna o sucesso ao criar a despesa
        aadd(aTitulo,{'RD',aMultinat[1]['idrelatoriodespesa'],SA2->A2_COD,nSoma,SA2->A2_LOJA,SA2->A2_NOME,dDataBase,u_GetDataPagamento(),"Integrado"})
        U_ZENA010( AllTrim(Str(aMultinat[1]['idrelatoriodespesa'])),; // Campos Chave
			"APIMOBILE",;					                          // Rotina executada
			Date(),;					                              // Data da execucao
			Time(),;					                              // Hora da execucao
			"Despesa criada com sucesso",;	                          // Mensagem resumida
			"IdDespesa: "+cIdDesp,;                                   // Mensagem detalhada ou Estrutura Json enviada
			"POST",;					                              // Tipo de operacao
			"1",;        					                          // Tipo de ocorrencia (1 = OK, 2 = Erro)
            "")	 						                              // Estrutura Json enviada na requisicao
    Endif


Return aTitulo

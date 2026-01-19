#Include "Protheus.ch"
#Include "TopConn.ch"

User Function IncPedVen()
	Local aVetor := {}
	Local _aLogAuto := {}
	Local cNumPed := ""
	Local _sCampo := ""
	Local nOpcAuto := 3 // 3 = Inclusão
	Local _nAux := 1 // 3 = Inclusão
	Private lMsErroAuto    := .T.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.

	// Inicia ambiente (caso execute em modo batch)
	RPCSetType(3)
	RPCSetEnv("99", "01")

	// Prepara o cabeçalho do pedido
	aVetor := {;
		{"C5_TIPO"    , "N"             , Nil},;
		{"C5_CLIENTE" , "01"        , Nil},; // Código do cliente
	{"C5_LOJACLI" , "01"            , Nil},; // Loja do cliente
	{"C5_CONDPAG" , "01"           , Nil},; // Condição de pagamento
	{"C5_EMISSAO" , dDataBase       , Nil} ; // Data de emissão
	}

	// Prepara os itens do pedido
	Private aItens := {}

	// Primeiro item
	aItem1 := {;
		{"C6_ITEM"    , "01"            , Nil},;
		{"C6_PRODUTO" , "01", Nil},; // Código do produto
	{"C6_QTDVEN"  , 10              , Nil},; // Quantidade vendida
	{"C6_PRCVEN"  , 100.00          , Nil},; // Preço de venda
	{"C6_VALOR"   , 1000.00         , Nil}, ; // Valor total do item
	{"C6_TES"   , "501"         , Nil} ; // Valor total do item
	}

	// Adiciona os itens
	aAdd(aItens, aItem1)

	// Executa o ExecAuto
	lMsErroAuto := .F.
	MSExecAuto({|x,y,z| MATA410(x,y,z)}, aVetor, aItens, nOpcAuto)

	// Verifica se houve erro
	If lMsErroAuto
		// Mostra erro
		MostraErro()
		DisarmTransaction()
		Return .F.
	Else
		// Recupera o número do pedido gerado
		cNumPed := SC5->C5_NUM

		// Mostra mensagem de sucesso
		MsgInfo("Pedido de Venda " + cNumPed + " incluído com sucesso!")
	EndIf

	// Fecha ambiente
	RPCClearEnv()

Return .T.

// Função para exibir erros
Static Function MostraErro()
	Local aErro := GetAutoGRLog()
	Local cErro := ""

	// Concatena os erros
	aEval(aErro, {|x| cErro += x + CRLF})

	// Mostra mensagem de erro
	MsgStop("Erro na inclusão do Pedido de Venda: " + CRLF + cErro)
Return

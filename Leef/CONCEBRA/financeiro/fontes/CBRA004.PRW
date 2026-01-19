#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"

User Function CBRA004(Filial,cFornece,cLoja)

	local cRet := ""
	local aRet := {}

	default Filial := ""
	default cFornece := ""
	default cLoja := ""

	If Empty(cFornece) .OR. Empty(cLoja)
		MsgInfo("Erro fornecedor/loja está vazio!","Consulta SE2X - (CBRA004)")
		Return(.T.)
	Endif

	cRet := fBuscaPC(Filial,cFornece,cLoja)

	if Empty(cRet)
		return (.T.)
	endif

	aRet := StrToKarr( ALLTRIM(cRet) , '-')

	if len(aRet)<2
		return(.F.)
	endif

	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))
	if ! Empty(aRet[1]) .And. !Empty(aRet[2]) .AND. ! SC7->( DbSeek(aRet[1] + aRet[2] )  )

		MSGINFO("Pedido de compras invalido!","Consulta SE2X - (CBRA004)")
		return(.T.)

	endif

return (.T.)

static function fBuscaPC(Filial,cFornece,cLoja)
	local aRet := {}
	Local aPed := {}
	local aRSaldo := {}
	local SaldoPC := 0
	local TotalSC7 := 0
	local cQC7 := ""
	local cEoL := chr(13)+chr(10)
	local xCount := 1
	local nData := GetMv("MV_XDTCON",,1) // Pametro para decidir qual data utilizar na conversão da moeda, 1- Data do servdior atual, 2- Data de emissao do pedido

	cQC7 := "SELECT SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_EMISSAO,SC7.C7_MOEDA " + cEoL
	cQC7 += "FROM "+RetSqlName("SC7")+" SC7" + cEoL
	cQC7 +=	"WHERE SC7.C7_FORNECE = '"+alltrim(cFornece)+"'" + cEoL
	cQC7 += "AND SC7.C7_LOJA = '"+alltrim(cLoja)+"'" + cEoL
	cQC7 += "AND SC7.D_E_L_E_T_ <> '*' " + cEoL
	cQC7 += "AND SC7.C7_QUANT > SC7.C7_QUJE" + cEoL
	cQC7 += "AND SC7.C7_CONAPRO = 'L'" + cEoL
	cQC7 += "AND SC7.C7_RESIDUO <> 'S'"  + cEoL
	cQC7 += "GROUP BY SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_MOEDA,SC7.C7_EMISSAO" + cEoL


	MemoWrite("C:\temp\CBRA004.sql",cQC7)

	cQC7 := ChangeQuery(cQC7)

	if Select("XSC7") > 0                       
		XSC7->(DbCloseArea())
	endif

	TcQuery cQC7 New Alias "XSC7" 

	While !XSC7->(EoF())
		aAdd(aPed,{XSC7->C7_FILIAL,XSC7->C7_NUM,XSC7->C7_MOEDA})
		XSC7->(DbSkip())
	enddo

	if Empty(aPed)
		MsgInfo("Nao ha pedidos de compra liberados para o fornecedor: "+alltrim(cFornece)+ " loja: "+alltrim(cLoja)+".","Consulta SE2X - (CBRA004)")
		return {}
	endif

	for xCount := 1 to len(aPed)
		aRSaldo := u_fSaldoPC(aPed[xCount][1],cFornece,cLoja,aPed[xCount][2])

		if Empty(aRSaldo)
			MsgInfo("Erro no retorno da colsulta do saldo do Pedido de Compras fSaldoPC","Consulta SE2X - (CBRA004)")
			return{}
		endif

		SaldoPC := aRSaldo[1]
		TotalSC7 := aRSaldo[3]

		if SaldoPC > 0 .OR. aPed[xCount][3] <> 1
			aAdd(aPed[xCount],TotalSC7)
			aAdd(aPed[xCount],SaldoPC)	//Adiciona a lista ao Array aPed
			aAdd(aRet,aPed[xCount])		//Adiciona array aPed no array de retorno aRet
		endif

	next xCount

	if Empty(aRet)
		MsgInfo("Nao ha pedidos de compra com saldo para o fornecedor: "+alltrim(cFornece)+ " loja: "+alltrim(cLoja)+".","Consulta SE2X - (CBRA004)")
		return {}
	endif



return TELA(aRet)

STATIC FUNCTION TELA(APED)

	Local cTitulo:="Pedidos de Compras"
	Local MvPar
	Local MvParDef:=""
	Local NX := 1
	local NomeMoeda := ""
	aSit:={}

	lTipoRet := .T.

	cAlias := Alias() 					 // Salva Alias Anterior

	IF lTipoRet
		MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
		MvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
	EndIF

	FOR NX := 1 TO LEN(APED)
		MvParDef += (APED[NX][1] +'-'+APED[NX][2])
		NomeMoeda := getMv("MV_MOEDA" + cValtoChar(APED[NX][3]))
		AADD( aSit,"Total pedido(R$): " + Transform(APED[NX,4],"@E 999,999,999.99") +  " SaldoPC(R$): " + Transform(APED[NX,5],"@E 999,999,999.99") + "     Moeda do Pedido: "+ cValtoChar(APED[NX,3]) + '-' + NomeMoeda )
	NEXT NX


	/*
	f_Opcoes(    @uVarRet    ,;    //Variavel de Retorno
	cTitulo     ,;    //Titulo da Coluna com as opcoes
	@aOpcoes    ,;    //Opcoes de Escolha (Array de Opcoes)
	@cOpcoes    ,;    //String de Opcoes para Retorno
	NIL         ,;    //Nao Utilizado
	NIL         ,;    //Nao Utilizado
	.F.         ,;    //Se a Selecao sera de apenas 1 Elemento por vez
	nTamKey     ,;    //Tamanho da Chave
	nElemRet    ,;    //No maximo de elementos na variavel de retorno
	.T.         ,;    //Inclui Botoes para Selecao de Multiplos Itens
	.F.         ,;    //Se as opcoes serao montadas a partir de ComboBox de Campo ( X3_CBOX )
	NIL         ,;    //Qual o Campo para a Montagem do aOpcoes
	.F.         ,;    //Nao Permite a Ordenacao
	.F.         ,;    //Nao Permite a Pesquisa    
	.F.         ,;    //Forca o Retorno Como Array
	cF3          ;    //Consulta F3    
	)


	Read more: http://www.blacktdn.com.br/2014/06/blacktdn-consulta-padrao-especifica_16.html#ixzz5LdJraWpP
	*/

	IF lTipoRet
		IF f_Opcoes(@MvPar,cTitulo,aSit,MvParDef,12,49,.T.,9,20,.F.)  // Chama funcao f_Opcoes
			&MvRet := MvPar		
		EndIF	
	EndIF

	//msginfo(MvRet)
	//msginfo(MvPar)

	dbSelectArea(cAlias) 								 // Retorna Alias

Return(MvPar)
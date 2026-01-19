#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_MEDI ³ Autor ³ Valmor Marchi   ³ Data ³ Out/2019 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importação de Pedidos via EDI - NEOGRID               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DW_MEDI()


	@ 100,000 TO 350,540 DIALOG oDlg TITLE "Importacao de Dados via EDI - NEOGRID"
	@ 010,005 TO 060,265
	@ 035,035 SAY "Esta Rotina permite importar os pedidos via EDI - NEOGRID."
	@ 070,105 BUTTON "_Importar  Pedidos..."              SIZE 70,20 ACTION U_DW_IEDI(.F.)
	@ 100,105 BUTTON "_Abandonar"                         SIZE 70,20 ACTION oDlg:End()
	ACTIVATE DIALOG oDlg Centered
	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DW_IEDI ³ Autor ³  Valmor Marchi  ³ Data ³  Out/2019  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de importacao de pedidos via EDI - NEOGRID            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DW_IEDI                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DW_IEDI(lBat)

    Local aItens  := {}
	Local aPedido := {}
	Local aRodape := {}
	Local nCont   := 0
	Local nLinhas := 0
	Local _aStr   := {{"Texto","C",1000,0}}
	Local _cTmp   := CriaTrab(NIL,.F.)
	Local aEDI := {} 
	Local i := 0

	Private _cNomeCli := ""
	Private _aPedImp := {}// array para listar pedidos importados
	Private _aPedRej := {}// array para listar pedidos rejeitados
	Private _aPedBon := {}// array para listar pedidos bonificados
	Private _aItemRej := {}// array para listar itens rejeitados de pedidos importados
	Private _cNomeArq := ""
	Private _cLocRej := SuperGetMv("DW_NEOREJ") 
	Private _cLocImp := SuperGetMv("DW_NEOIMP") 
	Private _cLocBon := SuperGetMv("DW_NEOBON") 
	Private _cDir    := SuperGetMv("DW_NEOENT") 

	aArqDir := DIRECTORY( _cDir +"*.txt*", "D")

	//Se não tem arquivos para importar, sai do programa
	If Empty(aArqDir)
	    Alert("Não existem arquivos a serem importados.")
		Return
	Endif

	For  i:=1 to len(aArqDir)
		If aArqDir[i][5] == "A" .AND. ("." $ aArqDir[i][1]) 
			aAdd(aEDI, aArqDir[i][1])
		Endif
	Next

	For i := 1 To Len(aEDI) 
	
		//Limpa os arrays
		aItens  := {}
		aPedido := {}
		aRodape := {}
		nLinhas := 0
		nCont   := 0	

		cArquivo := _cDir+aEDI[i]

		If !file(Alltrim(cArquivo))
			Alert("Arquivo "+Alltrim(cArquivo)+" não existe!"+"Abortando importação!")
			Return
		Endif

		//dbCreate = Define uma nova tabela ou um novo arquivo do tipo tabela e sua estrutura (campos)
		dbCreate(_cTmp,_aStr)

		//Verifico se a área de trabalho está aberta, se estiver irei fechar, isso evita que o sistema
		//dê um erro informando que a área ja está aberta
		IF SELECT("TRB") # 0
			TRB->(dbCloseArea())
		ENDIF

		//DBUseArea = Abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível.
		DBUseArea(.T.,,_cTmp,"TRB",.F.,.F.)

		//Append From = Utilização do comando 'APPEND FROM ... SDF', para importação de dados de um arquivo texto
		Append From &cArquivo SDF 

		//Vou para o inicio do arquivo
		TRB->(dbGoTop())

		//conto quantas linhas eu tenho
		nLinhas:=TRB->(RecCount())

		//Monto minha regua de processamento com a quantidade de linhas encontradas
		ProcRegua(nLinhas)

		//Inicio a leitura da minha tabela, enquanto não for o final dela
		While TRB->(!Eof())
			nCont++

			IF nCont > nLinhas
				exit
			endif

			//IncProc = informa o texto que irá ser apresentado na tela de processamento
			IncProc("Lendo arquivo texto...Linha "+Alltrim(str(nCont)))

			//Recebo o conteudo do meu texto
			cLinha := ALLTRIM(UPPER(TRB->Texto))

			if !empty(cLinha)
				/*
				Neste exemplo, o meu arquivo texto possui um campo inicial que identifica o que ele é:
				Linha que começa com 01 = Cabeçalho
				Linha que começa com 04 = Itens
				Linha que começa com 09 = Sumário
				*/

				if Substr(cLinha,1,2)=="01" // Carrega Cabeçalho do Pedido
					aadd(aPedido,{Substr(cLinha,  3, 3),; //aPedido[1][1] = Função Mensagem	
					Substr(cLinha,  6, 3),; //aPedido[1][2] = Tipo de Pedido
					Substr(cLinha,  9, 20),;//aPedido[1][3] = Número do Pedido do Comprador
					Substr(cLinha, 29, 20),;//aPedido[1][4] = Número do Pedido do Sistema de Emissão
					Substr(cLinha, 49, 12),;//aPedido[1][5] = Data - Hora de Emissão do Pedido
					Substr(cLinha, 61, 12),;//aPedido[1][6] = Data - Hora Inicial do Período de Entrega
					Substr(cLinha, 73, 12),;//aPedido[1][7] = Data - Hora Final do Período de Entrega
					Substr(cLinha, 85, 15),;//aPedido[1][8] = Número do Contrato
					Substr(cLinha, 100, 15),;//aPedido[1][9] = Lista de Preços
					Substr(cLinha, 115, 13),;//aPedido[1][10] = EAN de Localização do Fornecedor
					Substr(cLinha, 128, 13),;//aPedido[1][11] = EAN de Localização do Comprador
					Substr(cLinha, 141, 13),;//aPedido[1][12] = EAN de Localização de Cobrança da Fatura
					Substr(cLinha, 154, 13),;//aPedido[1][13] = EAN de Localização do Local de Entrega
					Substr(cLinha, 167, 14),;//aPedido[1][14] = CNPJ do Fornecedor
					Substr(cLinha, 181, 14),;//aPedido[1][15] = CNPJ do Comprador
					Substr(cLinha, 195, 14),;//aPedido[1][16] = CNPJ do Local da Cobrança da Fatura
					Substr(cLinha, 209, 14),;//aPedido[1][17] = CNPJ do Local de Entrega
					Substr(cLinha, 223, 3),;//aPedido[1][18] = Tipo de Código da Transportadora
					Substr(cLinha, 226, 14),;//aPedido[1][19] = Código da Transportadora
					Substr(cLinha, 240, 30),;//aPedido[1][20] = Nome da Transportadora
					Substr(cLinha, 270, 3),;//aPedido[1][21] = Condição de Entrega (tipo de frete)
					Substr(cLinha, 273, 3),;//aPedido[1][22] = Seção do Pedido
					Substr(cLinha, 276,40),;//aPedido[1][23] = Observação do Pedido
					Alltrim(cArquivo)}) 	   //aPedido[1][24] = Caminho do arquivo .txt

				Elseif Substr(cLinha,1,2)=="04" // Carrega Itens do Pedido
					aadd(aItens,{	Substr(cLinha,  3,  4),; //aItens[1][1] = Número Seqüencial da Linha de Item
					Substr(cLinha,  7, 5),;//aItens[1][2] = Número do Item no Pedido
					Substr(cLinha, 12, 3),;//aItens[1][3] = Qualificador de Alteração
					Substr(cLinha, 15, 3),;//aItens[1][4] = Tipo de Código do Produto
					Substr(cLinha, 18, 14),;//aItens[1][5] = Código do Produto
					Substr(cLinha, 32, 40),;//aItens[1][6] = Descrição do Produto
					Substr(cLinha, 72, 20),;//aItens[1][7] = Referência do Produto
					Substr(cLinha, 92, 3),;//aItens[1][8] = Unidade de Medida
					Substr(cLinha, 95, 5),;//aItens[1][9] = Número Unidades Consumo na Embalagem Pedida
					Substr(cLinha,100, 15),;//aItens[1][10] = Quantidade Pedida
					Substr(cLinha,115, 15),;//aItens[1][11] = Quantidade Bonificada
					Substr(cLinha,130, 15),;//aItens[1][12] = Quantidade Troca
					Substr(cLinha,145, 3),;//aItens[1][13] = Tipo de Embalagem
					Substr(cLinha,148, 5),;//aItens[1][14] = Número de Embalagens
					Substr(cLinha,153, 15),;//aItens[1][15] = Valor Bruto Linha Item
					Substr(cLinha,168, 15),;//aItens[1][16] = Valor Líquido Linha Item
					Substr(cLinha,183, 15),;//aItens[1][17] = Preço Bruto Unitário
					Substr(cLinha,198, 15),;//aItens[1][18] = Preço Líquido Unitário
					Substr(cLinha,213, 5),;//aItens[1][19] = Base do Preço Unitário
					Substr(cLinha,218, 3),;//aItens[1][20] = Unidade de Medida da Base do Preço Unitário
					Substr(cLinha,221, 15),;//aItens[1][21] = Valor Unitário do Desconto Comercial
					Substr(cLinha,236, 5),;//aItens[1][22] = Percentual do Desconto Comercial
					Substr(cLinha,241, 15),;//aItens[1][23] = Valor Unitário do IPI
					Substr(cLinha,256, 5),;//aItens[1][24] = Alíquota de IPI
					Substr(cLinha,261, 15),;//aItens[1][25] = Valor Unitário da Despesa Acessória Tributada
					Substr(cLinha,276, 15),;//aItens[1][26] = Valor Unitário da Despesa Acessória Não Tributada
					Substr(cLinha,291, 15),;//aItens[1][27] = Valor de Encargo de Frete
					Substr(cLinha,306, 7),;//aItens[1][28] = Valor Pauta
					Substr(cLinha,313, 8),;//aItens[1][29] = Código RMS do Item
					Substr(cLinha,321,10)})//aItens[1][30] = Código NCM
					
				Elseif Substr(cLinha,1,2)=="09" // Carrega Rodapé do Pedido
					aadd(aRodape,{Substr(cLinha,  3,15),; //aRodape[1][1] = Tipo de Registro
					Substr(cLinha, 18,15),; //aRodape[1][2] = Valor Total das Mercadorias
					Substr(cLinha, 33,15),; //aRodape[1][3] = Valor Total do IPI
					Substr(cLinha, 48,15),; //aRodape[1][4] = Valor Total de Abatimentos
					Substr(cLinha, 63,15),; //aRodape[1][5] = Valor Total de Encargos
					Substr(cLinha, 78,15),; //aRodape[1][6] = Valor Total de Descontos Comerciais
					Substr(cLinha, 93,15),; //aRodape[1][7] = Valor Total de Despesas Acessórias Tributadas
					Substr(cLinha, 108,15),; //aRodape[1][8] = Valor Total de Despesas Acessórias Não Tributadas
					Substr(cLinha,123,15)}) //aRodape[1][9] = Valor Total do Pedido				

				Endif
			endif

			DbSkip()
		EndDo

		//Fecho a área aberta
		TRB->(dbCloseArea())

		//Apaga o arquivo temporario gerado para que não fique lixo no sistema
		Ferase(_cTmp+".DBF")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa a importacao Pedidos
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙadmin	

		Processa( {||ImpPed(aPedido,aItens,aRodape)} , "Processando importacao dos pedidos..." )

	Next

	// Envia e-mail após concluir a importação de todos os arquivos  
	Processa( {||EnvMail()} , "Enviando e-mail..." )

	MsgInfo("Importação de Arquivos Conluída!", "Importação Concluída")


Return
/*/{Protheus.doc} ImpPed
@author Valmor Marchi
@since 19/09/2019
@version undefined
@type function
/*/
Static Function ImpPed(aPedido,aItens, aRodape)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importacao do cabecalho pedidos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local _cErro := ""
	Local nI := 0
	Private _cNumSC5  := ""
	Private _cPedido  := aPedido[1][3] //Pedido do cliente
	_cItens   := '01'
	_cEmissao := dDataBase
	_cTipoPed := ""


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica dados do cliente           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(3)
	DbSeek(xFilial("SA1")+aPedido[1][15])  
	_cCliente := SA1->A1_COD
	_cLojaCli := SA1->A1_LOJA
	_cNomeCli := SA1->A1_NOME
	_cTipoCli := SA1->A1_TIPO
	_cVend    := SA1->A1_VEND
	_cTabela  := SA1->A1_TABELA
	_cBanco   := SA1->A1_BCO1
	_cCondPgt := SA1->A1_COND
	_cFazCob  := SA1->A1_FAZCOB
	_nDescon  := SA1->A1_DESC

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo de pedido "001" = Normal; "002" = Bonificado        ³
	//  Bonificados não são importados
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If aPedido[1][2] == "001"
		_cTipoPed := "N"
	ElseIf aPedido[1][2] == "002"
		_cNomeArq := MoveArq(Alltrim(cArquivo), "B")
		AADD(_aPedBon,{_cNumSC5,_cNomeCli,_cPedido,_cNomeArq, _cLocBon+_cNomeArq})
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o pedido de compra do cliente
	// já foi importado anteriormente. Se foi, não importa
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC6")
	DbSetOrder(11)                                                                                                                            
	DbSeek(xFilial("SC6")+_cCliente+_cLojaCli+_cPedido)
	If Found()
		_cNomeArq := MoveArq(Alltrim(cArquivo), "R","")
		AADD(_aPedRej,{_cNumSC5,_cNomeCli,_cPedido,_cNomeArq, _cLocRej+_cNomeArq, "Pedido de Compra duplicado."})
		Return
	Endif	    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica dados do cliente tipo de Frete
	// e Transportadora vindos do arquivo     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	//tipo de frete "CIF" ou "FOB" ou "S" = Sem Frete   
	If aPedido[1][21] == "CIF"    
		_cTpFrete := "C"    
	ElseIf aPedido[1][21] == "FOB"
		_cTpFrete := "F"   
	Else
		_cTpFrete := "S"
	Endif     

	// Frete é por conta do remetente
	_cTpFrete := "R"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica dados da comissao vendedor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cComiss  := 0
	DbSelectArea("SA3")
	DbSetOrder(1)
	If DbSeek(xFilial("SA3")+_cVend)
		_cComiss  := SA3->A3_COMIS
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica acrescimo financeiro       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_Acresc  := 0.00
	DbSelectArea("SE4")
	DbSetOrder(1)
	If DbSeek(xFilial("SE4")+_cCondPgt)
		_Acresc  := SE4->E4_ACRSFIN
	Endif

	_aAutoSC5 := {}
	_aAutoSC6 := {}

	_cQuery := "SELECT MAX(C5_NUM) PEDIDO "
	_cQuery += " FROM " + RetSqlName('SC5')
	_cQuery += " WHERE D_E_L_E_T_ = '' "
	_cQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "
	_cQuery := ChangeQuery(_cQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CONTSC5',.f.,.f.)
	_cNumSC5 := ""
	If !eof()
		_cNumSC5 := Soma1(CONTSC5->PEDIDO,6) 
	EndIf
	CONTSC5->(DbCloseArea())

	aAdd(_aAutoSC5, {'C5_NUM' 		, _cNumSC5          , 	NIL})
	aAdd(_aAutoSC5, {'C5_TIPO' 		, _cTipoPed         , 	NIL})
	aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			, 	NIL})
	aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			, 	NIL})
	aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			, 	NIL})
	aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			, 	NIL})
	aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			, 	NIL})
	aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			, 	NIL})
	aAdd(_aAutoSC5, {'C5_TABELA' 	, _cTabela			, 	NIL})
	aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVend		   	, 	NIL})
	aAdd(_aAutoSC5, {'C5_COMIS1'    , _cComiss		    , 	NIL})		
	aAdd(_aAutoSC5, {'C5_DESC1' 	, _nDescon		    , 	NIL})
	aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			, 	NIL})
	aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _cEmissao			, 	NIL})
	aAdd(_aAutoSC5, {'C5_TPFRETE' 	, _cTpFrete 	    , 	NIL})
	aAdd(_aAutoSC5, {'C5_TRANSP'  	, "000001"          , 	NIL})
	If _cFazCob == "S"
		aAdd(_aAutoSC5, {'C5_DESPESA' , GetMv("MV_TAXABOL"), 	NIL})
	Else
		aAdd(_aAutoSC5, {'C5_DESPESA' , 0.00 , NIL} )
	Endif
	aAdd(_aAutoSC5, {'C5_MOEDA' 	, 1					, 	NIL})
	aAdd(_aAutoSC5, {'C5_PESOL'  	, 0					,	NIL})
	aAdd(_aAutoSC5, {'C5_PBRUTO' 	, 0					,	NIL})
	aAdd(_aAutoSC5, {'C5_ACRSFIN'	, _Acresc			, 	NIL})
	aAdd(_aAutoSC5, {'C5_MENNOTA'   , ALLTRIM(aPedido[1][23])	   , 	NIL})
	aAdd(_aAutoSC5, {'C5_OBSPED'    , ALLTRIM(aPedido[1][23])	   , 	NIL})
	aAdd(_aAutoSC5, {'C5_TIPLIB' 	, "1"			    , 	NIL})
	aAdd(_aAutoSC5, {'C5_TPCARGA'	, "1"		   		, 	NIL})
	aAdd(_aAutoSC5, {'C5_TPINTEG'	, "EDINEO"	   		, 	NIL}) //Origem do pedido importado
	aAdd(_aAutoSC5, {'C5_USRIMP'	, __CUSERID         , 	NIL})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importacao ITENS do pedidos de venda     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//_nItens   := 0
	_nPesBTot := 0
	_nPesLTot := 0 
	
	//Carrega Itens do Pedido no array
	For nI := 1 to Len(aItens)
		_ItemNorma(_cItens,@_nPesBTot,@_nPesLTot,aItens, aPedido)
		_cItens := Soma1(_cItens)		
	Next

	//AJUSTA AS INFORMACOES DE PESO BRUTO E PESO LIQUIDO DO PEDIDO
	_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
	_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"  })

	_aAutoSC5[_nPBruto, 2] := _nPesBTot
	_aAutoSC5[_nPLiqui, 2] := _nPesLTot
	
	
	lMsErroAuto := .f.
	If Len(_aAutoSC6) >= 1	// Se todos os itens forem rejeitados, não deve tentar inserir o pedido		
	    
		//Cria o pedido automaticamente
		MsExecAuto({|x,y,z|MATA410(x,y,z)},_aAutoSC5,_aAutoSC6,3)
		_cErro := "Erro durante a integração do pedido. Verificar com a DWT (Erro no ExecAuto)."	
	Else
	  _cErro := "Nenhum item válido para importação."	
	  lMsErroAuto := .T.		
	EndIf

	//Se tiver erro, exibe
	If lMsErroAuto
	  // MostraErro() //Utilizar somente para DEBUG
		
		_cNomeArq := MoveArq(Alltrim(cArquivo),"R")
		AADD(_aPedRej,{_cNumSC5,_cNomeCli,_cPedido,_cNomeArq, _cLocRej+_cNomeArq,_cErro})
	Else
		_cNomeArq := MoveArq(Alltrim(cArquivo),"I")
		AADD(_aPedImp,{_cNumSC5,_cNomeCli,_cPedido,_cNomeArq})
		
	EndIf		

Return


static function _ItemNorma(_cItens,_nPesBTot,_nPesLTot,aItens, aPedido )

	Local _cCf      := ""
	Local _cTES     := ""
	Local _nIndex   := Val(_cItens)
	Local _nPrUnit  := 0.00
	Local _nQtdSeg  := 0.00

	_cProduto := PalmToProd(aItens[_nIndex][5])
	_nQuant   := Val(aItens[_nIndex][10])/100
	_nPrUnArq  := aItens[_nIndex][18]
	_cCodAlm  := "01"
	
	_cCodProd := GetProduto(_cProduto)
		
	If empty(_cCodProd)    
      //Se não encontrar produto ativo, Rejeita o item
      AADD(_aItemRej,{"EAN:"+_cProduto,_cNumSC5,_cNomeCli,_cPedido,""/*_cNomeArq*/,"<b>REJEITADO</b>.Item não existe ou está inativo."})
      //_nItens++	                      
      Return (_cItens)	
    EndIf

	dbCloseArea("SB1")
	SET FILTER TO // limpa o filtro dos ativos

	DbSelectArea("SB1")
	DbSetOrder(1)   
	SET FILTER TO B1_MSBLQL = "2"
	DbSeek(xFilial("SB1")+_cCodProd)
	_cNomProd := SB1->B1_DESC	
	_cTES     := SB1->B1_TS //Código da TES vem da tabela SB1	
	_cUm      := SB1->B1_UM
	_cSegUnM  := SB1->B1_SEGUM

	If SB1->B1_TIPCONV == "M"
		_nQtdSeg := ( _nQuant * SB1->B1_CONV )
	Elseif SB1->B1_TIPCONV == "D"
		_nQtdSeg := ( _nQuant / SB1->B1_CONV )
	else
		_nQtdSeg := 0		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ad
	//³ Verifica dados do tes                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF4")
	DbSetOrder(1)
	If DbSeek(xFilial('SF4')+_cTES)
		_cCf := SF4->F4_CF
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica preco unitario na tabela preco  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbselectarea("DA1")
	dbsetorder(1)
	If dbseek(xFilial("DA1")+_cTabela+_cCodProd)	   
	   _nPrUnit := DA1->DA1_PRCVEN
	Else
		//20200116 - Marchi - Regra: O Protheus não pode importar o item e no email deve mencionar como rejeitado, com a informação de que o item está sem preço de tabela (Enviado por e-mail por Gabriel 16/01/2020
		 _cMotivo := "<b>REJEITADO</b>.Produto não possui tabela de preço vinculada. <br>Produto: "+_cCodProd
          AADD(_aItemRej,{_cCodProd,_cNumSC5,_cNomeCli,_cPedido,""/*_cNomeArq*/,_cMotivo})
          Return(_cItens)
	endif
	_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit,_cTES})
	
	
	//Validação do preço no arquivo com a tabela de preço
    If _nPrUnit !=  (Val(_nPrUnArq)*0.01)
       If (Val(_nPrUnArq)*0.01) > _nPrUnit
          _cMotivo := "<b>IMPORTADO</b>.Preço de venda divergente. <br>Produto: "+_cCodProd+" Vlr. Arq.: "+cValtoChar((Val(_nPrUnArq)*0.01))+" Vlr. Tab. Preço: "+cValtoChar(_nPrUnit)
          AADD(_aItemRej,{_cCodProd,_cNumSC5,_cNomeCli,_cPedido,""/*_cNomeArq*/,_cMotivo})
       Else
       _cMotivo := "<b>REJEITADO</b>.Preço de venda divergente. <br>Produto: "+_cCodProd+" Vlr. Arq.: "+cValtoChar((Val(_nPrUnArq)*0.01))+" Vlr. Tab. Preço: "+cValtoChar(_nPrUnit)
       AADD(_aItemRej,{_cCodProd,_cNumSC5,_cNomeCli,_cPedido,""/*_cNomeArq*/,_cMotivo})
       //_nItens++
       Return(_cItens)
       EndIf
    EndIf   
    
	_aLinha := {}
	aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		, NIL})
	aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		, NIL})	
	aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			, NIL})
	aAdd(_aLinha, {'C6_UM'      , _cUm				, NIL})
	aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant			, NIL})
	aAdd(_aLinha, {'C6_QTDLIB'  , 0 		    	, NIL})
	If _nQtdSeg <> 0
		aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			, NIL})
	EndIf
	aAdd(_aLinha, {'C6_TES'     , _cTES				, NIL})
	If _nQtdSeg <> 0
		aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			, NIL})
	Endif
	aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm 		    , NIL})
	aAdd(_aLinha, {'C6_CF'      , _cCf				, NIL})
	aAdd(_aLinha, {'C6_CLI'     , _cCliente			, NIL})
	aAdd(_aLinha, {'C6_DESCONT' , _nDescont			, NIL})
	aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			, NIL})
	aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			, NIL})
	aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			, NIL})
	aAdd(_aLinha, {'C6_PEDCLI'  , ALLTRIM(aPedido[1][3])   , NIL})
	aAdd(_aLinha, {'C6_NUMPCOM'  , ALLTRIM(aPedido[1][3])   , NIL})
	
	aAdd(_aAutoSC6, aClone(_aLinha))
	
	//_nItens++
	_nPesBTot += (SB1->B1_PESBRU * _nQuant)
	_nPesLTot += (SB1->B1_PESO * _nQuant)

return(_cItens)

static function PalmToProd(_cCodigo)

	If Substr(_cCodigo,1,2) == '00' // códigos antigos com 6 caracteres
		Return Right(Alltrim(_cCodigo),6)
	Else
		Return Alltrim(_cCodigo)
	Endif 

Return

Static Function MoveArq(cArq, cDest)

	cNomeArq := Substr(cArq, RAT("\", cArq)+1, (RAT(".", cArq) - RAT("\", cArq))-1 )
	If At("_",cNomeArq) > 0
		cNomeArq := LEFT(cNomeArq, RAT("_", cNomeArq)-1)                    
	Endif
	cExtensao := Substr(cArq,RAT(".", cArq))
	cNomeArq := cNomeArq+"_"+DtoS(dDataBase)+StrTran(Time(),":","")+cExtensao

	If cDest == "R"
		//nStatus := FRename(cArq, _cLocRej+ cNomeArq,,,.F.)
		nStatus := FRename(cArq, _cLocRej+ cNomeArq)

		IF nStatus == -1
			MsgStop('Falha na operação R : '+ str(FError(),4))

		Endif

	ElseIf cDest == "I"
		//nStatus := FRename(cArq, _cLocImp+ cNomeArq,,,.F.)
		nStatus := FRename(cArq, _cLocImp+ cNomeArq)

		IF nStatus == -1
			MsgStop('Falha na operação I: '+ str(FError(),4))
		Endif
	ElseIf cDest == "B"
		//nStatus := FRename(cArq, _cLocBon+ cNomeArq,,,.F.)
		nStatus := FRename(cArq, _cLocBon+ cNomeArq)

		IF nStatus == -1
			MsgStop('Falha na operação B: '+ str(FError(),4))
		Endif

	Endif

Return (cNomeArq)

Static Function EnvMail() 
    Local j := 0
    Local i := 0
	_cDest     := SuperGetMv("DW_MEDITO")
	
	//SOMENTE PARA USO DE DEBUG
	If  UsrRetName(RetCodUsr()) == "Administrador"
		_cDest := "valmor.marchi@dwtti.com.br"
	EndIf

	_cNomeFrom := "Diwibom - Importação Neogrid."
	_cFrom     := SuperGetMv("DW_MEDIFRO")
	_aFiles    := {}

	If Len (_aPedImp) > 0
		oProcess := Nil
		oProcess := TWFProcess():New( "EDI", "Importação Pedidos via EDI" )
		oProcess:NewTask("EDI", "\workflow\fontes\impped.html") 
		oHtml := oProcess:oHTML

		oProcess:cSubject := "Pedidos Importados EDI"

		oHtml:ValByName( "titulo", 'que foram <font size="5">IMPORTADOS</font> com sucesso no processo de importação via Integração NEOGRID')

		For i := 1 To Len(_aPedImp)		
		
			AAdd( (oHtml:ValByName( "p.numped"  )), Iif(!Empty(_aPedImp[i][1]),_aPedImp[i][1],"-"))	//_aPedImp[i][1])
			AAdd( (oHtml:ValByName( "p.nomecli" )), Iif(!Empty(_aPedImp[i][2]),_aPedImp[i][2],"-"))  //_aPedImp[i][2])
			AAdd( (oHtml:ValByName( "p.pedcli"  )), Iif(!Empty(_aPedImp[i][3]),_aPedImp[i][3],"-")) //_aPedImp[i][3])
			AAdd( (oHtml:ValByName( "p.arquivo" )), Iif(!Empty(_aPedImp[i][4]),_aPedImp[i][4],"-")) //_aPedImp[i][4])	
			AAdd( (oHtml:ValByName( "p.motivo" )),  "-")	
			
			If  Len(_aItemRej) > 0
				For j := 1 To Len(_aItemRej)	
					If (_aItemRej[j][4] == _aPedImp[i][3])
						
						AAdd( (oHtml:ValByName( "tb.codprod" )), Iif(!Empty(_aItemRej[j][1]),_aItemRej[j][1]," "))//_aItemRej[j][1])
						AAdd( (oHtml:ValByName( "tb.nroped" )),Iif(!Empty(_aItemRej[j][2]),_aItemRej[j][2]," "))   //_aItemRej[j][2])
						AAdd( (oHtml:ValByName( "tb.desccli" )), Iif(!Empty(_aItemRej[j][3]),_aItemRej[j][3]," "))  //_aItemRej[j][3])
						AAdd( (oHtml:ValByName( "tb.occli" )), Iif(!Empty(_aItemRej[j][4]),_aItemRej[j][4]," ")) //_aItemRej[j][4])
						AAdd( (oHtml:ValByName( "tb.1arq" )), Iif(!Empty(_aItemRej[j][5]),_aItemRej[j][5]," "))  //_aItemRej[j][5])
						AAdd( (oHtml:ValByName( "tb.1motiv" )), Iif(!Empty(_aItemRej[j][6]),_aItemRej[j][6]," ")) //_aItemRej[j][6])
					EndIf
				Next
			Else
				AAdd( (oHtml:ValByName( "tb.codprod" )), " ")
				AAdd( (oHtml:ValByName( "tb.nroped" )) , " ")
				AAdd( (oHtml:ValByName( "tb.desccli" )), " ")
				AAdd( (oHtml:ValByName( "tb.occli" ))  , " ")
				AAdd( (oHtml:ValByName( "tb.1arq" ))   , " ")
				AAdd( (oHtml:ValByName( "tb.1motiv" )) , " ")
			EndIf
		Next
		
		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free()  

	EndIf

	/**********************************************************/

	If Len(_aPedRej) > 0
		_aFiles := {}
		oProcess := Nil
		oProcess := TWFProcess():New( "EDI", "Importação Pedidos via EDI" )
		oProcess:NewTask("EDI", "\workflow\fontes\impped.html") 
		oHtml := oProcess:oHTML

		oProcess:cSubject := "Pedidos Rejeitados EDI"

		oHtml:ValByName( "titulo", 'que foram <font size="5">REJEITADOS</font> no processo de importação via Integração NEOGRID')

		For i := 1 To Len(_aPedRej)		
		
			AAdd( (oHtml:ValByName( "p.numped"  )), "-") //_aPedRej[i][1])
			AAdd( (oHtml:ValByName( "p.nomecli" )), Iif(!Empty(_aPedRej[i][2]),_aPedRej[i][2],"-")) //_aPedRej[i][2])
			AAdd( (oHtml:ValByName( "p.pedcli"  )), Iif(!Empty(_aPedRej[i][3]),_aPedRej[i][3],"-")) //_aPedRej[i][3])
			AAdd( (oHtml:ValByName( "p.arquivo" )), Iif(!Empty(_aPedRej[i][4]),_aPedRej[i][4],"-")) //_aPedRej[i][4])
			AAdd( (oHtml:ValByName( "p.motivo"  )), Iif(!Empty(_aPedRej[i][6]),_aPedRej[i][6],"-")) //_aPedRej[i][6])
			
			If Len(_aItemRej)	> 0
				
				For j := 1 To Len(_aItemRej)	
					If (_aItemRej[j][4] == _aPedRej[i][3])
						AAdd( (oHtml:ValByName( "tb.codprod" )), Iif(!Empty(_aItemRej[j][1]),_aItemRej[j][1],"-")) //_aItemRej[j][1])	
						AAdd( (oHtml:ValByName( "tb.nroped" )), "-") //_aItemRej[j][2])
						AAdd( (oHtml:ValByName( "tb.desccli" )), Iif(!Empty(_aItemRej[j][3]),_aItemRej[j][3],"-")) //_aItemRej[j][3])
						AAdd( (oHtml:ValByName( "tb.occli" )),   Iif(!Empty(_aItemRej[j][4]),_aItemRej[j][4],"-")) //_aItemRej[j][4])
						AAdd( (oHtml:ValByName( "tb.1arq" )),    Iif(!Empty(_aItemRej[j][5]),_aItemRej[j][5],"-")) //_aItemRej[j][5])
						AAdd( (oHtml:ValByName( "tb.1motiv" )),  Iif(!Empty(_aItemRej[j][6]),_aItemRej[j][6],"-")) //_aItemRej[j][6])				
					EndIf
				Next
			Else
				AAdd( (oHtml:ValByName( "tb.codprod" )), " ") 
				AAdd( (oHtml:ValByName( "tb.nroped" )) , " ")
				AAdd( (oHtml:ValByName( "tb.desccli" )), " ")
				AAdd( (oHtml:ValByName( "tb.occli" )),   " ")
				AAdd( (oHtml:ValByName( "tb.1arq" )),    " ")
				AAdd( (oHtml:ValByName( "tb.1motiv" )),  " ")

			EndIf
			//Cria arrays dos arquivos a serem anexados	
			aAdd( _aFiles, _aPedRej[i][5])

		Next
		
		nret := FZip(_cLocRej+"Rejeitados.zip",_aFiles,_cLocRej )
		oProcess:AttachFile(_cLocRej+"Rejeitados.zip")

		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free()  


		If File(_cLocRej+"Rejeitados.zip")
			sleep(5000) // colocado 5 seg para não excluir o arquivo antes de anexar e enviar o e-mail
			Ferase(_cLocRej+"Rejeitados.zip")
		EndIf

	EndIf
	/***************************************************************/

	If Len(_aPedBon) > 0
		_aFiles := {}
		oProcess := Nil
		oProcess := TWFProcess():New( "EDI", "Importação Pedidos via EDI" )
		oProcess:NewTask("EDI", "\workflow\fontes\impped.html")	
		oHtml := oProcess:oHTML

		oProcess:cSubject := "Pedidos Bonificados EDI"

		oHtml:ValByName( "titulo", 'do tipo <font size="5">BONIFICADOS</font> recebidos via Integração NEOGRID')

		For i := 1 To Len(_aPedBon)		

			AAdd( (oHtml:ValByName( "p.numped"  )), _aPedBon[i][1])
			AAdd( (oHtml:ValByName( "p.nomecli" )), _aPedBon[i][2])
			AAdd( (oHtml:ValByName( "p.pedcli"  )), _aPedBon[i][3])
			AAdd( (oHtml:ValByName( "p.arquivo" )), _aPedBon[i][4])	

			//Cria arrays dos arquivos a serem anexados	
			aAdd( _aFiles, _aPedBon[i][5])

		Next

		nret := FZip(_cLocBon+"Bonificados.zip",_aFiles,_cLocBon )
		oProcess:AttachFile(_cLocBon+"Bonificados.zip")

		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free() 

		If File(_cLocBon+"Bonificados.zip")
			sleep(5000) // colocado 5 seg para não excluir o arquivo antes de anexar e enviar o e-mail
			Ferase(_cLocBon+"Bonificados.zip")
		EndIf 

	EndIf


Return


Static Function GetProduto()
	Local _sCodProd := ""

	_sQry := "SELECT B1_COD			   "
	_sQry += "  FROM "+RetSqlName("SB1")+" SB1 "
	_sQry += " WHERE  "+RetSqlCond("SB1")+" "
	_sQry += "   AND B1_CODBAR = '"+_cProduto+"'	   "
	_sQry += "   AND B1_MSBLQL <> '1'  "
	_sQry := ChangeQuery(_sQry)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQry),'_SB1',.f.,.f.)

	If _SB1->(!eof())
		_sCodProd := _SB1->B1_COD
	Else
		_sQry2 := "SELECT B5_COD			   "
		_sQry2 += "  FROM "+RetSqlName("SB5")+" SB5	"
		_sQry2 += "     , "+RetSqlName("SB1")+" SB1	"
		_sQry2 += "  WHERE "+RetSqlCOnd("SB5")+" "
		_sQry2 += "  AND "+RetSqlCOnd("SB1")+" "
		_sQry2 += "   AND B5_COD = B1_COD	   "
		_sQry2 += "   AND B1_MSBLQL <> '1'	   "
		_sQry2 += "   AND B5_2CODBAR = '"+_cProduto+"'"
		_sQry2 := ChangeQuery(_sQry2)
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQry2),'_SB5',.f.,.f.)

		If _SB5->(!eof())
			_sCodProd := _SB5->B5_COD
		Else
			_sCodProd := ""
		Endif
		
		_SB5->(DbCloseArea())
	EndIf

	_SB1->(DbCloseArea())
Return _sCodProd

#include "RWMAKE.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_IPALV ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jan/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao de dados para palmtop vendedores                ³±±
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

User Function ML_IPV()

Private _cCodCtr := "" //Codigo do contrato de bonificacao
Private aPedRej  := {}
Private _xEvan   := 0
Private _aArqTrb := {}

//GUARDA OS NOMES DOS ARQUIVOS DE TRABALHO PARA PODER GERAR MAIS DE UMA
//IMPORTACAO POR VEZ E NAO TER PROBLEMAS DE CRIAR ARQUIVOS QUE JA EXISTEM
Private cArqTrb01 := GetNextAlias()
Private cArqTrb02 := GetNextAlias()
Private cArqTrb03 := GetNextAlias()
Private cArqTrb04 := GetNextAlias()
Private cArqTrb05 := GetNextAlias()
Private cArqTrb06 := GetNextAlias()
Private cArqTrb07 := GetNextAlias()
Private cArqTrb08 := GetNextAlias()
Private cArqTrb09 := GetNextAlias()
Private cArqTrb10 := GetNextAlias()

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

If !MsgBox("Importa dados do Palm Vendedores ?","Aviso","YESNO")
	Return(.F.)
EndIf

cPerg :=Padr("IPALV1",Len(SX1->X1_GRUPO))

_ValidPerg()

If Pergunte(cPerg,.T.)

	_cVendedor  := mv_par01
	_cDir  := "\IMPORTA\"+Alltrim(_cVendedor)
		
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das indenizacoes                     º±±
	±±º          ³Cabecalho e Itens                                           º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
	If mv_par07 == 1
		
		//Cria Arquivo Trabalho - Cabecalho do pedido de indenizacao
		u_ArqTrb ("Cria", cArqTrb01, {{"INDP01","C",008,0},;   // Codigo do Cliente
										      {"INDP02","C",006,0},;   // Numero do pedido
											   {"INDP03","C",008,0},;   // Data do pedido
											   {"INDP04","C",015,0},;   // Numero do lote
											   {"INDP05","C",120,0},;   // Observacao para o pedido
											   {"INDP06","C",004,0},;   // Horario inicio
											   {"INDP07","C",004,0},;   // Horario fim
											   {"INDP08","C",003,0},;   // Codigo da lista
											   {"INDP09","C",001,0},;   // Com nota S/N
											   {"INDP10","C",006,0},;   // Numero da nota fiscal
											   {"INDP11","C",003,0},;   // Codigo do motivo da indenizacao
											   {"INDP12","C",007,0},;   // Codigo do ativo fixo
											   {"INDP13","C",006,0}},;   // Numero do codigo a ser gravado no siga
		                              {"INDP01"}, ; //INDICE -> CLIENTE
		                              _aArqTrb)
		
		_cArquivo   := _cDir+"\INDP"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("INDP")
			Append From &_cArquivo SDF
			//Delete all for empty(INDP->INDP01)
		Endif
		
		
		//Cria Arquivo Trabalho - Indenizacoes Itens
		u_ArqTrb ("Cria", cArqTrb02, {{"INDI01","C",006,0},; // Numero do pedido
												{"INDI02","C",006,0},; // Codigo do produto
												{"INDI03","C",014,0},; // Quantidade
												{"INDI04","C",007,0},; // Preco de venda
												{"INDI05","C",004,0},; // Perc. de desconto
												{"INDI06","C",007,0},; // Valor substituicao trib
												{"INDI07","C",004,0},; // Perc. desc sub-grupo
												{"INDI08","C",004,0},; // Perc. desc grupo
												{"INDI09","C",004,0}},; // Perc. desc grupo de clientes
                           		   {"INDI01"},; //INDICE -> PEDIDO
                           			_aArqTrb)
		
		_cArquivo   := _cDir+"\INDI"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("INDI")
			Append From &_cArquivo SDF
			//Delete all for empty(INDI->INDI01)
		Endif
		
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao dos pedidos de venda                 º±±
	±±º          ³Cabecalho e Itens                                           º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
	If mv_par03 == 1
		
		//Cria Arquivo Trabalho - Cabecalho de Pedidos
		u_ArqTrb ("Cria", cArqTrb03, {{"PED01","C",008,0},;   // Cod. Cliente
												{"PED02","C",006,0},;   // Num. Pedido
												{"PED03","C",008,0},;   // Data do Pedido
												{"PED04","C",015,0},;   // Numero do Pedido de compra do cliente
												{"PED05","C",120,0},;   // Observacao para o pedido
												{"PED06","C",004,0},;   // Horario que iniciou o pedido
												{"PED07","C",004,0},;   // Horario que terminou
												{"PED08","C",001,0},;   // Identificacao da operacao 1=Venda/2=Indenizacao
												{"PED09","C",008,0},;   // Valor da indenizacao
												{"PED10","C",003,0}},;  // Codigo da lista de preco
	                           		{"PED02"}, ; //INDICE -> NUMERO DO PEDIDO
	                           		_aArqTrb)
		
		_cArquivo   := _cDir+"\PED"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("PED")
			Append From &_cArquivo SDF
			//Delete all for empty(PED->PED01)
		EndIf
		
		//Cria Arquivo Trabalho - Itens do Pedidos
		u_ArqTrb ("Cria", cArqTrb04, {{ "ITEM01","C", 06,0},;  // Numero Pedido
												{ "ITEM02","C", 06,0},;  // Codigo do Produto
												{ "ITEM03","C", 14,0},;  // Quantidade
												{ "ITEM04","C", 14,0},;  // Quantidade bonificada
												{ "ITEM05","C", 07,0},;  // Preco de venda
												{ "ITEM06","C", 04,0},;  // Percentual de desconto
												{ "ITEM07","C", 07,0},;  // Valor da substituicao tributaria
												{ "ITEM08","C", 04,0},;  // Perc. de desc sub-grupo
												{ "ITEM09","C", 04,0},;  // Perc. de desc grupo
												{ "ITEM10","C", 04,0}},;  // Perc. de desc grupo de clientes
			                           {"ITEM01"},;
			                           _aArqTrb)
		
		_cArquivo   := _cDir+"\ITEM"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("ITEM")
			Append From &_cArquivo SDF
			//Delete all for empty(ITEM->ITEM01)
		Endif
		
	EndIf
	
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das mensagens enviadas pelo PALMTOP  º±±
	±±º          ³Nao definido o que fazer com esse arquivo.                  º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
	If mv_par04 == 1
		
		//Cria Arquivo Trabalho - Mensagens
		u_ArqTrb ("Cria", cArqTrb05, {{"MENS01","C", 03,0 },;  // Identificacao do Destinatario
												{"MENS02","C", 08,0 },;  // Data da Mensagem
												{"MENS03","C", 04,0 },;  // Horario da Mensagem
												{"MENS04","C",120,0 }},;   // Texto da Mensagem
		                           	{"MENS01"}, ;
                                 	_aArqTrb)
		
		_cArquivo   := _cDir+"\MENS"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea(cArqTrb05)
			Append From &_cArquivo SDF
			//Delete all for empty(MENS->MENS01)
		Endif
		
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao dos motivos de nao atendimento e     º±±
	±±º          ³atendimentos fora do roteiro                                º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
	if mv_par05 == 1
		
		//Cria Arquivo Trabalho - Motivos Nao Atendimento
		aCampos := {}
		AADD(aCampos, { "MOTI01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "MOTI02","C", 08,0 })   // Data de Atendimento (AAAAMMDD)
		AADD(aCampos, { "MOTI03","C", 04,0 })   // Hora do Atendimento (HHMM)
		AADD(aCampos, { "MOTI04","C", 02,0 })   // Codigo do Motivo
		
		cMoti := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMoti,"MOTI",.T.,.F.)
		IndRegua("MOTI",cMoti,"MOTI01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\MOTI"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("MOTI")
			Append From &_cArquivo SDF
			Delete all for empty(MOTI->MOTI01)
		Endif
		
		//Motivos de atendimentos fora do roteiro
		aCampos := {}
		AADD(aCampos, { "ATEN01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "ATEN02","C", 08,0 })   // Data de Atendimento (AAAAMMDD)
		AADD(aCampos, { "ATEN03","C", 04,0 })   // Hora do Atendimento (HHMM)
		AADD(aCampos, { "ATEN04","C", 50,0 })   // Descricao do motivo do atendimento fora do roteiro
		
		cMotiF := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMotiF,"ATEN",.T.,.F.)
		IndRegua("ATEN",cMotiF,"ATEN01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\MOROT"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("ATEN")
			Append From &_cArquivo SDF
			Delete all for empty(ATEN->ATEN01)
		Endif
		
	EndIf
	
	
	if mv_par06 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Clientes Alterados                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CLI01","C", 01,0 })   // Tipo (C)oncorrencia, (A)lterado, (K)concorrente convertido p/kibon
		AADD(aCampos, { "CLI02","C", 08,0 })   // Codigo do cliente
		AADD(aCampos, { "CLI03","C", 40,0 })   // Nome do cliente
		AADD(aCampos, { "CLI04","C", 40,0 })   // Nome fantasia
		AADD(aCampos, { "CLI05","C", 40,0 })   // Endereco
		AADD(aCampos, { "CLI06","C", 15,0 })   // Nome do contato
		AADD(aCampos, { "CLI07","C", 20,0 })   // Bairro
		AADD(aCampos, { "CLI08","C", 20,0 })   // Cidade
		AADD(aCampos, { "CLI09","C", 02,0 })   // Estado
		AADD(aCampos, { "CLI10","C", 15,0 })   // Telefone
		AADD(aCampos, { "CLI11","C", 14,0 })   // Inscricao estadual
		AADD(aCampos, { "CLI12","C", 14,0 })   // Inscricao CNPJ
		AADD(aCampos, { "CLI13","C", 03,0 })   // Condicao de pagto
		AADD(aCampos, { "CLI14","N", 08,0 })   // Valor limite de credito
		AADD(aCampos, { "CLI15","C", 30,0 })   // Endereco de e-mail
		AADD(aCampos, { "CLI16","C", 08,0 })   // Cep
		AADD(aCampos, { "CLI17","C", 04,0 })   // Canal
		AADD(aCampos, { "CLI18","C", 15,0 })   // Telefone 2
		AADD(aCampos, { "CLI19","C", 15,0 })   // Telefone 3
		//
		AADD(aCampos, { "CLI20","C", 18,0 })   // inscricao municipal
		AADD(aCampos, { "CLI21","C", 30,0 })   // nome socio 1
		AADD(aCampos, { "CLI22","C", 14,0 })   // cpf socio 1
		AADD(aCampos, { "CLI23","C", 30,0 })   // nome socio 2
		AADD(aCampos, { "CLI24","C", 14,0 })   // cpf socio 2
		AADD(aCampos, { "CLI25","C", 30,0 })   // nome do banco
		AADD(aCampos, { "CLI26","C", 07,0 })   // numero da agencia
		AADD(aCampos, { "CLI27","C", 15,0 })   // numero da conta
		AADD(aCampos, { "CLI28","C", 03,0 })   // codigo da freq visita
		AADD(aCampos, { "CLI29","C", 03,0 })   // codigo do prazo entrega
		AADD(aCampos, { "CLI30","C", 01,0 })   // Entregue copia CNPJ (S/N)
		AADD(aCampos, { "CLI31","C", 01,0 })   // Entregue copia CPF (S/N)
		AADD(aCampos, { "CLI32","C", 01,0 })   // Entregue copia estatuto (S/N)
		AADD(aCampos, { "CLI33","C", 01,0 })   // Entregue copia contrato social (S/N)
		AADD(aCampos, { "CLI34","C", 01,0 })   // Entregue copia rg dos socios (S/N)
		AADD(aCampos, { "CLI35","C", 01,0 })   // Entregue copia declaracao firma indiv (S/N)
		AADD(aCampos, { "CLI36","C", 01,0 })   // Entregue copia comprovante resid (S/N)
		AADD(aCampos, { "CLI37","C", 01,0 })   // Entregue copia outros doctos (S/N)
		
		
		cCli := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCli,"CLI",.T.,.F.)
		IndRegua("CLI",cCli,"CLI01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\CLI"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CLI")
			Append From &_cArquivo SDF
			Delete all for empty(CLI->CLI01)
		Endif
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Clientes Novos Prospectados          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CLIN01","C", 01,0 })   // Tipo (N)Prospectado (A)lterado (P)Alteracao de Prospectado
		AADD(aCampos, { "CLIN02","C", 08,0 })   // Codigo do cliente
		AADD(aCampos, { "CLIN03","C", 40,0 })   // Nome do cliente
		AADD(aCampos, { "CLIN04","C", 40,0 })   // Nome fantasia
		AADD(aCampos, { "CLIN05","C", 40,0 })   // Endereco
		AADD(aCampos, { "CLIN06","C", 15,0 })   // Nome do contato
		AADD(aCampos, { "CLIN07","C", 20,0 })   // Bairro
		AADD(aCampos, { "CLIN08","C", 20,0 })   // Cidade
		AADD(aCampos, { "CLIN09","C", 02,0 })   // Estado
		AADD(aCampos, { "CLIN10","C", 15,0 })   // Telefone
		AADD(aCampos, { "CLIN11","C", 14,0 })   // Inscricao estadual
		AADD(aCampos, { "CLIN12","C", 14,0 })   // Inscricao CNPJ
		AADD(aCampos, { "CLIN13","C", 03,0 })   // Condicao de pagto
		AADD(aCampos, { "CLIN14","N", 08,0 })   // Valor limite de credito
		AADD(aCampos, { "CLIN15","C", 30,0 })   // Endereco de e-mail
		AADD(aCampos, { "CLIN16","C", 08,0 })   // Cep
		AADD(aCampos, { "CLIN17","C", 04,0 })   // Canal
		AADD(aCampos, { "CLIN18","C", 15,0 })   // Telefone 2
		AADD(aCampos, { "CLIN19","C", 15,0 })   // Telefone 3
		AADD(aCampos, { "CLIN20","C", 18,0 })   // Inscricao municipal
		AADD(aCampos, { "CLIN21","C", 30,0 })   // Nome socio 1
		AADD(aCampos, { "CLIN22","C", 14,0 })   // Cpf socio 1
		AADD(aCampos, { "CLIN23","C", 30,0 })   // Nome socio 2
		AADD(aCampos, { "CLIN24","C", 14,0 })   // Cpf socio 2
		AADD(aCampos, { "CLIN25","C", 30,0 })   // Nome do banco
		AADD(aCampos, { "CLIN26","C", 07,0 })   // Nome da agencia
		AADD(aCampos, { "CLIN27","C", 15,0 })   // Numero da conta
		AADD(aCampos, { "CLIN28","C", 03,0 })   // Codigo da frequencia visita
		AADD(aCampos, { "CLIN29","C", 03,0 })   // Codigo do prazo de entrega
		AADD(aCampos, { "CLIN30","C", 01,0 })   // entregue copia cnpj (S/N)
		AADD(aCampos, { "CLIN31","C", 01,0 })   // entregue copia cpf  (S/N)
		AADD(aCampos, { "CLIN32","C", 01,0 })   // entregue copia estatuto/ata (S/N)
		AADD(aCampos, { "CLIN33","C", 01,0 })   // entregue copia contrato social (S/N)
		AADD(aCampos, { "CLIN34","C", 01,0 })   // entregue copia RG dos socios (S/N)
		AADD(aCampos, { "CLIN35","C", 01,0 })   // entregue copia decl firma indiv (S/N)
		AADD(aCampos, { "CLIN36","C", 01,0 })   // entregue copia compr resid (S/N)
		AADD(aCampos, { "CLIN37","C", 30,0 })   // outros documentos entregues
		
		cCli := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCli,"CLIN",.T.,.F.)
		//IndRegua("CLIN",cCli,"CLIN01",,,"Selecionando Registros...")
		IndRegua("CLIN",cCli,"CLIN02",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\CLIN"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CLIN")
			Append From &_cArquivo SDF
			Delete all for empty(CLIN->CLIN01)
		Endif
		
	endif
	
	
	if mv_par08 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Ordem de Servico Conservadoras       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CONS01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CONS02","C", 07,0 })   // Numero do ativo fixo
		AADD(aCampos, { "CONS03","C", 08,0 })   // Data da OS
		AADD(aCampos, { "CONS04","C", 01,0 })   // As Tampas grudam
		AADD(aCampos, { "CONS05","C", 01,0 })   // Vitrine
		AADD(aCampos, { "CONS06","C", 01,0 })   // Luminoso
		AADD(aCampos, { "CONS07","C", 01,0 })   // Backlight
		AADD(aCampos, { "CONS08","C", 01,0 })   // Rodizio
		AADD(aCampos, { "CONS09","C", 01,0 })   // Moldura tampas
		AADD(aCampos, { "CONS10","C", 01,0 })   // Puxador superior da tampa
		AADD(aCampos, { "CONS11","C", 01,0 })   // Puxador inferior da tampa
		AADD(aCampos, { "CONS12","C", 01,0 })   // Barulho
		AADD(aCampos, { "CONS13","C", 01,0 })   // Gela muito
		AADD(aCampos, { "CONS14","C", 01,0 })   // Gela pouco
		AADD(aCampos, { "CONS15","C", 01,0 })   // Interruptor
		AADD(aCampos, { "CONS16","C", 01,0 })   // Cabo de forca
		AADD(aCampos, { "CONS17","C", 01,0 })   // Degelo bloqueado
		AADD(aCampos, { "CONS18","C", 01,0 })   // Gelo Cabinete
		AADD(aCampos, { "CONS19","C", 01,0 })   // Flecha
		AADD(aCampos, { "CONS20","C", 01,0 })   // Vazamento
		AADD(aCampos, { "CONS21","C", 01,0 })   // Grade motor
		AADD(aCampos, { "CONS22","C", 01,0 })   // Fechadura tampa
		AADD(aCampos, { "CONS23","C", 01,0 })   // Adesivar
		AADD(aCampos, { "CONS24","C", 01,0 })   // Revisao preventiva
		AADD(aCampos, { "CONS25","C", 01,0 })   // Esticador tampa
		AADD(aCampos, { "CONS26","C", 01,0 })   // Gaxeta
		AADD(aCampos, { "CONS27","C", 01,0 })   // Acrilico
		AADD(aCampos, { "CONS28","C", 01,0 })   // Foto
		AADD(aCampos, { "CONS29","C", 01,0 })   // Lateral backlight
		AADD(aCampos, { "CONS30","C",120,0 })   // Observacao
		AADD(aCampos, { "CONS31","C", 01,0 })   // Situacao A=Aberto, R=Realizado
		AADD(aCampos, { "CONS32","C", 06,0 })   // Numero da OS gerada
		
		cOSc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cOSc,"CONS",.T.,.F.)
		IndRegua("CONS",cOSc,"CONS01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\CONS"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CONS")
			Append From &_cArquivo SDF
			Delete all for empty(CONS->CONS01)
		Endif
		
	endif
	
	if mv_par09 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Concorrente alterado                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CLIAL01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CLIAL02","C", 08,0 })   // Codigo do Concorrente
		AADD(aCampos, { "CLIAL03","C", 08,0 })   // Codigo do Cliente novo/Concorrencia
		
		cCOc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCOc,"CLIAL",.f.,.F.)
		IndRegua("CLIAL",cCOc,"CLIAL01",,,"Selecionando Registros...")
		
		//_cArquivo   := _cDir+"\CLIAL"+Alltrim(_cVendedor)+"."+mv_par02
		_cArquivo   := _cDir+"\COCLI"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CLIAL")
			Append From &_cArquivo SDF
			Delete all for empty(CLIAL->CLIAL01)
		Endif
		                      

	   // novo cfe layout	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Concorrente x Cliente novos ou alter.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CCLIP01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CCLIP02","C", 14,0 })   // CNPJ/CPF do cliente   
		AADD(aCampos, { "CCLIP03","C", 08,0 })   // Codigo do Concorrente               
		
		cCOc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCOc,"CCLIP",.f.,.F.)
		IndRegua("CCLIP",cCOc,"CCLIP01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\CCLIP"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CCLIP")
			Append From &_cArquivo SDF
			Delete all for empty(CCLIP->CCLIP01)
		Endif
		
		
	endif                    		
	
	
	if mv_par11 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Inventario Conservadora  - Cabecalho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "INCON01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "INCON02","C",  07,0 })   // Numero do ativo fixo
		AADD(aCampos, { "INCON03","C",  08,0 })   // Data do inventario
		AADD(aCampos, { "INCON04","C", 120,0 })   // Descricao do inventario
		AADD(aCampos, { "INCON05","C",  06,0 })   // Marca da conservadora
		AADD(aCampos, { "INCON06","C",  06,0 })   // Modelo da conservadora
		AADD(aCampos, { "INCON07","C",  01,0 })   // Inconsistencia Sim ou Nao
		AADD(aCampos, { "INCON08","C",  01,0 })   // Haste Sim ou Nao
		AADD(aCampos, { "INCON09","C", 100,0 })   // Descricao da inconsistencia
		
		
		cInco := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cInco,"INCON",.f.,.F.)
		IndRegua("INCON",cInco,"INCON01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\INCON"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("INCON")
			Append From &_cArquivo SDF
			Delete all for empty(INCON->INCON01)
		Endif
		
	endif
	
	
	if mv_par12 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Inventario Conservadora - Movimento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "MOCON01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "MOCON02","C",  04,0 })   // Numero do movimentacao
		AADD(aCampos, { "MOCON03","C",  01,0 })   // Substitui
		AADD(aCampos, { "MOCON04","C",  01,0 })   // Troca
		AADD(aCampos, { "MOCON05","C",  01,0 })   // Condenada
		AADD(aCampos, { "MOCON06","C",  10,0 })   // Mecanico
		AADD(aCampos, { "MOCON07","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON08","C",  01,0 })   // Envio ao cliente
		AADD(aCampos, { "MOCON09","C",  01,0 })   // Abertura ponto virgem
		AADD(aCampos, { "MOCON10","C",  01,0 })   // Conquista cliente excl
		AADD(aCampos, { "MOCON11","C",  01,0 })   // Conquista cliente c/div
		AADD(aCampos, { "MOCON12","C",  01,0 })   // Obtencao exclusiv.
		AADD(aCampos, { "MOCON13","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON14","C",  01,0 })   // Adicao conserv.
		AADD(aCampos, { "MOCON15","C",  01,0 })   // Retirada conserv.
		AADD(aCampos, { "MOCON16","C",  01,0 })   // Reducao na quant
		AADD(aCampos, { "MOCON17","C",  01,0 })   // Retirada
		AADD(aCampos, { "MOCON18","C",  01,0 })   // Cliente encerrado
		AADD(aCampos, { "MOCON19","C",  01,0 })   // Perda de cliente
		AADD(aCampos, { "MOCON20","C",  01,0 })   // Cliente parou trabalhar
		AADD(aCampos, { "MOCON21","C",  01,0 })   // Conserv condenada
		AADD(aCampos, { "MOCON22","C",  01,0 })   // Recolhido p/n ating lit
		AADD(aCampos, { "MOCON23","C",  01,0 })   // Recolhido p/inadimpl
		AADD(aCampos, { "MOCON24","C",  01,0 })   // Melhorar equip
		AADD(aCampos, { "MOCON25","C",  01,0 })   // Transferencia
		AADD(aCampos, { "MOCON26","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON27","C",  01,0 })   // Envia S/N
		AADD(aCampos, { "MOCON28","C",  01,0 })   // Retira
		AADD(aCampos, { "MOCON29","C",  06,0 })   // Codigo da marca
		AADD(aCampos, { "MOCON30","C",  06,0 })   // Codigo do modelo
		AADD(aCampos, { "MOCON31","C",  01,0 })   // Nova ou Usada
		AADD(aCampos, { "MOCON32","C",  01,0 })   // Localizacao
		AADD(aCampos, { "MOCON33","C",  01,0 })   // Visivel
		AADD(aCampos, { "MOCON34","C",  01,0 })   // Colocar tranca/haste/ambas
		// alterado abaixo
		AADD(aCampos, { "MOCON36","C",  01,0 })   // Ativo fixo (substitui / retira)
		AADD(aCampos, { "MOCON37","C",  01,0 })   // Cliente Ciente retirada
		AADD(aCampos, { "MOCON38","C",  01,0 })   // Inativar cliente roteiro
		AADD(aCampos, { "MOCON39","C",  08,0 })   // Data prevista
		AADD(aCampos, { "MOCON40","C", 254,0 })   // Observacoes
		AADD(aCampos, { "MOCON41","C",  07,0 })   // Numero do Ativo fixo
		AADD(aCampos, { "MOCON42","C",  06,0 })   // Codigo que vai ter no siga
		
		cMoco := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMoco,"MOCON",.f.,.F.)
		IndRegua("MOCON",cMoco,"MOCON01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\MOCON"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("MOCON")
			Append From &_cArquivo SDF
			Delete all for empty(MOCON->MOCON01)
		Endif
		
	endif
	
	
	if mv_par13 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Roteiro dos vendedores               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "ROTEI01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "ROTEI02","C",  01,0 })   // dia da semana (1=Dom, 2=Seg, 3=Ter, 4=Qua,...)
		AADD(aCampos, { "ROTEI03","C",  03,0 })   // Sequencia de visita no dia
		AADD(aCampos, { "ROTEI04","C",  01,0 })   // Codigo do roteiro
		
		cRote := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cRote,"ROTEI",.f.,.F.)
		//IndRegua("ROTEI",cRote,"ROTEI01",,,"Selecionando Registros...")
		
		_cArquivo   := _cDir+"\ROTE"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("ROTEI")
			Append From &_cArquivo SDF
			Delete all for empty(ROTEI->ROTEI01)
		Endif
		
	endif
	
	
	if mv_par14 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Clientes visitados e atendidos       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "CVIAT01","C",  08,0 })   // Data do atendimento
		AADD(aCampos, { "CVIAT02","N",  03,0 })   // Total de clientes visitados
		AADD(aCampos, { "CVIAT03","N",  03,0 })   // Total de clientes atendidos
		
		cRote := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cRote,"CVIAT",.f.,.F.)
		
		_cArquivo   := _cDir+"\CVIAT"+Alltrim(_cVendedor)+"."+mv_par02
		If File(alltrim(_cArquivo))
			DbSelectArea("CVIAT")
			Append From &_cArquivo SDF
			Delete all for empty(CVIAT->CVIAT01)
		Endif
		
	endif
	
	if mv_par03 == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo Trabalho - Histórico                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCampos := {}
		AADD(aCampos, { "P01","C",06,0 })   // Num. Pedido
		AADD(aCampos, { "P02","C",06,0 })   // Cod. Cliente
		AADD(aCampos, { "P03","C",02,0 })   // Loja Cliente
		AADD(aCampos, { "P04","C",40,0 })   // Nome Cliente
		AADD(aCampos, { "P05","C",01,0 })   // Bonificacao (S/N)
		AADD(aCampos, { "P06","D",08,0 })   // Dia Visita
		AADD(aCampos, { "P07","C",05,0 })   // Hora Visita
		AADD(aCampos, { "P08","C",60,0 })   // Mensagem 1
		AADD(aCampos, { "P09","C",60,0 })   // Mensagem 2
		
		cArq := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cArq,"TMP",.F.,.F.)
		
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa a importacao dos dados gerados pelo palm (vendedor) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( {||ImportVen()} , "Processando importacao dos dados vendedores..." )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime relacao dos pedidos importados                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par03 == 1
		DbSelectArea("TMP")
		If !eof()
			Rel_Ped()
		EndIf
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime relacao das OS conservadoras importadas	              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par08==1
		dbselectarea("CONS")
		dbgotop()
		if !eof()
			U_Rel_OS()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime relacao das Indenizacoes importadas    	              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par07==1
		dbselectarea("INDP")
		dbgotop()
		if !eof()
			Rl_INDE()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime movimento das conservadoras importadas 	              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par12==1
		dbselectarea("MOCON")
		dbgotop()
		if !eof()
			Rel_MVCON()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime a relacao dos prospects importados     	              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par06==1
		dbselectarea("CLIN")
		dbgotop()
		if !eof()
			Rel_PROSP()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime clientes exclusivos da concorrencia novos, alteados, convertidos em prospectados   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par06==1
		dbselectarea("CLI")
		dbgotop()
		if !eof()
			Rel_CONCO()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime a relacao dos motivos de atendimento fora do roteiro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par05 == 1
		dbselectarea("ATEN")
		dbgotop()
		if !eof()
			Rel_FROTE()
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Imprime a relacao das inconsistencias das conservadoras       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par11 == 1 .and. _inco
		dbselectarea("INCON")
		dbgotop()
		if !eof()
			Rel_Incon()
		endif
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Deleta as tabelas temporarias                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( {||DelTabVen()}  , "Deletando tabelas temporarias ...")
	
Endif



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  07/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImportVen()

   Private cCadastro := "Contratos de Bonificação - Cadastro"
	Private cDelFunc := ".T."
	
if mv_par07 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando indenizacoes        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("INDP")
	dbgotop()
	do while !eof()
		_cPedido  := INDP->INDP02
		_cCliente := Subst(INDP->INDP01,03,06)
		_dDataped := Ctod(Right(INDP->INDP03,02)+"/"+Subst(INDP->INDP03,05,02)+"/"+Left(INDP->INDP03,04))
		
		if _cCliente == "000000"
			if !eof()
				dbskip()
				loop
			endif
		endif
		
		_tInden:=0		// total da indenizacao
		dbSelectArea("INDI")
		dbseek(_cPedido,.F.)
		do while !eof() .AND. _cPedido == INDI->INDI01
			_tInden:=_tInden + Val(INDI->INDI03)/100 * Val(INDI->INDI04)/100
			dbskip()
		enddo
		
		dbselectarea("SZB")
		dbgobottom()
		_cPrxcodi := GETSXENUM("SZB", "ZB_CODIGO")   //strzero(val(SZB->ZB_CODIGO)+1,6)
		
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cLojClie := SA1->A1_LOJA
			_cNomClie := SA1->A1_NOME
		endif
		
		dbselectarea("SZB")
		reclock("SZB",.t.)
		SZB->ZB_CODIGO  := _cPrxcodi
		SZB->ZB_CLIENTE := _cCliente
		SZB->ZB_LOJA    := _cLojClie
		SZB->ZB_NOMCLI  := _cNomClie
		SZB->ZB_DATA    := _dDataped
		SZB->ZB_LOTE    := INDP->INDP04
		SZB->ZB_OBSERV  := INDP->INDP05
		SZB->ZB_LISTA   := INDP->INDP08
		SZB->ZB_COMNF   := INDP->INDP09
		SZB->ZB_NOTA    := INDP->INDP10
		SZB->ZB_MOTIND  := INDP->INDP11
		//SZB->ZB_STATUS  := "1"    //  1-Nao lib.  2-Liberada
		SZB->ZB_SITUA  := "1"    //  1-Aguardando Impressao
		IF SZB->ZB_COMNF == "N"
			// Somente se Nota fiscal=Nao
			//SZB->ZB_STATUS  := iif(_tInden <= mv_par10 .and. SZB->ZB_MOTIND $ "006/007/008", "2", "1")   //  1-Nao lib.  2-Liberada
			SZB->ZB_SITUA  := iif(_tInden <= mv_par10 .and. SZB->ZB_MOTIND $ "006/007/008", "6", "1")   //  1-Nao lib.  2-Liberada
			//IF SZB->ZB_STATUS == "2"
			IF SZB->ZB_SITUA == "6"
				SZB->ZB_VLRLIBE := _tInden
				SZB->ZB_SALDO   := _tInden
				SZB->ZB_TIPO    := "01"
			ENDIF
		ENDIF
		SZB->ZB_TOTAL   := _tInden
		if szb -> zb_motind == "001" .or. szb -> zb_motind == "006"
			SZB->ZB_AFIXO   := INDP->INDP12 //"N.ATIVO"
		endif
		msunlock()
		
		CONFIRMSX8()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Importando itens das indenizacoes  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		_tInden:=0
		dbSelectArea("INDI")
		dbseek(_cPedido,.F.)
		do while !eof() .AND. _cPedido == INDI->INDI01
			_cProduto := INDI->INDI02
			
			dbselectarea("SB1")
			dbsetorder(1)
			dbseek(xFilial("SB1")+_cProduto)
			_cDescri:=SB1->B1_DESC
			
			//dbselectarea("DA1")
			//dbsetorder(1)
			//dbseek(xFilial("DA1")+INDP->INDP08+_cProduto)
			//_nPrUnit := DA1->DA1_PRCVEN
			
			dbselectarea("SZC")
			reclock("SZC",.t.)
			SZC->ZC_FILIAL  := xFilial("SZC")
			SZC->ZC_CODIGO  := _cPrxcodi
			SZC->ZC_CLIENTE := _cCliente
			SZC->ZC_LOJA    := _cLojClie
			SZC->ZC_PRODUTO := INDI->INDI02
			SZC->ZC_DESCRI  := _cDescri
			SZC->ZC_QUANT   := Val(INDI->INDI03)/100
			SZC->ZC_VLRUNI  := Val(INDI->INDI04)/100
			SZC->ZC_TOTAL   := Round(ZC_QUANT * ZC_VLRUNI, 2)
			msunlock()
			
			_tInden:=_tInden+SZC->ZC_TOTAL
			
			dbselectarea("INDI")
			dbskip()
			
		enddo
		
		dbselectarea("INDP")
		reclock("INDP",.F.)
		INDP->INDP13 := _cPrxcodi
		msunlock()
		
		dbskip()
		
	enddo
	
endif


if mv_par03 == 1
	
	_lErro := .f.
	aPedRej  := {}
	_xEvan   := 0
	_cContr  := ""
	_cNumSC5 := ""
	
	DbSelectArea("PED")
	ProcRegua(LastRec())
	
	//u_showtrb("PED")
	//u_showtrb("ITEM")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importacao do cabecalho pedidos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbGoTop()
	Do While !EOF()
		DbSelectArea("ITEM")
		_cPedido := PED->PED02
		DbSeek(PED->PED02,.F.)
		If Found()
			_cItens   := '00'
			_cEmissao := dDataBase
			_nQtdLT   := _nQtdDig  := _nQtdSeg  := 0.00
			_DiaVisit := Ctod(Right(PED->PED03,02)+"/"+Subst(PED->PED03,05,02)+"/"+Left(PED->PED03,04))
			_HorVisit := Left(PED->PED07,02)+":"+Right(PED->PED07,02)
			_cCliente := Subst(PED->PED01,03,06)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica dados do cliente           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+_cCliente)
			_cLojaCli := SA1->A1_LOJA
			_cNomeCli := SA1->A1_NOME
			_cTipoCli := SA1->A1_TIPO
			_cVend    := SA1->A1_VEND
			_cTabela  := SA1->A1_TABELA
			_cBanco   := SA1->A1_BCO1
			_cCondPgt := SA1->A1_COND
			_cFazCob  := SA1->A1_FAZCOB
			_nDescon  := SA1->A1_DESC
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica dados da comissao vendedor ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cComiss  := 0
			DbSelectArea("SA3")
			DbSetOrder(1)
			if DbSeek(xFilial("SA3")+_cVend)
				_cComiss  := SA3->A3_COMIS
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica acrescimo financeiro       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_Acresc  := 0.00
			DbSelectArea("SE4")
			DbSetOrder(1)
			If DbSeek(xFilial("SE4")+_cCondPgt)
				_Acresc  := SE4->E4_ACRSFIN
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as indenizacoes do cliente ³
			//³ Acumula os valores                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cQuery := "SELECT SUM(ZB_SALDO) INDENIZA "
			_cQuery += " FROM " + RetSqlName('SZB')
			_cQuery += " WHERE D_E_L_E_T_ = '' "
			_cQuery += " AND ZB_CLIENTE = '" + _cCliente + "' "
			_cQuery += " AND ZB_SALDO > 0 "
			//_cQuery += " AND ZB_STATUS = '2' "        // liberado
			_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado
			_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
			_cQuery += " AND ZB_RESERV = ' ' "        // reservado = ' '
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)
			
			_nIndeniz := 0
			If !eof()
				_nIndeniz := TMPIND->INDENIZA
			EndIf
			
			DbCloseArea()
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os numeros das indenizacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cQuery := "SELECT ZB_CODIGO CODIGO"
			_cQuery += " FROM " + RetSqlName('SZB')
			_cQuery += " WHERE D_E_L_E_T_ = '' "
			_cQuery += " AND ZB_CLIENTE = '" + _cCliente + "' "
			_cQuery += " AND ZB_SALDO > 0 "
			//_cQuery += " AND ZB_STATUS = '2' "        // liberado
			_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado
			_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)
			
			_cRet := ""
			If !eof()
				do while ! eof()
					_cRet := _cRet + TMPIND->CODIGO + "/"
					// pre-reserva a indenizacao p/nao selecionar a mesma
					dbselectarea("SZE")
					dbsetorder(1)
					if dbseek(xFilial("SZE") + tmpind -> codigo)
						reclock("SZE", .f. )
						SZE -> ZE_RESERV := "S"
						msunlock()
					endif
					dbselectarea("TMPIND")
					dbskip()
				enddo
			EndIf
			
			dbselectarea("TMPIND")
			DbCloseArea()

			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica saldo em aberto contrato bonificacao   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cQuery := "SELECT ZR_CLIENTE, ZR_CODIGO, SUM(ZR_SALDO) AS SALDO "
			_cQuery += " FROM " + RetSqlName('SZR')
			_cQuery += " WHERE D_E_L_E_T_ = '' "
			_cQuery += " AND ZR_CLIENTE = '" + _cCliente + "' "
			_cQuery += " GROUP BY ZR_CLIENTE, ZR_CODIGO "
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CTRB',.f.,.f.)
			_saldob := 0
			_cContr := ""
			if !eof()
			   _cContr := ctrb -> zr_codigo
				_saldob := ctrb -> saldo
			endif
			
			//VERIFICA SE HA SALDO EM ABERTO
			if _saldob > 0
				MsgInfo(" Contrato de bonificacao com saldo em aberto ! " +chr(13)+chr(13)+;
				" Cliente: " + _cCliente+" - "+_cNomeCli+chr(13)+chr(13)+;
				" Saldo R$ " + Str(_saldob,12,2),"Aviso" )
			endif
			
			dbselectarea("CTRB")
			DbCloseArea()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica titulos vencidos e nao pagos  ³
			//³ para depois imprimir relatorio         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_xFlag := 0
			_xCont := 0
			_xVal  := 0
			DbSelectArea("SE1")
			DbSetOrder(2)
			DbSeek(xFilial("SE1")+_cCliente+_cLojaCli)
			do While SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA == xFilial("SE1")+_cCliente+_cLojaCli .And. !Eof()
				if alltrim(SE1->E1_TIPO)=="NCC"
					dbselectarea("SE1")
					dbskip()
					loop
				endif
				
				If SE1->E1_SALDO > 0 .AND. Alltrim(SE1->E1_TIPO)=="NF"
					If SE1->E1_VENCTO < _cEmissao
						_xVal  := _xVal + SE1->E1_VALOR
						_xCont := _xCont + 1
						_xFlag := 1
					Endif
				Endif
				dbselectarea("SE1")
				DbSkip()
			enddo
			
			If _xFlag == 1
				If !MsgBox("PEDIDO: " + _cPedido + "  CLIENTE: "+_cCliente+" - "+_cNomeCli+chr(13)+chr(13)+StrZero(_xCont,3)+" TITULO(S)  VENCIDO(S)  E  NAO  PAGO(S)"+chr(13)+"VALOR TOTAL R$ "+Str(_xVal,12,2),"Libera Pedido ?","YESNO")
					AADD(aPedRej,{_cCliente,_cNomeCli,_xCont,_xVal })
					_xEvan := 1
				Endif
			Endif
			
			If _xEvan == 0
				_aAutoSC5 := {}
				_aAutoSC6 := {}
				
				_cQuery := "SELECT MAX(C5_NUM) PEDIDO "
				_cQuery += " FROM " + RetSqlName('SC5')
				_cQuery += " WHERE D_E_L_E_T_ = '' "
				_cQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "         // indenizacao na nota fiscal
				_cQuery := ChangeQuery(_cQuery)
				DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CONTSC5',.f.,.f.)
				_cNumSC5 := ""
				If !eof()
				   _cNumSC5 := Soma1(CONTSC5->PEDIDO,6)
				EndIf
				CONTSC5->(DbCloseArea())
				
				aAdd(_aAutoSC5, {'C5_NUM' 		   , _cNumSC5        , 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPO' 		, "N"				   , 	NIL})
				aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			, 	NIL})
				aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			, 	NIL})
				aAdd(_aAutoSC5, {'C5_TABELA' 	   , _cTabela			, 	NIL})
				aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVend		   	, 	NIL})
				aAdd(_aAutoSC5, {'C5_COMIS1' 	   , _cComiss			, 	NIL})
				
				//TRATAMENTO PARA A IMPORTACAO DOS PEDIDOS (CONTRATO DE BONIFICACAO)
				If !Empty(_cContr)
				   aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cContr        ,  .T.})
				EndIf
				
				aAdd(_aAutoSC5, {'C5_DESC1' 	   , _nDescon			, 	NIL})
				aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			, 	NIL})
				aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _cEmissao			, 	NIL})
				aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "R"				   , 	NIL}) //C
				//aAdd(_aAutoSC5, {'C5_TRANSP'  	, "000002"        , 	NIL})
				If _cFazCob == "S"
					aAdd(_aAutoSC5, {'C5_DESPESA' , GetMv("MV_TAXABOL"), 	NIL})
				Else
					aAdd(_aAutoSC5, {'C5_DESPESA' , 0.00 , NIL} )
				Endif
				aAdd(_aAutoSC5, {'C5_MOEDA' 	, 1					, 	NIL})
				aAdd(_aAutoSC5, {'C5_PESOL'  	, 0					,	NIL})
				aAdd(_aAutoSC5, {'C5_PBRUTO' 	, 0					,	NIL})
				aAdd(_aAutoSC5, {'C5_ACRSFIN'	, _Acresc			, 	NIL})
				aAdd(_aAutoSC5, {'C5_MENNOTA' , PED->PED05	   , 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPLIB' 	, "1"				   , 	NIL})
				aAdd(_aAutoSC5, {'C5_TPCARGA'	, "3"		   		, 	NIL})
				aAdd(_aAutoSC5, {'C5_DESCONT'	, _nIndeniz      	, 	NIL})
				aAdd(_aAutoSC5, {'C5_NUMINDE'	, _cRet          	, 	NIL})
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Importacao ITENS do pedidos de venda     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_dpromoc := .f.
				_nItens  := 0
				_nTotIte := 0
				_nTotVol := 0
				DbSelectArea("ITEM")
				Do While !EOF() .And. ITEM->ITEM01 == PED->PED02
					
					_aQuant     := Val(ITEM->ITEM03)/100
					_aQtBonif   := Val(ITEM->ITEM04)/100
					
					// Existe quantidade vendida apenas
					if _aQuant > 0  .and. _aQtBonif == 0
						_cItens := Soma1(_cItens)
						_ItemNorma(_cItens)
					endif
					
					// Existe quantidade bonificada apenas
					if _aQuant == 0 .and. _aQtBonif > 0
						_cItens := Soma1(_cItens)
						_ItemBonif(_cItens)
					endif
					
					// Existe quantidade vendida e quantidade bonificada
					if _aQuant > 0  .and. _aQtBonif > 0
						MsgInfo(" Pedido com quantidade bonificada ! " +chr(13)+chr(13)+;
						" Cliente: " + _cCliente+" - "+_cNomeCli ,"Aviso" )
						For _x:=1 to 2
							_cItens := Soma1(_cItens)
							_Item2Case(_x,_cItens)
						Next _x
					endif
					
					DbSelectArea("ITEM")
					DbSkip()
					
				EndDo

				If _dpromoc
					aAdd(_aAutoSC5, {'C5_PARTBKB' , SZ3->Z3_PARTKB , 	NIL})
					aAdd(_aAutoSC5, {'C5_PARTBDT' , SZ3->Z3_PARTDT , 	NIL})
				Endif
				
				lMsHelpAuto := .t.
				lMsErroAuto := .f.
				
				//u_showarray(_aAutoSC5)
				//u_showarray(_aAutoSC6)
				
				DbSelectArea("SC5")
				DbSetOrder(1)
				DbGoBottom()
				_cPedAnt := SC5->C5_NUM
            				
				MsExecAuto({|x,y,z|MATA410(x,y,z)},_aAutoSC5,_aAutoSC6,3)
				
				_cCodCtr := ""
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para Descontos concedidos ao cliente, ³
				//³descontos promocionais, descontos de indenizacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_ultped  := strzero(val(_cPedAnt)+1,6)
				
				DbSelectArea('SC5')
				DbSetOrder(1)
				DbGoBottom()
				_cOriginal := SC5->C5_NUM
				
				if _nIndeniz > _nTotIte
					
					msginfo("Indenizacao MAIOR que o TOTAL !", "ATENCAO, Pedido -> "+ _cOriginal )
					
					dbselectarea("SC5")
					reclock("SC5",.F.)
					SC5->C5_LIBEROK := ""
					msunlock()
					
				endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a quantidade minima de venda  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//if _nTotVol < GETMV("ML_TVOLUME")
				//   msginfo("Total de volumes inferior ao minimo!", "ATENCAO, Pedido -> "+ _cOriginal )
				//endif
				
				dbselectarea("SC5")
				dbsetorder(1)
				dbseek(xFilial("SC5")+_cOriginal) //_ultped)
				
				dbselectarea("SC6")
				dbsetorder(1)
				dbseek(xFilial("SC6")+_cOriginal) //_ultped)
				
				do while ! eof() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cOriginal   //_ultped
					
					//NAO APLICA OS DESCONTOS AOS ITENS BONIFICADOS
				   If ALLTRIM(SC6->C6_CF) != "5910"
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Desconto concedido ao CLIENTE³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if SC5->C5_DESC1 > 0
							_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)
							dbselectarea("SC6")
							reclock("SC6",.F.)
							replace SC6->C6_DESCLI with _nVDesCli
							msunlock()
						endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Desconto PROMOCIONAL concedido ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if SC6->C6_DESCONT > 0
							dbselectarea("SC6")
							reclock("SC6",.F.)
							replace SC6->C6_DESPRM with SC6->C6_VALDESC
							msunlock()
						endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Desconto de INDENIZACAO concedido  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if SC5->C5_DESCONT > 0
							dbselectarea("SC6")
							reclock("SC6",.F.)
							replace C6_DESIND With Round(SC5->C5_DESCONT/_nItens,2)
							msunlock()
						endif
               
               EndIf
					
					dbselectarea("SC6")
					dbskip()
					
				enddo
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Fim  rotina  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				DbSelectArea('SC5')
				DbSetOrder(1)
				DbGoBottom()
				
				If lMsErroAuto .and. SC5->C5_NUM == _cPedAnt
					_lErro := .t.
				EndIf
				
				Pergunte(cPerg,.f.)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Arquivo Trabalho - Historico - (p/impressao)           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("TMP")
				RecLock("TMP",.T.)
				TMP->P01 := SC5->C5_NUM  //_C5_NUM
				TMP->P02 := _cCliente
				TMP->P03 := _cLojaCli
				TMP->P04 := _cNomeCli
				TMP->P05 := PED->PED08
				TMP->P06 := _DiaVisit
				TMP->P07 := _HorVisit
				MsUnlock()
				
				//
			Endif
			
		EndIf
		
		DbSelectArea("PED")
		DbSkip()
		
		IncProc()
		
	EndDo
	
	If _lErro
		MostraErro()
	EndIf
	
endif


if mv_par04 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando mensagens   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("MENS")
	DbGoTop()
	Do WHile (!EOF())
		If Empty(MENS->MENS01)
			DbSelectArea("MENS")
			DbSkip()
		EndIf
		DbSelectArea("SZ0")
		RecLock("SZ0",.T.)
		SZ0->Z0_VEND   := MV_PAR01
		SZ0->Z0_CODIGO := MENS01
		SZ0->Z0_DATA   := Ctod(Right(MENS->MENS03,02)+"/"+Subst(MENS->MENS03,05,02)+"/"+Left(MENS->MENS03,04))
		SZ0->Z0_HORA   := SUBSTR(MENS->MENS03,1,2)+":"+SUBSTR(MENS->MENS03,3,2)+":"+"00"
		SZ0->Z0_MENS   :=	MENS->MENS04
		MsUnlock()
		DbSelectArea("MENS")
		DbSkip()
	EndDo
	
endif


if mv_par05 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando motivos de nao atendimento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("MOTI")
	DbGoTop()
	Do WHile !EOF()
		DbSelectArea("SZT")
		RecLock("SZT",.T.)
		SZT->ZT_FILIAL  := xFilial("SZT")
		SZT->ZT_VEND    := mv_par01
		SZT->ZT_CLIENTE := SubStr(MOTI->MOTI01,3,6)    //SubStr(MOTI->MOTI01,2,6)
		SZT->ZT_LOJA    := "01"
		SZT->ZT_DATA    := Ctod(Right(MOTI->MOTI02,02)+"/"+Subst(MOTI->MOTI02,05,02)+"/"+Left(MOTI->MOTI02,04))
		SZT->ZT_HORA    := Left(MOTI->MOTI03,02)+":"+Right(MOTI->MOTI03,02)
		SZT->ZT_MOTIVO  := MOTI->MOTI04
		MsUnlock()
		DbSelectArea("MOTI")
		DbSkip()
	EndDo
	
	//
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando motivos atendimento fora roteiro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("ATEN")
	dbgotop()
	do while ! eof ()
		dbselectarea("SZV")
		RecLock("SZV",.T.)
		SZV->ZV_FILIAL  := xFilial("SZV")
		SZV->ZV_VEND    := mv_par01
		SZV->ZV_CLIENTE := SubStr(ATEN->ATEN01,3,6)
		SZV->ZV_LOJA    := "01"
		SZV->ZV_DATA    := Ctod(Right(ATEN->ATEN02,02)+"/"+Subst(ATEN->ATEN02,05,02)+"/"+Left(ATEN->ATEN02,04))
		SZV->ZV_HORA    := Left(ATEN->ATEN03,02)+":"+Right(ATEN->ATEN03,02)
		SZV->ZV_DESCRMV := ATEN->ATEN04
		MsUnlock()
		dbselectarea("ATEN")
		dbskip()
	endDo
	
	
endif


if mv_par06 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Clientes exclusivos da concorrencia novos, alterados, convertidos em prospects ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	_Novo := .f.
	dbSelectArea("CLI")
	dbgotop()
	do while !eof()
		
		// Concorrencia
		_cPrxcodi := GETSXENUM("SZH", "ZH_CODIGO")
		
		if CLI->CLI01 == "C"
			               
         // cnpj da divibom
			if alltrim(CLI->CLI12) == "87831020000192"
		
				_Novo := .t.
				dbselectarea("SZH")
				DbSetOrder(2)
				If DbSeek(xFilial("SZH")+CLI->CLI03)
				   reclock("SZH",.f.)
				Else
				   reclock("SZH",.t.)
				   SZH->ZH_CODIGO  := _cPrxcodi
				EndIf
            
         else
						
				dbselectarea("SZH")
				dbsetorder(3)
				if dbseek(xFilial("SZH")+CLI->CLI12)
					_Novo := .f.
					dbselectarea("SZH")
					reclock("SZH",.f.)
				else
					_Novo := .t.
					dbselectarea("SZH")
					reclock("SZH",.t.)
					SZH->ZH_CODIGO  := _cPrxcodi
				endif
			      
         endif
 
			if !empty(CLI->CLI03)
				SZH->ZH_NOME    := CLI->CLI03
			endif
			if !empty(CLI->CLI04)
				SZH->ZH_NREDUZ  := CLI->CLI04
			endif
			if !empty(CLI->CLI05)
				SZH->ZH_END     := CLI->CLI05
			endif
			if !empty(CLI->CLI06)
				SZH->ZH_CONTATO := CLI->CLI06
			endif
			if !empty(CLI->CLI07)
				SZH->ZH_BAIRRO  := CLI->CLI07
			endif
			if !empty(CLI->CLI08)
				SZH->ZH_MUN     := CLI->CLI08
			endif
			if !empty(CLI->CLI09)
				SZH->ZH_UF      := CLI->CLI09
			endif
			if !empty(CLI->CLI10)
				SZH->ZH_TEL     := CLI->CLI10
			endif
			if !empty(CLI->CLI11)
				SZH->ZH_INSCR   := CLI->CLI11
			endif
			if !empty(CLI->CLI12)
				SZH->ZH_CGC     := CLI->CLI12
			endif
			if !empty(CLI->CLI13)
				SZH->ZH_COND    := CLI->CLI13
			endif
			if !empty(CLI->CLI15)
				SZH->ZH_EMAIL   := CLI->CLI15
			endif
			if !empty(CLI->CLI16) .and. CLI->CLI16<>"00000000"
				SZH->ZH_CEP     := CLI->CLI16
			endif
			if !empty(CLI->CLI18)
				SZH->ZH_TEL1    := CLI->CLI18
			endif
			if !empty(CLI->CLI19)
				SZH->ZH_TEL2    := CLI->CLI19
			endif
			SZH->ZH_LC      :=CLI->CLI14
			SZH->ZH_VEND    := _cVendedor
			//
			if !empty(CLI->CLI20)
				szh -> zh_inscrm  := cli->cli20
			endif
			if !empty(CLI->CLI21)
				szh -> zh_socio1  := cli->cli21
			endif
			if !empty(CLI->CLI22)
				szh -> zh_cpfsoc1 := cli->cli22
			endif
			if !empty(CLI->CLI23)
				szh -> zh_socio2  := cli->cli23
			endif
			if !empty(CLI->CLI24)
				szh -> zh_cpfsoc2 := cli->cli24
			endif
			if !empty(CLI->CLI25)
				szh -> zh_nombco  := cli->cli25
			endif
			if !empty(CLI->CLI26)
				szh -> zh_numage  := cli->cli26
			endif
			if !empty(CLI->CLI27)
				szh -> zh_numcta  := cli->cli27
			endif
			if !empty(CLI->CLI28)
				szh -> zh_frequen := right(cli->cli28, 1)
			endif
			if !empty(CLI->CLI29)
				szh -> zh_prazo   := strzero(val(cli->cli29) , 6)
			endif
			if !empty(CLI->CLI30)
				szh -> zh_cpcnpj  := cli->cli30
			endif
			if !empty(CLI->CLI31)
				szh -> zh_cpcpf   := cli->cli31
			endif
			if !empty(CLI->CLI32)
				szh -> zh_cpata   := cli->cli32
			endif
			if !empty(CLI->CLI33)
				szh -> zh_cpcontr := cli->cli33
			endif
			if !empty(CLI->CLI34)
				szh -> zh_cprg    := cli->cli34
			endif
			if !empty(CLI->CLI35)
				szh -> zh_cpind   := cli->cli35
			endif
			if !empty(CLI->CLI36)
				szh -> zh_cpres   := cli->cli36
			endif
			if !empty(CLI->CLI37)
				szh -> zh_cpoutr  := cli->cli37
			endif
			
			Msunlock("SZH")
			
			if _Novo
				CONFIRMSX8()
			endif
			
		elseif CLI->CLI01 == "A"
			
			if alltrim(CLI->CLI12) == "87831020000192"
		
				_Novo := .t.
				dbselectarea("SZH")
				DbSetOrder(2)
				If DbSeek(xFilial("SZH")+CLI->CLI03)
				   reclock("SZH",.f.)
				Else
				   reclock("SZH",.t.)
				   SZH->ZH_CODIGO  := _cPrxcodi
				EndIf
            
         else
						
				dbselectarea("SZH")
				dbsetorder(3)
				if dbseek(xFilial("SZH")+CLI->CLI12)
					_Novo := .f.
					dbselectarea("SZH")
					reclock("SZH",.f.)
				else
					_Novo := .t.
					dbselectarea("SZH")
					reclock("SZH",.t.)
					SZH->ZH_CODIGO  := _cPrxcodi
				endif
			      
         endif
			
			// Alterado
			//dbselectarea("SZH")
			//dbsetorder(3)
			//if dbseek(xFilial("SZH")+CLI->CLI12)
			//	reclock("SZH",.f.)
			//else
			//   reclock("SZH",.t.)
			//   SZH->ZH_CODIGO := GETSXENUM("SZH", "ZH_CODIGO")
			//endif
				
				if !empty(CLI->CLI03)
					SZH->ZH_NOME    := CLI->CLI03
				endif
				if !empty(CLI->CLI04)
					SZH->ZH_NREDUZ  := CLI->CLI04
				endif
				if !empty(CLI->CLI05)
					SZH->ZH_END     := CLI->CLI05
				endif
				if !empty(CLI->CLI06)
					SZH->ZH_CONTATO := CLI->CLI06
				endif
				if !empty(CLI->CLI07)
					SZH->ZH_BAIRRO  := CLI->CLI07
				endif
				if !empty(CLI->CLI08)
					SZH->ZH_MUN     := CLI->CLI08
				endif
				if !empty(CLI->CLI09)
					SZH->ZH_UF      := CLI->CLI09
				endif
				if !empty(CLI->CLI10)
					SZH->ZH_TEL     := CLI->CLI10
				endif
				if !empty(CLI->CLI11)
					SZH->ZH_INSCR   := CLI->CLI11
				endif
				if !empty(CLI->CLI12)
					SZH->ZH_CGC     := CLI->CLI12
				endif
				if !empty(CLI->CLI13)
					SZH->ZH_COND    := CLI->CLI13
				endif
				if !empty(CLI->CLI15)
					SZH->ZH_EMAIL   := CLI->CLI15
				endif
				if !empty(CLI->CLI16) .and. CLI->CLI16<>"00000000"
					SZH->ZH_CEP     := CLI->CLI16
				endif
				if !empty(CLI->CLI18)
					SZH->ZH_TEL1    := CLI->CLI18
				endif
				if !empty(CLI->CLI19)
					SZH->ZH_TEL2    := CLI->CLI19
				endif
				SZH->ZH_LC         :=CLI->CLI14
				SZH->ZH_VEND       := _cVendedor
				//
				if !empty(CLI->CLI20)
					szh -> zh_inscrm  := cli->cli20
				endif
				if !empty(CLI->CLI21)
					szh -> zh_socio1  := cli->cli21
				endif
				if !empty(CLI->CLI22)
					szh -> zh_cpfsoc1 := cli->cli22
				endif
				if !empty(CLI->CLI23)
					szh -> zh_socio2  := cli->cli23
				endif
				if !empty(CLI->CLI24)
					szh -> zh_cpfsoc2 := cli->cli24
				endif
				if !empty(CLI->CLI25)
					szh -> zh_nombco  := cli->cli25
				endif
				if !empty(CLI->CLI26)
					szh -> zh_numage  := cli->cli26
				endif
				if !empty(CLI->CLI27)
					szh -> zh_numcta  := cli->cli27
				endif
				if !empty(CLI->CLI28)
					szh -> zh_frequen := right(cli->cli28,1)
				endif
				if !empty(CLI->CLI29)
					szh -> zh_prazo   := strzero(val(cli->cli29) , 6 )
				endif
				if !empty(CLI->CLI30)
					szh -> zh_cpcnpj  := cli->cli30
				endif
				if !empty(CLI->CLI31)
					szh -> zh_cpcpf   := cli->cli31
				endif
				if !empty(CLI->CLI32)
					szh -> zh_cpata   := cli->cli32
				endif
				if !empty(CLI->CLI33)
					szh -> zh_cpcontr := cli->cli33
				endif
				if !empty(CLI->CLI34)
					szh -> zh_cprg    := cli->cli34
				endif
				if !empty(CLI->CLI35)
					szh -> zh_cpind   := cli->cli35
				endif
				if !empty(CLI->CLI36)
					szh -> zh_cpres   := cli->cli36
				endif
				if !empty(CLI->CLI37)
					szh -> zh_cpoutr  := cli->cli37
				endif
				
				Msunlock("SZH")
			
				if _Novo
					CONFIRMSX8()
				endif
			
			
		elseif CLI->CLI01 == "K"

         // cnpj da divibom nao consiste inclui registros
			if alltrim(CLI->CLI12) == "87831020000192"

      
         else 
		
				dbselectarea("SUS")
				dbsetorder(4)
				if dbseek(xFilial("SUS") + cli->cli12 )
					dbSelectArea("CLI")
					dbskip()
					loop
				endif
				dbselectarea("SUS")
				dbsetorder(1)
			
			endif
			
			// Concorrente convertido para kibon (inclui no prospect)
			_cPrxcodi := GETSXENUM("SUS", "US_COD")
			
			dbselectarea("SUS")
			reclock("SUS",.t.)
			SUS->US_COD     := _cPrxcodi
			SUS->US_LOJA    := "01"
			SUS->US_NOME    := CLI->CLI03
			SUS->US_NREDUZ  := CLI->CLI04
			SUS->US_TIPO    := "R"
			SUS->US_END     := CLI->CLI05
			SUS->US_MUN     := CLI->CLI08
			SUS->US_BAIRRO  := CLI->CLI07
			SUS->US_CEP     := CLI->CLI16
			SUS->US_EST     := CLI->CLI09
			SUS->US_TEL     := CLI->CLI10
			SUS->US_EMAIL   := CLI->CLI15
			SUS->US_CGC     := CLI->CLI12
			SUS->US_INSCR   := CLI->CLI11
			SUS->US_CONTATO := CLI->CLI06
			SUS->US_COND    := CLI->CLI13
			SUS->US_CANAL   := CLI->CLI17
			SUS->US_TEL1    := CLI->CLI18
			SUS->US_TEL2    := CLI->CLI19
			SUS->US_LC      := CLI->CLI14
			SUS->US_VEND    := mv_par01
			//
			SUS->US_INSCRM  := cli->cli20
			SUS->US_SOCIO1  := cli->cli21
			SUS->US_CPF1    := cli->cli22
			SUS->US_SOCIO2  := cli->cli23
			SUS->US_CPF2    := cli->cli24
			SUS->US_NOMBCO  := cli->cli25
			SUS->US_NUMAGE  := cli->cli26
			SUS->US_NUMCTA  := cli->cli27
			SUS->US_FREQUEN := right(clin->clin28,1)
			SUS->US_PRAZO   := strzero(val(clin->clin29), 6)
			SUS->US_CPCNPJ  := cli->cli30
			SUS->US_CPCPF   := cli->cli31
			SUS->US_CPATA   := cli->cli32
			SUS->US_CPCONTR := cli->cli33
			SUS->US_CPRG    := cli->cli34
			SUS->US_CPIND   := cli->cli35
			SUS->US_CPRES   := cli->cli36
			SUS->US_CPOUTR  := cli->cli37
			
			Msunlock()
			
			CONFIRMSX8()
			
		endif
		
		dbselectarea("CLI")
		dbskip()
		
	enddo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Clientes novos prospectados, clientes alterados ja cadastrados  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("CLIN")
	dbgotop()
	do while !eof()
		
		if CLIN->CLIN01 == "N"
			
			dbselectarea("SUS")
			dbsetorder(4)
			if dbseek(xFilial("SUS") + clin->clin12 )
				dbSelectArea("CLIN")
				dbskip()
				loop
			endif
			dbselectarea("SUS")
			dbsetorder(1)
			
			// Clientes novos (prospectados)
			_cPrxcodi := GETSXENUM("SUS", "US_COD")
			
			dbselectarea("SUS")
			reclock("SUS",.t.)
			SUS->US_COD     := _cPrxcodi
			SUS->US_LOJA    := "01"
			SUS->US_NOME    := CLIN->CLIN03
			SUS->US_NREDUZ  := CLIN->CLIN04
			SUS->US_TIPO    := "R"
			SUS->US_END     := CLIN->CLIN05
			SUS->US_MUN     := CLIN->CLIN08
			SUS->US_BAIRRO  := CLIN->CLIN07
			SUS->US_CEP     := CLIN->CLIN16
			SUS->US_EST     := CLIN->CLIN09
			SUS->US_TEL     := CLIN->CLIN10
			SUS->US_EMAIL   := CLIN->CLIN15
			SUS->US_CGC     := CLIN->CLIN12
			SUS->US_INSCR   := CLIN->CLIN11
			SUS->US_CONTATO := CLIN->CLIN06
			SUS->US_COND    := CLIN->CLIN13
			SUS->US_CANAL   := CLIN->CLIN17
			SUS->US_TEL1    := CLIN->CLIN18
			SUS->US_TEL2    := CLIN->CLIN19
			SUS->US_LC      := CLIN->CLIN14
			SUS->US_VEND    := mv_par01
			//
			SUS->US_INSCRM  := CLIN->CLIN20
			SUS->US_SOCIO1  := CLIN->CLIN21
			SUS->US_CPF1    := CLIN->CLIN22
			SUS->US_SOCIO2  := CLIN->CLIN23
			SUS->US_CPF2    := CLIN->CLIN24
			SUS->US_NOMBCO  := CLIN->CLIN25
			SUS->US_NUMAGE  := CLIN->CLIN26
			SUS->US_NUMCTA  := CLIN->CLIN27
			SUS->US_FREQUEN := RIGHT(CLIN->CLIN28,1)
			SUS->US_PRAZO   := STRZERO(VAL(CLIN->CLIN29), 6)
			SUS->US_CPCNPJ  := CLIN->CLIN30
			SUS->US_CPCPF   := CLIN->CLIN31
			SUS->US_CPATA   := CLIN->CLIN32
			SUS->US_CPCONTR := CLIN->CLIN33
			SUS->US_CPRG    := CLIN->CLIN34
			SUS->US_CPIND   := CLIN->CLIN35
			SUS->US_CPRES   := CLIN->CLIN36
			SUS->US_CPOUTR  := CLIN->CLIN37
			Msunlock()
			
			CONFIRMSX8()
			
		endif
		
		if CLIN->CLIN01 == "A"
			// Cliente Alterado
			_cCliente := Subst(CLIN->CLIN02,03,06)
			dbselectarea("SA1")
			dbsetorder(1)
			if dbseek(xFilial("SA1")+_cCliente)
				DbSelectArea("SA1")
				RecLock("SA1",.F.)
				if !empty(CLIN->CLIN04)
					SA1->A1_NREDUZ  := CLIN->CLIN04
				endif
				if !empty(CLIN->CLIN06)
					SA1->A1_CONTATO := CLIN->CLIN06
				endif
				if !empty(CLIN->CLIN07)
					SA1->A1_BAIRRO  := CLIN->CLIN07
				endif
				if !empty(CLIN->CLIN10)
					SA1->A1_TEL     := CLIN->CLIN10
				endif
				if !empty(CLIN->CLIN15)
					SA1->A1_EMAIL   := CLIN->CLIN15
				endif
				if !empty(CLIN->CLIN16)
					SA1->A1_CEP     := CLIN->CLIN16
				endif
				if !empty(CLIN->CLIN17)
					//SA1->A1_CANAL   := CLIN->CLIN17
					SA1->A1_CODCAN   := CLIN->CLIN17
				endif
				if !empty(CLIN->CLIN18)
					SA1->A1_TEL1    := CLIN->CLIN18
				endif
				if !empty(CLIN->CLIN19)
					SA1->A1_TEL2    := CLIN->CLIN19
				endif
				//
				if !empty(CLIN->CLIN20)
					SA1->A1_INSCRM  := CLIN->CLIN20
				endif
				if !empty(CLIN->CLIN21)
					SA1->A1_SOCIO1  := CLIN->CLIN21
				endif
				if !empty(CLIN->CLIN22)
					SA1->A1_CPFSOC1 := CLIN->CLIN22
				endif
				if !empty(CLIN->CLIN23)
					SA1->A1_SOCIO2  := CLIN->CLIN23
				endif
				if !empty(CLIN->CLIN24)
					SA1->A1_CPFSOC2 := CLIN->CLIN24
				endif
				if !empty(CLIN->CLIN25)
					SA1->A1_NOMBCO  := CLIN->CLIN25
				endif
				if !empty(CLIN->CLIN26)
					SA1->A1_NUMAGE  := CLIN->CLIN26
				endif
				if !empty(CLIN->CLIN27)
					SA1->A1_NUMCTA  := CLIN->CLIN27
				endif
				if !empty(CLIN->CLIN28)
					SA1->A1_FREQUEN := Right(CLIN->CLIN28,1)
					do case
						case SA1->A1_FREQUEN == "1"
							SA1->A1_DFREQUE := "SEMANAL"
						case SA1->A1_FREQUEN == "2"
							SA1->A1_DFREQUE := "BISEMANAL"
						case SA1->A1_FREQUEN == "3"
							SA1->A1_DFREQUE := "QUINZENAL 0"
						case SA1->A1_FREQUEN == "4"
							SA1->A1_DFREQUE := "QUINZENAL 1"
					endcase
				endif
				MsUnlock()
			endif
			
		endif
		
		dbselectarea("CLIN")
		dbskip()
		
	enddo
	
	
endif


if mv_par08 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importando ordens de servico conservadoras ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("CONS")
	dbgotop()
	do while !eof()
		
		// Se ja existir ordem de servico pendente para o cliente nao importa
		_cCliente := Substr(CONS->CONS01,03,06)
		dbselectarea("STJ")
		dbsetorder(16)
		if dbseek(xFilial("STJ")+_cCliente)
			if STJ->TJ_SITUACA=="P"
				dbSelectArea("CONS")
				dbskip()
				loop
			endif
		endif
		
		dbselectarea("STJ")
		dbsetorder(1)
		dbgobottom()
		_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")   //strzero(val(STJ->TJ_ORDEM)+1,6)
		dbSelectArea("CONS")
		_cAfixo   := CONS->CONS02
		_cDescri  := ""
		_cCCusto  := ""
		dbselectarea("ST9")
		dbsetorder(1)
		if dbseek(xFilial("ST9")+_cAfixo)
			_cDescri  := ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_TIPMOD,"TQR_DESMOD")) //ST9->T9_DESMOD
			_cCCusto  := ST9->T9_CCUSTO
		else
			_cAfixo := SUBSTR(_cAfixo, 2, 6) //tira o primeiro caracter
			if dbseek(xFilial("ST9")+_cAfixo)
				cDescri  := ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_TIPMOD,"TQR_DESMOD")) //ST9->T9_DESMOD
				_cCCusto  := ST9->T9_CCUSTO
			ENDIF			
		endif
		_cCliente := Substr(CONS->CONS01,03,06)
		_cNomCli  := ""
		_cLojCli  := ""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cNomCli := SA1->A1_NOME
			_cLojCli := SA1->A1_LOJA
		endif
		
		_cObserva := iif(CONS->CONS04 == 'S','As tampas grudam/nao abrem' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS05 == 'S','Lampada VEK vitrine' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS06 == 'S','Lampada VEK luminoso' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS07 == 'S','Lampada Backlight' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS08 == 'S','Rodizios' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS09 == 'S','Moldura das tampas' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS10 == 'S','Puxador Superior da Tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS11 == 'S','Puxador Inferior da Tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS12 == 'S','Barulho no equipamento' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS13 == 'S','Gela muito' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS14 == 'S','Gela pouco' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS15 == 'S','Interruptor da lampada' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS16 == 'S','Cabo de forca' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS17 == 'S','Degelo bloqueado' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS18 == 'S','Gelo no gabinete' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS19 == 'S','Flecha' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS10 == 'S','Vazamento de agua' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS21 == 'S','Grade do motor' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS22 == 'S','Fechadura das tampas' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS23 == 'S','Adesivar' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS25 == 'S','Esticador de tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS26 == 'S','Gaxeta' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS27 == 'S','Acrilico do Backlight' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS28 == 'S','Foto do Backlight' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS29 == 'S','Lateral do Backlight' + chr(13) + chr(10),'')
		_cObserva += CONS->CONS30  + chr(13) + chr(10)
		
		dbselectarea("STJ")
		recLock("STJ",.T.)
		STJ->TJ_FILIAL  := xFilial('STJ')
		STJ->TJ_TIPO    := iif(CONS->CONS24 == 'S','003','C03')
		STJ->TJ_ORDEM   := _cPrxcodi
		STJ->TJ_DTORIGI := stod(CONS->CONS03)
		STJ->TJ_CODBEM  := _cAfixo //CONS->CONS02
		STJ->TJ_CLIENTE := _cCliente
		STJ->TJ_LOJA    := _cLojCli
		STJ->TJ_CCUSTO  := _cCCusto
		STJ->TJ_SITUACA := 'L'
		STJ->TJ_TERMINO := 'N'
		//STJ->TJ_USUARIO := substr(cUsuario,7,15) //retirado pois gravava a ordem de serviço como deletada
		STJ->TJ_PRIORID := 'ZZZ'
		STJ->TJ_PLANO   := iif(CONS->CONS24 == 'S','000001','000000')
		STJ->TJ_SERVICO := GetMv(iif(CONS->CONS24 == 'S','ML_OSPREVE','ML_OSCORRE'))
		STJ->TJ_CODAREA := "500000"
		STJ->TJ_HORACO1 := "08:00"
		STJ->TJ_DTMPINI := STOD(CONS->CONS03)
		STJ->TJ_HOMPINI := "08:00"
		STJ->TJ_DTMPFIM := STOD(CONS->CONS03)
		STJ->TJ_HOMPFIM := "08:00"
		STJ->TJ_OBSERVA := _cObserva
		STJ->TJ_TIPOOS  := "B"
		STJ->TJ_SITPALM := CONS->CONS31
		msunlock()
		
		CONFIRMSX8()
		
		//
		dbselectarea("SC2")
		dbsetorder(1)
		dbgobottom()
		recLock("SC2",.T.)
		SC2->C2_FILIAL  := xFilial('STJ')
		SC2->C2_NUM     := _cPrxcodi
		SC2->C2_ITEM    := "OS"
		SC2->C2_SEQUEN  := "001"
		SC2->C2_PRODUTO := "MANUTENCAO"
		SC2->C2_LOCAL   := "01"
		SC2->C2_CC      := _cCCusto
		SC2->C2_QUANT   := 1.00
		SC2->C2_UM      := "UN"
		SC2->C2_DATPRI  := DDATABASE
		SC2->C2_DATPRF  := STOD(CONS->CONS03)
		SC2->C2_OBS     := "PLANO "+iif(CONS->CONS24 == 'S','000001','000000')
		SC2->C2_EMISSAO := DDATABASE
		SC2->C2_PRIOR   := "500"
		SC2->C2_STATUS  := "U"
		SC2->C2_DESTINA := "E"
		SC2->C2_DATAJI  := DDATABASE
		SC2->C2_DATAJF  := DDATABASE
		SC2->C2_TPOP    := "F"
		SC2->C2_SEQPAI  := "000"
		msunlock()
		
		//
		dbselectarea("CONS")
		recLock("CONS",.F.)
		CONS->CONS32 := _cPrxcodi   // grava o numero da OS para impressao
		msunlock()
		//
		
		dbskip()
	enddo
	
endif



if mv_par09 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Concorrentes alterados do cliente          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CLIAL")
	dbgotop()
	do while !eof()
		_cCliente := Substr(CLIAL->CLIAL01,03,06)
		_cConcorr := Substr(CLIAL->CLIAL02,03,06)
		_cNomconc := ""
		dbselectarea("AC3")
		dbsetorder(1)
		if dbseek(xFilial("AC3")+_cConcorr)
			_cNomConc := AC3_NOME
		endif
		//
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			reclock("SA1",.F.)
			SA1->A1_CODCONC  := _cConcorr
			SA1->A1_CONCOR   := _cNomConc
			msunlock()
		endif
		dbselectarea("CLIAL")
		dbskip()
	enddo
	

   // novo cfe layout
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Concorrentes alterados do cliente          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CCLIP")
	dbgotop()
	do while !eof()
		_cCliente := Substr(CCLIP->CCLIP01 ,03,06)
		_cConcorr := Substr(CCLIP->CCLIP03 ,03,06)
		_cNomconc := ""
		dbselectarea("AC3")
		dbsetorder(1)
		if dbseek(xFilial("AC3")+_cConcorr)
			_cNomConc := AC3_NOME
		endif
		//
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			reclock("SA1",.F.)
			SA1->A1_CODCONC  := _cConcorr
			SA1->A1_CONCOR   := _cNomConc
			msunlock()
		endif
		dbselectarea("CCLIP")
		dbskip()
	enddo
   
endif


if mv_par11 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inventario da conservadora - cabecalho     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_inco := .f.
	dbSelectArea("INCON")
	dbgotop()
	do while !eof()
		
		_cCliente := Substr(INCON->INCON01,03,06)
		_cAfixo   := INCON->INCON02
		_cData    := Ctod(Right(INCON->INCON03,02)+"/"+Subst(INCON->INCON03,05,02)+"/"+Left(INCON->INCON03,04))
		_cDescri  := INCON->INCON04
		_cCodMar  := INCON->INCON05
		_cCodMod  := INCON->INCON06
		_cHaste   := INCON->INCON08
		
		_cNomcli:=""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cNomCli := SA1->A1_NOME
		endif
		
		_cDesMod := ""
		dbselectarea("SX5")
		dbsetorder(1)
		if dbseek(xFilial("SX5") + "ZC" + _cCodMod )
			_cDesMod := sx5 -> x5_descri
		endif
		
		dbselectarea("SZJ")
		reclock("SZJ",.T.)
		SZJ->ZJ_CODCLI := _cCliente
		SZJ->ZJ_NOMCLI := _cNomCli
		SZJ->ZJ_AFIXO  := _cAfixo
		SZJ->ZJ_DATA   := _cData
		SZJ->ZJ_DESCRI := _cDescri
		SZJ->ZJ_CODMAR := _cCodMar
		SZJ->ZJ_DESMAR := posicione("ST7",1,xFilial("ST7")+_cCodMar,"T7_NOME")
		SZJ->ZJ_MODKIB := _cCodMod
		SZJ->ZJ_DESKIB := _cDesMod
		msunlock()
		
		dbselectarea("ST9")
		dbsetorder(1)
		if dbseek(xFilial("ST9") + _cAfixo )
			If szj -> zj_codmar <> st9 -> t9_fabrica
				_inco :=.t.
				dbSelectArea("INCON")
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with "MARCA NAO CONFERE COM CADASTRO, "
				msunlock()
			Endif
			If szj -> zj_modkib <> st9 -> t9_codmod
				_inco := .t.
				dbSelectArea("INCON")
				_cIncon := alltrim(INCON09)
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with _cIncon + "MODELO NAO CONFERE COM CADASTRO, "
				msunlock()
			Endif
			If szj -> zj_codcli <> st9 -> t9_cliente
				_inco := .t.
				dbSelectArea("INCON")
				_cIncon := alltrim(INCON09)
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with _cIncon + "CLIENTE NAO CONFERE COM CADASTRO " + iif(empty(incon04),", CONSERVADORA ENCONTRADA NO CLIENTE", "" )
				msunlock()
			Endif
			// grava informacoes no ST9, data ultimo inventario e vendedor que fez o inventario
			dbselectarea("ST9")
			reclock("ST9",.F.)
			st9 -> t9_ultinv := _cData
			st9 -> t9_veninv := Alltrim(_cVendedor)
			st9 -> t9_haste  := _cHaste
			msunlock()
		endif
		
		// faz tratamento de obrigatoriedade para o inventario do cliente
		dbselectarea("SA3")
		dbsetorder(1)
		dbseek(xFilial("SA3")+alltrim(_cVendedor))
		
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1") + _cCliente)
			if szj -> zj_data >= sa3 -> a3_dtinii .and. szj -> zj_data <= sa3 -> a3_dtfini
				// se a data da importacao estiver entre a data do periodo de inventario, obrigatorio = N
				reclock("SA1",.f.)
				sa1 -> a1_obrinve := "N"
				msunlock()
			endif
		endif
		
		dbselectarea("INCON")
		dbskip()
		
	enddo
	
endif


if mv_par12 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inventario da conservadora - itens         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("MOCON")
	dbgotop()
	do while !eof()
		
		_cPrxcodi := GETSXENUM("SZK", "ZK_NUMERO")
		
		_cCliente := Substr(MOCON->MOCON01,03,06)
		_cSub     := MOCON->MOCON03
		_cTro     := MOCON->MOCON04
		_cRef     := MOCON->MOCON05
		_cMec     := MOCON->MOCON06
		_cOu1     := MOCON->MOCON07
		_cIni     := MOCON->MOCON08
		_cAbe     := MOCON->MOCON09
		_cCon     := MOCON->MOCON10
		_cDiv     := MOCON->MOCON11
		_cExc     := MOCON->MOCON12
		_cOu2     := MOCON->MOCON13
		_cAdi     := MOCON->MOCON14
		_cRet     := MOCON->MOCON15
		_cRed     := MOCON->MOCON16
		_cRto     := MOCON->MOCON17
		_cEnc     := MOCON->MOCON18
		_cPer     := MOCON->MOCON19
		_cPar     := MOCON->MOCON20
		_cDen     := MOCON->MOCON21
		_cLit     := MOCON->MOCON22
		_cIna     := MOCON->MOCON23
		_cMel     := MOCON->MOCON24
		_cTra     := MOCON->MOCON25
		_cOu3     := MOCON->MOCON26
		_cEnvia   := MOCON->MOCON27
		_cRetira  := MOCON->MOCON28
		_cCodMar  := MOCON->MOCON29
		_cCodMod  := MOCON->MOCON30
		_cNu      := MOCON->MOCON31
		_cLoc     := MOCON->MOCON32
		_cVis     := MOCON->MOCON33
		_cCol     := MOCON->MOCON34
		// alteracoes
		_cAtfixo  := MOCON->MOCON36
		_cCie     := MOCON->MOCON37
		_cInaT    := MOCON->MOCON38
		_cPre     := Ctod(Right(MOCON->MOCON39,02)+"/"+Subst(MOCON->MOCON39,05,02)+"/"+Left(MOCON->MOCON39,04))
		_cObs     := MOCON->MOCON40
		_cNumAtf  := MOCON->MOCON41
		
		_cNomcli:=""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cNomCli := SA1->A1_NOME
		endif
		
		dbselectarea("SZK")
		reclock("SZK",.T.)
		SZK->ZK_CODCLI := _cCliente
		SZK->ZK_NOMCLI := _cNomCli
		SZK->ZK_NUMERO := _cPrxCodi
		SZK->ZK_SUB    := _cSub
		SZK->ZK_TRO    := _cTro
		SZK->ZK_REF    := _cRef
		SZK->ZK_MEC    := _cMec
		SZK->ZK_OUT    := _cOu1
		SZK->ZK_INI    := _cIni
		SZK->ZK_ABE    := _cAbe
		SZK->ZK_CON    := _cCon
		SZK->ZK_DIV    := _cDiv
		SZK->ZK_EXC    := _cExc
		SZK->ZK_OU2    := _cOu2
		SZK->ZK_ADI    := _cAdi
		SZK->ZK_RET    := _cRet
		SZK->ZK_RED    := _cRed
		SZK->ZK_RTO    := _cRto
		SZK->ZK_ENC    := _cEnc
		SZK->ZK_PER    := _cPer
		SZK->ZK_PAR    := _cPar
		SZK->ZK_DEN    := _cDen
		SZK->ZK_LIT    := _cLit
		SZK->ZK_INA    := _cIna
		SZK->ZK_MEL    := _cMel
		SZK->ZK_TRA    := _cTra
		SZK->ZK_OU3    := _cOu3
		SZK->ZK_ENVIA  := _cEnvia
		SZK->ZK_RETIRA := _cRetira
		SZK->ZK_CODMAR := _cCodMar
		SZK->ZK_DESMAR := posicione("ST7",1,XFILIAL("ST7")+_cCodMar,"T7_NOME")
		SZK->ZK_CODMOD := _cCodMod
		SZK->ZK_DESMOD := posicione("SX5",1,XFILIAL("SX5")+"ZC"+_cCodMod,"X5_DESCRI")
		SZK->ZK_NU     := _cNu
		SZK->ZK_LOC    := _cLoc
		SZK->ZK_VIS    := _cVis
		SZK->ZK_COL    := _cCol
		SZK->ZK_ATFIXO := _cAtfixo
		SZK->ZK_CIE    := _cCie
		SZK->ZK_INAT   := _cInaT
		SZK->ZK_PRE    := _cPre
		SZK->ZK_OBS    := _cObs
		SZK->ZK_NUMATF := _cNumAtf
		SZK->ZK_DTIMP  := ddatabase
		msunlock()
		
		CONFIRMSX8()
		
		dbselectarea("MOCON")
		reclock("MOCON" , .f.)
		MOCON42 := _cPrxCodi
		msunlock()
		
		dbskip()
		
	enddo
	
endif


if mv_par13 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Roteiro dos vendedodores                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_deleta := 1
	dbSelectArea("ROTEI")
	dbgotop()
	do while ! eof()
		_cCliente := substr(ROTEI01,3,6)     // Codigo do cliente
		_cDiaSema := ROTEI02                 // dia da semana (1=Dom, 2=Seg, 3=Ter, 4=Qua,...)
		_cSequenc := ROTEI03                 // sequencia de visita
		_cCodRote := ROTEI04                 // codigo do roteiro 0,1,2,3
		_dia      := ""
		
		do case
			case _cDiaSema == "2"    // seg
				if _cCodRote == "0"
					_dia := "0"
				elseIF _cCodRote == "1"
					_dia := "5"
				elseIF _cCodrote == "2"
					_dia := "A"
				elseIF _cCodrote == "3"
					_dia := "F"
				endif
				
			case _cDiaSema == "3"    // ter
				if _cCodRote == "0"
					_dia := "1"
				elseIF _cCodRote == "1"
					_dia := "6"
				elseIF _cCodrote == "2"
					_dia := "B"
				elseIF _cCodrote == "3"
					_dia := "G"
				endif
				
				
			case _cDiaSema == "4"    // qua
				if _cCodRote == "0"
					_dia := "2"
				elseIF _cCodRote == "1"
					_dia := "7"
				elseIF _cCodrote == "2"
					_dia := "C"
				elseIF _cCodrote == "3"
					_dia := "H"
				endif
				
				
			case _cDiaSema == "5"    // qui
				if _cCodRote == "0"
					_dia := "3"
				elseIF _cCodRote == "1"
					_dia := "8"
				elseIF _cCodrote == "2"
					_dia := "D"
				elseIF _cCodrote == "3"
					_dia := "I"
				endif
				
				
			case _cDiaSema == "6"    // sex
				if _cCodRote == "0"
					_dia := "4"
				elseIF _cCodRote == "1"
					_dia := "9"
				elseIF _cCodrote == "2"
					_dia := "E"
				elseIF _cCodrote == "3"
					_dia := "J"
				endif
				
				
		endcase
		
		if _deleta == 1
			// deleta o roteiro atual
			dbselectarea("DA7")
			dbsetorder(1)
			dbseek(xFilial("DA7") + alltrim(mv_par01) + _dia )
			do while ! eof () .and. xFilial("DA7") + trim(alltrim(mv_par01) + _dia) == DA7_FILIAL+trim(DA7_PERCUR)
				reclock("DA7",.f.)
				dbdelete()
				msunlock()
				dbskip()
			enddo
			_deleta := 2
		endif
		
		
		// cria nova sequencia do roteiro enviada pelo vendedor
		dbselectarea("DA7")
		reclock("DA7",.t.)
		DA7->DA7_FILIAL := xFilial("DA7")
		DA7->DA7_PERCUR := trim(alltrim(mv_par01) + _dia)
		DA7->DA7_ROTA   := trim(alltrim(mv_par01) + _dia)
		DA7->DA7_SEQUEN := strzero( val(_cSequenc) , 6)
		DA7->DA7_CLIENT := _cCliente
		DA7->DA7_LOJA   := "01"
		msunlock()
		
		dbSelectArea("ROTEI")
		dbskip()
		
	enddo
	
endif



if mv_par14 == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Importacao do clientes visitados e atendidos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CVIAT")
	dbgotop()
	do while ! eof ()
		
		_data := Ctod(Right(CVIAT->CVIAT01,02)+"/"+Subst(CVIAT->CVIAT01,05,02)+"/"+Left(CVIAT->CVIAT01,04))
		dbselectarea("SZX")
		dbsetorder(1)
		if dbseek(xFilial("SZX") + _cVendedor + dtos(_data) )
			reclock("SZX", .f. )
		else
			reclock("SZX", .t. )
		endif
		szx -> zx_filial := xFilial("SZX")
		szx -> zx_vend   := _cVendedor
		szx -> zx_data   := _data
		szx -> zx_clivis := szx -> zx_clivis + CVIAT->CVIAT02
		szx -> zx_cliate := szx -> zx_cliate + CVIAT->CVIAT03
		msunlock()
		
		dbSelectArea("CVIAT")
		dbskip()
		
	enddo
	
endif



msginfo("I m p o r t a ç ã o   C o n c l u i d a !!!" ,"Aviso")



Return .T.

//------------------------------------------------------------------------------------------------
// Chamada de funcoes 
//------------------------------------------------------------------------------------------------

//---------------------
Static Function Rel_Ped
//---------------------

cString :="TMP"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="pedidos gerados pelo PALMTOP"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Pedidos PalmTop"
wnrel   :="REL_PED"
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return



//---------------------
Static Function RptDetail()
//---------------------

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1
_nCli := 0

li := 60
DbSelectArea("TMP")
DbGoTop()

Do While !Eof()
	If li>55
		li := 2
		@ li, 000 PSAY Replicate("*",80)
		li := li + 1
		@ li, 000 PSAY "* PEDIDO  C L I E N T E"+Space(56)+"*"
		li := li + 1
		@ li, 000 PSAY Replicate("*",80)
		li := li + 1
		@ li, 002 PSAY "R O T A :  " + mv_par01
		li := li + 2
	Endif
	
	If !Empty(TMP->P01 )
		@ li, 002 PSAY TMP->P01
		@ li, 010 PSAY TMP->P02
		@ li, 017 PSAY TMP->P03
		@ li, 020 PSAY Substr(TMP->P04,1,39)
		@ Li, 061 Psay Left(Posicione("SA1",1,xFilial("SA1")+TMP->P02+TMP->P03,"A1_MUN"),15)
		@ li, 078 psay TMP->P06
	Else
		If !Empty(TMP->P02)
			LI := LI + 1
			@ li, 001 PSAY TMP->P02
			@ li, 008 PSAY TMP->P08
		EndIf
		If !Empty(TMP->P09)
			LI := LI + 1
			@ li, 008 PSAY TMP->P09
		EndIf
	EndIf
	li := li + 1
	
	_nCli := _nCli + 1
	
	DbSelectArea("TMP")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

nInit := 1

If Len(aPedRej) > 0
	li := li + 1
	@ li,000 pSay "Pedidos recusados por motivo de pagamento "
	li := li + 1
	For nInit := 1  to Len(aPedRej)
		@ li, 010 PSAY aPedRej[nInit][1]
		@ li, 017 PSAY aPedRej[nInit][2]
		@ li, 040 PSAY aPedRej[nInit][3] Picture "@E 999,999"
		@ li, 050 PSAY aPedRej[nInit][4] Picture "@E 999,999,999.99"
		li := li + 1
	Next
Endif
li++
@ li, 000 psay "Total de pedidos ---------------> " + transform(_nCli , "@E 99999" )


li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)





//---------------------
User Function Rel_OS
//---------------------

cString :="CONS"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="ordens de servico para conservadoras gerados pelo PALMTOP"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Ordens de Servico PalmTop"
wnrel   :="REL_OS"
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail1()})
Return



//--------------------------
Static Function RptDetail1()
//--------------------------

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("CONS")
DbGoTop()

Do While !Eof()
	
	If li>55
		li := 2
		@ li, 000 PSAY Replicate("*",82)
		li := li + 1
		@ li, 000 PSAY "* ORD SERVICO   CLIENTE      NOME DO CLIENTE                    DATA ABERTURA OS *"
		li := li + 1
		@ li, 000 PSAY Replicate("*",82)
		li := li + 2
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+Substr(CONS->CONS01,03,06))
	_cNomcli := SA1->A1_NOME
	
	@ li, 003 PSAY CONS->CONS32
	@ li, 016 PSAY Substr(CONS->CONS01,03,06)
	@ li, 029 PSAY left(_cNomCli,35)
	@ li, 069 PSAY Ctod(Right(CONS->CONS03,02)+"/"+Subst(CONS->CONS03,05,02)+"/"+Left(CONS->CONS03,04))
	li:=li+1
	
	_cObserva := iif(CONS->CONS04 == 'S','As tampas grudam/nao abrem  |' ,'')
	_cObserva += iif(CONS->CONS05 == 'S','Lampada VEK vitrine  |' ,'')
	_cObserva += iif(CONS->CONS06 == 'S','Lampada VEK luminoso  |' ,'')
	_cObserva += iif(CONS->CONS07 == 'S','Lampada Backlight  |' ,'')
	_cObserva += iif(CONS->CONS08 == 'S','Rodizios  |' ,'')
	_cObserva += iif(CONS->CONS09 == 'S','Moldura das tampas  |' ,'')
	_cObserva += iif(CONS->CONS10 == 'S','Puxador Superior da Tampa  |' ,'')
	_cObserva += iif(CONS->CONS11 == 'S','Puxador Inferior da Tampa  |' ,'')
	_cObserva += iif(CONS->CONS12 == 'S','Barulho no equipamento  |' ,'')
	_cObserva += iif(CONS->CONS13 == 'S','Gela muito  |' ,'')
	_cObserva += iif(CONS->CONS14 == 'S','Gela pouco  |' ,'')
	_cObserva += iif(CONS->CONS15 == 'S','Interruptor da lampada  |' ,'')
	_cObserva += iif(CONS->CONS16 == 'S','Cabo de forca  |' ,'')
	_cObserva += iif(CONS->CONS17 == 'S','Degelo bloqueado  |' ,'')
	_cObserva += iif(CONS->CONS18 == 'S','Gelo no gabinete  |' ,'')
	_cObserva += iif(CONS->CONS19 == 'S','Flecha  |' ,'')
	_cObserva += iif(CONS->CONS10 == 'S','Vazamento de agua  |' ,'')
	_cObserva += iif(CONS->CONS21 == 'S','Grade do motor  |' ,'')
	_cObserva += iif(CONS->CONS22 == 'S','Fechadura das tampas  |' ,'')
	_cObserva += iif(CONS->CONS23 == 'S','Adesivar  |' ,'')
	_cObserva += iif(CONS->CONS25 == 'S','Esticador de tampa  |' ,'')
	_cObserva += iif(CONS->CONS26 == 'S','Gaxeta  |' ,'')
	_cObserva += iif(CONS->CONS27 == 'S','Acrilico do Backlight  |' ,'')
	_cObserva += iif(CONS->CONS28 == 'S','Foto do Backlight  |' ,'')
	_cObserva += iif(CONS->CONS29 == 'S','Lateral do Backlight  |' ,'')
	_cObserva += CONS->CONS30  + chr(13) + chr(10)
	
	@ li, 003 psay "Problemas: " + _cObserva
	li++
	
	DbSelectArea("CONS")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  07/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rl_INDE()

cString :="INDP"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="indenizacoes importadas do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Indenizacoes a pagar"
wnrel   :="REL_IND"
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDtInd()})
Return



//------------------------
Static Function RptDtInd()
//------------------------

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("INDP")
DbGoTop()

Do While !Eof()
	
	If li>55
	   
	   @ 001, 000 PSAY Chr(27)+"0"                    // 1/8 Matricial ( 1/6 = chr(27)+"2"
		@ 001, 000 PSAY Chr(15)                        // Compressao de Impressao
		
		li := 2
		@ li, 000 PSAY Replicate("*",92)
		li := li + 1
		@ li, 000 PSAY "* COD INDENIZ   CLIENTE      NOME DO CLIENTE                    DATA PEDIDO MOTIVO               *"
		li := li + 1
		@ li, 000 PSAY Replicate("*",92)
		li := li + 2
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+Substr(INDP->INDP01,03,06))
	_cNomcli := SA1->A1_NOME
	
	@ li, 003 PSAY INDP->INDP13
	@ li, 016 PSAY Substr(INDP->INDP01,03,06)
	@ li, 029 PSAY left(_cNomCli,35)
	@ li, 069 PSAY Ctod(Right(INDP->INDP03,02)+"/"+Subst(INDP->INDP03,05,02)+"/"+Left(INDP->INDP03,04))
	@ li, 081 PSAY ALLTRIM(fBuscaCpo("SZ4",1,xFilial("SZ4")+INDP->INDP11,"Z4_DESCRI"))
	li:=li+1
	
	DbSelectArea("INDP")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)





//------------------------
Static Function Rel_MVCON()
//------------------------

cString :="MOCON"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="movimentacoes das conservadoras importadas do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Movimentacoes das conservadoras"
wnrel   :="REL_MVCON"
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvCon()})

Return



//---------------------
Static Function RptMvCon()
//---------------------

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("MOCON")
DbGoTop()

Do While !Eof()
	
	If li>55
	   
	   @ 001, 000 PSAY Chr(27)+"0"                    // 1/8 Matricial ( 1/6 = chr(27)+"2"
		@ 001, 000 PSAY Chr(15)                        // Compressao de Impressao
		
		li := 2
		@ li, 000 PSAY "- MOVIMENTACAO DAS CONSERVADORAS -"
		li := li + 1
		@ li, 000 PSAY Replicate("*",92)
		li := li + 1
		@ li, 000 PSAY "* CLIENTE      NOME DO CLIENTE                                   NUMERO    DATA IMPORTACAO *"
		li := li + 1
		@ li, 000 PSAY Replicate("*",92)
		li := li + 2
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+Substr(MOCON->MOCON01,03,06))
	_cNomcli := SA1->A1_NOME
	
	@ li, 003 PSAY Substr(MOCON->MOCON01,03,06)
	@ li, 015 PSAY left(_cNomCli,40)
	@ li, 067 PSAY MOCON->MOCON42
	@ li, 079 PSAY DDATABASE
	li:=li+1
	
	DbSelectArea("MOCON")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao da relacao de prospects importados                º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rel_PROSP()

cString :="CLIN"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="prospects importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Prospects"
wnrel   :="REL_PROSP"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvPros()})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptMvPros()

SetRegua(LastRec())

tamanho:= "M"
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

cabec1 := "*   RAZAO SOCIAL DO PROSPECT                            CNPJ                    INSCRICAO              DT.IMPORT. *               "
cabec2 := ""

li := 60
DbSelectArea("CLIN")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 000 PSAY "("+CLIN->CLIN01+") " + "("+SUBSTR(CLIN->CLIN02,3,6)+") " + CLIN->CLIN03
	@ li, 054 PSAY CLIN->CLIN12
	@ li, 078 PSAY CLIN->CLIN11
	@ li, 102 PSAY DDATABASE
	li:=li+1
	
	DbSelectArea("CLIN")
	DbSkip()
	
Enddo

li++
@ li, 000 psay " Legenda "
li++
@ li, 000 psay " (N) Prospectado  "
li++
@ li, 000 psay " (A) Cliente Alterado ja cadastrado"
li++
@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

DbSelectArea("CLIN")
USE

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rel_CONCO()

cString :="CLI"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="clientes exclusivos da concorrencia, alteados, convertidos importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Exclus Concorrencia, Alterados ou Convertidos"
wnrel   :="REL_CONCO"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvCONC()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptMvCONC()

SetRegua(LastRec())

tamanho:= "P"
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

cabec1 := "* RAZAO SOCIAL                                                                      *"
cabec2 := ""

li := 60
DbSelectArea("CLI")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 001 PSAY CLI->CLI01
	@ li, 003 psay CLI->CLI03
	li:=li+1
	
	DbSelectArea("CLI")
	DbSkip()
	
Enddo

li++
@ li, 000 psay " Legenda "
li++
@ li, 000 psay " (C) Concorrencia "
li++
@ li, 000 psay " (A) Alterado"
li++
@ li, 000 psay " (K) Concorrente convertido para Kibon"
li++

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptFRote()

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "* CODIGO  NOME DO CLIENTE                  MOTIVO DO NAO ATENDIMENTO"
cabec2 := ""

li := 60
DbSelectArea("ATEN")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 002 PSAY SubStr(ATEN->ATEN01,3,6)
	@ li, 010 PSAY LEFT(posicione("SA1",1,xFilial("SA1") + SubStr(ATEN->ATEN01,3,6), "A1_NOME" ) , 30 )
	@ li, 042 PSAY LEFT(ATEN->ATEN04 , 38)
	li:=li+1
	@ li, 011 psay LEFT(posicione("SA1",1,xFilial("SA1") + SubStr(ATEN->ATEN01,3,6), "A1_MUN" ) , 30 )
	li:=li+1
	
	DbSelectArea("ATEN")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptFProd()

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "CODIGO     DESCRICAO DO PRODUTO              QPALM    QEST     QPC  QVEN    QTNF"
cabec2 := "Periodo p/nf de venda: " + SUBSTR(DTOS(_D1),7,2) + "/" + SUBSTR(DTOS(_D1),5,2) + "/" + SUBSTR(DTOS(_D1),3,2) +;
                        " ate "  + SUBSTR(DTOS(_D2),7,2) + "/" + SUBSTR(DTOS(_D2),5,2) + "/" + SUBSTR(DTOS(_D2),3,2) 
li := 60
DbSelectArea("_TRB")
DbGoTop()
Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 000 psay _trb -> trb_codpro   picture "@!"
	@ li, 012 PSAY substr(_trb -> trb_descri,1,28)   picture "@!"
	@ li, 041 PSAY _trb -> trb_qtdisp   picture "@E 999,999.99"
	@ li, 052 PSAY _trb -> trb_qest   picture "@E 999,999"
	@ li, 060 PSAY _trb -> trb_qpedc   picture "@E 999,999"
	@ li, 067 PSAY _trb -> trb_qvend   picture "@E 99,999"
	@ li, 073 PSAY _trb -> trb_qnota   picture "@E 9999,999"
	li++
	
	DbSelectArea("_TRB")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()


Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptFCons()

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "SIT  CODIGO  NOME DO CLIENTE              ATIVO     MARCA      MODELO                            "
cabec2 := ""

li := 60
dbselectarea("INCON")
dbgotop()

do while ! eof()
	
	if li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	
	_cDesMod := ""
	dbselectarea("SX5")
	dbsetorder(1)
	if dbseek(xFilial("SX5") + "ZC" + incon -> incon06 )
		_cDesMod := sx5 -> x5_descri
	endif
	dbselectarea("INCON")
	
	if incon -> incon07 == "S"
		@ li, 000 psay "ERR"
	else
		@ li, 000 psay "OK"
	endif
	
	@ li, 005 psay substr(incon -> incon01,3,6)
	@ li, 013 psay left(posicione("SA1",1,xFilial("SA1")+Substr(INCON->INCON01,03,06), "A1_NOME"),25)
	@ li, 042 psay incon -> incon02
	@ li, 052 psay left( posicione("ST7",1,xFilial("ST7") + incon -> incon05, "T7_NOME") , 10 )
	@ li, 064 psay _cDesMod
	if incon -> incon07 == "S"
		li++
		@ li, 005 psay "INCONSISTENCIA(S): " + incon -> incon09
		if ! empty( incon -> incon04 )
			li++
			@ li, 005 psay "OBSERVACAO GERAL : " + left( incon -> incon04, 100)
		endif
	endif
	
	li:=li+1
	
	dbselectarea("INCON")
	dbskip()
	
enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rel_FROTE

cString :="ATEN"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="atendimentos fora do roteiro importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Atendimentos fora do roteiro"
wnrel   :="REL_FROTE"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFRote()})

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rel_INCON
//---------------------

cString :="INCON"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="inconsistencias das conservadoras importadas do palm"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Inconsistencias das Conservadoras - "+"Rota: "+alltrim(_cVendedor)
wnrel   :="REL_INCON"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFCons()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Rel_FPROD()

cString :="_TRB"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="produtos gerados para cada vendedor"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RELPRD",Len(SX1->X1_GRUPO))
titulo  :="Produtos Gerados p/ Vendedor "+_cVendedor
wnrel   :="Rel_fprod"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFProd()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelTabVen()

if mv_par03==1
	ProcRegua(5)
	DbSelectArea("PED")
	DbCloseArea()
	Ferase(cPed+".DBF")
	Ferase(cPed+".IDX")
	IncProc()
	
	DbSelectArea("ITEM")
	DbCloseArea()
	Ferase(cItem+".DBF")
	Ferase(cItem+".IDX")
	IncProc()
	
	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArq+".DBF")
	IncProc()
	
endif

if mv_par04==1
	DbSelectArea("MENS")
	DbCloseArea()
	Ferase(cMens+".DBF")
	Ferase(cMens+".IDX")
	IncProc()
endif

if mv_par05==1
	DbSelectArea("MOTI")
	DbCloseArea()
	Ferase(cMoti+".DBF")
	Ferase(cMoti+".IDX")
	IncProc()
	
	DbSelectArea("ATEN")
	DbCloseArea()
	Ferase(cMotiF+".DBF")
	Ferase(cMotiF+".IDX")
	IncProc()
	
endif

if mv_par06==1
	DbSelectArea("CLI")
	DbCloseArea()
	Ferase(cCli+".DBF")
	Ferase(cCli+".IDX")
	IncProc()
endif

if mv_par07==1
	DbSelectArea("INDP")
	DbCloseArea()
	Ferase(cIndP+".DBF")
	Ferase(cIndP+".IDX")
	IncProc()
	
	DbSelectArea("INDI")
	DbCloseArea()
	Ferase(cIndC+".DBF")
	Ferase(cIndC+".IDX")
	IncProc()
endif

if mv_par08==1
	DbSelectArea("CONS")
	DbCloseArea()
	Ferase(cOSc+".DBF")
	Ferase(cOSc+".IDX")
	IncProc()
endif

if mv_par09==1
	DbSelectArea("CLIAL")
	DbCloseArea()
	Ferase(cCoc+".DBF")
	Ferase(cCoc+".IDX")
	IncProc()
   // 
	DbSelectArea("CCLIP")
	DbCloseArea()
	Ferase(cCoc+".DBF")
	Ferase(cCoc+".IDX")
	IncProc()
endif

if mv_par11==1
	DbSelectArea("INCON")
	DbCloseArea()
	Ferase(cInco+".DBF")
	Ferase(cInco+".IDX")
	IncProc()
endif

if mv_par12==1
	DbSelectArea("MOCON")
	DbCloseArea()
	Ferase(cMoco+".DBF")
	Ferase(cMoco+".IDX")
	IncProc()
endif

if mv_par13==1
	DbSelectArea("ROTEI")
	DbCloseArea()
	Ferase(cRote+".DBF")
	//Ferase(cRote+".IDX")
	IncProc()
endif

return


//------------------------------------------------------------ Funcoes Importacao Dados

static function _bonifica(_param1, _param2)

_sit    := "L"
dbselectarea("SZZ")
dbsetorder(2)
dbseek(xFilial("SZZ") + _param1 + _param2 )
do while ! eof () .and. xFilial("SZZ") + _param1 + _param2 == zz_filial + zz_cliente + zz_loja
	if month(ddatabase) == month(zz_dtbonif) .and. year(ddatabase) == year(zz_dtbonif)
		_sit := "B"
	endif
	dbselectarea("SZZ")
	dbskip()
enddo

dbselectarea("TEM")

return(_sit)




//----------------------------------------
// Item de venda normal do pedido de venda
static function _ItemNorma (_cItens)


_cProduto := ITEM->ITEM02
_nQuant   := Val(ITEM->ITEM03)/100
_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant
_nQtdDisp := 0
_nQtdLib  := 0
_cCodAlm  := "01"
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
_cNomProd := SB1->B1_DESC
_cTES     := SB1->B1_TS
_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM

If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV )
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV )
else
	_nQtdSeg := 0		
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg

//Verifica dados do tes
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial('SF4')+_cTES)
_cCf := SF4->F4_CF

//Verifica preco unitario na tabela preco
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})

if _nDescont > 0
	_dpromoc := .t.
endif

//busca saldo disponivel do item
dbSelectArea( "SB2" )
dbSeek( xFilial("SB2") + _cCodProd + _cCodAlm)
_nQtdDisp := sb2 -> b2_qatu
If _nQtdDisp > 0
	if _nQuant > _nQtdDisp
		_nQtdLib := _nQtdDisp
	else
		_nQtdLib := _nQuant
	endif
Else
   _nQtdLib := 0
EndIf


_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib 		    	, NIL})

If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf

aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})

If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf

aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm 		    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    	, NIL})

aAdd(_aAutoSC6, aClone(_aLinha))

_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
_nPesoL  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})

_aAutoSC5[_nPBruto,2] += ( _nQuant * SB1->B1_PESO )
_aAutoSC5[_nPesoL ,2] += ( _nQuant * SB1->B1_PESO )

_nItens  := _nItens + 1
_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
_nTotVol := _nTotVol + _nQuant


return(_cItens)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// Item bonificado do pedido de venda
Static Function _itembonif (_cItens)

// Variaveis Locais da Funcao
Local cEdit1	 := Space(30)
Local oEdit1

Private _oDlg
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

_cProduto := ITEM->ITEM02
_nQtBonif := Val(ITEM->ITEM04)/100
_nQuant   := _nQtBonif
_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant
_nQtdDisp := 0
_nQtdLib  := 0
_cCodAlm  := "01"
_nPosMns  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_MENNOTA"})

//Verifica dados do produto
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
_cNomProd := SB1->B1_DESC
_cTES     := "508"
_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM

If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV )
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV )
else
	_nQtdSeg := 0		
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg

//Verifica dados do tes
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial('SF4')+_cTES)
If Found()
   _cCf := SF4->F4_CF
EndIf

//Verifica preco unitario na tabela preco
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})

if _nDescont > 0
	_dpromoc := .t.
endif

//busca saldo disponivel do item
dbSelectArea( "SB2" )
dbSeek( xFilial("SB2") + _cCodProd + _cCodAlm)
_nQtdDisp := sb2 -> b2_qatu
If _nQtdDisp > 0
	if _nQuant > _nQtdDisp
		_nQtdLib := _nQtdDisp
	else
		_nQtdLib := _nQuant
	endif
Else
   _nQtdLib := 0
EndIf


//APRESENTA TELA PARA INFORMAR A MENSAGEM DA NOTA
//DEFINE MSDIALOG _oDlg TITLE "Motivo de Bonificação" FROM 266,433 TO 421,907 PIXEL
// Cria Componentes Padroes do Sistema
//@ 007,005 Say "Informe o motivo da bonificação para ser gravada no pedido de venda e posteriormente na nota" Size 228,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 015,006 Say "fiscal a ser enviada para o cliente. Máximo 30 caracteres."         Size 137,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 024,008 Say "Cliente:"+ALLTRIM(_cCliente)+"/"+_cLojaCli+" - "+ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+_cCliente+_cLojaCli, "A1_NOME"))+CHR(10)+CHR(13)+;
//              "Produto:"+ALLTRIM(_cCodProd)+" - "+ALLTRIM(_cNomProd) Size 228,013 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 043,007 MsGet oEdit1 Var cEdit1 Size 203,009 Valid naoVazio(cEdit1) COLOR CLR_BLACK PIXEL OF _oDlg
//@ 058,008 Say "Importante: não esqueça de cadastrar e informar no pedido o número" Size 165,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 066,008 Say "do contrato de bonificação do cliente."                             Size 091,008 COLOR CLR_BLACK PIXEL OF _oDlg
//@ 061,194 Button "Ok" Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())

//ACTIVATE MSDIALOG _oDlg CENTERED

_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib			    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    	, NIL})

aAdd(_aAutoSC6, aClone(_aLinha))

_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
_nPesoL  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})

_aAutoSC5[_nPBruto,2] += ( _nQuant * SB1->B1_PESO )
_aAutoSC5[_nPesoL ,2] += ( _nQuant * SB1->B1_PESO )
_aAutoSC5[_nPosMns,2] := _aAutoSC5[_nPosMns,2] + IIF(Empty(_aAutoSC5[_nPosMns,2]),cEdit1,Space(1)+cEdit1)

_nItens  := _nItens + 1
_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
_nTotVol := _nTotVol + _nQuant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina inclusao contrato bonificacao SZR     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If Empty(_cCodCtr)
	//DbSelectArea("SZR")
	//DbSetOrder(2)
	//If !(Dbseek(xFilial("SZR")+_cCLiente+_cLojaCli,.T.))
	//   RecLock("SZR",.T.)
	//   SZR->ZR_FILIAL  := xFilial("SZR")
	//   SZR->ZR_CODIGO  := _cCodCtr := GETSXENUM("SZR", "ZR_CODIGO")
	//   SZR->ZR_CLIENTE := _cCliente
	//   SZR->ZR_LOJA    := _cLojaCli
	//   SZR->ZR_NOMCLI  := _cNomeCli
	//   SZR->ZR_DTINI   := dDataBase
	//   SZR->ZR_DTFIN   := LastDay(dDataBase)
	//   SZR->ZR_TOTAL   := (_nQuant*_nPrUnit)
	//   SZR->ZR_EXCLUS  := "N"
	//   SZR->ZR_COMPR   := "N"
	//   SZR->ZR_ADESAO  := "N"
	//   SZR->ZR_OUTROS  := "N"
	//   MsUnlock("SZR")
	
	//   ConfirmSX8()
	   
	//   _aAutoSC5[_nPosCtr ,2] := _cCodCtr
	//Else
	   //RecLock("SZR",.F.)
	   //SZR->ZR_TOTAL := SZR->ZR_TOTAL + (_nQuant*_nPrUnit)
	   //MsUnlock("SZR")
	   
	//   _aAutoSC5[_nPosCtr ,2] := _cCodCtr
	//EndIf
//	_aAutoSC5[_nPosCtr ,2] := "999999"
//EndIf

//Rotina inclusao bonificacao p/cliente SZZ
_cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
DbSelectArea('SC5')
DbSetOrder(1)
DbGoBottom()
_ultped  := strzero(val(sc5 -> c5_num)+1,6)
dbselectarea("SZZ")
reclock("SZZ", .t. )
szz -> zz_filial  := xfilial("SZZ")
szz -> zz_codigo  := _cPrxSZZ
szz -> zz_cliente := _cCliente
szz -> zz_loja    := _cLojacli
szz -> zz_nomcli  := _cNomecli
szz -> zz_dtbonif := _cEmissao
szz -> zz_pedido  := _ultped
szz -> zz_qtbonif := _nQuant
szz -> zz_produto := _cCodProd
szz -> zz_nompro  := _cNomProd
szz -> zz_valor   := (_nQuant * _nPrUnit)
szz -> zz_tes     := _cTes
msunlock()
ConfirmSX8()

return (_cItens)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_IPALV  ºAutor  ³Microsiga           º Data ³  08/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// Item com venda normal e produto bonificado
static function _item2case (_x,_cItens)

_cProduto := ITEM->ITEM02
_cCodAlm  := "01"

if _x==1
	// venda normal
	_nQuant   := Val(ITEM->ITEM03)/100
else
	// venda com bonificacao
	_nQtBonif := Val(ITEM->ITEM04)/100
	_nQuant   := _nQtBonif
endif
_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant

//Verifica dados do produto
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
_cNomProd := SB1->B1_DESC
if _x == 1
	// venda normal
	_cTES := SB1->B1_TS
else
	// venda com bonificacao
	_cTES := "508"
endif
_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM

If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV ) 
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV ) 
else
	_nQtdSeg := 0		
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg

// Verifica dados do tes
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial('SF4')+_cTES)
_cCf := SF4->F4_CF

//Verifica preco unitario na tabela preco
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})

if _nDescont > 0
	_dpromoc := .t.
endif

//busca saldo disponivel do item
dbSelectArea( "SB2" )
dbSeek( xFilial("SB2") + _cCodProd + _cCodAlm)
_nQtdDisp := sb2 -> b2_qatu
If _nQtdDisp > 0
	if _nQuant > _nQtdDisp
		_nQtdLib := _nQtdDisp
	else
		_nQtdLib := _nQuant
	endif
Else
   _nQtdLib := 0
EndIf


_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLIb			    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf	
aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    	, NIL})

aAdd(_aAutoSC6, aClone(_aLinha))

_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO"})
_nPesoL  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"})

_aAutoSC5[_nPBruto,2] += ( _nQuant * SB1->B1_PESO )
_aAutoSC5[_nPesoL ,2] += ( _nQuant * SB1->B1_PESO )

_nItens  := _nItens + 1
_nTotIte := _nTotIte + (_nQuant * _nPrUnit)
_nTotVol := _nTotVol + _nQuant


if _x == 2
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina inclusao contrato bonificacao SZR     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//If Empty(_cCodCtr)
		//DbSelectArea("SZR")
		//DbSetOrder(2)
		//If !(Dbseek(xFilial("SZR")+_cCLiente+_cLojaCli,.T.))
		//   RecLock("SZR",.T.)
		//   SZR->ZR_FILIAL  := xFilial("SZR")
		//   SZR->ZR_CODIGO  := _cCodCtr := GETSXENUM("SZR", "ZR_CODIGO")
		//   SZR->ZR_CLIENTE := _cCliente
		//   SZR->ZR_LOJA    := _cLojaCli
		//   SZR->ZR_NOMCLI  := _cNomeCli
		//   SZR->ZR_DTINI   := dDataBase
		//   SZR->ZR_DTFIN   := LastDay(dDataBase)
		//   SZR->ZR_TOTAL   := (_nQuant*_nPrUnit)
		//   SZR->ZR_EXCLUS  := "N"
		//   SZR->ZR_COMPR   := "N"
		//   SZR->ZR_ADESAO  := "N"
		//   SZR->ZR_OUTROS  := "N"
		//   MsUnlock("SZR")
		//
		//   ConfirmSX8()
		//   
		//   _aAutoSC5[_nPosCtr ,2] := _cCodCtr
		//Else
		   //RecLock("SZR",.F.)
		   //SZR->ZR_TOTAL := SZR->ZR_TOTAL + (_nQuant*_nPrUnit)
		   //MsUnlock("SZR")
		   
		//   _aAutoSC5[_nPosCtr ,2] := _cCodCtr
		//EndIf
	//	_aAutoSC5[_nPosCtr ,2] := "999999"
	//EndIf
	
	//Rotina inclusao bonificacao p/cliente SZZ
	_cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
	DbSelectArea('SC5')
	DbSetOrder(1)
	DbGoBottom()
	_ultped  := strzero(val(sc5 -> c5_num)+1,6)
	dbselectarea("SZZ")
	reclock("SZZ", .t. )
	szz -> zz_filial  := xfilial("SZZ")
	szz -> zz_codigo  := _cPrxSZZ
	szz -> zz_cliente := _cCliente
	szz -> zz_loja    := _cLojacli
	szz -> zz_nomcli  := _cNomecli
	szz -> zz_dtbonif := _cEmissao
	szz -> zz_pedido  := _ultped
	szz -> zz_qtbonif := _nQuant
	szz -> zz_produto := _cCodProd
	szz -> zz_nompro  := _cNomProd
	szz -> zz_valor   := (_nQuant * _nPrUnit)
	szz -> zz_tes     := _cTes
	msunlock()
	ConfirmSX8()
endif

return (_cItens)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
   
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg,"01","Codigo do vendedor ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3","",""})
	AADD(_aRegs,{cPerg,"02","Sequencia Import   ?","","","mv_ch2","C",03,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"03","Pedidos            ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"04","Mensagens          ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"05","Motivo Nao Atendim.?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"06","Clientes alterados ?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"07","Indenizacao        ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"08","OS Conservadoras   ?","","","mv_ch8","N",01,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"09","Cliente x Concorr. ?","","","mv_ch9","N",01,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"10","Vlr Indeniz Liberad?","","","mv_cha","N",05,2,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"11","Inventario Conserv ?","","","mv_chb","N",01,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"12","Movimento Conserv. ?","","","mv_chc","N",01,0,0,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"13","Roteiros           ?","","","mv_chd","N",01,0,0,"C","","mv_par13","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"14","Clientes Visit Ate ?","","","mv_che","N",01,0,0,"C","","mv_par14","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

// #########################################################################################
// Projeto:
// Modulo :
// Fonte  : MA410MNU
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 22/06/15 | Edimar V Bernardo | Incluir opção 
// ---------+-------------------+-----------------------------------------------------------
User Function MA410MNU()

	aadd(aRotina,{'Integrar Pedido X Narwal','u_NWLSELPV()' , 0 , 5,0,NIL})
//	ONDE:
//	Parametros do array a Rotina:
//	1. Nome a aparecer no cabecalho
//	2. Nome da Rotina associada    
//	3. Reservado                        
//	4. Tipo de Transação a ser efetuada:
//		1 - Pesquisa e Posiciona em um Banco de Dados
//		2 - Simplesmente Mostra os Campos
//		3 - Inclui registros no Bancos de Dados
//		4 - Altera o registro corrente
//		5 - Remove o registro corrente do Banco de Dados 
//	5. Nivel de acesso
//	6. Habilita Menu Funcional
Return
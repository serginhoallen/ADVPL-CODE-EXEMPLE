#Include 'Protheus.ch'

/*
* Funcao			: MA030BUT
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 18/09/2015
* Descrição			: Adicionar botões no cadastro de clientes
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/                                                                                
USER FUNCTION MA030BUT()     
	Local aBotao := {}
	
	If !INCLUI
		aBotao :=	{{"POSCLI",{|| U_HISCLI01(SA1->A1_FILIAL,SA1->A1_COD,SA1->A1_LOJA) }, "Histórico" }}
    EndIF
    
RETURN(aBotao)
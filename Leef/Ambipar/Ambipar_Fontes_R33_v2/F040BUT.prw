#Include 'Protheus.ch'

/*
* Funcao			: F040BUT
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 21/09/2015
* Descrição			: O ponto de entrada F040BUT Adiciona botoes do usuario na EnchoiceBar.Retorna o array com os novos botões(aUsButtons).
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/                                                                                
USER FUNCTION F040BUT()     
	Local aBotao := {}
	
	If !INCLUI       
		aAdd(aBotao,{ "POSCLI", {|| U_HISCLI01(SubStr(SE1->E1_FILIAL,1,2)+'   ',SE1->E1_CLIENTE,SE1->E1_LOJA) }, "**Histórico", "**Histórico" })
		If !ALTERA
			aAdd(aBotao,{ "POSCLI", {|| U_AMBALTPE() }, "**Regua de Cobrança", "**Regua de Cobrança" })
    	EndIf
    EndIF
    
RETURN(aBotao)
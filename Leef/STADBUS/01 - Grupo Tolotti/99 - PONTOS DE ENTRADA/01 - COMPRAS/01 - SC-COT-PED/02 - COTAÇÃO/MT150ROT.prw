#include 'totvs.ch'

/*/{Protheus.doc} MT150ROT
Adiciona opções de usuário na Rotina MATA150. Analisa Cotação
Adicionar botões para 'Estoque por Família' e 'Reenvia E-mail Cotação'.
@type function
@author TOTVS RS - Bruno Silva
@since 15/02/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT150ROT()
	Local _aArea   := GetArea()
	
	//Define Array contendo as Rotinas a executar do programa    
	// ----------- Elementos contidos por dimensao ------------    
	// 1. Nome a aparecer no cabecalho                             
	// 2. Nome da Rotina associada                                 
	// 3. Usado pela rotina                                        
	// 4. Tipo de Transa‡„o a ser efetuada                         
	//    1 - Pesquisa e Posiciona em um Banco de Dados            
	//    2 - Simplesmente Mostra os Campos                        
	//    3 - Inclui registros no Bancos de Dados                  
	//    4 - Altera o registro corrente                           
	//    5 - Remove o registro corrente do Banco de Dados         
	//    6 - Altera determinados campos sem incluir novos Regs     
	 
	AAdd( aRotina, { 'Estoque por Família', 'U_SalFam150()', 0, 1 } )
	aadd( aRotina, { 'Reenvia E-mail Cotação','U_COTIniciar({SC8->C8_NUM})' , 0, 1 } )
	aadd( aRotina, { 'Fornecedores X Filiais','U_ForFilCo()' , 0, 1 } )
	
	RestArea(_aArea)
Return aRotina 
 
 
 // Chama tela de Saldos por família
User Function SalFam150() 
	Local _aArea  := GetArea()
	Local cCodPrd := SC8->C8_PRODUTO
	Local _cTitle := "Estoque por Família"	

	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1") + cCodPrd ))		
		Processa({|| U_FB102FAT() },"Buscando Informações...")
	Else
		If Empty(cCodPrd)
			MsgAlert("Informe o código do produto.", _cTitle)
		Else		
			MsgAlert("Produto "+ Alltrim(cCodPrd) +" não encontrado.", _cTitle)
		EndIf	
	EndIf

	RestArea(_aArea)
Return 

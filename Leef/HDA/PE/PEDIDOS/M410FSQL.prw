#include 'totvs.ch'

/*/{Protheus.doc} M410FSQL
Ponto de entrada antes da abertura do Browse do Pedido de Venda (MATA410).
Filtra os clientes vinculados ao vendedor ou gestor, baseado no código do cliente, fazendo consulta 
na tabela de cadastro de vendedores SA3.
@type function
@author Bruno Silva - TRS
@since 12/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function M410FSQL()

	Local _aArea := GetArea()
	Local cFiltSC5 := ""
	Local _aGrupos := {}
	Local nI
	
	dbSelectArea("SA3")
	SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	
	// Filtra apenas clientes do Representante / Gestor logado
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == '1' // Representante
		If SA3->A3_XTPVEND $ '1-4-5-6' // Representante ou Representante Novo
			cFiltSC5 := ' SC5->C5_VEND1 == "'+ SA3->A3_COD +'" '
		ElseIf SA3->A3_XTPVEND == '2' // Gestor			
			cFiltSC5 := ' SC5->C5_VEND2 == "'+ SA3->A3_COD +'" '
		EndIf
	EndIf
	
	// Se o usuário estiver relacionado com algum grupo contido no parâmetro FB_FILPEDN,
	// somente exibira na grid pedidos de venda do tipo Normal (C5_TIPO == 'N')	
	_aGrupos := UsrRetGrp (, __CUSERID)
	For nI := 1 To Len(_aGrupos)		
		If _aGrupos[nI] $ GetMV("FB_FILPEDN")
			If Empty(cFiltSC5)
				cFiltSC5 := " SC5->C5_TIPO == 'N' "
			Else
				cFiltSC5 += " .And. SC5->C5_TIPO == 'N' "
			EndIf			
		EndIf			
	Next nI
			
	RestArea(_aArea)
	
Return cFiltSC5




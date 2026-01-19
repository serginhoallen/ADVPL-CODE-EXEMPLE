#include 'totvs.ch'

/*/{Protheus.doc} FC010FIL
Ponto de entrada antes da abertura do Browse da Consulta Posicao Cliente (FINC010).
Filtra os clientes vinculados ao vendedor ou gestor, baseado no código do cliente, fazendo consulta 
na tabela de cadastro de vendedores SA3.
@type function
@author totvs.servico
@since 13/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FC010FIL()

	Local _aArea := GetArea()
	Local cFiltSA1 := ""	
	
	dbSelectArea("SA3")
	//SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	SA3->(dbOrderNickName("HDA_SA3"))  // A3_FILIAL + A3_CODUSR
	 // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
	
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == '1' // Representante
		If SA3->A3_XTPVEND $ '1-4-5-6' // Representante ou Representante Novo
			cFiltSA1 := " A1_VEND = '"+ SA3->A3_COD +"' "
		ElseIf SA3->A3_XTPVEND == '2' // Gestor						
			cFiltSA1 := " A1_HVEND2 = '"+ SA3->A3_COD +"' "
		EndIf
	EndIf			
	
	//alert(cFiltSA1)
				
	
	RestArea(_aArea)

Return cFiltSA1



User Function FC021FIL() 

Local cFiltro := "" 

cAlias := alias() 

If cAlias == "SE1" 
cFiltro := "Alltrim(SE1->E1_PORTADO) == 'DEP' .OR. Alltrim(SE1->E1_SITUACA) == '1'" 
Else 

EndIf 

Return cFiltro




User Function FC022FIL() 

Local cFiltro := "" 

cAlias := alias() 
MSGALERT("ENTROU")
If cAlias == "SE1" 
cFiltro := "Alltrim(SE1->E1_PORTADO) == 'DEP'" 
Else 

EndIf 

Return cFiltro
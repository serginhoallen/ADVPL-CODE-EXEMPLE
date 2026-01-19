#include 'totvs.ch'

/*/{Protheus.doc} FB905FAT
Retorna filtro em formato string para a consulta padrão 'SA1'
@type function
@author Bruno Silva - TRS
@since 16/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
#U_FB905FAT()
@see (links_or_references)
/*/
User Function FB905FAT()
	dbSelectArea("SA3")
	SA3->( dbOrderNickName( "HDA_SA3" ))
	If SA3->(MsSeek(xFilial("SA3") + __cUserID))			
	
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == "1" // Representante	
		If SA3->A3_XTPVEND $ "1-4-5-6" // Representante ou Representante Novo				
			Return ( " SA1->A1_VEND == '" + SA3->A3_COD + "'" )		
		ElseIf SA3->A3_XTPVEND == "2" // Gestor			
			Return ( " SA1->A1_HVEND2 == '" + SA3->A3_COD + "'" )
		Endif
	Endif
Return 'CRMXFilSXB("SA1")'

/*/{Protheus.doc} FBVALSA1
Faz a validacao da selecao do cliente, para não permitir que um cliente que nao possuem amarracao com o cliente seja selecionado.
Utilizado nos campo C5_LOJA e CJ_LOJA
@type function
@author Bruno Silva - TRS
@since 16/09/2016
@version 1.0
@param cCodCli, character, Codigo do cliente
@return ${return}, ${return_description}
@example
IIF(EXISTBLOCK('FBVALSA1'), U_FBVALSA1("1"), .T.) // Pedido de Venda
IIF(EXISTBLOCK('FBVALSA1'), U_FBVALSA1("2"), .T.) // Orcamento de Venda
@see (links_or_references)
/*/
User Function FBVALSA1(cOpc)		
	Local lValid  := .T.
	//Local _cFilial := IIF(cOpc == '1', xFilial("SC5") , xFilial("SCJ") )
	Local cCodCli  := IIF(cOpc == '1', M->C5_CLIENTE ,M->CJ_CLIENTE )
	Local cCodLoja := IIF(cOpc == '1', M->C5_LOJACLI ,M->CJ_LOJA )
	//Local cVend    := IIF(cOpc == '1', M->VEND1 , )		
	SA3->(dbOrderNickName("HDA_SA3"))	
	If SA3->(MsSeek(xFilial("SA3") + __cUserID))
		lValid  := .F.
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		If SA3->A3_XTPVEND $ "1-4-5-6" // Representante ou Representante Novo		
		//If SA3->A3_XTPVEND == "1" // Representante	
			If SA3->A3_COD == Posicione("SA1",1, xFilial("SA1") + cCodCli + cCodLoja, "A1_VEND")
				lValid  := .T.
			Else
				lValid  := .F.
				MsgAlert("Cliente não autorizado para utilização.","Atenção")				
			EndIf
		ElseIF	SA3->A3_XTPVEND == "2" // Gestor			
			If SA3->A3_COD == Posicione("SA1",1, xFilial("SA1") + cCodCli + cCodLoja, "A1_HVEND2")
				lValid  := .T.
			Else	
				lValid  := .F.
				MsgAlert("Cliente não autorizado para utilização.","Atenção")
			EndIf
		EndIf
	EndIf	
Return lValid

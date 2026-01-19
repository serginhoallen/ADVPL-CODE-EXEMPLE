#Include 'Protheus.ch'

/*/{Protheus.doc} FB903FAT
Retorna filtro em formato string para a consulta padrão 'SE4HDA'
@type function
@author Everson da Costa Almeida
@since 22/08/2016
@version 1.0
@return cFiltro, Filtro em script para a consulta padrão
@example
#U_FB903FAT()
/*/
User Function FB903FAT()

	dbSelectArea( "SA3" )
	SA3->( dbOrderNickName( "HDA_SA3" ) )
	
	If SA3->( MsSeek( xFilial( "SA3" ) + __cUserID ) )	
		//Removido IF para filtrar tambem para os gestores - Bruno TRS
		//If SA3->A3_XTPVEND == "1"		
			Return ( "LEFT( SE4->E4_CODIGO, 1) == 'C'" )		
		//Endif	
	Endif

Return ".T."


/*/{Protheus.doc} FBVALSE1
Faz a validacao da selecao da condicao de pagamento, para não permitir que uma cond Pag invalida seja selecionada.
Utilizado nos campo C5_CONDPAG e CJ_CONDPAG
@type function
@author totvs.servico
@since 23/09/2016
@version 1.0
@param cOpc, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
IIF(EXISTBLOCK('FBVALSA4'), U_FBVALSE4("1"), .T.) // Pedidos de venda
IIF(EXISTBLOCK('FBVALSA4'), U_FBVALSE4("2"), .T.) // Orcamento 
@see (links_or_references)
/*/User Function FBVALSE4(cOpc)		
	Local lValid  := .T.	
	Local cCond  := IIF(cOpc == '1', M->C5_CONDPAG ,M->CJ_CONDPAG )
	
	
	dbSelectArea( "SA3" )
	SA3->( dbOrderNickName( "HDA_SA3" ) )
	
	If SA3->( MsSeek( xFilial( "SA3" ) + __cUserID ) )	
		If SubStr(cCond,1,1) != "C"
			MsgAlert("Condição de Pagamento não autorizada para utilização.","Atenção")
			lValid := .F.
		EndIf
	Endif

Return lValid


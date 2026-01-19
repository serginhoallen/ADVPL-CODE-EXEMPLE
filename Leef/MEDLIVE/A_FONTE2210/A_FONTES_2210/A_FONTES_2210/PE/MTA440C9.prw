// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : MTA440C9
// Função   : MTA440C9
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 10/03/2016
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| PE chamado para cada item do pedido de venda que será liberado, sendo utilizado para atualizar os campos de margem de lucro e contribuição social
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |  
//    3     | 
//    4     | 
//    5     | 
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
/////Lembrar que existe uma rotina que faz o mesmo processo no faturamento M460FIM
#Include 'Protheus.ch'
User Function MTA440C9()
	Local aArea := GetArea()
	Local nLucro := 0
	Local nSocial := 0
	
	nLucro := U_FB904TMK( "MTA440C9", "1", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI )
	nSocial := U_FB904TMK( "MTA440C9", "2", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), SC5->C5_CLIENTE, SC5->C5_LOJACLI )

	/////Lembrar que existe uma rotina que faz o mesmo processo no faturamento M460FIM

	If SC6->C6_MPLUCRO == nLucro
	
		//MsgAlert( "Atenção! Divergencia na margem - Margem: " + AllTrim( cValToChar( SC6->C6_MPLUCRO ) ) + "   Atualizada: " + AllTrim( cValToChar( nLucro ) ) )
	
	Endif
	

	//antes de chamar essa rotina é necessário posicionar no registro da SC6
	U_FB210FAT( nLucro, nSocial,SC6->C6_MPERCS2)
	
	//BLOCO INCLUIDO POR: Carlos Galimberti - 08/04/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif
	RestArea( aArea )

Return


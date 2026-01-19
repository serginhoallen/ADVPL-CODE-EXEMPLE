#include "protheus.ch"
/*
Fonte: MT450FIM - Ponto executado ao finalizar a liberação de crédito
Data: 02/01/2022
Responsável: Carlos Galimberti
*/

User Function MT450FIM
	local asc9area := getarea() 		 as array
	Local aSC6area := SC6->( GetArea() ) as array
	
	//BLOCO INCLUIDO POR: Carlos Galimberti - 02/01/2023
	if SuperGetMV("MV_SPARK",.F.)

		DBSelectArea("SC6")
		DBSetOrder(1)
		DBSeek( xFilial("SC6") + SC5->C5_NUM )
		While !eof() .and. xFilial("SC6") == SC6->C6_FILIAL .and. SC5->C5_NUM = SC6->C6_NUM

			U_REFAZsc9(SC6->C6_NUM, SC6->C6_ITEM)
			DBSelectArea("SC6")
			DBSkip()
		Enddo

		DBSelectArea("SC9")
		DBSetOrder(1)
		DBSeek( xFilial("SC9") + SC5->C5_NUM )

		While !eof() .and. SC9->C9_PEDIDO = SC5->C5_NUM

			U_PE_mta440c9() // integração SPARK

			DBSelectArea("SC9")
			DBSkip()
		Enddo
	endif

	RestArea( aSC6area )
	RestArea( aSC9area )
Return nil

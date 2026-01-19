#include "protheus.ch"
/*
Fonte: MT450FIM - Ponto executado ao finalizar a liberação de crédito
Data: 02/01/2022
Responsável: Carlos Galimberti
*/

User Function MT450FIM
    local asc9area:=getarea()

	//BLOCO INCLUIDO POR: Carlos Galimberti - 02/01/2023
	if SuperGetMV("MV_SPARK",.F.)

		U_REFAZsc9(SC5->C5_NUM)

		DBSelectArea("SC9")
		DBSetOrder(1)
		DBSeek( xFilial("SC9") + SC5->C5_NUM )

		While !eof() .and. SC9->C9_PEDIDO = SC5->C5_NUM

			U_PE_mta440c9() // integração SPARK

			DBSelectArea("SC9")
			DBSkip()
		Enddo
	endif

	RestArea( aSC9area )
Return nil

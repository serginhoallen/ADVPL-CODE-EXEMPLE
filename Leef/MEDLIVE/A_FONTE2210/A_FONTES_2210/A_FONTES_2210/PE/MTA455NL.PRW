#include "protheus.ch"
/*
Fonte: MTA455NL - Executado apos atualizacao dos arquivos na opção de nova liberacão após selecionar OK
Data: 02/01/23
Responsável: Carlos Galimberti

*/

User Function MTA455NL

   Local aArea    := GetArea() 		 as array
   Local aSC9area := SC9->( GetArea() ) as array
   Local aSC6area := SC6->( GetArea() ) as array
	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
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
RestArea( aArea )


Return nil

#Include 'Protheus.ch'
// Programa:   MTA455I
// Autor:      Carlos Galimberti
// Data:       20/10/2022
// Descricao:  P.E. apos gravacao da liberacao de estoque do pedido.

User Function MTA455I()

   Local aArea    := GetArea() 		 as array
   Local aSC9area := SC9->( GetArea() ) as array
	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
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
RestArea( aArea )

Return

// ----------------------------------------------------------------------
// PE para aglutinaca de SC9 quando nao passar pela liberacao financeira.
// Leef - Machado - 05/07/23 - ch 66607
// ----------------------------------------------------------------------
USER FUNCTION MTA410T
	Local aArea      := GetArea()          as array
	Local aSC6Area   := SC6->( GetArea() ) as array
   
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
		IF DBSeek( xFilial("SC9") + SC5->C5_NUM )
			U_PE_mta440c9() // integração SPARK
		Endif

	endif

   RestArea( aSC6area )
	RESTAREA( aArea)
RETURN

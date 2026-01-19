// ----------------------------------------------------------------------
// PE para aglutinaca de SC9 quando nao passar pela liberacao financeira.
// Leef - Carlos - 06/07/23 - ch 66607
// ----------------------------------------------------------------------
USER FUNCTION M410RLIB()
   Local aArea   := GetArea()
   if SuperGetMV("MV_SPARK",.F.)
      DBSelectArea("SC9")
      DBSetOrder(1)
      IF DBSeek( xFilial("SC9") + SC5->C5_NUM )
         U_PE_mta440c9() // integração SPARK
      Endif

      DBSelectArea("SC6")
      DBSetOrder(1)
      DBSeek( xFilial("SC6") + SC5->C5_NUM )
      While !eof() .and. xFilial("SC6") == SC6->C6_FILIAL .and. SC5->C5_NUM = SC6->C6_NUM

         U_REFAZsc9(SC6->C6_NUM, SC6->C6_ITEM)
         DBSelectArea("SC6")
         DBSkip()
      Enddo
   endif

   RESTAREA(aArea)
RETURN PARAMIXB

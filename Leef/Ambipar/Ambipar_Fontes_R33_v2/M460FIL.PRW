#INCLUDE "RWMAKE.CH" 

User Function M460FIL()

   Local lValida := SuperGetMv("AM_VIDIGNF",.F.,.F.)
   Local cTpDoc := ""
   Local cRet  := " .T."

   If lValida       
      cRet  := " U_TPDOCSGR('" + cTpDoc + "') "
   EndIf 

Return cRet 

User Function TpDocSGR(cTpDoc)

   Local lRet := .F. 
   Local aAreaAux := GetArea()

   DbSelectArea("SZD")
   SZD->(DbSetOrder(2)) //-- ZD_FILIAL + ZD_NUM + ZD_CODINTE

   //-- Busca a partir da SC9 a SZD casando ZD_TIPODOC com parâmetro indicado
   If _lPed_Integ
      If !Empty(_cTipoNF)
         If SZD->(DbSeek(xFilial("SZD") + SC9->C9_PEDIDO)) .AND. SZD->ZD_TIPODOC == _cTipoNF
            lRet := .T.
         EndIf
      Else 
         //Se _cTipoNF estiver VAZIO, quer dizer que na tela personalizada para selecionar tipo de nota
         //Foi pressionada a opção <Cancelar>. Nesse caso, todas as notas serão selecionadas.
         lRet := .T.
      EndIf
   ElseIf !SZD->(DbSeek(xFilial("SZD") + SC9->C9_PEDIDO))
      lRet := .T.
   EndIf

   RestArea(aAreaAux)

Return lRet

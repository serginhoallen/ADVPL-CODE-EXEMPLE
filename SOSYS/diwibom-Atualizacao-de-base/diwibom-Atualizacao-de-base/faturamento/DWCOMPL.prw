#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"

User Function DWCOMPL()

Local _aArea := getarea()
Private _cNumero := space(9)

@ 050,001 TO 130,300 DIALOG oDlg1 TITLE OemToAnsi("Nf Origem")
@ 010,005 Say "Nota Origem:"
@ 010,050 Get _cNumero   When .T.

@ 025,030 BMPBUTTON TYPE 01 ACTION ALTACOLS()
@ 025,060 BMPBUTTON TYPE 02 ACTION Close(oDlg1)
Activate Dialog oDlg1 Centered


restarea(_aArea)

_lRet := "I"

return(_lRet)

Static Function ALTACOLS()

Local nPosTes  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_TES"})
Local nProduto := aScan(aHeader, {|x| AllTrim(x[2])=="C6_PRODUTO"})
Local nPosNfo  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_NFORI"})
Local nPosItO  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_ITEMORI"})
Local nPosSeO  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_SERIORI"})
Local nPosVal  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_VALOR"})
Local nPosPre  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_PRCVEN"})
Local nPosPrU  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_PRUNIT"})
Local nPosQtd  := aScan(aHeader, {|x| AllTrim(x[2])=="C6_QTDVEN"})

For nX := 1 to Len(aCols)

   _cSerie := "0" //avaliar se precisa colocar no filtro da tela.

   _cQuery := "SELECT D2_DOC, D2_SERIE, D2_ITEM "
   _cQuery += " from " +RetSqlName("SD2")+" SD2 "
   _cQuery += " where SD2.D_E_L_E_T_ = ' ' "
   _cQuery += " and D2_DOC = '"+_cNumero+"' "
   _cQuery += " and D2_SERIE = '"+_cSerie+"'  "
   _cQuery += " and D2_COD = '"+aCols[nX][nProduto]+"'  "
	
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQuery),"TTS",.F.,.F.)
					
	If !Empty(TTS->D2_DOC)

      //Trata Somente Itens Nao Deletados
      If !aCols[nX][Len(aHeader)+1]
         aCols[nX][nPosTes] := "619"
         aCols[nX][nPosSeo] := TTS->D2_SERIE
         aCols[nX][nPosNfo] := TTS->D2_DOC
         aCols[nX][nPosIto] := TTS->D2_ITEM
         aCols[nX][nPosPre] := aCols[nX][nPosVal]
         aCols[nX][nPosPrU] := aCols[nX][nPosVal]
         aCols[nX][nPosQtd] := 0

         GETDREFRESH()
         SetFocus(oGetDad:oBrowse:hWnd) // Atualizacao por linha
         oGetDad:Refresh()
         A410LinOk(oGetDad)
         
      EndIf

   Else

      MSGALERT("Nota informada não encontrada para o produto " + aCols[nX][nProduto])  
   
   Endif

   TTS->(DbCloseArea())

Next nX


Close(oDlg1)
Return

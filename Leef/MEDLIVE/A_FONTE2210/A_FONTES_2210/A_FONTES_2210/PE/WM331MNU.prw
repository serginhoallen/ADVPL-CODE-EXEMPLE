#include "FWMBrowse.ch"
#INCLUDE "Protheus.ch"
 
User Function WM331MNU()

   ADD OPTION aRotina TITLE "Reimprime Etiquetas" ACTION "U_FB606ACD()" OPERATION 4 ACCESS 0

Return

User Function WMSA331  // inclui botoes no browse do monitor de servicos
   // Leef - Machado - Chamado 47007
   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local lIsGrid    := .F.
   Local nLinha     := 0
   Local nQtdLinhas := 0
   Local cMsg       := ''
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      lIsGrid    := ( Len( aParam ) > 3 )
      If cIdPonto == 'BUTTONBAR'
         xRet := { {'Reimprime Etiquetas', 'Reimprime Etiquetas', { || U_FB606ACD() }, 'Reimprime Etiquetas' } }
      EndIf
   EndIf
Return xRet

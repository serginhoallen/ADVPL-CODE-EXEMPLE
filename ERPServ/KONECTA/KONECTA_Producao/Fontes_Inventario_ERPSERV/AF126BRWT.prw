#INCLUDE "PROTHEUS.CH"
 
/*/{Protheus.doc} AF126BRWT
Ponto de entrada na montagem do Browse.
 
@author Nelson Pascoal
 
@version P12
@date 22/05/2024
@return cFiltro - (caracter) Contém a sentença para filtragem dos dados.
/*/
 
User function AF126BRWT()
 
   Local cFiltro  := ""
   Local cGrpAFT  := GETMV('MV_XGRPAFT')
   Local cGrpAFB  := GETMV('MV_XGRPAFB')
   Local aGrpusers:= UsrRetGrp(PswChave(RetCodUsr()),RetCodUsr())
 
   If aGrpusers[1] = "000000"
      cFiltro := "NM_TIPOSOL <> ' '"
   ElseIf aGrpusers[1] = AllTrim(cGrpAFB)
      cFiltro := "NM_TIPOSOL = '1'"
   ElseIf aGrpusers[1] = AllTrim(cGrpAFT)
      cFiltro := "NM_TIPOSOL = '2'"
   Else
      cFiltro := "NM_TIPOSOL = '3'"
   EndIf
 
Return (cFiltro)

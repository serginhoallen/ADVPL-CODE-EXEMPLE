//{IX} ================================================================================
//{IX} 000010 = User Function CN120ESY()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*
//Inclui campos na query, para poder selecionar no F3 da inclusao da Medição
//*/
// mantido em 22/02/2022 - leef - machado
// https://tdn.totvs.com/pages/releaseview.action?pageId=274840426..
User Function CN120ESY()
   Local aArea  := GetArea()
   Local cQryPad := Paramixb[1]
   Local nPos  := 0
   nPos := AT("FROM CN9",cQryPad)
   IF nPos > 0
      cQryPad := Left (cQryPad,nPos-1) + ", CN9_MNOME, CN9_FILIAL " + SubStr(cQryPad,nPos)
   endif
   IF nPos > 0
      nPos := AT("UNION",cQryPad)
      cQryPad := Left (cQryPad,nPos-1) + ", CN9_MNOME, CN9_FILIAL " + SubStr(cQryPad,nPos)
   endif
   IF nPos > 0
      nPos := RAT("FROM CN9",cQryPad)
      cQryPad := Left (cQryPad,nPos-1) + ", CN9_MNOME, CN9_FILIAL " + SubStr(cQryPad,nPos)
   endif
   IF nPos > 0
      nPos := AT("ORDER BY",cQryPad)
      cQryPad := Left (cQryPad,nPos-1) + ", CN9_MNOME, CN9_FILIAL " + SubStr(cQryPad,nPos)
   endif
   RestArea(aArea)
Return cQryPad

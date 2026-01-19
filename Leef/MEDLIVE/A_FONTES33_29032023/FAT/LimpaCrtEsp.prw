#Include "protheus.ch"
#include "TOTVS.ch"
#include "rwmake.ch"

USer function LimpaCE(cStrTXT)
local cTxtLim := ''
   // Assis 10/11/22 16:30  - Chamado ->  63113
   cTxtLim :=FwNoAccent(cStrTXT)
   cTxtLim :=NoAcento(cTxtLim)

   return(cTxtLim)
   Static Function NoAcento(cString)
   Local cChar  := ""
   Local nX     := 0
   Local nY     := 0
   Local cVogal := "aeiouAEIOUoa"
   Local cAgudo := "áéíóú"+"ÁÉÍÓÚºª"
   Local cCircu := "âêîôû"+"ÂÊÎÔÛºª"
   Local cTrema := "äëïöü"+"ÄËÏÖÜºª"
   Local cCrase := "àèìòù"+"ÀÈÌÒÙºª"
   Local cTio   := "ãõÃÕ"
   Local cCecid := "çÇ"
   Local cMaior := "&lt;"
   Local cMenor := "&gt;"
   For nX:= 1 To Len(cString)
      cChar:=SubStr(cString, nX, 1)
      IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
         nY:= At(cChar,cAgudo)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cCircu)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cTrema)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cCrase)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cTio)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
         EndIf
         nY:= At(cChar,cCecid)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr("cC",nY,1))
         EndIf
      Endif
   Next
   If cMaior$ cString
      cString := strTran( cString, cMaior, "" )
   EndIf
   If cMenor$ cString
      cString := strTran( cString, cMenor, "" )
   EndIf
   cString := StrTran( cString, CRLF, " " )
Return cString

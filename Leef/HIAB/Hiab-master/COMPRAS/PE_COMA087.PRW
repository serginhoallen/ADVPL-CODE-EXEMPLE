#include 'protheus.ch'

user function coma087
   //-------------------------------------------------
   // leef - machado - 22/01/21 - ch 49508
   // ponto de entrada MVC no cadastro de compradores
   //-------------------------------------------------
   Local aParam     := PARAMIXB
   Local lRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local cOper
   local userlg:=retcodusr()
   LOCAL USUOK:=SUPERGETMV("LF_ALT087", .F., "")
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()
      If cIdPonto == 'MODELVLDACTIVE'
         if !empty(usuok)
            lret:=userlg$usuok
         EndIf   
      EndIf
   EndIf
   if !lRet
      msgalert("Verifique Parametro LF_ALT087","Usuario Não Autorizado")
   endif
Return lRet
//*************************************************

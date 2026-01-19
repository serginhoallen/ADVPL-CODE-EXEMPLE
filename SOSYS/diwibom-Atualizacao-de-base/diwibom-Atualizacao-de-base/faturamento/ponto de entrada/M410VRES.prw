#include 'protheus.ch'
#include 'parmtype.ch'


User Function M410VRES()
   Local _lRet := .F.
   Local _sUsuario := ""
   Local _sInfMot := ""

   _sUsuario := UsrRetname(RetCodUsr())
   While Empty(Alltrim(_sInfMot))
      _sInfMot := Alltrim( U__Get("Informe o motivo da Exclusão de Resíduo", ;
      "C", ;
      200, ;
      "", ;
      "", ;
      SPACE(200),;
      "Exclusão de Resíduo de Pedido"))
      
      If Empty(Alltrim(_sInfMot))
         If MSGYESNO("É obrigatório informar o motivo da exclusão de resíduo. Deseja abortar o processo?")
            Exit
         EndIf
      Else
         _lRet := .T.
      EndIf
   EndDo	

   If _lRet
      RecLock("SC5",.F.)
         SC5->C5_MOTCAN  := "ER - "+_sInfMot
         SC5->C5_USRCAN  := Alltrim(_sUsuario) 
      MsUnlock()
   EndIf

Return _lRet

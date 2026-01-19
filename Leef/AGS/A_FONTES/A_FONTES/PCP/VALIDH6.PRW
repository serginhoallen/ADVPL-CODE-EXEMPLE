#Include 'rwmake.ch'

User Function VALIDH6()
   Local lRet     := .F.
   Local aAreaSRA := SRA->(GetArea())

   dbSelectArea("SRA")
   dbSetOrder(9)
   If dbSeek(M->H6_OPERADO + xFilial('SRA'))
      lRet:=.T.
   Else
      Alert("Insira um Operador válido.")
   Endif
   RestArea(aAreaSRA)
Return lRet

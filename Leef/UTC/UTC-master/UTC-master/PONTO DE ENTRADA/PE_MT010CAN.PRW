#include "topconn.ch"

user function MT010CAN()
   Local cTipo  := M->B1_TIPO
   local nCod   :=0
   local cInicio:= ""
   local cRet   :=""
   local b1area:=getarea()

   Alert("teste123")
   dbselectarea("SZ2")
   dbsetorder(1)
   If dbseek(xfilial("SZ2")+cTipo)
      cInicio:=SZ2->Z2_INICIO
      nCod   :=val(alltrim(SZ2->Z2_CODIGO))+1
      DbSetOrder(2)
      dbseek(xfilial("SZ2")+cInicio)
      do while !eof() .and. cInicio==SZ2->Z2_INICIO
         reclock("SZ2",.F.)
         SZ2->Z2_CODIGO:=alltrim(str(nCod))
         MsUnlock()
         dbskip()
      enddo
      If cTipo$"PA,SP"
         cRet:=SubStr(dtos(Date()),3,2)+PADL(nCod,3, '0')+'S'
      elseif cTipo$"EP"
         cRet:=cInicio+PADL(nCod,4, '0')
      else
         cRet:=cInicio+PADL(nCod,5, '0')
      ENDIF
   else
      Alert('Tipo não cadastrado na tabela Tipo X Início cód.')
   ENDIF
   restarea(b1area)
   M->B1_COD := cRet
 return


 
/*----------------------------------------------------------------------------------------------------------
Titulo               Ponto de entrada que possibilita a inclusão de botões na tela de montagem de carga.
*/

#INCLUDE "Protheus.Ch"

User Function OM200US
   Local aArea := GetArea()

   aadd( aRotina, { "Integrar Fusiontrak", "u_FUSIONT(cFILANT)",0,3})
   aadd( aRotina, { "Desbloq  OMS200CFAT", "u_LimpaFN()",0,3})

   RestArea(aArea)

return NIL


user function LimpaFN(dakcod)
   local lmparea:=getarea()
   local fildak :=xFilial("DAK")
   default dakcod:=dak->DAK_COD
   dbselectarea("DAK") 
   dbsetorder(1)  // filial + cod
   dbseek(fildak+dakcod)
   do while !eof() .and. dakcod==dak->DAK_COD
      reclock("DAK", .f.)
      dak->DAK_FEZNF:="2"
      msunlock()
      dbskip()
   Enddo
   dbseek(fildak+dakcod)
   restarea(lmparea)
return   
   


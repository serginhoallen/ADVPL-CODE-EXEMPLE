#include 'totvs.ch'

User Function MTA120EX()
   // validações antes de confirmar a exclusão do pedido de compras
   // Leef - Machado - CH 57875 - 30/11/21
   lRet:=u_pedlivre(sc7->c7_num)
Return lRet
//************************************
user function pedlivre(pNumPed)
   Local lRet  := .T.
   local filsd1:= xfilial("SD1")
   local filsf1:= xfilial("SF1")
   local mtarea:= getarea()
   dbselectarea("SD1")
   dbsetorder(22)  // filial+pedido
   dbseek(filsd1+pNumPed)
   if found()
      dbselectarea("SF1")
      dbsetorder(1)  // filial/doc/serie/fornece/loja
      dbseek(filsf1+sd1->d1_doc+sd1->d1_serie+sd1->d1_fornece)
      if sf1->F1_SAGUARD = "1"
         msgalert('Pedido já está vinculado a nota '+sf1->f1_doc+"/"+sf1->f1_serie,"Nao Pode Ser Alterado/Excluido")
         lRet:=.f.
      endif   
   endif
   restarea(mtarea)
return lRet
//************************************

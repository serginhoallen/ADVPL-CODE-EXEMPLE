//{IX} ================================================================================
//{IX} 000004 = USER FUNCTION OMSPEDCG
//{IX} ================================================================================
USER FUNCTION OMSPEDCG
   // Este Ponto de Entrada permite verificar se o Pedido consta em uma carga montada.
   // Leef - Machado - chamado 55954 - setembro/2021
   Local cPedido := PARAMIXB[1]
   Local lRet := PARAMIXB[2]
   local omsarea:=getarea()
   local comcg:=0
   local semcg:=0
   dbselectarea("SC6")
   dbsetorder(1)
   dbseek(xFilial("SC6")+cPedido)
   do while !eof() .and. cPedido=sc6->c6_num
      dbselectarea("SC9")
      dbsetorder(1)  // filial+pedido+item
      dbseek(xFilial("SC9")+sc6->c6_num+sc6->c6_item)
      if found()
         if empty(sc9->c9_carga)
            semcg:=semcg+1
         else
            comcg:=comcg+1
         EndIf
      else
         semcg:=semcg+1
      EndIf
      dbselectarea("SC6")
      dbskip()
   enddo
   //
   if (semcg>0 .and. comcg>0)          // alguns tem carga
      lret:=!(Aviso('ITENS COM CARGA','Alguns Itens tem carga. Deseja Continuar ?',{'Não','Sim'}) ==2)
   elseif     semcg==0 .and. comcg>0   // todos tem cg
      lret:=.t.
      alert("Todos os itens tem Carga !")
   elseif (semcg>0 .and. comcg==0) .or. (semcg+comcg==0)   // nenhum tem carga
      lret:=.f.
   EndIf
   //
   dbseek(xFilial("SC6")+cPedido)
   // remove empenhos
   do while !eof() .and. cPedido=sc6->c6_num .and. !lret
      if !(FWIsInCallStack( "A410ALTERA" ))   // incluido por assis - 1150322 1545
         reclock("SC6",.f.)
         sc6->c6_qtdemp:=0
         msunlock()
      endif  // fim assis
      dbselectarea("SC6")
      dbskip()
   enddo
   dbseek(xFilial("SC6")+cPedido)
   restarea(omsarea)
RETURN lRet

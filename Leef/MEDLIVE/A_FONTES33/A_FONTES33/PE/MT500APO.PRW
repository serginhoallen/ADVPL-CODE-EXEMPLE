//**********************************************
// Esse ponto de entrada é executado após a eliminação de resíduo por registro do SC6.
// utilizado para deduzir as reservas em pedidos com carga montada
// leef - machado - 22/09/21 - ch 55954
//**********************************************
user function MT500APO
   local mtarea:=getarea()
   local filsb2:=xfilial("SB2")
   IF (sc6->c6_qtdven-sc6->c6_qtdent)>0
      dbselectarea("SB2")
      dbsetorder(1)  // filial+cod+local
      dbseek(filsb2+sc6->c6_produto+sc6->c6_local)
      if found()
         u_lfconout(replicate("*",80))
         u_lfconout("PD: "+sc6->c6_num+" Item "+sc6->c6_item+" Prd "+sc6->c6_produto+" Ven-Ent "+str(sc6->c6_qtdven-sc6->c6_qtdent))
         u_lfconout("RESERVA ANTES "+STR(sb2->b2_reserva))
         reclock("SB2",.f.)
         sb2->b2_reserva:=sb2->b2_reserva-(sc6->c6_qtdven-sc6->c6_qtdent)
         msunlock()
         u_lfconout("RESERVA DEPOIS "+STR(sb2->b2_reserva))
         u_lfconout(replicate("*",80))
      endif
      restarea(mtarea)
   ENDIF   
return
//**********************************************


user function M410VRES
   // leef - machado - 24/08/22
   // pe no MATN410 na eliminação de residuo
   // retorno logico lContinua
   local nx     :=0
   local aMeds  :={}
   local aRArea :=getarea()
   local c6area :=SC6->(getarea())
   local filszq :=xfilial("SZQ")
   local filszr :=xfilial("SZR")
   if !empty(sc5->c5_lccont)
      DbSelectArea("SC6")
      dbsetorder(1)
      dbseek(sc5->c5_filial+sc5->c5_num)
      DO WHILE !eof() .and. sc5->c5_filial+sc5->c5_num==sc6->C6_FILIAL+sc6->C6_NUM
         aadd(aMeds, {sc5->c5_lccont, sc5->c5_lcempe, sc6->C6_LCITEM, SC6->C6_QTDVEN - SC6->C6_QTDENT})
         dbskip()
      enddo
      restarea(c6area)
      dbselectarea('SZQ')
      DbSetOrder(3)  // filial+cliente+loja+empenho
      dbseek(filSZQ+sc5->c5_CLIENTE+sc5->C5_LOJACLI+sc5->c5_lcempe)
      dbselectarea("SZR")
      dbsetorder(1)  //  filial+num+item
      for nx := 1 to len(aMeds)
         dbseek(filSZR+szq->zq_num+ameds[nx, 3])
         RecLock("SZR",.F.)
         szr->zr_quje:=szr->zr_quje-ameds[nx,4]
         MsUnlock()
      next
      U_ZQSITUAC(SZQ->ZQ_NUM)
      if !isBlind()
         alert("Medicao do Empenho Ajustada !")
      endif
   endif
   restarea(aRArea)
RETURN .T.

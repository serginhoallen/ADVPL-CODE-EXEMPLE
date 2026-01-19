//{IX} ================================================================================
//{IX} 000014 = User Function M410AGRV()
//{IX} 000020 = Static function fTracker()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*/{Protheus.doc} M410AGRV
//Este ponto de entrada pertence à rotina de pedidos de venda, MATA410().
//Está localizado na rotina de gravação do pedido, A410GRAVA().
//É executado antes da gravação das alterações.
//@author Claudio Henrique Ferreira
//@since 16/12/2016
//@version 1.0
///*/
User Function M410AGRV(nOpcao)
   //local aArea410:=getarea()
   //restarea(aArea410)
   //fTracker()
Return
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker()
   Local aDados := {}
   local _nlinha:=0
   local aMeds  :={}
   local nx     :=0
   local filszq :=xfilial("SZQ")
   local filszr :=xfilial("SZR")
   local aDBArea:=getarea()
   if GetMV("FB_ATTRACK") == "S"
      //Se for alteracao
      if ParamIXB [1] == 2
         for _nLinha := 1 to len (aCols)
            //Se alterou e deletou a linha, marco como deletado
            if  GDDeleted (_nLinha)
               aadd(aDados,{M->C5_NUM, GDFieldGet ("C6_ITEM", _nLinha), GDFieldGet ("C6_PRODUTO", _nLinha), M->C5_CONTRA, M->C5_MDCONTRA, "", "","", GDFieldGet ("C6_QTDVEN", _nLinha), "Exclusao Item Pedido", CUSERNAME, dDatabase, time() })
            endif
            if ! GDDeleted (_nLinha)
               aadd(aDados,{M->C5_NUM, GDFieldGet ("C6_ITEM", _nLinha), GDFieldGet ("C6_PRODUTO", _nLinha),  M->C5_CONTRA, M->C5_MDCONTRA, "", "","", GDFieldGet ("C6_QTDVEN", _nLinha), "Alteracao de Pedido", CUSERNAME, dDatabase, time() })
            endif
         next
      endif
      //Se For exclusao
      if ParamIXB [1] == 3
         for _nLinha := 1 to len (aCols)
            aadd(aDados,{M->C5_NUM, GDFieldGet ("C6_ITEM", _nLinha), GDFieldGet ("C6_PRODUTO", _nLinha), "", "", "", "","", GDFieldGet ("C6_QTDVEN", _nLinha),"Exclusao de Pedido", CUSERNAME, dDatabase, time() })
            //
            if !empty(m->c5_lccont)
               aadd(aMeds, {m->c5_lccont, m->c5_lcempe, GDFieldGet ("C6_LCITEM", _nLinha), GDFieldGet ("C6_QTDVEN", _nLinha)})
            endif
            //
         next
      endif
      //
      if len(aMeds)>0
         dbselectarea('SZQ')
         DbSetOrder(3)  // filial+cliente+loja+empenho
         dbseek(filSZQ+m->c5_CLIENTE+m->C5_LOJACLI+m->c5_lcempe)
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
         restarea(aDBArea)
      endif
      //
      if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
         u_FB212FAT(aDados)
      endif
   endif
Return
//********************************************************

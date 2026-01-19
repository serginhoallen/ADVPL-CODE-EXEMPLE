//{IX} ================================================================================
//{IX} 000007 = User function MT120F
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

User function MT120F
   // Leef Tecnologia - Paulo Machado - 04/10/18
   // Chamado 34348
   // StadBus - Dario/Rafael/Daniel
   // Após a gravação dos itens do pedido de compras, no final da função A120GRAVA, pode ser usado para manipular os dados
   // gravados do pedido de compras na tabela SC7, recebe como parametro a filial e numero do pedido.
   // Excluir de SC1, itens da mesma familia do comprado, não comprados, e que não tenham passado por processo de cotação
   // -----------------------------------------------------------------------------------
   local filc1    :=xFilial("SC1")
   local filc7    :=xFilial("SC7")
   Local cPedido  :=PARAMIXB
   local cQuery
   local nStatus

   dBselectArea('SC7')
   dbSetOrder(1)
   dbSeek(cPedido)

   do while !eof() .and. cPedido==sc7->c7_filial+sc7->c7_num
      if !empty(sc7->c7_numsc)
         dbselectarea("SC1")
         dbsetorder(1) // filial+num+item
         dbseek(filc1+sc7->c7_numsc+sc7->c7_itemsc)
         if empty(sc1->c1_cotacao) .OR. sc1->c1_cotacao=='XXXXXX'
            vfam:=left(sc7->c7_produto,9)
            vprd:=sc7->c7_produto
            cQuery := "UPDATE "+RetSQLName("SC1")+" SET D_E_L_E_T_='*' WHERE C1_NUM='"+sc1->c1_num+"' AND C1_FILIAL='"
            cquery += filc1+"' AND C1_PRODUTO LIKE '"+vfam+"%' AND C1_PRODUTO<>'"+vprd+"'"
            nStatus := TCSqlExec(cQuery)
            if (nStatus < 0)
               alert('Erro na liberação da Solicitação '+sc1->c1_num)
            endif
         endif
      endif
      dBselectArea('SC7')
      dbskip()
   enddo
   dBselectArea('SC7')
   dbSetOrder(1)
   dbSeek(cPedido)
return .t.

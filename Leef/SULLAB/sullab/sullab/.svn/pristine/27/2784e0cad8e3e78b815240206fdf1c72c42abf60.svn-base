 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"

// Função: MT410INIC
//         Ponto de Entrada executado na opção de Inclusão de Pedidos de Venda

User Function MT410INC()

   Local nContar  := 0
   Local nLoteCTL := Ascan( aHeader, { |x| Alltrim(x[2]) == "C6_LOTECTL" } )

   // Caso o Pedido de Venda esteja sendo gerado pela rotina de Efetivação de Orçamento,
   // Limpa o conteúdo do campo C6_LOTECTL para não gerar erro no Pedido de Venda.
   If FunName() == "MATA416"

      For nContar= 1 to Len(aCols)
          aCols[nContar,nLoteCTL] := Space(10)
      Next nContar

   Endif

Return(.T.)
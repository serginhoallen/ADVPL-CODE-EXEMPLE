#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP620CC   ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Saida (Centro de Custos)                         º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP620CC()

     _cCC   := ""
     _cTipo := SB1->B1_TIPO
     _cSeq  := SI5->I5_SEQUENC
  do case  
     case SF2->F2_TIPO == "D" .and. ALLTRIM(SC5->C5_RR_TM) == "Z" //Contabilização para Devolucao de Compras
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCCC := SC5->C5_RR_CC //Busca Conta Contabil no Cad. Naturezas
// **************  DEBITO ******************
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCC := SC5->C5_RR_CC //Cod Reduzido 953 - ICMS s/ Dev. Compras
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCC := SC5->C5_RR_CC //Cod Reduzido 952 - IPI s/ Dev. Compras
        endcase
     case SF2->F2_TIPO == "D" .and. ALLTRIM(SC5->C5_RR_TM) == "C" //Retorno de Emprestimo
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCC := SC5->C5_RR_CC //Cod Reduzido 900 - Materia Prima Nacional
// **************  DEBITO ******************
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "2" //Venda
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCC := SC5->C5_RR_CC //Cod Reduzido 430 - Vendas Mercado Interno
// **************  DEBITO ******************
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCC := SC5->C5_RR_CC //Cod Reduzido 470 - (-)ICMS s/Vendas
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCC := SC5->C5_RR_CC //Cod Reduzido 471 - (-)IPI s/Vendas
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "V" //Venda p/ Entrega Futura
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCC := SC5->C5_RR_CC //Cod Reduzido 432 - Venda p/ Entrega Futura
// **************  DEBITO ******************
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCC := SC5->C5_RR_CC //Cod Reduzido 471 - (-)IPI s/Vendas
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "B" //Industrializacao/Beneficamento
        do case
// **************  CREDITO *****************
// NAO TEM CREDITO
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Industrializacao p/ Terceiros
                _cCC := SC5->C5_RR_CC //Cod Reduzido 440 - Industrializacao p/ Terceiros
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "7" //Amostra
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Amostra
                _cCC := SC5->C5_RR_CC //Cod Reduzido 908 - Amostra
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Amostras e Mostruarios
                _cCC := SC5->C5_RR_CC //Cod Reduzido 756 - Amostras e Mostruarios
           case _cSeq == "05" // Sequencia para Debito - Amostras e Mostruarios
                _cCC := SC5->C5_RR_CC //Cod Reduzido 756 - Amostras e Mostruarios
           case _cSeq == "06" // Sequencia para Debito - Amostras e Mostruarios
                _cCC := SC5->C5_RR_CC //Cod Reduzido 756 - Amostras e Mostruarios
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "5" //Simples Remessa
        do case
// **************  CREDITO *****************
// NAO TEM CREDITO
// **************  DEBITO ******************
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCC := SC5->C5_RR_CC //Cod Reduzido 470 - (-)ICMS s/ Vendas
        endcase
     case ALLTRIM(SC5->C5_RR_TM) == "F" //Transferencia de Produtos
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - (-)Trans.p/Filial SC
                _cCC := SC5->C5_RR_CC //Cod Reduzido 909 - (-)Trans.p/Filial SC
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Transferencias da Matriz
                _cCC := SC5->C5_RR_CC //Cod Reduzido 920 - Transferencias da Matriz
        endcase
  endcase
     
Return(_cCC)
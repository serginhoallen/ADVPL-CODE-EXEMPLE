#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP610     ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Saida                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP610()

     _cCont  := ""
     _cTipo := SB1->B1_TIPO
     _cSeq  := SI5->I5_SEQUENC
  do case  
     case SD2->D2_TIPO == "D" .and. SF4->F4_TPMOV == "Z" //Contabilização para Devolucao de Compras
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                if _cTipo == "MP"
                   _cCont := "52105001" //Cod Reduzido 930 - (-) Dev MP Nacional
                elseif _cTipo == "MB"
                   _cCont := "52105003" //Cod Reduzido 932 - (-) Dev MT Embalagem
                elseif _cTipo == "MC"
                   _cCont := SED->ED_CONTA //Busca Conta Contabil no Cad. Naturezas
                endif
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Fornecedor
//              _cCont := "21101001" //Cod Reduzido 200 - Fornecedores
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := "52106004" //Cod Reduzido 953 - ICMS s/ Dev. Compras
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := "52106003" //Cod Reduzido 952 - IPI s/ Dev. Compras
        endcase
     case SD2->D2_TIPO == "D" .and. SF4->F4_TPMOV == "C" //Retorno de Emprestimo
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCont := "52101001" //Cod Reduzido 900 - Materia Prima Nacional
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "11601002" //Cod Reduzido 71  - ICMS a Recuperar - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := "11601001" //Cod Reduzido 70  - IPI a Recuperar - SP
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Fornecedor
//              _cCont := "21101001" //Cod Reduzido 200 - Fornecedores
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
        endcase
     case SF4->F4_TPMOV == "2" //Venda
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCont := "41101001" //Cod Reduzido 430 - Vendas Mercado Interno
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Duplicatas a Receber
//              _cCont := "11201001" //Cod Reduzido 30  - Duplicatas a Receber
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := "41501001" //Cod Reduzido 470 - (-)ICMS s/Vendas
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := "41501002" //Cod Reduzido 471 - (-)IPI s/Vendas
        endcase
     case SF4->F4_TPMOV == "V" //Venda p/ Entrega Futura
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCont := "41101003" //Cod Reduzido 432 - Venda p/ Entrega Futura
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := ""
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Duplicatas a Receber
//              _cCont := "11201001" //Cod Reduzido 30 - Duplicatas a Receber
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := ""
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := "41501002" //Cod Reduzido 471 - (-)IPI s/Vendas
        endcase
     case SF4->F4_TPMOV == "B" //Industrializacao/Beneficamento
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Duplicatas a Receber
                _cCont := "11201001" //Cod Reduzido 30  - Duplicatas a Receber
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := ""
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := ""
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Industrializacao p/ Terceiros
//              _cCont := "41104001" //Cod Reduzido 440 - Industrializacao p/ Terceiros
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := ""
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := ""
        endcase
     case SF4->F4_TPMOV == "7" //Amostra
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Amostra
                _cCont := "52101009" //Cod Reduzido 908 - Amostra
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Amostras e Mostruarios
                _cCont := "51203007" //Cod Reduzido 756 - Amostras e Mostruarios
           case _cSeq == "05" // Sequencia para Debito - Amostras e Mostruarios
                _cCont := "51203007" //Cod Reduzido 756 - Amostras e Mostruarios
           case _cSeq == "06" // Sequencia para Debito - Amostras e Mostruarios
                _cCont := "51203007" //Cod Reduzido 756 - Amostras e Mostruarios
        endcase
     case SF4->F4_TPMOV == "5" //Simples Remessa
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _cCont := ""
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := ""
// **************  DEBITO ******************
//         case _cSeq == "04" // Sequencia para Debito - Fornecedor
//              _cCont := ""
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := "41501001" //Cod Reduzido 470 - (-)ICMS s/ Vendas
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := ""
        endcase
     case SF4->F4_TPMOV == "F" //Transferencia de Produtos
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - (-)Trans.p/Filial SC
                _cCont := "52101010" //Cod Reduzido 909 - (-)Trans.p/Filial SC
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _cCont := ""
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Transferencias da Matriz
                _cCont := "52102001" //Cod Reduzido 920 - Transferencias da Matriz
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _cCont := "11601004" //Cod Reduzido 73  - ICMS a Recuperar - SC
           case _cSeq == "06" // Sequencia para Debito - IPI
                _cCont := ""
        endcase
  endcase
     
Return(_cCont)
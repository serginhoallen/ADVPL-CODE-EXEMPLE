#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP620V    ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Saida                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP620V()

     _nValor:= 0
     _cSeq  := SI5->I5_SEQUENC
     _cTP   := Substr(ALLTRIM(SC5->C5_RR_TM),1,1)
   
  do case  
    case _cTP$"2|V|B|Z|7|C|F" //Contabilização para Devolucao de Compras
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _nValor := SF2->F2_VALBRUT //Busca Conta Contabil no Cad. Naturezas
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _nValor := SF2->F2_VALICM //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _nValor := SF2->F2_VALIPI //Cod Reduzido 210 - IPI a Recolher - SP
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Fornecedor
                _nValor := SF2->F2_VALBRUT //Cod Reduzido 200 - Fornecedores
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _nValor := SF2->F2_VALICM //Cod Reduzido 953 - ICMS s/ Dev. Compras
           case _cSeq == "06" // Sequencia para Debito - IPI
                _nValor := SF2->F2_VALIPI //Cod Reduzido 952 - IPI s/ Dev. Compras
        endcase
    case _cTP == "5" //Contabilização para Devolucao de Compras
        do case
// **************  CREDITO *****************
           case _cSeq == "01" // Sequencia para Credito - Material
                _nValor := 0
           case _cSeq == "02" // Sequencia para Credito - ICMS
                _nValor := SF2->F2_VALICM //Cod Reduzido 211 - ICMS a Recolher - SP
           case _cSeq == "03" // Sequencia para Credito - IPI
                _nValor := 0
// **************  DEBITO ******************
           case _cSeq == "04" // Sequencia para Debito - Fornecedor
                _nValor := 0
           case _cSeq == "05" // Sequencia para Debito - ICMS
                _nValor := SF2->F2_VALICM //Cod Reduzido 953 - ICMS s/ Dev. Compras
           case _cSeq == "06" // Sequencia para Debito - IPI
                _nValor := 0
        endcase
     
  endcase
     
Return(_nValor)
#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP650     ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Entrada                                          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP650()

     _cCont  := ""
     _cTipo := SB1->B1_TIPO
     _cSeq  := SI5->I5_SEQUENC
     
     do case
// **************  DEBITO ******************
        case _cSeq == "01" // Sequencia para Debito - Material
             if _cTipo == "MP"
                _cCont := "52101001" //Cod Reduzido 900 - Materia Prima Nacional
             elseif _cTipo == "MB"
                _cCont := "52101003" //Cod Reduzido 902 - Material de Embalagem
             elseif _cTipo == "MC"
                _cCont := SED->ED_CONTA //Busca Conta Contabil no Cad. Naturezas
             endif
        case _cSeq == "02" // Sequencia para Debito - ICMS
             _cCont := "21201002" //Cod Reduzido 211 - ICMS a Recolher - SP
        case _cSeq == "03" // Sequencia para Debito - IPI
             _cCont := "21201001" //Cod Reduzido 210 - IPI a Recolher - SP
// **************  CREDITO *****************
        case _cSeq == "04" // Sequencia para Credito - Fornecedor
             _cCont := "21101001" //Cod Reduzido 200 - Fornecedores
        case _cSeq == "05" // Sequencia para Credito - ICMS
             _cCont := "52106002" //Cod Reduzido 951 - (-)ICMS s/ Compras
        case _cSeq == "06" // Sequencia para Credito - IPI
             _cCont := "52106001" //Cod Reduzido 950 - (-)IPI s/ Compras
     endcase
     
Return(_cCont)
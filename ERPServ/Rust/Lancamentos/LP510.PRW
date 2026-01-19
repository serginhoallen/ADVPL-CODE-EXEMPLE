#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP510     ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao da       º±±
±±º          ³Inclusao dos Titulos a Pagar                                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP510()

     _cCont  := ""
     _cSeq  := SI5->I5_SEQUENC
     
     do case
        case _cSeq == "03" // Lancamento para IRRF
             do case
                case SE2->E2_CODRET == "1708"
                     _cCont := "21201011" // Cod Reduzido 225 - IR S/Servico a Rec.
                case SE2->E2_CODRET == "8045"
                     _cCont := "21201012" // Cod Reduzido 225 - IRRF S/Comissoes a Rec.
             endcase
        case _cSeq == "04" // Lancamento para Inss
        
     endcase

return(_cCont)
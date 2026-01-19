#include "rwmake.ch"

/*                                                 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP510H    ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao dos      º±±
±±º          ³Titulos a Pagar  (HISTORICO)                                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP510H()

     _cHist := ""
     _cSeq  := SI5->I5_SEQUENC
     
     dbSelectArea("SI8")
     dbGotop()
     
     do case
        case SI5->I5_CODIGO == "510"
             dbSeek(xFilial("SI8")+"123")
             _cHist := ALLTRIM(SI8->I8_DESC) + " " + SE2->E2_NUM + " " + SA2->A2_NREDUZ
     endcase

Return(_cHist)
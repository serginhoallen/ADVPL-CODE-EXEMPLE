#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP660H    ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Entrada (HISTORICO)                              º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP660H()

     _cHist := ""
     _cSeq  := SI5->I5_SEQUENC
     
     dbSelectArea("SI8")
     dbGotop()
     
     do case
        case SI5->I5_CODIGO == "660"
             do case 
                case _cSeq == "01" // Sequencia - Material
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "02" // Sequencia - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "03" // Sequencia - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
             endcase
        case SI5->I5_CODIGO == "665"
             do case     
                case _cSeq == "01" // Sequencia - Material
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "02" // Sequencia - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "03" // Sequencia - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SF1->F1_DOC + " " + SA2->A2_NREDUZ
             endcase
     endcase

Return(_cHist)
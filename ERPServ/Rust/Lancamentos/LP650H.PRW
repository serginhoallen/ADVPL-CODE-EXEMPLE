#include "rwmake.ch"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP650H    ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Entrada (HISTORICO)                              º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP650H()

     _cHist := ""
     _cSeq  := SI5->I5_SEQUENC
     
     dbSelectArea("SI8")
     dbGotop()
     
     do case
        case SI5->I5_CODIGO == "650"
             do case 
                case _cSeq == "01" // Sequencia para Debito - Material
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "02" // Sequencia para Debito - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "03" // Sequencia para Debito - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "04" // Sequencia para Credito - Fornecedor
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "05" // Sequencia para Credito - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "06" // Sequencia para Credito - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
             endcase
        case SI5->I5_CODIGO == "655"
             do case     
                case _cSeq == "01" // Sequencia para Debito - Material
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "02" // Sequencia para Debito - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "03" // Sequencia para Debito - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "04" // Sequencia para Credito - Fornecedor
                     dbSeek(xFilial("SI8")+"050")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "05" // Sequencia para Credito - ICMS
                     dbSeek(xFilial("SI8")+"079")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
                case _cSeq == "06" // Sequencia para Credito - IPI
                     dbSeek(xFilial("SI8")+"080")
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD1->D1_DOC + " " + SA2->A2_NREDUZ
             endcase
     endcase

Return(_cHist)
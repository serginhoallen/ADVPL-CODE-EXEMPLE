#include "rwmake.ch"

/*                                                 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³LP620H    ºAutor  ³Emerson Natali      º Data ³  21/08/2002 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³Programa que contempla as regras de contabilizacao das Notasº±±
±±º          ³Fiscais de Saida (HISTORICO)                                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ AP6                                                        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function LP620H()

     _cHist := ""
     _cSeq  := SI5->I5_SEQUENC
     
     dbSelectArea("SI8")
     dbGotop()
     
     do case
        case SI5->I5_CODIGO == "620"
             do case
                case _cSeq == "01" // Sequencia para Debito - Material
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"054")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"081")
                     else
                        dbSeek(xFilial("SI8")+"051")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "02" // Sequencia para Debito - ICMS
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"084")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"082")
                     else
                        dbSeek(xFilial("SI8")+"077")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "03" // Sequencia para Debito - IPI
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"085")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"083")
                     else
                        dbSeek(xFilial("SI8")+"078")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "04" // Sequencia para Credito - Fornecedor
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"054")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"081")
                     else
                        dbSeek(xFilial("SI8")+"051")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "05" // Sequencia para Credito - ICMS
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"084")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"082")
                     else
                        dbSeek(xFilial("SI8")+"077")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "06" // Sequencia para Credito - IPI
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"085")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"083")
                     else
                        dbSeek(xFilial("SI8")+"078")
                     endif
                     _cHist := ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
             endcase
        case SI5->I5_CODIGO == "635"
             do case     
                case _cSeq == "01" // Sequencia para Debito - Material
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"054")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"081")
                     else
                        dbSeek(xFilial("SI8")+"051")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "02" // Sequencia para Debito - ICMS
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"084")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"082")
                     else
                        dbSeek(xFilial("SI8")+"077")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "03" // Sequencia para Debito - IPI
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"085")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"083")
                     else
                        dbSeek(xFilial("SI8")+"078")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "04" // Sequencia para Credito - Fornecedor
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"054")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"081")
                     else
                        dbSeek(xFilial("SI8")+"051")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "05" // Sequencia para Credito - ICMS
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"084")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"082")
                     else
                        dbSeek(xFilial("SI8")+"077")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
                case _cSeq == "06" // Sequencia para Credito - IPI
                     if ALLTRIM(SC5->C5_RR_TM) == "Z" // Devolucao de Compras
                        dbSeek(xFilial("SI8")+"085")
                     elseif ALLTRIM(SC5->C5_RR_TM) == "7" // Amostra
                        dbSeek(xFilial("SI8")+"083")
                     else
                        dbSeek(xFilial("SI8")+"078")
                     endif
                     _cHist := "ESTORNO "+ALLTRIM(SI8->I8_DESC) + " " + SD2->D2_DOC + " " + SA1->A1_NREDUZ
             endcase
     endcase

Return(_cHist)
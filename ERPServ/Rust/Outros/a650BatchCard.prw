/*
Função    : a650BatchCard
Objetivo  : Impressão do Batch card.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 11/09/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function a650BatchCard()

Local cSeqRel
Local aH1Campos
Local aD1Campos
Local aD2Campos
Local aD3Campos
Local aArqs
Local aCrwFile

Begin Sequence

   aH1Campos := {{ "WK_SEQREL",  "C",  08, 00 },;
                 { "WK_NUM",     "C",  06, 00 },;
                 { "WK_ITEM",    "C",  02, 00 },;
                 { "WK_SEQUEN",  "C",  03, 00 },;
                 { "WK_PRODUTO", "C",  15, 00 },;
                 { "WK_ENTREGA", "C",  10, 00 },;
                 { "WK_LOTE",    "C",  13, 00 },;
                 { "WK_DESC",    "C",  30, 00 },;
                 { "WK_QUANT",   "N",  12, 02 },;
                 { "WK_PERDA",   "N",  12, 02 }}

   aD1Campos := {{ "WK_SEQREL",  "C",  08, 00 },;
                 { "WK_MATERIA", "C", 150, 00 },;
                 { "WK_PESOP",   "C",  20, 00 },;
                 { "WK_PESOT",   "C",  20, 00 }}

   aD2Campos := {{ "WK_SEQREL",  "C",  08, 00 },;
                 { "WK_EMBPAD",  "C",  50, 00 },;
                 { "WK_QUANT",   "C",  20, 00 },;
                 { "WK_EMBR",    "C",  20, 00 },;
                 { "WK_EMBO",    "C",  20, 00 }}

   aD3Campos := {{ "WK_SEQREL",  "C",  08, 00 },;
                 { "WK_CODMET",  "C",  06, 00 },;
                 { "WK_DESMET",  "C",  60, 00 },;
                 { "WK_ESPECI",  "C",  20, 00 },;
                 { "WK_ENCONT",  "C",  20, 00 }}

   aArqs := {}

   aAdd(aArqs, {"H1BatchCard", aH1Campos, "H1BatchCard", "WK_SEQREL" })
   aAdd(aArqs, {"D1BatchCard", aD1Campos, "D1BatchCard", "WK_SEQREL" })
   aAdd(aArqs, {"D2BatchCard", aD2Campos, "D2BatchCard", "WK_SEQREL" })
   aAdd(aArqs, {"D3BatchCard", aD3Campos, "D3BatchCard", "WK_SEQREL" })

   cSeqRel := GetSXENum("SY0", "Y0_SEQREL")
   ConfirmSX8()

   /*
   Criação dos arquivos de Header e Detail`s.
   */
   aCrwFile := CrwNewFile(aArqs)

   /*
   Carrega o H1BatchCard.
   */
   H1BatchCard->(dbAppend())
   H1BatchCard->WK_SEQREL  := cSeqRel
   H1BatchCard->WK_NUM     := SC2->C2_NUM
   H1BatchCard->WK_ITEM    := SC2->C2_ITEM
   H1BatchCard->WK_SEQUEN  := SC2->C2_SEQUEN
   H1BatchCard->WK_PRODUTO := SC2->C2_PRODUTO
   H1BatchCard->WK_ENTREGA := "03.07.2007"
   H1BatchCard->WK_LOTE    := "70 10974 6062"
   H1BatchCard->WK_DESC    := "PRIMER RM 40 - Vermelho Oxido - Comp. A"
   H1BatchCard->WK_QUANT   := 289.000
   H1BatchCard->WK_PERDA   := 0

   /*
   Carrega o D2BatchCard.
   */
   D2BatchCard->(dbAppend())
   D2BatchCard->WK_SEQREL := cSeqRel
   D2BatchCard->WK_EMBPAD := "60.01.121 Galão 3,600 lts Metálico"
   D2BatchCard->WK_QUANT  := "3.600 kg"
   D2BatchCard->WK_EMBR   := "80"
   D2BatchCard->WK_EMBO   := ""

   D2BatchCard->(dbAppend())
   D2BatchCard->WK_SEQREL := cSeqRel
   D2BatchCard->WK_EMBPAD := "60.01.102 lata 18lts c/Batoque"
   D2BatchCard->WK_QUANT  := "18,00 kg"
   D2BatchCard->WK_EMBR   := ""
   D2BatchCard->WK_EMBO   := ""

   /*
   Carrega o D3BatchCard.
   */
   D3BatchCard->(dbAppend())
   D3BatchCard->WK_SEQREL := cSeqRel
   D3BatchCard->WK_CODMET := "MR 001"
   D3BatchCard->WK_DESMET := "Viscosidade cps (I)"
   D3BatchCard->WK_ESPECI := "20.000 a 25.000"
   D3BatchCard->WK_ENCONT := ""

   D3BatchCard->(dbAppend())
   D3BatchCard->WK_SEQREL := cSeqRel
   D3BatchCard->WK_CODMET := "MR 002"
   D3BatchCard->WK_DESMET := "Densidade g/cm3 (I)"
   D3BatchCard->WK_ESPECI := "1.43 a 1.48"
   D3BatchCard->WK_ENCONT := ""

   /*
   Preview do Crystal.
   */
   lRet := CrwPreview(aCrwFile, "batchcard2.rpt", "Batch card", cSeqRel)

   /*
   Fecha os arquivos de Header e Detail`s.
   */
// CrwCloseFile(aCrwFile, .T.)

End Sequence

Return(Nil)
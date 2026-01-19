/*
 ****************************************************************************
 Programa....: MT100GE2.PRW
 Tipo........: Ponto de Entrada
 Alterado Por: William Campana 
 Alterado Em.: 23/10/2024
 Descrição...: Documento de Entrada - complementar a gravação na tabela dos 
                títulos financeiros a pagar 
 ****************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT100GE2
Chamada principal da função
paramIXB[1]: aCols dos titulos financeiros a pagar
paramIXB[2]: opção: (1) inclusão   (2) exclusão
paramIXB[3]: aHeader dos titulos financeiros a pagar
paramIXB[4]: numero da parcela sendo processada
paramIXB[5]: array das parcelas do titulo
@type function
@version  1.0
@author william.campana
@since 23/10/2024

@history 27/10/2024, william.campana, inclusão da gravação da forma de pagamento informado no documento de entrada (para cada título)
/*/
user function MT100GE2()
   local cKeySD1    as character
   local cStrIsoco  as character
   local cNrIsoco   as character
   local cE2FPgto   as character
   local nOption    as numeric
   local nPosE2FPgt as numeric
   local aArrSE2    as array
   local aColsSE2   as array
   local aHeaderSE2 as array
   local aArea      as array
   local aAreaSD1   as array

   aArea      := fwGetArea()
   aAreaSD1   := SD1->(fwGetArea())
   aColsSE2   := paramIXB[1]
   aHeaderSE2 := paramIXB[3]
   aArrSE2    := paramIXB[5]
   nPosE2FPgt := aScan(aHeaderSE2, {|x| allTrim(x[2]) == "E2_XFPGTO"})
   nOption    := paramIXB[2]
   cKeySD1    := SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA
   cStrIsoco  := ""
   cNrIsoco   := ""
   cE2FPgto   := iif(!empty(aArrSE2), aArrSE2[1][nPosE2FPgt], "")  // pega do 1º titulo a forma de pagamento

   if (nOption # 1)
      return
   endIf

   // posiciona no primeiro registro da SD1
   dbSelectArea("SD1")
   SD1->(dbSetOrder(1))
   SD1->(msSeek(cKeySD1))

   while (!SD1->(eof()) .and. SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == cKeySD1)
      cNrIsoco := cValToChar(SD1->D1_XISOCO)
      if (!(cNrIsoco $ cStrIsoco))
         cStrIsoco += cNrIsoco + ","
      endIf

      SD1->(dbSkip())
   endDo

   // efetua alteração no contas a pagar (parcela a parcela)
   recLock("SE2", .f.)
      SE2->E2_XISOCO := allTrim(subStr(cStrIsoco, 1, len(cStrIsoco) - 1))
      SE2->E2_XFPGTO := iif(empty(aColsSE2[nPosE2FPgt]), cE2FPgto, aColsSE2[nPosE2FPgt])
   SE2->(msUnlock())

   fwRestArea(aAreaSD1)
   fwRestArea(aArea)
return


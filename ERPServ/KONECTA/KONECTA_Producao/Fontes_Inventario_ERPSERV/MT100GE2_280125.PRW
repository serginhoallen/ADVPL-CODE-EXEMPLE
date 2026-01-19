/*
 ****************************************************************************
 Programa....: MT100GE2.PRW
 Tipo........: Ponto de Entrada
 Alterado Por: William Campana 
 Alterado Em.: 23/10/2024
 Descrição...: Documento de Entrada - complementar a gravação na tabela dos 
                títulos financeiros a pagar 

 Alterado Por: William Campana 
 Alterado Em.: 31/10/2024
 Descrição...: Adaptação do fonte com o fonte realizado por outra consultoria,
               conforme historico abaixo.

 Alterado Por: William Campana 
 Alterado Em.: 12/11/2024
 Descrição...: Remoção da leitura do historico pela pergunta e recuperado
               a informação do pedido de compras.
 ****************************************************************************
*/

#include "totvs.ch"
#include "parmtype.ch"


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
@history 31/10/2024, william.campana, adaptação do codigo: gravação de CC, informar historico e linha digitavel e condição de pagamento
/*/
user function MT100GE2()
   local cKeySD1    as character
   local cStrIsoco  as character
   local cD1Isoco   as character
   local cE2FPgto   as character
   local cHist      as character
   local cBol       as character
   local cD1CC      as character
   local nOption    as numeric
   local nPosE2FPgt as numeric
   local aPergs     as array
   local aRetParBox as array
   local aArrSE2    as array
   local aColsSE2   as array
   local aHeaderSE2 as array
   local aArea      as array
   local aAreaSD1   as array
   local aAreaSC7   as array

   aArea      := fwGetArea()
   aAreaSD1   := SD1->(fwGetArea())
   aAreaSC7   := SC7->(fwGetArea())
   aPergs     := {}
   aRetParBox := {}
   aColsSE2   := paramIXB[1]
   aHeaderSE2 := paramIXB[3]
   aArrSE2    := paramIXB[5]
   nPosE2FPgt := aScan(aHeaderSE2, {|x| allTrim(x[2]) == "E2_XFPGTO"})
   nOption    := paramIXB[2]
   cKeySD1    := SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA
   cHist      := space(tamSX3("E2_HIST")[1])
   cBol       := space(tamSX3("E2_LINDIG")[1])
   cStrIsoco  := ""
   cD1Isoco   := ""
   cD1CC      := ""
   cE2FPgto   := iif(!empty(aArrSE2), aArrSE2[1][nPosE2FPgt], "")  // pega do 1º titulo a forma de pagamento

   if (nOption # 1)
      return
   endIf

   //aadd(aPergs, {1, "Histórico", cHist, "@!", "", "", ".t.", 50, .t.})
   aadd(aPergs, {1, "Boleto",    cBol,  "@!", "", "", ".t.", 50, .f.})

   if (paramBox(aPergs, "Adicionais do Contas Pagar", aRetParBox))
      //cHist := aRetParBox[1]
      cBol  := aRetParBox[1]
   endIf

   // posiciona no primeiro registro da SD1
   dbSelectArea("SD1")
   SD1->(dbSetOrder(1))
   SD1->(msSeek(cKeySD1))

   while (!SD1->(eof()) .and. SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == cKeySD1)
      cD1CC    := iif(empty(cD1CC), SD1->D1_CC, cD1CC)
      cD1Isoco := cValToChar(SD1->D1_XISOCO)
      cHist    := iif(empty(cHist), getSC7Just(SD1->D1_FILIAL, SD1->D1_PEDIDO), cHist)

      if (!(cD1Isoco $ cStrIsoco))
         cStrIsoco += cD1Isoco + ","
      endIf

      SD1->(dbSkip())
   endDo

   // efetua alteração no contas a pagar (a execução do ponto de entrada é por parcela)
   dbSelectArea("SE2")
   SE2->(recLock("SE2", .f.))
      SE2->E2_XISOCO  := allTrim(subStr(cStrIsoco, 1, len(cStrIsoco) - 1))
      SE2->E2_XFPGTO  := iif(empty(aColsSE2[nPosE2FPgt]), cE2FPgto, aColsSE2[nPosE2FPgt])
      SE2->E2_CCUSTO  := cD1CC
      SE2->E2_XCONDPA := SF1->F1_COND
      SE2->E2_XDESCON := posicione("SE4", 1, fwXFilial("SE4") + SF1->F1_COND, "E4_DESCRI")
      SE2->E2_HIST    := cHist
      SE2->E2_LINDIG  := cBol
   SE2->(msUnlock())

   fwRestArea(aAreaSC7)
   fwRestArea(aAreaSD1)
   fwRestArea(aArea)
return


/*/{Protheus.doc} getSC7Just
Recuperar o campo justificativa do pedido de compra
@type function
@version  1.0
@author william.campana
@since 12/11/2024
@param cSC7Fil, character, codigo da filial
@param cSC7Ped, character, codigo do pedido de compra
@return character, campo justificativa
/*/
static function getSC7Just(cSC7Fil as caracter, cSC7Ped as character)
   local cReturn as character
   
   cReturn := posicione("SC7", 1, cSC7Fil + cSC7Ped, "C7_XJUSTIF")
return (cReturn)

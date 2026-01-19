/*
Ponto de Entrada : M650BCHOI
Objetivo         : Ponto de entrada para adição de botões na abertura de OP.
Retorno          : aButtons
Autor            : Alexsander Martins dos Santos
Data             : 29/08/2007 
Empresa          : Rust Engenharia/Resinar
*/

#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TopConn.ch"

User Function M650BCHOI()

Local aButtons

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05" 
      Break
   EndIf

   aButtons := {{"COLINC", {|| U_RsnLotes()}, "Mostra Lotes de Produção", "Visualiza Lotes"},;
               {"COLINC", {|| U_geralote()}, "Inclui Lotes de Produção", "Gera Lotes Man"}}

   /*
   Limpa a work WorkSZ2.
   */
   WorkSZ2->(__dbZap())

   /*
   Carregamento da WorkSZ2(Lotes).
   */
   If !Inclui
      Processa({|| WorkLoad()}, "Aguarde", "Carregando Lotes", .F.)
   EndIf

End Sequence

Return(aButtons)


/*
Função    : WorkLoad
Objetivo  : Carregamento da WorkSZ2 com os lotes da tabela SZ2.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 04/09/2007
Empresa   : Rust Engenharia/Resinar
*/

Static Function WorkLoad()

Local cSQL
Local nRowCount

Begin Sequence

   /*
   SQL Contagem
   */
   cSQL := "SELECT "
   cSQL += "COUNT(*) AS _ROWCOUNT "

   cSQL += "FROM "
   cSQL += RetSQLName("SZ2") + " AS SZ2 "

   cSQL += "WHERE "
   cSQL += "SZ2.Z2_FILIAL = '"+xFilial("SZ2")+"' AND "
   cSQL += "SZ2.Z2_NUM = '"+SC2->C2_NUM+"' AND "
   cSQL += "SZ2.Z2_ITEM = '"+SC2->C2_ITEM+"' AND "
   cSQL += "SZ2.Z2_SEQUEN = '"+SC2->C2_SEQUEN+"' AND "
   cSQL += "SZ2.Z2_PRODUTO = '"+SC2->C2_PRODUTO+"' AND "
   cSQL += "SZ2.D_E_L_E_T_ <> '*'"

   TCQuery cSQL Alias "RecordSet" New

   nRowCount := RecordSet->_ROWCOUNT

   RecordSet->(dbCloseArea())

   /*
   SQL Extração
   */
   If nRowCount > 0

      cSQL := "SELECT "
      cSQL += "SZ2.Z2_LOTE, "
      cSQL += "SZ2.Z2_QUANT "

      cSQL += "FROM "
      cSQL += RetSQLName("SZ2") + " AS SZ2 "

      cSQL += "WHERE "
      cSQL += "SZ2.Z2_FILIAL = '"+xFilial("SZ2")+"' AND "
      cSQL += "SZ2.Z2_NUM = '"+SC2->C2_NUM+"' AND "
      cSQL += "SZ2.Z2_ITEM = '"+SC2->C2_ITEM+"' AND "
      cSQL += "SZ2.Z2_SEQUEN = '"+SC2->C2_SEQUEN+"' AND "
      cSQL += "SZ2.Z2_PRODUTO = '"+SC2->C2_PRODUTO+"' AND "
      cSQL += "SZ2.D_E_L_E_T_ <> '*'"

      TCQuery cSQL Alias "RecordSet" New

      TCSetField("RecordSet", "Z2_QUANT", "N", 12, 2)

      While RecordSet->(!Eof())

         WorkSZ2->(dbAppend())

         WorkSZ2->Z2_LOTE  := RecordSet->Z2_LOTE
         WorkSZ2->Z2_QUANT := RecordSet->Z2_QUANT

         RecordSet->(dbSkip())

      End

      RecordSet->(dbCloseArea())

   EndIf

End Sequence

Return(Nil)
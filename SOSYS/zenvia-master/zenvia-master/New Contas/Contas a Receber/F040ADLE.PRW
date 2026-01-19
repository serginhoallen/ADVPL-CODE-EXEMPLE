#INCLUDE "PROTHEUS.CH"

//**********************************************************************************
// ZENVIA LTDA                                                                     *
// ------------------------------------------------------------------------------- *
// Referencia: F040ADLE.PRW                                                        *
// Parâmetros: Nenhum                                                              *
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 07/12/2020                                                          *
// Objetivo..: Ponto de Entrada que adiciona nova legenda no contas a receber      *
//**********************************************************************************

User Function F040ADLE

   Local aRet := {}              
   
   If FunName() $  "FINA040|FINA740|FINA061|"
      aAdd(aRet,{"BR_CANCEL","Baixas Dedutiveis - Write Off"})
   Endif   
   
Return aRet

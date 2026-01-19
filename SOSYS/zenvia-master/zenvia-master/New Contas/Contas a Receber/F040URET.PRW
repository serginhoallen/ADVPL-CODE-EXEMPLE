#INCLUDE "PROTHEUS.CH"

//**********************************************************************************
// ZENVIA LTDA                                                                     *
// ------------------------------------------------------------------------------- *
// Referencia: F040URET.PRW                                                        *
// Parâmetros: Nenhum                                                              *
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 07/12/2020                                                          *
// Objetivo..: Ponto de Entrada que adiciona regra para nova legenda do Contas a   *
//             Receber.                                                            *
// Observação: Para adicionar mais uma função a FunName, separa com |              *
//             "FINA040|FINA740"                                                   *
//**********************************************************************************

User Function F040URET()
 
   Local aArea := GetArea()
   Local aRet  := {}
 
   If FunName() $ "FINA040|FINA740|FINA061|"   
      aAdd(aRet,{"ALLTRIM(E1_ZENMTBX) == 'DED'","BR_CANCEL.PNG"})
   Endif   

   RestArea(aArea)

Return aRet

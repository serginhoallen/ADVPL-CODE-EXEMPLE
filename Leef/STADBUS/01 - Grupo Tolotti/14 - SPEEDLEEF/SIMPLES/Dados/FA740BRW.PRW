//{IX} ================================================================================
//{IX} 000019 = User Function FA740BRW()
//{IX} ================================================================================
#INCLUDE "TOTVS.CH"
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: FA740BRW.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Array                                                               ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Funções Contas a Receber: Adiciona, em outras Açãos a opção SPEED > ##
//           : "Imprimir Boleto", "Enviar Remessa", "Consulta Título" e "Baixar    ##
//           : Manual                                                              ##
// ##################################################################################
User Function FA740BRW()
   Local aSpeedLeef := {}
   Local aBotao     := {}
   aBotao := {  {"Boleto", "U_SPEED02", 0, 4},;
    {"Envio em Lote", "U_SPEED04", 0, 4},;
   {"Cancelar", "U_SPEED11", 0, 4}}
   aadd( aSpeedLeef, { "SPEED", aBotao,   0 , 4 } )
Return (aSpeedLeef)
//   {"Consulta Título", "U_SPEED05", 0, 4},;
//    {"Baixar Manual", "U_SPEED06", 0, 4},;

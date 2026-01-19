#INCLUDE "rwmake.ch"

// ------------------------------------------------------------------------------- //
// SOSYS                                                                           //
// ------------------------------------------------------------------------------- //
// Referencia: CAD_PARAM_PIX.PRW                                                   //
// Parâmetros: Nenhum                                                              //
// Tipo......: (X) Programa  ( ) Gatilho  (  ) Ponto de Entrada                    //
// ------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                             //
// Data......: 13/04/2021                                                          //
// Objetivo..: Cadastro de parâmetros acesso APIS PIX por Banco/Agência/Conta      //
// Parâmetros: Sem Parâmetros                                                      // 
// ------------------------------------------------------------------------------- //

User Function CAD_PARAM_PIX()

   // Declaracao de Variaveis
   Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
   Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

   Private cString := "ZZC"

   dbSelectArea("ZZC")
   dbSetOrder(1)

   AxCadastro(cString,"Parâmetros Acesso APIs PIX", cVldExc, cVldAlt)

Return

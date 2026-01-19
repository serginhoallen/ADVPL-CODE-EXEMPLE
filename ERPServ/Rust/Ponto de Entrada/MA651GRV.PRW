/*
Ponto de Entrada : MA651GRV
Objetivo         : Ponto de entrada na transformação das OP`s previstas para firme.
Retorno          : Nil
Autor            : Alexsander Martins dos Santos
Data             : 10/09/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MA651GRV()

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05" // GEORGE 17/11/16 
      Break
   EndIf

   /*
   Criação de variaveis de memoria.
   */
   RegToMemory("SC2", .F., .T., .T.)

   /*
   Geração de lotes de acordo com a qtde. a produzir/lote de produção
   */
   U_GeraLote()

   /*
   Gravação do(s) lotes e Zapping.
   */
   U_MA650TOK()

End Sequence

Return(Nil)
/*
Ponto de Entrada : MA010But
Objetivo         : Ponto de entrada para adição de botões na manutenção de produto.
Retorno          : aButtons
Autor            : Alexsander Martins dos Santos
Data             : 14/08/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MA010But()

Local aButtons

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "99"
      Break
   EndIf

   aButtons := {{"FORM", {|| U_RsnCARegras()}, "Metodos de Análise", "Análise"}}

   If Select("WorkSZ1") = 0
      U_WorkCreate("WorkSZ1")
   EndIf

   /*
   Exclusão dos registros da WorkSZ1
   */
   WorkSZ1->(__dbZap())

End Sequence

Return(aButtons)
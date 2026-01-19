/*
Ponto de Entrada : MA650But
Objetivo         : Ponto de entrada para inclusão de botões no arotina do mBrowse p/ abertura de OP.
Retorno          : aRotina
Autor            : Alexsander Martins dos Santos
Data             : 11/09/2007 
Empresa          : Rust Engenharia/Resinar
*/

User Function MA650But()

Local aRotina := ParamIXB

Begin Sequence

   If SM0->M0_CODIGO <> "02" .and. SM0->M0_CODIGO <> "04"  // George - Resinar e Ananse
      Break
   EndIf

   aAdd(aRotina, {"Batch card", "U_a650BatchCard", 0, 2})

End Sequence

Return(aRotina)
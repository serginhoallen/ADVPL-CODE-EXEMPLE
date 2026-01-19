/*
Função    : Mata651
Objetivo  : Customização da chamada do rotina de abertura de ordem de produção.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 03/09/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function Mata651()

Local cWorkSZ2

Begin Sequence

   /*
   Criação da work `WorkSZ2` para rotina de Lotes de Produção.
   */
   MsAguarde({|| cWorkSZ2 := U_WorkCreate("WorkSZ2")}, "Atenção", "Preparando Lotes para Ordem de Produção")

   /*
   Chamada da rotina padrão Microsiga p/ transformar op`s previstas em op`s firmes.
   */
   Mata651()

   /*
   Exclusão da work `WorkSZ2` criada para rotina de Lotes de Produção.
   */
   MsAguarde({|| U_WorkErase("WorkSZ2", cWorkSZ2)}, "Atenção", "Fechando Lotes de Produção")

End Sequence

Return(Nil)
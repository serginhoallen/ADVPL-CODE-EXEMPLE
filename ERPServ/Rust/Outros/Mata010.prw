/*
Função    : Mata010
Objetivo  : Customização da chamada do rotina de cadastro de produtos.
Parametro : Nil
Retorno   : Nil
Autor     : Alexsander Martins dos Santos
Data      : 27/08/2007
Empresa   : Rust Engenharia/Resinar
*/

User Function Mata010()

Local cWorkSZ1

Begin Sequence

   /*
   Criação da work `WorkSZ1` para rotina de Metodos de Analises.
   */
   MsAguarde({|| cWorkSZ1 := U_WorkCreate("WorkSZ1")}, "Atenção", "Preparando Metodos de Analises para Produtos")

   /*
   Chamada da rotina padrão Microsiga p/ cadastro de produtos.
   */
   Mata010()

   /*
   Exclusão da work `WorkSZ1` criado para rotina de Metodos de Analises.
   */
   MsAguarde({|| U_WorkErase("WorkSZ1", cWorkSZ1)}, "Atenção", "Fechando Metodos de Analises dos Produtos")

End Sequence

Return(Nil)
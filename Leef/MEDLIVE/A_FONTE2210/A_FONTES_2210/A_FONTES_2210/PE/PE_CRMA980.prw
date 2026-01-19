#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
// Machado - Leef
// https://tdn.totvs.com/display/public/PROT/DT+Novo+Fonte+de+Cadastro+de+Clientes+em+MVC
User Function CRM980MDef()  // Substitui o PE MA030ROT - Inclusão de novas rotinas
   Local aRotina := {}
   //----------------------------------------------------------------------------------------------------------
   // [n][1] - Nome da Funcionalidade
   // [n][2] - Função de Usuário
   // [n][3] - Operação (1-Pesquisa; 2-Visualização; 3-Inclusão; 4-Alteração; 5-Exclusão)
   // [n][4] - Acesso relacionado a rotina, se esta posição não for informada nenhum acesso será validado
   //----------------------------------------------------------------------------------------------------------
   aadd(aRotina,{ "Documento x Clientes"   ,'U_fb001FAT("C")' ,0,2})
Return( aRotina )

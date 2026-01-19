/*
 *******************************************************************************
 Fonte       : MA103OPC.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 12/11/2024
 Descrição   : Ponto de Entrada utilizado para adicionar itens no menu.
               Utilizado como primeira chamada do MATA103 para criação da 
               variavel __nPosFPgt

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"

/*/{Protheus.doc} MA103OPC
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 12/11/2024
/*/
user function MA103OPC()
   local aReturn as array
   
   aReturn := {}
   
   createVar()
return (aReturn)


/*/{Protheus.doc} createVar
Criação da variavel private global para uso nas rotinas do documento entrada.
@type function
@version  1.0
@author william.campana
@since 12/11/2024
/*/
static function createVar()
   if (type("__nPosFPgt") == "U")
      _setNamedPrvt("__nPosFPgt", 3,  "MATA103")
   endIf
return

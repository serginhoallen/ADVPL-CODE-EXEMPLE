/*
 *****************************************************************************************
 Fonte       : MT103SE2.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 27/10/2024
 Descricao   : Desenvolvimento inicial.
               Possibilita a adição de campos ao aCols do título financeiro gravado para 
               o documento de entrada

 Alterado por: William Campana
 Alterado em : 04/11/2024
 Descricao   : Armazenar na variável private global a posição do novo campo E2_XFPGTO
               para utilizar no ponto de entrada MTCOLSE2.PRW
  *****************************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} MT103SE2
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 27/10/2024
@return array, array contendo campo a ser adicionado no aHeader

@history 04/11/2024, william.campana, armazenar a posição do novo campo E2_XFPGTO
/*/
user function MT103SE2()
   local aReturn    as array
   local aHeaderSE2 as array

   createVar()

   aReturn    := {}
   aHeaderSE2 := paramIXB[1]
   __nPosFPgt := len(aHeaderSE2) + 1

   if (msSeek("E2_XFPGTO"))
      aadd(aReturn, {allTrim(X3TITULO()), ;
                     SX3->X3_CAMPO,       ;
                     SX3->X3_PICTURE,     ;
                     SX3->X3_TAMANHO,     ; 
                     SX3->X3_DECIMAL,     ;
                     "",                  ;
                     SX3->X3_USADO,       ;
                     SX3->X3_TIPO,        ;
                     SX3->X3_F3,          ;
                     SX3->X3_CONTEXT,     ;
                     SX3->X3_CBOX,        ;
                     SX3->X3_RELACAO,     ;
                     ".t."                ;
                    })
   endIF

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

/*
 *******************************************************************************
 Fonte       : MT120APV.PRW
 Tipo        : Ponto de Entrada
 Criado por  : William Campana
 Criado em   : 22/11/2024
 Descrição   : Responsavel pela gravação do grupo de aprovação do Pedido de 
               Compras e/ou Autorização de Entrega.
 *******************************************************************************
*/


#include "totvs.ch"

/*/{Protheus.doc} MT120APV
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 22/11/2024
@return character, novo grupo de aprovadores
/*/
user function MT120APV()
   local   cReturn as character
   local   lLoop   as logical
   
   private _aStack as array

   cReturn := getMv("MV_PCAPROV", .f., "")
   lLoop   := .t.
   _aStack := {}

   aadd(_aStack, cReturn)

   while (lLoop)
      if (input() == "OK")
         if (validGrp())
            cReturn := _aStack[01]
            lLoop   := .f.
         else
            fwAlertWarning("Grupo Informado está INVALIDO.", "AVISO")
         endIf
      else
         lLoop   := .f.
      endIf
   endDo
return (cReturn)


/*/{Protheus.doc} input
Seleção de dados adiconais
@type function
@version  1.0
@author william.campana
@since 22/11/2024
@return character, confirmação da chamada
/*/
static function input()

   // Variáveis do ParamBox   
   local   aParamBox   as array                             // Vetor com as configurações
   local   aReturn     as array                             // Vetor passador por referencia que contém o retorno dos parâmetros
   local   aButtons    as array                             // Vetor com mais botões além dos botões de Ok e Cancel
   local   lCenter     as logical                           // Centralizar a janela
   local   lCanSave    as logical                           // Salvar os dados informados nos parâmetros por perfil
   local   lUserSave   as logical                           // Configuração por usuário
   local   bOK         as block                             // Code block para validar o botão Ok
   local   nPosX       as numeric                           // Se não centralizar janela coordenada X para início
   local   nPosY       as numeric                           // Se não centralizar janela coordenada Y para início
   local   oDlgWizard  as object                            // Utiliza o objeto da janela ativa
   local   cLoad       as character                         // Nome do perfil se caso for carregar
   
   // Outras variáveis
   local   cReturn     as character
   local   cTitle      as character
   local   lOK         as logical
   local   nX          as numeric

   aParamBox  := {}
   aReturn    := {}
   aButtons   := {}
   lCenter    := .t.
   lCanSave   := .f.
   lUserSave  := .f.
   bOK        := {|| .t.}
   nPosX      := nil
   nPosY      := nil
   oDlgWizard := nil
   cLoad      := nil
   
   // Outras variáveis
   cReturn    := "OK"
   cTitle     := "Grupo Aprovadores"
   lOK        := .f.
   nX         := 0

   // Montagem do Vetor para a função ParamBox  (1)MSGet, (2)Combo, (3)Radio, (4)Say+CheckBox, (5)CheckBox, (6)File, (7)Expressao Filtro, (8)MSGet PassWord, (9)Somente Mensagem, (10)Range Busca, (11) Memo
   aadd(aParamBox, {1, "Cód. Grupo Aprovador", _aStack[01], "",  "", "SALKON", ".t.", 050, .f.})

   lOK := paramBox(aParamBox, cTitle, aReturn, bOK, aButtons, lCenter, nPosX, nPosY, oDlgWizard, cLoad, lCanSave, lUserSave);
   
   if (!lOK)
      cReturn := "ESC"
   else
      for nX := 1 to len(aReturn)
         _aStack[nX] := iif(valType(aReturn[nX]) == "N", cValToChar(aReturn[nX]), aReturn[nX])
      next
   endIf
return (cReturn)


/*/{Protheus.doc} validGrp
Validar grupo informado
@type function
@version  1.0
@author william.campana
@since 22/11/2024
@return logical, .t., .f.
/*/
static function validGrp()
   local lReturn as logical

   dbSelectArea("SAL")
   SAL->(dbSetOrder(1))
   lReturn := SAL->(msSeek(fwXFilial("SAL") + _aStack[01]))
return (lReturn)

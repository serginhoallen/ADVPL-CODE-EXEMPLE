/*
 *****************************************************************************************
 Fonte       : ECOM0004.PRW
 Tipo        : Programa
 Criado por  : William Campana
 Criado em   : 21/12/2024
 Descricao   : Rotina para alteração do usuario aprovador da solicitacao de compra
               
 *****************************************************************************************
*/


#include "totvs.ch"


/*/{Protheus.doc} ECOM0004
Chamada principal da funcao
@type function
@version  1.0
@author william.campana
@since 21/12/2024
@param cC1Num, character, numero da solicitacao compra
@param nOperation, numeric, operacao sendo realizada
/*/
user function ECOM0004(cC1Filial as character, cC1Num as character, nOperation as numeric)
   local   aArea      as array
   local   aAreaSC1   as array
   local   lInfAprov  as logical

   private _aStack    as array

   default cC1Filial  := SC1->C1_FILIAL
   default cC1Num     := SC1->C1_NUM
   default nOperation := 0

   aArea      := fwGetArea()
   aAreaSC1   := SC1->(fwGetArea())
   lInfAprov  := getMV("ES_INFAPRO", .f., .t.)

   if (lInfAprov)
      init()
      addUsrAprov(cC1Filial, cC1Num, nOperation)
   endIf

   fwRestArea(aAreaSC1)
   fwRestArea(aArea)
return


/*/{Protheus.doc} init
Inicialização
@type function
@version  1.0
@author william.campana
@since 21/12/2024
/*/
static function init()
   _aStack := {}

   aadd(_aStack, space(06))
return


/*/{Protheus.doc} addUsrAprov
Adicionar usuario aprovador na solicitacao
@type function
@version  1.0
@author william.campana
@since 21/12/2024
@param cC1Num, character, numero da solicitacao
@param nOperation, numeric, operacao sendo executada
/*/
static function addUsrAprov(cC1Filial as character, cC1Num as character, nOperation as numeric)
   local lExecute as logical
   
   lExecute := .t.

   // na inclusao
   if (nOperation <= 1)
      SC1->(dbSetOrder(1))
      SC1->(msSeek(fwXFilial("SC1") + cC1Num))

      // verifica se todos os itens estão aptos a alterar o aprovador
      while (!(SC1->(eof())) .and. SC1->C1_FILIAL + SC1->C1_NUM == cC1Filial + cC1Num)
         if ((SC1->C1_QUJE # 0) .or. (!(SC1->C1_APROV $ " |B")))
            lExecute := .f.
            exit
         endIf

         SC1->(dbSkip())
      endDo

      if (!lExecute)
         fwAlertWarning("<b>Processo NÃO Realizada</b>." + CRLF + CRLF + "Solicitação APROVADA ou Item(ns) na JÁ Atendido(s) (parcial ou total).", "AVISO")
      else
         if (inputParam())
            SC1->(dbSetOrder(1))
            SC1->(msSeek(fwXFilial("SC1") + cC1Num))

            while (!(SC1->(eof())) .and. SC1->C1_FILIAL + SC1->C1_NUM == cC1Filial + cC1Num)
               SC1->(recLock("SC1", .f.))
                  SC1->C1_XUSRAPR := _aStack[1]
               SC1->(msUnlock())
 
               SC1->(dbSkip())
            endDo

            fwAlertInfo("Usuário Aprovador ALTERADO na Solicitação.", "AVISO")
         endIf
      endIf
   endIf
return


/*/{Protheus.doc} inputParam
Tela de parâmetros para gravar na solicitacao
@type function
@version  1.0
@author william.campana
@since 21/12/2024
@return logical, .t., .f.
/*/
static function inputParam()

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
   local   lReturn     as logical
   local   cTitle      as character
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
   cLoad      := ""
   
   // Outras variáveis
   lReturn    := .f.
   cTitle     := "Solicitação de Compra" 
   nX         := 0

   // Montagem do Vetor para a função ParamBox  (1)MSGet, (2)Combo, (3)Radio, (4)Say+CheckBox, (5)CheckBox, (6)File, (7)Expressao Filtro, (8)MSGet PassWord, (9)Somente Mensagem, (10)Range Busca, (11) Memo
   aadd(aParamBox, {1, "Cód. Usuário Aprovador", _aStack[1], "", "usrExist(&(readVar()))", "USR", ".t.", 060, .t.})

   lReturn := paramBox(aParamBox, cTitle, aReturn, bOK, aButtons, lCenter, nPosX, nPosY, oDlgWizard, cLoad, lCanSave, lUserSave)
   
   if (lReturn)
      for nX := 1 to len(aReturn)
         _aStack[nX] := aReturn[nX]
      next
   endIf
return (lReturn)



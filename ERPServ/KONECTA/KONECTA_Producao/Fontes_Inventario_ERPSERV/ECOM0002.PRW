/*
 *******************************************************************************
 Fonte       : ECOM0002.PRW
 Tipo        : Função
 Criado por  : William Campana
 Criado em   : 29/10/2024
 Descrição   : Criação tela dentro da rotina de Cotação para informações 
               complementares

 Tipo        : Alteração
 Data        : 
 Alterado por: 
 Descrição   : 
 *******************************************************************************
*/

#include "totvs.ch"

#define FONTE    "Arial"


/*/{Protheus.doc} ECOM0002
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 29/10/2024
/*/
user function ECOM0002()
   local   aArea   as array

   private _oForm  as object

   aArea := fwGetArea()

   createForm()
   loadData()

   _oForm:activate()

   fwRestArea(aArea)
return


/*/{Protheus.doc} createForm
Criação da tela de visualização/alteração
@type function
@version  1.0
@author william.campana
@since 29/10/2024
/*/
static function createForm()
   local oPanelMain    as object
   local oSayInfo      as object
   local cTitle        as character
   local bClose        as codeBlock
   local bGetFPgto     as codeBlock
   local aButtonClose  as array
   local aButtons      as array

   // inicializando variáveis
   cTitle       := "Adicionais Cotação"
   bClose       := {|| _oForm:deActivate()}
   bGetFPgto    := {|u| iif(pCount() > 0, __cFPgto := u, __cFPgto)}
   aButtonClose := {, "Fechar", bClose, "Fechar o Formulário",, .t., .f.}
   aButtons     := {aButtonClose}

   // Criar/parametrizar o objeto _oForm
   _oForm := fwDialogModal():new()
   _oForm:setTitle(cTitle)
   _oForm:setSize(130, 320)
   _oForm:setEscClose(.f.)
   _oForm:createDialog()
   _oForm:addButtons(aButtons)

   // componentes tPanel
   oPanelMain       := tPanel():new(,,, _oForm:getPanelMain())
   oPanelMain:align := CONTROL_ALIGN_ALLCLIENT
   
   // componentes do agrupamento Pagamento
   oSayInfo         := tSay():new(015, 015, {|| "Cód. Cond. Pagto"}, oPanelMain,, getFont(14, .t.),,,, .t.,,, 050, 010,,,,,, .f.)
   _oGetFPgto       := tGet():new(013, 070, bGetFPgto, oPanelMain, 050, 010, "",,,,,,, .t.,,,,,,,,,, "__cFPgto",,,, .t.,,,,,,,,, .t.)
   _oGetFPgto:cF3   := "24"
return


/*/{Protheus.doc} getFont
Recuperar fonte
@type function
@version  1.0
@author william.campana 
@since 04/03/2022
@param nSize, numeric, tamanho da fonte
@param lBold, logical, true / false para fonte negrito
@return object, objeto fonte
/*/
static function getFont(nSize as numeric, lBold as logical)
   local oReturn as object

   oReturn := tFont():new(FONTE, 0, nSize,, lBold,,,,, .f., .f.,)
return (oReturn)


/*/{Protheus.doc} loadData
Carregar os dados na tela
@type function
@version  1.0
@author william.campana
@since 06/03/2022
/*/
static function loadData()
   if (empty(__cFPgto))
      loadDB()
   endIf
return


/*/{Protheus.doc} loadDB
Carregar dados do banco de dados
@type function
@version  1.0
@author william.campana
@since 06/03/2022
/*/
static function loadDB()
   local cAlias     as character
   local cC8Filial  as character
   local cC8Num     as character
   local cC8Fornece as character
   local cC8Loja    as character

   cAlias     := getNextAlias()
   cC8Filial  := fwXFilial("SC8")
   cC8Num     := ca150Num
   cC8Fornece := ca150Forn
   cC8Loja    := ca150Loj

   beginSQL alias cAlias
      SELECT C8_XFPGTO
      FROM   %table:SC8%
      WHERE  1          = 1
      AND    C8_FILIAL  = %exp:cC8Filial%
      AND    C8_NUM     = %exp:cC8Num%
      AND    C8_FORNECE = %exp:cC8Fornece%
      AND    C8_LOJA    = %exp:cC8Loja%
      AND    %notDel%
      ORDER BY C8_ITEM
   endSQL

   (cAlias)->(dbGoTop())
   if (!(cAlias)->(eof()))
      __cFPgto := (cAlias)->(C8_XFPGTO)
   endIf

   (cAlias)->(dbCloseArea())
return


/*/{Protheus.doc} createDateForm
Atualizar a Data de atualização dos dados
@type function
@version  1.0
@author william.campana
@since 16/08/2022
/*/
// static function createDateForm()
// 	local oFormDate  as object
// 	local oGroup     as object
//    local oSayInfo   as object
//    local oGetDTUpd  as object
// 	local oButtonOK  as object
// 	local oButtonCan as object
   
//    local bGetDTUpd  as codeBlock
//    local bGetHRUpd  as codeBlock
//    local bSave      as codeBlock
//    local bCancel    as codeBlock
//    local dGetDTUpd  as date
//    local cGetHRUpd  as character
//    local lReadOnly  as logical

//    dGetDTUpd  := dDataBase
//    cGetHRUpd  := time()
//    lReadOnly  := isUserAuth()
//    bSave      := {|| iif(saveDateFin(dGetDTUpd, cGetHRUpd), oFormDate:end(), nil)}
//    bCancel    := {|| oFormDate:end()}
//    bGetDTUpd  := {|u| iif(pCount() > 0, dGetDTUpd := u, dGetDTUpd)}
//    bGetHRUpd  := {|u| iif(pCount() > 0, cGetHRUpd := u, cGetHRUpd)}

//    oFormDate  := msDialog():new(000, 000, 120, 390, "Data de Atualização dos Dados",,, .f.,,,,,, .t.,,, .t.)

//    oGroup     := tGroup():new(003, 005, 055, 150, 'Informação Obrigatória', oFormDate,,, .t.)

//    oSayInfo   := tSay():new(020, 010, {|| "DT. Atualização"}, oGroup,, getFont(14, .t.),,,, .t.,,, 050, 020,,,,,, .f.)
//    oGetDTUpd  := tGet():new(018, 055, bGetDTUpd, oGroup, 070, 010, "99/99/9999",,,,,,, .t.,,,,,,, lReadOnly,,, "dGetDTUpd")
//    oGetDTUpd:setContentAlign(0)

//    oSayInfo   := tSay():new(035, 010, {|| "HR. Atualização"}, oGroup,, getFont(14, .t.),,,, .t.,,, 050, 020,,,,,, .f.)
//    oGetHRUpd  := tGet():new(033, 055, bGetHRUpd, oGroup, 070, 010, "99:99:99",,,,,,, .t.,,,,,,, lReadOnly,,, "cGetHRUpd")
//    oGetHRUpd:setContentAlign(0)

// 	oButtonOk  := tButton():new(008, 155, "OK",       oFormDate, bSave,   040, 010,,, .f., .t., .f.,, .f.,,, .f.)   
// 	oButtonCan := tButton():new(023, 155, "Cancelar", oFormDate, bCancel, 040, 010,,, .f., .t., .f.,, .f.,,, .f.)   
	
// 	set key VK_ESCAPE to oFormDate:end()
	
// 	oFormDate:activate(,,, .t.)
// return

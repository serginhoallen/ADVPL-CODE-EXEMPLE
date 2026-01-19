/*
 **********************************************************************************
 Fonte       : EPCP0003.prw
 Tipo        : Programa
 Criado por  : william.campana 
 Criado em   : 01/12/2024
 Descrição   : Programa para visualização de log de integração.
 **********************************************************************************
*/

#include "protheus.ch"
#include "rwmake.ch"
#include "topConn.ch"
#include "fwMBrowse.ch"
#include "fwMVCDef.ch"

static cProgram := "EPCP0003"
static cTitle   := "Log de Integração"


/*/{Protheus.doc} EPCP0003
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 01/12/2024
/*/
user function EPCP0003()
   local aArea   as array 
   local oBrowse as object

   aArea   := fwGetArea()
   oBrowse := fwMBrowse():new()
   dbSelectArea("ZZ1")
	
   oBrowse:setAlias("ZZ1")
   oBrowse:setDescription(cTitle)
   oBrowse:setIniWindow({|| init()})
   oBrowse:setFilterDefault(getFilter())
   oBrowse:addLegend("ZZ1->ZZ1_TYPE   == 'R'", "EICIMG16_MDI", "Recepção",    "1")
   oBrowse:addLegend("ZZ1->ZZ1_TYPE   == 'T'", "EECIMG16_MDI", "Transmissão", "1")
   oBrowse:addLegend("ZZ1->ZZ1_STATUS == 'E'", "RED",   "Erro Integração",    "2")
   oBrowse:addLegend("ZZ1->ZZ1_STATUS == 'S'", "GREEN", "Sucesso Integração", "2")
   oBrowse:addButton("Integrar O.P.",  {|| U_EPCP0004(ZZ1->ZZ1_NUMOP)},, 6,)   
   oBrowse:activate()

   fwRestArea(aArea)
return


/*/{Protheus.doc} init
Função executada quando a window é iniciada (browser)
@type function
@version  1.0
@author william.campana
@since 01/12/2024
/*/  
static function init()
return

/*/{Protheus.doc} getFilter
Recuperar string de filtra a ser aplicado no browse
@type function
@version  1.0
@author william.campana
@since 25/02/2025
@return character, string contendo filtro
/*/
static function getFilter()
   local cReturn as character

   cReturn := "ZZ1->ZZ1_STATUS $ 'S|E'"
return (cReturn)


/*/{Protheus.doc} menuDef
Definição do menu MVC
@type function
@version  1.0
@author william.campana
@since 01/12/2024
@return array, array contendo opções do menu
@obs 
   1 - Pesquisar
   2 - Visualizar
   3 - Inclusão
   4 - Alteração
   5 - Exclusão
   6 - Outras ações
   7 - Copiar
/*/
static function menuDef()
   local aMenu as array

   aMenu := {}

   add option aMenu title "Visualizar"    action "viewDef." + cProgram operation 1 access 0
return(aMenu)


/*/{Protheus.doc} modelDef
Definição do modelo de Dados
@type function
@version  1.0
@author william.campana
@since 02/12/2024
@return object, modelo de dados
/*/
static function modelDef()
   local oModel    as object
   local oStrZZ1   as object

   oModel   := nil
   oStrZZ1  := fwFormStruct(1, "ZZ1")

   oModel := mpFormModel():new("MainModel", /*{|oModel| preValidDef(oModel)}*/, ;  //Pré-validação do modelo
                                             /*{|oModel| validDef(oModel)}*/, ;    //Validação do modelo (Equilave ao "TUDOOK")
                                             /*{|oModel| saveDef(oModel)}*/, ;     //Gravação da edição do registro (Commit)
                                             /*{|oModel| cancelDef(oModel)}*/)     //Cancelamento da edição do registro
   oModel:setDescription(cTitle)

   // criação de objetos de interface
   oModel:addFields("MFieldZZ1",, oStrZZ1)

   // alteração de propriedades de campos
   oStrZZ1:setProperty("*",  MODEL_FIELD_OBRIGAT, .f.)

   oModel:setPrimaryKey({"ZZ1_FILIAL", "ZZ1_ID"})

   //Informando as descrições para os modelos de dados	
   oModel:getModel("MFieldZZ1"):setDescription("Log de Integração")
return(oModel)


/*/{Protheus.doc} viewDef
Definição do interface
@type function
@version  1.0
@author william.campana
@since 02/12/2024
@return object, view de interface
/*/
static function viewDef()
   local oView	 as object
   local oModel  as object
   local oStrZZ1 as object

   oView   := nil
   oModel  := modelDef()
   oStrZZ1 := fwFormStruct(2, "ZZ1")

   oView   := fwFormView():new()
   oView:setModel(oModel)

   //Adicionando objetos de interface	
   oView:addField("formZZ1", oStrZZ1, "MFieldZZ1")

   oView:createHorizontalBox("boxZZ1", 100)

   oView:setOwnerView("formZZ1", "boxZZ1")

   oView:setViewProperty("formZZ1", "ONLYVIEW")

   //Força o fechamento da janela na confirmação
   oView:setCloseOnOk({|| .t.})
return(oView)


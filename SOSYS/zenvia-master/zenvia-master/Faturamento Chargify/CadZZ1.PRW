#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "TOTVS.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: CadZZ1.PRW                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                      ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                           ##
// Data......: 29/07/2020                                                           ##
// Objetivo..: Cria registros na ZZ1 para amarração de SKU x Produtos.              ##
//  									                                            ##
// ###################################################################################

User Function CadZZ1()

    Private oBrowse   := Nil
    Private aAllNCM   := {}
    Private aSeek     := {}
    Private aRotina	  := MenuDef()
    Private cCadastro := "SKU x Produtos"

    Aadd(aSeek,{"Cod. Produto" , {{"","C",02,0, "ZZ1_COD"    ,"@!"}}, 1, .T. } )
    Aadd(aSeek,{"Descrição"    , {{"","C",02,0, "ZZ1_DESC"   ,"@!"}}, 2, .T. } )
    Aadd(aSeek,{"SKU"          , {{"","C",02,0, "ZZ1_SKU"    ,"@!"}}, 3, .T. } )
    Aadd(aSeek,{"Natureza"     , {{"","C",02,0, "ZZ1_NATURE" ,"@!"}}, 4, .T. } )
    Aadd(aSeek,{"TES"          , {{"","C",02,0, "ZZ1_TES"    ,"@!"}}, 5, .T. } )

    DbSelectArea("ZZ1")
    DbSetOrder(1)

// Monta o mBrowse para exibição dos registros
    oBrowse := FWMBrowse():New()        // Inicializa o objeto
    oBrowse:SetAlias("ZZ1")             // Indica a tabela utilizada
    oBrowse:SetDescription(cCadastro)   // Titulo
    oBrowse:DisableDetails()            // Desabilita os detalhes
    oBrowse:SetSeek(.T.,aSeek)
    oBrowse:SetSeeAll(.T.)              // Permite visualizar registros todas filiais
    oBrowse:SetChgAll(.T.)              // Permite alterar reg. de outras filiais
    oBrowse:Activate()                  // Ativa

Return

Static Function MenuDef()
    
    Local aRotina 	:= {}

    DbSelectArea("ZZ1")
    DbSetOrder(1)
    
    aAdd(aRotina, {"Visualizar", "AxVisual", 0, 2}) // Menu padrão
    aAdd(aRotina, {"Incluir"   , "AxInclui", 0, 3})
    aAdd(aRotina, {"Alterar"   , "AxAltera", 0, 4})
    aAdd(aRotina, {"Excluir"   , "AxDeleta", 0, 5})
Return( aRotina )

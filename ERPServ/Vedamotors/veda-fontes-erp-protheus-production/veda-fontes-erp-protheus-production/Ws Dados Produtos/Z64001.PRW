#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} Z64001
Cadastro das consultas de API - Tabela Z64
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/
User Function Z64001()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription("Logs de Consulta - API") 
oBrw:SetAlias("Z64")

   //Legendas
    oBrw:AddLegend( "Z64->Z64_OK == 'S'", "GREEN",    "Consulta Ok" )
    oBrw:AddLegend( "Z64->Z64_OK == 'N'", "RED",    "Consulta com Erro" )
   

oBrw:Activate()

Return()

/*/{Protheus.doc} ModelDef
description
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/
Static Function ModelDef()

// Cria a estrutura a ser usada no Modelo de Dados
Local oStruZ64  := FwFormStruct(1,"Z64")

// Cria o objeto do Modelo de Dados
Local oModel    := MPFormModel():New("Z64001_M")

// Adiciona ao modelo um componente de formulário
oModel:AddFields("Z64MASTER",,oStruZ64)

//Setando a chave primária da rotina
oModel:SetPrimaryKey({'Z64_FILIAL','Z64_COD'})

// Adiciona a descrição do Modelo de Dados 
oModel:SetDescription("Logs de Consulta - API")

// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel("Z64MASTER" ):SetDescription("Logs de Consulta - API")

// Retorna o Modelo de dados 
Return(oModel)

/*/{Protheus.doc} ViewDef
description
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/
Static Function ViewDef()

// Cria um objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oModel   := FwLoadModel("Z64001")

// Cria a estrutura a ser usada na View 
Local oStruZ64 := FwFormStruct(2,"Z64")

// Interface de visualização construída 
Local oView 

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado na View
oView:SetModel(oModel)

// Adiciona no nosso View um controle do tipo formulário  
// (antiga Enchoice
oView:AddField("VIEW_Z64",oStruZ64,"Z64MASTER")

// Criar um "box" horizontal para receber algum elemento da view 
oView:CreateHorizontalBox("TELA",100)

// Relaciona o identificador (ID) da View com o "box" para exibição 
oView:SetOwnerView( 'VIEW_Z64', 'TELA' )

// Retorna o objeto de View criado
Return(oView)

/*/{Protheus.doc} zZ6401Leg
description
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/ 
User Function zZ6401Leg()
    Local aLegenda := {}
     
    //Monta as cores
    AADD(aLegenda,{"BR_VERDE",        "Consulta Ok"  })
    AADD(aLegenda,{"BR_VERMELHO",    "Consulta Com Erro"})
     
    BrwLegenda("Consulta de API", "Status", aLegenda)

Return

/*/{Protheus.doc} MenuDef
description
@type function
@version  
@author caiomgarcia
@since 25/07/2024
@return variant, return_description
/*/
Static Function MenuDef()
    Local aRot := {}
     
    //Adicionando opções
    
    add option aRot title "Visualizar" action "VIEWDEF.Z64001" operation MODEL_OPERATION_VIEW   access 0

    add option aRot title "Relatorio"  action "U_RELZ64API"        OPERATION 6   access 0
    ADD OPTION aRot TITLE 'Legenda'    ACTION 'u_zZ6401Leg'     OPERATION 6                      ACCESS 0 //OPERATION X
    //ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.zZ64001' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
    //ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.zZ64001' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
    //ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.zZ64001' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
 
Return aRot

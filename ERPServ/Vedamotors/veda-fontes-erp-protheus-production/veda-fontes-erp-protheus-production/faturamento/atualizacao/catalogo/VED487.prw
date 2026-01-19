
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
 

Static cTitulo := "Modelo"
 
/*/{Protheus.doc} VED487
Função para cadastro de Grupo de Produtos (SBM), exemplo de Modelo 1 em MVC
@author Willian Wamser
@since 23/11/2023
@version 1.0
/*/
 
User Function VED487()
    Local aArea   := GetArea()
    Local oBrowse
     
    //Instânciando FWMBrowse - Somente com dicionário de dados
    oBrowse := FWMBrowse():New()
     
    //Setando a tabela de cadastro de Autor/Interprete
    oBrowse:SetAlias("Z56")
 
    //Setando a descrição da rotina
    oBrowse:SetDescription(cTitulo)
     
    //Legendas
    //oBrowse:AddLegend( "SBM->BM_PROORI == '1'", "GREEN",    "Original" )
    //oBrowse:AddLegend( "SBM->BM_PROORI == '0'", "RED",    "Não Original" )
     
    //Ativa a Browse
    oBrowse:Activate()
     
    RestArea(aArea)
Return Nil

/*/{Protheus.doc} MenuDef
Criação do menu MVC 
@author Willian Wamser
@since 23/11/2023
@version 1.0
/*/

Static Function MenuDef()
    Local aRot := {}
     
    //Adicionando opções
    ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.VED487' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
    //ADD OPTION aRot TITLE 'Legenda'    ACTION 'u_zMVC01Leg'     OPERATION 6                      ACCESS 0 //OPERATION X
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.VED487' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
    ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.VED487' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
    ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.VED487' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
 
Return aRot
 
/*/{Protheus.doc} ModelDef
Criação do modelo de dados MVC 
@author Willian Wamser
@since 23/11/2023
@version 1.0
/*/

Static Function ModelDef()
    //Criação do objeto do modelo de dados
    Local oModel := Nil
     
    //Criação da estrutura de dados utilizada na interface
    Local oStSBM := FWFormStruct(1, "Z56")
     
    //Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
    oModel := MPFormModel():New("VED487M",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
     
    //Atribuindo formulários para o modelo
    oModel:AddFields("FORMZ56",/*cOwner*/,oStSBM)
     
    //Setando a chave primária da rotina
    oModel:SetPrimaryKey({'Z56_FILIAL','Z56_CODIGO'})
     
    //Adicionando descrição ao modelo
    oModel:SetDescription("Cadastro de "+cTitulo)
     
    //Setando a descrição do formulário
    oModel:GetModel("FORMZ56"):SetDescription("Formulário do Cadastro de "+cTitulo)
Return oModel
 
/*/
{Protheus.doc} ViewDef
Criação da visão MVC    
@author Willian Wamser
@since 23/11/2023
@version 1.0
/*/

Static Function ViewDef()
    //Criação do objeto do modelo de dados da Interface do Cadastro de Autor/Interprete
    Local oModel := FWLoadModel("VED487")
     
    //Criação da estrutura de dados utilizada na interface do cadastro de Autor
    Local oStSBM := FWFormStruct(2, "Z56")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'SBM_NOME|SBM_DTAFAL|'}
     
    //Criando oView como nulo
    Local oView := Nil
 
    //Criando a view que será o retorno da função e setando o modelo da rotina
    oView := FWFormView():New()
    oView:SetModel(oModel)
     
    //Atribuindo formulários para interface
    oView:AddField("VIEW_Z56", oStSBM, "FORMZ56")
     
    //Criando um container com nome tela com 100%
    oView:CreateHorizontalBox("TELA",100)
     
    //Colocando título do formulário
    oView:EnableTitleView('VIEW_Z56', cTitulo )  
     
    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk({||.T.})
     
    //O formulário da interface será colocado dentro do container
    oView:SetOwnerView("VIEW_Z56","TELA")
Return oView

/*/
{Protheus.doc} ViewDef
Função para mostrar a legenda das rotinas MVC com grupo de produtos
@author Willian Wamser
@since 23/11/2023
@version 1.0
/*/
 
/*
User Function zMVC01Leg()
    Local aLegenda := {}
     
    //Monta as cores
    AADD(aLegenda,{"BR_VERDE",        "Original"  })
    AADD(aLegenda,{"BR_VERMELHO",    "Não Original"})
     
    BrwLegenda("Grupo de Produtos", "Procedencia", aLegenda)
Return
*/

//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "topconn.ch"
#include "TbiConn.ch"


//Variáveis Estáticas
Static cTitulo := "Meta por Recurso"

/*/{Protheus.doc} User Function VED497
    (Tela de cadastro de Metas por Recurso)
    @type  Function
    @author Willian Wamser
    @since 22/11/2024
    @version 1.0.0
    @see (https://terminaldeinformacao.com/2016/09/15/vd-advpl-020/)
/*/

User Function VED497()
	Local aArea   := GetArea()
	Local oBrowse

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	//Setando a tabela de cadastro de CDs
	oBrowse:SetAlias("Z65")

	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)

	//Ativa a Browse
	oBrowse:Activate()

	RestArea(aArea)
Return Nil

/*/
	{Protheus.doc} MenuDef
	(Contem a definição das operações disponíveis para o modelo de dados (Model))
	@type  Static Function
	@author Willian Wamser
	@since 22/11/2024
	@version 1.0.0
	@return oView, Object
	@see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/

Static Function MenuDef()
	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.VED497' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.VED497' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.VED497' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.VED497' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5

Return aRot

/*/
	{Protheus.doc} ModelDef
	(Contem a construção e a definição do Model, lembrando que o Modelo de dados (Model) contém as regras de negócio;)
	@type  Static Function
	@author Willian Wamser
	@since 22/11/2024
	@version 1.0.0
	@return oView, Object
	@see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/

Static Function ModelDef()
	Local oModel         := Nil
	Local oStPai         := FWFormStruct(1, 'Z65')
	Local oStFilho     := FWFormStruct(1, 'Z66')
	Local aZ66Rel        := {}
	Local bVldPos := {|| U_VD497bPos()}
		     
    //Criando o modelo e os relacionamentos
    oModel := MPFormModel():New('VED497M',{|| .T.},bVldPos)
    oModel:AddFields('Z65MASTER',/*cOwner*/,oStPai)
    oModel:AddGrid('Z66DETAIL','Z65MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
     
    //Fazendo o relacionamento entre o Pai e Filho
    aAdd(aZ66Rel, {'Z66_FILIAL','xFilial("Z66")'})
    aAdd(aZ66Rel, {'Z66_CODMET','Z65_CODIGO'})
         
    oModel:SetRelation('Z66DETAIL', aZ66Rel, Z66->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
    oModel:GetModel( 'Z66DETAIL' ):SetUniqueLine( { 'Z66_RECURS' } )
    oModel:SetPrimaryKey({})

    //Setando as descrições
    oModel:SetDescription(cTitulo)
    oModel:GetModel('Z65MASTER'):SetDescription('Meta')
    oModel:GetModel('Z66DETAIL'):SetDescription('Recurso')
Return oModel
 
/*/
{Protheus.doc} ViewDef
    (Contem a construção e definição da View, ou seja, será a construção da interface;)
    @type  Static Function
    @author Willian Wamser
    @since 22/11/2024
    @version 1.0.0
    @return oView, Object
    @see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/
 
Static Function ViewDef()
    Local oView        := Nil
    Local oModel        := FWLoadModel('VED497')
    Local oStPai        := FWFormStruct(2, 'Z65')
    Local oStFilho    := FWFormStruct(2, 'Z66')
     
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)
     
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_Z65',oStPai,'Z65MASTER')
    oView:AddGrid('VIEW_Z66',oStFilho,'Z66DETAIL')
     
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('CABEC',30)
    oView:CreateHorizontalBox('GRID',70)
     
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_Z65','CABEC')
    oView:SetOwnerView('VIEW_Z66','GRID')
     
    //Habilitando título
    oView:EnableTitleView('VIEW_Z65','Meta')
    oView:EnableTitleView('VIEW_Z66','Recursos')
     
    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk({||.T.})
         
    //Remove os campos de Código da aplicação da grid
    oStFilho:RemoveField('Z66_CODMET')
Return oView

/*/{Protheus.doc} VD497bPos
    (Função com finalidade de realizar as validações antes de salvar o registro.)
    @type User Function
    @author Willian Wamser
    @since 22/11/2024
    @version 1.0.0
    @return lRetorno, Lógico, .T. validou, .F. não validou.
    @see (https://tdn.totvs.com/display/public/framework/MPFormModel)
/*/

User Function VD497bPos()

    Local lRetorno:=.T.
    Local oModelPad  := FWModelActive()
    Local dDtInicial := oModelPad:GetValue('Z65MASTER', 'Z65_DTINI')
    Local dDtFinal   := oModelPad:GetValue('Z65MASTER', 'Z65_DTFIM')
    
    If(dDtInicial>dDtFinal)
        lRetorno := .F.
        Help( ,, 'Help',,"O campo 'Dt. Inicial' não pode ter uma data maior que o campo 'Dt. Final'.", 1, 0,.F.,,,,.T.,{"Por favor, preencha o campo 'Dt. Inicial' com uma data menor ou igual ao campo 'Dt. Final'."})
    EndIf
    
    If(lRetorno)
       lRetorno:=vldGrid()
    EndIf
         
Return lRetorno

/*/{Protheus.doc} vldGrid
    (Valida os dado da grid)
    @type  Static Function
    @author Willian Wamser
    @since 22/11/2024
    @version 1.0.0
    @return lRetorno, Lógico, .T. validou a grade, .F. Inválidou
    @see (https://terminaldeinformacao.com/2022/08/15/como-percorrer-uma-grid-em-mvc-ti-responde-017/)
/*/
Static Function vldGrid()
    
    Local aSaveLines := FWSaveRows()
    Local lRetorno:=.T.
    Local nLinha:=1

    //Pegando os modelos de dados
    Local oModelPad  := FWModelActive()
    Local oModelGrid := oModelPad:GetModel('Z66DETAIL')
    Local nQtdePc := oModelPad:GetValue('Z66DETAIL', 'Z66_QTDEPC')
          
    //Percorrendo a grid com os itens
    For nLinha := 1 To oModelGrid:Length()

        //Posicionando na linha atual
        oModelGrid:GoLine(nLinha)
 
        If !oModelGRID:IsDeleted()
            
            If(nQtdePc<0)

                Help( ,, 'Help',,"O campo 'Qtde. Pecas' no item "+cValToChar(nLinha)+" da grid não pode ter o valor menor que zero.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo 'Qtde. Pecas' no item "+cValToChar(nLinha)+" da grid para um valor maior que zero."} )
                lRetorno:=.F.
                Exit

            ElseIf(nQtdePc=0)

                Help( ,, 'Help',,"O campo 'Qtde. Pecas' no item "+cValToChar(nLinha)+" da grid não pode ter o valor igual a zero.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo 'Qtde. Pecas' no item "+cValToChar(nLinha)+" da grid para um valor maior que zero."} )
                lRetorno:=.F.
                Exit      
            
            EndIf
        EndIf

    Next

    FWRestRows(aSaveLines)
    
Return lRetorno

/*/{Protheus.doc} VD497GRC
    (Função com finalidade de ser executada no gatilho do campo Z66_RECURS)
    @type User Function
    @author Willian Wamser
    @since 17/01/2024
    @version 1.0.0
    @return cDesc, String, Descrição do recurso
    @see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360051029514?page=1#comment_4698163319319)
/*/

User Function VD497GRC()

    Local oModel    := FWModelActive()
    Local cRecurso     := oModel:GetValue('Z66DETAIL','Z66_RECURS')
    Local cDesc:=""

    DBSelectArea("SH1")
    DBsetOrder(1)
    DBSeek(xFilial("SH1")+cRecurso)
    cDesc:=SH1->H1_DESCRI

    oModel:SetValue('Z66DETAIL','Z66_RECDES',cDesc)

Return cDesc

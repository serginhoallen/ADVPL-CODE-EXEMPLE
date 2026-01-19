//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "topconn.ch"
#include "TbiConn.ch"


//Variáveis Estáticas
Static cTitulo := "Aplicação"

/*/{Protheus.doc} User Function VED492
    (Tela de cadastro de aplicação dos produtos)
    @type  Function
    @author Willian Wamser
    @since 18/01/2024
    @version 1.0.0
    @see (https://terminaldeinformacao.com/2016/09/15/vd-advpl-020/)
/*/

User Function VED492()
	Local aArea   := GetArea()
	Local oBrowse

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	//Setando a tabela de cadastro de CDs
	oBrowse:SetAlias("Z61")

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
	@since 18/01/2024
	@version 1.0.0
	@return oView, Object
	@see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/

Static Function MenuDef()
	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.VED492' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.VED492' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.VED492' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.VED492' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5

Return aRot

/*/
	{Protheus.doc} ModelDef
	(Contem a construção e a definição do Model, lembrando que o Modelo de dados (Model) contém as regras de negócio;)
	@type  Static Function
	@author Willian Wamser
	@since 18/01/2024
	@version 1.0.0
	@return oView, Object
	@see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/

Static Function ModelDef()
	Local oModel         := Nil
	Local oStPai         := FWFormStruct(1, 'Z61')
	Local oStFilho     := FWFormStruct(1, 'Z62')
	Local aZ62Rel        := {}
	Local bVldPos := {|| U_VD492bPos()}
		     
    //Criando o modelo e os relacionamentos
    oModel := MPFormModel():New('VED492M',{|| .T.},bVldPos)
    oModel:AddFields('Z61MASTER',/*cOwner*/,oStPai)
    oModel:AddGrid('Z62DETAIL','Z61MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
     
    //Fazendo o relacionamento entre o Pai e Filho
    aAdd(aZ62Rel, {'Z62_FILIAL','xFilial("Z62")'})
    aAdd(aZ62Rel, {'Z62_APLICA', 'Z61_CODIGO'})
         
    oModel:SetRelation('Z62DETAIL', aZ62Rel, Z62->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
    oModel:GetModel( 'Z62DETAIL' ):SetUniqueLine( { 'Z62_PRODUT' } )
    oModel:SetPrimaryKey({})

    //Setando as descrições
    oModel:SetDescription("Aplicação")
    oModel:GetModel('Z61MASTER'):SetDescription('Aplicação')
    oModel:GetModel('Z62DETAIL'):SetDescription('Produtos')
Return oModel
 
/*/
{Protheus.doc} ViewDef
    (Contem a construção e definição da View, ou seja, será a construção da interface;)
    @type  Static Function
    @author Willian Wamser
    @since 18/01/2024
    @version 1.0.0
    @return oView, Object
    @see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360017512652-MP-ADVPL-Como-utilizar-MVC-Model-View-Controller-)
/*/
 
Static Function ViewDef()
    Local oView        := Nil
    Local oModel        := FWLoadModel('VED492')
    Local oStPai        := FWFormStruct(2, 'Z61')
    Local oStFilho    := FWFormStruct(2, 'Z62')
     
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)
     
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_Z61',oStPai,'Z61MASTER')
    oView:AddGrid('VIEW_Z62',oStFilho,'Z62DETAIL')
     
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('CABEC',30)
    oView:CreateHorizontalBox('GRID',70)
     
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_Z61','CABEC')
    oView:SetOwnerView('VIEW_Z62','GRID')
     
    //Habilitando título
    oView:EnableTitleView('VIEW_Z61',cTitulo)
    oView:EnableTitleView('VIEW_Z62','Produto')
     
    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk({||.T.})
         
    //Remove os campos de Código da aplicação da grid
    oStFilho:RemoveField('Z62_APLICA')
Return oView

/*/{Protheus.doc} xGtProduto
    (Função com finalidade de ser executada no gatilho do campo Z62_PRODUT)
    @type User Function
    @author Willian Wamser
    @since 17/01/2024
    @version 1.0.0
    @return cDesc, String, Descrição do produto
    @see (https://centraldeatendimento.totvs.com/hc/pt-br/articles/360051029514?page=1#comment_4698163319319)
/*/

User Function xGtProduto()

    Local oModel    := FWModelActive()
    Local cProduto     := oModel:GetValue('Z62DETAIL','Z62_PRODUT')
    Local cDesc:=""

    DBSelectArea("SB1")
    DBsetOrder(1)
    DBSeek(xFilial("SB1")+cProduto)
    cDesc:=SB1->B1_DESC

    oModel:SetValue('Z62DETAIL','Z62_DESPRO',cDesc)

Return cDesc

/*/{Protheus.doc} VD492bPos
    (Função com finalidade de realizar as validações antes de salvar o registro.)
    @type User Function
    @author Willian Wamser
    @since 13/02/2024
    @version 1.0.0
    @return lRetorno, Lógico, .T. validou, .F. não validou.
    @see (https://tdn.totvs.com/display/public/framework/MPFormModel)
/*/

User Function VD492bPos()

    Local lRetorno:=.T.
    Local oModelPad  := FWModelActive()
    Local cModelo    := oModelPad:GetValue('Z61MASTER', 'Z61_MODELO')
    Local cCombus    := oModelPad:GetValue('Z61MASTER', 'Z61_COMBUS')
    Local cMotori    := oModelPad:GetValue('Z61MASTER', 'Z61_MOTORI')
    Local cAnoIni    := oModelPad:GetValue('Z61MASTER', 'Z61_ANOINI')
    Local cAnoFim    := oModelPad:GetValue('Z61MASTER', 'Z61_ANOFIM')
    Local cCodigo    := oModelPad:GetValue('Z61MASTER', 'Z61_CODIGO')
    Local aRetorno:={}
         
    aRetorno:=vldAplic(cCodigo,cModelo,cCombus,cMotori,cAnoIni,cAnoFim)
    If (aRetorno[1][1])
        lRetorno := .F.
        
        Help( ,, 'Help',,"Já existe outra aplicação de código "+AllTrim(aRetorno[1][2])+" com os mesmos dados de aplicação (Modelo, combustível, motorização, ano inicial e ano final", 1, 0,.F.,,,,.T.,{"Por favor, continue o cadastro na aplicação de código "+AllTrim(aRetorno[1][2])+"."})

    EndIf

    If(lRetorno)
       lRetorno:=vldGrid()
    EndIf
         
Return lRetorno


/*/{Protheus.doc} vldAplic
    (Procura se já existe uma aplicação igual mas com código diferente.)
    @type  Static Function
    @author user
    @since 13/02/2024
    @version 1.0.0
    @param cCodigo, String, código da aplicação
    @param cModelo, String, código do modelo
    @param cCombus, String, código do combustivel
    @param cMotori, String, códito da motorização
    @param cAnoIni, String, ano inicial
    @param cAnoFim, String, ano final
    @return aRetorno, Array, dados do registro encontrado
/*/
Static Function vldAplic(cCodigo,cModelo,cCombus,cMotori,cAnoIni,cAnoFim)
    
    Local lRetorno:=.F.
    Local cQuery:=""
    Local aRetorno:={}
    
    cQuery+=" SELECT "
    cQuery+="   Z61_CODIGO "
    cQuery+=" FROM "
    cQuery+=" "+RetSqlName("Z61")+" "
    cQuery+=" WHERE "
    cQuery+="   D_E_L_E_T_<>'*' "
    cQuery+="   AND "
    cQuery+="   Z61_FILIAL='"+xFilial("Z61")+"' "
    cQuery+="   AND "
    cQuery+="   Z61_MODELO='"+cModelo+"' "
    cQuery+="   AND "
    cQuery+="   Z61_COMBUS='"+cCombus+"' "
    cQuery+="   AND "
    cQuery+="   Z61_MOTORI='"+cMotori+"' "
    cQuery+="   AND "
    cQuery+="   Z61_ANOINI='"+cAnoIni+"' "
    cQuery+="   AND "
    cQuery+="   Z61_ANOFIM='"+cAnoFim+"' "
    cQuery+="   AND "
    cQuery+="   Z61_CODIGO<>'"+cCodigo+"' "

    If Select("QRYZ61") <> 0
		QRYZ61->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ61"

    lRetorno:=QRYZ61->(!Eof())
    
    aadd(aRetorno,{lRetorno,QRYZ61->Z61_CODIGO})

Return aRetorno

/*/{Protheus.doc} vldGrid
    (Valida os dado da grid)
    @type  Static Function
    @author Willian Wamser
    @since 15/02/2024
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
    Local oModelGrid := oModelPad:GetModel('Z62DETAIL')
    Local cAnoIniCab := oModelPad:GetValue('Z61MASTER', 'Z61_ANOINI')
    Local cAnoFimCab := oModelPad:GetValue('Z61MASTER', 'Z61_ANOFIM')
      
    //Percorrendo a grid com os itens
    For nLinha := 1 To oModelGrid:Length()

        //Posicionando na linha atual
        oModelGrid:GoLine(nLinha)
 
        If !oModelGRID:IsDeleted()
            
            If(oModelPad:GetValue('Z62DETAIL', 'Z62_ANOINI')<cAnoIniCab)

                Help( ,, 'Help',,"O ano inicial no item "+cValToChar(nLinha)+" da grid não pode ser menor que o ano inicial do cabeçalho.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano inicial no item "+cValToChar(nLinha)+" da grid."} )
                lRetorno:=.F.
                Exit

            ElseIf(!Empty(cAnoFimCab) .and. cAnoFimCab<>''  .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOINI')>cAnoFimCab)
                
                Help( ,, 'Help',,"O ano inicial no item "+cValToChar(nLinha)+" da grid não pode ser maior que o ano final do cabeçalho.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano inicial no item "+cValToChar(nLinha)+" da grid."})
                lRetorno:=.F.
                Exit
            
            ElseIf((Empty(oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')) .or. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')=='') .and. !Empty(cAnoFimCab) .and. cAnoFimCab<>'' )

                Help( ,, 'Help',,"O ano final no item "+cValToChar(nLinha)+" da grid não pode ser vazio, pois o ano final do cabeçalho está preenchido.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano final no item "+cValToChar(nLinha)+" da grid."} )
                lRetorno:=.F.
                Exit

            ElseIf(!Empty(oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')) .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')<>'' .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')<cAnoIniCab)
                
                Help( ,, 'Help',,"O ano final no item "+cValToChar(nLinha)+" da grid não pode ser menor que o ano inicial do cabeçalho.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano final no item "+cValToChar(nLinha)+" da grid."} )
                lRetorno:=.F.
                Exit
            
            ElseIf(!Empty(oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')) .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')<>'' .and. !Empty(cAnoFimCab) .and. cAnoFimCab<>''  .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')>cAnoFimCab)
                Help( ,, 'Help',,"O ano final no item "+cValToChar(nLinha)+" da grid não pode ser maior que o ano final do cabeçalho.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano final no item "+cValToChar(nLinha)+" da grid."})
                lRetorno:=.F.
                Exit
            
            ElseIf(!Empty(oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')) .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM')<>'' .and. oModelPad:GetValue('Z62DETAIL', 'Z62_ANOINI')>oModelPad:GetValue('Z62DETAIL', 'Z62_ANOFIM'))
                
                Help( ,, 'Help',, "O ano inicial no item "+cValToChar(nLinha)+" da grid não pode ser maior que o ano final no item.", 1, 0,.F.,,,,.T.,{"Ajuste o conteúdo do campo ano inicial no item "+cValToChar(nLinha)+" da grid."})
                lRetorno:=.F.
                Exit

            EndIf
        EndIf

    Next

    FWRestRows(aSaveLines)
    
Return lRetorno

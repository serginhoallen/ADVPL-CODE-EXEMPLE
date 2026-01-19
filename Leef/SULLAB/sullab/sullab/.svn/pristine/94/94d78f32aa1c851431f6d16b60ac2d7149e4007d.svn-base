#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA019  | Autor | Samuel Schneider    | Data 02/05/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Grupo Aprovacao Pricing.      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA019()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SULLAB - PRICING	                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA019()


   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro de Grupo de Aprovadores Pricing"       
	Private cChaveAux := ""
 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "ZP6" )
	
   	//Setando Filtro         
	oBrowse:SetDescription("Cadastro de Grupo de Aprovadores Pricing")
	oBrowse:DisableReport()
	
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)
 
Return    

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Samuel Schneider    | Data 14/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Cricao do menu MVC                                         ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA019()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	//Adicionando opções
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA019' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA019' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA019' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA019' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return aRotina


/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 14/02/2019   ||
||-------------------------------------------------------------------------||
|| Descricao |  Model 				                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA019()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'ZP6',,)
	Local aTrigger  := {}
	
	aadd(aTrigger,{'ZP6_GRPAPR','ZP6_DESC','SAL->AL_DESC',.T.,"SAL",2,'xFilial("SAL")+M->ZP6_GRPAPR',Nil,'01',oStPai})
	U_CreateTrigger(aTrigger) //Cria os Gatilhos 
	
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA019m',, {|oModel| SULA019V(oModel) } )
	oModel:SetDescription('Aprovadores Pricing')
	
	
	
	oModel:AddFields('ZP6MASTER',/*cOwner*/,oStPai, {|oModel|A019LOAD(oModel)} )
	
	//Define a chave primaria utilizada pelo modelo
	oModel:SetPrimaryKey({'ZP6_FILIAL', 'ZP6_GRPAPR' })
	
	//Setando as descrições
	oModel:SetDescription('Aprovadores Pricing')
	oModel:GetModel('ZP6MASTER'):SetDescription('Aprovadores Pricing')	
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | ViewDef  | Autor |Samuel Schneider      | Data 02/05/2019  ||
||-------------------------------------------------------------------------||
|| Descricao | ViewDef 				                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA019()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/  
Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef()
	Local oStPai	:= FWFormStruct(2, "ZP6")
	
	// Cria o objeto de View
	oView := FWFormView():New()
	
	// Define qual o Modelo de dados será utilizado
	oView:SetModel(oModel)
	
    //Adicionando os campos do cabeÃ§alho e o grid dos filhos
    oView:AddField('VIEW_ZP6',oStPai,'ZP6MASTER')
    
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'PAI', 100)
	
	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView('VIEW_ZP6','PAI')
	oView:EnableTitleView('VIEW_ZP6','Aprovadores Pricing')
    oView:SetViewProperty('VIEW_ZP6' , 'SETCOLUMNSEPARATOR', {10})
	
    //Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})
                                                               
Return oView     
             
/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A019LOAD  | Autor |Samuel Schneider      | Data 02/05/2019  ||
||-------------------------------------------------------------------------||
|| Descricao |  Load do Model		                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA019()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

//Esta função será executada no inicio do carregamento da tela, 
Static Function A019LOAD( oModel )
	Local lRet      := .T.
	Local oModelZMD := oModel:GetModel( 'ZP6MASTER' )
	
	cChaveAux := ZP6->ZP6_GRPAPR
 
Return(lRet)

//-------------------------------------------------------------------
// Validações ao salvar registro
// Input: Model
// Retorno: Se erros foram gerados ou não
//-------------------------------------------------------------------
Static Function SULA019V( oModel )
	Local lRet      := .T.
	Local oModelZP6 := oModel:GetModel('ZP6MASTER')
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
 
	//Capturar o conteudo dos campos
 	Local cChave	:= oModelZP6:GetValue('ZP6_GRPAPR')
	Local cDescri	:= oModelZP6:GetValue('ZP6_DESC')
	
	Begin Transaction
		
		if nOpc == 3      //Validação específica para inclusão
			If(ZP6->(dbSeek(xFilial('ZP6')+cChave)))
				if cChaveAux != cChave
					SFCMsgErro("O Código "+Alltrim(cChave)+" ja foi utilizado!","SULA019")
					lRet := .F.
				Endif
			Endif
        EndIf
        
		if nOpc == 3 .or. nOpc == 4 //Validações para inclusão e alteração
			
			dbSelectArea('ZP6')
			ZP6->(dbSetOrder(1))
			ZP6->(dbGoTop())
			
			
			if Empty(cChave)
				SFCMsgErro("O campo Código é obrigatório!","SULA019")
				lRet := .F.
			Endif
			                          
			if Empty(cDescri)
				SFCMsgErro("O campo descrição é obrigatório!","SULA019")
				lRet := .F.
			Endif
			
		Endif
		
		if !lRet
			DisarmTransaction()
		Endif
		
	End Transaction
	
	RestArea(aArea)
	
	FwModelActive( oModelZP6, .T. )
	
Return lRet
#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA008  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Propriedade de Máquina.       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA006()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Financeiro Fibra                                            ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA008()

   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro de Propriedade de M�quina"       
	Private cTitle := "Propriedade de M�quina"       
	Private cChaveAux := ""
 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("ZPM")
	
   	//Setando Filtro         
	oBrowse:SetDescription( cCadastro )
	oBrowse:DisableReport()
	
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)
    
Return    

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do menu MVC                                        ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA008()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	//Adicionando opções
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA008' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA008' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA008' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA008' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA008()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'ZPM',,)
	
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA008m',, {|oModel| SULA008V(oModel) } )
	oModel:SetDescription(cTitle)
	
	oModel:AddFields('ZPMMASTER',/*cOwner*/,oStPai, {|oModel|A008LOAD(oModel)} )
	
	//Define a chave primaria utilizada pelo modelo
	oModel:SetPrimaryKey({'ZPM_FILIAL', 'ZPM_COD' })
	
	//Setando as descrições
	oModel:SetDescription('Propriedade de M�quina')
	oModel:GetModel('ZPMMASTER'):SetDescription(cTitle)	
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA008()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef() //FWLoadModel('SULA008',/*bPre*/ ,/*bPost*/ , )
	Local oStPai	:= FWFormStruct(2, "ZPM")
	
	// Cria o objeto de View
	oView := FWFormView():New()
	
	// Define qual o Modelo de dados será utilizado
	oView:SetModel(oModel)
	
    //Adicionando os campos do cabeÃ§alho e o grid dos filhos
    oView:AddField('VIEW_ZPM',oStPai,'ZPMMASTER')
    
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'PAI', 100)
	
	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView('VIEW_ZPM','PAI')
	oView:EnableTitleView('VIEW_ZPM',cTitle)
    oView:SetViewProperty('VIEW_ZPM' , 'SETCOLUMNSEPARATOR', {10})
	
    //Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})
                                                               
Return oView     
             
/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA008()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

//Esta função será executada no inicio do carregamento da tela, 
Static Function A008LOAD( oModel )
	Local lRet      := .T.
	Local oModelZPM := oModel:GetModel( 'ZPMMASTER' )
	
	cChaveAux := ZPM->ZPM_COD
 
Return(lRet)

//-------------------------------------------------------------------
// Validações ao salvar registro
// Input: Model
// Retorno: Se erros foram gerados ou não
//-------------------------------------------------------------------
Static Function SULA008V( oModel )
	Local lRet      := .T.
	Local oModelZPM := oModel:GetModel('ZPMMASTER')
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
 
	//Capturar o conteudo dos campos
 	Local cChave	:= oModelZPM:GetValue('ZPM_COD')
	Local cDescri	:= oModelZPM:GetValue('ZPM_DESC')
	
	Begin Transaction
		
		if nOpc == 3      //Validação específica para inclusão
			If(ZPM->(dbSeek(xFilial('ZPM')+cChave)))
				if cChaveAux != cChave
					SFCMsgErro("O c�digo "+Alltrim(cChave)+" ja foi utilizado!","SULA008")
					lRet := .F.
				Endif
			Endif
        EndIf
        
		if nOpc == 3 .or. nOpc == 4 //Validações para inclusão e alteração
			
			dbSelectArea('ZPM')
			ZPM->(dbSetOrder(1))
			ZPM->(dbGoTop())
			
			
			if Empty(cChave)
				SFCMsgErro("O campo c�digo � obrigat�rio!","SULA008")
				lRet := .F.
			Endif
			
			if Empty(cDescri)
				SFCMsgErro("O campo descri��o � obrigat�rio!","SULA008")
				lRet := .F.
			Endif
			
		Endif
		
		if !lRet
			DisarmTransaction()
		Endif
		
	End Transaction
	
	RestArea(aArea)
	
	FwModelActive( oModelZPM, .T. )
	
Return lRet
#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA006  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Modalidades.                  ||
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
User Function SULA006()

	u_CalcPricing()
  /*
   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro de Modalidades"       
	Private cChaveAux := ""
 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "ZMD" )
	
   	//Setando Filtro         
	oBrowse:SetDescription("Cadastro de Modalidades")
	oBrowse:DisableReport()
	
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)
   */
Return    

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do menu MVC                                        ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA006()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	//Adicionando opções
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA006' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA006' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA006' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA006' OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA006()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'ZMD',,)
	
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA006m',, {|oModel| SULA006V(oModel) } )
	oModel:SetDescription('Modalidade')
	
	oModel:AddFields('ZMDMASTER',/*cOwner*/,oStPai, {|oModel|A006LOAD(oModel)} )
	
	//Define a chave primaria utilizada pelo modelo
	oModel:SetPrimaryKey({'ZMD_FILIAL', 'ZMD_COD' })
	
	//Setando as descrições
	oModel:SetDescription('Modalidade')
	oModel:GetModel('ZMDMASTER'):SetDescription('Modalidade')	
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA006()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef() //FWLoadModel('SULA006',/*bPre*/ ,/*bPost*/ , )
	Local oStPai	:= FWFormStruct(2, "ZMD")
	
	// Cria o objeto de View
	oView := FWFormView():New()
	
	// Define qual o Modelo de dados será utilizado
	oView:SetModel(oModel)
	
    //Adicionando os campos do cabeÃ§alho e o grid dos filhos
    oView:AddField('VIEW_ZMD',oStPai,'ZMDMASTER')
    
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'PAI', 100)
	
	// Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView('VIEW_ZMD','PAI')
	oView:EnableTitleView('VIEW_ZMD','Modalidades')
    oView:SetViewProperty('VIEW_ZMD' , 'SETCOLUMNSEPARATOR', {10})
	
    //Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})
                                                               
Return oView     
             
/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA006()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   

//Esta função será executada no inicio do carregamento da tela, 
Static Function A006LOAD( oModel )
	Local lRet      := .T.
	Local oModelZMD := oModel:GetModel( 'ZMDMASTER' )
	
	cChaveAux := ZMD->ZMD_COD
 
Return(lRet)

//-------------------------------------------------------------------
// Validações ao salvar registro
// Input: Model
// Retorno: Se erros foram gerados ou não
//-------------------------------------------------------------------
Static Function SULA006V( oModel )
	Local lRet      := .T.
	Local oModelZMD := oModel:GetModel('ZMDMASTER')
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
 
	//Capturar o conteudo dos campos
 	Local cChave	:= oModelZMD:GetValue('ZMD_COD')
	Local cDescri	:= oModelZMD:GetValue('ZMD_DESC')
	
	Begin Transaction
		
		if nOpc == 3      //Validação específica para inclusão
			If(ZMD->(dbSeek(xFilial('ZMD')+cChave)))
				if cChaveAux != cChave
					SFCMsgErro("O Código "+Alltrim(cChave)+" ja foi utilizado!","SULA006")
					lRet := .F.
				Endif
			Endif
        EndIf
        
		if nOpc == 3 .or. nOpc == 4 //Validações para inclusão e alteração
			
			dbSelectArea('ZMD')
			ZMD->(dbSetOrder(1))
			ZMD->(dbGoTop())
			
			
			if Empty(cChave)
				SFCMsgErro("O campo Código é obrigatório!","SULA006")
				lRet := .F.
			Endif
			                          
			if Empty(cDescri)
				SFCMsgErro("O campo descrição é obrigatório!","SULA006")
				lRet := .F.
			Endif
			
		Endif
		
		if !lRet
			DisarmTransaction()
		Endif
		
	End Transaction
	
	RestArea(aArea)
	
	FwModelActive( oModelZMD, .T. )
	
Return lRet
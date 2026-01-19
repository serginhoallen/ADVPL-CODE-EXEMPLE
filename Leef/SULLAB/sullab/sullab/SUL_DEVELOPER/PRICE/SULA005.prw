#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA005  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro Simplificado de Prospects.       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA005()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Financeiro Fibra                                            ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA005()

   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro Simplificado de Prospects"       
	Private aAux := {}
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "SUS" )
	
   	//Setando Filtro         
	oBrowse:SetDescription( "Cadastro Simplificado de Prospects" )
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
|| Sintaxe   | U_SULA005()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function MenuDef()

	Local aRotina := {}

	//Adicionando opções
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA005' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA005' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA005' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA005' OPERATION MODEL_OPERATION_DELETE	ACCESS 0
	
Return aRotina

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criação do Modelo MVC                                      ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA005()                                                 || 
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStPai	:= FWFormStruct(1, 'SUS')
	Local oStFilho	:= FWFormStruct(1, 'ZMP')
	Local aZMPRel	:= {}   
	Local aTrigger  := {}
	
	aadd(aTrigger,{'ZMP_CODMOD','ZMP_DESC'  ,'ZMD->ZMD_DESC ' ,.T.,"ZMD",1,'xFilial("ZMD")+M->ZMP_CODMOD',Nil,'01',oStFilho})
	aadd(aTrigger,{'ZMP_EQUIPA','ZMP_EQPDES','SZA->ZA_EQPDES' ,.T.,"SZA",1,'xFilial("SZA")+M->ZMP_EQUIPA',Nil,'01',oStFilho})
	aadd(aTrigger,{'ZMP_PROPRI','ZMP_DESPRO','ZPM->ZPM_DESC'  ,.T.,"ZPM",1,'xFilial("ZPM")+M->ZMP_PROPRI',Nil,'01',oStFilho}) 
    
    U_CreateTrigger(aTrigger) //Cria os Gatilhos
     
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA005m', ,{ |oMod| SULA005V(oMod) } )
	
	oModel:AddFields('SUSMASTER',/*cOwner*/,oStPai, {|oModel|A005LOAD(oModel)} )
	oModel:AddGrid('ZMPDETAIL','SUSMASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner Ã© para quem pertence
    
	//Fazendo o relacionamento entre o Pai e Filho
	aAdd(aZMPRel,{'ZMP_FILIAL','US_FILIAL'})
	aAdd(aZMPRel,{'ZMP_PROSP' ,'US_COD'   })
	aAdd(aZMPRel,{'ZMP_LOJA'  ,'US_LOJA'  })
	aAdd(aZMPRel,{'ZMP_CLIENT' ,'US_CODCLI'  })
	aAdd(aZMPRel,{'ZMP_LOJACL'  ,'US_LOJACLI'})
    
   //Setando relação e ordem de filtro   
	oModel:SetRelation('ZMPDETAIL', aZMPRel, ZMP->(IndexKey(1))) //IndexKey -> quero a ordenaÃ§Ã£o e depois filtrado
	
	//Setando linha 
	oModel:GetModel('ZMPDETAIL'):SetUniqueLine({'ZMP_CODMOD'})  //Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}
	
	oModel:SetPrimaryKey( { "US_FILIAL", "US_COD","US_LOJA" } )
	
	oModel:GetModel('ZMPDETAIL'):SetUniqueLine({'ZMP_CODMOD'}) 
	
	//Setando as descrições
	oModel:SetDescription("Cadastro Simplificado de Prospects")
	oModel:GetModel('SUSMASTER'):SetDescription('Prospects')
	oModel:GetModel('ZMPDETAIL'):SetDescription('Modalidades')
    
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA005()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= FWLoadModel('SULA005',/*bPre*/ ,/*bPost*/ , )
	Local oStPai	:= FWFormStruct(2,"SUS",{|x| X3Obrigat(x) })
	Local oStFilho	:= FWFormStruct(2,"ZMP", {|x| x <> 'ZMP_CLIENT' .and. x <> 'ZMP_PROSP' .and. x <> 'ZMP_LOJACL' .and. x <> 'ZMP_LOJA'} )
	Local nAtual	:= 0
    
    //Criando a View 
    oView := FWFormView():New()   
    oView:SetModel(oModel)                     	
	
    //Adicionando os campos do cabeÃ§alho e o grid dos filhos
    oView:AddField('VIEW_SUS',oStPai,'SUSMASTER')
    oView:AddGrid('VIEW_ZMP',oStFilho,'ZMPDETAIL')
     
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('CABEC',70)
    oView:CreateHorizontalBox('GRID',30)
     
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_SUS','CABEC')
    oView:SetOwnerView('VIEW_ZMP','GRID')
     
    //Habilitando título
    oView:EnableTitleView('VIEW_SUS','Prospects')
    oView:EnableTitleView('VIEW_ZMP','Modalidades')
                                                               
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
Static Function A005LOAD( oModel )
	
	Local lRet      := .T.
	Local oModelZMP := oModel:GetModel( 'ZMPMASTER' )
	aAux := {}
	aAdd(aAux, SUS->US_COD)
	aAdd(aAux, SUS->US_LOJA)
	aAdd(aAux, SUS->US_NOME)
	aAdd(aAux, SUS->US_TIPO)
	aAdd(aAux, SUS->US_END)
	aAdd(aAux, SUS->US_EST)
	aAdd(aAux, SUS->US_MUN)	
	
Return(lRet)

//-------------------------------------------------------------------
// Validações ao salvar registro
// Input: Model
// Retorno: Se erros foram gerados ou não
//-------------------------------------------------------------------
Static Function SULA005V( oModel )

	Local lRet      := .T.
	Local oModelSUS := oModel:GetModel('SUSMASTER')
	Local oModelZMP := oModel:GetModel('ZMPMASTER')
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
	Local aDados	:= {}
	Local aCpos		:= {} 
	
	//Capturar o conteudo dos campos
	aAdd(aDados, oModelSUS:GetValue('US_COD'))
	aAdd(aCpos, X3Titulo('US_COD'))	
	aAdd(aDados, oModelSUS:GetValue('US_LOJA'))
	aAdd(aCpos, X3Titulo('US_LOJA'))	
	aAdd(aDados, oModelSUS:GetValue('US_NOME'))
	aAdd(aCpos, X3Titulo('US_NOME'))	
	aAdd(aDados, oModelSUS:GetValue('US_TIPO'))
	aAdd(aCpos, X3Titulo('US_TIPO'))	
	aAdd(aDados, oModelSUS:GetValue('US_END'))
	aAdd(aCpos, X3Titulo('US_END'))	
	aAdd(aDados, oModelSUS:GetValue('US_EST'))
	aAdd(aCpos, X3Titulo('US_EST'))	
	aAdd(aDados, oModelSUS:GetValue('US_MUN'))
	aAdd(aCpos, X3Titulo('US_MUN'))	
	
	Begin Transaction
		        
		if nOpc == 3 .or. nOpc == 4 //Validações para inclusão e alteração
			
			dbSelectArea('SUS')       	
			SUS->( dbSetOrder(1) )
			SUS->( dbGoTop() )
			
			If SUS->( dbSeek(xFilial('SUS')+aDados[1]+aDados[2]) )  //Se encontrar o registro, é Alteração
			   /*		
				If aAux[1]+aAux[2] != aDados[1]+aDados[2]
					SFCMsgErro("O Código: "+ aDados[1] +" Loja: "+ aDados[2] +" ja foi utilizado!","SULA006")
					lRet := .F.
				EndIf
				*/
			EndIf
			
				
			For nI := 1 To Len(aDados)
				If Empty( aDados[nI] )
					SFCMsgErro("Há campos obrigatórios não preenchidos.","SULA006")
					lRet := .F.
					Exit
				EndIf                    
			Next nI
		
		Endif
		
		if !lRet
			DisarmTransaction()
		Endif
		
	End Transaction
	
	RestArea(aArea)
	
	FwModelActive( oModelSUS, .T. )
	
Return lRet

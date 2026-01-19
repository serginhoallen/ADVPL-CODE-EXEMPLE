#Include 'Totvs.ch' 
#include "fwmvcdef.ch"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA007  | Autor | Gregory Araujo      | Data 07/02/2018    ||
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
User Function SULA007()

   	Local aArea		:= GetArea()
	
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Cadastro Cliente x Modalidades"     
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "SA1" )
	
   	//Setando Filtro         
	oBrowse:SetDescription( "Cadastro Cliente x Modalidades" )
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
	ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA007' OPERATION MODEL_OPERATION_VIEW	ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION 'VIEWDEF.SULA007' OPERATION MODEL_OPERATION_INSERT	ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA007' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE "Excluir"    ACTION 'VIEWDEF.SULA007' OPERATION MODEL_OPERATION_DELETE	ACCESS 0
	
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
	Local oStPai	:= FWFormStruct(1, 'SA1')
	Local oStFilho	:= FWFormStruct(1, 'ZMP')
	Local aZMPRel	:= {}         
	
	Private aAux := {} 
	
	aadd(aTrigger,{'ZMP_CODMOD','ZMP_DESC'  ,'ZMD->ZMD_DESC ' ,.T.,"ZMD",1,'xFilial("ZMD")+M->ZMP_CODMOD',Nil,'01',oStFilho})
	aadd(aTrigger,{'ZMP_EQUIPA','ZMP_EQPDES','SZA->ZA_EQPDES' ,.T.,"SZA",1,'xFilial("SZA")+M->ZMP_EQUIPA',Nil,'01',oStFilho})
	aadd(aTrigger,{'ZMP_PROPRI','ZMP_DESPRO','ZPM->ZPM_DESC'  ,.T.,"ZPM",1,'xFilial("ZPM")+M->ZMP_PROPRI',Nil,'01',oStFilho}) 
    
    U_CreateTrigger(aTrigger) //Cria os Gatilhos
     
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('SULA007m', ,{ |oMod| SULA007V(oMod) } )
	
	oModel:AddFields('SA1MASTER',/*cOwner*/,oStPai,{|oModel|A007LOAD(oModel)})
	oModel:AddGrid('ZMPDETAIL','SA1MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner Ã© para quem pertence
    
	//Fazendo o relacionamento entre o Pai e Filho
	aAdd(aZMPRel,{'ZMP_CLIENT','A1_COD'})
	aAdd(aZMPRel,{'ZMP_LOJACL','A1_LOJA'})
    
   //Setando relação e ordem de filtro   
	oModel:SetRelation('ZMPDETAIL', aZMPRel, ZMP->(IndexKey(1)) ) //IndexKey -> quero a ordenaÃ§Ã£o e depois filtrado
	
	//Setando linha 
	oModel:GetModel('ZMPDETAIL'):SetUniqueLine({'ZMP_CODMOD'} )  //Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}
	
	oModel:SetPrimaryKey( { "A1_FILIAL", "A1_COD","US_LOJA" } )

	//Setando as descrições
	oModel:SetDescription("Cadastro Cliente x Modalidades")
	oModel:GetModel('SA1MASTER'):SetDescription('Cliente')
	oModel:GetModel('ZMPDETAIL'):SetDescription('Modalidades')
    
	
Return oModel

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | MenuDef  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA007()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
Static Function ViewDef()

	Local oView
	Local oModel	:= FWLoadModel('SULA007',/*bPre*/,/*bPost*/,)
	Local oStPai	:= FWFormStruct(2,"SA1",{|x| X3Obrigat(x) }) 	   
	Local oStFilho	:= FWFormStruct(2,"ZMP", {|x| x <> 'ZMP_PROSP' .AND. x <> 'ZMP_LOJA' .AND. x <> 'ZMP_CLIENT' .AND. x <> 'ZMP_LOJACL'})
	Local nAtual	:= 0
    
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)
	
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_SA1',oStPai, 'SA1MASTER')
    oView:AddGrid('VIEW_ZMP',oStFilho,'ZMPDETAIL')
     
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('CABEC',70)
    oView:CreateHorizontalBox('GRID',30) 
     
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_SA1','CABEC')
    oView:SetOwnerView('VIEW_ZMP','GRID') 
     
    //Habilitando título
    oView:EnableTitleView('VIEW_SA1','Cliente')
    oView:EnableTitleView('VIEW_ZMP','Modalidades')
    
    oView:SetViewProperty( 'VIEW_ZMP', "ENABLEDCOPYLINE",  {VK_F12} ) //COPIA LINHA - Samuel Schneider
                                                               
Return oView  
  
/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A007LOAD  | Autor | Gregory Araujo      | Data 07/02/2018   ||
||-------------------------------------------------------------------------||
|| Descricao |  Criacao da visao MVC                                       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_A007LOAD()                                                ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/   
//Esta função será executada no inicio do carregamento da tela, 
Static Function A007LOAD( oModel )

	Local lRet      := .T.
	Local oModelZMP := oModel:GetModel( 'ZMPMASTER' )
	aAux := {}
	aAdd(aAux, SA1->A1_COD)
	aAdd(aAux, SA1->A1_LOJA)
	aAdd(aAux, SA1->A1_NOME)
	aAdd(aAux, SA1->A1_TIPO)
	aAdd(aAux, SA1->A1_END)
	aAdd(aAux, SA1->A1_EST)
	aAdd(aAux, SA1->A1_MUN)	
	
Return(lRet) 
//-------------------------------------------------------------------
// Validações ao salvar registro
// Input: Model
// Retorno: Se erros foram gerados ou não
//-------------------------------------------------------------------
Static Function SULA007V( oModel )
	Local lRet      := .T.
	Local oModelSUS := oModel:GetModel('SA1MASTER')
	Local oModelZMP := oModel:GetModel('ZMPMASTER')
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
 
	Local nOpc      := oModel:GetOperation()
	Local aArea     := GetArea()
	Local aDados	:= {}
	Local aCpos		:= {} 
	
	//Capturar o conteudo dos campos
	aAdd(aDados, oModelSUS:GetValue('A1_COD'))
	aAdd(aCpos, X3Titulo('A1_COD'))	
	aAdd(aDados, oModelSUS:GetValue('A1_LOJA'))
	aAdd(aCpos, X3Titulo('A1_LOJA'))	
	aAdd(aDados, oModelSUS:GetValue('A1_NOME'))
	aAdd(aCpos, X3Titulo('A1_NOME'))	
	aAdd(aDados, oModelSUS:GetValue('A1_NREDUZ'))
	aAdd(aCpos, X3Titulo('A1_NREDUZ'))	
	aAdd(aDados, oModelSUS:GetValue('A1_TIPO'))
	aAdd(aCpos, X3Titulo('A1_TIPO'))	
	aAdd(aDados, oModelSUS:GetValue('A1_END'))
	aAdd(aCpos, X3Titulo('A1_END'))	
	aAdd(aDados, oModelSUS:GetValue('A1_EST'))
	aAdd(aCpos, X3Titulo('A1_EST'))	
	aAdd(aDados, oModelSUS:GetValue('A1_MUN'))
	aAdd(aCpos, X3Titulo('A1_MUN'))	
	
   	Begin Transaction
	 	if nOpc == 3 .or. nOpc == 4 //Valida��es para inclus�o e altera��o
			
			dbSelectArea('SA1')       	
			SA1->( dbSetOrder(1) )
			SA1->( dbGoTop() )
			
			If SA1->( dbSeek(xFilial('SA1')+aDados[1]+aDados[2]) )  //Se encontrar o registro, � Altera��o
			   /*		
				If aAux[1]+aAux[2] != aDados[1]+aDados[2]
					SFCMsgErro("O C�digo: " + aDados[1] +" Loja: "+ aDados[2] +" ja foi utilizado!","SULA006")
					lRet := .F.
				EndIf
				*/
			EndIf
			
			For nI := 1 To Len(aDados)
				If Empty( aDados[nI] )
					SFCMsgErro("H� campos obrigat�rios n�o preenchidos.","SULA006")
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
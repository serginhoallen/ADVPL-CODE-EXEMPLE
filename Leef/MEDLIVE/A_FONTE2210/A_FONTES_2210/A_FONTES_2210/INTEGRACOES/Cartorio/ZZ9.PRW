#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  


                       
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : ZZ9                                                         ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 14/01/2022                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Mbrowser Beneficiamento                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Carima geral                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
User Function ZZ9()


	Local cCadastro	:= "LOG Cartorio"

Private aRotina	:= {}

aADD( aRotina, { "Pesquisar" ,"AxPesqui"  , 0, 1 } )
aADD( aRotina, { "Visualizar","AxVisual"  , 0, 2 } )
//aADD( aRotina, { "Inclusão"  ,"AxInclui"  , 0, 3 } )
//aADD( aRotina, { "Alterar"	 ,"AxAltera"  , 0, 4 } )
//aADD( aRotina, { "Exclusão"  ,"AxDeleta"  , 0, 5 } )
	
dbSelectArea("ZZ9")
ZZ9->(dbSetOrder(1))
AxCadastro("ZZ9", cCadastro)

/*

// Declaração de variaval
Local oBrowse         
//Private  aRotina := MenuDef()

//Instânciando FWMBrowse - Somente com dicionário de dados
oBrowse := FWMBrowse():New()           
oBrowse:SetMenuDef('ZZ9')	                  
//Setando a tabela de cadastro de Autor/Interprete
oBrowse:SetAlias("ZZ9")
//Setando a descrição da rotina
oBrowse:SetDescription("LOG")   
	
//Ativa a Browse
oBrowse:Activate()
*/
Return

Static function MenuDef()
Local aRot := {}
	
//Adicionando opções
ADD OPTION aRot TITLE 'Visualizar' 				ACTION 	'VIEWDEF.ZZ9' 	OPERATION MODEL_OPERATION_VIEW   ACCESS 0 // OPERATION 1
//ADD OPTION aRot TITLE 'Incluir'		            ACTION 	'VIEWDEF.MZZ9MVC' 	OPERATION MODEL_OPERATION_INSERT ACCESS 0 // OPERATION 5
//ADD OPTION aRot TITLE 'Alterar'				    ACTION 	'VIEWDEF.MZZ9MVC' 	OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
//ADD OPTION aRot TITLE 'Excluir'  				ACTION 	'VIEWDEF.MZZ9MVC' 	OPERATION MODEL_OPERATION_DELETE ACCESS 0 // OPERATION 5
Return aRot                                            
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : ModelDef											           ±±
±± Autor 	: Leandro Souza Santos										   ±±
±± Data 	: 29/01/2018                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina que cria o modelo de dad   	                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso      : Portal Protheus                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruZZ9 	:= FWFormStruct( 1, 'ZZ9' )	    // Cria as estruturas a serem usadas na View
Local oModel	:= Nil 							// Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('ZZ9')

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'ZZ9MASTER', /*cOwner*/, oStruZZ9 )
oModel:SetPrimaryKey({ 'ZZ9_FILIAL', 'ZZ9_PREFIX','ZZ9_NUM','ZZ9_PARCEL'})

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'LOG' ) //Item pedido

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'ZZ9MASTER' ):SetDescription( "LOG" ) 		//Item pedido

// Retorna o Modelo de dados                               
Return oModel                                               
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : ViewDef											           ±±
±± Autor 	: Leandro Souza Santos										   ±±
±± Data 	: 29/01/2018                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina que cria o VIEW				                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso      : Portal Protheus                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                                                          
Static Function ViewDef()
// Declaração de variavel
Local oModel	:= 	ModelDef()		            // Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruZZ9	:= 	FWFormStruct( 2, 'ZZ9' )	// Cria as estruturas a serem usadas na View

oView := FWFormView():New()	// Cria o objeto de View
oView:SetModel(oModel)		// Define qual Modelo de dados será utilizado				

oView:AddField('VIEW_ZZ9', oStruZZ9, 'ZZ9MASTER' )	// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)


oView:CreateHorizontalBox( 'SUPERIOR'  , 100 )
// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_ZZ9', 'SUPERIOR' )		
     
oView:EnableTitleView('VIEW_ZZ9','LOG')

Return oView      

//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//Variáveis Estáticas
Static cTitulo := ""

/*/{Protheus.doc} FB002TI
Exemplo de Modelo 1 para cadastro de Artistas
@author Paulo
@since 14/12/2021
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FB002TI()
/*/

User Function FB002TI()
	Local aArea   := GetArea()
	Local oBrowse
	Local cFunBkp := FunName()


	
	SetFunName("FB002TI")

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	//Setando a tabela de cadastro de Autor/Interprete
	oBrowse:SetAlias("ZZ1")

	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)

	//Legendas
	//oBrowse:AddLegend( "ZZ1->ZZ1_COD <= '000005'", "GREEN",    "Menor ou igual a 5" )
	//oBrowse:AddLegend( "ZZ1->ZZ1_COD >  '000005'", "RED",    "Maior que 5" )

	//Filtrando
	//oBrowse:SetFilterDefault("ZZ1->ZZ1_COD >= '000000' .And. ZZ1->ZZ1_COD <= 'ZZZZZZ'")

	//Ativa a Browse
	oBrowse:Activate()

	SetFunName(cFunBkp)
	RestArea(aArea)
Return Nil

/*---------------------------------------------------------------------*
 | Func:  MenuDef                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  31/07/2016                                                   |
 | Desc:  Criação do menu MVC                                          |
 *---------------------------------------------------------------------*/
 
Static Function MenuDef()
    Local aRot := {}
    	Private bValsxe := {||fValsxe() }
    //Adicionando opções
    ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.FB002TI' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
    ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.FB002TI' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
    ADD OPTION aRot TITLE 'Confere Valor'    ACTION    'FWAlertSuccess("Proximo Numero " + U_CRIASXE(ZZ1->ZZ1_TABELA,ZZ1->ZZ1_CAMPO) , "Sucesso")'      OPERATION 6                      ACCESS 0 //OPERATION X
    ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.FB002TI' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
    ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.FB002TI' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
 
Return aRot
 
/*---------------------------------------------------------------------*
 | Func:  ModelDef                                                     |
 | Autor: Daniel Atilio                                                |
 | Data:  31/07/2016                                                   |
 | Desc:  Criação do modelo de dados MVC                               |
 *---------------------------------------------------------------------*/
 
Static Function ModelDef()
    //Criação do objeto do modelo de dados
    Local oModel := Nil
     
    //Criação da estrutura de dados utilizada na interface
    Local oStZZ1 := FWFormStruct(1, "ZZ1")
     
    //Editando características do dicionário
    oStZZ1:SetProperty('ZZ1_COD',   MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
    oStZZ1:SetProperty('ZZ1_COD',   MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'GetSXENum("ZZ1", "ZZ1_COD")'))         //Ini Padrão
    oStZZ1:SetProperty('ZZ1_FILIAL',   MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'GetSXENum("ZZ1", "ZZ1_COD")'))         //Ini Padrão
    //oStZZ1:SetProperty('ZZ1_DESC',  MODEL_FIELD_VALID,   FwBuildFeature(STRUCT_FEATURE_VALID,   'Iif(Empty(M->ZZ1_DESC), .F., .T.)'))   //Validação de Campo
    //oStZZ1:SetProperty('ZZ1_DESC',  MODEL_FIELD_OBRIGAT, Iif(RetCodUsr()!='000000', .T., .F.) )                                         //Campo Obrigatório
     
    //Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
    oModel := MPFormModel():New("FB002TIM",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
     
    //Atribuindo formulários para o modelo
    oModel:AddFields("FORMZZ1",/*cOwner*/,oStZZ1)
     
    //Setando a chave primária da rotina
    oModel:SetPrimaryKey({'ZZ1_FILIAL','ZZ1_COD'})
     
    //Adicionando descrição ao modelo
    oModel:SetDescription("Modelo de Dados do Cadastro "+cTitulo)
     
    //Setando a descrição do formulário
    oModel:GetModel("FORMZZ1"):SetDescription("Formulário do Cadastro "+cTitulo)
Return oModel
 
/*---------------------------------------------------------------------*
 | Func:  ViewDef                                                      |
 | Autor: Daniel Atilio                                                |
 | Data:  31/07/2016                                                   |
 | Desc:  Criação da visão MVC                                         |
 *---------------------------------------------------------------------*/
 
Static Function ViewDef()
    Local aStruZZ1    := ZZ1->(DbStruct())
     
    //Criação do objeto do modelo de dados da Interface do Cadastro de Autor/Interprete
    Local oModel := FWLoadModel("FB002TI")
     
    //Criação da estrutura de dados utilizada na interface do cadastro de Autor
    Local oStZZ1 := FWFormStruct(2, "ZZ1")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'SZZ1_NOME|SZZ1_DTAFAL|'}
     
    //Criando oView como nulo
    Local oView := Nil
 
    //Criando a view que será o retorno da função e setando o modelo da rotina
    oView := FWFormView():New()
    oView:SetModel(oModel)
     
    //Atribuindo formulários para interface
    oView:AddField("VIEW_ZZ1", oStZZ1, "FORMZZ1")
     
    //Criando um container com nome tela com 100%
    oView:CreateHorizontalBox("TELA",100)
     
    //Colocando título do formulário
    oView:EnableTitleView('VIEW_ZZ1', 'Dados - '+cTitulo )  
     
    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk({||.T.})
     
    //O formulário da interface será colocado dentro do container
    oView:SetOwnerView("VIEW_ZZ1","TELA")
     
    /*
    //Tratativa para remover campos da visualização
    For nAtual := 1 To Len(aStruZZ1)
        cCampoAux := Alltrim(aStruZZ1[nAtual][01])
         
        //Se o campo atual não estiver nos que forem considerados
        If Alltrim(cCampoAux) $ "ZZ1_COD;"
            oStZZ1:RemoveField(cCampoAux)
        EndIf
    Next
    */
Return oView


//-------------------------------------------------------------------
User Function FB002TIM()
// COMP011M É o ID do modelo de dados de Autores/Interpretes
Return Verifica()


//-------------------------------------------------------------------
Static Function Verifica()
	Local aParam     := PARAMIXB
	Local xRet       := .T.
	Local oObj       := aParam[1]
	Local cIdPonto   := aParam[2]
	Local cIdModel   := IIf( oObj<> NIL, oObj:GetId(), aParam[3] )
	Local cClasse    := IIf( oObj<> NIL, oObj:ClassName(), '' )

	Local nLinha     := 0
	Local nQtdLinhas := 0
	Local cMsg       := ''

	If cClasse == 'FWFORMGRID'
	EndIf

	If     cIdPonto ==  'MODELPOS'

	ElseIf cIdPonto ==  'FORMPOS'
		iF M->ZZ1_TAMANH> tamsx3('ZZ1_CAMPO')[1]
			Help( ,, 'Help',, 'Valor digitado no campo tamanho maior que o valor da SX3', 1, 0 )
			xRet:=.F.
		ENDIF
		iF Len(AllTrim(M->ZZ1_VLMIN))>M->ZZ1_TAMANH
			Help( ,, 'Help',, 'Valor digitado no campo Valor min maior que o o tamanho definido', 1, 0 )
			xRet:=.F.
		ElseIf Len(AllTrim(M->ZZ1_VLMAX))>M->ZZ1_TAMANH
			Help( ,, 'Help',, 'Valor digitado no campo Valor Max maior que o o tamanho definido', 1, 0 )
			xRet:=.F.
		ENDIF
	ElseIf cIdPonto ==  'FORMLINEPRE'
		If aParam[5] == 'DELETE'
		EndIf
	ElseIf cIdPonto ==  'FORMLINEPOS'
	ElseIf cIdPonto ==  'MODELCOMMITTTS'
	ElseIf cIdPonto ==  'MODELCOMMITNTTS'
	ElseIf cIdPonto ==  'FORMCOMMITTTSPOS'
	ElseIf cIdPonto ==  'MODELCANCEL'
	ElseIf cIdPonto ==  'BUTTONBAR'
	ElseIf cIdPonto ==  'MODELVLDACTIVE'
	ElseIf cIdPonto ==  'MENUDEF'
	EndIf
Return xRet

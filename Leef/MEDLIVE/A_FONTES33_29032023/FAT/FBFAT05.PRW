//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
//Variáveis Estáticas
/*/{Protheus.doc} FBCNT05
Função para cadastros
@author Paulo Soares
@since 25/05/2022
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FBCNT04()
    @obs Os campos chave usado entre cabeçalho e grid são:
/*/
User Function FBFAT05()
	Local aFBFAT05  := GetArea()
	Local oBrowse
	Local cFunBkp := FunName()
	Private bX5_CHAVE := {|| fX5_CHAVE() }
	STATIC cTitulo :="Motivos Operação "

	SetFunName("FBFAT05")

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	//Setando a tabela de cadastro de Autor/Interprete
	oBrowse:SetAlias("SX5")
	oBrowse:SetMenuDef('FBFAT05')
	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)
	oBrowse:SetMenuDef('FBFAT05')
	oBrowse:SetFilterDefault("SX5->X5_TABELA == 'Z8'")
	//Ativa a Browse
	oBrowse:Activate()

	SetFunName(cFunBkp)
	RestArea(aFBFAT05)
Return Nil

/*---------------------------------------------------------------------*
 | Func:  ModelDef                                                     |
 | Autor: Paulo Soares                                                |
 | Data:  31/05/2022                                                   |
 | Desc:  Criação do modelo de dados MVC                               |
*---------------------------------------------------------------------*/
Static Function ModelDef()
	//Criação do objeto do modelo de dados
	Local oModel := Nil
	//Criação da estrutura de dados utilizada na interface
	Local oStSX5 := FWFormStruct(1, "SX5")
	oStSX5:RemoveField('X5_DESCSPA')
	oStSX5:RemoveField('X5_DESCENG')
	//Editando características do dicionário
	oStSX5:SetProperty('X5_TABELA',   MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
	oStSX5:SetProperty('X5_TABELA',    MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  '"Z8"'))       //Ini Padrão

	oStSX5:SetProperty('X5_CHAVE',   MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
	oStSX5:SetProperty('X5_CHAVE',    MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'Eval(bX5_CHAVE)'))       //Ini Padrão
	//Campo Obrigatório

	//Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
	oModel := MPFormModel():New("FBFAT05M",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/)

	//Atribuindo formulários para o modelo
	oModel:AddFields("FORMSX5",/*cOwner*/,oStSX5)

	//Setando a chave primária da rotina
	oModel:SetPrimaryKey({'X5_FILIAL','X5_TABELA','X5_CHAVE'})

	//Adicionando descrição ao modelo
	oModel:SetDescription("Cadastro "+cTitulo)

	//Setando a descrição do formulário
	oModel:GetModel("FORMSX5"):SetDescription("Formulário do Cadastro "+cTitulo)
Return oModel
/*---------------------------------------------------------------------*
 | Func:  ViewDef                                                      |
 | Autor: Paulo Soares                                                |
 | Data:  31/07/2022                                                  |
 | Desc:  Criação da visão MVC                                         |
*---------------------------------------------------------------------*/
Static Function ViewDef()

	//Criação do objeto do modelo de dados da Interface do Cadastro de Autor/Interprete
	Local oModel := FWLoadModel("FBFAT05")

	//Criação da estrutura de dados utilizada na interface do cadastro de Autor
	Local oStSX5 := FWFormStruct(2, "SX5")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'SZZ1_NOME|SZZ1_DTAFAL|'}

	//Criando oView como nulo
	Local oView := Nil
	oStSX5:RemoveField('X5_DESCSPA')
	oStSX5:RemoveField('X5_DESCENG')
	//Criando a view que será o retorno da função e setando o modelo da rotina
	oView := FWFormView():New()
	oView:SetModel(oModel)

	//Atribuindo formulários para interface
	oView:AddField("VIEW_SX5", oStSX5, "FORMSX5")

	//Criando um container com nome tela com 100%
	oView:CreateHorizontalBox("TELA",100)

	//Colocando título do formulário
	oView:EnableTitleView('VIEW_SX5', 'Dados - '+cTitulo )

	//Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})

	//O formulário da interface será colocado dentro do container
	oView:SetOwnerView("VIEW_SX5","TELA")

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

Static Function MenuDef()
	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.FBFAT05' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.FBFAT05' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.FBFAT05' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.FBFAT05' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
Return aRot

Static Function fX5_CHAVE()
	Local cX5_CHAVE:=' '
	Local aArea  := GetArea()
	Local cWhere := "%X5_TABELA = 'Z8' AND   SUBSTRING(X5_CHAVE,1,2)= '" +ZZ8-> ZZ8_OPER + "'%"


	if SELECT("SQL_SX5")>0
		dbselectarea("SQL_SX5")
		SQL_SX5->(DbCloseArea())
	endif
	//Construindo a consulta
	BeginSql Alias "SQL_SX5"
		//		//COLUMN CAMPO AS DATE //Deve se usar isso para transformar o campo em data
		SELECT
			MAX(X5_CHAVE) AS X5_CHAVE
		FROM
			%table:SX5% SX5
		WHERE
			X5_FILIAL = %xFilial:SX5%
			AND %Exp:cWhere%
			AND SX5.%notDel%
	EndSql
	//Enquanto houver registros
	While ! SQL_SX5->(EoF())
		If Empty(SQL_SX5->X5_CHAVE)
			cX5_CHAVE:=ZZ8-> ZZ8_OPER+'0001'
		Else
			cX5_CHAVE:=Soma1(SQL_SX5->X5_CHAVE)
		EndIf
		SQL_SX5->(DbSkip())
	EndDo

	// tratamento para evitar erro 
	If Empty(cX5_CHAVE)
		cX5_CHAVE:=ZZ8-> ZZ8_OPER+'0001'
	EndIf
	SQL_SX5->(DbCloseArea())
	RestArea(aArea)

Return cX5_CHAVE

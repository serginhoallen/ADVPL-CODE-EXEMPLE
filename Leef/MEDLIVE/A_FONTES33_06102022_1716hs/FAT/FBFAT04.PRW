//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
//Variáveis Estáticas
Static cTitulo := "Regras bloqueios operações"
/*/{Protheus.doc} FBCNT04
Função para cadastros de Abastecimentos dos veículos
@author Paulo Soares
@since 13/09/2020
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FBCNT04()
    @obs Os campos chave usado entre cabeçalho e grid são:
/*/
User Function FBFAT04(cTipo,cOper,aGrupoUsuario,cJustificativa,bCallCenter)
	Local aArea   := GetArea()
	Local oBrowse
	Local bRet:=.T.
	Local nX:=0

	DEFAULT cTipo :='0'
	DEFAULT aGrupoUsuario:= {}
	DEFAULT bCallCenter:=.F.
	If cTipo='0'
		//Cria um browse para a ZZ8
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias("ZZ8")
		oBrowse:SetDescription(cTitulo)
		oBrowse:SetMenuDef('FBFAT04')
		oBrowse:Activate()
	else
		DbSelectArea("ZZ8")
		DbSetOrder(1)
		IF ZZ8->(MsSeek(xFilial("ZZ8") + cOper))

			If bCallCenter.AND.Empty(cJustificativa)
				If Pergunte( "FBFAT04", .T. )
					cJustificativa:=MV_PAR01
				else
					cJustificativa:=' '
				EndIf
			EndIf
			If Empty(cJustificativa)
				FWAlertInfo("Atenção, Informe o motivo da operação do item  " +  cOper + " para prosseguir." ,  "ATENÇÃO")
				bRet:=.F.
			EndIf
			If bRet
				bRet:=.F.
				While !ZZ8->(Eof()) .and. ZZ8->(ZZ8_FILIAL + ZZ8_OPER) == xFilial("ZZ8") + cOper
					For nX:=1 to Len(aGrupoUsuario)
						If Alltrim(ZZ8->ZZ8_GRUPO) = AllTrim(aGrupoUsuario[nX])
							bRet:=.T.
							Exit // Sai do For
						EndIf
					Next  nX
					If ZZ8->ZZ8_USERLI= __cUserID.and.!bRet
						bRet:=.T.
					EndIf
					If bRet
						Exit // Sai do While
					ENDIF
					ZZ8->(DbSkip())
				EndDo
				If bRet=.F.
					FWAlertInfo("Usuario sem permissão para usar  esta operação, entre em contato com o setor Fiscal" , "ATENÇÃO")
				ENDIF
			EndIf
		else
			// Não tem regra cadatrada
			bRet:=.T.
		EndIf
	EndIf
	RestArea(aArea)
Return bRet
Static Function MenuDef()
	Local aRot := {}
	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.FBFAT04' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.FBFAT04' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.FBFAT04' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.FBFAT04' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Cad. Justificativas'    ACTION 'U_FBFAT05'  OPERATION 6 ACCESS 0
Return aRot
Static Function ModelDef()
	//Na montagem da estrutura do Modelo de dados, o cabeçalho filtrará e exibirá somente 3 campos, já a grid irá carregar a estrutura inteira conforme função fModStruct
	Local oModel      := NIL
	Local oStruCab     := FWFormStruct(1, 'ZZ8', {|cCampo| AllTRim(cCampo) $ "ZZ8_OPER"})
	Local oStruGrid := fModStruct()
	Local aZZ8Rel:={}
	Local aGatilhos := {}
	Local nAtual    := 0

	oStruCab:SetProperty('ZZ8_OPER',   MODEL_FIELD_VALID,   FwBuildFeature(STRUCT_FEATURE_VALID,   'ExistCpo("ZZ8", M->ZZ8_OPER)'))      //Validação de Campo


	//Adicionando um gatilho, do BM_GRUPO para o BM_DESC
	aAdd(aGatilhos, FWStruTriggger(    "ZZ8_GRUPO",;                                //Campo Origem
	"ZZ8_GPNOME",;                                 //Campo Destino
	"StaticCall(FBFAT04, fGrupo)",;             //Regra de Preenchimento
	.F.,;                                       //Irá Posicionar?
	"",;                                        //Alias de Posicionamento
	0,;                                         //Índice de Posicionamento
	'',;                                        //Chave de Posicionamento
	NIL,;                                       //Condição para execução do gatilho
	"01");                                      //Sequência do gatilho
	)
	//Adicionando um gatilho, do BM_GRUPO para o BM_DESC
	aAdd(aGatilhos, FWStruTriggger(    "ZZ8_USERLI",;                                //Campo Origem
	"ZZ8_NOME",;                                 //Campo Destino
	"StaticCall(FBFAT04, fGrupo)",;             //Regra de Preenchimento
	.F.,;                                       //Irá Posicionar?
	"",;                                        //Alias de Posicionamento
	0,;                                         //Índice de Posicionamento
	'',;                                        //Chave de Posicionamento
	NIL,;                                       //Condição para execução do gatilho
	"01");                                      //Sequência do gatilho
	)

	//Percorrendo os gatilhos e adicionando na Struct
	For nAtual := 1 To Len(aGatilhos)
		oStruGrid:AddTrigger(    aGatilhos[nAtual][01],; //Campo Origem
		aGatilhos[nAtual][02],; //Campo Destino
		aGatilhos[nAtual][03],; //Bloco de código na validação da execução do gatilho
		aGatilhos[nAtual][04])  //Bloco de código de execução do gatilho
	Next



	//Monta o modelo de dados, e na Pós Validação, informa a função fValidGrid
	oModel := MPFormModel():New('FBFAT04M', /*bPreValidacao*/, /**/, /*bCommit*/, /*bCancel*/ )

	//Agora, define no modelo de dados, que terá um Cabeçalho e uma Grid apontando para estruturas acima
	oModel:AddFields('MdFieldZZ8', NIL, oStruCab)
	oModel:AddGrid('MdGridZZ8', 'MdFieldZZ8', oStruGrid, , )

	//Monta o relacionamento entre Grid e Cabeçalho, as expressões da Esquerda representam o campo da Grid e da direita do Cabeçalho
	aAdd(aZZ8Rel, {'ZZ8_FILIAL','xFilial("ZZ8")'} )
	aAdd(aZZ8Rel, {'ZZ8_OPER',    'ZZ8_OPER'})
	oModel:SetRelation('MdGridZZ8', aZZ8Rel, ZZ8->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado

	//Definindo outras informações do Modelo e da Grid
	oModel:GetModel("MdGridZZ8"):SetMaxLine(9999)
	oModel:SetDescription("Atualização Controle de Combustível")
	oModel:SetPrimaryKey({"ZZ8_FILIAL", "ZZ8_OPER"})

Return oModel

Static Function ViewDef()
	//Na montagem da estrutura da visualização de dados, vamos chamar o modelo criado anteriormente, no cabeçalho vamos mostrar somente 3 campos, e na grid vamos carregar conforme a função fViewStruct
	Local oView        := NIL
	Local oModel    := FWLoadModel('FBFAT04')
	Local oStruCab  := FWFormStruct(2, "ZZ8", {|cCampo| AllTRim(cCampo) $ "ZZ8_OPER"})
	Local oStruGRID := fViewStruct()

	//Define que no cabeçalho não terá separação de abas (SXA)
	oStruCab:SetNoFolder()

	//Cria o View
	oView:= FWFormView():New()
	oView:SetModel(oModel)

	//Cria uma área de Field vinculando a estrutura do cabeçalho com MDFieldZAF, e uma Grid vinculando com MdGridZAF
	oView:AddField('VIEW_ZZ8', oStruCab, 'MdFieldZZ8')
	oView:AddGrid ('GRID_ZZ8', oStruGRID, 'MdGridZZ8' )

	//O cabeçalho (MAIN) terá 25% de tamanho, e o restante de 75% irá para a GRID
	oView:CreateHorizontalBox("MAIN", 25)
	oView:CreateHorizontalBox("GRID", 75)

	//Vincula o MAIN com a VIEW_ZAF e a GRID com a GRID_ZAF
	oView:SetOwnerView('VIEW_ZZ8', 'MAIN')
	oView:SetOwnerView('GRID_ZZ8', 'GRID')
	oView:EnableControlBar(.T.)

	//Define o campo incremental da grid como o ZAF_ITEM
	oView:AddIncrementField('GRID_ZZ8', 'ZZ8_ITEM')
Return oView

//Função chamada para montar o modelo de dados da Grid
Static Function fModStruct()
	Local oStruct
	oStruct := FWFormStruct(1, 'ZZ8')
Return oStruct

//Função chamada para montar a visualização de dados da Grid
Static Function fViewStruct()
	Local cCampoCom := 'ZZ8_OPER'
	Local oStruct

	//Irá filtrar, e trazer todos os campos, menos os que tiverem na variável cCampoCom
	oStruct := FWFormStruct(2, "ZZ8", {|cCampo| !(Alltrim(cCampo) $ cCampoCom)})
Return oStruct


/*---------------------------------------------------------------------*
 | Func:  fGrupo                                                       |
 | Desc:  Função para chamar Gatilho , não funcionou os gatilhos pelo configurador |
*---------------------------------------------------------------------*/

Static Function fGrupo()
	Local cRetorno
	If Alltrim(__ReadVar)=='M->ZZ8_USERLI'
		cRetorno  := UsrRetName(M->ZZ8_USERLI)
	ElseIF Alltrim(__ReadVar)=='M->ZZ8_GRUPO'
		cRetorno  := GrpRetName(M->ZZ8_GRUPO)
	EndIf
Return cRetorno



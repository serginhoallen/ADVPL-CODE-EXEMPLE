#Include 'Totvs.ch'
#Include 'FWMVCDEF.ch'

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA017  | Autor | Samuel Schneider    | Data 14/02/2019    ||
||-------------------------------------------------------------------------||
|| Descricao |  Browse da tabela Cadastro de Manutenções.			       ||
||-------------------------------------------------------------------------||
|| Sintaxe   | U_SULA017()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA017()
	Local oBrowse
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('ZE5')
	oBrowse:SetDescription('Cadastro de Manutenções')
	oBrowse:Activate()
	Return
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | MenuDef  | Autor | Samuel Schneider    | Data 26/03/2019    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Cricao da MenuDef		                                   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA017()                                                  ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SULA017' OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SULA017' OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SULA017' OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SULA017' OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SULA017' OPERATION 8 ACCESS 0
	ADD OPTION aRotina TITLE 'Copiar'     ACTION 'VIEWDEF.SULA017' OPERATION 9 ACCESS 0

	Return aRotina
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | ModelDef  | Autor | Samuel Schneider    | Data 26/03/2019   ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Cricao da ModelDef		                                   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA017()                                                  ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function ModelDef()
	Local oModel
	Local oStruZE5 := FWFormStruct(1,"ZE5")
	Local oStruZE6 := FWFormStruct(1,"ZE6")
	Local aTrigger := {}

	aadd(aTrigger,{'ZE5_CODMAQ','ZE5_DESCMA','SZA->ZA_EQPDES' ,.T.,"SZA",1,'xFilial("SZA")+M->ZE5_CODMAQ',Nil,'01',oStruZE5})
	aadd(aTrigger,{'ZE6_CONSUM','ZE6_DESCON','SB1->B1_DESC '  ,.T.,"SB1",1,'xFilial("SB1")+M->ZE6_CONSUM',Nil,'01',oStruZE6})
	aadd(aTrigger,{'ZE6_CONSUM','ZE6_VALOR','U_UltimaCompra(M->ZE6_CONSUM)[2]',.F.,"",,'',Nil,'02',oStruZE6})
	aadd(aTrigger,{'ZE6_CONSUM','ZE6_DTULTC','U_UltimaCompra(M->ZE6_CONSUM)[3]',.F.,"",,'',Nil,'03',oStruZE6})
	//aadd(aTrigger,{'ZE6_CONSUM','ZE6_VALOR' ,'SB1->B1_CUSTD ' ,.T.,"SB1",1,'xFilial("SB1")+M->ZE6_CONSUM',Nil,'02',oStruZE6})

	U_CreateTrigger(aTrigger) //Cria os Gatilhos

	oModel := MPFormModel():New("MD_MANUTENCAO")
	oModel:SetDescription("Cadastro de Manutenção")
	oModel:addFields('MASTERZE5',,oStruZE5)
	oModel:addGrid('DETAILZE6','MASTERZE5',oStruZE6)

	oModel:getModel('MASTERZE5'):SetDescription('Formulário')
	oModel:getModel('DETAILZE6'):SetDescription('Itens')

	oModel:SetRelation("DETAILZE6", ;
		{{"ZE6_FILIAL",'xFilial("ZE6")'},;
		{"ZE6_CODMAQ","ZE5_CODMAQ"  }}, ;
		ZE6->(IndexKey(1)))

	oModel:GetModel('DETAILZE6'):SetUniqueLine({"ZE6_CONSUM"})
	oModel:SetPrimaryKey({'ZE5_FILIAL','ZE5_CODMAQ'})

	Return oModel
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | ViewDef  | Autor | Samuel Schneider    | Data 26/03/2019    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Cricao da View		                                       ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA017()                                                  ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
Static Function ViewDef()
	Local oModel := ModelDef()
	Local oView
	Local oStrZE5:= FWFormStruct(2, 'ZE5')
	Local oStrZE6:= FWFormStruct(2, 'ZE6')

	oStrZE6:RemoveField('ZE6_CODMAQ')

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField('FORMULARIO' , oStrZE5,'MASTERZE5' )
	oView:AddGrid('GRID'        , oStrZE6,'DETAILZE6')

	oView:CreateHorizontalBox( 'BOX_FORMULARIO', 30)
	oView:CreateHorizontalBox( 'BOX_GRID', 70)

	oView:SetOwnerView('FORMULARIO','BOX_FORMULARIO')
	oView:SetOwnerView('GRID','BOX_GRID')

	oView:AddIncrementField('GRID',"ZE6_ITEM")

	Return oView
#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'

Static cTitulo := "Cadastro de Curvas"

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | SULA011    | Autor: Samuel Schneider|    | Data | 06/02/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Cadastro de Curva de Preço								   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|  													       |||
|||-----------+------------------------------------------------------------|||
||| Retorno   |											         		   |||
|||-----------+------------------------------------------------------------|||
|||  Uso      |                                                            |||
|||-----------+------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                           |||
|||-------------+--------+-------------------------------------------------|||
||| Programador      | Data     | Motivo da Alteracao                      |||
|||-------------+--------+-------------------------------------------------|||
|||-------------+--------+-------------------------------------------------|||
|============================================================================|
|============================================================================|*/

User Function SULA011()

    Local aArea   := GetArea()
    Local oBrowse
    /*
    oBrowse := FWMBrowse():New()
    oBrowse:SetAlias("ZA1")
    oBrowse:SetDescription(cTitulo)
    oBrowse:AddLegend( "ZA1->ZA1_MSBLQD > DATE() .OR. empty(ZA1->ZA1_MSBLQD)", "GREEN")
    oBrowse:AddLegend( "ZA1->ZA1_MSBLQD = DATE() ", "RED")
    oBrowse:Activate()
    */
    //U_exchangeClass()


    RestArea(aArea)

    Return Nil

    /*
    |============================================================================|
    |============================================================================|
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Funcao    | MenuDef  | Autor: Samuel Schneider |   | Data |06/02/19    |||
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Descricao | Criação dos Menus									       |||
    |||-----------+------------------------------------------------------------|||
    ||| Sintaxe   |                                                            |||
    |||-----------+------------------------------------------------------------|||
    ||| Parametros|															   |||
    |||-----------+------------------------------------------------------------|||
    ||| Retorno   | 											 			   |||
    |||-----------+------------------------------------------------------------|||
    |============================================================================|
    |============================================================================|*/

Static Function MenuDef()

    Local aRot := {}

    ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.SULA011' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
    ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.SULA011' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
    ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.SULA011' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
    ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.SULA011' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5

    Return aRot

    /*
    |============================================================================|
    |============================================================================|
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Funcao    | ModelDef| Autor: Samuel Schneider |   | Data |06/02/19     |||
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Descricao | Criação da modelo MVC   							       |||
    |||-----------+------------------------------------------------------------|||
    ||| Sintaxe   |                                                            |||
    |||-----------+------------------------------------------------------------|||
    ||| Parametros|															   |||
    |||-----------+------------------------------------------------------------|||
    ||| Retorno   | 											 			   |||
    |||-----------+------------------------------------------------------------|||
    |============================================================================|
    |============================================================================|*/
Static Function ModelDef()

    Local oModel       := Nil
    Local oStPai       := FWFormStruct(1, 'ZA1')
    Local oStFilho     := FWFormStruct(1, 'ZA2')
    Local aZA2Rel      := {}
    Local bPOSCom     := {|oModel|A011POS(oModel)}

    //ModeloPai
    //oStPai:SetProperty('ZA1_CURVA',    MODEL_FIELD_WHEN,   FwBuildFeature(STRUCT_FEATURE_WHEN,    '.T.'))                             //Modo de Edição
    oStPai:SetProperty('ZA1_CURVA',    MODEL_FIELD_OBRIGAT, .T.)       															      //Validação de Campo
    //oStPai:SetProperty('ZA1_CURVA',    MODEL_FIELD_VALID,  FwBuildFeature(STRUCT_FEATURE_VALID,  '!ExistCpo("ZA1", M->ZA1_CURVA)'))   //Ini Padrão

    oStPai:SetProperty('ZA1_DESCR',    MODEL_FIELD_WHEN,   FwBuildFeature(STRUCT_FEATURE_WHEN,    '.T.'))							   //Modo de Edição

    oStPai:SetProperty('ZA1_TIPO',    MODEL_FIELD_OBRIGAT, .T.)       														       //Validação de Campo

    //ModeloFilho
    oStFilho:SetProperty('ZA2_TIPO',    MODEL_FIELD_OBRIGAT, .T. )                                                                     //Campo Obrigatório
    oStFilho:SetProperty('ZA2_MARGEM',  MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_DIAS1' ,  MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_PROMO1' , MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_DIAS2' ,  MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_PROMO2' , MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_DIAS3' ,  MODEL_FIELD_OBRIGAT, .T. )
    //oStFilho:SetProperty('ZA2_PROMO3' , MODEL_FIELD_OBRIGAT, .T. )


    oModel := MPFormModel():New('SULA011M',,bPOSCom,,)
    oModel:AddFields('ZA1MASTER',/*cOwner*/,oStPai)
    oModel:AddGrid('ZA2DETAIL','ZA1MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence

    oModel:SetRelation("ZA2DETAIL", {{"ZA2_FILIAL", "FwXFilial('ZA2')"}, {"ZA2_CURVA", "ZA1_CURVA"}}, ZA2->(IndexKey( 1 )))

    oModel:GetModel('ZA2DETAIL'):SetUniqueLine({"ZA2_TIPO"})

    oModel:SetPrimaryKey({'ZA1_FILIAL','ZA1_CURVA'})

    oModel:SetDescription("Cadastro de Curvas")

    oModel:GetModel('ZA1MASTER'):SetDescription('Cadastro')
    oModel:GetModel('ZA2DETAIL'):SetDescription('Tabelas')

    Return oModel

    /*
    |============================================================================|
    |============================================================================|
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Funcao    | ViewDef  | Autor: Samuel Schneider |   | Data |06/02/19    |||
    |||-----------+---------+-------+------------------------+------+----------|||
    ||| Descricao | Criação da visão MVC  							 	       |||
    |||-----------+------------------------------------------------------------|||
    ||| Sintaxe   |                                                            |||
    |||-----------+------------------------------------------------------------|||
    ||| Parametros|															   |||
    |||-----------+------------------------------------------------------------|||
    ||| Retorno   | 											 			   |||
    |||-----------+------------------------------------------------------------|||
    |============================================================================|
    |============================================================================|*/
Static Function ViewDef()

    Local oView         := Nil
    Local oModel        := FWLoadModel('SULA011')
    Local oStPai        := FWFormStruct(2, 'ZA1')
    Local oStFilho      := FWFormStruct(2, 'ZA2')

    oView := FWFormView():New()
    oView:SetModel(oModel)

    oView:AddField('VIEW_ZA1',oStPai  ,'ZA1MASTER')
    oView:AddGrid('VIEW_ZA2' ,oStFilho,'ZA2DETAIL')

    oView:CreateHorizontalBox('CABEC',30)
    oView:CreateHorizontalBox('GRID' ,70)

    oView:SetOwnerView('VIEW_ZA1','CABEC')
    oView:SetOwnerView('VIEW_ZA2','GRID')

    oView:EnableTitleView('VIEW_ZA1','Cadastro')
    oView:EnableTitleView('VIEW_ZA2','Tabelas')

    oView:SetCloseOnOk({||.T.})

    oStFilho:RemoveField('ZA2_CURVA')

    Return oView

    /*---------------------------------------------------------------------------
    -----------------------------------------------------------------------------
    || Programa  | A011POS | Autor | Samuel Schneider    | Data /02/2018       ||
    ||-------------------------------------------------------------------------||
    || Descricao |  Apos confimar cadastro	           						   ||
    ||-------------------------------------------------------------------------||
    || Sintaxe   | U_SULA011()                                                 ||
    ||-------------------------------------------------------------------------||
    || Parametros|                                                             ||
    ||-------------------------------------------------------------------------||
    || Retorno   | Nenhum                                                      ||
    -----------------------------------------------------------------------------
    ---------------------------------------------------------------------------*/

Static Function A011POS( oModel )
    Local lRet      := .T.
    Local oModelZE1 := oModel:GetModel('ZA1MASTER')
    Local nOpc      := oModel:GetOperation()
    Local cChave    := oModelZE1:GetValue('ZA1_CURVA')
    Local cTmpAlias := GetNextAlias()
    Local aErro     := {}
    Local cMsg      := "Registro Vinculado ao(s) Cadastro(s):"+CRLF

    FWSaveRows()

    If nOpc == MODEL_OPERATION_DELETE
        //GRUPO DE CLIENTES
        cQry := " SELECT COUNT(*) FROM "+RETSQLNAME("ACY")+" WHERE ACY_CURVA = '"+cChave+"' AND D_E_L_E_T_ <> '*' "
        dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry), cTmpAlias, .T., .T. )
        While (cTmpAlias)->(!Eof())
            aadd(aErro,{"GRUPO DE CLIENTES"})
            Exit
            (cTmpAlias)->(DbSkip())
        EndDo
        (cTmpAlias)->(DbCloseArea())
        //GRUPO DE PRODUTOS
        cQry := " SELECT COUNT(*) FROM "+RETSQLNAME("SBM")+" WHERE BM_CURVA = '"+cChave+"' AND D_E_L_E_T_ <> '*' "
        dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry), cTmpAlias, .T., .T. )
        While (cTmpAlias)->(!Eof())
            aadd(aErro,{"GRUPO DE PRODUTOS"})
            Exit
            (cTmpAlias)->(DbSkip())
        EndDo
        (cTmpAlias)->(DbCloseArea())
    EndIf

    If !Empty(aErro)
        aEval(aErro,{|bErro| cMsg += bErro[1]+CRLF})
        Help( , ,"SULA011", ,cMsg,1,0,,,,,,{ "Ação não permitida" })
        lRet := .F.
    EndIf

    FWRestRows()

    Return(lRet)





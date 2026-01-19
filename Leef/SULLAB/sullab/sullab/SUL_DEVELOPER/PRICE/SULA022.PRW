#Include 'Totvs.ch'
#include "fwmvcdef.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} function
description
@author  author
@since   date
@version version
/*/
//-------------------------------------------------------------------
User Function SULA022()

    Local aArea		:= GetArea()

    Private oBrowse
    Private aRotina := MenuDef()
    Private cCadastro := "Proposta Comercial|Pricing"
    Private cTitle    := "Proposta Comercial|Pricing"
    Private cChaveAux := ""


    oBrowse := FWMBrowse():New()
    oBrowse:SetAlias("ZP1")

    //Setando Filtro
    oBrowse:SetDescription( cCadastro )
    oBrowse:DisableReport()
    oBrowse:SetAttach( .T. )

    //Ativa objeto browse
    oBrowse:Activate()

    RestArea(aArea)
    //-------------------------------------------------------------------
    /*/{Protheus.doc} function
    description
    @author  author
    @since   date
    @version version
    /*/
    //-------------------------------------------------------------------
Static Function MenuDef()

    Local aRotina := {}

    ADD OPTION aRotina TITLE "Visualizar" ACTION 'VIEWDEF.SULA022' OPERATION MODEL_OPERATION_VIEW	ACCESS 0

    Return aRotina
    //-------------------------------------------------------------------
    /*/{Protheus.doc} function
    description
    @author  author
    @since   date
    @version version
    /*/
    //-------------------------------------------------------------------
Static Function ModelDef()

    Local oModel  := Nil

    Local cCpoZP1	:= "ZP1_PROPOS|ZP1_PREVIS|ZP1_CODCLI|ZP1_MODALI|ZP1_FAMILI"
    Local bCpoZP1	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP1}

    Local cCpoZP2E	:= "ZP2_CODEXA|ZP2_DESEXA|ZP2_ROTINA|ZP2_FILIAL"
    Local bCpoExa   := {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP2E}

    Local cCpoZP5	:= "ZP5_CODEQP|ZP5_DESEQP|ZP5_QUANTI|ZP5_VALOR|ZP5_NUMSER|ZP5_FILIAL"
    Local bCpoEqp	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP5}

    Local cCpoZP2C	:= "ZP2_CODCON|ZP2_DESPRO|ZP2_TIPO|ZP2_QTDVEN|ZP2_UNITAL|ZP2_SUBTOT|ZP2_FILIAL"
    Local bCpoCon	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP2C}

    Local cCpoZP3	:= "ZP3_CODACE|ZP3_DESACE|ZP3_QTDVEN|ZP3_PRCVEN|ZP3_TOTAL|ZP3_FILIAL"
    Local bCpoAce	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP3}

    Local cCpoZP4	:= "ZP4_CODEQP|ZP4_DESEQP|ZP4_QUANTI|ZP4_VLREQP|ZP4_SUBTOT|ZP4_FILIAL"
    Local bCpoTot	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP4}

    //Local oStrCAB := FWFormStruct(1,"ZP1",bCpoZP1) //CABECALHO
    Local oStrCAB := FWFormStruct(1,"ZP1") //CABECALHO
    Local oStrExa := FWFormStruct(1,"ZP2",bCpoExa) //EXAMES
    Local oStrEqp := FWFormStruct(1,"ZP5",bCpoEqp) //EQUIPAMENTOS
    Local oStrCon := FWFormStruct(1,"ZP2",bCpoCon) //CONSUMIVEIS
    Local oStrAce := FWFormStruct(1,"ZP3",bCpoAce) //ACESSORIOS
    Local oStrTot := FWFormStruct(1,"ZP4",bCpoTot) //TOTAIS

    oModel := MPFormModel():New('SULA020M',,/*bPos*/,/*bCommit*/)
    oModel:AddFields('ZP1MASTER',/*cOwner*/,oStrCAB,,,)

    oModel:AddGrid('ZP2DETAIL_EXAMES'      ,'ZP1MASTER',oStrExa,/*bLinePre*/,/*bLinePost*/,/*bPre - Grid Inteiro*/ ,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/{|oModel|LoadExam(oModel)}) //cOwner é para quem pertence
    oModel:AddGrid('ZP5DETAIL_EQUIPAMENTOS','ZP1MASTER',oStrEqp,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
    oModel:AddGrid('ZP2DETAIL_CONSUMIVEIS' ,'ZP1MASTER',oStrCon,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence

    oModel:AddGrid('ZP3DETAIL_ACESSORIOS'  ,'ZP1MASTER',oStrAce,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
    oModel:AddGrid('ZP4DETAIL_TOTAL'      ,'ZP1MASTER',oStrTot,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence

    oModel:SetRelation( 'ZP2DETAIL_EXAMES',      { { "ZP2_FILIAL", "FwXFilial('ZP2')" },;
        { "ZP2_PROPOS" , "ZP1_PROPOS" },;
        { "ZP2_PREVIS" , 'ZP1_PREVIS' }},;
        ZP2->( IndexKey( 1 ) ) )

    oModel:SetRelation( 'ZP5DETAIL_EQUIPAMENTOS',{ { "ZP5_FILIAL", "FwXFilial('ZP5')" },;
        { "ZP5_PROPOS" , "ZP1_PROPOS" },;
        { "ZP5_PREVIS" , 'ZP1_PREVIS' }},;
        ZP5->( IndexKey( 1 ) ) )
    oModel:SetRelation( 'ZP2DETAIL_CONSUMIVEIS', { { "ZP2_FILIAL", "FwXFilial('ZP2')" },;
        { "ZP2_PROPOS" , "ZP1_PROPOS" },;
        { "ZP2_PREVIS" , 'ZP1_PREVIS' }},;
        ZP2->( IndexKey( 1 ) ) )
    oModel:SetRelation( 'ZP3DETAIL_ACESSORIOS',  { { "ZP3_FILIAL", "FwXFilial('ZP3')" },;
        { "ZP3_PROPOS" , "ZP1_PROPOS" },;
        { "ZP3_PREVIS" , 'ZP1_PREVIS' }},;
        ZP3->( IndexKey( 1 ) ) )
    oModel:SetRelation( 'ZP4DETAIL_TOTAL',       { { "ZP4_FILIAL", "FwXFilial('ZP4')" },;
        { "ZP4_PROPOS" , "ZP1_PROPOS" },;
        { "ZP4_PREVIS" , 'ZP1_PREVIS' }},;
        ZP4->( IndexKey( 1 ) ) )

    oModel:SetPrimaryKey({'ZP1_FILIAL','ZP1_PROPOS','ZP1_PREVIS'})

    oModel:GetModel('ZP1MASTER'):SetDescription('Proposta Comercial | Pricing')
    oModel:GetModel('ZP2DETAIL_EXAMES'):SetDescription('Exames')
    oModel:GetModel('ZP5DETAIL_EQUIPAMENTOS'):SetDescription('Equipamentos')
    oModel:GetModel('ZP2DETAIL_CONSUMIVEIS'):SetDescription('Consumiveis')
    oModel:GetModel('ZP3DETAIL_ACESSORIOS'):SetDescription('Acessorios')
    oModel:GetModel('ZP4DETAIL_TOTAL'):SetDescription('Totais')

    oModel:GetModel('ZP2DETAIL_EXAMES'):setUniqueLine({"ZP2_CODEXA"})





    Return oModel
    //-------------------------------------------------------------------
    /*/{Protheus.doc} function
    description
    @author  author
    @since   date
    @version version
    /*/
    //-------------------------------------------------------------------
Static Function ViewDef()

    Local oView     := Nil
    Local oModel    := FWLoadModel('SULA022')

    Local cCpoZP1	:= "ZP1_PROPOS|ZP1_PREVIS|ZP1_CODCLI|ZP1_MODALI|ZP1_FAMILI"
    Local bCpoZP1	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP1}

    Local cCpoZP2E	:= "ZP2_CODEXA|ZP2_DESEXA|ZP2_ROTINA|ZP2_FILIAL"
    Local bCpoExa   := {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP2E}

    Local cCpoZP5	:= "ZP5_CODEQP|ZP5_DESEQP|ZP5_QUANTI|ZP5_VALOR|ZP5_NUMSER|ZP5_FILIAL"
    Local bCpoEqp	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP5}

    Local cCpoZP2C	:= "ZP2_CODCON|ZP2_DESPRO|ZP2_TIPO|ZP2_QTDVEN|ZP2_UNITAL|ZP2_SUBTOT|ZP2_FILIAL"
    Local bCpoCon	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP2C}

    Local cCpoZP3	:= "ZP3_CODACE|ZP3_DESACE|ZP3_QTDVEN|ZP3_PRCVEN|ZP3_TOTAL|ZP3_FILIAL"
    Local bCpoAce	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP3}

    Local cCpoZP4	:= "ZP4_CODEQP|ZP4_DESEQP|ZP4_QUANTI|ZP4_VLREQP|ZP4_SUBTOT|ZP4_FILIAL"
    Local bCpoTot	:= {|cCampo| AllTrim(cCampo)+"|" $ cCpoZP4}

    //Local oStrCAB := FWFormStruct(2,"ZP1",bCpoZP1) //CABECALHO
    Local oStrCAB := FWFormStruct(2,"ZP1") //CABECALHO
    Local oStrExa := FWFormStruct(2,"ZP2",bCpoExa) //EXAMES
    Local oStrEqp := FWFormStruct(2,"ZP5",bCpoEqp) //EQUIPAMENTOS
    Local oStrCon := FWFormStruct(2,"ZP2",bCpoCon) //CONSUMIVEIS
    Local oStrAce := FWFormStruct(2,"ZP3",bCpoAce) //ACESSORIOS
    Local oStrTot := FWFormStruct(2,"ZP4",bCpoTot) //TOTAIS


    //REMOVE CAMPOS CABECALHO
    RemoveCampo(@oStrCAB,'CABEC')
    //
    oView := FWFormView():New()
    oView:SetModel(oModel)

    oView:CreateHorizontalBox('CABEC',40)
    oView:CreateHorizontalBox( 'BOXFOLDER', 60)

    oView:AddField('VIEW_ZP1'    ,oStrCAB  ,'ZP1MASTER')
    oView:SetOwnerView('VIEW_ZP1','CABEC')

    oView:CreateFolder( 'FOLDER', 'BOXFOLDER')

    oView:AddGrid('VIEW_EXAMES'       ,oStrExa ,'ZP2DETAIL_EXAMES')
    oView:AddGrid('VIEW_EQUIPAMENTOS' ,oStrEqp ,'ZP5DETAIL_EQUIPAMENTOS')
    oView:AddGrid('VIEW_CONSUMIVEIS'  ,oStrCon ,'ZP2DETAIL_CONSUMIVEIS')
    oView:AddGrid('VIEW_ACESSORIOS'   ,oStrAce ,'ZP3DETAIL_ACESSORIOS')

    oView:addSheet("FOLDER","ABA1","Exames")
    oView:addSheet("FOLDER","ABA2","Equipamentos")
    oView:addSheet("FOLDER","ABA3","Consumiveis")
    oView:addSheet("FOLDER","ABA4","Acessorios")


    oView:createHorizontalBox("BOX_EXAMES"     ,100,,,"FOLDER","ABA1")
    oView:createHorizontalBox("BOX_EQUIPA"     ,100,,,"FOLDER","ABA2")
    oView:createHorizontalBox("BOX_CONSUMIVEL" ,100,,,"FOLDER","ABA3")
    oView:createHorizontalBox("BOX_ACESSORIO"  ,100,,,"FOLDER","ABA4")

    oView:SetOwnerView('VIEW_EXAMES'         ,"BOX_EXAMES")
    oView:SetOwnerView('VIEW_EQUIPAMENTOS'   ,"BOX_EQUIPA")
    oView:SetOwnerView('VIEW_CONSUMIVEIS'    ,"BOX_CONSUMIVEL")
    oView:SetOwnerView('VIEW_ACESSORIOS'     ,"BOX_ACESSORIO")

    oView:EnableTitleView('VIEW_EXAMES'        ,'Exames')
    oView:EnableTitleView('VIEW_EQUIPAMENTOS'  ,'Equipamentos')
    oView:EnableTitleView('VIEW_CONSUMIVEIS'   ,'Consumiveis')
    oView:EnableTitleView('VIEW_ACESSORIOS'    ,'Acessorios')

    oView:SetViewProperty("ZP1MASTER", "SETCOLUMNSEPARATOR", {30})

    Return oView


Static Function RemoveCampo(oObj,cTipo)
    Local aFiedls := {}
    If cTipo = 'CABEC'
        RetaFields(cTipo,@aFiedls)
        If Len(aFiedls) > 0
            For a := 1 To Len(aFiedls)
                oObj:RemoveField(aFiedls[a])
            Next a
        EndIf
    EndIf
    Return

Static Function RetaFields(cTipo,aFiedls)

    If cTipo == 'CABEC'
        aadd(aFiedls,"ZP1_STATUS")
        aadd(aFiedls,"ZP1_STAEQP")
        //aadd(aFiedls,"ZP1_USER")
        aadd(aFiedls,"ZP1_DTALTE")
        aadd(aFiedls,"ZP1_USRALT")
    EndIf

    Return

Static  Function LoadExam( oObj )

    Local aArea := GetArea()
    Local aRet := {}
    Local cTmp := ''
    Local cQuery := ''

    cTmp := GetNextAlias()
    cQuery := ""
    cQuery += " SELECT DISTINCT(ZP2_CODEXA),ZP2_DESEXA,ZP2_ROTINA FROM " + RetSqlName( 'ZP2' ) + " ZP2 "
    cQuery += " WHERE ZP2_FILIAL = '" + xFilial('ZP2') + "' "
    cQuery += " AND ZP2_PROPOS = '"+ZP1->ZP1_PROPOS+"' AND ZP2_PREVIS = '"+ZP1->ZP1_PREVIS+"' "
    cQuery += " AND ZP2.D_E_L_E_T_ = ' ' "

    dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .F., .T. )

    // Como tem o campo R_E_C_N_O_, nao é preciso informar qual o campo contem o Recno() real
    aRet := FWLoadByAlias( oObj, cTmp, 'ZP2' )

    (cTmp)->( dbCloseArea() )

    RestArea( aArea )

    Return aRet


//{IX} ================================================================================
//{IX} 000056 = User Function LEEF010()  //browser para a rotina de cadastro de empenhos.
//{IX} 000099 = Static Function MenuDef()
//{IX} 000121 = Static Function ModelDef()
//{IX} 000172 = Static Function ViewDef()
//{IX} 000208 = Static Function L010Pre(oModel)
//{IX} 000223 = Static Function L010Pos(oModel)
//{IX} 000238 = Static Function L010Com(oModel)  //Commit do dados
//{IX} 000463 = User Function LFINITEM()  //preenchimento automatico do item.
//{IX} 000491 = User Function F010SUB2()  //substituicao do produto posicionado, por outro informado.
//{IX} 000598 = Static Function F010LIST()  //Gera a listbox
//{IX} 000628 = Static Function F010GRID()   //dados para a listbox.
//{IX} 000669 = Static Function F010CLIC()  //duplo click sobre a linha do item desejado.
//{IX} 000689 = Static Function _SkSB1(_cCod)  //Atualiza a descrição do produto na grid.
//{IX} 000703 = Static Function C(nTam)
//{IX} 000722 = User Function VwFtMed  // apresenta popup com faturamentos do empenho
//{IX} 000737 = Static Function MHoBrw1()
//{IX} 000757 = Static Function MCoBrw1()
//{IX} 000797 = User Function LEEF011(_cContra)  // pega os dados dos itens da planilha chamado no gatilho
//{IX} 000878 = User Function LEEF011A(_cContra)  //Chamadas de gatilhos.
//{IX} 000938 = User Function LEEF012(_cEmp)  //Validacao do empenho. Nao pode ser duplicado.
//{IX} 000949 = user function premed  // FALTA DESENVOLVER
//{IX} 000968 = User Function LEEF013()  // Valida quantidade LIBERADA
//{IX} 001022 = User Function LEEF013A()  // Valida quantidade empenhada x total do contrato
//{IX} 001100 = static function simfrt(oModelZR)  // chama simfrete
//{IX} 001118 = USER FUNCTION ZQSITUAC(cZQNUM)
//{IX} 001150 = User Function SldLt
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RPTDEF.CH'
#INCLUDE 'parmtype.ch'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
//*******************************
// Leef - Julho/Agosto/2022
// Desenvolvimento base         - Mauro
// Finalização/Simfrete/Ajustes - Machado
//*******************************
Static cTitulo := "Cadastro de Empenhos-23/08/23"
///*/{Protheus.doc} User Function LEEF010
//Montagem do browser para a rotina de cadastro de empenhos.
//@type  Function
//@author Leef
//@since 05/06/2022
//@version version
//@param param_type, param_descr
//@return return_var, return_type, return_description
//@ample
//(examples)
//@see (links_or_references)
///*/
User Function LEEF010()  //browser para a rotina de cadastro de empenhos.
   Local aArea   := GetArea()
   Local oBrowse
   Local oStFilho := FWFormStruct(1, 'SZR')
   Local aStFilho := oStFilho:AFIELDS
   Private pZRNUM   := ascan(aStFilho, {|a| a[3]=="ZR_NUM" })
   Private pZRITEM  := ascan(aStFilho, {|a| a[3]=="ZR_ITEM"})
   Private pZRPRODUT:= ascan(aStFilho, {|a| a[3]=="ZR_PRODUT"})
   Private pZRDESCRI:= ascan(aStFilho, {|a| a[3]=="ZR_DESCRI"})
   Private pZRUM    := ascan(aStFilho, {|a| a[3]=="ZR_UM"})
   Private pZRQTCONT:= ascan(aStFilho, {|a| a[3]=="ZR_QTCONT"})
   Private pZRQUANT := ascan(aStFilho, {|a| a[3]=="ZR_QUANT"})
   Private pZRVLUNIT:= ascan(aStFilho, {|a| a[3]=="ZR_VLUNIT"})
   Private pZRVLTOT := ascan(aStFilho, {|a| a[3]=="ZR_VLTOT"})
   Private pZRQTDLIB:= ascan(aStFilho, {|a| a[3]=="ZR_QTDLIB"})
   Private pZRQUJE  := ascan(aStFilho, {|a| a[3]=="ZR_QUJE"})
   Private pZRCODSUB:= ascan(aStFilho, {|a| a[3]=="ZR_CODSUB"})
   Private pZRDATSUB:= ascan(aStFilho, {|a| a[3]=="ZR_DATSUB"})
   Private pZROPESUB:= ascan(aStFilho, {|a| a[3]=="ZR_OPESUB"})
   Private pZRTES   := ascan(aStFilho, {|a| a[3]=="ZR_TES"})
   Private pZRLOTE  := ascan(aStFilho, {|a| a[3]=="ZR_LOTE"})
   Private pZRDISPO := ascan(aStFilho, {|a| a[3]=="ZR_DISPO"})
   oBrowse := FWMBrowse():New()
   oBrowse:SetAlias("SZQ")
   oBrowse:SetDescription(cTitulo)
   oBrowse:AddLegend("Empty(ZQ_SITUAC)", "DISABLE"   ,"Sem Faturamento"      )
   oBrowse:AddLegend("ZQ_SITUAC=='1'"  , "BR_AMARELO","Parcialmente Atendido")
   oBrowse:AddLegend("ZQ_SITUAC=='2'"  , "ENABLE"    ,"Totalmente Atendido"  )
   oBrowse:Activate()
   RestArea(aArea)
Return()
///*/{Protheus.doc} Static Function MenuDef
//Adiciona as acoes.
//@type  Function
//@author Leef
//@since 05/06/2022
//@version version
//@param param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function MenuDef()
   Local aRot := {}
   // Adicionando opcoes
   ADD OPTION aRot TITLE 'Visualizar'    ACTION 'VIEWDEF.leef010' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
   ADD OPTION aRot TITLE 'Incluir'       ACTION 'VIEWDEF.leef010' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
   ADD OPTION aRot TITLE 'Alterar'       ACTION 'VIEWDEF.leef010' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
   ADD OPTION aRot TITLE 'Excluir'       ACTION 'VIEWDEF.leef010' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
   ADD OPTION aRot TITLE 'Substitui Produto' ACTION "U_F010SUB2()"    OPERATION 4           ACCESS 0
   ADD OPTION aRot TITLE 'Faturamentos'      ACTION 'U_VwFtMed()'     OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
Return(aRot)
///*/{Protheus.doc} Static Function ModelDef
//Cria o modelo do browser.
//@type  Function
//@author Leef
//@since 05/06/2022
//@version version
//@param param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function ModelDef()
   Local oModel
   Local oStPai := FWFormStruct(1, 'SZQ')
   Local oStFilho := FWFormStruct(1, 'SZR')
   Local aSZRRel := {}
   // Definicoes de campos
   oStPai:SetProperty('ZQ_NUM',  MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '.F.'))
   oStPai:SetProperty('ZQ_NUM',  MODEL_FIELD_INIT,  FwBuildFeature(STRUCT_FEATURE_INIPAD, 'GetSX8Num("SZQ","ZQ_NUM")' ))
   oStFilho:SetProperty('ZR_NUM'   , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '.F.'))
   oStFilho:SetProperty('ZR_NUM'   , MODEL_FIELD_OBRIGAT, .F.)
   oStFilho:SetProperty('ZR_QTDLIB', MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!INCLUI'))
   oStFilho:SetProperty('ZR_ITEM'  , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_PRODUT', MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_DESCRI', MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_UM'    , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_QUANT' , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_VLUNIT', MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_VLTOT' , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_TES'   , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  '!ALTERA'))
   oStFilho:SetProperty('ZR_LOTE'  , MODEL_FIELD_WHEN,  FwBuildFeature(STRUCT_FEATURE_WHEN,  'ALTERA'))
   //
   oStFilho:setProperty('ZR_DISPO' , MODEL_FIELD_WHEN,  fwBuildFeature(STRUCT_FEATURE_WHEN,  '.F.'    ))
   //
   // zq_vltot deve ser obrigatório. Alterar.
   // Na gravacao do pedido
   oStFilho:SetProperty('ZR_ITEM', MODEL_FIELD_INIT,  FwBuildFeature(STRUCT_FEATURE_INIPAD, 'U_LFINITEM()'))
   // Criando o modelo e os relacionamentos
   oModel := MPFormModel():New('leef010M', {|oModel| L010Pre(oModel)}, {|oModel| L010Pos(oModel)}, {|oModel| L010Com(oModel)}, /*cancela*/)
   oModel:AddFields('SZQMASTER',/*cOwner*/,oStPai)
   oModel:AddGrid('SZRDETAIL','SZQMASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)
   // Fazendo o relacionamento entre o Pai e Filho
   aAdd(aSZRRel, {'ZR_FILIAL', 'xFilial("SZR")'} )
   aAdd(aSZRRel, {'ZR_NUM', 'ZQ_NUM'})
   oModel:SetRelation('SZRDETAIL', aSZRRel, SZR->(IndexKey(1)))
   oModel:GetModel('SZRDETAIL'):SetUniqueLine({"ZR_FILIAL","ZR_ITEM"})
   oModel:SetPrimaryKey({})
   // Setando as descricoes
   oModel:SetDescription("Cadastro de Empenhos")
   oModel:GetModel('SZQMASTER'):SetDescription('Modelo Cabec')
   oModel:GetModel('SZRDETAIL'):SetDescription('Modelo Itens')
Return oModel
///*/{Protheus.doc} Static Function ViewDef
//Monta a view.
//@type  Function
//@author Leef
//@since 05/06/2022
//@version version
//@param param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function ViewDef()
   Local oView   := Nil
   Local oModel  := FWLoadModel('leef010')
   Local oStPai  := FWFormStruct(2, 'SZQ')
   Local oStFilho:= FWFormStruct(2, 'SZR')
   // Criando a View
   oView := FWFormView():New()
   oView:SetModel(oModel)
   // Adicionando os campos do cabecalho e o grid dos filhos
   oView:AddField('VIEW_SZQ',oStPai,'SZQMASTER')
   oView:AddGrid('VIEW_SZR',oStFilho,'SZRDETAIL')
   // Setando o dimensionamento de tamanho
   oView:CreateHorizontalBox('CABEC',30)
   oView:CreateHorizontalBox('GRID',70)
   // Amarrando a view com as box
   oView:SetOwnerView('VIEW_SZQ','CABEC')
   oView:SetOwnerView('VIEW_SZR','GRID')
   // Adiciona chamada de rotina de substituicao, dentro da view.
   oView:AddUserButton( 'Ver Faturamento', 'MAGIC_BMP', {|oModel| U_VWFTMED()} )
   // Habilitando titulo
   oView:EnableTitleView('VIEW_SZQ','Cabec')
   oView:EnableTitleView('VIEW_SZR','Itens')
   oview:GetViewStruct('SZRDETAIL'):RemoveField("ZR_NUM")
Return(oView)
///*/{Protheus.doc} L010Pre
//L010Pre
//@type  Static Function
//@author user
//@since 03/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function L010Pre(oModel)
   Local _lRet := .T.
Return(_lRet)
///*/{Protheus.doc} L010PosV
//L010PosV
//@type  Static Function
//@author user
//@since 03/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function L010Pos(oModel)
   Local _lRet := .T.
Return(_lRet)
///*/{Protheus.doc} L010Com
//Commit do dados
//@type  Static Function
//@author user
//@since 03/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function L010Com(oModel)  //Commit do dados
   Local _lRet      := .F.
   Local _aArea     := GetArea()
   Local _aAreaC5   := SZR->(GetArea())
   Local _aAreaZR   := SZR->(GetArea())
   Local oModelZR   := oModel:GetModel( 'SZRDETAIL' )
   Local _nOpc      := oModel:GetOperation()
   Local _nCont     := 0
   Local aCabec     := {}
   Local aItens     := {}
   Local aAutoAux   := {}
   Local _nQtd      := 0
   Local _nVlu      := 0
   Local _nTot      := 0
   Local _nItem     := 0
   Local _nTam      := TamSX3("C6_ITEM")[1]
   Local _cNPed     := ""
   Local _nVlAcum   := 0
   Local _nVlAcu2   := 0
   Local _cText     := ""
   Local _cText2    := ""
   Local lGeraPed   := .t.
   Local vprcanv    := 0
   Private lMsErroAuto := .F.
   Private lMsHelpAuto := .T.
   If _nOpc == 3 // Validações na inclusão.
      _lRet := .T.
   ElseIf _nOpc == 4 // Ações na alteração do empenho.
      // Monta o cabecalho do pedido.
      DbSelectArea("SA1")
      dbsetorder(1)
      dbseek(xFilial("SA1")+SZQ->ZQ_CLIENTE+SZQ->ZQ_LOJA )
      DbSelectArea("SA3")
      DbSetOrder(1)
      dbseek(xFilial("SA3")+SZQ->ZQ_VEND1)
      aCabec := {}
      aadd(aCabec, {"C5_TIPO"    ,"N"            , Nil})
      aadd(aCabec, {"C5_CLIENTE" ,SZQ->ZQ_CLIENTE, Nil})
      aadd(aCabec, {"C5_LOJACLI" ,SZQ->ZQ_LOJA   , Nil})
      aadd(aCabec, {"C5_LOJAENT" ,SZQ->ZQ_LOJA   , Nil})
      aadd(aCabec, {"C5_CLIENT"  ,SZQ->ZQ_CLIENTE, Nil})
      aAdd(aCabec, {"C5_TIPOCLI" ,sa1->a1_tipo   , Nil})
      aadd(aCabec, {"C5_CONDPAG" ,SZQ->ZQ_CONDPAG, Nil})
      aadd(aCabec, {"C5_VEND1"   ,SZQ->ZQ_VEND1  , Nil})
      aAdd(aCabec, {"C5_TPFRETE" , "C"           , Nil})
      aadd(aCabec, {"C5_MENNOTA" ,u_LimpaCE(SZQ->ZQ_MENNOTA), Nil})
      aadd(aCabec, {"C5_MENNOT1" ,u_LimpaCE(SZQ->ZQ_MENNOT1), Nil})
      aAdd(aCabec, {"C5_TIPLIB"  , "2"           , Nil})
      aAdd(aCabec, {"C5_GERAWMS" , '1'           , Nil})
      aAdd(aCabec, {"C5_VEICULO" , "000001"      , Nil})
      aAdd(aCabec, {"C5_NATUREZ" ,sa1->a1_NATUREZ, Nil})
      aadd(aCabec, {"C5_MAVISO"  ,u_LimpaCE(SZQ->ZQ_MAVISO) , Nil})
      aadd(aCabec, {"C5_MAVISOF" ,u_LimpaCE(SZQ->ZQ_MAVISOF), Nil})
      aAdd(aCabec, {"C5_MNVEND"  ,SA3->A3_NOME   , Nil})
      aAdd(aCabec, {"C5_MNOME"   ,SA1->A1_NOME   , Nil})
      aadd(aCabec, {"C5_LCCONT"  ,SZQ->ZQ_CONTRA , Nil})
      aadd(aCabec, {"C5_LCEMPE"  ,SZQ->ZQ_EMPENHO, Nil})
      _nVlAcum := 0
      For _nCont := 1 to Len(oModelZR:ADATAMODEL)
         If oModelZR:ADATAMODEL[_nCont][2]
            // Acumula o valor do atentido.
            _nVlAcum += oModelZR:ADATAMODEL[_nCont][1][1][pZRQUJE] * oModelZR:ADATAMODEL[_nCont][1][1][pZRVLUNIT]
            // Valida se foi informado quantidade liberada para a linha.
            If oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB] > 0
               // Valida se a quantidade liberada informada nao excede a quantidade ja atendida.
               If oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB] + oModelZR:ADATAMODEL[_nCont][1][1][pZRQUJE] > oModelZR:ADATAMODEL[_nCont][1][1][pZRQUANT]
                  // MsgAlert("Quantidade liberada informada, excede quantidade disponivel!", "Atencao!")
                  // Volta a quantidade liberada para zero.
                  oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB] := 0
                  oModelZR:ADATAMODEL[_nCont][1][2][pZRQTDLIB] := .T.
               Else
                  // Monta o array dos itens do pedido.
                  _nQtd := oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB]
                  _nVlu := oModelZR:ADATAMODEL[_nCont][1][1][pZRVLUNIT]
                  vprcanv:=u_ANVISA(oModelZR:ADATAMODEL[_nCont][1][1][pZRPRODUT],szq->zq_cliente, szq->zq_loja)
                  _nTot := round(_nQtd * _nVlu,2)
                  _nItem++
                  aAutoAux := {;
                  {"C6_ITEM"   ,StrZer(_nItem,_nTam)     ,Nil},;
                  {"C6_PRODUTO",oModelZR:ADATAMODEL[_nCont][1][1][pZRPRODUT] ,Nil},;
                  {"C6_QTDVEN" ,_nQtd         ,Nil},;
                  {"C6_PRCVEN" ,_nVlu         ,Nil},;
                  {"C6_VALOR"  ,_nTot         ,Nil},;
                  {"C6_TES"    ,oModelZR:ADATAMODEL[_nCont][1][1][pZRTES] ,Nil},;
                  {"C6_LCITEM" ,oModelZR:ADATAMODEL[_nCont][1][1][pZRITEM] ,Nil};
                  }
                  aAdd(aAutoAux, {"C6_QTDLIB" , _nQtd    , Nil})
                  AAdd(aAutoAux, {"C6_PRCANV" , vprcanv  , Nil}) // machado chamado 52101
                  if empty(oModelZR:ADATAMODEL[_nCont][1][1][pZRLOTE] )
                     //aAdd(aAutoAux, {"C6_REGWMS" , '3'      , Nil}) // removido por machado em 15/10/22 a pedido do carlos devido conflito com spark
                  else
                     //aAdd(aAutoAux, {"C6_REGWMS" , '1'      , Nil}) // removido por machado em 15/10/22 a pedido do carlos devido conflito com spark
                     aAdd(aAutoAux, {"C6_LOTECTL", oModelZR:ADATAMODEL[_nCont][1][1][pZRLOTE], Nil})
                  endif
                  _nQtd := 0
                  _nVlu := 0
                  _nTot := 0
                  aAdd( aItens, aAutoAux )
               EndIf
            EndIf
         EndIf
      Next _nCont
      _nItem := 0
      // Valida se a geração do pedido não excede o valor do empenho.
      _nVlAcu2 := 0
      If Len(aItens) > 0
         For _nCont := 1 to Len(aItens)
            _nVlAcu2 += round(aItens[_nCont][3][2] * aItens[_nCont][4][2],2)
         Next _nCont
         If  (_nVlAcum + _nVlAcu2) > SZQ->ZQ_VLTOT+0.01
            _cText += "Pedido não pode ser gerado!" + chr(13)+Chr(10)
            _cText += "Valor dos produtos já atendidos (R$ "+ TRANSFORM( _nVlAcum, "@E 999,999.99") +"), " + chr(13)+Chr(10)
            _cText += "mais total dos valores para a geração do pedido (R$ "+ TRANSFORM( _nVlAcu2, "@E 999,999.99") +"), " + chr(13)+Chr(10)
            _cText += "execede o valor total do empenho (R$ "+ TRANSFORM( SZQ->ZQ_VLTOT, "@E 999,999.99") +")."
            _cText2 := "Pedido não pode ser gerado."
            _lRet := .F.
            MsgAlert(_cText, "Atenção!")
         Else
            _lRet := .T.
         EndIf
      EndIf
      // Se houver itens, gera pedido.
      If Len(aItens) > 0 .And. _lRet
         Begin Transaction
            //
            lgeraped:=.t.
            //habilitar caso queiram calcular pela medição.
            //aSimFrt:=simfrt(oModelZR)
            //if !empty(aSimFrt[1])
            //   aAdd(aCabec, {"C5_TRANSP" , aSimFrt[1], Nil})
            //   aAdd(aCabec, {"C5_MJUSFRT", aSimFrt[3], Nil})
            //   aAdd(aCabec, {"C5_MMELFRT", aSimFrt[4], Nil})
            //   aAdd(aCabec, {"C5_MMELTRA", aSimFrt[5], Nil})
            //   aAdd(aCabec, {"C5_MSDIF"  , aSimFrt[6], Nil})
            //   aAdd(aCabec, {"C5_MSFRETE", aSimFrt[7], Nil})
            //else
            //   if !MsgYesNo("Gerar Pedido sem Transportadora ?", "Falta Transportadora")
            //      lgeraped:=.f.
            //   endif
            //endif
            //
            DbSelectArea("SA4")
            dbsetorder(1)
            if lgeraped
               MSExecAuto( { | x,y,z | Mata410(x,y,z) }, aCabec, aItens, 3 )
               If lMSErroAuto
                  MsgAlert("Erro na criação de pedido."+MostraErro(), "Erro!")
                  aCabec  := {}
                  aAutoAux := {}
                  aItens  := {}
                  _lRet  := .F.
                  DisarmTransaction()
                  BREAK
               Else
                  // Confirma se o pedido foi gerado.
                  DbSelectArea("SC5")
                  if sc5->c5_cliente==SZQ->ZQ_CLIENTE
                     MsgInfo("Gerado pedido: " + sc5->c5_num, "Gerado!")
                     aCabec  := {}
                     aAutoAux := {}
                     aItens  := {}
                     _lRet   := .T.
                     For _nCont := 1 to Len(oModelZR:ADATAMODEL)
                        // Atualiza a quantidade atendida.
                        oModelZR:ADATAMODEL[_nCont][1][1][pZRQUJE] := oModelZR:ADATAMODEL[_nCont][1][1][pZRQUJE] + oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB]
                        oModelZR:ADATAMODEL[_nCont][1][2][pZRQUJE] := .T.
                        // Volta a quantidade liberada para zero.
                        oModelZR:ADATAMODEL[_nCont][1][1][pZRQTDLIB] := 0
                        oModelZR:ADATAMODEL[_nCont][1][2][pZRQTDLIB] := .T.
                     NEXT
                  Else
                     MsgAlert("Erro na criação de pedido.", "Erro!")
                     _lRet   := .F.
                  EndIf
               EndIf
            ENDIF
         End Transaction
      EndIf      
   ElseIf _nOpc == 5 // Validação para exclusão de registros.
      _cNPed := ""
      cQuery := " SELECT C5_NUM "
      cQuery += " FROM  "+ RETSQLNAME("SC5") +" SC5 "
      cQuery += " WHERE SC5.C5_LCCONT = '"+ ALLTRIM(SZQ->ZQ_CONTRA) +"' "
      cQuery += " AND SC5.C5_LCEMPE = '"+ ALLTRIM(SZQ->ZQ_EMPENHO) +"' "
      cQuery += " AND SC5.D_E_L_E_T_ <> '*' "
      If Select("TMP1") <>  0
         TMP1->(DbCloseArea())
      EndIf
      // Criar nova validação para geração do pedido; 21/07/2022
      TcQuery cQuery New Alias "TMP1"
      DbSelectArea("TMP1")
      _cNPed := TMP1->C5_NUM
      TMP1->(DbCloseArea())
      If !Empty(_cNPed)
         MsgAlert("Empenho ja possui pedido. Nao pode ser excluido!!!", "Atencao!")
         _lRet := .F.
      Else
         _lRet := .T.
      EndIf
      _cNPed := ""
   EndIf
   If _lRet
      FWModelActive(oModel)
      FWFormCommit(oModel)
      U_ZQSITUAC(SZQ->ZQ_NUM)
   Else
      //Help("",1,"LEEF010",,_cText2,1)
   EndIf
   RestArea(_aAreaZR)
   RestArea(_aAreaC5)
   RestArea(_aArea)
Return(_lRet)
///*/{Protheus.doc} User Function LFINITEM
//Função para preenchimento automatico do item.
//@type  Function
//@author Leef
//@since 06/06/2022
//@version version
//@param , param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LFINITEM()  //preenchimento automatico do item.
   Local _aArea  := GetArea()
   Local _aAreaZR  := SZR->(GetArea())
   Local cCod   := Replicate("0",TamSx3('ZR_ITEM')[1])
   Local oModelPad  := FWModelActive()
   Local oModelGrid := oModelPad:GetModel('SZRDETAIL')
   Local nLinAtu  := oModelGrid:nLine
   // Primeira linha
   If nLinAtu < 1
      cCod := Soma1(cCod)
   Else
      cCod := STRZERO(VAL(oModelGrid:GetValue('ZR_ITEM',nLinAtu)) + 1,3)
   EndIf
   RestArea(_aAreaZR)
   RestArea(_aArea)
Return(cCod)
///*/{Protheus.doc} User Function F010SUB2
//Para substituicao do produto posicionado, por outro informado.
//@type  Function
//@author Leef
//@since 06/06/2022
//@version version
//@param , param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function F010SUB2()  //substituicao do produto posicionado, por outro informado.
   Local _lCnf   := .F.
   Local cEdit1  := Space(15)
   Local oEdit1
   Local _aArea  := GetArea()
   Local _nSaldo  := 0
   Local _nVunit  := 0
   Local _cProdO  := ""
   Local _cItem  := ""
   Local _cTes   := ""
   Local _cText  := ""
   Private _oDlg
   Private _aHead  := {}
   Private _aCols  := {}
   Private cSaldo  := Space(20)
   Private cItem  := Space(20)
   Private cDescri  := Space(25)
   Private oSaldo
   Private oItem
   Private oDescri
   Private ALISTBOX1 := {}
   Private oListBox1
   DEFINE MSDIALOG _oDlg TITLE "Substituição de Produto" FROM C(320),C(482) TO C(747),C(1218) PIXEL
   @ C(007),C(015) Say "Clique duas vezes sobre o produto a ser substituído:" Size C(125),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(130),C(075) Say "Item" Size C(012),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(130),C(125) MsGet oItem Var cItem Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(130),C(210) Say "Saldo disponível" Size C(041),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(130),C(260) MsGet oSaldo Var cSaldo Size C(065),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(140),C(075) Say "Substituir por:" Size C(034),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(152),C(075) Say "Produto" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(152),C(125) MsGet oEdit1 Var cEdit1 F3 ("SB1") On Change( _SkSB1(cEdit1) ) Size C(200),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(172),C(075) Say "Descrição" Size C(026),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(172),C(125) MsGet oDescri Var cDescri Size C(200),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
   @ C(190),C(042) Button "Confirma" Size C(037),C(012) ACTION( _lCnf:=.T.,_oDlg:End() ) PIXEL OF _oDlg
   @ C(190),C(275) Button "Cancela" Size C(037),C(012) ACTION( _lCnf:=.F.,_oDlg:End() ) PIXEL OF _oDlg
   // Chamadas das ListBox do Sistema
   F010LIST()
   oSaldo:Disable()
   oItem:Disable()
   oDescri:Disable()
   ACTIVATE MSDIALOG _oDlg CENTERED
   If _lCnf
      // Pega ultimo item.
      cQuery := " SELECT MAX(ZR_ITEM) ITEM "
      cQuery += " FROM "+ RETSQLNAME("SZR") +" SZR "
      cQuery += " WHERE D_E_L_E_T_ <> '*' "
      cQuery += " AND ZR_NUM = '"+ SZQ->ZQ_NUM +"' "
      If Select("TMP1") <>  0
         TMP1->(DbCloseArea())
      EndIf
      TcQuery cQuery New Alias "TMP1"
      DbSelectArea("TMP1")
      _cItem := TMP1->ITEM
      _cItem := Soma1(_cItem)
      TMP1->(DbCloseArea())
      // Posiciona no item a ser substituído na SZR.
      DbSelectArea("SZR")
      DbSetOrder(1)
      If DbSeek(xFilial("SZR")+SZQ->ZQ_NUM+cItem)
         _cProdO := SZR->ZR_PRODUT
         _nSaldo := SZR->ZR_QUANT - SZR->ZR_QUJE
         _nVunit := SZR->ZR_VLUNIT
         _cTes := SZR->ZR_TES
         If _nSaldo > 0
            RecLock("SZR", .F.)
            SZR->ZR_QUANT := SZR->ZR_QUJE
            SZR->ZR_CODSUB := cEdit1
            SZR->ZR_DATSUB  := dDataBase
            SZR->ZR_OPESUB  := cUserName
            MsUnlock()
            RecLock("SZR", .T.)
            SZR->ZR_FILIAL := xFilial("SZR")
            SZR->ZR_NUM  := SZQ->ZQ_NUM
            SZR->ZR_ITEM := _cItem
            SZR->ZR_PRODUT := cEdit1
            SZR->ZR_DESCRI := cDescri
            SZR->ZR_UM  := Posicione("SB1",1,xFilial("SB1")+cEdit1,"SB1->B1_DESC")
            SZR->ZR_QUANT := _nSaldo
            SZR->ZR_VLUNIT := _nVunit
            SZR->ZR_VLTOT := _nSaldo * _nVunit
            SZR->ZR_QUJE := 0
            SZR->ZR_TES  := _cTes
            MsUnlock()
            _cText := "Substituído produto "+ _cProdO +", item "+ cItem +", pelo produto "+ cEdit1 +", item "+ _cItem +"."
            MsgInfo(_cText, "Substituicao")
            _nSaldo := 0
            _nVunit := 0
            _cProdO := ""
            _cItem := ""
            _cText := ""
         EndIf
      EndIf
   EndIf
   RestArea(_aArea)
Return(.T.)
///*/{Protheus.doc} F010LIST
//Gera a listbox
//@type  Static Function
//@author Leef
//@since 11/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function F010LIST()  //Gera a listbox
   @ C(020),C(015) ListBox oListBox1 Fields ;
   HEADER "Item","Produto","Descrição","UM","Quantidade","Vlr.Unitário","Atendido";
   Size C(335),C(100) Of _oDlg Pixel;
   ColSizes 50,50,50,50,50,50,30
   oListBox1:SetArray(aListBox1)
   // Carrega a listbox
   F010GRID()
   oListBox1:bLine := {|| {;
   aListBox1[oListBox1:nAT,01],;
   aListBox1[oListBox1:nAT,02],;
   aListBox1[oListBox1:nAT,03],;
   aListBox1[oListBox1:nAT,04],;
   aListBox1[oListBox1:nAT,05],;
   aListBox1[oListBox1:nAT,06],;
   aListBox1[oListBox1:nAT,07]}}
   oListBox1:bLDblClick := {|| F010CLIC(),  oListBox1:DrawSelect()}
Return()
///*/{Protheus.doc} F010GRID
//Pega os dados para a listbox.
//@type  Static Function
//@author Leef
//@since 11/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function F010GRID()   //dados para a listbox.
   Local _cNZR   := SZQ->ZQ_NUM
   Local cQuery  := ""
   cQuery := " SELECT * "
   cQuery += " FROM  "+ RETSQLNAME("SZR") +" SZR "
   cQuery += " WHERE SZR.ZR_NUM = '"+ ALLTRIM(_cNZR) +"' "
   cQuery += " AND SZR.D_E_L_E_T_ <> '*' "
   cQuery += " ORDER BY SZR.ZR_ITEM "
   If Select("TMP2") <>  0
      TMP2->(DbCloseArea())
   EndIf
   TcQuery cQuery New Alias "TMP2"
   DbSelectArea("TMP2")
   DbGoTop()
   Do While !EOF()
      Aadd( aListBox1,{;
      TMP2->ZR_ITEM,;
      TMP2->ZR_PRODUT,;
      TMP2->ZR_DESCRI,;
      TMP2->ZR_UM,;
      TMP2->ZR_QUANT,;
      TMP2->ZR_VLUNIT,;
      TMP2->ZR_QUJE;
      })
      DbSelectArea("TMP2")
      DbSkip()
   EndDo
   TMP2->(DbCloseArea())
Return()
///*/{Protheus.doc} F010CLIC
//Ação no duplo click sobre a linha do item desejado.
//@type  Static Function
//@author Leef
//@since 11/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function F010CLIC()  //duplo click sobre a linha do item desejado.
   cItem := aListBox1[oListBox1:nAT][1]
   oItem:Refresh()
   cSaldo := aListBox1[oListBox1:nAT][5] - aListBox1[oListBox1:nAT][7]
   oSaldo:Refresh()
Return()
///*/{Protheus.doc} Static Function _SkSB1
//Atualiza a descrição do produto na grid.
//de contratos.
//Joga os dados nas linhas da grid.
//@type  Function
//@author Leef
//@since 06/06/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
Static Function _SkSB1(_cCod)  //Atualiza a descrição do produto na grid.
   cDescri := Posicione("SB1",1,xFilial("SB1")+_cCod,"SB1->B1_DESC")
   oDescri:Refresh()
Return()
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
//±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
   Local nHRes := oMainWnd:nClientWidth // Resolucao horizontal do monitor
   If nHRes == 640 // Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
      nTam *= 0.8
   ElseIf (nHRes == 798).Or.(nHRes == 800) // Resolucao 800x600
      nTam *= 1
   Else // Resolucao 1024x768 e acima
      nTam *= 1.28
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Tratamento para tema "Flat"³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If "MP8" $ oApp:cVersion
      If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
         nTam *= 0.90
      EndIf
   EndIf
Return Int(nTam)
//*************************************************************************
User Function VwFtMed  // apresenta popup com faturamentos do empenho
   local areaView:=getarea()
   Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   SetPrvt("oDlg1","oBrw1","oBtn1")
   oDlg1      := MSDialog():New( 092,232,436,1049,"Faturamentos deste Empenho-1131",,,.F.,,,,,,.T.,,,.T. )
   MHoBrw1()
   MCoBrw1()
   oBrw1      := MsNewGetDados():New(004,004,144,400,nOpc,'AllwaysTrue()','AllwaysTrue()','',,0,99,'AllwaysTrue()','','AllwaysTrue()',oDlg1,aHoBrw1,aCoBrw1 )
   oBtn1      := TButton():New( 148,176,"OK",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   restarea(areaView)
Return
Static Function MHoBrw1()
   LOCAL aCampos:={"C5_NUM","C5_EMISSAO","F2_DOC","F2_SERIE", "F2_EMISSAO","F2_VALMERC"}
   local nx     :=0
   local cTitulo:=""
   DbSelectArea("SX3")
   DbSetOrder(2)   // CAMPO
   for nx:=1 to len(aCampos)
      DbSeek(aCampos[nx])
      noBrw1++
      if nx==1
         cTitulo:="Pedido"
      elseif nx==3
         cTitulo:="Nota Fisc"
      else
         cTitulo:=Trim(X3Titulo())
      endif
      Aadd(aHoBrw1,{cTitulo,SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
      SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"","" } )
   next
Return
Static Function MCoBrw1()
   Local aAux  := {}
   local cQuery:= ""
   aCoBrw1:={}
   cquery:="SELECT C5_NUM, CAST(C5_EMISSAO AS DATETIME) AS C5EMISSAO, F2_DOC, F2_SERIE"+CRLF
   cQuery+=" ,CAST(F2_EMISSAO AS DATETIME) AS F2EMISSAO, F2_VALMERC"+CRLF
   cQuery+=" FROM "+retsqlname("SC5")+" C5 "+CRLF
   cQuery+=" INNER JOIN "+retsqlname("SC6")+" C6 ON (C5_FILIAL=C6_FILIAL AND C5_NUM=C6_NUM AND C6.D_E_L_E_T_<>'*')"+CRLF
   cQuery+=" LEFT JOIN "+retsqlname("SD2") +" D2 ON (C6_FILIAL=D2_FILIAL AND C6_NUM=D2_PEDIDO AND C6_ITEM=D2_ITEMPV AND D2.D_E_L_E_T_<>'*')"+CRLF
   cQuery+=" LEFT JOIN "+retsqlname("SF2") +" F2 ON (D2_FILIAL=F2_FILIAL AND D2_DOC=F2_DOC AND D2_SERIE=F2_SERIE AND D2_CLIENTE=F2_CLIENTE AND F2.D_E_L_E_T_<>'*')"+CRLF
   cQuery+=" WHERE C5_LCEMPE='"+SZQ->ZQ_EMPENHO+"' AND C5_LCCONT='"+SZQ->ZQ_CONTRA+"' AND C5_FILIAL='" +SZQ->ZQ_FILIAL+"' AND C5.D_E_L_E_T_<>'*'"+CRLF
   tcquery cquery new alias "XPED"
   DbSelectArea("XPED")
   dbgotop()
   do while !eof()
      aAux:={xped->c5_num, xped->c5emissao, xped->f2_doc, xped->f2_serie, xped->f2emissao, xped->f2_valmerc, .f.}
      aadd(aCoBrw1, aAux)
      dbskip()
   enddo
   if len(aCoBrw1)==0
      aCoBrw1:={{"",ctod(""),"","",ctod(""),0,.f.}}
   endif
   DbSelectArea("XPED")
   DBCLOSEAREA()
Return
//**************************************************************************
///*/{Protheus.doc} User Function LEEF011
//Para pegar os dados dos itens da planilha
//de contratos.
//Joga os dados nas linhas da grid.
//@type  Function
//@author Leef
//@since 06/06/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LEEF011(_cContra)  // pega os dados dos itens da planilha chamado no gatilho
   Local _cRet      := _cContra
   Local oModelPad  := FWModelActivate()
   Local oModelGrid := oModelPad:GetModel('SZRDETAIL')
   Local cQuery     := ""
   Local cRevisa    := ""
   Local nQtEmp     := 0
   Local cAlvo      := ""
   If Inclui .and. empty(oModelGrid:GetValue("ZR_PRODUT",1))
      cQuery := ""
      cQuery += " SELECT MAX(CNB_REVISA) AS REVISA "
      cQuery += " FROM "+ RETSQLNAME("CNB") +" CNB "
      cQuery += " WHERE CNB.CNB_FILIAL = '"+ XFILIAL("CNB") +"' "
      cQuery += " AND CNB.CNB_CONTRA = '"+ _cContra +"' "
      cQuery += " AND CNB.D_E_L_E_T_ <> '*' "
      If Select("T_CNB") <>  0
         T_CNB->(DbCloseArea())
      EndIf
      TcQuery cQuery New Alias "T_CNB"
      DbSelectArea("T_CNB")
      cRevisa := T_CNB->REVISA
      T_CNB->(DbCloseArea())
      cQuery := ""
      cQuery += " SELECT * "
      cQuery += " FROM "+ RETSQLNAME("CNB") +" CNB "
      cQuery += " WHERE CNB.CNB_FILIAL = '"+ XFILIAL("CNB") +"' "
      cQuery += " AND CNB.CNB_CONTRA = '"+ _cContra +"' "
      cQuery += " AND CNB.CNB_REVISA = '"+ cRevisa +"' "
      cQuery += " AND CNB.D_E_L_E_T_ <> '*' "
      cQuery += " ORDER BY CNB.CNB_CONTRA, CNB.CNB_ITEM "
      If Select("T_CNB") <>  0
         T_CNB->(DbCloseArea())
      EndIf
      TcQuery cQuery New Alias "T_CNB"
      DbSelectArea("SZR")
      DbSetOrder(2)  // filial+contra+produto
      DbSelectArea("T_CNB")
      DbGoTop()
      Do While T_CNB->(!Eof())
         // deduz quantidades ja empenhadas - MACHADO
         nQtEmp:= 0
         cAlvo:=T_CNB->CNB_FILIAL+T_CNB->CNB_CONTRA+T_CNB->CNB_PRODUT
         DbSelectArea("SZR")
         DbSeek(cAlvo)
         do while !eof() .and. cAlvo==SZR->ZR_FILIAL+SZR->ZR_CONTRA+SZR->ZR_PRODUT
            nQtEmp+=SZR->ZR_QUANT
            dbskip()
         enddo
         //
         if T_CNB->CNB_QUANT>nQtEmp
            nQtEmp:=T_CNB->CNB_QUANT-nQtEmp  // so pra reaproveitar a variavel.
            oModelGrid:AddLine()
            oModelGrid:SetValue("ZR_ITEM"  , T_CNB->CNB_ITEM)
            oModelGrid:SetValue("ZR_PRODUT", T_CNB->CNB_PRODUT)
            oModelGrid:SetValue("ZR_DESCRI", T_CNB->CNB_DESCRI)
            oModelGrid:SetValue("ZR_UM"    , T_CNB->CNB_UM)
            oModelGrid:SetValue("ZR_QTCONT", nQtEmp)
            oModelGrid:SetValue("ZR_QUANT" , 0)
            oModelGrid:SetValue("ZR_VLUNIT", T_CNB->CNB_VLUNIT)
            oModelGrid:SetValue("ZR_VLTOT" , nQtEmp*T_CNB->CNB_VLUNIT)
            oModelGrid:SetValue("ZR_TES"   , T_CNB->CNB_TS)
            oModelGrid:SetValue("ZR_CONTRA", _cContra)
         endif
         DbSelectArea("T_CNB")
         DbSkip()
      EndDo
      T_CNB->(DbCloseArea())
   EndIf
   oModelGrid:SetLine(1)
Return(_cRet)
///*/{Protheus.doc} User Function LEEF011A
//Chamadas de gatilhos.
//@type  Function
//@author Leef
//@since 31/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LEEF011A(_cContra)  //Chamadas de gatilhos.
   Local _cRet  := ""
   Local _cOpc  := ""
   Local _nTam  := 0
   Local cQuery := ""
   ///*
   //_nOpc:
   //1 - SZQ (ZQ_CONDPAG) - Condição de pagto.
   //2 - SZQ (ZQ_CTFIM) - Data final
   //*/
   If Inclui
      _cOpc  := Substr(Alltrim(_cContra),1,1)
      _nTam  := Len(Alltrim(_cContra))
      _cContra := Substr(Alltrim(_cContra),2,_nTam)
      If _cOpc == "1"
         cQuery := " SELECT CN9_CONDPG "
         cQuery += " FROM "+ RETSQLNAME("CN9") +" CN9 "
         cQuery += " WHERE CN9.CN9_FILIAL = '"+ XFILIAL("CN9") +"' "
         cQuery += " AND CN9.CN9_NUMERO = '"+ _cContra +"' "
         cQuery += " AND CN9.D_E_L_E_T_ <> '*' "
         If Select("T_CN9") <>  0
            T_CN9->(DbCloseArea())
         EndIf
         TcQuery cQuery New Alias "T_CN9"
         DbSelectArea("T_CN9")
         DbGoTop()
         _cRet := T_CN9->CN9_CONDPG
         T_CN9->(DbCloseArea())
      ElseIf _cOpc == "2"
         cQuery := " SELECT CN9_DTFIM "
         cQuery += " FROM "+ RETSQLNAME("CN9") +" CN9 "
         cQuery += " WHERE CN9.CN9_FILIAL = '"+ XFILIAL("CN9") +"' "
         cQuery += " AND CN9.CN9_NUMERO = '"+ _cContra +"' "
         cQuery += " AND CN9.D_E_L_E_T_ <> '*' "
         If Select("T_CN9") <>  0
            T_CN9->(DbCloseArea())
         EndIf
         TcQuery cQuery New Alias "T_CN9"
         DbSelectArea("T_CN9")
         DbGoTop()
         _cRet := STOD(T_CN9->CN9_DTFIM)
         T_CN9->(DbCloseArea())
      EndIf
   EndIf
Return(_cRet)
//*****************************************************
///*/{Protheus.doc} User Function LEEF012
//Validacao do empenho. Nao pode ser duplicado.
//de contratos.
//Joga os dados nas linhas da grid.
//@type  Function
//@author Leef
//@since 06/06/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LEEF012(_cEmp)  //Validacao do empenho. Nao pode ser duplicado.
   Local _lRet  := .T.
   local area012:=getarea()
   DbSelectArea("SZQ")
   DbSetOrder(4)  // filial+empenho+contra+cliente+loja
   If dbseek(xFilial("SZQ") + M->ZQ_EMPENHO + M->ZQ_CONTRA  + M->ZQ_CLIENTE + M->ZQ_LOJA)
      MsgAlert("Empenho já existe. Verifique!", "Atenção!!!")
      _lRet := .F.
   EndIf
   restarea(area012)
Return(_lRet)
//********************************************
///*/{Protheus.doc} User Function LEEF013
//Valida quantidade informada com campo B1_QE.
//@type  Function
//@author Leef
//@since 26/06/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LEEF013()  // Valida quantidade LIBERADA
   Local _lRet     := .T.
   Local qtsug     := 0
   Local area013   := getarea()
   Local oModelPad := FWModelActive()
   Local oModelGrid:= oModelPad:GetModel('SZRDETAIL')
   Local nLinAtu   := oModelGrid:nLine
   local cZrProdut := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRPRODUT]
   local nZrQtdLib := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQTDLIB]
   local nZrQuant  := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQUANT]
   local nZrQuje   := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQUJE]
   local nZrDispo  := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRDISPO]
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1")+cZrProdut)
   If nZRQTDLIB % SB1->B1_QE <> 0
      qtsug:=int(nZRQTDLIB/SB1->B1_QE)+1
      qtsug:=qtsug*SB1->B1_QE
      MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + alltrim(str(qtsug)), "Atenção!!![LEEF013]" )
      _lRet:= .F.
   endif
   if lRet
      If (nZRQTDLIB+nZRQUJE)>nZRQUANT
         MsgStop( "Quantidade Atendida+Liberada Ultrapassa Empenhada", "Atenção!!![LEEF013]" )
         _lRet:= .F.
      endif
   endif
   if nZrqTDlIB>nZrDispo
      msgalert("Disponivel Agora: "+transform(nZrQuant,"@E 9,999,999"))
   ENDIF
   restarea(area013)
Return(_lRet)
//*****************************************************************
///*/{Protheus.doc} User Function LEEF013A
//Valida se quantidade informada no campo ZR_QUANT
//é maior que do campo ZR_QTCONT.
//Valida se valor (qtd x vl.unit) das linhas, não
//supera valor do empenho (ZQ_VLTOT).
//@type  Function
//@author Leef
//@since 31/07/2022
//@version version
//@param param_name, param_type, param_descr
//@return return_var, return_type, return_description
//@example
//(examples)
//@see (links_or_references)
///*/
User Function LEEF013A()  // Valida quantidade empenhada x total do contrato
   Local _lRet   := .T.
   Local _cPrd  := "" //ZR_PRODUT
   Local _nQtCont := 0 //ZR_QTCONT
   Local _nVlUnit := 0 //ZR_VLUNIT
   Local _cAcum := 0
   Local _nCont := 0
   Local _nQtdTot := 0
   Local _nQtdSum := 0
   Local _cQuery := ""
   Local area013 := getarea()
   Local oModelPad  := FWModelActive()
   Local oModelGrid := oModelPad:GetModel('SZRDETAIL')
   Local nLinAtu  := oModelGrid:nLine
   local nZrQuant  := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQUANT]
   local cZrProdut := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRPRODUT]
   _cPrd  := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRPRODUT] //ZR_PRODUT
   _nQtCont := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQTCONT] //ZR_QTCONT
   _nVlUnit := oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRVLUNIT] //ZR_VLUNIT
   If M->ZR_QUANT >  _nQtCont
      MsgStop( "Quantidade digitada é maior que a quantidade do contrato (" + cValToChar( _nQtCont) + ")." , "Atenção!!![LEEF013A]" )
      _lRet:= .F.
   EndIf
   //
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1")+cZrProdut)
   If nZRQuant % SB1->B1_QE <> 0
      qtsug:=int(nZRQuant/SB1->B1_QE)+1
      qtsug:=qtsug*SB1->B1_QE
      MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + alltrim(str(qtsug)), "Atenção!!![LEEF013A]" )
      _lRet:= .F.
   endif
   // Valida se valor (qtd x vl.unit) das linhas, não supera valor do empenho (ZQ_VLTOT).
   _cAcum := 0
   For _nCont := 1 to Len(oModelGrid:ADATAMODEL)
      // Qtd * Vl.Unit.
      _cAcum += round(oModelGrid:ADATAMODEL[_nCont][1][1][pZRQUANT] * oModelGrid:ADATAMODEL[_nCont][1][1][pZRVLUNIT],2)
   Next _nCont
   If _cAcum > M->ZQ_VLTOT+0.01
      MsgStop( "Quantidade informada x valor unitário, não pode ser maior que valor total do empenho." , "Atenção!!![LEEF013A]" )
      _lRet:= .F.
   EndIf
   //_cAcum < M->ZQ_VLTOT-0.01 .OR. 
   // Valida se quantidade informada do produto/contrato de todos os empenhos não excede CNB_QUANT.
   _cQuery := " SELECT CNB_QUANT "
   _cQuery += " FROM "+ RETSQLNAME("CNB") +" CNB "
   _cQuery += " WHERE CNB.CNB_FILIAL = '"+ XFILIAL("CNB") +"' "
   _cQuery += " AND CNB.CNB_CONTRA = '"+ M->ZQ_CONTRA +"' "
   _cQuery += " AND CNB_PRODUT = '"+ _cPrd +"' "
   _cQuery += " AND CNB.D_E_L_E_T_ <> '*' "
   If Select("T_CNB") <>  0
      T_CNB->(DbCloseArea())
   EndIf
   TcQuery _cQuery New Alias "T_CNB"
   DbSelectArea("T_CNB")
   _nQtdTot := T_CNB->CNB_QUANT
   T_CNB->(DbCloseArea())
   _cQuery := " SELECT SUM(ZR_QUANT) AS QTD "
   _cQuery += " FROM "+ RETSQLNAME("SZR") +" SZR "
   _cQuery += " WHERE SZR.ZR_FILIAL = '"+ XFILIAL("SZR") +"' "
   _cQuery += " AND SZR.ZR_CONTRA='"+ M->ZQ_CONTRA +"' "
   _cQuery += " AND SZR.ZR_PRODUT = '"+ _cPrd +"' "
   _cQuery += " AND SZR.D_E_L_E_T_ <> '*' "
   If Select("T_SZR") <>  0
      T_SZR->(DbCloseArea())
   EndIf
   TcQuery _cQuery New Alias "T_SZR"
   DbSelectArea("T_SZR")
   _nQtdSum := T_SZR->QTD
   T_SZR->(DbCloseArea())
   // Se quantidade do produto na linha + soma do produto em todos os empenhos com mesmo contrato é maior que CNB_QUANT.
   If oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRQUANT] + _nQtdSum > _nQtdTot
      MsgStop( "Quantidade do produto informado em todos os empenhos desse contrato, excede CNB_QUANT." , "Atenção!!![LEEF013A]" )
      _lRet:= .F.
   EndIf
   restarea(area013)
   _nQtCont  := 0
   _nVlUnit  := 0
   _cAcum  := 0
   _nCont  := 0
   _nQtdTot := 0
   _nQtdSum := 0
Return(_lRet)
//**************************************************************
static function simfrt(oModelZR)  // chama simfrete
   Local aParamBox:= {}
   Local aRet     := {}
   local aDdsSimf := {"",0,"",0,0,0,0}
   local mlsimfret:= getmv("ML_SIMFRET") // S/N Usa SIMFRETE ou informa transp. manualmente
   // sempre sera frete CIF
   IF MLSIMFRET=="S"
      aDdsSimf:=U_FB912FAT( "SZQ", "S", oModelZR, pZRVLUNIT, pZRQTDLIB, pZRPRODUT )
   ELSE
      // contingencia sim frete
      aAdd(aParamBox,{1,"Transportadora",Space(6),"","","SA4","",0,.T.})
      If ParamBox(aParamBox,"Seleciona transp.",@aRet)
         aDdsSimf[1]:=aRet[1]
      Endif
   Endif
   //
return  aDdsSimf
//***************************************************
USER FUNCTION ZQSITUAC(cZQNUM)
   local aZqArea  :=getarea()
   local cFilSZQ  :=xfilial("SZQ")
   local cFilSZR  :=xfilial("SZR")
   local cZqSituac:=""
   local nZRQuant :=0
   local nZrQuje  :=0
   DbSelectArea("SZQ")
   dbsetorder(1)
   dbseek(cFilSZQ+cZqNum)
   DbSelectArea("SZR")
   dbsetorder(1)
   dbseek(cFilSZR+cZqNum)
   do while !eof() .and. cFilSZR+cZqNum==SZR->ZR_FILIAL+SZR->ZR_NUM
      nZrQuant:=nZrQuant+szr->zr_quant
      nZrQuje :=nZrQuje +szr->zr_quje
      dbskip()
   enddo
   if nZrQuje<=0
      cZqSituac:=""
   elseif  nZrQuje<nZrQuant
      cZqSituac:="1"
   elseif  nZrQuje>=nZrQuant
      cZqSituac:="2"
   endif
   DbSelectArea("SZQ")
   reclock("SZQ",.f.)
   szq->zq_situac:=cZqSituac
   MsUnlock()
   restarea(aZqArea)
return
//***************************************************
User Function SldLt
   // F3 para uso exclusivo no campo ZR_LOTE
   // na rotina U_LEEF010
   Local oDlg, oLbx
   Local aCpos  := {}
   Local aRet   := {}
   Local cQuery := ""
   Local lRet   := .F.
   local filsb1 :=xfilial("SB1")
   local filsb8 :=xfilial("SB8")
   local pPrd   := ""
   Local oModelPad  := FWModelActive()
   Local oModelGrid := oModelPad:GetModel('SZRDETAIL')
   Local nLinAtu  := oModelGrid:nLine
   if !IsInCallStack("U_LEEF010")
      SB8->(dbSetOrder(6))  // filial+produto+local+lote
      SB8->('ZZZZZZZ')    // provoca eof()
      return .f.
   endif
   pPrd:= oModelGrid:ADATAMODEL[nLinAtu][1][1][pZRPRODUT] //ZR_PRODUT
   pPrd:=padr(alltrim(pPrd),len(sb8->b8_produto))
   //
   cQuery+="SELECT B1_DESC, B1_TIPO, B1_MCODF, B8_PRODUTO, B8_LOTECTL, CAST(B8_DTVALID AS DATETIME) AS B8VALID, B8_SALDO-B8_EMPENHO-B8_QACLASS AS B8SALDO"+CRLF
   cQuery+=" FROM "+RetSqlName("SB1")+" B1"+CRLF
   cQuery+=" INNER JOIN "+RetSqlName("SB8")+" B8  ON (B8_FILIAL='" +filSB8+"' AND B8_PRODUTO='"+pPrd+"' AND B8.D_E_L_E_T_=' ')"+CRLF
   cQuery+=" WHERE B1_FILIAL='" +filSB1+"' AND B1_COD='"+pPrd+"' AND B1.D_E_L_E_T_=' '" +CRLF
   cQuery+=" AND B8_DTVALID>='"+dtos(date())+"'"+CRLF
   cQuery+=" AND B8_SALDO-B8_EMPENHO-B8_QACLASS>0"+CRLF
   cQuery+=" AND B8_LOCAL='01'"+CRLF
   cQuery+=" ORDER BY B8_DTVALID "+CRLF
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSB8",.T.,.T.)
   dbgotop()
   do While XSB8->(!Eof())
      aAdd(aCpos,{xsb8->b8_lotectl, xsb8->b8valid, xsb8->b8saldo})
      XSB8->(dbSkip())
   Enddo
   XSB8->(dbCloseArea())
   If Len(aCpos) < 1
      aAdd(aCpos,{" ",ctod(""),0})
   EndIf
   DEFINE MSDIALOG oDlg TITLE "Lotes Com Saldo Para "+pPrd FROM 0,0 TO 240,500 PIXEL
   @ 10,10 LISTBOX oLbx FIELDS HEADER 'Lote', 'Validade', 'Quantidade' SIZE 230,95 OF oDlg PIXEL
   oLbx:SetArray( aCpos )
   oLbx:bLine      := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2], aCpos[oLbx:nAt,3]}}
   oLbx:bLDblClick := {|| {oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2], oLbx:aArray[oLbx:nAt,3]}}}
   DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1]})  ENABLE OF oDlg
   ACTIVATE MSDIALOG oDlg CENTER
   If Len(aRet) > 0 .And. lRet
      If Empty(aRet[1])
         lRet := .F.
      Else
         SB8->(dbSetOrder(6))  // filial+produto+local+lote
         SB8->(dbSeek(filsb8+pPrd+'01'+aRet[1]))
      EndIf
   EndIf
Return lRet
//****************************************************
USER FUNCTION ZRSALDO   // retorna o saldo do produto
   Local nSaldo     :=0
   Local filsb2     :=xfilial("SB2")
   cZRPRODUT := szr->zr_produt
   dbSelectArea("SB2")
   dbSetOrder(1) // filial+cod+local
   dbSeek(filsb2+cZRPRODUT+"01")
   nSaldo :=SaldoSB2()
   dbselectarea("SZR")
RETURN nSaldo
//****************************************************
user function leef010M   // pontos de entrada da rotina
   //Quando o modelo de dados possui vários componentes (por exemplo, vários FWFORMGRIDs), 
   //a 3th posição do vetor trará o ID deste componente
   Local aParam     := PARAMIXB
   Local lRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local nLinha     := 0
   Local nQtdLinhas := 0
   Local cOper
   LOCAL nTotEmp:= 0
   local nLin  := 0
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.    
      If cIdPonto == 'FORMPOS'
         //Na validação total do formulário.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico      
         
         //Ricardo Leão * Erro para verificação do grid deve filtrar o SZRDETAIL
         if cIdModel = "SZRDETAIL"
            if cOper==3  // inclusao
               // Valida se valor (qtd x vl.unit) das linhas, não supera valor do empenho (ZQ_VLTOT).
               nTotEmp := 0
               nQtdLinhas := oObj:GetQtdLine()
               nLinha     := oObj:nLine  // ou GetLine()        
               for nlin:=1 to nQtdLinhas
                   oObj:GoLine(nLin)
                   nTotEmp += oObj:GetValue("ZR_QUANT")*oObj:GetValue("ZR_VLUNIT")
               Next
               If nTotEmp < M->ZQ_VLTOT-0.01 .or. nTotEmp > M->ZQ_VLTOT+0.01
                  MsgStop( "Valor do empenho "+transform(M->ZQ_VLTOT,"@E 999,999,999.99")+" Difere do Empenhado "+transform(nTotEmp, "@E 999,999,999.99") , "Atenção!!![LEEF013A]" )
                  lRet:= .F.
               EndIf
            endif
         endif
      endif   
   EndIf
return lRet
//****************************************************

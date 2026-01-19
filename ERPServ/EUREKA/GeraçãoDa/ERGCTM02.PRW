#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"


Static cMark       := ""
Static cAliasBrw   := ""
Static cTblBrwName := ""
Static oTable      := nil
Static _oBrowse    := nil
//----------------- COMEÇO DA TELA ---------------------------------------------
//------------------------------------------------------------------------------
/* /{Protheus.doc} ERGCTM02
Calculo de Direitos Autorais
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------

User Function ERGCTM02()
	Local oBrowse := nil

	FwMsgRun(,{|| getFornec()}, "Buscando fornecedores","Aguarde!")

	oBrowse := FWLoadBrw('ERGCTM02')
	_oBrowse := oBrowse
	oBrowse:Activate()

	If ( ValType(oTable) == "O" )
		oTable:Delete()
	EndIf
	GTPDestroy(oTable)
	oBrowse:Deactivate()
	_oBrowse:= nil
Return

//------------------------------------------------------------------------------
/* /{Protheus.doc} BrowseDef
Definição do Browse
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function BrowseDef()
	Local oBrowse := nil
	Local aSeek := {}
	cMark := GetMark()

	cCampoAux := "A2_COD"
	aAdd(aSeek,{GetSX3Cache(cCampoAux, "X3_TITULO"), {{"", GetSX3Cache(cCampoAux, "X3_TIPO"), GetSX3Cache(cCampoAux, "X3_TAMANHO"), GetSX3Cache(cCampoAux, "X3_DECIMAL"), AllTrim(GetSX3Cache(cCampoAux, "X3_TITULO")), AllTrim(GetSX3Cache(cCampoAux, "X3_PICTURE"))}} } )


	oBrowse := FWMarkBrowse():New()
	oBrowse:SetDescription( "Calculo de Direitos Autorais" )
	oBrowse:SetAlias(cAliasBrw)
	oBrowse:SetDBFFilter(.T.)
	oBrowse:SetUseFilter(.F.) //Habilita a utilização do filtro no Browse
	oBrowse:SetFixedBrowse(.T.)
	oBrowse:SetColumns(getColumns())
	oBrowse:SetMenuDef("ERGCTM02")
	oBrowse:SetLocate()
	oBrowse:SetSeek(.T.,aSeek)
	oBrowse:SetFieldMark( "A2_OK" )
	oBrowse:SetMark(cMark ,cAliasBrw, "A2_OK")
	oBrowse:DisableReport()

	//Define as posições dos botões que serão exibidos
	oBrowse:oBrowse:oConfig:aButtonsOrder := {}
	aAdd(oBrowse:oBrowse:oConfig:aButtonsOrder, "Calcular D.A.")
	aAdd(oBrowse:oBrowse:oConfig:aButtonsOrder, "Fechar período")
	aAdd(oBrowse:oBrowse:oConfig:aButtonsOrder, "Visualizar")

Return oBrowse

//------------------------------------------------------------------------------
/* /{Protheus.doc} getFornec
Função responsavel pela busca dos dados do FwMarkbrowse
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function getFornec()
	Local aFields := { "A2_OK", "A2_FILIAL" ,"A2_COD" , "A2_LOJA", "A2_NOME",'A2_CGC', "A2_XTIPO", "A2RECNO" }
	Local cQuery := "SELECT ' ' AS "+ArrTokStr(aFields, ",") +" FROM "+RetSqlName("SA2")+" SA2 WHERE A2_XTIPO > ' ' AND D_E_L_E_T_ = ' '"
	Local aTblFields := GTPXTmpFld(aFields)

	// Altera o tamanho do campo Recno
	aTblFields[8][2]:="N"
	aTblFields[8][3]:= 8

	cQuery := STRTRAN(cQuery, "A2RECNO", 'SA2.R_E_C_N_O_ AS A2RECNO')
	oTable := FWTemporaryTable():New(GetNextAlias() )
	oTable:SetFields(aTblFields)
	oTable:AddIndex("IDX1",{"A2_FILIAL","A2_COD", "A2_LOJA" } )
	oTable:AddIndex("IDX2",{"A2_OK"} )
	oTable:Create()

	If 'ORACLE' $ Trim(TcGetDb())
		oTable:InsertSelect('('+cQuery+') ORDER BY A2_FILIAL,A2_COD,A2_LOJA',aFields)
	Else
		oTable:InsertSelect('('+cQuery+') t ORDER BY t.A2_FILIAL,t.A2_COD,t.A2_LOJA',aFields)
	Endif

	cAliasBrw    := oTable:GetAlias()
	cTblBrwName  := oTable:GetRealName()

	(cAliasBrw)->(DbGoTop())

Return

//------------------------------------------------------------------------------
/* /{Protheus.doc} getColumns
Função responsavel pela montagem dos campos do FwMarkbrowse
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function getColumns()
	Local aColumns := {}
	Local aFields := { "A2_COD" , "A2_LOJA", "A2_NOME", "A2_XTIPO", 'A2_CGC' }
	Local nx := 1


	For nX := 1 To Len(aFields)
		AAdd(aColumns,FWBrwColumn():New())
		If aFields[nX] == "A2_CGC"
			aTail(aColumns):SetData( {|| if(Len(Alltrim((cAliasBrw)->A2_CGC))> 11,Transform((cAliasBrw)->A2_CGC,'@R 99.999.999/9999-99'), Transform((cAliasBrw)->A2_CGC,'@R 999.999.999-99') ) } )
		Else
			aTail(aColumns):SetData( &("{|| (cAliasBrw)->"+aFields[nX]+"}") )
		Endif
		aTail(aColumns):SetTitle(RetTitle(aFields[nX]))
		aTail(aColumns):SetSize(TamSx3(aFields[nX])[1])
		If aFields[nX] == "A2_XTIPO"
			aTail(aColumns):SetOptions(GTPXCBox(aFields[nX]))
		Endif

	Next nX

Return aColumns
//-------------------FIM DA TELA ----------------------------------------------
//------------------------------------------------------------------------------
/* /{Protheus.doc} MenuDef
Função responsavel pela montagem do menu
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	aAdd( aRotina, { "Visualizar", 'VIEWDEF.ERGCTM02', 0, 2, 0, NIL } )
	aAdd( aRotina, { "Calcular D.A.", 'U_GCTM0201', 0, 4, 0, NIL } )
	aAdd( aRotina, { "Ret.Calc.D.A.", 'U_FILRETDA', 0, 4, 0, NIL } )
	aAdd( aRotina, { "Fechar período", 'U_GCTM0202', 0, 8, 0, NIL } )
	aAdd( aRotina, { "Visualizar Titulos", 'U_GCTM0203', 0, 8, 0, NIL } )
	aAdd( aRotina, { "Demonstrativo", 'U_ERGCTR02', 0, 8, 0, NIL } )

Return aRotina

//------------------------------------------------------------------------------
/* /{Protheus.doc} ViewDef
Função responsavel pela montagem da tela dos dados do fornecedor
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function ViewDef()

	Local oView
	Local oModel  := FWLoadModel( 'ERGCTM02' )
	Local oStructSA2 := FWFormStruct( 2, 'SA2', {|cCampo| Alltrim(cCampo)+"|" $ 'A2_COD|A2_LOJA|A2_NOME|A2_XTIPO|'} )
	Local oStructZ01 := FWFormStruct( 2, 'Z01' )
	Local oStructZ02 := FWFormStruct( 2, 'Z02' )
	Local oStrZ02tot := FWFormViewStruct():New()

	oStrZ02tot:AddField("VLRDA" , '01', "Vlr DA"   , "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )
	oStrZ02tot:AddField("VLRVEN", '02', "Vlr Venda", "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )
	oStrZ02tot:AddField("QTDVEN", '03', "Qtd Venda", "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )
	oStrZ02tot:AddField("VLRESP", '04', "Vlr Espec", "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )
	oStrZ02tot:AddField("QTDESP", '05', "Qtd Espec", "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )
	oStrZ02tot:AddField("VLRPA" , '06', "Saldo"    , "",{}, "N", "@E 999,999.99", {||}, "", .F.,"","", , , "",.T., "" )

	oStructZ02:AddField("Z02LEGEND","00","","",{},"BT","",Nil,Nil,.F.,"",Nil,Nil,Nil,Nil,.T.,Nil)

	oStructSA2:SetNoFolders()

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( 'SA2_VIEW', oStructSA2, 'SA2MASTER'  )
	oView:addGrid( 'Z01_VIEW', oStructZ01, 'Z01DETAIL' )
	oView:addGrid( 'Z02_VIEW', oStructZ02, 'Z02DETAIL' )
	oView:AddField( 'TOTALS_VIEW', oStrZ02tot, 'TOTALS'  )

	oView:CreateHorizontalBox( 'FORMFIELD', 20 )
	oView:CreateHorizontalBox( 'FORMGRID_Z01', 20 )
	oView:CreateHorizontalBox( 'FORMGRID_Z02', 40 )
	oView:CreateHorizontalBox( 'FORMGRID_TOTALS', 20 )

	oView:GetModel("Z01DETAIL"):SetNoInsertLine()
	oView:GetModel("Z01DETAIL"):SetNoUpdatetLine()
	oView:GetModel("Z01DETAIL"):SetNoDeleteLine()

	oView:GetModel("Z02DETAIL"):SetNoInsertLine()
	oView:GetModel("Z02DETAIL"):SetNoUpdatetLine()
	oView:GetModel("Z02DETAIL"):SetNoDeleteLine()

	oView:SetOwnerView( 'SA2_VIEW', 'FORMFIELD' )
	oView:SetOwnerView( 'Z01_VIEW', 'FORMGRID_Z01' )
	oView:SetOwnerView( 'Z02_VIEW', 'FORMGRID_Z02' )
	oView:SetOwnerView( 'TOTALS_VIEW', 'FORMGRID_TOTALS' )

	oView:EnableTitleView('Z01_VIEW',"Contratos")
	oView:EnableTitleView('Z02_VIEW',"Faturamentos")
	oView:EnableTitleView('TOTALS_VIEW',"Totais em aberto")

	oView:SetViewProperty("Z02_VIEW", "GRIDDOUBLECLICK", {{|oGrid,cField,nLineGrid,nLineModel| SetDoubleClick(oGrid,cField)}})

	oView:GetViewObj("Z02_VIEW")[3]:SetSeek(.T.)
	oView:GetViewObj("Z02_VIEW")[3]:SetFilter(.T.)

	oView:SetDescription( "Fornecedor" )

Return oView

//------------------------------------------------------------------------------
/* /{Protheus.doc} Modeldef
Função responsavel pela montagem dos dados de fornecedor
@param , character, (Descrição do parâmetro)
@return , return_description
*/
//------------------------------------------------------------------------------
Static Function Modeldef()
	Local oModel     := NIL
	Local bInit      := {|oMdl,cField,uVal,nLine,uOldValue| FieldInit(oMdl,cField,uVal,nLine,uOldValue)}
	Local oStructSA2 := FWFormStruct( 1, 'SA2', {|cCampo| Alltrim(cCampo)+"|" $ 'A2_COD|A2_LOJA|A2_NOME|A2_XTIPO|'} )
	Local oStructZ01 := FWFormStruct( 1, 'Z01' )
	Local oStructZ02 := FWFormStruct( 1, 'Z02' )
	Local oStrZ02tot := FWFormModelStruct():New() // Totais

	oStructZ02:AddField('','','Z02LEGEND','BT',1,,,,,,,,,.T.,)
	oStructZ02:SetProperty('Z02LEGEND' ,MODEL_FIELD_INIT ,bInit)

	oStrZ02tot:AddField("","", "VLRPA"  , "N", 09, 2)
	oStrZ02tot:AddField("","", "VLRDA"  , "N", 09, 2)
	oStrZ02tot:AddField("","", "VLRVEN" , "N", 09, 2)
	oStrZ02tot:AddField("","", "QTDVEN" , "N", 05, 0)
	oStrZ02tot:AddField("","", "VLRESP" , "N", 09, 2)
	oStrZ02tot:AddField("","", "QTDESP" , "N", 05, 0)

	oModel:= MPFormModel():New( 'MDL_ERGCTM02')
	//Fornecedor
	oModel:AddFields( 'SA2MASTER', NIL, oStructSA2,/*bPre*/ ,/*bPost*/,/*bLoad*/ {|oMdl| FWLoadByAlias(oMdl, oTable:GetAlias())})

	oModel:AddGrid( "Z01DETAIL", "SA2MASTER" /*cOwner*/, oStructZ01, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:SetRelation( "Z01DETAIL", { { "Z01_FILIAL", "A2_FILIAL" }, { "Z01_FORNEC", "A2_COD" }, { "Z01_LOJA", "A2_LOJA" } }, Z01->( IndexKey( 1 ) ) )

	oModel:AddGrid( "Z02DETAIL", "Z01DETAIL" /*cOwner*/, oStructZ02, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:SetRelation( "Z02DETAIL", { { "Z02_FILIAL", "Z01_FILIAL" }, { "Z02_FORNEC", "A2_COD" }, { "Z02_LOJA", "A2_LOJA" },;
		{"Z02_FILORI", "Z01_FILORI"},{"Z02_CONTRA", "Z01_CONTRA"},{"Z02_REVISA", "Z01_REVISA"},{"Z02_PRODUT", "Z01_PRODUT"} }, Z02->( IndexKey( 1 ) ) )

	oModel:AddFields( 'TOTALS', 'SA2MASTER', oStrZ02tot,/*bPre*/ ,/*bPost*/,/*bLoad*/ {|oMdl| LoadTotalValues(oMdl) })

	oModel:GetModel("SA2MASTER"):SetDescription( "Fornecedor" )
	oModel:GetModel("Z01DETAIL"):SetDescription( "Contratos" )
	oModel:GetModel("Z02DETAIL"):SetDescription( "Faturamentos" )
	oModel:GetModel("TOTALS"):SetDescription( "Totais" )
	oModel:SetDescription( "Fornecedor" )
Return oModel

//------------------------------------------------------------------------------
/* /{Protheus.doc} FieldInit
Função responsavel pelo preenchimento inicial dos campos
@param oMdl, object, Modelo de dados posicionado
@param cField, character, campo chamado
@param uVal, any, valor do campo
@param nLine, number, linha do grid
@param uOldValue, any, valor antigo do campo
@return uRet, Valor novo do campo
*/
//------------------------------------------------------------------------------
Static Function FieldInit(oMdl,cField,uVal,nLine,uOldValue)
	Local uRet := uVal

	Do Case
	Case cField == "Z02LEGEND"
		uRet := GetLegenda(oMdl,Z02->Z02_SITUAC,.F.)
	EndCase

Return uRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} SetDoubleClick
Função responsavel pelo preenchimento inicial dos campos
@param oGrid, object, Modelo de dados posicionado
@param cField, character, campo chamado
@return true
*/
//------------------------------------------------------------------------------
Static Function SetDoubleClick(oGrid,cField)

	If cField == "E2_LEGEND"
		GetLegenda('SE2',"" ,.T.)
	Elseif cField == "Z02LEGEND"
		GetLegenda('Z02',"" ,.T.)
	Endif

Return .T.
//------------------------------------------------------------------------------
/* /{Protheus.doc} GetLegenda
Função responsavel pela apresentação da leganda ou de buscar o valor do campo

@param oGrid, object, Grid de dados
@param uValue, any, Valor do campo posicionado
@param lTela, boolean, .T. = apresenta tela/ .F. = pega leganda do campo
@return uRet, nulo ou valor da leganda
*/
//------------------------------------------------------------------------------
Static Function GetLegenda(cAlias,uValue,lTela)
	Local uRet      := nil
	Local oLegenda	:= FWLegend():New()
	Default uValue  := ""

	If cAlias == "SE2"
		oLegenda:Add({|| uValue == '1'},"GREEN"     , "Titulo em aberto")
		oLegenda:Add({|| uValue == '2'},"BLUE"      , "Baixado parcialmente")
		oLegenda:Add({|| uValue == '3'},"RED"       , "Titulo Baixado")
	ELSE
		oLegenda:Add({|| uValue == '1'},"WHITE"     , "Em aberto")
		oLegenda:Add({|| uValue == '2'},"RED"       , "Titulo criado")
	Endif
	oLegenda:Activate()

	If lTela
		oLegenda:View()
	Else
		uRet := oLegenda:Execute()
	Endif

	oLegenda:DeActivate()

	GTPDestroy(oLegenda) //Destroi o objeto

Return uRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} GCTM0203
	Função responsavel pela montagem de uma ViewDef auxiliar
	para visualização dos titulos vinculados ao fornecedor
*/
//------------------------------------------------------------------------------
User Function GCTM0203()
	Local oModel        := modelTitulos()
	Local oViewExec     := FWViewExec():New()
	Local oView         := FWFormView():New()
	Local oStructSE2    := FWFormStruct( 2, 'SE2', {|cCampo| Alltrim(cCampo)+"|" $ 'E2_FILIAL|E2_PREFIXO|E2_NUM|E2_PARCELA|E2_TIPO|E2_VALOR|E2_SALDO|E2_HIST|E2_IRRF|'} )
	Local aButtons      := GtpBtnView(.F.,"",.T.,"Fechar") // "Fechar"

	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()

	IF lE1View // Variavel responsavel por dizer se encontrou algum titulo para apresentar em tela

		oModel:lModify := .F.

		oStructSE2:AddField("E2_LEGEND","00","","",{},"BT","",Nil,Nil,.F.,"",Nil,Nil,Nil,Nil,.T.,Nil)

		oView:SetModel(oModel)

		oView:addGrid( 'SE2_VIEW', oStructSE2, 'SE2TIT' )
		oView:CreateHorizontalBox( 'BOX', 100)
		oView:SetOwnerView('SE2_VIEW','BOX')
		oView:EnableTitleView('SE2_VIEW' , "Títulos à pagar" ) //'Altera Data do Movimento Final'
		oView:SetViewProperty("SE2_VIEW", "GRIDDOUBLECLICK", {{|oGrid,cField,nLineGrid,nLineModel| SetDoubleClick(oGrid,cField)}})

		oView:AddUserButton("Estornar Titulos","", {|oView| FwMsgRun( , {|| estornarTitulo(oView)}, "Estornando título" , "Aguarde..." ) } ,,,,.T./* lShowBar */)

		oViewExec:setModel(oModel)
		oViewExec:SetView(oView)
		oViewExec:setReduction(75)
		oViewExec:SetTitle("Titulos")
		oViewExec:SetButtons(aButtons)
		oViewExec:SetOk({|| .t.})
		oViewExec:SetCloseOnOk({|| .t.})
		oViewExec:setCancel({|| .t.})
		oViewExec:SetOperation(MODEL_OPERATION_UPDATE)

		oViewExec:openView()

	Endif

	oModel:Destroy()

	GtpDestroy(oModel)
	GtpDestroy(oViewExec)

	If !lE1View
		FWAlertWarning("Nenhum titulo encontrado!", "Aviso!")
	Endif

Return

//------------------------------------------------------------------------------
/* /{Protheus.doc} estornarTitulo
	Função responsavel para estornar o titulo do financeiro
	@param oView, object, objeto da view
*/
//------------------------------------------------------------------------------
static Function estornarTitulo(oView)
	Local oMdlSE2 := oView:GetModel("SE2TIT")
	Local aData   := oMdlSE2:GetData()[oMdlSE2:GetLine()]
	Local nRecSE2 := aData[4]
	Local aArea   := GetArea()
	Local nLinAtu := 0
	Local nI      := 0

	Local cFilOld  := cFilAnt
	Local cFilOri  := ""
	Local cPrefTit := ""
	Local cNumTit  := ""
	Local cParcTit := ""
	Local cTipoTit := ""
	Local aTitSE2  := {}

	Private lMsErroAuto := .F.

	IF nRecSE2 > 0
		If FWAlertYesNo("Deseja estornar o titulo?", "Aviso...")
			DbSelectArea('SE2')
			SE2->(DbGoTo(nRecSE2))

			cFilOri  := SE2->E2_FILIAL
			cPrefTit := SE2->E2_PREFIXO
			cNumTit  := SE2->E2_NUM
			cParcTit := SE2->E2_PARCELA
			cTipoTit := SE2->E2_TIPO

			cfilAnt := SE2->E2_FILORIG

			aTitSE2 := {;
				{ "E2_FILIAL"	, SE2->E2_FILIAL  , Nil },;
				{ "E2_PREFIXO"	, SE2->E2_PREFIXO , Nil },;
				{ "E2_NUM"		, SE2->E2_NUM     , Nil },;
				{ "E2_PARCELA"	, SE2->E2_PARCELA , Nil },;
				{ "E2_TIPO"		, SE2->E2_TIPO    , Nil },;
				{ "E2_NATUREZ"	, SE2->E2_NATUREZ , Nil },;
				{ "E2_FORNECE"	, SE2->E2_FORNECE , Nil },;
				{ "E2_LOJA"		, SE2->E2_LOJA    , Nil },;
				{ "E2_EMISSAO"	, SE2->E2_EMISSAO , Nil },;
				{ "E2_VENCTO"	, SE2->E2_VENCTO  , Nil },;
				{ "E2_VENCREA"	, SE2->E2_VENCREA , Nil },;
				{ "E2_VALOR"	, SE2->E2_VALOR   , Nil },;
				{ "E2_SALDO"	, SE2->E2_SALDO   , Nil },;
				{ "E2_HIST"		, SE2->E2_HIST    , Nil },;
				{ "E2_ORIGEM"	, "ERGCTM02"      , Nil };
				}

			MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aTitSE2,, 5) // Exclui o título

			If lMsErroAuto
				MostraErro()

			Else
				oMdlSE2:SetNoDeleteLine(.F.)// NÃO Bloquea deleção da linha
				oMdlSE2:SetNoInsertLine(.F.)// NÃO Bloquea deleção da linha
				oMdlSE2:SetNoUpdateLine(.F.)// NÃO Bloquea deleção da linha
				if oMdlSE2:Length() == 1
					GTPxClearData(oMdlSE2)
				ElseIf oMdlSE2:GetLine() <> oMdlSE2:Length()
					nLinAtu := oMdlSE2:GetLine()

					oMdlSE2:LineShift(oMdlSE2:GetLine(),oMdlSE2:Length())
					//deleta novamente
					oMdlSE2:DeleteLine(.T.,.T.)
					If nLinAtu <> 1
						oMdlSE2:LineShift( oMdlSE2:Length(),nLinAtu)
					Else
						For nI := 1 to oMdlSE2:Length()
							If nI <> oMdlSE2:Length()
								oMdlSE2:LineShift( nI,nI+1)
							Endif
						Next nI
					Endif

					oMdlSE2:GoLine(nLinAtu)
				Else
					oMdlSE2:DeleteLine(.T.,.T.)
				Endif

				oMdlSE2:SetNoDeleteLine(.T.)// Bloquea deleção da linha
				oMdlSE2:SetNoInsertLine(.T.)// Bloquea deleção da linha
				oMdlSE2:SetNoUpdateLine(.T.)// Bloquea deleção da linha

				removeTitZ02(cFilOri,cPrefTit,cNumTit,cParcTit,cTipoTit)
				oMdlSE2:GetModel():lModify := .F.
				CONFIRMSX8()
				FwAlertSuccess("Titulos estronados com sucesso!","Estornado!")
			EndIf

			cFilAnt := cFilOld

			RestArea(aArea)
		EndIf
	Else
		FwAlertInfo("Nenhum titulo encontrado","Falha ao estornar título")
	Endif
return


//------------------------------------------------------------------------------
/* /{Protheus.doc} removeTitZ02
Função responsavel por remover o vinculo com o titulo

@param cFilOri, character, Filial do titulo
@param cPrefTit, character, Prefixo do titulo
@param cNumTit, character, Numero do titulo
@param cParcTit, character, Parcela do titulo
@param cTipoTit, character, Tipo do titulo

@return nil
*/
//------------------------------------------------------------------------------
Static Function removeTitZ02(cFilOri,cPrefTit,cNumTit,cParcTit,cTipoTit)
	Local cQuery := ""

	cQuery := " UPDATE "+RetSqlName("Z02")
	cQuery += " SET "
	cQuery += 	" Z02_SITUAC = '1', "
	cQuery += 	" Z02_FILSE2 = ' ', "
	cQuery += 	" Z02_PREFIX = ' ', "
	cQuery += 	" Z02_NUMTIT = ' ', "
	cQuery += 	" Z02_PARCEL = ' ', "
	cQuery += 	" Z02_TPTITU = ' ' "

	cQuery += " WHERE "
	cQuery += 	" Z02_FILIAL = '"+(cAliasBrw)->A2_FILIAL+"' "
	cQuery += 	" AND Z02_FORNEC = '"+(cAliasBrw)->A2_COD+"' "
	cQuery += 	" AND Z02_LOJA = '"+(cAliasBrw)->A2_LOJA+"' "
	cQuery += 	" and Z02_SITUAC = '2' "
	cQuery += 	" and Z02_FILSE2 = '"+cFilOri+"' "
	cQuery += 	" and Z02_PREFIX = '"+cPrefTit+"' "
	cQuery += 	" and Z02_NUMTIT = '"+cNumTit+"' "
	cQuery += 	" and Z02_PARCEL = '"+cParcTit+"' "
	cQuery += 	" and Z02_TPTITU = '"+cTipoTit+"' "
	cQuery += 	" and D_E_L_E_T_ = ' ' "

	TCSqlExec(cQuery)

return

//------------------------------------------------------------------------------
/* /{Protheus.doc} modelTitulos
Função responsavel pela montagem do modelo de dados auxiliar dos titulos
@return oModel, Modelo de dados dos titulos
*/
//------------------------------------------------------------------------------
Static Function modelTitulos()
	Local oModel     := nil
	local oStructSA2 := FWFormStruct( 1, 'SA2', {|cCampo| Alltrim(cCampo)+"|" $ 'A2_COD|A2_LOJA|A2_NOME|A2_XTIPO|'} )
	local oStructSE2 := FWFormStruct( 1, 'SE2', {|cCampo| Alltrim(cCampo)+"|" $ 'E2_FILIAL|E2_PREFIXO|E2_NUM|E2_PARCELA|E2_TIPO|E2_VALOR|E2_SALDO|E2_HIST|E2_IRRF|'} )

	oStructSE2:AddField('','','E2_LEGEND','BT',1,,,,,,,,,.T.,)

	oModel:= MPFormModel():New( 'MDL_ERGCTM02_TIT')

	oModel:AddFields( 'SA2MASTER', NIL, oStructSA2,/*bPre*/ ,/*bPost*/,/*bLoad*/ {|oMdl| FWLoadByAlias(oMdl, oTable:GetAlias())})

	oModel:AddGrid( "SE2TIT", "SA2MASTER" /*cOwner*/, oStructSE2, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ , {|oMdl| getGridTit(oMdl)} /*bLoad*/)
	oModel:GetModel("SE2TIT"):SetNoDeleteLine(.T.)
	oModel:GetModel("SE2TIT"):SetNoInsertLine(.T.)
	oModel:GetModel("SE2TIT"):SetNoUpdateLine(.T.)
	oModel:SetDescription( "Títulos a Pagar" )

return oModel

//------------------------------------------------------------------------------
/* /{Protheus.doc} getGridTit
Função responsavel pela busca dos titulos do fornecedor

@param oMdl, grid dos titulos
@return aRet, Array contendo os dados do grid de titulos
*/
//------------------------------------------------------------------------------
Static Function getGridTit(oMdl)
	Local aRet := {}
	Local cTmpAlias := GetNextAlias()

	static lE1View := .F.

	BeginSql Alias cTmpAlias
		Select DISTINCT 

			(CASE 
				WHEN E2_SALDO+E2_SDACRES = 0 THEN 'BR_VERMELHO'
				WHEN E2_SALDO+E2_SDACRES <> E2_VALOR+E2_ACRESC THEN 'BR_AZUL'
				ELSE 'BR_VERDE' 
			END) AS E2_LEGEND,
			SE2.E2_FILIAL, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA,SE2.E2_TIPO, 
			SE2.E2_VALOR, SE2.E2_SALDO, SE2.E2_HIST,SE2.E2_IRRF, SE2.R_E_C_N_O_
		From %Table:Z02% Z02
			Inner Join %Table:SE2% SE2 on
				SE2.E2_FILIAL      = Z02.Z02_FILSE2
				AND SE2.E2_PREFIXO = Z02.Z02_PREFIX
				AND SE2.E2_NUM     = Z02.Z02_NUMTIT
				AND SE2.E2_PARCELA = Z02.Z02_PARCEL
				AND SE2.E2_TIPO    = Z02.Z02_TPTITU
				AND SE2.%NotDel%
		Where
			Z02.Z02_FILIAL     = %Exp:(cAliasBrw)->A2_FILIAL%
			AND Z02.Z02_FORNEC = %Exp:(cAliasBrw)->A2_COD%
			AND Z02.Z02_LOJA   = %Exp:(cAliasBrw)->A2_LOJA%
			AND Z02.Z02_SITUAC = '2'
			AND Z02.%NotDel%

	EndSql

	aRet := FWLoadByAlias(oMdl, cTmpAlias)

	lE1View := iif(len(aRet)>0, .T., .F.) // Verifico se encontrou algum titulo

	(cTmpAlias)->(DbCloseArea())

Return aRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} GCTM0201
Função responsavel para carregar os contratos e os valores de DA

@return nil
*/
//------------------------------------------------------------------------------
user Function GCTM0201()
	Local aParamBox := {}
	Local aParam    := {}

	aAdd(aParamBox, { 1, "Periodo Inicial"         , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR01)" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 1, "Periodo Final"           , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR02,.T.)" ,"",".T.",55,.T.})

	If ParamBox( aParamBox,"Calcular D.A.",aParam,,,,,,,,.T.,.T.)
		FwMsgRun( , {|oMessage|  LoadContracts(oMessage,aParam),iif(lA2FonCli == .F., LoadBillings(oMessage, aParam), Nil) }, "Calculando direitos Autorais" , "Aguarde..." )
	Endif
Return
//------------------------------------------------------------------------------
/* /{Protheus.doc} LoadContracts
Função responsavel para carregar os contratos 
// Z01010 - Contratos fornecedor
// Z02010 - Faturamento contrato
@param oMessage, object, objeto de mensagem do FwMsgRun
@return nil 
*/
//------------------------------------------------------------------------------
Static Function LoadContracts(oMessage,aParam)
	Local cTmpAlias := GetNextAlias()
	Local lFound    := .F.
	Local aStruct   := nil
	Local n1        := 0
	Local n2        := 0
	Local nRec      := 0
	Local cTable    :=  '%'+cTblBrwName+'%'
	Local dDtIni    := CTOD(Transform("01"+Alltrim(aParam[1]),"@R 99/99/9999"))
	Local dDtFim    := LastDate(CTOD(Transform("01"+Alltrim(aParam[2]),"@R 99/99/9999")))
	Local nMeses    := DateDiffMonth(dDtIni,dDtFim)+1
	Local dDateAux  := dDtIni
	Local cAnoMes   := ""
	Local cFonCli   := ""
	Local cCN9INIC  := DTOS(dDtIni)
	Local cCN9FIM   := DTOS(dDtFim)

	Static lA2FonCli  := .F.
	Static lZ01Reg    := .F.
	Static lZ01Found  := .F.

	oMessage:SetText("Carregando contratos...")
	ProcessMessages()

	While (caliasbrw)->(!Eof())

		if OMARK:IsMark(cMark) == .T.   // Verifico se é o fornecedor selecionado

			BeginSql Alias cTmpAlias // Query responsavel pela criação de estrutura da Z01 Contratos fornecedor
				Column Z01_DTINI as Date
				Column Z01_DTFIN as Date
				Select
					SA2.A2_FILIAL  AS Z01_FILIAL,
					SA2.A2_COD     AS Z01_FORNEC,
					SA2.A2_LOJA    AS Z01_LOJA,
					SA2.A2_CGC     AS Z01_CGC,
					CN9.CN9_FILIAL AS Z01_FILORI,
					CNA.CNA_CONTRA AS Z01_CONTRA,
					CNA.CNA_REVISA AS Z01_REVISA,
					CNB.CNB_PRODUT AS Z01_PRODUT,
					CNB.CNB_XPERDA AS Z01_PERDA,
					CN9.CN9_DTINIC AS Z01_DTINI,
					CN9.CN9_DTFIM AS Z01_DTFIN
				From %Exp:cTable% SA2
					INNER JOIN %Table:CNA% CNA ON
						CNA.CNA_FORNEC = SA2.A2_COD
						AND CNA.CNA_LJFORN = SA2.A2_LOJA
						AND CNA.CNA_XDA = 'S'
						AND CNA.%NotDel%
					INNER JOIN %Table:CN9%  CN9 ON
						CN9.CN9_FILIAL = CNA.CNA_FILIAL
						AND CN9.CN9_NUMERO = CNA.CNA_CONTRA
						AND CN9.CN9_REVISA = CNA.CNA_REVISA
						AND CN9.CN9_SITUAC = '05'
						AND CN9.CN9_DTINIC >= %Exp:cCN9INIC%
						AND CN9.CN9_DTFIM <=  %Exp:cCN9FIM%
						AND CN9.%NotDel%
					INNER JOIN %Table:CNB%  CNB ON
						CNB.CNB_FILIAL = CNA.CNA_FILIAL
						AND CNB.CNB_CONTRA = CNA.CNA_CONTRA
						AND CNB.CNB_REVISA = CNA.CNA_REVISA
						AND CNB.CNB_NUMERO = CNA.CNA_NUMERO
						AND CNB.%NotDel%
				      Where
					A2_COD = %Exp:(caliasbrw)->A2_COD%
			EndSql

			if (cTmpAlias)->(Eof())
				FwAlertWarning("Não encontrado contrato nesse periodo para o fornecedor "+(caliasbrw)->A2_COD,"Atenção!")
			endif

			aStruct := ( cTmpAlias )->( dbStruct() )

			Z01->(DbSetOrder(2)) // Z01_FILIAL+Z01_FORNEC+Z01_LOJA+Z01_FILORI+Z01_CONTRA+Z01_REVISA
			While (cTmpAlias)->(!Eof())

				lZ01Found := .T.

				lFound := Z01->(DbSeek((cTmpAlias)->(Z01_FILIAL+Z01_FORNEC+Z01_LOJA+Z01_FILORI+Z01_CONTRA+Z01_PRODUT)))
				cFonCli := ALLTRIM(Z01_CGC)

				nRec := ("Z01")->(recno())

				DBSelectArea("SA1")
				DbSetOrder(3)
				if DBSeek(xFilial("SA1")+cFonCli) // Verifico se o autor é um fornecedor/cliente, se sim, o DA não pode ser gerado!
					msginfo("O comprador é um autor/forncedor, não gerará D.A" , "D.A Não gerado!")
					lA2FonCli := .T.
					Return
				else//if !lFound
					//Gera a Z01 Contratos fornecedor
					DbSelectArea("Z01")
					DbGoTo(nRec)
					if !lFound
						Z01->(RecLock("Z01",.T.))
						For n1 := 1 to Len(aStruct)
							if !(Alltrim(aStruct[n1][1]) $ "R_E_C_N_O_|R_E_C_D_E_L_" )
								Z01->&(aStruct[n1][1]) := (cTmpAlias)->&(aStruct[n1][1])    // Gero a Z01 baseado na estrutura da tabela temporaria
							endif
							lZ01Reg := .T. // Valida se existem registros para implementar na Z01
						Next n1
					Else
						Z01->(RecLock("Z01",.F.))
						For n1 := 1 to Len(aStruct)
							if !(Alltrim(aStruct[n1][1]) $ "R_E_C_N_O_|R_E_C_D_E_L_" )
								Z01->&(aStruct[n1][1]) := (cTmpAlias)->&(aStruct[n1][1])    // Altero a Z01 baseado na estrutura da tabela temporaria
							endif
							lZ01Reg := .T. // Valida se existem registros para implementar na Z01
						Next n1
					endif
					dDateAux := dDtIni
					FOR n1 := 1 to nMeses

						cAnoMes := SubStr(DtoS(dDateAux),1,6)
						dDateAux := MonthSum(dDateAux,1)
						// Incluo na Z02 o periodo de faturamento contrato
						If !Z02->(DbSeek((cTmpAlias)->(Z01_FILIAL+Z01_FORNEC+Z01_LOJA+Z01_FILORI+Z01_CONTRA+Z01_REVISA+Z01_PRODUT+cAnoMes)))
							Z02->(RecLock("Z02",.T.))
							For n2 := 1 to Len(aStruct)
								Z02->&(StrTran(aStruct[n2][1],'Z01','Z02')) := (cTmpAlias)->&(aStruct[n2][1])
							Next n2
							Z02->Z02_SITUAC := '1'
							Z02->Z02_ANOMES := cAnoMes
							Z02->Z02_MESANO := SubStr(DtoC(Stod(Z02->Z02_ANOMES +"01")),4,7)
							Z02->(MsUnlock())
						Endif

					Next
					Z01->(MsUnlock())
				Endif
				(cTmpAlias)->(DbSkip())
			End

			(caliasbrw)->(DbSkip())
			(cTmpAlias)->(DbCloseArea())
		else
			(caliasbrw)->(DbSkip())
		endif
	EndDo

	If !lZ01Reg
		FwAlertInfo("Registros ja foram calculados para o fornecedor: "+(caliasbrw)->A2_COD,"Atenção!")
	Elseif lZ01Reg .AND. lZ01Found .and. lFound
		FwAlertSuccess("Todos os contratos e faturamentos dos forncedores foram gerados!","Sucesso!")
	endif

	(caliasbrw)->(DbGoTop()) // volto para o topo do MarkBrowser

return

//------------------------------------------------------------------------------
/* /{Protheus.doc} LoadBillings
Função responsavel para carregar os valores de DA
// Z01010 - Contratos fornecedor
// Z02010 - Faturamento contrato
@param oMessage, object, objeto de mensagem do FwMsgRun
@return nil
*/
//------------------------------------------------------------------------------
Static Function LoadBillings(oMessage,aParam)
	Local cTmpAlias  := GetNextAlias()
	Local cTblName   := "%"+cTblBrwName+"%"
	Local cAnoMesIni := SubStr(DtoS(CTOD(Transform("01"+Alltrim(aParam[1]),"@R 99/99/9999"))),1,6)
	Local cAnoMesFim := SubStr(DtoS(CTOD(Transform("01"+Alltrim(aParam[2]),"@R 99/99/9999"))),1,6)
	//Local cCodNature := AllTrim(SuperGetMV('ES_DANATUR',,"32200001"))//
	Local lZ02Reg    := .F.

	oMessage:SetText("Carregando faturamentos...")
	ProcessMessages()

	While (caliasbrw)->(!Eof())

		if OMARK:IsMark(cMark) == .T. // Verifico se estou posicionado no registro marcado

			// Gero a query para o calculo do faturamento dos contratos do fornecedor
			BeginSql Alias cTmpAlias

		SELECT
			Z02.R_E_C_N_O_ AS Z02RECNO, Z01_PERDA,
			SUM(CASE WHEN F4_XVENESP = '2' OR F4_XVENESP = ' ' THEN D2_QUANT ELSE 0 END ) AS QTD_NORMAL, // Soma a quantidade apenas dos itens de venda normal (Considera NORMAL quando F4_XVENESP = '2' ou em branco)
			//MAX(CASE WHEN F4_XVENESP = '2' OR F4_XVENESP = ' ' THEN SE1.E1_VALLIQ ELSE 0 END ) AS TOTAL_NORMAL, //Obtém o valor líquido máximo (E1_VALLIQ) das vendas NORMAIS 
			SUM(CASE WHEN F4_XVENESP = '2' OR F4_XVENESP = ' ' THEN SD2.D2_TOTAL ELSE 0 END ) AS TOTAL_NORMAL, //Obtém o valor líqutotal das vendas NORMAIS 
			SUM(CASE WHEN F4_XVENESP = '2' OR F4_XVENESP = ' ' THEN D2_DESCON ELSE 0 END) AS DESCONTO_NORMAL, // Soma o valor total de desconto apenas das vendas NORMAIS
			SUM(CASE F4_XVENESP WHEN '1' THEN D2_QUANT ELSE 0 END) AS QTD_ESPECIAL, // Soma a quantidade apenas dos itens marcados como VENDA ESPECIAL (Venda especial é identificada quando F4_XVENESP = '1')
			//MAX(CASE WHEN F4_XVENESP = '1' THEN SE1.E1_VALLIQ ELSE 0 END) AS TOTAL_ESPECIAL // Obtém o valor líquido máximo (E1_VALLIQ) das vendas ESPECIAIS 
			SUM(CASE WHEN F4_XVENESP = '1' THEN SD2.D2_TOTAL ELSE 0 END) AS TOTAL_ESPECIAL // Obtém o valor total das vendas ESPECIAIS 
			FROM %Exp:cTblName% SA2
			INNER JOIN %Table:Z01% Z01 ON
				Z01.Z01_FILIAL = SA2.A2_FILIAL
				AND Z01.Z01_FORNEC = SA2.A2_COD
				AND Z01.Z01_LOJA = SA2.A2_LOJA
				AND Z01.%NotDel%
			INNER JOIN %Table:Z02% Z02 ON
				Z02.Z02_FILIAL = Z01.Z01_FILIAL
				AND Z02.Z02_FORNEC = Z01.Z01_FORNEC
				AND Z02.Z02_LOJA   = Z01.Z01_LOJA
				AND Z02.Z02_FILORI = Z01.Z01_FILORI
				AND Z02.Z02_CONTRA = Z01.Z01_CONTRA
				AND Z02.Z02_REVISA = Z01.Z01_REVISA
				AND Z02.Z02_PRODUT = Z01.Z01_PRODUT
				AND Z02.Z02_ANOMES BETWEEN %Exp:cAnoMesIni% and %Exp:cAnoMesFim%
				AND Z02.Z02_SITUAC = '1'
				AND Z02.%NotDel%
			INNER JOIN %Table:SD2% SD2 ON 
				SD2.D2_FILIAL = Z01.Z01_FILORI
				AND RTRIM(LTRIM(D2_COD)) = RTRIM(LTRIM(Z01_PRODUT))
				AND SD2.D2_EMISSAO BETWEEN Z01.Z01_DTINI AND Z01.Z01_DTFIN
				AND SD2.%NotDel%
				AND SUBSTRING(SD2.D2_EMISSAO, 1, 6) = Z02.Z02_ANOMES
			INNER JOIN %Table:SE1% SE1 ON  
				  SE1.E1_FILIAL   = SD2.D2_FILIAL
                  AND SE1.E1_PREFIXO  = SD2.D2_SERIE
                  AND SE1.E1_NUM      = SD2.D2_DOC
                  AND SE1.E1_TIPO     = 'NF '
                  AND SE1.E1_CLIENTE  = SD2.D2_CLIENTE
                  AND SE1.E1_LOJA     = SD2.D2_LOJA
                  AND SE1.D_E_L_E_T_  = ' '
			INNER JOIN %Table:SF4% SF4 ON 
				SF4.F4_FILIAL = %xFilial:SF4%
				AND SF4.F4_CODIGO = SD2.D2_TES
				AND SF4.%NotDel%
		WHERE
			A2_COD = %Exp:(caliasbrw)->A2_COD%
		GROUP BY
			Z02.R_E_C_N_O_, Z01_PERDA
			EndSql

			Z02->(DbSetOrder(1)) // Z02_FILIAL+Z02_FORNEC+Z02_LOJA+Z02_FILORI+Z02_CONTRA+Z02_REVISA+Z02_PRODUT+Z02_ANOMES

			WHILE (cTmpAlias)->(!Eof())
				Z02->(DbGoTo((cTmpAlias)->Z02RECNO))

				Z02->(RecLock("Z02",.F.))
				Z02->Z02_QTDVEN := (cTmpAlias)->QTD_NORMAL
				Z02->Z02_VLRVEN := (cTmpAlias)->TOTAL_NORMAL
				Z02->Z02_QTDESP := (cTmpAlias)->QTD_ESPECIAL
				Z02->Z02_VLRESP := (cTmpAlias)->TOTAL_ESPECIAL

				Z02->Z02_VLRDA := (cTmpAlias)->(TOTAL_NORMAL + DESCONTO_NORMAL + TOTAL_ESPECIAL) * (cTmpAlias)->Z01_PERDA / 100 // Conta do valor do DA
				Z02->Z02_SITUAC = '1'

				Z02->(MsUnlock())

				lZ02Reg := .T.

				(cTmpAlias)->(DbSkip())

			End
			(cTmpAlias)->(DbCloseArea())
			(caliasbrw)->(DbSkip())
		else
			(caliasbrw)->(DbSkip())
		ENDIF

	EndDo

	If !lZ02Reg
		FwAlertInfo("Valores do DA ja foram calculados para o fornecedor: "+(caliasbrw)->A2_COD,"Atenção!")
	Else
		FwAlertSuccess("Todos os valores dos DA foram gerados!","Sucesso!")
	endif

	(caliasbrw)->(DbGoTop())

Return

//------------------------------------------------------------------------------
/* /{Protheus.doc} LoadTotalValues
Função responsavel para carregar os valores do fornecedor em aberto

@param oMdl, object, modelo de dados
@return aRet, Estrutura de valores dos campos do modelo
*/
//------------------------------------------------------------------------------
Static Function LoadTotalValues(oMdl)
	Local cTmpAlias := GetNextAlias()
	Local nVlrPA    := getPAValue()
	Local aRet      := {}
	Local aCampos   := {}

	BeginSql Alias cTmpAlias
		Select 
			%Exp:nVlrPA%        as VLRPA,
			Sum(Z02.Z02_VLRDA)  as VLRDA,
			Sum(Z02.Z02_VLRVEN) as VLRVEN,
			Sum(Z02.Z02_QTDVEN) as QTDVEN,
			Sum(Z02.Z02_VLRESP) as VLRESP,
			Sum(Z02.Z02_QTDESP) as QTDESP
			
		From %Table:Z02% Z02
		WHERE
			Z02.Z02_FILIAL = %Exp:(cAliasBrw)->A2_FILIAL%
			AND Z02.Z02_FORNEC = %Exp:(cAliasBrw)->A2_COD%
			AND Z02.Z02_LOJA = %Exp:(cAliasBrw)->A2_LOJA%
			AND Z02.Z02_SITUAC = '1'
			AND Z02.%NotDel%
		
	EndSql

	aAdd(aCampos,(cTmpAlias)->VLRPA  )
	aAdd(aCampos,(cTmpAlias)->VLRDA  )
	aAdd(aCampos,(cTmpAlias)->VLRVEN )
	aAdd(aCampos,(cTmpAlias)->QTDVEN )
	aAdd(aCampos,(cTmpAlias)->VLRESP )
	aAdd(aCampos,(cTmpAlias)->QTDESP )
	Aadd(aRet,aCampos)
	Aadd(aRet,0)

	(cTmpAlias)->(DbCloseArea())
return aRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} getPAValue
Função responsavel para carregar os valores do fornecedor em aberto

@return nRet, Valor total de PA do fornecedor
*/
//------------------------------------------------------------------------------
Static Function getPAValue()
	Local cTmpAlias := GetNextAlias()
	Local nRet      := 0

	BeginSql Alias cTmpAlias
		Select Sum(SE2.E2_SALDO) as SALDO
		From %Table:SE2% SE2
		where
			SE2.E2_FILIAL IN (
				SELECT Z01_FILORI
				FROM %Table:Z01%
				where 
					Z01_FILIAL = %Exp:(cAliasBrw)->A2_FILIAL%
					AND Z01_FORNEC = %Exp:(cAliasBrw)->A2_COD%
					AND Z01_LOJA = %Exp:(cAliasBrw)->A2_LOJA%
					AND %Exp:dDataBase% BETWEEN Z01_DTINI AND Z01_DTFIN
					AND %NotDel% 
				)
			AND SE2.E2_FORNECE = %Exp:(cAliasBrw)->A2_COD%
			AND SE2.E2_LOJA =  %Exp:(cAliasBrw)->A2_LOJA%
			AND SE2.E2_TIPO = "PA "
			AND SE2.E2_SALDO > 0
			AND SE2.%NotDel%

	EndSql
	nRet := (cTmpAlias)->SALDO
	(cTmpAlias)->(DbCloseArea())


return nRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} GCTM0202
Função responsavel pela geração de titulos

*/
//------------------------------------------------------------------------------
User Function GCTM0202()
	Local aParamBox := {}
	Local aParam    := {}
	Local aSE2      := {}

	aAdd(aParamBox, { 1, "Periodo Inicial"         , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR01)" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 1, "Periodo Final"           , "  /    ","@R 99/9999","U_GCTM0205(M->MV_PAR02)" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 2, "Conciliação automática?" , 1        ,{"1=Sim","2=Não"}    ,60   ,  ,.T.})

	If ParamBox( aParamBox,"Gerar Titulos de DA",aParam,,,,,,,,.T.,.T.)

		FwMsgRun( , {|oMessage| ;
			aSE2 := GeraTit(;
			oMessage,;
			CTOD(Transform("01"+Alltrim(aParam[1]),"@R 99/99/9999"))/*dDtInicial*/,;
			LastDate(CTOD(Transform("01"+Alltrim(aParam[2]),"@R 99/99/9999")))/*dDtFinal*/;
			),;
			CmpTitulo(oMessage, aSE2,cValToChar(aParam[3]) /*cCmpAuto*/),;
			FwAlertSuccess("Geração dos titulos finalizado!","");
			}, "Geração de Titulos" , "Aguarde..." )

	Endif

return

//------------------------------------------------------------------------------
/* /{Protheus.doc} GCTM0205
Função responsavel pela validação das datas do Parambox
@param cMv, character, valor do parambox
@return lRet, .T.= Valido/.F.= invalido
*/
//------------------------------------------------------------------------------
User Function GCTM0205(cMv, lIgnore)
	Local lRet := .T.
	Local dData := CTOD(Transform("01"+Alltrim(cMv),"@R 99/99/9999"))
	Default lIgnore := .F.
	If lRet := Empty(StrTran(cMv,"/",""))
	ElseIf !(lRet := !Empty(dData))
		FwAlertWarning("Data inválida!","")
	ElseIf !lIgnore .and. !(lRet := MesAno(dData) < MesAno(dDataBase))
		FwAlertWarning("Não é possivel gerar titulos para o periodo informado, informe um periodo máximo até o mês passado!")
	Endif
Return lRet

//------------------------------------------------------------------------------
/* /{Protheus.doc} GeraTit
Função responsavel pela geração dos titulos no contas a pagar
@param oMessage, object, Objeto de mensagem do FwMsgRun
@param dDtIni, date, Data inicial de busca
@param dDtFim, date, Data final de busca

@return aSE2, Array com os titulos gerados
*/
//------------------------------------------------------------------------------
Static Function GeraTit(oMessage,dDtIni, dDtFim)
	Local cTmpAlias  := GetNextAlias()
	Local aSE2       := {}
	Local cAnoMesIni := MesAno(dDtIni)
	Local cAnoMesFim := MesAno(dDtFim)
	Local cTable     := "%"+cTblBrwName+"%"

	Local nDiasVenc	 := SuperGetMV('ES_DADIASV',,5)
	Local cCodNature := AllTrim(SuperGetMV('ES_DANATUR',,"32200001"))//
	Local cNatuTit   := PadR(AllTrim(cCodNature),TamSX3("E2_NATUREZ")[1])
	Local cPrefTit   := PadR(AllTrim("DA"),TamSX3("E2_PREFIXO")[1])
	Local cParcTit   := PadR(AllTrim(""),TamSX3("E2_PARCELA")[1])
	Local cTipoTit   := PadR(AllTrim("FT"),TamSX3("E2_TIPO")[1])
	Local dEmisTit   := dDataBase
	Local dVencTit   := dDataBase + nDiasVenc
	Local cHistCtr   := "DIREITO AUTORAIS "+DtoC(dDtIni)+" A "+DtoC(dDtFim)
	Local cHistTit   := PadR(AllTrim(cHistCtr),TamSX3("E2_HIST")[1])
	Local cNumTit    := ""
	Local cCodForn   := ""
	Local cLojForn   := ""
	Local aDadosSE2  := {}
	Local aLogAuto  := {}
	Local nTotPagar  := 0
	Local _nAux  := 0

	Local cFilOld    := cFilAnt

	Private lMsErroAuto := .F.
	Private	lMsHelpAuto := .T.

	oMessage:SetText("Buscando valores...")
	ProcessMessages()

	BeginSql Alias cTmpAlias
		Select 
			Z02.Z02_FILIAL,
			Z02.Z02_FORNEC,
			Z02.Z02_LOJA,
			SA2.A2RECNO,
			Z02.Z02_FILORI,
			Sum(Z02.Z02_VLRDA) AS Z02_VLRDA
		From %Exp:cTable% SA2
			Inner Join %Table:Z02% Z02 on
				Z02.Z02_FILIAL = SA2.A2_FILIAL
				AND Z02.Z02_FORNEC = SA2.A2_COD
				AND Z02.Z02_LOJA = SA2.A2_LOJA
				AND Z02.Z02_ANOMES BETWEEN %Exp:cAnoMesIni% AND %Exp:cAnoMesFim%
				AND Z02.Z02_SITUAC = '1'
				AND Z02.%NotDel% 
		Where
			SA2.A2_OK = %Exp:cMark%
		GROUP BY
			Z02.Z02_FILIAL,
			Z02.Z02_FORNEC,
			Z02.Z02_LOJA,
			SA2.A2RECNO,
			Z02.Z02_FILORI
	EndSql

	oMessage:SetText("Iniciando geração de titulos...")
	ProcessMessages()

	If (cTmpAlias)->(Eof())
		FwAlertWarning("Nenhum dado encontrado")
		return aSE2
	Endif
	While (cTmpAlias)->(!Eof())
		cFilAnt := (cTmpAlias)->Z02_FILORI

		DbSelectArea("SA2")
		SA2->(DbGoTo((cTmpAlias)->A2RECNO))

		cNumTit   := GtpTitNum('SE2', cPrefTit, cParcTit, cTipoTit)
		cCodForn  := SA2->A2_COD
		cLojForn  := SA2->A2_LOJA
		nTotPagar := (cTmpAlias)->Z02_VLRDA

		aDadosSE2 := {}
		Aadd(aDadosSE2,{"E2_FILIAL" 	,xFilial("SE2")		,Nil})	//Filial
		Aadd(aDadosSE2,{"E2_PREFIXO" 	,cPrefTit			,Nil})	//Prefixo
		Aadd(aDadosSE2,{"E2_NUM" 		,cNumTit 			,Nil})	//Numero
		Aadd(aDadosSE2,{"E2_PARCELA"	,cParcTit			,Nil})	//Parcela
		Aadd(aDadosSE2,{"E2_TIPO" 		,cTipoTit			,Nil})	//Tipo
		Aadd(aDadosSE2,{"E2_FORNECE"	,cCodForn			,Nil})	//Cliente
		Aadd(aDadosSE2,{"E2_LOJA"		,cLojForn			,Nil})	//Loja
		Aadd(aDadosSE2,{"E2_NATUREZ"	,cNatuTit			,Nil})	//Natureza Financeira
		Aadd(aDadosSE2,{"E2_EMISSAO"	,dEmisTit			,Nil})	//Emissão
		Aadd(aDadosSE2,{"E2_VENCTO"		,dVencTit			,Nil})	//Vencimento
		Aadd(aDadosSE2,{"E2_VALOR"		,nTotPagar			,Nil})	//Valor do Titulo
		Aadd(aDadosSE2,{"E2_HIST"		,cHistTit			,Nil})	//Histórico do Titulo
		Aadd(aDadosSE2,{"E2_ORIGEM"		,"ERGCTM02"			,Nil})	//Histórico do Titulo

		//Ordena Array do Execauto Conforme Dicionário de Dados
		aDadosSE2 := FWVetByDic(aDadosSE2,"SE2",.F.)

		lMsErroAuto := .F.

		MSExecAuto({|x,y| FINA050(x,y)},aDadosSE2,3)

		If lMsErroAuto
			MostraErro()
			DisarmTransaction()
			aLogAuto := GetAutoGRLog()
			For _nAux := 1 To Len(aLogAuto)
				_sLogTxt += aLogAuto[_nAux] + CRLF
				If "< -- INVALIDO" $ upper(aLogAuto[_nAux])
					cTMSMSG := Alltrim(Substr(aLogAuto[_nAux],1,At("-",aLogAuto[_nAux])-1))
				EndIf
			Next
		Else
			nRecSE2 := SE2->(Recno())
			aAdd(aSE2,{cCodForn, cLojForn, xFilial("SE2"), cPrefTit ,cNumTit, cParcTit, cTipoTit, nRecSE2, {}})
			UpdateZ02(nRecSE2, cTmpAlias, cAnoMesIni, cAnoMesFim)
			FWAlertSuccess("Titulos gerados com sucesso!", "Sucesso!")
		Endif
		(cTmpAlias)->(DbSkip())
	End
	(cTmpAlias)->(DbCloseArea())
	cFilAnt := cFilOld
Return aSE2

//------------------------------------------------------------------------------
/* /{Protheus.doc} UpdateZ02
Função responsavel pelo vinculo dos titulos com os meses de cada contrato
@param nRecSE2, object, posição da tabela de titulos
@param cTmpAlias, character, tabela utilizada para geração dos titulos
@param cAnoMesIni, date, mes/ano inicial de busca
@param cAnoMesFim, date, mes/ano final de busca

@return aSE2, Array com os titulos gerados
*/
//------------------------------------------------------------------------------
Static Function UpdateZ02(nRecSE2, cTmpAlias, cAnoMesIni, cAnoMesFim)
	Local cQuery := ""

	cQuery := " UPDATE "+RetSqlName("Z02")
	cQuery += " SET "
	cQuery += 	" Z02_SITUAC = '2', "
	cQuery += 	" Z02_FILSE2 = '"+SE2->E2_FILIAL+"', "
	cQuery += 	" Z02_PREFIX = '"+SE2->E2_PREFIXO+"', "
	cQuery += 	" Z02_NUMTIT = '"+SE2->E2_NUM+"', "
	cQuery += 	" Z02_PARCEL = '"+SE2->E2_PARCELA+"', "
	cQuery += 	" Z02_TPTITU = '"+SE2->E2_TIPO+"' "

	cQuery += " WHERE "
	cQuery += 	" Z02_FILIAL = '"+(cTmpAlias)->Z02_FILIAL+"' "
	cQuery += 	" AND Z02_FORNEC = '"+(cTmpAlias)->Z02_FORNEC+"' "
	cQuery += 	" AND Z02_LOJA = '"+(cTmpAlias)->Z02_LOJA+"' "
	cQuery += 	" and Z02_FILORI = '"+(cTmpAlias)->Z02_FILORI+"' "
	cQuery += 	" and Z02_SITUAC = '1' "
	cQuery += 	" AND Z02_ANOMES BETWEEN '"+cAnoMesIni+"'  AND '"+cAnoMesFim+"' "

	TCSqlExec(cQuery)

return

//------------------------------------------------------------------------------
/* /{Protheus.doc} CmpTitulo
Função responsavel pela compensação automatica dos titulos do fornecedor
@param oMessage, object, Objeto de mensagem do FwMsgRun
@param aSE2, array, Array dos titulos gerados
@param cCmpAuto, character, 1= Realiza a compensação automatica / 2-não

@return nil
*/
//------------------------------------------------------------------------------
Static Function CmpTitulo(oMessage, aSE2, cCmpAuto)
	Local n1   := 1
	Local aRecPA  := {}
	Local lSRet   := .F.
	Local lNRet   := .T.

	If cCmpAuto == "1" .AND. Len(aSE2) > 0
		oMessage:SetText("Iniciando compensação automática...")
		ProcessMessages()

		For n1 := 1 to Len(aSE2)
			aRecPA := GetRecPA(aSE2[N1])
			aSE2[n1][9] := aClone(aRecPA)
			if Len(aRecPA) > 0
				if FinCmpAut({aSE2[n1][8]}, aRecPA, {/*lContabiliza,lAglutina,lDigita*/}, /*bBlock*/, /*aEstorno*/, /*nSldComp*/, dDatabase, /*nTaxaPA*/,/*nTaxaNF*/, /*nHdl*/, 0 /*nOperacao*/, /*aRecSE5*/, /*aNDFDados*/, .F./*lHelp*/)
					lSRet := .T. // Se gerou a conciliação
				else
					lNRet := .F. // Se não gerou a conciliação
				endif
			Endif

		Next

		IF lSRet .AND. !lNRet
			FWALERTWARING("Conciliação gerada para alguns titulos","Aviso!")
		elseif   !lSRet .AND. !lNRet
			FWALERTERROR("Conciliação não gerada!","Erro!")
		elseif lSRet .AND. lNRet
			FWALERTSUCCESS("Conciliação gerada!","Sucesso!")
		Endif

	Endif

return

//------------------------------------------------------------------------------
/* /{Protheus.doc} GetRecPA
Função responsavel por pegar os titulos de PA do fornecedor

@param aForn, array, estrutura dos titulos gerado
@return aRecPAs, Array contendo as posições dos titulos de PA
*/
//------------------------------------------------------------------------------
Static Function GetRecPA(aForn)
	Local aRecPAs := {}
	Local cTmpAlias := GetNextAlias()


	BeginSql Alias cTmpAlias
		Select SE2.R_E_C_N_O_
		From %Table:SE2% SE2
		where
			SE2.E2_FILIAL = %Exp:aForn[3]%
			AND SE2.E2_FORNECE = %Exp:aForn[1]%
			AND SE2.E2_LOJA =  %Exp:aForn[2]%
			AND SE2.E2_TIPO = "PA "
			AND SE2.E2_SALDO > 0
			AND SE2.%NotDel%

	EndSql
	while (cTmpAlias)->(!Eof())
		aAdd(aRecPAs, (cTmpAlias)->R_E_C_N_O_)

		(cTmpAlias)->(DbSkip())
	end

	(cTmpAlias)->(DbCloseArea())


return aRecPAs

User Function ERM02TAB()
return oTable

//------------------------------------------------------------------------------
/* /{Protheus.doc} GCTM0202
Função responsavel pela geração de titulos

*/
//------------------------------------------------------------------------------
User Function FILRETDA()
	Local aParamBox := {}
	Local aParam    := {}

	aAdd(aParamBox, { 1, "Periodo Inicial"         , "  /    ","@R 99/9999","M->MV_PAR01" ,"",".T.",55,.T.})
	aAdd(aParamBox, { 1, "Periodo Final"           , "  /    ","@R 99/9999","M->MV_PAR02" ,"",".T.",55,.T.})

	If ParamBox( aParamBox,"Retornar Calculo de DA",aParam,,,,,,,,.T.,.T.)

		FwMsgRun( , {|oMessage| ;
			ResetZ02(;
			oMessage,;
			CTOD(Transform("01"+Alltrim(aParam[1]),"@R 99/99/9999"))/*dDtInicial*/,;
			LastDate(CTOD(Transform("01"+Alltrim(aParam[2]),"@R 99/99/9999")))/*dDtFinal*/;
			),;
			}, "Retornando Calculo de DA" , "Aguarde..." )

	Endif

return


//------------------------------------------------------------------------------
/* /{Protheus.doc} ResetZ02
Função responsavel pelo vinculo dos titulos com os meses de cada contrato
*/
//------------------------------------------------------------------------------
Static Function ResetZ02(oMessage, cAnoMesIni, cAnoMesFim)
	Local cQryZ02 := ""
	Local nRetSQL := 0

	cAnoMesIni := SUBSTR(DTOS(cAnoMesIni),1,6)
	cAnoMesFim := SUBSTR(DTOS(cAnoMesFim),1,6)

	While (caliasbrw)->(!Eof())
		if OMARK:IsMark(cMark) == .T.
			cQryZ02 += " UPDATE  "+RetSqlName("Z02")+" "
			cQryZ02 += " SET  "
			cQryZ02 += " Z02_VLRDA  = 0,  "
			cQryZ02 += " Z02_QTDVEN = 0, "
			cQryZ02 += " Z02_VLRVEN = 0,  "
			cQryZ02 += " Z02_QTDESP = 0,  "
			cQryZ02 += " Z02_VLRESP = 0  "
			cQryZ02 += " WHERE Z02_FORNEC  = '"+(caliasbrw)->A2_COD+"' "
			cQryZ02 += "       AND  Z02_LOJA   = '"+(caliasbrw)->A2_LOJA+"' "
			cQryZ02 += "       AND  Z02_VLRDA    <> '0' "
			cQryZ02 += "       AND  Z02_SITUAC = '1' "
			cQryZ02 += "       AND  Z02_NUMTIT = '' "
			cQryZ02 += "       AND  D_E_L_E_T_ <> '*' "
			cQryZ02 += " AND Z02_ANOMES BETWEEN '"+cAnoMesIni+"'  AND '"+cAnoMesFim+"' "	"

			nRetSQL := TCSqlExec(cQryZ02)
			if nRetSQL <> 0
				msginfo("Erro na execução da query: "+TcSqlError(), "Atenção")
			else
				FwAlertSuccess("DA estronados com sucesso!","Estornado!")
			endif

			(caliasbrw)->(DbSkip())
		else
			(caliasbrw)->(DbSkip())
		endif
	
	enddo

	(caliasbrw)->(DbGoTop())
return

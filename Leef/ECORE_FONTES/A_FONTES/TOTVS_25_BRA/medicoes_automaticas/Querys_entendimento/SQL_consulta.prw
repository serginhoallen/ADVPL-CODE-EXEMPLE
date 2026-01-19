#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FILEIO.CH'
#INCLUDE "FWBROWSE.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'

User Function ChkACNID(cAccKey)

	// Declaracoes Local para FWmBrowse E FWLayer
	Local aCoors := FWGetDialogSize( oMainWnd )
	Local oPanel     as object
	Local oLayer := FWLayer():new() as Object
	Local nPos       as numeric
	Local bFilterOri as array
	Local aIndex     as array

	//Quando ? selecionada uma view com um filtro relacional (acessa outra tabela), o filtro anterior n?o ? removido. Desta forma, caso seja selecionada uma View relacional primeiro remove a view anterior antes de aplicar
	Local lAtuView := .T., bAtuView := {|| If(lAtuView .And. ValType(oBrwJira:oBrowseUI:oViewWidget:getviewactive()) == "O" .And. aScan(aViewsRelacionais, (cId:= oBrwJira:oBrowseUI:oViewWidget:getviewactive():cId)) > 0, (lAtuView := .F., oBrwJira:oBrowseUI:oViewWidget:selectview("FWNOVIEW"), oBrwJira:oBrowseUI:oViewWidget:selectview(cID), lAtuView := .T.), Nil) }

	Private cQry as string
	Private cQryNE as string

	Private aViewsRelacionais as array
	Private oMarca := AF900Mark():New() as Object
	Private oBrwJira as object
	Private bTotaliza := {|| MsAguarde({|| Totaliza() }, "totalizando....") } //"Totalizando parcelas"
	Private oColumn    as object
	Private oColStat   as Object
	Private aMarcados  as array
	Private aSZ8Locks  as array
	Private aCmpZ8     as array
	Private cQrCmpZ8   as string
	Private cNmCmpZ8   as strin
	Private cQuery     as string

	Private oDlg       as object

	//Objetos dos totalizadores (devem ser private para atualiza??o posterior)
	Private oTotVol   as object
	Private oTotPes   as object
	Private oTotItens as object

	//Vari?veis com os valores a serem exibidos nos totalizadores (devem ser private para atualiza??o posterior)

	Private nTotVol    as numeric
	Private nTotPes    as numeric
	Private nTotItens  as numeric
	Private aTbExtra   as array
	Private aCpExtra   as array
	Private aFtExtra   as array

    
   	Private cQryAlias                     as string

	nTotVol    := 0
	nTotPes    := 0
	nTotItens  := 0

	Private aSZ8Locks  := {}
	Private aMatriz := {}

	cQryAlias  := GetNextAlias()

	cVarQry:=fillSql(1,'')
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cVarQry),cQryAlias,.F.,.T. )
	aStrutAux := (cQryAlias)->(DbStruct())
	DbSelectArea('SX3')
	SX3->(DbSetOrder(2)) //X3_CAMPO
	SX3->(DbGoTop())
	For nAtual := 1 To Len(aStrutAux)
		If SX3->(DbSeek(aStrutAux[nAtual][1]))
			cTitulo := Alltrim(SX3->X3_TITULO)
		Else
			cTitulo := Capital(Alltrim(aStrutAux[nAtual][1]))
		endif
		If SX3->X3_TIPO == 'D'
			TcSetField(cQryAlias,Alltrim(aStrutAux[nAtual][1]),"D",8,0)
		EndIf
	Next
	aIndex := {"CN9_ACNID","CN9_NUMERO"}
	//Cria a tela principal, sem bordas, t?tulos ou bot?es
	oDlg := MSDialog():New(aCoors[1],aCoors[2],aCoors[3],aCoors[4],"Conferência contratos E-Core",,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T.,,,,)
	//Cria o objeto visual principal, que ser? divido entre browse e totais
	oLayer:Init(oDlg,.F.)
	oLayer:AddCollumn('COL_MAIN',100,.F.)
	oCol := oLayer:getColPanel('COL_MAIN')
	//Define o percentual para o rodap? de acordo com o tamanho m?nimo para exibi??o dos campos: 75 pxls
	nPercBottom := 35
	//Cria as divis?es entre browse e rodap?. O tamanho percentual do rodap? ser? o calculado acima e do browse ser? o espa?o restante
	oLayer:AddWindow('COL_MAIN','WIN_TOP',"Contratos",100-nPercBottom,.T.,.f.) //"Parcelas de Cambio"
	oLayer:AddWindow('COL_MAIN','WIN_DOWN', "Parcelas/Medição",nPercBottom,.T.,.f.) //"Totais"

	//Cria o objeto do browse das parcelas na por??o superior
	oBrwJira := FWmBrowse():New()
	oBrwJira:SetOwner(oLayer:getWinPanel ('COL_MAIN','WIN_TOP'))
	oBrwJira:SetDescription("Conferencia de Contratos - e-Core")
	oBrwJira:SetDataQuery(.t.)
	oBrwJira:SetQuery(cVarQry)
	oBrwJira:SetQueryIndex(aIndex)
	oBrwJira:DisableDetails()
	oBrwJira:DisableLocate()
	oBrwJira:DisableReport()
	oBrwJira:DisableConfig()
	oBrwJira:SetColumns(QryCols(@cQryAlias))
	oBrwJira:SetAlias(cQryAlias)
	//oBrwJira:SetMenuDef("MenuDef")
	oBrwJira:DisableDetails()//Desabilita a exibi??o dos detalhes do registro
	bKeyF6 := SetKey( VK_F6, { || FWMsgRun( ,{||LoadWK((cQryAlias)->CN9_NUMERO,(cQryAlias)->CN9_REVISA,(cQryAlias)->CN9_ACNID)},,"Caregando ID, Worklogs...") } )

	aLegendas := GetLegenda()
//Habilita a exibi??o de vis?es e gr?ficos
//	oBrwJira:SetAttach( .T. )

//Configura as vis?es padr?o
//	oBrwJira:SetViewsDefault(GetVisions(cVarQry,cQryAlias,aIndex))

   // Campos usados na pesquisa 
	aSeek := {}
	aFilter:= {}
	aCmpZ8:= {"CN9_NUMERO","CN9_ACNID"}
	for kk:=1 to len(aCmpZ8)
		AAdd(aSeek, {GetSx3Cache(aCmpZ8[kk],'X3_TITULO')   ,;
			{{"", GetSx3Cache(aCmpZ8[kk],'X3_TIPO')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_TAMANHO')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_DECIMAL')    ,;
			GetSx3Cache(aCmpZ8[kk],'X3_TITULO')}},	})
		aFilter:= {}
		AAdd(aFilter, {aCmpZ8[kk]    , ;
			GetSx3Cache(aCmpZ8[kk],'X3_TITULO'),;
			GetSx3Cache(aCmpZ8[kk],'X3_TIPO')  , ;
			GetSx3Cache(aCmpZ8[kk],'X3_TAMANHO')    , ;
			GetSx3Cache(aCmpZ8[kk],'X3_DECIMAL'), ""})
	Next kk
	oBrwJira:SetFieldFilter(aFilter)
	oBrwJira:SetUseFilter()
	oBrwJira:SetLocate()
	oBrwJira:SetUseCaseFilter(.T.)
	oBrwJira:SetSeek(,aSeek)
	oBrwJira:Activate()
	ACTIVATE MSDIALOG oDlg CENTERED
	MSunlockAll()

Return Nil

Static Function VldExtra(aCpExtra)

return


Static Function TabBase(cQuery,cSepTC)
	Local cQTabela 	:= " FROM "
	cQTabela 	+= RetSqlName("CN9") +" CN9"
	cQTabela 	+= cSepTC +  RetSqlName("CN1") +" CN1"
	cQTabela 	+= cSepTC +  RetSqlName("CNC") +" CNC"
	cQTabela 	+= cSepTC +  RetSqlName("CNB") +" CNB"
	if len(aTbExtra) > 0
		nx:=0
		cTxtTmp := ''
		aEval(aTbExtra, {|x| nx++, cSepTC +  RetSqlName(aTbExtra[nx]) +" "+ aTbExtra[nx] } )
		cQFlDel	+=  cTxtTmp
		cQTabela 	+=  cTxtTmp
	endif
	cQuery 		+= cQTabela // Adiciona da cQuery
Return(cQuery )

Static Function CmpBase(cQuery,cSepTC)
	Local cQCampo 	:= " CN9.CN9_FILIAL"
	cQCampo 	+= cSepTC + " CN9.CN9_NUMERO"
	cQCampo 	+= cSepTC + " CN9.CN9_REVISA"
	cQCampo 	+= cSepTC + " CN9.CN9_ACNID"
	cQCampo 	+= cSepTC + " CN9.CN9_LIMITE"
	cQCampo 	+= cSepTC + " CN9.CN9_TPCTO"
	cQCampo 	+= cSepTC + " CN1.CN1_MEDTP"
	cQCampo 	+= cSepTC + " CN1.CN1_DESCRI"
	cQCampo 	+= cSepTC + " CNC_LOJACL"
	cQCampo 	+= cSepTC + " CNB.CNB_ITEM"
	cQCampo 	+= cSepTC + " CNB.CNB_PRODUT"
	cQCampo 	+= cSepTC + " CNB_LIMITE"
	cQCampo 	+= cSepTC + " CN9_DTINIT"
	cQCampo 	+= cSepTC + " CN9_DTFIM"
	if len(aCpExtra) > 0
		nx:=0
		cTxtTmp := ''
		aEval(aCpExtra, {|x| nx++, cSepTC +  aCpExtra[nx] } )
		cQCampo +=  cTxtTmp
	endif
	cQuery 		+= cQCampo // Adiciona da cQuery
Return(cQuery)

Static Function FlrBase(cQuery,lRcnAtv)
	Local cQFiltro	:= "	WHERE" // Adiciona da cQuery
	Default lRcnAtv :=.T.
	cQFiltro    += " 	CN9.CN9_FILIAL = '"+xFilial('CN9')+"'"
	cQFiltro 	+= "	AND CN9.CN9_SITUAC         = '05'"
	cQFiltro 	+= "	AND CN1.CN1_FILIAL		   = '" + xFilial("CN1") + "'"
	cQFiltro 	+= "	AND CN1.CN1_CODIGO         = CN9.CN9_TPCTO "
	cQFiltro 	+= "	AND CNC.CNC_FILIAL         = '" + xFilial("CNC") + "'"
	cQFiltro 	+= "	AND CNC.CNC_NUMERO         = CN9.CN9_NUMERO"
	cQFiltro 	+= "	AND CNC.CNC_REVISA         = CN9.CN9_REVISA"
	cQFiltro 	+= "	AND CNB.CNB_FILIAL         = '" + xFilial("CNB") + "'"
	cQFiltro 	+= "	AND CNB.CNB_CONTRA         = CN9.CN9_NUMERO"
	cQFiltro 	+= "	AND CNB.CNB_REVISA         = CN9.CN9_REVISA"

	if len(aFtExtra) > 0
		nx:=0
		cTxtTmp := ''
		aEval(aFtExtra, {|x| nx++, cTxtTmp += "   AND " + aFtExtra[nx]  +CRLF })
		cQFlDel	+=  cTxtTmp
	endif

	cQuery 		+= cQFiltro // Adiciona da cQuery
	if lRcnAtv
		cQuery 		:=OnlyUnDlt(cQuery)
	endif
Return(cQuery)

Static Function OnlyUnDlt(cQuery)
	Local cQFlDel		:= "	AND CNC.D_E_L_E_T_        <> '*'"
	cQFlDel		+= "	AND CN9.D_E_L_E_T_        <> '*'"
	cQFlDel		+= "	AND CNB.D_E_L_E_T_        <> '*'"
	cQFlDel		+= "	AND CN1.D_E_L_E_T_        <> '*'"
	if len(aTbExtra) > 0
		nx:=0
		cTxtTmp := ''
		aEval(aTbExtra, {|x| nx++, cTxtTmp += "   AND " + aTbExtra[nx] +".D_E_L_E_T_ <> '*'"+CRLF })
		cQFlDel	+=  cTxtTmp
	endif
	cQuery 		+= cQFlDel // Adiciona da cQuery
Return(cQuery)


//Objetivo   : Define as op??es dos bot?es do Browse

Static Function MenuDef()
	Local aRotina := {} as array
	aAdd(aRotina, {"Legenda","U_MJELeg",0,4})
	//aAdd(aRotina, {"Marca/Desmarca","JraMarkAll",0,4})
Return aRotina


//    Fun??o     : MJELeg
//    Objetivo   : Exibe tela com o detalhamento das legendas do browse

User Function MJELeg()
Return BrwLegenda("Monitor WorkLogs e-Core", "Legendas", GetLegenda(cQryAlias,.T.))


//  Fun??o     : GetLegenda
//  Objetivo   : Retorna as op??es de legenda para o browse
//  Par?metro  : lFiltro - Indica se deve retornar as condi??es de filtro, al?m das informa??es das cores e t?tulos (Default Falso)

Static Function GetLegenda()
	Local aArea := {}
	Local aLegenda := {}
	Default lFiltro := .F.
	aAdd(aLegenda[Len(aLegenda)], "BR_VERDE")
	aAdd(aLegenda[Len(aLegenda)], "Contrato Vigente" )
Return aLegenda

Static Function GetVisions(cQuery,cQryAlias,aIndex)
	Local oDSView  as object
	Local aVisions := {}
	Local aColunas := {NIL,"Z8_WORKLOG","Z8_PRODUTO","Z8_CONTRAT","Z8_REVISA","Z8_EC09"}  //revisar
	Local aContextos := {"COL_INTEGRADO","COL_NINTEGRADO", "COL_PROBLEMA"}
	Local cFiltro  as string
	Local i        as numeric
	Local oTable   := FwTableAtt():New()
	oTable:SetAlias( cQryAlias )
	For i := 1 To Len(aContextos)
		oDSView    := FWDSView():New()
		oDSView:SetName(AllTrim(Str(i)) + "-" + RetFilter(aContextos[i], .T.))
		oDSView:SetPublic(.T.)
		oDSView:SetCollumns(aColunas)
		oDSView:SetOrder(1)
		oDSView:AddFilter(AllTrim(Str(i)) + "-" + RetFilter(aContextos[i], .T.), RetFilter(aContextos[i], .F.))
		oDSView:SetID(AllTrim(Str(i)))
		//oDsView:SetLegend(.T.)
		oTable:addview(oDSView)
		aAdd(aVisions, oDSView)
	Next
Return oTable:aViews

Static Function RetFilter(cTipo, lNome)

	Local cRet := ""
	Default lNome := .F.

	Do Case
	Case cTipo == "COL_NINTEGRADO" .And. !lNome
		cRet := "Z8_INTEGRA = 'NAO' "
	Case cTipo == "COL_NINTEGRADO" .And. lNome
		cRet := "WorkLog Não Integrado no Protheus"
	Case cTipo == "COL_INTEGRADO" .And. !lNome
		cRet := "Z8_INTEGRA = 'SIM' "
	Case cTipo == "COL_INTEGRADO" .And. lNome
		cRet := "WorkLog Integrado no Protheus"
	Case cTipo == "COL_PROBLEMA" .And. !lNome
		cRet := "alltrim(Z8_PROBLEM) == ''"
	Case cTipo == "COL_PROBLEMA" .And. lNome
		cRet := "Problemas na Integração"
	EndCase

Return cRet


///
//Fun??o     : Totaliza()
//Objetivo   : Totaliza os valores do Pedido de vendas selecionado para a coleta WMS

Static Function Totaliza(cAlias,lMark)

    nTotVol    := 0
    nTotPes    := 0
    nTotItens  := 0


    oTotVol:Refresh()
    oTotPes:Refresh()
    oTotItens:Refresh()

Return Nil


// /{Protheus.doc} QryCols
// Inclui campos no grid da FWmBrowse
// @type function
// @version 12.1.27
// @author tevez
// // @since 20/09/2020
// @param cAlias, character, param_description
// @return return_type, return_description
Static Function QryCols(cQryAlias)
	Local aColumns := {}
	Local aStrutAux := (cQryAlias)->(DbStruct())
	Local cNomCmp	:= ''
	Local cCampo 	:= ''
	Local cTipCmp	:= ''
	Local nTamCmp	:= 0
	Local nDecCmp	:= 0
	Local cPictu 	:= ''
	Local nAtual 	:= 1
	Local cTitulo	:= ''
	Local cMacro	:= ''
	DbSelectArea('SX3')
	SX3->(DbSetOrder(2)) //X3_CAMPO
	For nAtual := 1 To Len(aStrutAux)
		SX3->(DbGoTop())
		cNomCmp := aStrutAux[nAtual][1]
		cCampo  := Alltrim(cNomCmp)
		cTipCmp := aStrutAux[nAtual][2]
		nTamCmp := aStrutAux[nAtual][3]
		nDecCmp := aStrutAux[nAtual][4]
		cPictu  := "@X"
		if (lCmpSx3 := (SX3->(DbSeek(cNomCmp))))
			cTitulo := Alltrim(SX3->X3_TITULO)
			cPictu  := alltrim(SX3->X3_PICTURE)
		Else
			cTitulo := Capital(Alltrim(cNomCmp))
		endif
		if cTipCmp == 'N'
			if nTamCmp >=10 .and. nDecCmp>0
				cPictu := "@R 999,999,999."+repl("9",nDecCmp)
			elseif nDecCmp == 0
				cPictu := "@ "+repl("9",nTamCmp)
			elseif 	nTamCmp <10 .and. nDecCmp>0
				cPictu := "@ "+repl("9",nTamCmp)+"."+repl("9",nDecCmp)
			endif
		endif
		If cTipCmp == 'D'
			cMacro:="{|| STOD((cQryAlias)->("+cCampo+")) }"
			cPictu := "@E 99/99/9999"
		else
			cMacro :="{|| (cQryAlias)->("+cCampo+") }"
		EndIf
		AAdd(aColumns,FWBrwColumn():New())
		aColumns[Len(aColumns)]:SetData( &cMacro ) // Dado que ir? popular o campo
		aColumns[Len(aColumns)]:SetTitle(cTitulo)
		aColumns[Len(aColumns)]:SetPicture(cPictu)
	Next
Return aColumns


Static Function LFRemEsp(cWord)
	cWord := OemToAnsi(AllTrim(cWord))
	cWord := FwNoAccent(cWord)
	cWord := FwCutOff(cWord,.T.)
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,"%","")
	cWord := strtran(cWord,"*","")
	cWord := strtran(cWord,"&","")
	cWord := strtran(cWord,"$","")
	cWord := strtran(cWord,"#","")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","a")
	cWord := strtran(cWord,"@"," ")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","A")
	cWord := strtran(cWord,"?","O")
	cWord := strtran(cWord,"?","U")
	cWord := strtran(cWord,"?",".")
	cWord := strtran(cWord,"?","")
	cWord := strtran(cWord,""+'"'+"","")
	cWord := strtran(cWord,"?","")

Return(cWord)
/*/{Protheus.doc} LoadNwData
Atualiza o objeto com a reexecu??o da query
@type function
@version  
@author tevez
@since 26/08/2021
@param _oMBrowse, variant, param_description
@param cQuery, character, param_description
@return variant, return_description
/*/
Static Function LoadNwData(_oMBrowse,cQuery)
	oBrwJira:SetQuery(cQuery) // Seta um nova query
	oBrwJira:SetColumns(QryCols(cQryAlias))
	oBrwJira:SetAlias(cQryAlias)
	oBrwJira:UpdateBrowse(.T.) // Atualiza os itens do browser
	oBrwJira:Refresh() // Aplica o Refresh no browser
Return

static Function TemCmpQry(cQryAlias,cNomCmp) 
	Local aStrutAux := (cQryAlias)->(DbStruct())
	Local lRet 		:= .F.
	Local nAtual 	:= 0
	For nAtual := 1 To Len(aStrutAux)
		if upper(alltrim(aStrutAux[nAtual][1])) == upper(alltrim(cNomCmp))
		   lRet := .T.
		   EXIT
		endif
	Next
Return(lRet)





Static Function LoadWK(cContrato,cRevisa,cAccID)
((cQryAlias)->CN9_NUMERO,(cQryAlias)->CN9_REVISA,(cQryAlias)->CN9_ACNID
	Local cQry as string
	Local cQryWK  as string
	local lTemPFin := .F.
	Local 
	Private oLotesDIFF as object
	Private oDlgLotesDif as object
	Private oFont       as object
	lTemPFin:=TemCmpQry(cQryAlias,"CNF_COMPET")

	cQry := " SELECT '01' EMPRESA,SZ21.Z2_FILIAL,SZ21.Z2_MEDICAO,SZ21.R_E_C_N_O_ RECSZ,SZ21.Z2_PRODUTO,SZ21.Z2_ROLE,SZ21.Z2_ONCALL,SZ21.Z2_HORAS,SZ21.Z2_DATA,SZ21.Z2_CLIENTE,SZ21.Z2_LOJA,SZ21.Z2_CONTRAT,SZ21.Z2_REVISA,SZ21.Z2_CATCODE,SZ21.Z2_GERAME,SZ21.Z2_USERID,SZ21.Z2_DTENV,SZ21.Z2_DTREC,SZ21.Z2_PROMED,SZ21.Z2_DTINI,SZ21.Z2_DTFIM,SZ21.Z2_MASTER"
	cQry += " FROM  SZ2010  SZ21 WITH (NOLOCK) "
	cQry += " WHERE  SZ21.D_E_L_E_T_<>'*' 
	cQry += " AND SZ21.Z2_CONTRAT='" + cContrato + "' "
	cQry += " AND SZ21.Z2_REVISA = '" + cRevisa + "' "
	if lTemPFin
		cQry += " AND SZ21.Z2_DATA BETWEEN '"+DTOS((cQryAlias)->CNF_DTAINI)+"' AND '"+dtos((cQryAlias)->CNF_DTAFIM)+"' "
	endif
	//cQry += " AND SZ21.Z2_EC10 = '"+alltrim(cAccID)+"' "
	cQry += " Union all"
 	cQry += " SELECT '02' EMPRESA,SZ22.Z2_FILIAL,SZ22.Z2_MEDICAO,SZ22.R_E_C_N_O_ RECSZ,SZ22.Z2_PRODUTO,SZ22.Z2_ROLE,SZ22.Z2_ONCALL,SZ22.Z2_HORAS,SZ22.Z2_DATA,SZ22.Z2_CLIENTE,SZ22.Z2_LOJA,SZ22.Z2_CONTRAT,SZ22.Z2_REVISA,SZ22.Z2_CATCODE,SZ22.Z2_GERAME,SZ22.Z2_USERID,SZ22.Z2_DTENV,SZ22.Z2_DTREC,SZ22.Z2_PROMED,SZ22.Z2_DTINI,SZ22.Z2_DTFIM,SZ22.Z2_MASTER"
	cQry += " FROM  SZ2020 SZ22 WITH (NOLOCK) "
	cQry += " WHERE  SZ22.D_E_L_E_T_<>'*' "
	cQry += " AND SZ22.Z2_CONTRAT='" + cContrato + "' "
	cQry += " AND SZ22.Z2_REVISA = '" + cRevisa + "' "
	if lTemPFin
		cQry += " AND SZ22.Z2_DATA BETWEEN '"+DTOS((cQryAlias)->CNF_DTAINI)+"' AND '"+dtos((cQryAlias)->CNF_DTAFIM)+"' "
	endif

	cQry += " Union all"
 	cQry += " SELECT '03' EMPRESA,SZ23.Z2_FILIAL,SZ23.Z2_MEDICAO,SZ23.R_E_C_N_O_ RECSZ,SZ23.Z2_PRODUTO,SZ23.Z2_ROLE,SZ23.Z2_ONCALL,SZ23.Z2_HORAS,SZ23.Z2_DATA,SZ23.Z2_CLIENTE,SZ23.Z2_LOJA,SZ23.Z2_CONTRAT,SZ23.Z2_REVISA,SZ23.Z2_CATCODE,SZ23.Z2_GERAME,SZ23.Z2_USERID,SZ23.Z2_DTENV,SZ23.Z2_DTREC,SZ23.Z2_PROMED,SZ23.Z2_DTINI,SZ23.Z2_DTFIM,SZ23.Z2_MASTER"
	cQry += " FROM  SZ2030 SZ23 WITH (NOLOCK) "
	cQry += " WHERE  SZ23.D_E_L_E_T_<>'*' "
	cQry += " AND SZ23.Z2_CONTRAT='" + cContrato + "' "
	cQry += " AND SZ23.Z2_REVISA = '" + cRevisa + "' "
	if lTemPFin
		cQry += " AND SZ23.Z2_DATA BETWEEN '"+DTOS((cQryAlias)->CNF_DTAINI)+"' AND '"+dtos((cQryAlias)->CNF_DTAFIM)+"' "
	endif

	cQry += " Union all"
	cQry += " SELECT '05' EMPRESA,SZ25.Z2_FILIAL,SZ25.Z2_MEDICAO,SZ25.R_E_C_N_O_ RECSZ,SZ25.Z2_PRODUTO,SZ25.Z2_ROLE,SZ25.Z2_ONCALL,SZ25.Z2_HORAS,SZ25.Z2_DATA,SZ25.Z2_CLIENTE,SZ25.Z2_LOJA,SZ25.Z2_CONTRAT,SZ25.Z2_REVISA,SZ25.Z2_CATCODE,SZ25.Z2_GERAME,SZ25.Z2_USERID,SZ25.Z2_DTENV,SZ25.Z2_DTREC,SZ25.Z2_PROMED,SZ25.Z2_DTINI,SZ25.Z2_DTFIM,SZ25.Z2_MASTER"
	cQry += " FROM  SZ2050 SZ25 WITH (NOLOCK) "
	cQry += " WHERE  SZ25.D_E_L_E_T_<>'*' "
	cQry += " AND SZ25.Z2_CONTRAT='" + cContrato + "' "
	cQry += " AND SZ25.Z2_REVISA = '" + cRevisa + "' "
	if lTemPFin
		cQry += " AND SZ25.Z2_DATA BETWEEN '"+DTOS((cQryAlias)->CNF_DTAINI)+"' AND '"+dtos((cQryAlias)->CNF_DTAFIM)+"' "
	endif
	cQry += " ORDER BY Z2_WORKLOG "
	cQryWK := GetNextAlias()

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cQryWK,.T.,.T.)
	aWLCPT := {}
	While !eof()
		aadd(aWLCPT,{(cQryWK)->EMPRESA,(cQryWK)->Z2_FILIAL,(cQryWK)->Z2_MEDICAO,(cQryWK)->RECSZ,;
		(cQryWK)->Z2_FILIAL,(cQryWK)->Z2_PRODUTO,(cQryWK)->Z2_ROLE,(cQryWK)->Z2_ONCALL,(cQryWK)->Z2_HORAS,;
		(cQryWK)->Z2_DATA,(cQryWK)->Z2_CLIENTE,(cQryWK)->Z2_LOJA,(cQryWK)->Z2_CONTRAT,(cQryWK)->Z2_REVISA,;
		(cQryWK)->Z2_WORKLOG,(cQryWK)->Z2_CATCODE,(cQryWK)->Z2_GERAME,(cQryWK)->Z2_USERID,(cQryWK)->Z2_DTENV,;
		(cQryWK)->Z2_DTREC,(cQryWK)->Z2_PROMED,(cQryWK)->Z2_DTINI,(cQryWK)->Z2_DTFIM,(cQryWK)->Z2_MASTER})
		DBSkip()
	End
	(cQryAlias)->( DBCloseArea() )

	If  Len(aWLCPT) > 0 .and. !empty(cINPedido)

		DEFINE DIALOG oDlgLotesDif TITLE "Analise  AccountID: " + cAccID  +"  - Contrato/Revisão: " +cContrato+"/" + cRevisa  FROM 0,0 To 40,150
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12 BOLD

		oPanelMeio := TPanel():New(0,0,'',oDlgLotesDif, oDlgLotesDif:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelMeio:Align := CONTROL_ALIGN_ALLCLIENT


		@ 001,001 LISTBOX oLotesDiff ;
			FIELDS	"" ;
			HEADER	"Lote SPARK","Saldo SPARK",;  //	1
		"Validade SPARK",;			// 2
		"Lote PROTHEUS",;			//	3
		"Saldo PROTHEUS",;			// 	4
		"Validade PROTHEUS",;		// 5
		"Divergencia Saldo",;			// 	6
		"Divergencia Validade";		// 7
		SIZE 242, 110 OF oPanelMeio PIXEL
		oLotesDIFF:Align := CONTROL_ALIGN_ALLCLIENT

		bLine := { ||  aWLCPT[oLotesDiff:nAt] }

		oLotesDiff:SetArray( aWLCPT )
		oLotesDiff:bLine := bLine

		ACTIVATE MSDIALOG oDlgLotesDif CENTERED ON INIT ( EnchoiceBar( oDlgLotesDif, { || oDlgLotesDif:End() }, { ||  oDlgLotesDif:End() },,  ) )

	Endif
Return aWLCPT






//  User Function ACC00004()
//  
//  Local aArea   := GetArea()
//  Local oBrowse
//  Local aColCnx := AddFields()
//      oBrowse := FWMBrowse():New()
//      DBSelectArea(cTrabSZ2)   
//  	(cTrabSZ2)->(DBGoTop()) 
//  	oBrowse:SetAlias(cTrabSZ2)
//      oBrowse:setMenuDef('ACC00004')    
//  	oBrowse:SetOnlyFields({'Z8_WORKLOG','Z8_PROBLEM','Z8_EMPRE','Z8_EC10','Z8_USERID','Z8_INTEGRA'})
//  	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'SIM'", "GREEN", "Integrado")
//  	oBrowse:AddLegend( "Alltrim(Z8_INTEGRA) == 'NAO'", "RED", "Somente Jira")    
//  	oBrowse:SetDescription('Monitor / Comparador WorkLog Jira - > Protheus(e-Core)')
//  	oBrowse:DisableDetails()
//      oBrowse:ForceQuitButton()
//  
//  	//oBrowse:ColumnsFields(aColumns)
//  	
//       RestArea(aArea)
//  return oBrowse
//  


// #include 'protheus.ch'
// #include 'fwmvcdef.ch'
// 
// /*/{Protheus.doc} ACC00004
//     Tela de log de integração
//     @type User Function
//     @author Fernando Oliveira Feres
//     @since 22/10/2020
//     @version 1.0
//     @param param, param_type, param_descr
//     @return return, return_type, return_description
//     @example
//     (examples)
//     @see (links_or_references)
//     /*/
// User Function ACC00004()
// 
// Local aArea   := GetArea()
// Local oBrowse
// Local aColCnx := AddFields()
//     
//     DBSelectArea("ZKV")
//     ZKV->(DBSetIndex(RetSqlName("ZKV")+"2"))
//     ZKV->(DBSetOrder(2))
//     OrdDescend(2,RetSqlName("ZKV")+"2" , .T.)
//     ZKV->(DBGoTop())
// 
//     oBrowse := FWMBrowse():New()
//     DBSelectArea("ZKV")    
// 
//     oBrowse:SetAlias("ZKV")
//     oBrowse:SetFields(aColCnx)
//     oBrowse:setMenuDef('ACC00004')    
// 
//     oBrowse:SetOnlyFields({'ZKV_ID','ZKV_LAYOUT','ZKV_ETAPA','ZKV_DATAIN','ZKV_HORAIN','ZKV_HRINI2','ZKV_HRINI3','ZKV_HRINI4','ZKV_HRINI5','ZKV_NUMPAR'})
// 
//     oBrowse:AddLegend("ZKV_ETAPA == '1'", "BLUE", "Requisitando")
//     oBrowse:AddLegend("ZKV_ETAPA == '2'", "ORANGE","Preparando dados")
//     oBrowse:AddLegend("ZKV_ETAPA == '3'", "PINK", "Enviando")
//     oBrowse:AddLegend("ZKV_ETAPA == '4'", "YELLOW", "Processando")
//     oBrowse:AddLegend("ZKV_ETAPA == '5'", "GREEN", "Concluído")
//     
// 	oBrowse:SetDescription('Log de Integracao')
// 	oBrowse:DisableDetails()
//     oBrowse:ForceQuitButton()
// 
//    // oBrowse:Activate()
// 
//      RestArea(aArea)
// return oBrowse
// 
// Static Function AddFields()
// 
//     Local aColumns 	:= {}
//     Local cDic      := "SX3"
//     Local cAliasTmp := "SX3TST"
//     Local cFiltro   := ""
// 
//     cFiltro := "X3_CAMPO == 'ZKV_ID'     .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_LAYOUT' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_ETAPA'  .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_DATAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HORAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI2' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI3' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI4' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI5' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_NUMPAR' "
// 
//     cAliasTmp := "SX3TST"
//     
//     OpenSXs(NIL, NIL, NIL, NIL, NIL, cAliasTmp, cDic, NIL, .F.)
//     (cAliasTmp)->(DbSetFilter({|| &(cFiltro)}, cFiltro))
//     (cAliasTmp)->(DbGoTop())
//     
//     While ! (cAliasTmp)->(Eof())
//         If X3Uso( &("(cAliasTmp)->X3_USADO")) .And. cNivel >= &("(cAliasTmp)->X3_NIVEL")
//         
//             Aadd(aColumns, {&("(cAliasTmp)->X3_TITULO"),;
//                     &("(cAliasTmp)->X3_CAMPO"),;
//                     &("(cAliasTmp)->X3_PICTURE"),;
//                     &("(cAliasTmp)->X3_TAMANHO"),;
//                     &("(cAliasTmp)->X3_DECIMAL"),;   
//                     &("(cAliasTmp)->X3_TIPO"),;
//                     ".T."})     
//                                         
//         EndIf        
//         
//         (cAliasTmp)->(dbSkip())
//     EndDo
// 
// Return(aColumns)

//##**##***###  BLOCO PARA USAR ARRAYS NO BROWSER

//##**##***### 	// #################################################################################################
//##**##***### 	// ####  CAMPOS DA TABELA  BASE  PARA MONTAGEM DOS CMPOS DA QUERY QUEM SERA O BROWSER PRINCIPAL ####
//##**##***### 	// #################################################################################################
//##**##***### 	// #################################################################################################
//##**##***### 	// ####  CAMPOS DA TABELA  BASE  PARA MONTAGEM DOS CMPOS DA QUERY QUEM SERA O BROWSER PRINCIPAL ####
//##**##***### 	cQrCmpZ8 := "Z8_WORKLOG;Z8_PRODUTO;Z8_CONTRAT;Z8_REVISA;Z8_EC09;Z8_ROLE;ROUND(Z8_HORAS,2);Z8_CC;Z8_CLASSE;Z8_ITEM;Z8_CATCODE;Z8_EC05;Z8_EC06;Z8_EC07;Z8_EC08;Z8_EC10;Z8_DATA;Z8_DTINI;Z8_DTFIM;Z8_ONCALL;SZ8.R_E_C_N_O_;Z8_CLIENTE;Z8_LOJA;Z8_PROMED;Z8_HRSMED;Z8_CLORCD;Z8_CLORCC;Z8_OPERD;Z8_OPERC;Z8_UNIDORC;Z8_HRSOVER"
//##**##***### 	// #### ALIAS DOS CAMPOS NA QUERY , QUANDO == NAO USA ALIAS                                     ####
//##**##***### 	cNmCmpZ8 := "Z8_WORKLOG;Z8_PRODUTO;Z8_CONTRAT;Z8_REVISA;Z8_EC09;Z8_ROLE;Z8_HORAS         ;Z8_CC;Z8_CLASSE;Z8_ITEM;Z8_CATCODE;Z8_EC05;Z8_EC06;Z8_EC07;Z8_EC08;Z8_EC10;Z8_DATA;Z8_DTINI;Z8_DTFIM;Z8_ONCALL;SZ8REC        ;Z8_CLIENTE;Z8_LOJA;Z8_PROMED;Z8_HRSMED;Z8_CLORCD;Z8_CLORCC;Z8_OPERD;Z8_OPERC;Z8_UNIDORC;Z8_HRSOVER"
//##**##***### 	// #################################################################################################
//##**##***### 
//##**##***### 	// ##############################################################
//##**##***### 	// #### GERA AS 2 ARRAYS, CAMPO E ALISES                     ####
//##**##***### 	// ##############################################################
//##**##***### 	aZ8FQry :=Strtokarr2(cQrCmpZ8,';',.T.)
//##**##***### 	aZ8TQry :=Strtokarr2(cNmCmpZ8,';',.T.)
//##**##***### 	// ##############################################################
//##**##***### 
//##**##***### 	// ############################################################################
//##**##***### 	// #### CRIA ARRAY MATRIZ E COM AEVAL CONCATENA A LISTA DE CAMPOS DA QUERY ####
//##**##***### 	// ####EM VARIAVEL TEXTO PARA USO DA CRIACAO DA QUERY                      ####
//##**##***### 	// ############################################################################
//##**##***### 	cQry := ""
//##**##***### 	For nCount := 1 To len(aZ8FQry)
//##**##***### 		AAdd( aMatriz,{aZ8FQry[nCount],iif(alltrim(aZ8FQry[nCount]) == alltrim(aZ8TQry[nCount]),'',alltrim(aZ8TQry[nCount]))})
//##**##***### 		cQry +=aMatriz[nCount,1] + ' ' + aMatriz[nCount,2]+ ', '
//##**##***### 	Next nCount
//##**##***### 	cQry := alltrim(cQry)
//##**##***### 	if right(cQry,1) == ','
//##**##***### 		cQry := left(cQry,(len(cQry)-1))
//##**##***### 	endif
//##**##***### //############################################################################

//##**##***### //////////////////////////// FIM BLOCO ARRAYS NO BROWSE ////////////////////////////////

static function fillSql(nTpSql,cComPT)
	Local cQry:=''
	Default nTpSql := 1
	Default cComPT := ''
	//cQry1:="SELECT CN9.CN9_FILIAL, CN9.CN9_NUMERO, CN9.CN9_REVISA,CN9.CN9_ACNID , CN9.CN9_LIMITE, CN9.CN9_TPCTO, CN1.CN1_MEDTP, CN1.CN1_DESCRI,CNF.CNF_FILIAL, CNF.CNF_PARCEL,CNF.CNF_COMPET,CNF.CNF_VLPREV,CNF.CNF_VLREAL,CNF.CNF_SALDO,	CNS.CNS_FILIAL,CNS_SLDQTD,CNS_PRVQTD,CNS_RLZQTD, CNB.CNB_PERC, CNB.CNB_ITEM, CNB.CNB_PRODUT,CNB.CNB_LIMITE"
	cQry:=" SELECT CN9.CN9_FILIAL,CN9.CN9_ACNID, CN9.CN9_NUMERO, CN9.CN9_REVISA , CN9.CN9_LIMITE, CN9.CN9_TPCTO,CN9.CN9_SITUAC,CN1.CN1_MEDTP,CN1.CN1_DESCRI,CNF.CNF_FILIAL"
	if nTpSql>=1
		cQry+=" ,CNF.CNF_PARCEL,CNF.CNF_COMPET,CNF.CNF_DTAINI,CNF.CNF_DTAFIM, CNF.CNF_VLPREV,CNF.CNF_VLREAL,CNF.CNF_SALDO"
	endif
	if nTpSql>=2
		cQry+=" ,CNS.CNS_FILIAL,CNS_SLDQTD,CNS_PRVQTD,CNS_RLZQTD"
	endif
	if nTpSql>=3
		cQry+=" ,CNB.CNB_ITEM, CNB.CNB_PRODUT,CNB.CNB_QUANT,CNB.CNB_QTDMED,CNB.CNB_SLDMED,CNB.CNB_LIMITE"
	endif
	cQry+=" FROM CN9010 CN9, CN1010 CN1, CNC010 CNC
	if nTpSql>=1
		cQry+=" , CNF010 CNF"
	endif
	if nTpSql>=2
		cQry+=" , CNS010 CNS"
	endif
	if nTpSql>=3
		cQry+=" , CNB010 CNB"
	endif
	cQry+=" WHERE "
	cQry+=" (CN9.CN9_SITUAC = '05' OR  CN9.CN9_SITUAC = '07')"
	// ## CN1
	cQry+=" AND CN1.CN1_FILIAL = "+xFilial("CN1")+" AND CN1.CN1_CODIGO = CN9.CN9_TPCTO"
	// ## CNC
	cQry+=" AND CNC.CNC_FILIAL = "+xFilial("CNC")+" AND CNC.CNC_NUMERO = CN9.CN9_NUMERO AND CNC.CNC_REVISA = CN9.CN9_REVISA"
	if nTpSql>=1
		// ## CNF
		cQry+=" AND CNF.CNF_FILIAL = "+xFilial("CNF")+" AND CNF.CNF_CONTRA = CN9.CN9_NUMERO AND CNF.CNF_REVISA = CN9.CN9_REVISA"
	if !(Empty(cComPT))
		cQry+=" AND CNF.CNF_COMPET = '"+ cComPT + "'"
	else	
		cQry+=" AND RIGHT(CNF.CNF_COMPET,4) = '"+ str(year(date()),4,0) + "'"
	endif
	endif
	if nTpSql>=2
		// ## CNS
		cQry+=" AND CNS.CNS_FILIAL = "+xFilial("CNS")+" AND CNS.CNS_CONTRA = CN9.CN9_NUMERO AND CNS.CNS_REVISA = CN9.CN9_REVISA"
		cQry+=" AND CNS.CNS_PARCEL =     CNF.CNF_PARCEL AND CNS.CNS_CRONOG = CNF.CNF_NUMERO AND CNS.CNS_ITEM = CNB.CNB_ITEM"
	endif
	if nTpSql>=3
		// ## CNB
		cQry+=" AND CNB.CNB_FILIAL = "+xFilial("CNB")+" AND CNB.CNB_CONTRA = CN9.CN9_NUMERO AND CNB.CNB_REVISA = CN9.CN9_REVISA"
	endif

	cQry+=" AND CN9.D_E_L_E_T_ <> '*'"
	cQry+=" AND CN1.D_E_L_E_T_ <> '*'"
	cQry+=" AND CNC.D_E_L_E_T_ <> '*'"
	if nTpSql>=1
		cQry+=" AND CNF.D_E_L_E_T_ <> '*'"
	endif
	if nTpSql>=2
		cQry+=" AND CNS.D_E_L_E_T_ <> '*'"
	endif
	if nTpSql>=3
		cQry+=" AND CNB.D_E_L_E_T_ <> '*'"
	endif
	cQry+=" ORDER BY CN9.CN9_FILIAL, CN9.CN9_ACNID ,CN9.CN9_NUMERO"
return(cQry)


//

//  **Bloco da   nova classe. 
//  **
//  **	aCpExtra :={}
//  **	aTbExtra :={}
//  **	aFtExtra :={}
//  **
//  **	aadd(aTbExtra,"CNF")  // PLANILHA FINANCEIRIRA - PARCELAS VALOR
//  **	aadd(aTbExtra,"CNA")  // CRONOGRAMA
//  **	aadd(aTbExtra,"CNS")  // PLANILHA FISICA  - PARCELAS QTD
//  **
//  **	aadd(aCpExtra,"CNF_FILIAL")
//  **	aadd(aCpExtra,"CNF_CONTRA")
//  **	aadd(aCpExtra,"CNF_REVISA")
//  **	aadd(aCpExtra,"CNF_NUMERO")
//  **	aadd(aCpExtra,"CNF_COMPET")
//  **	aadd(aCpExtra,"CNS_SLDQTD")
//  **	aadd(aCpExtra,"CNS_PRVQTD")
//  **	aadd(aCpExtra,"CNS_RLZQTD")
//  **
//  **
//  **	aadd(aFtExtra,"CNF.CNF_FILIAL = '"+xFilial('CNF')+"'")
//  **	aadd(aFtExtra,"CNA.CNA_FILIAL = '"+xFilial('CNF')+"'")
//  **	aadd(aFtExtra,"CNS.CNS_FILIAL + CNS.CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM = '"+ xFilial("CNS") +"'  CN9.CN9_NUMERO + CN9.CN9_REVISA+ CNA.CNA_CRONOG+ CNF.CNF_PARCEL+CNB.CNB_ITEM")
//  **	aadd(aFtExtra,"CNF.CNF_NUMERO = CNA.CNA_CRONOG")
//  **	aadd(aFtExtra,"CNF.CNF_CONTRA = CNA.CNA_CONTRA")
//  **	aadd(aFtExtra,"CNF.CNF_REVISA = CNA.CNA_REVISA")
//  **

// RELACIONAMENTOS 
//#############################################################################################################################################	#	
// ## Tabela Origem			## Tabela Destino						## Expressao Origem			## Expressao Destino		## Relacionamento	#	
// ## CN9 (Contratos)		## CNC (Fornec./Clientes X Contratos.)	## CN9_NUMERO + CN9_REVISA	## CNC_NUMERO + CNC_REVISA	## 1 para N			#	
// ## SA1 (Clientes)		## CNC (Fornec./Clientes X Contratos.)	## A1_COD + A1_LOJA			## CNC_CLIENT + CNC_LOJACL	## 1 para N			#	
// ## SA2 (Fornecedores)	## CNC (Fornec./Clientes X Contratos.)	## A2_COD + A2_LOJA			## CNC_CODIGO + CNC_LOJA	## 1 para N			#	
//#############################################################################################################################################	#	
//##################################################################################################################################################################################################################
// ## Tabela Origem							## Tabela Destino						## Expressao Origem									  ##Expressao Destino									## Relacionamento ##	
// ## CN9 (Contratos)						## CNF (Cronograma Financeiro Contrato)	## CN9_NUMERO + CN9_REVISA							  ## CNF_CONTRA + CNF_REVISA							## 1 para N		  ##	
// ## CNA (Cabecalho Planilhas Contratos)	## CNF (Cronograma Financeiro Contrato)	## CNA_CONTRA + CNA_REVISA + CNA_NUMERO				  ## CNF_CONTRA + CNF_REVISA + CNF_NUMPLA				## 1 para N		  ##	
// ## CNF (Cronograma Financeiro Contrato)	## CNS (Cronograma Fisico)				## CNF_CONTRA + CNF_REVISA + CNF_NUMERO + CNF_PARCEL  ## CNS_CONTRA + CNS_REVISA + CNS_CRONOG + CNS_PARCEL	## 1 para N		  ##	
// ## CNF (Cronograma Financeiro Contrato)	## CXN (Planilha Med. de Contratos)		## CNF_CONTRA + CNF_REVISA + CNF_NUMPLA + CNF_PARCEL  ## CXN_CONTRA + CXN_REVISA + CXN_NUMPLA + CXN_PARCEL	## 1 para N		  ##	
// ## CNF (Cronograma Financeiro Contrato)	## SE2 (Contas a Pagar)					## CNF_CONTRA + CNF_REVISA + CNF_NUMERO				  ## E2_MDCONTR + E2_MDREVIS + E2_MDCRON				## 1 para N		  ##	
// ## SE4 (Condicoes de Pagamento)			## CNF (Cronograma Financeiro Contrato)	## E4_CODIGO										  ## CNF_CONDPG											## 1 para N		  ##	
//##################################################################################################################################################################################################################

//##################################################################################################################################################################################################################
// MONTAGEM QUERY TELA CONSULTA

// a class


	// #######################################################
// 	// ########  CAMPOS   BASE INICIAL DO SELECT   ###########
// 	// #######################################################
// 	cQuery:=CmpBase(cQuery,cSepTC)
// 
// 	// #######################################################
// 	// ##################  TABELAS  ##########################
// 	// #######################################################
// 	cQuery:=TabBase(cQuery,cSepTC)
// 
// 	// #######################################################
// 	// ############  WHERE DA TABELA BASICAS  ################
// 	// ##################  FILTROS  ##########################
// 	// #######################################################
// 	cQuery:=FlrBase(cQuery)
// 
	// #### FIM  DA MONTAGEMDA  QUERY
	// #######################################################
	// ############ FIM  DA MONTAGEMDA #######################
	// #######################################################
	// oQueryGCT:=eCoreQrGCT():New()
	// oQueryGCT:GeraSQL()
	// cVarQry:= QueryGCT:cQuery






#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FIVEWIN.Ch"
#include 'tbiconn.ch'
#include 'topconn.ch'
#include 'protheus.ch'

#Define VISUAL_PROCESSO 2
#Define ALTERA_PROCESSO 4
#Define CANCELAR_PROCESSO 5
#Define REFAZER_INTEGRACAO 6
#Define INCLUI_CADASTRO 3
#Define ALTERA_CADASTRO 4
#DEFINE PADRAO_SISGR                "S"
#DEFINE PADRAO_VISION               "V"
#DEFINE PADRAO_AMBITO               "A"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMISISGR

Painel de Integração SISGR <=> PROTHEUS

@author    Joaquim Novaes Jr
@version   12
@since     07/04/2021
@obs		Atualização 2023.05.24. Eurai Rapelli - #101653 - VERIFICACAO DE OBSERVACOES
@obs		Atualização 2023.08.22. Eurai Rapelli - #105404 - wTMH Ambipar: Erro na integrac?a?o Vision/Protheus - pedido 3020 (No 202308171203840)
@obs		Atualização 2023.08.24. Eurai Rapelli - #105506 - wTMH Ambipar: ERRO AO INTEGRAR - VISION X PROTHEUS 23.08.2023 (No 202308231208728
@obs		Atualização 2023.10.26. Eurai Rapelli - #107797 - wTMH Ambipar: INTEGRAC?A?O PROTHEUS (No 202310201267928
@obs		Atualização 2023.10.26. Eurai Rapelli - #107854 - wTMH Ambipar: Problemas envio de notas para Vision e Sisgr (No 202310241270637
@obs		Atualização 2023.10.26. Eurai Rapelli - #107985 - wTMH Ambipar: Erro Tela de Integrac?a?o SISGR (No 202310261273849
@obs		Atualização 2023.12.06. Eurai Rapelli -  #109587 - wTMH Ambipar: ERRO PAINEL DE INTEGRACAO - (No 202312051315720
@obs		Atualização 2024.01.26. Eurai Rapelli -  #111473 - wTMH Ambipar: NFSe CANCELADA NAO RETORNA PRO VISION CONTROLLER (No 202401251369875
/*/
//------------------------------------------------------------------------------------------

User Function AMISISGR() //(aParams)
	Local oBrowse
	Local oColumn
	Local oDlg
	Local aSX3 := {}
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local nI := 0
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize		:= {}
	Local aObjCoords	:= {}
	Local aBotoes := {}
	Local oFontn       := tFont():New("Verdana", , 16, .T., .T.)
    /*	
	Local aCampos   := {{GetSx3Cache( "C6_NUM" ,"X3_TITULO"), "C6_NUM"    , GetSx3Cache( "C6_NUM" ,"X3_TIPO"), GetSx3Cache( "C6_NUM" ,"X3_TAMANHO"), GetSx3Cache( "C6_NUM" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_ITEM" ,"X3_TITULO"), "C6_ITEM"    , GetSx3Cache( "C6_ITEM" ,"X3_TIPO"), GetSx3Cache( "C6_ITEM" ,"X3_TAMANHO"), GetSx3Cache( "C6_ITEM" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_CLI" ,"X3_TITULO"), "C6_CLI"    , GetSx3Cache( "C6_CLI" ,"X3_TIPO"), GetSx3Cache( "C6_CLI" ,"X3_TAMANHO"), GetSx3Cache( "C6_CLI" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_LOJA" ,"X3_TITULO"), "C6_LOJA"    , GetSx3Cache( "C6_LOJA" ,"X3_TIPO"), GetSx3Cache( "C6_LOJA" ,"X3_TAMANHO"), GetSx3Cache( "C6_LOJA" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_PEDCLI" ,"X3_TITULO"), "C6_PEDCLI"    , GetSx3Cache( "C6_PEDCLI" ,"X3_TIPO"), GetSx3Cache( "C6_PEDCLI" ,"X3_TAMANHO"), GetSx3Cache( "C6_PEDCLI" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_ZZITPCL" ,"X3_TITULO"), "C6_ZZITPCL"    , GetSx3Cache( "C6_ZZITPCL" ,"X3_TIPO"), GetSx3Cache( "C6_ZZITPCL" ,"X3_TAMANHO"), GetSx3Cache( "C6_ZZITPCL" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_ENTREG" ,"X3_TITULO"), "C6_ENTREG"    , GetSx3Cache( "C6_ENTREG" ,"X3_TIPO"), GetSx3Cache( "C6_ENTREG" ,"X3_TAMANHO"), GetSx3Cache( "C6_ENTREG" ,"X3_DECIMAL"),"CENTER"},;
	{GetSx3Cache( "C6_ZZNENTR" ,"X3_TITULO"), "C6_ZZENTCC"    , GetSx3Cache( "C6_ZZENTCC" ,"X3_TIPO"), GetSx3Cache( "C6_ZZENTCC" ,"X3_TAMANHO"), GetSx3Cache( "C6_ZZENTCC" ,"X3_DECIMAL"),"CENTER"},;
	{GetSx3Cache( "C6_ZZDTREP" ,"X3_TITULO"), "C6_ZZDTREP"    , GetSx3Cache( "C6_ZZDTREP" ,"X3_TIPO"), GetSx3Cache( "C6_ZZDTREP" ,"X3_TAMANHO"), GetSx3Cache( "C6_ZZDTREP" ,"X3_DECIMAL"),"CENTER"},;
	{GetSx3Cache( "C6_ZZOBSRP" ,"X3_TITULO"), "C6_ZZOBSRP"    , GetSx3Cache( "C6_ZZOBSRP" ,"X3_TIPO"), GetSx3Cache( "C6_ZZOBSRP" ,"X3_TAMANHO"), GetSx3Cache( "C6_ZZOBSRP" ,"X3_DECIMAL"),"LEFT"},;
	{GetSx3Cache( "C6_ZZQTREP" ,"X3_TITULO"), "C6_ZZQTREP"    , GetSx3Cache( "C6_ZZQTREP" ,"X3_TIPO"), GetSx3Cache( "C6_ZZQTREP" ,"X3_TAMANHO"), GetSx3Cache( "C6_ZZQTREP" ,"X3_DECIMAL"),"RIGHT"} }
    */
	Local aCampos := {}
	Local cCampos := ""
	Local aZD_STINTEG := {Space(12),;
		"1-Tab Integ.",;
		"2-PV/Cli Int",;
		"3-NF Inserid",;
		"4-NF Integra",;
		"5-Cancelado "}
	Local nField		:= 00

	Private cZD_FILIAL  := cFilAnt
	Private cZD_CGC     := CriaVar("ZD_CGC",.F.)
	//Private cZD_CLIENTE := CriaVar("ZD_CLIENTE",.F.)
	Private cZD_NUM := CriaVar("ZD_NUM",.F.)
	Private cZD_NOME := CriaVar("ZD_NOME",.F.)
	//Private cZD_LOJA := CriaVar("ZD_LOJA",.F.)
	Private dZD_DTINTEG := CriaVar("ZD_DTINTEG",.F.)
	Private cCadastro := "Painel de Integração SISGR - PROTHEUS"
	Private cZD_STINTEG := Space(12) //"Tab Integ."
	Private cZD_NUMBM := CriaVar("ZD_NUMBM",.F.)
	Private cZD_IDSISGR := CriaVar("ZD_IDSISGR",.F.)
	Private INCLUI := .F.

	aFields := GetFields("SZD")
    For nField := 1 To Len(aFields)
		If GetSX3Cache(aFields[nField],"X3_BROWSE") == 'S' //If X3Uso(SX3->X3_USADO) .OR. AllTrim(aFields[nField]) $ "ZD_FILIAL/"
			AADD(aCampos,{GetSX3Cache(aFields[nField] ,"X3_TITULO"),;
				aFields[nField],;
				GetSX3Cache(aFields[nField], "X3_TIPO"),;
				GetSX3Cache(aFields[nField], "X3_TAMANHO"),;
				GetSX3Cache(aFields[nField], "X3_DECIMAL"),;
				IIF(GetSX3Cache(aFields[nField],"X3_TIPO") == "N", "RIGHT", IIF(GetSX3Cache(aFields[nField], "X3_TIPO") == "C", "LEFT", "CENTER"))})
		EndIf
	Next nField

	For nI := 1 To Len(aCampos)
		cCampos += IIF(Empty(cCampos),"",",")
		If aCampos[nI,3] == "D"
			cCampos += "SubString("+AllTrim(aCampos[nI,2])+",7,2)+'/'+SubString("+AllTrim(aCampos[nI,2])+",5,2)+'/'+SubString("+AllTrim(aCampos[nI,2])+",1,4) "+AllTrim(aCampos[nI,2])
		ElseIf aCampos[nI,3] == "M"
			cCampos += "ISNULL(CONVERT(VARCHAR(8000),CONVERT(VARCHAR(8000),CONVERT(VARBINARY(8000),"+AllTrim(aCampos[nI,2])+"))),'') "+AllTrim(aCampos[nI,2])
		ElseIf AllTrim(aCampos[nI,2]) == "ZD_TPFRETE"
			cCampos += "CASE WHEN "+AllTrim(aCampos[nI,2])+" = 'C' THEN 'CIF' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'F' THEN 'FOB' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'T' THEN 'Por Conta de Terceiros' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'S' THEN 'Sem Frete' "
			cCampos += "ELSE 'Outros' END "+AllTrim(aCampos[nI,2])
		ElseIf AllTrim(aCampos[nI,2]) == "ZD_TIPO"
			cCampos += "CASE WHEN "+AllTrim(aCampos[nI,2])+" = 'N' THEN 'Normal' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'C' THEN 'Compl.Preços' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'I' THEN 'Compl.ICMS' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'P' THEN 'Compl.IPI' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'D' THEN 'Dev.Compras' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'B' THEN 'Utiliza Fornecedor' "
			cCampos += "ELSE 'Outros' END "+AllTrim(aCampos[nI,2])
		ElseIf AllTrim(aCampos[nI,2]) == "ZD_STINTEG"
			cCampos += "CASE WHEN "+AllTrim(aCampos[nI,2])+" = 'T' THEN '1' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'P' THEN '2' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'N' THEN '4' "
			cCampos += "WHEN "+AllTrim(aCampos[nI,2])+" = 'I' THEN '3' "
			cCampos += "ELSE '5' END "+AllTrim(aCampos[nI,2])
		Else
			cCampos += AllTrim(aCampos[nI,2])
		EndIf

		AADD(aSX3,{aCampos[nI,2],aCampos[nI,6]})
	Next nI
	cCampos += IIF(Empty(cCampos),"",",")+"R_E_C_N_O_ RECNOSZD"

	aadd(aBotoes,{"", {||U_MAN_AMISISGR(cAlias,oBrowse,2)},"Visualizar","Visualizar"})
	aadd(aBotoes,{"", {||U_MAN_AMISISGR(cAlias,oBrowse,4)},"Alterar Dados","Alterar Dados"})
	aadd(aBotoes,{"", {||U_MAN_AMISISGR(cAlias,oBrowse,5)},"Cancelar Integração","Cancelar Integração"})
	aadd(aBotoes,{"", {||U_MAN_AMISISGR(cAlias,oBrowse,6)},"Refazer Integração","Refazer Integração"})

	cQuery := "SELECT "+cCampos
	cQuery += " FROM "+RetSqlName("SZD")+" SZD"
	cQuery += " WHERE"
	cQuery += " SZD.D_E_L_E_T_ = ''"
	cQuery += " ORDER BY ZD_FILIAL,ZD_CODINTE"

	// Obtém a a área de trabalho e tamanho da dialog
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] of oMainWnd PIXEL  PIXEL

	oPanelA := tPanel():New(21, 1, "", oDlg,,,,,, aObjSize[2,4], 80)
	oPanelB := tPanel():New(80, 1, "", oDlg,,,,,, aObjSize[2,4], aObjSize[2,3]-80)

	oSay1 := TSay():New(020, 005,{||OemToAnsi(GetSx3Cache( "ZD_FILIAL" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	@ 019  ,030 MSGET oZD_FILIAL VAR cZD_FILIAL SIZE 30,010 F3 "SM0" VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	oSay1 := TSay():New(020, 075,{||OemToAnsi(GetSx3Cache( "ZD_CGC" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	@ 019  ,115 MSGET oZD_CGC VAR cZD_CGC SIZE 060,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	oSay1 := TSay():New(020, 195,{||OemToAnsi(GetSx3Cache( "ZD_NOME" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	@ 019  ,225 MSGET oZD_NOME VAR cZD_NOME SIZE 130,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	//oSay1 := TSay():New(020, 305,{||OemToAnsi("Loja: ")},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	//@ 019  ,330 MSGET oZD_LOJA VAR cZD_LOJA SIZE 20,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_CLIENTE,cZD_LOJA,cZD_NUM,dZD_DTINTEG) PIXEL OF oPanelA

	oSay1 := TSay():New(020, 365,{||OemToAnsi(GetSx3Cache( "ZD_NUM" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	@ 019  ,410 MSGET oZD_NUM VAR cZD_NUM SIZE 50,010 F3 "SC5" VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	oSay1 := TSay():New(020, 480,{||OemToAnsi(GetSx3Cache( "ZD_DTINTEG" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 010)
	@ 019  ,525 MSGET oZD_DTINTEG VAR dZD_DTINTEG SIZE 50,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM) PIXEL OF oPanelA

	oSay1 := TSay():New(020, 585,{||OemToAnsi(GetSx3Cache( "ZD_STINTEG" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,60, 006) //	@ nLinha-002  ,005 SAY "Status Integração: " OF oPanelB PIXEL
	oZD_STINTEG := TComboBox():New(019, 630, bSetGet(cZD_STINTEG), aZD_STINTEG, 45, 010, oPanelA,,,{|| FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM)},,, .T.)

	oSay1 := TSay():New(040, 005,{||OemToAnsi(GetSx3Cache( "ZD_NUMBM" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,80, 010)
	@ 039  ,055 MSGET oZD_NUMBM VAR cZD_NUMBM SIZE 100,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	oSay1 := TSay():New(040, 185,{||OemToAnsi(GetSx3Cache( "ZD_IDSISGR" ,"X3_TITULO"))},oPanelA,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,80, 010)
	@ 039  ,225 MSGET oZD_NUMBM VAR cZD_IDSISGR SIZE 60,010 VALID FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR) PIXEL OF oPanelA

	oBrowse := FWBrowse():New(oPanelB)
	oBrowse:SetDataQuery(.T.)
	oBrowse:SetQuery( cQuery )
	oBrowse:SetAlias(cAlias)
	oBrowse:DisableReport()

	// Adiciona legenda no Browse
	oBrowse:AddLegend('ZD_STINTEG == "1"',"GREEN","Tabelas de Integração Geradas")
	oBrowse:AddLegend('ZD_STINTEG == "2"',"BLUE","Cliente e Pedido de Venda Atualizados")
	oBrowse:AddLegend('ZD_STINTEG == "3"',"PINK","Nota Fiscal Automática Inserida")
	oBrowse:AddLegend('ZD_STINTEG == "4"',"RED","Nota Fiscal Integrada com SISGR")
	oBrowse:AddLegend('ZD_STINTEG == "5"',"BLACK","Processo de Integração Cancelado")

	For nI := 1 To Len(aSX3)
		oColumn := FWBrwColumn():New()
		//If AllTrim(aSX3[nI,1]) == "Z2_DATA"
		//	oColumn:SetData({||Ctod(DATAAGE)})
		//Else
		oColumn:SetData(&("{||"+aSX3[nI,1]+"}"))
		//EndIf
		oColumn:SetTitle(GetSX3Cache(aSX3[nI,1],"X3_TITULO"))
		oColumn:SetSize(GetSX3Cache(aSX3[nI,1],"X3_TAMANHO"))
		oColumn:SetPicture(GetSX3Cache(aSX3[nI,1],"X3_PICTURE"))
		oColumn:SetAlign(aSX3[nI,2])
		oBrowse:SetColumns({oColumn})
	Next nI

	// Ativação do Browse
	oBrowse:Activate()

	FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR)

	EnchoiceBar(oDlg, {|| oDlg:End() }, {|| oDlg:End() },,aBotoes)

	ACTIVATE MSDIALOG oDlg CENTERED

Return


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} FILTRA_BRW

Função para estabelecer filtros

@author    Joaquim Novaes Jr
@version   12
@since     07/04/2021
/*/
//------------------------------------------------------------------------------------------

Static Function FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR)
	Local lRet := .T.
	Local cCondicao := ""

	If !Empty(cZD_FILIAL)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_FILIAL == '"+cZD_FILIAL+"'"
	EndIf
	If !Empty(cZD_CGC)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_CGC == '"+cZD_CGC+"'"
	EndIf
	If !Empty(cZD_NUMBM)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"'"+AllTrim(cZD_NUMBM)+"' $ ZD_NUMBM"
	EndIf
	If !Empty(cZD_NOME)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"'"+AllTrim(cZD_NOME)+"' $ ZD_NOME"
	EndIf
	If !Empty(cZD_NUM)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_NUM == '"+cZD_NUM+"'"
	EndIf
	If !Empty(dZD_DTINTEG)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_DTINTEG == '"+Dtoc(dZD_DTINTEG)+"'"
	EndIf
	If !Empty(cZD_STINTEG)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_STINTEG == '"+SubStr(cZD_STINTEG,1,1)+"'"
	EndIf
	If !Empty(cZD_IDSISGR)
		cCondicao += IIF(Empty(cCondicao),""," .AND. ")+"ZD_IDSISGR == '"+cZD_IDSISGR+"'"
	EndIf

	If !Empty(cCondicao)
		(cAlias)->(DbSetFilter({||&cCondicao},cCondicao))
		oBrowse:updateBrowse()
		//oBrowse:GoTo(nReg)
	Else
		oBrowse:CleanFilter()
	EndIf

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} CPR_AGECAM

Chama tela reprogramacao

@author	Joaquim Novaes
@since	05/12/2019
@version P12

/*/
//-------------------------------------------------------------------
/*
User Function REPPVSTAR(oBrowse,cAlias,cC6_NUM,cC6_ITEM,cC6_CLI,cC6_LOJA,cC6_PEDCLI,cC6_ZZITPCL)
	Local nPos := oBrowse:NCURSORPOS
	
		SC6->(DbGoTo( (cAlias)->RECNOSC6 ))
		
		REPRENTR()

		oBrowse:Refresh()

		FILTRA_BRW(oBrowse,cAlias,cC6_NUM,cC6_ITEM,cC6_CLI,cC6_LOJA,cC6_PEDCLI,cC6_ZZITPCL)

		oBrowse:GoDown(nPos)
	
Return()
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} REPRENTR

Tela para alterar campos de Reprogramacao no Pedido de
vendas C6_ZZDTREP, C6_ZZOBSRP, C6_ZZQTREP, C6_ZZENTCC

@author	Joaquim Novaes
@since	05/12/2019
@version P12

/*/
//-------------------------------------------------------------------
/*
Static Function REPRENTR()

	Local _oDlg
	Local _nOpcX      := 0
	Local _cPedido    := SC6->C6_NUM
	Local _cItem      := SC6->C6_ITEM
	Local dC6_ZZDTREP := SC6->C6_ZZDTREP
	Local cC6_ZZOBSRP := SC6->C6_ZZOBSRP
	Local cC6_ZZQTREP := SC6->C6_ZZQTREP
	Local dC6_ZZENTCC  := SC6->C6_ZZENTCC

	Define MsDialog _oDlg Title "Reprogramação de Pedido de Venda" From 000,000 To 310,438 Colors 0,16777215 Pixel

	@ 042,047  Say    oSay1   Prompt  "Pedido"                       Size 025,007 Of _oDlg Colors 0,16777215 Pixel
	@ 040,070  MsGet  oGet1   Var     _cPedido When .F.              Size 040,010 Of _oDlg Colors 0,16777215 Pixel

	@ 042,123  Say    oSay2   Prompt  "Item"                         Size 025,007 Of _oDlg Colors 0,16777215 Pixel
	@ 040,140  MsGet  oGet2   Var     _cItem   When .F.              Size 030,010 Of _oDlg Colors 0,16777215 Pixel

	@ 061,002  Group  oGrp1   To 100,220 PROMPT " Reprogramação de Entrega "      Of _oDlg Color  0,16777215 Pixel

	@ 075,007  Say    oSay3   Prompt  "Data"                         Size 025,007 Of _oDlg Colors 0,16777215 Pixel
	@ 083,007  MsGet  oGet3   Var     dC6_ZZDTREP                    Size 040,010 Of _oDlg Colors 0,16777215 Pixel

	@ 075,055  Say    oSay5   Prompt  "Observação"                   Size 050,007 Of _oDlg Colors 0,16777215 Pixel
	@ 083,055  MsGet  oGet4   Var     cC6_ZZOBSRP                    Size 160,010 Of _oDlg Colors 0,16777215 Pixel

	@ 105,002  Group  oGrp2   To 146,220 PROMPT "Alteração de Entrega Contratual Corrigida" Of _oDlg Color  0,16777215 Pixel

	@ 119,007  Say    oSay6   Prompt  GetSx3Cache( "C6_ZZENTCC" ,"X3_TITULO")                    Size 050,007 Of _oDlg Colors 0,16777215 Pixel
	@ 128,007  MsGet  oGet7   Var     dC6_ZZENTCC                     Size 040,010 Of _oDlg Colors 0,16777215 Pixel

	Activate MsDialog _oDlg Centered On Init EnchoiceBar(_oDlg, { || _nOpcX := 1, _oDlg:End()}, { || _nOpcX := 0, _oDlg:End()},,)

	If _nOpcX == 1
		RecLock("SC6")
		SC6->C6_ZZQTREP := cC6_ZZQTREP + IIf(SC6->C6_ZZDTREP <> dC6_ZZDTREP, 1, 0)
		SC6->C6_ZZDTREP := dC6_ZZDTREP
		SC6->C6_ZZOBSRP := cC6_ZZOBSRP
		SC6->C6_ZZENTCC := dC6_ZZENTCC
		MsUnLock()
	EndIf

Return()
*/


//-------------------------------------------------------------------
/*/{Protheus.doc} MAN_AMISISGR

Tela para alterar campos de Reprogramacao no Pedido de
vendas C6_ZZDTREP, C6_ZZOBSRP, C6_ZZQTREP, C6_ZZENTCC

@author	Joaquim Novaes
@since	05/12/2019
@version P12

/*/
//-------------------------------------------------------------------

User Function MAN_AMISISGR(cAlias,oBrowse,nOpc)

	LOCAL oDlgM,oSize
	Local aSizeAut		:= MsAdvSize(,.F.)
	Local aInfo 		:= {}
	Local aPosObj		:= {}
	Local nI := 0
	Local nJ := 0
	Local cCampo := ""
	Local cCampo1 := ""
	Local cCampo2 := ""
	Local cDelOk 			:= 	"AllwaysFalse"
	Local cFieldOk			:=	"AllwaysTrue"
	Local cLinedOk			:=	"AllwaysTrue"
	Local cAllOk			:=	"AllwaysTrue"
	Local aButtons   := {}
	Local lGrava := .F.
	Local aCamposN1 := {}
	Local aCamposN2 := {}
	Local aCamposN3 := {}
	//Local aCmpAltN1 := {}
	Local aIntegrN1 := {}
	Local aIntegrN2 := {}
	Local aIntegrN3 := {}
	Local nOpcN1 := IIF(nOpc <= 5,nOpc,2)
	Local nOpcN2 := IIF(nOpc <= 5,nOpc,2)
	Local nOpcN3 := IIF(nOpc <= 5,nOpc,2)
	Local cCabecalho := "Processo de Integração - "
	Local cFilAux := cFilAnt
	Local aRetorno := {.T.,"","","",""}
    Local nField := 0
	//Local cCli_Ambipar := SuperGetMv("ZZ_CLIAMBI",.F.,"")

	Local oFont := TFont():New('Verdana',,-18,.T.,.T.)
	Local lGera_NF  := SuperGetMv("AM_NFAUTOM",.F.,.F.)

	Private aHeaderN1 := {}
	Private aHeaderN2 := {}
	Private aHeaderN3 := {}
	Private aColsN3 := {}
	Private aObriga := {"ZC_END","ZC_EST","ZC_COD_MUN","ZC_BAIRRO","ZC_CEP","ZC_DDD","ZC_DDI","ZC_TEL","ZC_PAIS","ZC_EMAIL","ZC_ENDCOB","ZC_CODSIAF","ZD_NATUREZ"}
	Private lEncerra := .F.
	Private oGetCabN1,oGetCabN2,oGetN3
	Private cSZD := cAlias

	If nOpc == VISUAL_PROCESSO
		cCabecalho += "Visualizar"
	ElseIf nOpc == ALTERA_PROCESSO
		cCabecalho += "Alterar"
	ElseIf nOpc == CANCELAR_PROCESSO
		cCabecalho += "Cancelar"
	ElseIf nOpc == REFAZER_INTEGRACAO
		cCabecalho += "Refazer Integração"
	EndIf

	aRotina := { { "","", 0 , 1},;
		{ "","", 0 , 2},;
		{ "","", 0 , 3},;
		{ "","", 0 , 4}}

	SZC->(dbSetOrder(1))
	SZC->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))

	SZD->(dbSetOrder(1))
	SZD->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))

	If nOpc <> 2
		If SZD->ZD_STINTEG == 'P'
			Aviso("Atencao","Atualização não poderá ser realizada pois processo já possui Cliente e Pedido integrados no Protheus...",{"Ok"},3)
			Return
		ElseIf SZD->ZD_STINTEG == "N"
			Aviso("Atencao","Atualização não poderá ser realizada pois processo já possui Cliente, Pedido e NF integrados no Protheus...",{"Ok"},3)
			Return
		ElseIf SZD->ZD_STINTEG == "I"
			Aviso("Atencao","Atualização não poderá ser realizada pois processo já possui  NF automáticana inserida...",{"Ok"},3)
			Return
		ElseIf SZD->ZD_STINTEG == "C"
			Aviso("Atencao","Atualização não poderá ser realizada pois processo já se encontra CANCELADO...",{"Ok"},3)
			Return
		EndIf
	EndIf


    aCamposN1 := GetFields("SZC")
    aCamposN2 := GetFields("SZD")
    aCamposN3 := GetFields("SZE")

    For nField := 1 To Len(aCamposN3)
        Aadd(aHeaderN3,{GetSX3Cache(aCamposN3[nField], "X3_TITULO")	,;
            GetSX3Cache(aCamposN3[nField], "X3_CAMPO")	,;
            GetSX3Cache(aCamposN3[nField], "X3_PICTURE") ,;
            GetSX3Cache(aCamposN3[nField], "X3_TAMANHO") ,;
            GetSX3Cache(aCamposN3[nField], "X3_DECIMAL") ,;
            GetSX3Cache(aCamposN3[nField], "X3_VLDUSER")	,;
            GetSX3Cache(aCamposN3[nField], "X3_USADO")	,;
            GetSX3Cache(aCamposN3[nField], "X3_TIPO")	,;
            GetSX3Cache(aCamposN3[nField], "X3_F3")		,;
            GetSX3Cache(aCamposN3[nField], "X3_ARQUIVO")	,;
            GetSX3Cache(aCamposN3[nField], "X3_CBOX")  })
    Next nField

	SZE->(dbSetOrder(1))
	SZE->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))
	While !SZE->(Eof()).AND. SZE->(ZE_FILIAL+ZE_CODINTE) == (cAlias)->(ZD_FILIAL+ZD_CODINTE)
		AADD(aColsN3,Array(Len(aHeaderN3)+1))

		For nI := 1 To Len(aHeaderN3)
			cCampo := "SZE->"+aHeaderN3[nI,2]

			aColsN3[Len(aColsN3),nI] := &cCampo
		Next nI

		aColsN3[Len(aColsN3),Len(aHeaderN3)+1] := .F.

		SZE->(dbSkip())
	End

	RegToMemory("SZC",.F.)
	RegToMemory("SZD",.F.)
	//aEval(aHeaderN1, {|x| AADD(aFields, x[2])})

	//Seta Variavel de Resultado
	/*
	If nOpc == 4
		lResult := .T.
		aObriga := {"ZA_PRCUNIT","ZA_PRTOTAL","ZA_PRAZO","ZA_COND","ZA_FRETE"}
	EndIf
	*/

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 2, 2 }

	DEFINE MSDIALOG oDlgM TITLE cCabecalho FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL
	oSize := FwDefSize():New(.T.,,,oDlgM)

	oSize:lLateral := .F.
	oSize:lProp	:= .T. // Proporcional

	oSize:AddObject('HEADER1',100,30,.T.,.T.)
	oSize:AddObject('HEADER2'  ,100,50,.T.,.T.)
	oSize:AddObject('GRID'  ,100,20,.T.,.T.)

	oSize:aMargins 	:= { 3, 3, 3, 3 }
	oSize:Process()

	aAdd(aPosObj,{oSize:GetDimension('HEADER1', 'LININI'),oSize:GetDimension('HEADER1', 'COLINI'),oSize:GetDimension('HEADER1', 'LINEND'),oSize:GetDimension('HEADER1', 'COLEND')})
	aAdd(aPosObj,{oSize:GetDimension('HEADER2'  , 'LININI'),oSize:GetDimension('HEADER2'  , 'COLINI'),oSize:GetDimension('HEADER2'  , 'LINEND'),oSize:GetDimension('HEADER2'  , 'COLEND')})
	aAdd(aPosObj,{oSize:GetDimension('GRID'  , 'LININI'),oSize:GetDimension('GRID'  , 'COLINI'),oSize:GetDimension('GRID'  , 'LINEND'),oSize:GetDimension('GRID'  , 'COLEND')})

	//oGetCab := MsMGet():New(,,2,,,,aFields,{aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4]},,,,,,oDlgM,,,.T.,,,.T.,aHeaderN1,,,,,.T.)
	oSay:= TSay():New(aPosObj[1,1],aPosObj[1,2]-2,{||'Cliente'},oDlgM,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oGetCabN1 := MsMGet():New("SZC",,nOpcN1,,,,aCamposN1,{aPosObj[1,1]+10,aPosObj[1,2]-3,aPosObj[1,3]+3,aPosObj[1,4]},,,,,,oDlgM,,,.T.,,,.T.,,,,,,.F.)

	oSay:= TSay():New(aPosObj[2,1],aPosObj[2,2]-2,{||'Pedido de Venda'},oDlgM,,oFont,,,,.T.,CLR_RED,CLR_WHITE,200,20)
	oGetCabN2 := MsMGet():New("SZD",,nOpcN2,,,,aCamposN2,{aPosObj[2,1]+10,aPosObj[2,2]-3,aPosObj[2,3]+3,aPosObj[2,4]},,,,,,oDlgM,,,.T.,,,.T.,,,,,,.F.)

	oGetN3 := MsNewGetDados():New(aPosObj[3,1],aPosObj[3,2]-2,aPosObj[3,3],aPosObj[3,4], IIF(nOpcN3 == 4,GD_UPDATE,), cLinedOk, cAllOk, "+ZE_ITEM", /*aAltera*/,/*nFreeze*/, Len(aColsN3), cFieldOk, /*cSuperDel*/, cDelOk, oDlgM, @aHeaderN3, @aColsN3,)

	ACTIVATE MSDIALOG oDlgM ON INIT EnchoiceBar(oDlgM,{||IIF(VALIDA_ATUALIZACAO(nOpc),( aColsN3 := oGetN3:aCols, lGrava := .T.,oDlgM:End() ),)},{||oDlgM:End()},,aButtons,,,.F.,.F.,.F.,.T.,.F.) CENTERED

	If lGrava .AND. nOpc <> VISUAL_PROCESSO

		If nOpc == ALTERA_PROCESSO
			cFilAnt := (cAlias)->ZD_FILIAL

			Begin Transaction

				RecLock("SZC",.F.)
				For nI := 1 To Len(aCamposN1)
					cCampo1 := "SZC->"+aCamposN1[nI]
					cCampo2 := "M->"+aCamposN1[nI]
					&cCampo1 := &cCampo2
				Next nI
				MsUnlock()

				RecLock("SZD",.F.)
				For nI := 1 To Len(aCamposN2)
					cCampo1 := "SZD->"+aCamposN2[nI]
					cCampo2 := "M->"+aCamposN2[nI]
					&cCampo1 := &cCampo2
				Next nI
				MsUnlock()

				//SA7->(dbSetOrder(1))
				SZF->(dbSetOrder(1))
				For nI := 1 To Len(aColsN3)
					SZE->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)+aColsN3[nI,GdFieldPos("ZE_ITEM",aHeaderN3)]))
					RecLock("SZE",.F.)
					For nJ := 1 To Len(aHeaderN3)
						cCampo1 := "SZE->"+AllTrim(aHeaderN3[nJ,2])
						&cCampo1 := aColsN3[nI,nJ]
					Next nJ
					MsUnlock()

					/*
					If !SA7->(dbSeek(xFilial("SA7")+cCli_Ambipar+SZE->ZE_PRODUTO))
						RecLock("SA7",.T.)
						SA7->A7_FILIAL := xFilial("SA7")
						SA7->A7_CLIENTE := SubStr(cCli_Ambipar,1,TamSX3("A7_CLIENTE")[1])
						SA7->A7_LOJA    := SubStr(cCli_Ambipar,TamSX3("A7_CLIENTE")[1]+1)
						SA7->A7_PRODUTO := SZE->ZE_PRODUTO
						SA7->A7_CODCLI  := SZE->ZE_PROSISG
						SA7->A7_DESCCLI := SZE->ZE_DESCRI
						MsUnlock()
					EndIf
					*/
					If !SZF->(dbSeek(xFilial("SZF")+SZE->(ZE_PROSISG+ZE_PRODUTO)))
						RecLock("SZF",.T.)
						SZF->ZF_FILIAL := xFilial("SZF")
						SZF->ZF_CODEXTE := SZE->ZE_PROSISG
						SZF->ZF_CODPROT := SZE->ZE_PRODUTO
						SZF->ZF_DESCPRO := SZE->ZE_DESCRI
						MsUnlock()
					EndIf
				Next nI

			End Transaction

			cFilAnt := cFilAux
		ElseIf nOpc == CANCELAR_PROCESSO
			RecLock("SZD",.F.)
			SZD->ZD_STINTEG := "C"
			MsUnlock()

			RecLock((cAlias),.F.)
			(cAlias)->ZD_STINTEG := "5"
			MsUnlock()

			//Atualiza filtro...
			FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR)
		ElseIf nOpc == REFAZER_INTEGRACAO
			For nI := 1 To Len(aCamposN1)
				If !(AllTrim(aCamposN1[nI]) $ "ZC_CODINTE,ZC_COD,ZC_LOJA")
					cCampo1 := "SZC->"+aCamposN1[nI]
					cCampo2 := "A1_"+SubStr(aCamposN1[nI],4)
					AADD(aIntegrN1,{cCampo2,&cCampo1})
				EndIf
			Next nI
			For nI := 1 To Len(aCamposN2)
				If AllTrim(aCamposN2[nI]) == "ZD_TIPO" .OR. !(AllTrim(aCamposN2[nI]) $ "ZD_CODINTE,ZD_NUM,ZD_CLIENTE,ZD_LOJACLI,ZD_NOME,ZD_CGC,ZD_DTINTEG,ZD_STINTEG,ZD_TIPODOC,ZD_NUMBM,ZD_MENNOT3")
					cCampo1 := "SZD->"+aCamposN2[nI]
					cCampo2 := "C5_"+SubStr(aCamposN2[nI],4)
					AADD(aIntegrN2,{cCampo2,&cCampo1})
				EndIf
			Next nI
			SZE->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))
			While !SZE->(Eof()).AND. SZE->(ZE_FILIAL+ZE_CODINTE) == (cAlias)->(ZD_FILIAL+ZD_CODINTE)
				AADD(aIntegrN3,{SZE->ZE_ITEM,{}})

				For nI := 1 To Len(aCamposN3)
					If !(AllTrim(aCamposN3[nI]) $ "ZE_DOC,ZE_SERIE,ZE_PROSISG") .AND. AllTrim(aCamposN3[nI]) <> "ZE_ITEMNF"
						cCampo1 := "SZE->"+aCamposN3[nI]
						cCampo2 := "C6_"+SubStr(aCamposN3[nI],4)
						AADD(aIntegrN3[Len(aIntegrN3),2],{cCampo2,&cCampo1})
					EndIf
				Next nI

				SZE->(dbSkip())
			End

			cFilAnt := (cAlias)->ZD_FILIAL
			Begin Transaction

				Processa({|| U_INTEGRA_AMISISGR(aIntegrN1,aIntegrN2,aIntegrN3,.F.,@aRetorno,SZD->ZD_CODINTE,SZD->ZD_MENNOT3,SZD->ZD_NUMBM,SZD->ZD_IDSISGR)},"Atualizando processos no protheus...")

				If aRetorno[1]
					RecLock("SZC",.F.)
					SZC->ZC_COD := aRetorno[3]
					SZC->ZC_LOJA := aRetorno[4]
					MsUnlock()

					RecLock("SZD",.F.)
					SZD->ZD_NUM := aRetorno[2]
					SZD->ZD_CLIENTE := aRetorno[3]
					SZD->ZD_LOJACLI := aRetorno[4]
					SZD->ZD_STINTEG := "P"
					SZD->ZD_DTATPRO := dDataBase
					MsUnlock()

					SZE->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))
					While !SZE->(Eof()).AND. SZE->(ZE_FILIAL+ZE_CODINTE) == (cAlias)->(ZD_FILIAL+ZD_CODINTE)
						RecLock("SZE",.F.)
						SZE->ZE_NUM := aRetorno[2]
						MsUnlock()

						SZE->(dbSkip())
					End

					RecLock((cAlias),.F.)
					(cAlias)->ZD_STINTEG := "2"
					(cAlias)->ZD_NUM := aRetorno[2]
					(cAlias)->ZD_CLIENTE := aRetorno[3]
					(cAlias)->ZD_LOJACLI := aRetorno[4]
					MsUnlock()

					If lGera_NF
						//Valida se PV foi liberado para faturamento
						aRetorno  :={.T., "", "", "", ""}
						U_AMVL_LIBPV(SZD->ZD_NUM,SZC->ZC_PESSOA,SZD->ZD_CGC,@aRetorno)
						If aRetorno[1]
							//Cria NF
							aRetorno  :={.T., "", "", "", ""}
							U_AMGERANF(SZD->ZD_NUM,SZC->ZC_PESSOA,SZD->ZD_CGC,@aRetorno)
							If !aRetorno[1]
								DisarmTransaction()
							Else
								RecLock((cAlias),.F.)
								(cAlias)->ZD_DTATUNF := Dtoc(SZD->ZD_DTATUNF)
								(cAlias)->ZD_STINTEG := "3"
								(cAlias)->ZD_MSGINTE := SZD->ZD_MSGINTE
								MsUnlock()
							EndIf
						Else
							DisarmTransaction()
						EndIf
					EndIf

					//Atualiza filtro...
					If aRetorno[1]
						FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR)
					EndIf

				EndIf

			End Transaction

			If !aRetorno[1]
				RecLock("SZD",.F.)
				SZD->ZD_MSGINTE := "Data Integra: "+Dtoc(Date())+Chr(13)+Chr(10)+AllTrim(aRetorno[5])+IIF(!Empty(SZD->ZD_MSGINTE),Chr(13)+Chr(10)+Chr(13)+Chr(10)+Replicate("=",20)+Chr(13)+Chr(10),"")+AllTrim(SZD->ZD_MSGINTE)
				MsUnlock()

				RecLock((cAlias),.F.)
				(cAlias)->ZD_MSGINTE := "Data Integra: "+Dtoc(Date())+Chr(13)+Chr(10)+AllTrim(aRetorno[5])+IIF(!Empty((cAlias)->ZD_MSGINTE),Chr(13)+Chr(10)+Chr(13)+Chr(10)+Replicate("=",20)+Chr(13)+Chr(10),"")+AllTrim((cAlias)->ZD_MSGINTE)
				MsUnlock()

				//Atualiza filtro...
				FILTRA_BRW(oBrowse,cAlias,cZD_FILIAL,cZD_CGC,cZD_NOME,cZD_NUM,dZD_DTINTEG,cZD_STINTEG,cZD_NUMBM,cZD_IDSISGR)
			EndIf

			cFilAnt := cFilAux
		EndIf
	EndIf

Return


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VALIDA_ATUALIZACAO

Valida Atualizações.

@author    Joaquim Novaes Jr
@version   12
@since     08/04/2021
/*/
//------------------------------------------------------------------------------------------

Static Function VALIDA_ATUALIZACAO(nOpc)
	Local lRet := .T.
	Local nI := 0
	Local cCampo := ""

	If nOpc == CANCELAR_PROCESSO .AND. !MsgNoYes("Confirma cancelamento de processo de integração?","Atenção!!!")
		lRet := .F.
	ElseIf nOpc == ALTERA_PROCESSO .OR. nOpc == REFAZER_INTEGRACAO
		For nI := 1 To Len(aObriga)
			cCampo := "M->"+aObriga[nI]
			If Empty(&cCampo)
				Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( aObriga[nI] ,"X3_TITULO"))+" é obrigatório para confirmação desse processo...",{"Ok"})
				lRet := .F.
				Exit
			EndIf
		Next nI

		If lRet
			For nI := 1 To Len(oGetN3:aCols)
				If Empty(oGetN3:aCols[nI,GdFieldPos("ZE_PRODUTO",aHeaderN3)])
					Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( "ZE_PRODUTO" ,"X3_TITULO"))+", no detalhe do pedido, é obrigatório...",{"Ok"})
					lRet := .F.
					Exit
				ElseIf Empty(oGetN3:aCols[nI,GdFieldPos("ZE_TES",aHeaderN3)])
					Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( "ZE_TES" ,"X3_TITULO"))+", no detalhe do pedido, é obrigatório...",{"Ok"})
					lRet := .F.
					Exit
				ElseIf Empty(oGetN3:aCols[nI,GdFieldPos("ZE_XCC",aHeaderN3)])
					Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( "ZE_XCC" ,"X3_TITULO"))+", no detalhe do pedido, é obrigatório...",{"Ok"})
					lRet := .F.
					Exit
				ElseIf Empty(oGetN3:aCols[nI,GdFieldPos("ZE_XITCTA",aHeaderN3)])
					Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( "ZE_XITCTA" ,"X3_TITULO"))+", no detalhe do pedido, é obrigatório...",{"Ok"})
					lRet := .F.
					Exit
				ElseIf Empty(oGetN3:aCols[nI,GdFieldPos("ZE_XCLVL",aHeaderN3)])
					Aviso("Atenção!!!","Campo "+AllTrim(GetSx3Cache( "ZE_XCLVL" ,"X3_TITULO"))+", no detalhe do pedido, é obrigatório...",{"Ok"})
					lRet := .F.
					Exit
				EndIf
			Next nI
		EndIf
	EndIf

Return(lRet)



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} INTEGRA_AMISISGR

Função que realiza integração de informações do SISGR com Protheus.

@author    Joaquim Novaes Jr
@version   12
@since     09/04/2021
/*/
//------------------------------------------------------------------------------------------

User Function INTEGRA_AMISISGR(aIntegrN1,aIntegrN2,aIntegrN3,lJob,aRetorno,cCod_Integ,cMsgNota,cNumBM,cIDSISGR,cZD_TRANSP,cZD_TPFRETE,nZD_FRETE,cZD_VEICULO)

	//Local aRetorno := {.T.,"","","",""}
	Local nPos := 0
	Local cCGC := ""
	Local cA1INSCR      := ""
	Local cPessoa := ""
	Local cCliente := ""
	Local cLoja := ""
	Local cMsgErr       := ""
	Local nI := 0
	Local nJ := 0
	Local lContinua := .T.
	Local aSA1Auto := {}
	Local aSC5Auto := {}
	Local aSC6Auto := {}
	Local aItem := {}
	Local nOpc := INCLUI_CADASTRO
	Local lServico := .F.
	Local lAchou        := .F.
	Local cTipo_Servico := SuperGetMv("ZZ_TPPRSRV",.F.,"SS,ST,SV")
	Local cIncISS := "S" //Trativa fixa conforme indicado por André Lay - 23/11/21 - Para todas as filiais o campo C5_INCISS deve estar como SIM   IIF(cFilAnt $ "51001,52001,53001,54001,55001,55002,56001,32001,31001","S","N")
	//Local cNatureza := SuperGetMv("ZZ_NFINMAT",.F.,"")  //Inicia com a natureza de material definida em parâmetro
	Local oAMGENC01		:= AMGENC01():New()

	Private lMsErroAuto 	 := .F.
	Private lAutoErrNoFile   := .T.


	If !lJob
		ProcRegua(3)
	EndIf

	SA1->(dbSetOrder(3)) //CGC

	If !lJob
		IncProc()
	EndIf

	If lContinua
		nPos := Ascan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_CGC"})
		If nPos > 0
			cCGC := aIntegrN1[nPos,2]
		Else
			aRetorno[1] := .F.
			aRetorno[5] := "Campo ZN_CGC não existe criado na tabela SZN (Clientes - SISGR) ou não está habilitado para uso. Integração não será realizada."
			lContinua := .F.
		EndIf
		nPos := Ascan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_INSCR"})
		If nPos > 0
			cA1INSCR := aIntegrN1[nPos,2]
		Else
			aRetorno[1] := .F.
			aRetorno[5] := "Campo ZN_CGC não existe criado na tabela SZN (Clientes - SISGR) ou não está habilitado para uso. Integração não será realizada."
			lContinua := .F.
		EndIf
	EndIf

	If lContinua
		nPos := Ascan(aIntegrN1,{|X| AllTrim(X[1]) == "A1_PESSOA"})
		If nPos > 0
			cPessoa := aIntegrN1[nPos,2]
		Else
			aRetorno[1] := .F.
			aRetorno[5] := "Campo ZN_PESSOA não existe criado na tabela SZN (Clientes - SISGR) ou não está habilitado para uso. Integração não será realizada."
			lContinua := .F.
		EndIf
	EndIf

	If !lJob
		IncProc()
	EndIf
	If lContinua
		cA1INSCR	:= StrTran( cA1INSCR, '-', '' )
		cA1INSCR	:= StrTran( cA1INSCR, '.', '' )
		cA1INSCR	:= AllTrim( cA1INSCR )
		cQuery := "SELECT "
		cQuery += "		SA1.R_E_C_N_O_ AS SA1RECNO "
		cQuery += "FROM "
		cQuery += RetSqlName('SA1') + " SA1 (NOLOCK) "
		cQuery += "	WHERE "
		cQuery += "		A1_FILIAL   = '" + xFilial("SA1") + "' "
		cQuery += "		AND A1_CGC  = '" + cCGC + "' "
		cQuery += "		AND Replace(Replace(A1_INSCR,'-',''),'.','')  = '" + cA1INSCR + "' "
		cQuery += "		AND SA1.D_E_L_E_T_ = ' ' "
		MPSysOpenQuery(cQuery,'QrySA1IE')
		If QrySA1IE->( !EOF() )
			SA1->( dbGoTo( QrySA1IE->SA1RECNO ) )
			lAchou	:= .T.
		// ElseIf Empty(cA1INSCR) .OR. At('ISENT', cA1INSCR ) > 0
		Else
			If SA1->( dbSeek( xFilial("SA1") + cCGC ) )
				lAchou	:= .T.
			Endif
		Endif
		QrySA1IE->( dbCloseArea() )
		
		If lAchou
			cCliente 	:= SA1->A1_COD
			cLoja 		:= SA1->A1_LOJA
			nOpc 		:= ALTERA_CADASTRO
		Else
			cCliente 	:= SubStr(cCGC,1,8)
			cLoja 		:= StrZero(Val(SubStr(cCGC,9,4)),4)
			// If Empty(cA1INSCR) .OR. At('ISENT', cA1INSCR ) > 0
			// 	cLoja 	:= StrZero(Val(SubStr(cCGC,9,4)),4)
			// Else
			// 	cLoja 	:= Right(cA1INSCR,04)
			// Endif
			nOpc 		:= INCLUI_CADASTRO
		EndIf

		AADD(aSA1Auto,{"A1_COD"	,cCliente,NIL})
		AADD(aSA1Auto,{"A1_LOJA",cLoja,NIL})

		For nI := 1 To Len(aIntegrN1)
			AADD(aSA1Auto,{aIntegrN1[nI,1],aIntegrN1[nI,2],NIL})
		Next nI
		AADD(aSA1Auto,{"A1_LOJA",cLoja,NIL}) //Gatilho A1_CGC sobrepondo

		lMsErroAuto := .F.
		FwClearHlp()
		MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,nOpc)
		aErro := FWGetUltHlp()
		If lMsErroAuto .OR. Len(aErro) > 0
			
			cMsgErr := oAMGENC01:GetAutoGRLog()
			cMsgErr += oAMGENC01:ConvHelp(aErro)
			cMsgErr	+= CRLF + CRLF
			cMsgErr	+= VarInfo( 'aSA1Auto: ', aSA1Auto, , .F. )

			aRetorno[1] := .F.
			aRetorno[5] := "Erro na "+IIF(nOpc == INCLUI_CADASTRO,"inclusão","alteração")+" do Cadastro de Clientes por rotina automática, conforme detalhado abaixo: " + CRLF + CRLF
			aRetorno[5] += cMsgErr //Mostraerro("\TESTE",AllTrim(cCGC)+".TXT")
			//Ferase("\TEMP\"+AllTrim(cCGC)+".TXT")

			DisarmTransaction()

			lContinua := .F.
		EndIf
	EndIf

	If !lJob
		IncProc()
	EndIf

	If lContinua
		SB1->(dbSetOrder(1))
		SB2->(dbSetOrder(1))

		For nI := 1 To Len(aIntegrN3)
			aItem := {}
			For nJ := 1 To Len(aIntegrN3[nI,2])
				If AllTrim(aIntegrN3[nI,2,nJ,1]) == "C6_PRODUTO" .AND. SB1->(dbSeek(xFilial("SB1")+aIntegrN3[nI,2,nJ,2]))
					If !lServico .AND. SB1->B1_TIPO $ cTipo_Servico
						lServico := .T.
					EndIf
					If !SB2->(dbSeek(xFilial("SB2")+SB1->(B1_COD+B1_LOCPAD)))
						CriaSB2(SB1->B1_COD,SB1->B1_LOCPAD,"")
					EndIf
				EndIf
				If AllTrim(aIntegrN3[nI,2,nJ,1]) == "C6_XITCTA" .AND. AllTrim(aIntegrN3[nI,2,nJ,2]) <> AllTrim(SA1->A1_ZZITCTA) .AND. !Empty(SA1->A1_ZZITCTA)
					AADD(aItem,{aIntegrN3[nI,2,nJ,1],SA1->A1_ZZITCTA,NIL})
				Else
					AADD(aItem,{aIntegrN3[nI,2,nJ,1],aIntegrN3[nI,2,nJ,2],NIL})
				EndIf
			Next nJ

			AADD(aSC6Auto,aItem)
		Next nI

		AADD(aSC5Auto,{"C5_CLIENTE",cCliente,NIL})
		AADD(aSC5Auto,{"C5_LOJACLI",cLoja,NIL})
		For nI := 1 To Len(aIntegrN2)
			AADD(aSC5Auto,{aIntegrN2[nI,1],aIntegrN2[nI,2],NIL})
		Next nI
		//AADD(aSC5Auto,{"C5_NATUREZ",Padr(cNatureza,TamSX3("C5_NATUREZ")[1]),NIL})
		AADD(aSC5Auto,{"C5_ZZMENN3",cMsgNota,NIL})
		AADD(aSC5Auto,{"C5_ZZNUMBM",cNumBM,NIL})
		AADD(aSC5Auto,{"C5_ZZIDSGR",cIDSISGR,NIL})
		AADD(aSC5Auto,{"C5_INCISS",cIncISS,NIL})
		
		If !Empty(cZD_TRANSP)
			AADD(aSC5Auto,{"C5_TRANSP",cZD_TRANSP,NIL})
		EndIf
		If !Empty(cZD_TRANSP) .AND. !Empty(cZD_TPFRETE)
			AADD(aSC5Auto,{"C5_TPFRETE",cZD_TPFRETE,NIL})
		EndIf
		If nZD_FRETE > 0
			AADD(aSC5Auto,{"C5_FRETE",nZD_FRETE,NIL})
		EndIf
		If !Empty(cZD_VEICULO)
			AADD(aSC5Auto,{"C5_VEICULO",cZD_VEICULO,NIL})
		EndIf

		//-- Ordenar vetor pela ordem da SX3 para evitar erros de gatilhos e/ou valids
		aSC5Auto := FWVetByDic(aSC5Auto, "SC5", .F.)
		aSC6Auto := FWVetByDic(aSC6Auto, "SC6", .T.)

		FwClearHlp()
		MsExecAuto({|x, y, z| MATA410(x, y, z)}, aSC5Auto, aSC6Auto, 3)
		aErro := FWGetUltHlp()
		If lMsErroAuto .OR. Len(aErro) > 0

			cMsgErr := oAMGENC01:GetAutoGRLog()
			cMsgErr += oAMGENC01:ConvHelp(aErro)
			cMsgErr	+= CRLF + CRLF
			cMsgErr	+= VarInfo( 'aSC5Auto: ', aSC5Auto, , .F. )
			cMsgErr	+= VarInfo( 'aSC6Auto: ', aSC6Auto, , .F. )

			aRetorno[1] := .F.
			aRetorno[5] := "Erro na inclusão do Pedido de Vendas por rotina automática, conforme detalhado abaixo: " + CRLF + CRLF
			aRetorno[5] += cMsgErr

			DisarmTransaction()

			lContinua := .F.
		Else
			aRetorno[2] := SC5->C5_NUM
			aRetorno[3] := SC5->C5_CLIENTE
			aRetorno[4] := SC5->C5_LOJACLI

			If RecLock("SC5",.F.)
				SC5->C5_ZZCODIN := cCod_Integ
				SC5->( MsUnlock() )
			Endif
		EndIf
	EndIf

Return(aRetorno)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VLDIGPRO_AMISISGR

Valida digitação do campo ZE_PRODUTO. Executado no X3_WHEN do campo ZE_PRODUTO.

@author    Joaquim Novaes Jr
@version   12
@since     12/04/2021
/*/
//------------------------------------------------------------------------------------------

User Function VLDIGPRO_AMISISGR()

	Local lRet := .T.
	Local aAreaSZE := SZE->(GetArea())

	SZE->(dbSetOrder(1))
	If SZE->(dbSeek((cSZD)->(ZD_FILIAL+ZD_CODINTE)+oGetN3:aCols[oGetN3:nAt,GdFieldPos("ZE_PRODUTO",aHeaderN3)])) .AND. !Empty(SZE->ZE_PRODUTO)
		lRet := .F.
	EndIf

	RestArea(aAreaSZE)

Return(lRet)



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TESINT_AMISISGR

Função executado no gatilho ZE_PRODUTO para retornar TES (TES inteligente).

@author    Joaquim Novaes Jr
@version   12
@since     17/06/2021
/*/
//------------------------------------------------------------------------------------------

User Function TESINT_AMISISGR(cZC_COD_MUN,cZC_EST,cZD_MUNPRES,cZD_ESTPRES,cZE_PRODUTO,cZC_COD,cZC_LOJA,cZD_TIPODOC,cZD_SYSTEM)

	Local cTipo_Oper := SuperGetMv("ZZ_TOPESIS",.F.,"")
	Local cTES := ""
	//Local cTES := CriaVar("C6_TES",.F.)
	Local aAreaSB1 := SB1->(GetArea())
	Local aAreaSA1 := SA1->(GetArea())
	Local cMunic := IIF(Empty(cZD_MUNPRES),cZC_COD_MUN,cZD_MUNPRES)
	Local cUF := IIF(Empty(cZD_MUNPRES),cZC_EST,cZD_ESTPRES)

	Default cZC_COD_MUN := M->ZC_COD_MUN
	Default cZC_EST := M->ZC_EST
	Default cZD_MUNPRES := M->ZD_MUNPRES
	Default cZD_ESTPRES := M->ZD_ESTPRES
	Default cZE_PRODUTO := M->ZE_PRODUTO
	Default cZC_COD := M->ZC_COD
	Default cZC_LOJA := M->ZC_LOJA
	Default cZD_TIPODOC := M->ZD_TIPODOC
	Default cZD_SYSTEM := M->ZD_SYSTEM

	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1")+cZE_PRODUTO))

	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+cZC_COD+cZC_LOJA))

	cTES := U_AMMaTesInt(cTipo_Oper,cZC_COD,cZC_LOJA,cZD_TIPODOC,cZC_EST,SA1->A1_ZZRTRIB,SB1->B1_POSIPI,cZD_SYSTEM)

	If Empty(cTES)
		SB1->(dbSetOrder(1))
		If !Empty(SB1->B1_TS)
			cTES := SB1->B1_TS
		Else
			If AllTrim(cMunic)+AllTrim(cUF) == SubStr(SM0->M0_CODMUN,3)+SM0->M0_ESTCOB
				cTES := SuperGetMv("AM_TESMUNI",.F.,"502")
			Else
				cTES := SuperGetMv("AM_TESFORA",.F.,"511")
			EndIf
		EndIf
	EndIf

	RestArea(aAreaSB1)
	RestArea(aAreaSA1)

Return(cTES)


User Function AMMaTesInt(cTipo_Oper,cZC_COD,cZC_LOJA,cZD_TIPODOC,cZC_EST,cA1_ZZRTRIB,cB1_POSIPI,cZD_SYSTEM)

	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local aArea  := GetArea()
	Local cTES   := CriaVar("C6_TES",.F.)
	Local aAreaSM0 := SM0->(GetArea())
	Local lIntSISGR_NF := SuperGetMv("ZZ_INFSISG",.F.,.F.)
	Local lIntVISION_NF := SuperGetMv("ZZ_INFVISI",.F.,.F.)
	//Local lIntAMBITO_NF := SuperGetMv("ZZ_INFAMBI",.F.,.F.)
	Local cPadrao := ""
	Local cTp_Oper_Vision := SuperGetMv("AM_TOVISIO",.F.,"")
	
	If cZD_SYSTEM $ "SVA"
		cPadrao := cZD_SYSTEM
	EndIf

	If Empty(cPadrao)
		If lIntSISGR_NF
			cPadrao := PADRAO_SISGR
		ElseIf lIntVISION_NF 
			cPadrao := PADRAO_VISION
		//ElseIf lIntAMBITO_NF
		//	cPadrao := PADRAO_AMBITO
		EndIf
	EndIf

	If cZD_TIPODOC == "M"
		If lIntVISION_NF
			//Pesquisas abaixo criadas para Brasil Coleta 
			cQuery := "SELECT *"
			cQuery += " FROM "+RetSqlName("SFM")+" SFM"
			cQuery += " WHERE"
			cQuery += " FM_ZZUNIDA = '"+cFilAnt+"' AND"
			cQuery += " FM_TIPO = '"+cTp_Oper_Vision+"' AND"
			cQuery += " FM_EST = '"+cZC_EST+"' AND"
			cQuery += " FM_GRTRIB = '"+cA1_ZZRTRIB+"' AND"
			cQuery += " FM_POSIPI = '"+cB1_POSIPI+"' AND"
			cQuery += " FM_TS <> '' AND"
			cQuery += " SFM.D_E_L_E_T_ = ''"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
			If !(cAlias)->(Eof())
				cTES := (cAlias)->FM_TS
			Else
				(cAlias)->(dbCloseArea())
				cQuery := "SELECT *"
				cQuery += " FROM "+RetSqlName("SFM")+" SFM"
				cQuery += " WHERE"
				cQuery += " FM_ZZUNIDA = '"+cFilAnt+"' AND"
				cQuery += " FM_TIPO = '"+cTp_Oper_Vision+"' AND"
				cQuery += " FM_EST = '' AND"
				cQuery += " FM_GRTRIB = '"+cA1_ZZRTRIB+"' AND"
				cQuery += " FM_POSIPI = '"+cB1_POSIPI+"' AND"
				cQuery += " FM_TS <> '' AND"
				cQuery += " SFM.D_E_L_E_T_ = ''"
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
				If !(cAlias)->(Eof())
					cTES := (cAlias)->FM_TS
				EndIf
			EndIf
			(cAlias)->(dbCloseArea())
		EndIf

		If Empty(cTES)
			cQuery := "SELECT *"
			cQuery += " FROM "+RetSqlName("SFM")+" SFM"
			cQuery += " WHERE"
			cQuery += " FM_FILIAL = '"+xFilial("SFM")+"' AND"
			cQuery += " FM_TIPO = '"+cTipo_Oper+"' AND"
			cQuery += " FM_CLIENTE = '"+cZC_COD+"' AND"
			cQuery += " FM_LOJACLI = '"+cZC_LOJA+"' AND"
			cQuery += " FM_PRODUTO = '' AND"
			cQuery += " FM_TS <> '' AND"
			cQuery += " SFM.D_E_L_E_T_ = ''"
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
			If !(cAlias)->(Eof())
				cTES := (cAlias)->FM_TS
			ElseIf cPadrao == PADRAO_VISION .OR. cPadrao == PADRAO_AMBITO
				SM0->(dbSetOrder(1))
				If SM0->(dbSeek(cEmpAnt+cFilAnt))
					If cZC_EST == SM0->M0_ESTCOB
						cTES := SuperGetMv("AM_TSINUF",.F.,"597")
					Else
						cTES := SuperGetMv("AM_TSOUTUF",.F.,"702")
					EndIf
				EndIf
			EndIf
			(cAlias)->(dbCloseArea())
		EndIf
	EndIf

	RestArea(aArea)
	RestArea(aAreaSM0)

Return(cTES)

/*/{Protheus.doc} GetFields
    Retorna a lista de campos usados com base na tabela informada via parâmetro.
    @type Function
    @version 12.1.2210
    @author Guilherme Bigois
    @since 20/10/2023
    @param cTable, Character, Tabela a qual serão buscados os campos usados
    @return Array, Lista de campos usados da tabela informada via parâmetro
/*/
Static Function GetFields(cTable As Character) As Array
    // Variáveis locais
    Local nX   As Numeric // Contador do laço de campos
    Local nDel As Numeric // Contador de campos não usados removidos
    Local aAux As Array   // Vetor de campos da tabela

    // Inicialização de variáveis
    nX   := 0
    nDel := 0
    aAux := FwSX3Util():GetAllFields(cTable, .T.)

    // Percorre os campos da tabela (incluindo os virtuais)
    For nX := 1 To Len(aAux)
        // Remove o campo do vetor caso ele não seja usado
        If (!X3Uso(GetSX3Cache(aAux[nX], "X3_USADO")))
            ADel(aAux, nX)
            nDel++
        EndIf
    Next nX

    // Ajusta o vetor de campo removendo as posições vazias
    ASize(aAux, Len(aAux) - nDel)
Return (aAux)

/*/{Protheus.doc} IntAll
#110983 - wTMH Ambipar: ERRO NA INTEGRACAO VISION X PROTHEUS - FILIAL 19191 19192 19190 (No 202401151357489

@type          function
@author        Eurai Rapelli
@since         2024.01.15

@obs    	   Atualização 2024.01.15. Eurai Rapelli - 	#110983 - wTMH Ambipar: ERRO NA INTEGRACAO VISION X PROTHEUS - FILIAL 19191 19192 19190 (No 202401151357489
/*/
Static Function IntAll(cAlias,oBrowse,nOpc)
Local aAreaAlias 	:= (cAlias)->( GetArea() )
Local aArea 		:= GetArea()

If !FWAlertYesNo( 'Será integrado todos os pedidos abaixo posicionado do cursor, confirma? Irá abrir a tela para cada pedido', 'AMISISGR/IntAll' )
	Return( Nil )
Endif

Do While (cAlias)->( !EOF() )

	SZD->(dbSetOrder(1))
	SZD->(dbSeek((cAlias)->(ZD_FILIAL+ZD_CODINTE)))
	If At( SZD->ZD_STINTEG, 'P/N/C' ) > 0
		(cAlias)->( dbSkip() )
		Loop
	EndIf

	U_MAN_AMISISGR(cAlias,oBrowse,nOpc)
	// RestArea(aAreaAlias)

	(cAlias)->( dbSkip() )
EndDo

RestArea(aAreaAlias)
RestArea(aArea)
Return( Nil )

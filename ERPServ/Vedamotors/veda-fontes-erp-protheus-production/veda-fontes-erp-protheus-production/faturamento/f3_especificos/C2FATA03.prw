#Include "Protheus.ch"

//Cadastro de Modelos
User Function C2FATA03()

	Private cCadastro := "Cadastro de Modelos"
	Private aRotina := {}

	Private cCC:=""
	Private cSegmen:=""
	Private cFabric:=""

	Public _cQual := "Z03" //Utilizada pela rotina de exclusão

	C2MENUDEF()

	DbSelectArea("Z03")
	DbGoTop()

	MBrowse(,,,,"Z03")

Return

Static Function C2MENUDEF()

	AADD(aRotina, {"Pesquisar"	, "AxPesqui", 0, 1 })
	AADD(aRotina, {"Visualizar"	, "AxVisual", 0, 2 })
	AADD(aRotina, {"Incluir"	, "AxInclui", 0, 3 })
	AADD(aRotina, {"Alterar"	, "U_C2FT03AL()", 0, 4 })
	//AADD(aRotina, {"Alterar"	, "AxAltera", 0, 4 })
	AADD(aRotina, {"Excluir"	, "axDeleta", 0, 5 })
	//AADD(aRotina, {"Excluir"	, "U_C2FATA04", 0, 5 })

Return

User Function C2FT03BF()
	cCC:=Z03->Z03_CC
	cSegmen:=Z03->Z03_SEGMEN
	cFabric:=Z03->Z03_FABRIC
Return

User function C2FT03OK()
	//MsgAlert("Clicou botao ok")
Return .T.

User function C2FT03TS()
	//MsgAlert("Chamada durante transacao")
Return .T.

User function C2FT03AF()

	Local cQryUpdate:=""
	Local nStatusDel:=0

	/*MsgAlert("CC: "+Z03->Z03_CC+" | "+M->Z03_CC)
	MsgAlert("SEGMENTO: "+Z03->Z03_SEGMEN+" | "+M->Z03_SEGMEN)
	MsgAlert("MARCA: "+Z03->Z03_FABRIC+" | "+M->Z03_FABRIC)*/
	
	If(Z03->Z03_CC<>cCC .or. Z03->Z03_SEGMEN<>cSegmen .or. Z03->Z03_FABRIC<>cFabric)
	
		cQryUpdate+=" UPDATE "
		cQryUpdate+=" 	"+RetSqlName("Z35")+" "
		cQryUpdate+=" SET "

		cQryUpdate+=" 	Z35_CC='"+Z03->Z03_CC+"', "
		cQryUpdate+=" 	Z35_SEGMEN='"+Z03->Z03_SEGMEN+"', "
		cQryUpdate+="   Z35_DTHRAL='"+U_DataHora()+"', "            
		cQryUpdate+=" 	Z35_FABRIC='"+Z03->Z03_FABRIC+"' "

		cQryUpdate+=" WHERE "
		cQryUpdate+=" 	D_E_L_E_T_<>'*' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_FILIAL='"+xFilial("Z35")+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_MODELO='"+M->Z03_CODIGO+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_CC='"+cCC+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_SEGMEN='"+cSegmen+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_FABRIC='"+cFabric+"' "

		nStatusDel := TCSqlExec(cQryUpdate)

		if (nStatusDel < 0)
			conout("TCSQLError() " + TCSQLError())
		Else
			conout("fDpsAlterar(): Update executado com sucesso. ")
		EndIf

	EndIf

Return .T.

User Function C2FT03AL(cAlias,nReg,nOpc)
	/*AxInclui()
	nOpcA := AxInclui( cAlias, nReg, 3,,"U_A110LeReg()",,,,,aButtons,,,.T.)*/
	
	Local aParam:={}

	aAdd( aParam, {|| U_C2FT03BF() } ) //antes da abertur
	aAdd( aParam, {|| U_C2FT03OK() } ) //ao clicar no botao okaAdd( aParam, {|| U_Transaction() } ) //durante a transacao
	aAdd( aParam, {|| U_C2FT03TS() } ) //durante a transação
	aAdd( aParam, {|| U_C2FT03AF() } ) //depois da transacao

	AxAltera("Z03",Recno(),4,,,,,,,,,aParam)

Return

//Revisão 000 - FABRICIO E. RECHE - 10/09/2013 - 'Criação'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED386      ºAutor  Willian Wamser    º Data ³  14/04/21    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada nos gatilhos p/ salvar dados da alteração º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function C2FT3Alt()

	/*Utilizado e todos os campos editaveis da tela*/

	M->Z03_DTHRAL:=U_DataHora()

Return U_DataHora()

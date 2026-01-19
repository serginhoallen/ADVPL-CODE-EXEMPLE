#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB200FATºAutor ³Claudio H. Ferreiraº Data ³ 11/12/2013      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Integração com o TIVIT					          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍAÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ D-Hosp                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB200FAT()

	Local oDlg
	Local oFolder
	Local oGetDataDe
	Local oGetDataAte
	Local oGetTivit
	Local oGetLocal
	Local oButnPesq
	Local oCmbFltClientes
	Local oBtnCancelar
	Local oBtnOK
	Local oBtnExcA2
	Local oBtnIncA2
	Local oBtnExcA3
	Local oBtnIncA3
	Local oBtnExcA4
	Local oBtnIncA4
	Local oBtnExcA5
	Local oBtnIncA5
	Local oChkMovimentos
	Local oChkInvFor
	Local oChkInvCfo
	Local oChkInvCli
	Local oChkInvNot
	Local aFolder 			:= {"Pedido de Vendas" , "Filtro de Fornecedores" , "Filtro de CFOP's" , "Filtro de Clientes" , "Filtro de Notas" }
	//Local aCmbFltClientes 	:= {"Todos","Todos Ativos","Todos que Compraram"}   
	Local aCmbFltClientes 	:= {"Todos"}
	Local aMarkCFOP1		:= {}
	Local lMarkCFOP1 		:= .F.
	Local cMarkCFOP1		:= GetMark()
	Local aMarkFornece 		:= {}
	Local lMarkFornece 		:= .F.
	Local cMarkFornece 		:= GetMark()
	Local aMarkCLIE1		:= {}
	Local lMarkCLIE1		:= .F.
	Local cMarkCLIE1		:= GetMark()
	Local aMarkNOTA1		:= {}
	Local lMarkNOTA1		:= .F.
	Local cMarkNOTA1		:= GetMark()
	
	Private lChkMovimentos 	:= .T.
	Private lChkClientes 	:= .T.
	Private cLocal 			:= PadR(GetMv("MV_XLTIVIT"),100)
	Private dDataDe 		:= CTOD("//")
	Private dDataAte 		:= CTOD("//")
	Private cCodTivit 		:= PadR(GetMv("MV_XNTIVIT"),8)
	Private lChkInvNot		:= .F.
	Private lChkInvFor		:= .F.
	Private lChkInvCfo		:= .F.
	Private lChkInvCli		:= .F.
	Private oMarkFornece
	Private oMarkCFOP1
	Private oMarkCLIE1
	Private oMarkNOTA1
	Private cCmbFltClientes := "Todos"
	
	DEFINE DIALOG oDlg TITLE " TIVIT " FROM 0,0 TO 407,521 PIXEL  STYLE DS_MODALFRAME
	oDlg:lEscClose := .F.
	oFolder := TFolder():New( 005, 005, aFolder, aFolder, oDlg,,,, .T., , 252,170 )
	//oFolder:aEnable(2, .F.)  
	@ 007,005 Say "Data De:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,030 MSGET oGetDataDe VAR dDataDe SIZE 40,9 PIXEL OF oFolder:aDialogs[1]
	
	@ 007,080 Say "Data Ate:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,106 MSGET oGetDataAte VAR dDataAte SIZE 40,9 PIXEL PICTURE "@E 99/99/9999" OF oFolder:aDialogs[1]
	
	@ 007,155 Say "Codigo TIVIT:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,187 MSGET oGetTivit VAR cCodTivit SIZE 59,9 PIXEL OF oFolder:aDialogs[1] WHEN .F.
	
	@ 022,005 Say "Local:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 020,030 MSGET oGetLocal VAR cLocal SIZE 180,9 PIXEL OF oFolder:aDialogs[1]
	
	@ 020,214 BUTTON oButnPesq PROMPT "Pesquisar" SIZE 031, 011 OF oFolder:aDialogs[1] PIXEL ACTION (cLocal := Padr(cGetFile(  , 'Local', 1, 'C:\', .F., nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY ),.T., .T. ),100),oGetLocal:Refresh())
	
	@ 050,005 TO 080,245 LABEL " Arquivos a serem gerados: " OF oFolder:aDialogs[1] PIXEL
	oChkMovimentos 				:= TCheckBox():New(065,010,"Movimentos",,oFolder:aDialogs[1],050,010,,,,,,,,.T.,,,)
	oChkMovimentos:bSetGet 		:= {|| lChkMovimentos }
	oChkMovimentos:bLClicked	:= {|| lChkMovimentos:=!lChkMovimentos }
	oChkMovimentos:bWhen 		:= {|| .F. }
	oChkClientes 				:= TCheckBox():New(065,060,"Clientes",,oFolder:aDialogs[1],050,010,,,,,,,,.T.,,,)
	oChkClientes:bSetGet  		:= {|| lChkClientes }
	oChkClientes:bLClicked 		:= {|| lChkClientes := !lChkClientes }
	oChkClientes:bWhen 	  		:= {|| .F. }
	
	oCmbFltClientes := tComboBox():New(065,100,{|u|if(PCount()>0,cCmbFltClientes:=u,cCmbFltClientes)},aCmbFltClientes,70,08,oFolder:aDialogs[1],,,,,,.T.,,,,,,,,,'cCombo')
	
	@ 180,005 TO 200,257 LABEL "" OF odlg PIXEL
	@ 184,080 BUTTON oBtnCancelar PROMPT "Cancelar" SIZE 050, 012 OF odlg PIXEL ACTION (ALS_FORN1->(DbCloseArea()),odlg:End())
	@ 184,135 BUTTON oBtnOK PROMPT "Ok" SIZE 050, 012 OF odlg PIXEL ACTION (FATA002O())
	
	////////////////////////////////////////// ABA2 ///////////////////////////////////////
	
	FATA002A("ALS_FORN1",{{"OK","C",2,0} , {"CGC","C",14,0} , {"INDUSTRIA","C",40,0} , {"SUSPENSO","C",1,0} , {"COD","C",9,0} , {"LOJA","C",4,0}},"COD")
	
	aMarkFornece := {;
		{ "OK"			,, ""           ,"@!"},;
		{ "CGC"			,, "CGC" 		,"@!"},;
		{ "INDUSTRIA"	,, "Industria" 	,"@!"}}
	DbSelectArea("ALS_FORN1")
	ALS_FORN1->(DbGotop())
	oMarkFornece := MsSelect():New("ALS_FORN1","OK","",aMarkFornece,@lMarkFornece,@cMarkFornece,{005,005,127,245},,,oFolder:aDialogs[2] ,,"")
	
	oChkInvFor 				:= TCheckBox():New(130,005,"Omitir",,oFolder:aDialogs[2],050,010,,,,,,,,.T.,,,)
	oChkInvFor:bSetGet 		:= {|| lChkInvFor }
	oChkInvFor:bLClicked	:= {|| lChkInvFor:=!lChkInvFor }
	oChkInvFor:bWhen 		:= {|| .T. }
	
	@ 130,095 BUTTON oBtnExcA2 PROMPT "Excluir" SIZE 030, 012 OF oFolder:aDialogs[2] PIXEL ACTION (FATA002D("ALS_FORN1",ALS_FORN1->COD),oMarkFornece:oBrowse:Refresh())
	@ 130,130 BUTTON oBtnIncA2 PROMPT "Incluir" SIZE 030, 012 OF oFolder:aDialogs[2] PIXEL ACTION (FATA002B())
	
	////////////////////////////////////////// ABA3 ///////////////////////////////////////
	
	FATA002A("ALS_CFOP1",{{"OK","C",2,0} , {"COD","C",6,0} , {"DESCRI","C",40,0}},"COD")
	
	aMarkCFOP1 := {;
		{ "OK"			,, ""           ,"@!"},;
		{ "COD"			,, "Codigo"		,"@!"},;
		{ "DESCRI" 		,, "Descricao" 	,"@!"}}
	DbSelectArea("ALS_CFOP1")
	ALS_CFOP1->(DbGotop())
	oMarkCFOP1 := MsSelect():New("ALS_CFOP1","OK","",aMarkCFOP1,@lMarkCFOP1,@cMarkCFOP1,{005,005,127,245},,,oFolder:aDialogs[3] ,,"")
	
	oChkInvCfo 				:= TCheckBox():New(130,005,"Omitir",,oFolder:aDialogs[3],050,010,,,,,,,,.T.,,,)
	oChkInvCfo:bSetGet 		:= {|| lChkInvCfo }
	oChkInvCfo:bLClicked	:= {|| lChkInvCfo:=!lChkInvCfo }
	oChkInvCfo:bWhen 		:= {|| .T. }
	
	//@ 130,095 BUTTON oBtnExcA3 PROMPT "Excluir" SIZE 030, 012 OF oFolder:aDialogs[3] PIXEL ACTION (FATA002D("ALS_CFOP1",ALS_CFOP1->COD),oMarkCFOP1:oBrowse:Refresh())
	@ 130,130 BUTTON oBtnIncA3 PROMPT "Visualizar" SIZE 030, 012 OF oFolder:aDialogs[3] PIXEL ACTION (FATA002F())
	
	////////////////////////////////////////// ABA4 ///////////////////////////////////////
	
	FATA002A("ALS_CLIE1",{{"OK","C",2,0} , {"COD","C",6,0} , {"LOJA","C",2,0} , {"NOME","C",40,0}},"COD")
	
	aMarkCLIE1 := {;
		{ "OK"			,, ""           ,"@!"},;
		{ "COD"			,, "Codigo"		,"@!"},;
		{ "NOME" 		,, "Nome" 		,"@!"}}
	oMarkCLIE1 := MsSelect():New("ALS_CLIE1","OK","",aMarkCLIE1,@lMarkCLIE1,@cMarkCLIE1,{005,005,127,245},,,oFolder:aDialogs[4] ,,"")
	
	oChkInvCli 				:= TCheckBox():New(130,005,"Omitir",,oFolder:aDialogs[4],050,010,,,,,,,,.T.,,,)
	oChkInvCli:bSetGet 		:= {|| lChkInvCli }
	oChkInvCli:bLClicked	:= {|| lChkInvCli:=!lChkInvCli }
	oChkInvCli:bWhen 		:= {|| .T. }
	
	@ 130,095 BUTTON oBtnExcA4 PROMPT "Excluir" SIZE 030, 012 OF oFolder:aDialogs[4] PIXEL ACTION (FATA002D("ALS_CLIE1",ALS_CLIE1->COD),oMarkCLIE1:oBrowse:Refresh())
	@ 130,130 BUTTON oBtnIncA4 PROMPT "Incluir" SIZE 030, 012 OF oFolder:aDialogs[4] PIXEL ACTION (FATA002I())
	
	////////////////////////////////////////// ABA5 ///////////////////////////////////////
	
	FATA002A("ALS_NOTA1",{{"OK","C",2,0} , {"EMISSAO","D",10,0} , {"PEDIDO","C",6,0} , {"NOTA","C",9,0} , {"SERIE","C",3,0}},"NOTA")
	
	aMarkNOTA1 := {;
		{ "OK"			,, ""           ,"@!"},;
		{ "EMISSAO"		,, "Emissao"	,"@!"},;
		{ "PEDIDO" 		,, "Pedido" 	,"@!"},;
		{ "NOTA" 		,, "Nota" 		,"@!"},;
		{ "SERIE" 		,, "Serie" 		,"@!"}}
	oMarkNOTA1 := MsSelect():New("ALS_NOTA1","OK","",aMarkNOTA1,@lMarkNOTA1,@cMarkNOTA1,{005,005,127,245},,,oFolder:aDialogs[5] ,,"")
	
	oChkInvNot 				:= TCheckBox():New(130,005,"Omitir",,oFolder:aDialogs[5],050,010,,,,,,,,.T.,,,)
	oChkInvNot:bSetGet 		:= {|| lChkInvNot }
	oChkInvNot:bLClicked	:= {|| lChkInvNot:=!lChkInvNot }
	oChkInvNot:bWhen 		:= {|| .T. }
	
	@ 130,095 BUTTON oBtnExcA5 PROMPT "Excluir" SIZE 030, 012 OF oFolder:aDialogs[5] PIXEL ACTION (FATA002D("ALS_NOTA1",ALS_NOTA1->NOTA),oMarkNOTA1:oBrowse:Refresh())
	@ 130,130 BUTTON oBtnIncA5 PROMPT "Incluir" SIZE 030, 012 OF oFolder:aDialogs[5] PIXEL ACTION (FATA002L())
	
	ACTIVATE DIALOG odlg CENTERED
	
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FATA002AºAutor ³Claudio H. Ferreiraº Data ³ 11/12/2013      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao gen~erica para criar alias temporario				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 1- Nome do Alias : "ALIAS_TESTE"                           º±±
±±           ³ 2- Array Bidimensional com os campos do alias :            º±±
±±           ³ {{"OK","C",2,0} , {"COD","C"	,6,0}} , onde a primeira      º±±
±±           ³ posicao e o nome do campo, a segunda e o tipo, C = Caracterº±±
±±           ³ N = inteiro, D = Data e L = Logico, a terceira e o tamanho º±±
±±           ³ do campo e quarta e Default 0.							  º±±
±±           ³ 3- Nome do campo que sera o indice para o alias: "COD"    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ D-Hosp                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function FATA002A(cAlias,aCampos,cIndice)

	Local cQry
	Local cIndTemp	:= cIndice
	Local cAliasTemp:= cAlias
	Local _stru		:= aClone(aCampos)
	Local lInverte	:= .F.
	Local cMark   	:= GetMark()
	
	cArq:=Criatrab(_stru,.T.)
	
	if select(cAlias) > 0
		&(cAlias)->(dbclosearea())
	endif
	
	DBUSEAREA(.t.,,carq,cAliasTemp)
	
	DbSelectArea(cAliasTemp)
	&(CALIASTEMP)->(DbCreateIndex(cAliasTemp+cArq,cIndTemp))
	&(CALIASTEMP)->(DbSetIndex(cAliasTemp+cArq))

Return()

/*
 Tela para filtrar os fornecedores       
*/

Static Function FATA002B()

	Local cQry		:= ""
	Local cCnpj		:= ""
	Local oBtnPesq
	Local oBtnCanc
	Local oBtnOk
	Local oGetRzSoci
	Local oDlgFornece
	Local aArea	  		:= GetArea()
	Local aMarkForn2	:= {}
	Local lMarkForn2	:= .F.
	Local cMarkForn2   	:= GetMark()
	Private cRazaoSoc 	:= Space(40)
	Private oMarkForn2
	
	cQry := " SELECT 				  		"
	cQry += 	" SA2.A2_COD COD, 	  		"
	cQry += 	" SA2.A2_LOJA LOJA,   		"
	cQry += 	" SA2.A2_CGC CNPJ, 	  		"
	cQry += 	" SA2.A2_NOME NOME,	    	"
	cQry += 	" SA2.A2_MSBLQL SUSPENSO	"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SA2") + " SA2 "
	cQry += " WHERE "
	cQry += 	" SA2.A2_FILIAL 	= '" + XFILIAL("SA2") + "' "
	cQry += 	" AND SA2.D_E_L_E_T_<> '*'"
	if !Empty(cRazaoSoc)
		cQry += 	" AND SA2.A2_NOME Like '" + AllTrim(cRazaoSoc) + "%' "
	endif
	cQry += " ORDER BY SA2.A2_NOME "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSA2" // Cria uma nova area com o resultado do query
	
	// Cria alias temporario
	FATA002A("ALS_FORN2",{{"OK","C",2,0} , {"CGC","C",14,0} , {"INDUSTRIA","C",40,0} , {"SUSPENSO","C",1,0} , {"COD","C",9,0} , {"LOJA","C",4,0}},"COD")
	
	While  QRYSA2->(!Eof())
		DbSelectArea("ALS_FORN2")
		RecLock("ALS_FORN2",.T.)
		ALS_FORN2->CGC     		:=  QRYSA2->CNPJ
		ALS_FORN2->INDUSTRIA 	:=  QRYSA2->NOME
		ALS_FORN2->SUSPENSO		:=  IIF(QRYSA2->SUSPENSO == "1" , "S" , "N" )
		ALS_FORN2->COD	   		:=  QRYSA2->COD
		ALS_FORN2->LOJA	   		:=  QRYSA2->LOJA
		ALS_FORN2->(MsunLock())
		QRYSA2->(DbSkip())
	Enddo
	
	QRYSA2->(DbCloseArea())
	
	//Define quais colunas serao exibidas na tela
	aMarkForn2	:= {;
		{ "OK"			,, ""           ,"@!"},;
		{ "CGC"			,, "CGC" 		,"@!"},;
		{ "INDUSTRIA"	,, "Industria" 	,"@!"},;
		{ "SUSPENSO"	,, "Suspenso"  	,"@!"}}
	
	DEFINE DIALOG oDlgFornece TITLE " Selecao de Fornecedores " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
	oDlgFornece:lEscClose := .F.
	DbSelectArea("ALS_FORN2")
	DbGotop()
	oMarkForn2 := MsSelect():New("ALS_FORN2","OK","",aMarkForn2,@lMarkForn2,@cMarkForn2,{020,005,180,257},,,oDlgFornece,,"")
	oMarkForn2:bMark := {| | }
	
	@ 007,005 Say "Filtro por Razao Social:" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgFornece
	@ 005,065 MSGET oGetRzSoci VAR cRazaoSoc SIZE 150,9 PIXEL OF oDlgFornece
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgFornece PIXEL ACTION (FATA002E())
	
	@ 185,095 BUTTON oBtnCanc PROMPT "Cancelar" SIZE 030, 012 OF oDlgFornece PIXEL ACTION (ALS_FORN2->(DbCloseArea()),RestArea(aArea),oDlgFornece:End())
	@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgFornece PIXEL ACTION (FATA002C(),ALS_FORN2->(DbCloseArea()),oDlgFornece:End())
	
	ACTIVATE DIALOG oDlgFornece CENTERED
	
Return()

/*
Funcao que preenche o filtro de Indastrias com os fornecedores selecionados         
*/

Static Function FATA002C()

	Local aArea := GetArea()
	
	DbSelectArea("ALS_FORN2")
	ALS_FORN2->(DbGoTop())
	While  ALS_FORN2->(!Eof())
		if !Empty(ALS_FORN2->OK)
			DbSelectArea("ALS_FORN1")
			RecLock("ALS_FORN1",.T.)
			ALS_FORN1->CGC       	:=  ALS_FORN2->CGC
			ALS_FORN1->INDUSTRIA 	:=  ALS_FORN2->INDUSTRIA
			ALS_FORN1->COD	   		:=  ALS_FORN2->COD
			ALS_FORN1->LOJA	   		:=  ALS_FORN2->LOJA
			ALS_FORN1->(MsunLock())
		endif
		ALS_FORN2->(DbSkip())
	Enddo
	
	oMarkFornece:oBrowse:Refresh()
	RestArea(aArea)

Return()

/*
Funcao para excluir a linha do Mark Browse de Industrias
*/

Static Function FATA002D(cAlias,cValCamp)

	Local nCont 	:= 0
	Local cAlTemp	:= cAlias
	Local aArea 	:= (cAlTemp)->(GetArea())
	Local cValida	:= cValCamp
	
	if !Empty(cValida)
		
		DbSelectArea(cAlTemp)
		(cAlTemp)->(DbGoTop())
		While  (cAlTemp)->(!Eof())
			if !Empty((cAlTemp)->OK)
				DbSelectArea(cAlTemp)
				RecLock(cAlTemp,.F.)
				(cAlTemp)->(DbDelete())
				(cAlTemp)->(MsUnlock())
				nCont++
			endif
			(cAlTemp)->(DbSkip())
		Enddo
		
		if nCont < 0
			Alert("Selecione um fornecedor")
			RestArea(aArea)
		endif
		
	endif

Return()

/*
Funcao para pesquisar fornecedor
*/


Static Function FATA002E()

	cQry := " SELECT 				  		"
	cQry += 	" SA2.A2_CGC CNPJ, 	  		"
	cQry += 	" SA2.A2_COD COD, 	  		"
	cQry += 	" SA2.A2_LOJA LOJA,	  		"
	cQry += 	" SA2.A2_NOME NOME,	    	"
	cQry += 	" SA2.A2_MSBLQL SUSPENSO	"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SA2") + " SA2 "
	cQry += " WHERE "
	cQry += 	" SA2.A2_FILIAL 	= '" + XFILIAL("SA2") + "' "
	cQry += 	" AND SA2.D_E_L_E_T_<> '*'"
	if !Empty(cRazaoSoc)
		cQry += 	" AND SA2.A2_NOME LIKE '" + AllTrim(cRazaoSoc) + "%' "
	endif
	cQry += " ORDER BY SA2.A2_NOME "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSA2" // Cria uma nova area com o resultado do query
	
	DbSelectArea("ALS_FORN2")
	ALS_FORN2->(DbGoTop())
	While  ALS_FORN2->(!Eof())
		
		RecLock("ALS_FORN2",.F.)
		ALS_FORN2->(DbDelete())
		ALS_FORN2->(MsunLock())
		ALS_FORN2->(DbSkip())
		
	EndDo
	
	While  QRYSA2->(!Eof())
		DbSelectArea("ALS_FORN2")
		RecLock("ALS_FORN2",.T.)
		ALS_FORN2->CGC     		:=  QRYSA2->CNPJ
		ALS_FORN2->INDUSTRIA 	:=  QRYSA2->NOME
		ALS_FORN2->SUSPENSO		:=  QRYSA2->SUSPENSO
		ALS_FORN2->COD	   		:=  QRYSA2->COD
		ALS_FORN2->LOJA	   		:=  QRYSA2->LOJA
		ALS_FORN2->(MsunLock())
		QRYSA2->(DbSkip())
	Enddo
	
	QRYSA2->(DbCloseArea())
	oMarkForn2:oBrowse:Refresh()

Return()

/*
Tela para filtrar os CFOPS
*/

Static Function FATA002F()

	Local cQry		:= ""
	Local oBtnPesq
	Local oBtnCanc
	Local oBtnOk
	Local oGetCFOP
	Local oDlgCFOP
	Local aArea	  		:= GetArea()
	Local aMarkCFOP2	:= {}
	Local lMarkCFOP2	:= .F.
	Local cMarkCFOP2   	:= GetMark()
	Private cCFOP	 	:= Space(40)
	Private oMarkCFOP2
	
	cIMSCFO := ""
	aIMSCFO := STRTOKARR(GetMv("MV_XCTIVIT"),";")
	
	For nX := 1 To Len(aIMSCFO)

		cIMSCFO +=  "'" + aIMSCFO[nX] + " ',"

	Next nX

	cIMSCFO := SubStr(cIMSCFO, 1,Len(cIMSCFO) - 1)
	
	cQry := " SELECT         "
	cQry +=  " SX5.X5_CHAVE COD,     "
	cQry +=  " SX5.X5_DESCRI DESCRI  "
	cQry += " FROM "
	cQry +=  + RetSqlName("SX5") + " SX5 "
	cQry += " WHERE "
	cQry +=  " SX5.X5_FILIAL = '" + XFILIAL("SX5") + "' "
	cQry +=  " AND SX5.D_E_L_E_T_<> '*'"
	cQry +=  " AND SX5.X5_TABELA = '13' "
	cQry +=  " AND SX5.X5_CHAVE IN (" + cIMSCFO + ")"
	cQry +=  " ORDER BY SX5.X5_CHAVE "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSX5" // Cria uma nova area com o resultado do query
	
	// Cria alias temporario
	FATA002A("ALS_CFOP2",{{"OK","C",2,0} , {"COD","C",6,0} , {"DESCRI","C",40,0}},"COD")
	
	While  QRYSX5->(!Eof())
		DbSelectArea("ALS_CFOP2")
		RecLock("ALS_CFOP2",.T.)
		ALS_CFOP2->COD    :=  QRYSX5->COD
		ALS_CFOP2->DESCRI :=  QRYSX5->DESCRI
		ALS_CFOP2->(MsunLock())
		QRYSX5->(DbSkip())
	Enddo
	
	QRYSX5->(DbCloseArea())
	
	//Define quais colunas serao exibidas na tela
	aMarkCFOP2	:= {;
		{ "OK"		,, ""           ,"@!"},;
		{ "COD"		,, "Codigo"		,"@!"},;
		{ "DESCRI"	,, "Descricao" 	,"@!"}}
	
	DEFINE DIALOG oDlgCFOP TITLE " Visualizacao de CFOP's " FROM 0,0 TO 407,521 PIXEL  STYLE DS_MODALFRAME
	oDlgCFOP:lEscClose := .F.
	DbSelectArea("ALS_CFOP2")
	DbGotop()
	oMarkCFOP2 := MsSelect():New("ALS_CFOP2","OK","",aMarkCFOP2,@lMarkCFOP2,@cMarkCFOP2,{020,005,180,257},,,oDlgCFOP,,"")
	oMarkCFOP2:bMark := {| | }
	
	@ 007,005 Say "Filtro por Razao CFOP:" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgCFOP
	@ 005,065 MSGET oGetCFOP VAR cCFOP SIZE 150,9 PIXEL OF oDlgCFOP
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgCFOP PIXEL ACTION (FATA002G())
	
	@ 185,095 BUTTON oBtnCanc PROMPT "Voltar" SIZE 030, 012 OF oDlgCFOP PIXEL ACTION (ALS_CFOP2->(DbCloseArea()),RestArea(aArea),oDlgCFOP:End())
	//@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgCFOP PIXEL ACTION (FATA002H(),ALS_CFOP2->(DbCloseArea()),oDlgCFOP:End())
	
	ACTIVATE DIALOG oDlgCFOP CENTERED

Return

/*
Funcao para pesquisar a CFOP
*/


Static Function FATA002G()

	cQry := " SELECT 				  		"
	cQry += 	" SX5.X5_CHAVE COD,   		"
	cQry += 	" SX5.X5_DESCRI DESCRI		"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SX5") + " SX5 "
	cQry += " WHERE "
	cQry += 	" SX5.X5_FILIAL = '" + XFILIAL("SX5") + "' "
	cQry += 	" AND SX5.D_E_L_E_T_<> '*'"
	cQry += 	" AND SX5.X5_TABELA = '13' "
	if !Empty(cCFOP)
		cQry += " AND SX5.X5_CHAVE LIKE '" + AllTrim(cCFOP) + "%' "
	endif
	cQry += " ORDER BY SX5.X5_CHAVE "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSX5" // Cria uma nova area com o resultado do query
	
	DbSelectArea("ALS_CFOP2")
	ALS_CFOP2->(DbGoTop())
	While  ALS_CFOP2->(!Eof())
		
		RecLock("ALS_CFOP2",.F.)
		ALS_CFOP2->(DbDelete())
		ALS_CFOP2->(MsunLock())
		ALS_CFOP2->(DbSkip())
		
	EndDo
	
	While  QRYSX5->(!Eof())
		DbSelectArea("ALS_CFOP2")
		RecLock("ALS_CFOP2",.T.)
		ALS_CFOP2->COD    :=  QRYSX5->COD
		ALS_CFOP2->DESCRI :=  QRYSX5->DESCRI
		ALS_CFOP2->(MsunLock())
		QRYSX5->(DbSkip())
	Enddo
	
	QRYSX5->(DbCloseArea())
	oMarkCFOP2:oBrowse:Refresh()

Return()

/*
Funcao que preenche o filtro de cfops com as CFOPS selecionadas	
*/

Static Function FATA002H()

	Local aArea := GetArea()
	
	DbSelectArea("ALS_CFOP2")
	ALS_CFOP2->(DbGoTop())
	While  ALS_CFOP2->(!Eof())
		if !Empty(ALS_CFOP2->OK)
			DbSelectArea("ALS_CFOP1")
			RecLock("ALS_CFOP1",.T.)
			ALS_CFOP1->COD       	:=  ALS_CFOP2->COD
			ALS_CFOP1->DESCRI	 	:=  ALS_CFOP2->DESCRI
			ALS_CFOP1->(MsunLock())
		endif
		ALS_CFOP2->(DbSkip())
	Enddo
	
	oMarkCFOP1:oBrowse:Refresh()
	RestArea(aArea)
	
Return()

/*
Tela para filtrar os Clientes	
*/

Static Function FATA002I()

	Local cQry		:= ""
	Local oBtnPesq
	Local oBtnCanc
	Local oBtnOk
	Local oGetCli
	Local oDlgCliente
	Local aArea	  		:= GetArea()
	Local aMarkCLIE2	:= {}
	Local lMarkCLIE2	:= .F.
	Local cMarkCLIE2   	:= GetMark()
	Private cCliente 	:= Space(40)
	Private oMarkCFOP2
	
	cQry := " SELECT 				  		"
	cQry += 	" SA1.A1_COD COD,   		"
	cQry += 	" SA1.A1_LOJA LOJA,   		"
	cQry += 	" SA1.A1_NOME NOME			"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SA1") + " SA1 "
	cQry += " WHERE "
	cQry += 	" SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' "
	cQry += 	" AND SA1.D_E_L_E_T_<> '*'"
	cQry += " ORDER BY SA1.A1_NOME "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSA1" // Cria uma nova area com o resultado do query
	
	// Cria alias temporario
	FATA002A("ALS_CLIE2",{{"OK","C",2,0} , {"COD","C",9,0} , {"LOJA","C",4,0} , {"NOME","C",40,0}},"COD")
	
	While  QRYSA1->(!Eof())
		DbSelectArea("ALS_CLIE2")
		RecLock("ALS_CLIE2",.T.)
		ALS_CLIE2->COD    :=  QRYSA1->COD
		ALS_CLIE2->NOME	  :=  QRYSA1->NOME
		ALS_CLIE2->LOJA	  :=  QRYSA1->LOJA
		ALS_CLIE2->(MsunLock())
		QRYSA1->(DbSkip())
	Enddo
	
	QRYSA1->(DbCloseArea())
	
	//Define quais colunas serao exibidas na tela
	aMarkCLIE2	:= {;
		{ "OK"		,, ""           ,"@!"},;
		{ "COD"		,, "Codigo"		,"@!"},;
		{ "NOME"	,, "Descricao" 	,"@!"}}
	
	DEFINE DIALOG oDlgCliente TITLE " Selecao de CFOP's " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
	oDlgCliente:lEscClose := .F.
	DbSelectArea("ALS_CLIE2")
	DbGotop()
	oMarkCLIE2 := MsSelect():New("ALS_CLIE2","OK","",aMarkCLIE2,@lMarkCLIE2,@cMarkCLIE2,{020,005,180,257},,,oDlgCliente,,"")
	oMarkCLIE2:bMark := {| | }
	
	@ 007,005 Say "Filtro pelo Nome do cliente:" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgCliente
	@ 005,075 MSGET oGetCli VAR cCliente SIZE 140,9 PIXEL OF oDlgCliente
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgCliente PIXEL ACTION (FATA002J())
	
	@ 185,095 BUTTON oBtnCanc PROMPT "Cancelar" SIZE 030, 012 OF oDlgCliente PIXEL ACTION (ALS_CLIE2->(DbCloseArea()),RestArea(aArea),oDlgCliente:End())
	@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgCliente PIXEL ACTION (FATA002K(),ALS_CLIE2->(DbCloseArea()),oDlgCliente:End())
	
	ACTIVATE DIALOG oDlgCliente CENTERED

Return()

/*
 Funcao para pesquisar o cliente
 */


Static Function FATA002J()

	cQry := " SELECT 				  		"
	cQry += 	" SA1.A1_COD COD,   		"
	cQry += 	" SA1.A1_LOJA LOJA,   		"
	cQry += 	" SA1.A1_NOME NOME			"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SA1") + " SA1 "
	cQry += " WHERE "
	cQry += 	" SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' "
	cQry += 	" AND SA1.D_E_L_E_T_<> '*'"
	if !Empty(cCliente)
		cQry += " AND SA1.A1_NOME LIKE '" + AllTrim(cCliente) + "%' "
	endif
	cQry += " ORDER BY SA1.A1_NOME "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSA1" // Cria uma nova area com o resultado do query
	
	DbSelectArea("ALS_CLIE2")
	ALS_CLIE2->(DbGoTop())
	While  ALS_CLIE2->(!Eof())
		
		RecLock("ALS_CLIE2",.F.)
		ALS_CLIE2->(DbDelete())
		ALS_CLIE2->(MsunLock())
		ALS_CLIE2->(DbSkip())
		
	EndDo
	
	While  QRYSA1->(!Eof())
		DbSelectArea("ALS_CLIE2")
		RecLock("ALS_CLIE2",.T.)
		ALS_CLIE2->COD    	:=  QRYSA1->COD
		ALS_CLIE2->LOJA    	:=  QRYSA1->LOJA
		ALS_CLIE2->NOME 	:=  QRYSA1->NOME
		ALS_CLIE2->(MsunLock())
		QRYSA1->(DbSkip())
	Enddo
	
	QRYSA1->(DbCloseArea())
	oMarkCLIE2:oBrowse:Refresh()

Return()

/*
 Funcao que preenche o filtro de clientes com os clientes  selecionados			
 */

Static Function FATA002K()

	Local aArea := GetArea()
	
	DbSelectArea("ALS_CLIE2")
	ALS_CLIE2->(DbGoTop())
	While  ALS_CLIE2->(!Eof())
		if !Empty(ALS_CLIE2->OK)
			DbSelectArea("ALS_CLIE1")
			RecLock("ALS_CLIE1",.T.)
			ALS_CLIE1->COD       	:=  ALS_CLIE2->COD
			ALS_CLIE1->LOJA       	:=  ALS_CLIE2->LOJA
			ALS_CLIE1->NOME		 	:=  ALS_CLIE2->NOME
			ALS_CLIE1->(MsunLock())
		endif
		ALS_CLIE2->(DbSkip())
	Enddo
	
	oMarkCLIE1:oBrowse:Refresh()
	RestArea(aArea)

Return()

/*
Tela para filtrar as Notas	
*/

Static Function FATA002L()

	Local cQry		:= ""
	Local oBtnPesq
	Local oBtnCanc
	Local oBtnOk
	Local oGetNota
	Local oDlgNota
	Local oCmbFltNotas
	Local aCmbFltNotas 	:= {"Por Pedido","Por Nota","Por NFe"}
	Local aArea	  		:= GetArea()
	Local aMarkNOTA2	:= {}
	Local lMarkNOTA2	:= .F.
	Local cMarkNOTA2   	:= GetMark()
	Private cNota   	:= Space(40)
	Private oMarkNOTA2
	Private cCmbFltNotas	:= "Por Pedido"
	
	cQry := " SELECT 				  		"
	cQry += 	" SC5.C5_NUM PEDIDO,   		"
	cQry += 	" SF2.F2_DOC NOTA,			"
	cQry += 	" SF2.F2_SERIE SERIE,		"
	cQry += 	" SF2.F2_EMISSAO EMISSAO	"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SC5") + " SC5 "
	cQry += 	" INNER JOIN "
	cQry += 	+ RetSqlName("SF2") + " SF2 "
	cQry += 	" ON SF2.F2_FILIAL = '" + XFILIAL("SF2") + "' "
	cQry += 	" AND SC5.C5_NOTA = SF2.F2_DOC "
	cQry += 	" AND SC5.C5_SERIE = SF2.F2_SERIE "
	cQry += 	" AND SC5.C5_CLIENTE = SF2.F2_CLIENTE "
	cQry += 	" AND SC5.C5_LOJACLI = SF2.F2_LOJA "
	cQry += 	" AND SC5.D_E_L_E_T_ = SF2.D_E_L_E_T_ "
	cQry += " WHERE "
	cQry += 	" SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' "
	cQry += 	" AND SC5.D_E_L_E_T_<> '*'"
	cQry += " ORDER BY SF2.F2_DOC "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSC5" // Cria uma nova area com o resultado do query
	
	// Cria alias temporario
	FATA002A("ALS_NOTA2",{{"OK","C",2,0} , {"EMISSAO","D",10,0} , {"PEDIDO","C",6,0} , {"NOTA","C",9,0} , {"SERIE","C",3,0}},"NOTA")
	
	While  QRYSC5->(!Eof())
		DbSelectArea("ALS_NOTA2")
		RecLock("ALS_NOTA2",.T.)
		ALS_NOTA2->EMISSAO    	:=  STOD(QRYSC5->EMISSAO)
		ALS_NOTA2->PEDIDO 		:=  QRYSC5->PEDIDO
		ALS_NOTA2->NOTA   		:=  QRYSC5->NOTA
		ALS_NOTA2->SERIE   		:=  QRYSC5->SERIE
		ALS_NOTA2->(MsunLock())
		QRYSC5->(DbSkip())
	Enddo
	
	QRYSC5->(DbCloseArea())
	
	//Define quais colunas serao exibidas na tela
	aMarkNOTA2	:= {;
		{ "OK"		,, ""           ,"@!"},;
		{ "EMISSAO"	,, "Emissao"	,"@!"},;
		{ "PEDIDO"	,, "Pedido"		,"@!"},;
		{ "NOTA"	,, "Nota" 		,"@!"},;
		{ "SERIE"	,, "Serie" 		,"@!"}}
	
	DEFINE DIALOG oDlgNota TITLE " Selecao de Notas " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
	oDlgNota:lEscClose := .F.
	DbSelectArea("ALS_NOTA2")
	DbGotop()
	oMarkNOTA2 := MsSelect():New("ALS_NOTA2","OK","",aMarkNOTA2,@lMarkNOTA2,@cMarkNOTA2,{020,005,180,257},,,oDlgNota,,"")
	oMarkNOTA2:bMark := {| | }
	
	@ 007,005 Say "Filtro" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgNota
	oCmbFltNotas := tComboBox():New(005,020,{|u|if(PCount()>0,cCmbFltNotas:=u,cCmbFltNotas)},aCmbFltNotas,70,08,oDlgNota,,,,,,.T.,,,,,,,,,'cCombo2')
	@ 005,095 MSGET oGetNota VAR cNota SIZE 120,9 PIXEL OF oDlgNota
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgNota PIXEL ACTION (FATA002M())
	
	@ 185,095 BUTTON oBtnCanc PROMPT "Cancelar" SIZE 030, 012 OF oDlgNota PIXEL ACTION (ALS_NOTA2->(DbCloseArea()),RestArea(aArea),oDlgNota:End())
	@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgNota PIXEL ACTION (FATA002N(),ALS_NOTA2->(DbCloseArea()),oDlgNota:End())
	
	ACTIVATE DIALOG oDlgNota CENTERED

Return()

/*
Funcao para pesquisar as notas						   
*/


Static Function FATA002M()

	cQry := " SELECT 				  		"
	cQry += 	" SC5.C5_NUM PEDIDO,   		"
	cQry += 	" SF2.F2_DOC NOTA,			"
	cQry += 	" SF2.F2_SERIE SERIE,		"
	cQry += 	" SF2.F2_EMISSAO EMISSAO	"
	cQry += " FROM "
	cQry += 	+ RetSqlName("SC5") + " SC5 "
	cQry += 	" INNER JOIN "
	cQry += 	+ RetSqlName("SF2") + " SF2 "
	cQry += 	" ON SF2.F2_FILIAL = '" + XFILIAL("SF2") + "' "
	cQry += 	" AND SC5.C5_NOTA = SF2.F2_DOC "
	cQry += 	" AND SC5.C5_SERIE = SF2.F2_SERIE "
	cQry += 	" AND SC5.C5_CLIENTE = SF2.F2_CLIENTE "
	cQry += 	" AND SC5.C5_LOJACLI = SF2.F2_LOJA "
	cQry += 	" AND SC5.D_E_L_E_T_ = SF2.D_E_L_E_T_ "
	
	if cCmbFltNotas == "Por Nota"
		if !Empty(cNota)
			cQry += " AND SF2.F2_DOC LIKE '" + AllTrim(cNota) + "%' "
		endif
	else
		if cCmbFltNotas == "Por NFe"
			if !Empty(cNota)
				cQry += " AND SF2.F2_NFELETR LIKE '" + AllTrim(cNota) + "%' "
			endif
		endif
	endif
	
	cQry += " WHERE "
	cQry += 	" SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' "
	cQry += 	" AND SC5.D_E_L_E_T_<> '*'"
	if cCmbFltNotas == "Por Pedido"
		if !Empty(cNota)
			cQry += " AND SC5.C5_NUM LIKE '" + AllTrim(cNota) + "%' "
		endif
	endif
	cQry += " ORDER BY SF2.F2_DOC "
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSC5" // Cria uma nova area com o resultado do query
	
	DbSelectArea("ALS_NOTA2")
	ALS_NOTA2->(DbGoTop())
	While  ALS_NOTA2->(!Eof())
		
		RecLock("ALS_NOTA2",.F.)
		ALS_NOTA2->(DbDelete())
		ALS_NOTA2->(MsunLock())
		ALS_NOTA2->(DbSkip())
		
	EndDo
	
	While  QRYSC5->(!Eof())
		DbSelectArea("ALS_NOTA2")
		RecLock("ALS_NOTA2",.T.)
		ALS_NOTA2->EMISSAO    	:=  STOD(QRYSC5->EMISSAO)
		ALS_NOTA2->PEDIDO 		:=  QRYSC5->PEDIDO
		ALS_NOTA2->NOTA   		:=  QRYSC5->NOTA
		ALS_NOTA2->SERIE   		:=  QRYSC5->SERIE
		ALS_NOTA2->(MsunLock())
		QRYSC5->(DbSkip())
	Enddo
	
	QRYSC5->(DbCloseArea())
	oMarkNOTA2:oBrowse:Refresh()

Return()

/*
Funcao que preenche o filtro de notas com as notas	
*/

Static Function FATA002N()

	Local aArea := GetArea()
	
	DbSelectArea("ALS_NOTA2")
	ALS_NOTA2->(DbGoTop())
	While  ALS_NOTA2->(!Eof())
		if !Empty(ALS_NOTA2->OK)
			DbSelectArea("ALS_NOTA1")
			RecLock("ALS_NOTA1",.T.)
			ALS_NOTA1->EMISSAO    	:=  ALS_NOTA2->EMISSAO
			ALS_NOTA1->PEDIDO 		:=  ALS_NOTA2->PEDIDO
			ALS_NOTA1->NOTA   		:=  ALS_NOTA2->NOTA
			ALS_NOTA1->SERIE   		:=  ALS_NOTA2->SERIE
			ALS_NOTA1->(MsunLock())
		endif
		ALS_NOTA2->(DbSkip())
	Enddo
	
	oMarkNOTA1:oBrowse:Refresh()
	RestArea(aArea)

Return()

/*
 Funcao chamada pelo botao ok na confirmacao da geracao do arquivo	
*/

Static Function FATA002O()

	Local aArea 	:= GetArea()
	Local cNext		:= chr(13)+ chr(10)
	Local cQry 	 	:= ""
	Local cQry2	 	:= ""
	Local ctxtProd 	:= ""
	Local ctxtClie	:= ""
	Local ctxtVend	:= ""
	Local nCont		:= 0
	Local nContCli  := 0
	Local nQuantN	:= 0
	Local nQuantD	:= 0
	Local ntxtProd	:= 0
	Local ntxtVend	:= 0
	Local ntxtClie	:= 0
	Local cDirDocs 	:= MsDocPath()
	Local aIMSCFO   := ""
	Local cIMSCFO   := ""
	Local cArqVend 	:= "VM" + CVALTOCHAR(STRZERO(MONTH(dDataDe),2))
	
	aIMSCFO := STRTOKARR(GetMv("MV_XCTIVIT"),";")
	
	For nX := 1 To Len(aIMSCFO)
		cIMSCFO +=  "'" + aIMSCFO[nX] + "',"
	Next nX
	
	cIMSCFO := SubStr(cIMSCFO, 1,Len(cIMSCFO) - 1)
	
	Do Case
	Case Empty(dDataDe) .OR. Empty(dDataAte) // caso nao tenha preenchido as datas
		Alert("Informe a Data!")
		Return()
	Case Empty(AllTrim(cCodTivit))
		Alert("Informe o codigo TIVIT!")
		Return()
	Case Empty(AllTrim(cLocal))
		Alert("Informe o Local!")
		Return()
	Case !lChkMovimentos .AND. !lChkClientes
		Alert("Selecione os arquivos a serem gerados!")
		Return()
	EndCase
	
	If Select("QRYSC5") > 0
		QRYSC5->(DbCloseArea())
	Endif
	
	If Select("QRYSA1") > 0
		QRYSA1->(DbCloseArea())
	Endif
	
	if cCmbFltClientes != "Todos que Compraram"
	
		cQry2 := " SELECT 				  			" + cNext
		cQry2 += 	" SA1.A1_COD COD_CLIE,			" + cNext
		cQry2 += 	" SA1.A1_NOME NOME_CLIE,		" + cNext
		cQry2 += 	" SA1.A1_XCADAST DATA_CLI,		" + cNext
		cQry2 += 	" SA1.A1_NREDUZ FANT_CLIE,  	" + cNext
		cQry2 += 	" SA1.A1_CGC CGC_CLIE,  		" + cNext
		cQry2 += 	" SA1.A1_END END_CLIE,  		" + cNext
		cQry2 += 	" SA1.A1_CEP CEP_CLIE,  		" + cNext
		cQry2 += 	" SA1.A1_MUN CIDAD_CLIE,   		" + cNext
		cQry2 += 	" SA1.A1_EST ESTAD_CLIE,   		" + cNext
		cQry2 += 	" SA1.A1_TEL TELEF_CLIE,   		" + cNext
		cQry2 += 	" SA1.A1_FAX FAX_CLIE,   		" + cNext
		cQry2 += 	" SA1.A1_EMAIL EMAIL_CLIE,  	" + cNext
		cQry2 += 	" SA1.A1_HPAGE HPAGE_CLIE	  	" + cNext
		cQry2 += " FROM " + cNext
		cQry2 += 	+ RetSqlName("SA1") + " SA1 " + cNext
		cQry2 += " WHERE " + cNext
		cQry2 += 	" SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' " + cNext
		cQry2 += 	" AND SA1.D_E_L_E_T_<> '*'" + cNext
		if cCmbFltClientes == "Todos Ativos"
			cQry2 += 	" AND SA1.A1_MSBLQL = '2'" + cNext
		endif
		cQry2 += " ORDER BY SA1.A1_COD " + cNext
		
		cQry2 := ChangeQuery(cQry2)
		TcQuery cQry2 New Alias "QRYSA1"
		
	endif
	
	cQry := " 	 SELECT 				  			                                                                           				          " + cNext
	cQry += 	" 	 SA1.A1_COD COD_CLIE,			                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_NOME NOME_CLIE,		                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_XCADAST DATA_CLI,		                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_NREDUZ FANT_CLIE,  	                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_CGC CGC_CLIE,  		                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_END END_CLIE,  		                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_CEP CEP_CLIE,  		                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_COD_MUN CODMUN_CLIE,	                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_MUN CIDAD_CLIE,   		                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_EST ESTAD_CLIE,   		                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_TEL TELEF_CLIE,   		                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_FAX FAX_CLIE,   		                                                                                                  " + cNext
	cQry += 	" 	 SA1.A1_EMAIL EMAIL_CLIE,  	                                                                                                      " + cNext
	cQry += 	" 	 SA1.A1_HPAGE HPAGE_CLIE,  	                                                                                                      " + cNext
	cQry += 	" 	 SB1.B1_COD COD_PROD,	  		                                                                                                  " + cNext
	cQry += 	" 	 SB1.B1_CODBAR CODBAR_PROD,	                                                                                                      " + cNext
	cQry += 	" 	 SB1.B1_MSELLOU DESC_PROD,		                                                                                                      " + cNext
	cQry += 	" 	 SB1.B1_UPRC PRECO_PROD,		                                                                                                  " + cNext
	cQry += 	" 	 SB1.B1_POSIPI NCM_PROD,
	cQry +=     "  	 SB1.B1_CODFAB COD_PROD_FABR,		                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_QUANT QUANT_VEND,   	                                                                                                  " + cNext
	cQry += 	" 	 SC5.C5_NUM PEDIDO,   			                                                                                                  " + cNext
	cQry += 	" 	 SC5.C5_TIPO TIPO,   			                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_COD     ITEN_COD,     	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_QUANT   ITEN_QUANT,   	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_TOTAL   ITEN_TOTAL,   	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_EMISSAO ITEN_EMISSAO, 	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_DOC     ITEN_DOC,     	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_LOTECTL ITEN_LOTE,    	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_DTVALID ITEN_VLLOTE,  	                                                                                                  " + cNext
	cQry += 	" 	 SD2.D2_DTVALID ITEN_DTVLLOTE,	                                                                                                  " + cNext
	cQry += 	" 	 SF2.F2_DOC NOTA,				                                                                                                  " + cNext
	cQry += 	" 	 SF2.F2_SERIE SERIE,			                                                                                                  " + cNext
	cQry += 	" 	 SF2.F2_EMISSAO EMISSAO,																										  " + cNext
	cQry += 	" 	 SD2.D2_SEGUM SEGUM,  		                                                                                                      " + cNext
	cQry += 	" 	 SB1.B1_CONV B1_CONV,																										      " + cNext
	cQry += 	" 	 SB1.B1_EDICONV B1_EDICONV,  		                                                                                              " + cNext				
	cQry += 	" 	 (SELECT A2_CGC FROM " + RetSqlName("SA2") + " WHERE A2_COD = B1_MCODF AND A2_LOJA = B1_LOJFAB) FORN_CGC				          " + cNext
	cQry += 	" 	 FROM " + RetSqlName("SC5") + " SC5 																					          " + cNext
	
	cQry += 	" 	  INNER JOIN " + RetSqlName("SC6") + " SC6 																						  " + cNext
	cQry += 	" 		ON 	SC6.C6_FILIAL = '" + XFILIAL("SC6") + "' 																				  " + cNext
	cQry += 	" 		AND SC6.C6_NUM = SC5.C5_NUM                                                                                                   " + cNext
	cQry += 	" 		AND SC6.C6_CLI = SC5.C5_CLIENTE                                                                                               " + cNext
	cQry += 	" 		AND SC6.D_E_L_E_T_ = ' ' 	                                                                                                  " + cNext
	
	cQry += 	" 	 INNER JOIN " + RetSqlName("SA1") + " SA1																						  " + cNext
	cQry += 	" 		 ON SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' 																				  " + cNext
	cQry += 	" 		 AND SC5.C5_CLIENTE = SA1.A1_COD                                                                                              " + cNext
	cQry += 	" 		 AND SC5.C5_LOJACLI = SA1.A1_LOJA                                                                                             " + cNext
	cQry += 	" 		 AND SC5.D_E_L_E_T_ = SA1.D_E_L_E_T_                                                                                          " + cNext
	
	if !Empty(AllTrim(ALS_CLIE1->COD))
		ALS_CLIE1->(DbGoTop())
		if lChkInvCli
			cQry += " AND SA1.A1_COD || SA1.A1_LOJA NOT IN ( "
		else
			cQry += " AND SA1.A1_COD || SA1.A1_LOJA IN ( "
		endif
		While ALS_CLIE1->(!EOF())
			cQry += " '" + ALS_CLIE1->COD + ALS_CLIE1->LOJA + "' , "
			ALS_CLIE1->(DbSkip())
		EndDo
		cQry += " '" + ALS_CLIE1->COD + ALS_CLIE1->LOJA + "' ) " + cNext
	endif
	
	cQry += 	" 	 INNER JOIN " + RetSqlName("SF2") + " SF2																						  " + cNext
	cQry += 	" 		 ON SF2.F2_FILIAL = '" + XFILIAL("SF2") + "'																				  " + cNext
	cQry += 	" 		 AND SF2.F2_CLIENTE = SC5.C5_CLIENTE                                                                                          " + cNext
	cQry += 	" 		 AND SF2.F2_LOJA = SC5.C5_LOJACLI                                                                                             " + cNext
	cQry += 	" 		 AND SF2.D_E_L_E_T_ = SC5.D_E_L_E_T_                                                                                          " + cNext
	
	cQry += 	" 	 INNER JOIN " + RetSqlName("SD2") + " SD2 																						  " + cNext
	cQry += 	" 		ON  SD2.D2_FILIAL = '" + XFILIAL("SD2") + "'                                                                                  " + cNext
	cQry += 	" 		AND SD2.D2_DOC = SF2.F2_DOC                                                                                                   " + cNext
	cQry += 	" 		AND SD2.D2_SERIE = SF2.F2_SERIE                                                                                               " + cNext
	cQry += 	" 		AND SD2.D2_CLIENTE = SF2.F2_CLIENTE                                                                                           " + cNext
	cQry += 	" 		AND SD2.D2_LOJA = SF2.F2_LOJA                                                                                                 " + cNext
	cQry += 	" 		AND SD2.D2_PEDIDO = SC5.C5_NUM                                                                                                " + cNext
	cQry += 	" 		AND SD2.D2_COD = SC6.C6_PRODUTO                                                                                               " + cNext
	cQry += 	" 		AND SD2.D_E_L_E_T_ = SF2.D_E_L_E_T_                                                                                           " + cNext
	
	cQry += 	" 	INNER JOIN " + RetSqlName("SB1") + " SB1                                                                                          " + cNext
	cQry += 	" 		ON  SB1.B1_FILIAL = '" + XFILIAL("SB1") + "'                                                                                  " + cNext
	cQry += 	" 		AND SB1.B1_COD = SC6.C6_PRODUTO                                                                                               " + cNext
	cQry += 	" 		AND SB1.D_E_L_E_T_ = SC5.D_E_L_E_T_                                                                                           " + cNext
	
	if !Empty(AllTrim(ALS_FORN1->COD))
		ALS_FORN1->(DbGoTop())
		if lChkInvFor
			cQry += " AND SB1.B1_MCODF NOT IN ( "
		else
			cQry += " AND SB1.B1_MCODF IN ( "
		endif
		While ALS_FORN1->(!EOF())
			cQry += " '" + ALS_FORN1->COD + "' , "
			ALS_FORN1->(DbSkip())
		EndDo
		cQry := substr(cQry, 1, len(cQry) - 2)+ " ) " + cNext
	endif
	cQry += 	" 		AND SB1.B1_MCODF <> ''"      
	cQry += 	" 		AND SC5.C5_CLIENTE = SF2.F2_CLIENTE                                                                                           " + cNext
	cQry += 	" 		AND SC5.C5_LOJACLI = SF2.F2_LOJA                                                                                              " + cNext
	cQry += 	" 		AND SC5.D_E_L_E_T_ = SF2.D_E_L_E_T_                                                                                           " + cNext
	
	if !Empty(AllTrim(ALS_NOTA1->NOTA))
		ALS_NOTA1->(DbGoTop())
		if lChkInvNot
			cQry += " AND SF2.F2_DOC || SF2.F2_SERIE NOT IN ( "
		else
			cQry += " AND SF2.F2_DOC || SF2.F2_SERIE IN ( "
		endif
		While ALS_NOTA1->(!EOF())
			cQry += " '" + ALS_NOTA1->NOTA + ALS_NOTA1->SERIE + "' , "
			ALS_NOTA1->(DbSkip())
		EndDo
		cQry += " '" + ALS_NOTA1->NOTA + ALS_NOTA1->SERIE + "' ) " + cNext
	endif
	
	cQry += 	" 	 WHERE SC5.C5_FILIAL = '" + XFILIAL("SC5") + "'                                                                                   " + cNext
	cQry += 	" 	    AND SC5.D_E_L_E_T_ = ' '                                                                                                      " + cNext
	cQry +=  	" 	    AND SD2.D2_CF IN (" + cIMSCFO + ")																							  " + cNext
	cQry += 	"       AND SD2.D2_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'												  " + cNext
	
	cQry += 	" UNION												  " + cNext
	
	cQry += 	" SELECT 				  			                  " + cNext
	cQry += 	"	 SA1.A1_COD COD_CLIE,			                  " + cNext
	cQry += 	"	 SA1.A1_NOME NOME_CLIE,		                      " + cNext
	cQry += 	"	 SA1.A1_XCADAST DATA_CLI,		                  " + cNext
	cQry += 	"	 SA1.A1_NREDUZ FANT_CLIE,  	                      " + cNext
	cQry += 	"	 SA1.A1_CGC CGC_CLIE,  		                      " + cNext
	cQry += 	"	 SA1.A1_END END_CLIE,  		                      " + cNext
	cQry += 	"	 SA1.A1_CEP CEP_CLIE,  		                      " + cNext
	cQry += 	"	 SA1.A1_COD_MUN CODMUN_CLIE,	                  " + cNext
	cQry += 	"	 SA1.A1_MUN CIDAD_CLIE,   		                  " + cNext
	cQry += 	"	 SA1.A1_EST ESTAD_CLIE,   		                  " + cNext
	cQry += 	"	 SA1.A1_TEL TELEF_CLIE,   		                  " + cNext
	cQry += 	"	 SA1.A1_FAX FAX_CLIE,   		                  " + cNext
	cQry += 	"	 SA1.A1_EMAIL EMAIL_CLIE,  	                      " + cNext
	cQry += 	"	 SA1.A1_HPAGE HPAGE_CLIE,  	                      " + cNext
	cQry += 	"	 SB1.B1_COD COD_PROD,	  		                  " + cNext
	cQry += 	"	 SB1.B1_CODBAR CODBAR_PROD,	                      " + cNext
	cQry += 	"	 SB1.B1_MSELLOU DESC_PROD,		                      " + cNext
	cQry += 	"	 SB1.B1_UPRC PRECO_PROD,		                  " + cNext
	cQry += 	"	 SB1.B1_POSIPI NCM_PROD,		                  " + cNext
	cQry += 	"	 SB1.B1_CODFAB COD_PROD_FABR,		              " + cNext
	cQry += 	"	 SD1.D1_QUANT QUANT_VEND,   	                  " + cNext
	cQry += 	"	 '' AS PEDIDO,   			                      " + cNext
	cQry += 	"	 SD1.D1_TIPO TIPO,   			                  " + cNext
	cQry += 	"	 SD1.D1_COD     ITEN_COD,     	                  " + cNext
	cQry += 	"	 SD1.D1_QUANT   ITEN_QUANT,   	                  " + cNext
	cQry += 	"	 SD1.D1_TOTAL   ITEN_TOTAL,   	                  " + cNext
	cQry += 	"	 SD1.D1_EMISSAO ITEN_EMISSAO, 	                  " + cNext
	cQry += 	"	 SD1.D1_DOC     ITEN_DOC,     	                  " + cNext
	cQry += 	"	 SD1.D1_LOTECTL ITEN_LOTE,    	                  " + cNext
	cQry += 	"	 SD1.D1_DTVALID ITEN_VLLOTE,  	                  " + cNext
	cQry += 	"	 SD1.D1_DTVALID ITEN_DTVLLOTE,	                  " + cNext
	cQry += 	"	 SF1.F1_DOC NOTA,				                  " + cNext
	cQry += 	"	 SF1.F1_SERIE SERIE,			                  " + cNext
	cQry += 	"	 SF1.F1_EMISSAO EMISSAO,  		                  " + cNext
	cQry += 	" 	 SD1.D1_SEGUM SEGUM, 						  	  " + cNext
	cQry += 	" 	 SB1.B1_CONV B1_CONV,							  " + cNext
	cQry += 	" 	 SB1.B1_EDICONV B1_EDICONV,  		              " + cNext				
	cQry += 	"	(SELECT A2_CGC                                    " + cNext
	cQry += 	"		FROM SA2010                                   " + cNext
	cQry += 	"		WHERE A2_COD = B1_MCODF                       " + cNext
	cQry += 	"		AND A2_LOJA = B1_LOJFAB) FORN_CGC             " + cNext
	cQry += 	" FROM SD1010 SD1                                     " + cNext
	cQry += 	"	INNER JOIN SB1010 SB1                             " + cNext
	cQry += 	" 		ON SB1.B1_FILIAL = '    '                     " + cNext
	cQry += 	" 		AND SD1.D1_COD = SB1.B1_COD                   " + cNext
	cQry += 	" 		AND SD1.D_E_L_E_T_ = SB1.D_E_L_E_T_           " + cNext
	cQry += 	"	INNER JOIN SF1010 SF1                             " + cNext
	cQry += 	"		ON  SF1.F1_FILIAL = '" + XFILIAL("SF1") + "'  " + cNext
	cQry += 	"		AND SF1.F1_DOC = SD1.D1_DOC                   " + cNext
	cQry += 	"		AND SF1.F1_SERIE = SD1.D1_SERIE               " + cNext
	cQry += 	"		AND SF1.F1_FORNECE = SD1.D1_FORNECE           " + cNext
	cQry += 	"		AND SF1.F1_LOJA = SD1.D1_LOJA                 " + cNext
	cQry += 	"		AND SF1.D_E_L_E_T_ = SD1.D_E_L_E_T_           " + cNext
	cQry += 	"	LEFT JOIN SA1010 SA1                              " + cNext
	cQry += 	"		ON  SA1.A1_FILIAL = '" + XFILIAL("SA1") + "'  " + cNext
	cQry += 	"		AND SA1.A1_COD = SD1.D1_FORNECE               " + cNext
	cQry += 	"		AND SA1.A1_LOJA = SD1.D1_LOJA                 " + cNext
	cQry += 	"		AND SA1.D_E_L_E_T_ = SD1.D_E_L_E_T_           " + cNext
	cQry += 	" WHERE                                               " + cNext
	cQry += 	"	SD1.D_E_L_E_T_ = ' '                              " + cNext
	cQry += 	"	AND SD1.D1_TIPO = 'D'                             " + cNext
	cQry += 	"	AND SD1.D1_FILIAL = '" + XFILIAL("SD1") + "' 	  " + cNext
	cQry += 	"	AND D1_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'" + cNext
	cQry += 	"	AND D1_CF IN (" + cIMSCFO + ")					  " + cNext
	cQry += 	" ORDER BY FORN_CGC " + cNext
	
	MemoWrite("c:\sped\dhosp_tivit.txt",cQry)
	
	cQry := ChangeQuery(cQry)
	TcQuery cQry New Alias "QRYSC5"
	
	DbSelectArea("QRYSC5")
	QRYSC5->(DbGotop())
	
	Do Case
	
	Case lChkMovimentos .AND. lChkClientes
		
			///////////////////////////////// Gera txt de produtos e vendas ////////////////////////////////////// 
			
		ntxtVend := MsfCreate( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )
			
		fWrite(ntxtVend , "H"										) // Tipo de Registro / 01 Caracter / Fixo
		fWrite(ntxtVend , AllTrim(cCodTivit)						) // Seu codigo TIVIT / 08 Caracter / Nome do Arquivo / Fixo "VENDA001"
		fWrite(ntxtVend , STRTRAN( DTOS(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da geracao do arquivo â€œddmmaaaa
		fWrite(ntxtVend , cNext										) // Pula linha
			
		While QRYSC5->(!EOF())
			
			fWrite(ntxtVend , "I"										) // Tipo de Registro / 01 Caracter / Fixo
			fWrite(ntxtVend , PADR(Mask(SM0->M0_CGC),18)				) // CNPJ / 18 Caracter / CNPJ da sua empresa
			fWrite(ntxtVend , PADR(Mask(QRYSC5->FORN_CGC),18)			) // CNPJ / 18 Caracter / CNPJ da sua Fornecedor
			fWrite(ntxtVend , cNext										) // Pula linha
			_cForn := QRYSC5->FORN_CGC
				
			While QRYSC5->(!EOF()) .AND. _cForn == QRYSC5->FORN_CGC
					
				nDev := Devolucao(QRYSC5->COD_PROD, QRYSC5->NOTA, QRYSC5->SERIE, cIMSCFO)
				
				IF !EMPTY(QRYSC5->SEGUM)
					_nQuant:= IIF(QRYSC5->TIPO == "D", "-" + PADL(CVALTOCHAR((QRYSC5->ITEN_QUANT * QRYSC5->B1_CONV) / QRYSC5->B1_EDICONV),6, "0"), PADL(CVALTOCHAR((QRYSC5->ITEN_QUANT * QRYSC5->B1_CONV) / QRYSC5->B1_EDICONV), 7, "0"))
				else
					_nQuant:= IIF(QRYSC5->TIPO == "D", "-" + PADL(CVALTOCHAR(QRYSC5->ITEN_QUANT  / QRYSC5->B1_EDICONV),6, "0"), PADL(CVALTOCHAR(QRYSC5->ITEN_QUANT  / QRYSC5->B1_EDICONV), 7, "0"))
				ENDIF
				
				fWrite(ntxtVend , "V"										) // Tipo de registro / 01 Caracter / Fixo
				fWrite(ntxtVend , PADR(Mask(QRYSC5->CGC_CLIE),18)			) // Tipo de registro / 18 Caracter / CNPJ do Cliente
				fWrite(ntxtVend , PADR(QRYSC5->NOME_CLIE,40)   				) // Tipo de registro / 40 Caracter / Razao Social do Cliente
				fWrite(ntxtVend , PADR(Mask(QRYSC5->CEP_CLIE),9)			) // Tipo de registro / 9 Caracter /  CEP do Cliente
				fWrite(ntxtVend , PADL(QRYSC5->CODMUN_CLIE, 5, "0")			) // Tipo de registro / 5 Caracter /  Codigo Municipio
				fWrite(ntxtVend , PADR(QRYSC5->COD_PROD_FABR, 13)			) // Tipo de Registro / 13 Caracter / Cod. Produto
				fWrite(ntxtVend , _nQuant)  // Tipo de Registro /  7 Caracter / Quantidade Produto
				fWrite(ntxtVend , PADL(ALLTRIM(Transform(QRYSC5->ITEN_TOTAL,"@! 999999999.99")),12,"0")	) // Tipo de Registro /  12 Caracter / Valor Total
				fWrite(ntxtVend , PADR(QRYSC5->ITEN_EMISSAO, 8)				) // Tipo de Registro /  8 Caracter / Data da Transacao de Venda
				fWrite(ntxtVend , PADL(ALLTRIM(QRYSC5->ITEN_DOC), 8, "0")	) // Tipo de Registro /  8 Caracter / Identificacao da Transacao de Venda
				fWrite(ntxtVend , PADR(QRYSC5->ITEN_LOTE, 13)				) // Tipo de Registro /  13 Caracter / Lote
				fWrite(ntxtVend , PADR(SUBSTR(QRYSC5->ITEN_VLLOTE,1,6), 6)	) // Tipo de Registro /  6 Caracter / Validade aaaamm
				fWrite(ntxtVend , PADR(SUBSTR(QRYSC5->ITEN_VLLOTE,7,2), 2)	) // Tipo de Registro /  2 Caracter / Validade dd
				fWrite(ntxtVend , cNext										) // Pula Linha
					
				QRYSC5->(DbSkip())
			EndDo
		EndDo
		fWrite(ntxtVend , "T"												) // Tipo de Registro / 01 Caracter / Fixo
	EndCase
	
	fClose(ntxtVend) // fecho o arquivo de vendas
	CpyS2T( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )
	
	QRYSC5->(dbCloseArea()) // fecha a Ã¡rea criada
	
	If Select("QRYSA1") > 0
		QRYSA1->(DbCloseArea())
	Endif
	 
	PutMv("MV_XLTIVIT",AllTrim(cLocal))
	PutMv("MV_XNTIVIT",AllTrim(cCodTivit))
	
	if MSGYESNO("Os arquivos foram gerados com sucesso!                  	                   Deseja abrir o diretorio?")
		winexec("Explorer " + AllTrim(cLocal) ) // Abre a pasta onde foram salvos os arquivos
	endif
	
	RestArea(aArea)

Return()

Static Function Mask(cCodigo)
	//12.345.678/9012.34
	//123.456.789-01
	//12345-678  
	
	cReturn := ""
	
	If Len(cCodigo) == 14
		cReturn := SUBSTR(cCodigo, 1, 2) + "."
		cReturn += SUBSTR(cCodigo, 3, 3) + "."
		cReturn += SUBSTR(cCodigo, 6, 3) + "/"
		cReturn += SUBSTR(cCodigo, 9, 4) + "-"
		cReturn += SUBSTR(cCodigo, 13, 2)
	ElseIf Len(cCodigo) == 8
		cReturn := SUBSTR(cCodigo, 1, 5) + "-"
		cReturn += SUBSTR(cCodigo, 6, 3)
	ElseIf Len(cCodigo) == 11
		cReturn := SUBSTR(cCodigo, 1, 3) + "."
		cReturn += SUBSTR(cCodigo, 4, 3) + "."
		cReturn += SUBSTR(cCodigo, 7, 3) + "-"
		cReturn += SUBSTR(cCodigo, 10, 2)
	EndIf

Return (cReturn)

Static Function Devolucao(cCodProd, cNota, cSerie, cCfop)

	Local cQuery	 := ""
	Local cPulaLinha := chr(13)+chr(10)
	
	If Select("QRYDEVOL") > 0
		QRYDEVOL->(DbCloseArea())
	EndIf
	
	cQuery := " SELECT "                                                                      +cPulaLinha
	cQuery += "  SD1.D1_DOC NOTA, "                                                           +cPulalinha
	cQuery += "  SD1.D1_SERIE SERIE, "                                                        +cPulalinha
	cQuery += "  SD1.D1_ITEM ITEM,    "                                                       +cPulalinha
	cQuery += "  SD1.D1_EMISSAO EMISSAO, "                                                    +cPulalinha
	cQuery += "  SD1.D1_QUANT QUANTIDADE "                                                    +cPulalinha
	cQuery += " FROM SD2010 SD2     "                                                         +cPulalinha
	cQuery += "  LEFT JOIN SD1010 SD1 "                                                       +cPulalinha
	cQuery += " 	 ON SD1.D1_NFORI = SD2.D2_DOC "                                           +cPulalinha
	cQuery += " 	 AND SD1.D1_SERIORI = SD2.D2_SERIE "                                      +cPulalinha
	cQuery += " 	 AND SD1.D1_ITEMORI = SD2.D2_ITEM  "                                      +cPulalinha
	cQuery += " 	 AND SD1.D_E_L_E_T_ = SD2.D_E_L_E_T_ "                                    +cPulalinha
	cQuery += " 	 AND SD1.D1_FILIAL = SD2.D2_FILIAL "                                      +cPulalinha
	cQuery += " 	 AND SD1.D1_LOJA = SD2.D2_LOJA "                                          +cPulalinha
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' ' "                                                  +cPulalinha
	cQuery += "  AND SD1.D1_TIPO = 'D' "                                                      +cPulalinha
	cQuery += "  AND D1_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'" +cPulalinha
	cQuery += "  AND D1_COD = '"+cCodProd+"'"                                                 +cPulalinha
	cQuery += "  AND D1_CF IN (" + cCfop + ")"                                                +cPulalinha
	
	cQuery := ChangeQuery(cQuery)

	TcQuery cQuery New Alias "QRYDEVOL"
	
	cReturn := QRYDEVOL->QUANTIDADE
	                                            
Return (cReturn)

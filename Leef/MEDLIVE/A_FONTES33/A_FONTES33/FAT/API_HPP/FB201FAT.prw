#Include 'Protheus.ch'
#INCLUDE "topconn.ch"
#INCLUDE "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB201FATบAutor ณTOTVS GOบ Data ณ 11/12/2013      			  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Integra็ใo com o IMS					          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function FB201FAT()

	Local oDlg
	Local oFolder
	Local oGetDataDe
	Local oGetDataAte
	Local oGetIMS
	Local oGetLocal
	Local oButnPesq
	Local oCmbFltClientes
	Local oBtnCancelar
	Local oBtnOK
	Local oBtnExcA2
	Local oBtnIncA2
	//Local oBtnExcA3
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
	Local aCmbFltClientes 	:= {"Todos que Compraram","Todos","Todos Ativos"}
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
	Private cLocal 			:= PadR(GetMv("MV_LOCAIMS"),100)
	Private dDataDe 		:= CTOD("//")
	Private dDataAte 		:= CTOD("//")
	Private cCodIMS 		:= PadR(GetMv("MV_CODIMS"),4)
	Private lChkInvNot		:= .F.
	Private lChkInvFor		:= .F.
	Private lChkInvCfo		:= .F.
	Private lChkInvCli		:= .F.
	Private oMarkFornece
	Private oMarkCFOP1
	Private oMarkCLIE1
	Private oMarkNOTA1
	Private cCmbFltClientes := "Todos que Compraram"

	// Leef.assis, Facilitador para nใo enviar errado.
	iif(cFilAnt == '0105', cCodIMS := '4292' , iif(cFilAnt == '0101' , cCodIMS := '4293',  cCodIMS := 'ERRADA'))
	if cCodIMS == 'ERRADA'
		if !(MsgYesNo("Filial nใo tem codigo de IMS para ser aplicado.", "ATENวรO"))
			RETURN
		endif
	endif
	// Leef 11/11/22

	DEFINE DIALOG oDlg TITLE " IMS " FROM 0,0 TO 407,521 PIXEL  STYLE DS_MODALFRAME
	oDlg:lEscClose := .F.
	oFolder := TFolder():New( 005, 005, aFolder, aFolder, oDlg,,,, .T., , 252,170 )
	//oFolder:aEnable(2, .F.)
	@ 007,005 Say "Data De:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,030 MSGET oGetDataDe VAR dDataDe SIZE 40,9 PIXEL OF oFolder:aDialogs[1]

	@ 007,080 Say "Data At้:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,106 MSGET oGetDataAte VAR dDataAte SIZE 40,9 PIXEL PICTURE "@E 99/99/9999" OF oFolder:aDialogs[1]

	@ 007,155 Say "C๓digo IMS:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 005,187 MSGET oGetIMS VAR cCodIMS SIZE 59,9 PIXEL OF oFolder:aDialogs[1]

	@ 022,005 Say "Local:" Size 030,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 020,030 MSGET oGetLocal VAR cLocal SIZE 180,9 PIXEL OF oFolder:aDialogs[1]

	@ 020,214 BUTTON oButnPesq PROMPT "Pesquisar" SIZE 031, 011 OF oFolder:aDialogs[1] PIXEL ACTION (cLocal := Padr(cGetFile(  , 'Local', 1, 'C:\', .F., nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY ),.T., .T. ),100),oGetLocal:Refresh())

	@ 050,005 TO 080,245 LABEL " Arquivos a serem gerados: " OF oFolder:aDialogs[1] PIXEL
	oChkMovimentos 				:= TCheckBox():New(065,010,"Movimentos",,oFolder:aDialogs[1],050,010,,,,,,,,.T.,,,)
	oChkMovimentos:bSetGet 		:= {|| lChkMovimentos }
	oChkMovimentos:bLClicked	:= {|| lChkMovimentos:=!lChkMovimentos }
	oChkMovimentos:bWhen 		:= {|| .T. }
	oChkClientes 				:= TCheckBox():New(065,060,"Clientes",,oFolder:aDialogs[1],050,010,,,,,,,,.T.,,,)
	oChkClientes:bSetGet  		:= {|| lChkClientes }
	oChkClientes:bLClicked 		:= {|| lChkClientes := !lChkClientes }
	oChkClientes:bWhen 	  		:= {|| .T. }

	oCmbFltClientes := tComboBox():New(065,100,{|u|if(PCount()>0,cCmbFltClientes:=u,cCmbFltClientes)},aCmbFltClientes,70,08,oFolder:aDialogs[1],,,,,,.T.,,,,,,,,,'cCombo')

	@ 180,005 TO 200,257 LABEL "" OF odlg PIXEL
	@ 184,080 BUTTON oBtnCancelar PROMPT "Cancelar" SIZE 050, 012 OF odlg PIXEL ACTION (ALS_FORN1->(DbCloseArea()),odlg:End())
	@ 184,135 BUTTON oBtnOK PROMPT "Ok" SIZE 050, 012 OF odlg PIXEL ACTION (MsgRun("Aguarde, gerando dados, aguarde...","",{|| FATA002O() }))  // REtorno array com o codigo do statsu[1] e o Retorno-Body(Json)

	////////////////////////////////////////// ABA2 ///////////////////////////////////////

	FATA002A("ALS_FORN1",{{"OK","C",2,0} , {"CGC","C",14,0} , {"INDUSTRIA","C",40,0} , {"SUSPENSO","C",1,0} , {"COD","C",9,0} , {"LOJA","C",4,0}},"COD")

	aMarkFornece := {;
		{ "OK"			,, ""           ,"@!"},;
		{ "CGC"			,, "CGC" 		,"@!"},;
		{ "INDUSTRIA"	,, "Ind๚stria" 	,"@!"}}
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
		{ "COD"			,, "C๓digo"		,"@!"},;
		{ "DESCRI" 		,, "Descri็ใo" 	,"@!"}}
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
		{ "COD"			,, "C๓digo"		,"@!"},;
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
		{ "EMISSAO"		,, "Emissใo"	,"@!"},;
		{ "PEDIDO" 		,, "Pedido" 	,"@!"},;
		{ "NOTA" 		,, "Nota" 		,"@!"},;
		{ "SERIE" 		,, "S้rie" 		,"@!"}}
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002AบAutor ณTOTVS GOบ Data ณ 11/12/2013       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo gen้rica para criar Alias temporแrio		          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParโmetrosณFun็ใo para criar Alias temporแrio				          บฑฑ
ฑฑบ          ณ1- Nome do Alias : "ALIAS_TESTE"							  บฑฑ
ฑฑบ          ณ2- Array Bidimensional com os campos do alias :		 	  บฑฑ
ฑฑบ          ณ{{"OK","C",2,0} , {"COD","C"	,6,0}} , onde a primeira	  บฑฑ
ฑฑบ          ณposi็ใo ้ o nome do campo, a segunda ้ o tipo, C = Caracter บฑฑ
ฑฑบ          ณN = inteiro, D = Data e L = L๓gico, a terceira ้ o tamanho  บฑฑ
ฑฑบ          ณdo campo e quarta ้ Default 0.							  บฑฑ
ฑฑบ          ณ3- Nome do campo que serแ o อndice para o alias: "COD"	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FATA002A(cAlias,aCampos,cIndice)

	//Local cQry
	Local cIndTemp	:= cIndice
	Local cAliasTemp:= cAlias
	Local _stru		:= aClone(aCampos)
	//Local lInverte	:= .F.
	//Local cMark   	:= GetMark()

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002B  บAutor  ณTOTVS GOบ Data ณ  11/12/2013   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para filtrar os fornecedores                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FATA002B()

	Local cQry		:= ""
	//Local cCnpj		:= ""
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
		{ "INDUSTRIA"	,, "Ind๚stria" 	,"@!"},;
		{ "SUSPENSO"	,, "Suspenso"  	,"@!"}}

	DEFINE DIALOG oDlgFornece TITLE " Sele็ใo de Fornecedores " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
	oDlgFornece:lEscClose := .F.
	DbSelectArea("ALS_FORN2")
	DbGotop()
	oMarkForn2 := MsSelect():New("ALS_FORN2","OK","",aMarkForn2,@lMarkForn2,@cMarkForn2,{020,005,180,257},,,oDlgFornece,,"")
	oMarkForn2:bMark := {| | }

	@ 007,005 Say "Filtro por Razใo Social:" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgFornece
	@ 005,065 MSGET oGetRzSoci VAR cRazaoSoc SIZE 150,9 PIXEL OF oDlgFornece
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgFornece PIXEL ACTION (FATA002E())

	@ 185,095 BUTTON oBtnCanc PROMPT "Cancelar" SIZE 030, 012 OF oDlgFornece PIXEL ACTION (ALS_FORN2->(DbCloseArea()),RestArea(aArea),oDlgFornece:End())
	@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgFornece PIXEL ACTION (FATA002C(),ALS_FORN2->(DbCloseArea()),oDlgFornece:End())

	ACTIVATE DIALOG oDlgFornece CENTERED

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002C  บAutor  ณTOTVS GOบ Data ณ  11/12/2013   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que preenche o filtro de Ind๚strias com os          บฑฑ
ฑฑบ          ณ fornecedores selecionados                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002D  บAutor  ณTOTVS GOบ Data ณ  11/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para excluir a linha do Mark Browse de Ind๚strias   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002E  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para pesquisar fornecedor						      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
		cQry += 	" AND SA2.A2_NOME Like '" + AllTrim(cRazaoSoc) + "%' "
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002F  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para filtrar os CFOPS		                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FATA002F()

	Local cQry		:= ""
	Local oBtnPesq
	Local oBtnCanc
	//Local oBtnOk
	Local oGetCFOP
	Local oDlgCFOP
	Local aArea	  		:= GetArea()
	Local aMarkCFOP2	:= {}
	Local lMarkCFOP2	:= .F.
	Local nX
	Local cMarkCFOP2   	:= GetMark()
	Private cCFOP	 	:= Space(40)
	Private oMarkCFOP2

	cIMSCFO := ""
	aIMSCFO := STRTOKARR(GetMv("MV_XIMSCFO"),";")

	For nX := 1 To Len(aIMSCFO)

		cIMSCFO +=  "'" + aIMSCFO[nX] + "',"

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
		{ "COD"		,, "C๓digo"		,"@!"},;
		{ "DESCRI"	,, "Descri็ใo" 	,"@!"}}

	DEFINE DIALOG oDlgCFOP TITLE " Visualiza็ใo de CFOP's " FROM 0,0 TO 407,521 PIXEL  STYLE DS_MODALFRAME
	oDlgCFOP:lEscClose := .F.
	DbSelectArea("ALS_CFOP2")
	DbGotop()
	oMarkCFOP2 := MsSelect():New("ALS_CFOP2","OK","",aMarkCFOP2,@lMarkCFOP2,@cMarkCFOP2,{020,005,180,257},,,oDlgCFOP,,"")
	oMarkCFOP2:bMark := {| | }

	@ 007,005 Say "Filtro por Razใo CFOP:" Size 070,008 COLOR CLR_BLACK PIXEL OF oDlgCFOP
	@ 005,065 MSGET oGetCFOP VAR cCFOP SIZE 150,9 PIXEL OF oDlgCFOP
	@ 005,220 BUTTON oBtnPesq PROMPT "Pesquisar" SIZE 036, 011 OF oDlgCFOP PIXEL ACTION (FATA002G())

	@ 185,095 BUTTON oBtnCanc PROMPT "Voltar" SIZE 030, 012 OF oDlgCFOP PIXEL ACTION (ALS_CFOP2->(DbCloseArea()),RestArea(aArea),oDlgCFOP:End())
	//@ 185,130 BUTTON oBtnOk PROMPT "OK" SIZE 030, 012 OF oDlgCFOP PIXEL ACTION (FATA002H(),ALS_CFOP2->(DbCloseArea()),oDlgCFOP:End())

	ACTIVATE DIALOG oDlgCFOP CENTERED

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002G  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para pesquisar a CFOP							      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002H  บAutor  ณTOTVS GOบ Data ณ  11/12/2013   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que preenche o filtro de cfops com as CFOPS         บฑฑ
ฑฑบ          ณ selecionadas				                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002I  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para filtrar os Clientes	                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	cQry += 	" AND SA1.D_E_L_E_T_<> '*' AND SA1.A1_PESSOA = 'J'"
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
		{ "COD"		,, "C๓digo"		,"@!"},;
		{ "NOME"	,, "Descri็ใo" 	,"@!"}}

	DEFINE DIALOG oDlgCliente TITLE " Sele็ใo de CFOP's " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002J  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para pesquisar o cliente						      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	cQry += 	" AND SA1.D_E_L_E_T_<> '*' AND SA1.A1_PESSOA = 'J'"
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002K  บAutor  ณTOTVS GOบ Data ณ  11/12/2013   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que preenche o filtro de clientes com os clientes   บฑฑ
ฑฑบ          ณ selecionados				                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002L  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para filtrar as Notas		                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	cQry += 	" INNER JOIN "
	cQry += 	+ RetSqlName("SA1") + " SA1 ON SA1.A1_FILIAL = '01' AND SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA = SC5.C5_LOJACLI AND SA1.D_E_L_E_T_ <> '*'"
	cQry += " WHERE "
	cQry += 	" SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' "
	cQry += 	" AND SC5.D_E_L_E_T_<> '*'"
	cQry += 	" AND SA1.A1_PESSOA = 'J'"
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
		{ "EMISSAO"	,, "Emissใo"	,"@!"},;
		{ "PEDIDO"	,, "Pedido"		,"@!"},;
		{ "NOTA"	,, "Nota" 		,"@!"},;
		{ "SERIE"	,, "S้rie" 		,"@!"}}

	DEFINE DIALOG oDlgNota TITLE " Sele็ใo de Notas " FROM 0,0 TO 407,521 PIXEL STYLE DS_MODALFRAME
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002M  บAutor  ณTOTVS GOบ Data ณ  12/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para pesquisar as notas						      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	cQry += 	" INNER JOIN "
	cQry += 	+ RetSqlName("SA1") + " SA1 ON SA1.A1_FILIAL = '01' AND SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA = SC5.C5_LOJACLI AND SA1.D_E_L_E_T_ <> '*'"
	cQry += " WHERE "
	cQry += 	" SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' "
	cQry += 	" AND SC5.D_E_L_E_T_<> '*'"
	cQry += 	" AND SA1.A1_PESSOA = 'J' "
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002N  บAutor  ณTOTVS GOบ Data ณ  11/12/2013   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que preenche o filtro de notas com as notas		  บฑฑ
ฑฑบ          ณ selecionadas				                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA002O  บAutor  ณTOTVS GOบ Data ณ  11/12/2013             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo chamada pelo botao ok na confirma็ใo da gera็ใo do  บฑฑ
ฑฑบ          ณ arquivo					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ D-Hosp                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FATA002O()


	Local aArea 	:= GetArea()
	Local cNext		:= chr(13)+chr(10)
	Local cQry 	 	:= ""
	Local cQry2	 	:= ""
	//Local ctxtProd 	:= ""
	//Local ctxtClie	:= ""
	//Local ctxtVend	:= ""
	Local nCont		:= 0
	Local nContCli  := 0
	Local nQuantN	:= 0
	Local nQuantD	:= 0
	Local ntxtProd	:= 0
	Local ntxtVend	:= 0
	Local ntxtClie	:= 0
	Local cDirDocs 	:= MsDocPath()
	Local cArqProd 	:= "P" + cCodIMS + "M" + CVALTOCHAR(STRZERO(MONTH(dDataDe),2))
	Local cArqVend 	:= "V" + cCodIMS + "M" + CVALTOCHAR(STRZERO(MONTH(dDataDe),2))
	Local cArqClie 	:= "C" + cCodIMS + "M" + CVALTOCHAR(STRZERO(MONTH(dDataDe),2))
	Local aIMSCFO   := ""
	Local cIMSCFO   := ""
	Local aCliLoja  := {}
	Local nx:=0
	/// HPP
	//Local lRet:=.F.
	//Local nAtual := 0
	//Local nTotal := 0
	private aArq:={}
	private lmsgger := .F.

	/// HPP


	aIMSCFO := STRTOKARR(GetMv("MV_XIMSCFO"),";" )

	For nX := 1 To Len(aIMSCFO)
		cIMSCFO +=  "'" + aIMSCFO[nX] + "',"
	Next nX

	cIMSCFO := SubStr(cIMSCFO, 1,Len(cIMSCFO) - 1)

	Do Case

	Case Empty(dDataDe) .OR. Empty(dDataAte) // caso nใo tenha preenchido as datas

		Alert("Informe a Data!")
		Return()

	Case Empty(AllTrim(cCodIMS))

		Alert("Informe o c๓digo IMS!")
		Return()

	Case Empty(AllTrim(cLocal))

		Alert("Informe o Local!")
		Return()

	Case !lChkMovimentos .AND. !lChkClientes

		Alert("Selecione os arquivos a serem gerados!")
		Return()

	OTHERWISE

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

		// Bruno - TRS - 20/10/2015
		cQry2 += 	" SA1.A1_LOJA LOJ_CLIE,			" + cNext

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
		cQry2 += 	" AND SA1.D_E_L_E_T_<> '*' AND SA1.A1_PESSOA = 'J' " + cNext
		if cCmbFltClientes == "Todos Ativos"
			cQry2 += 	" AND SA1.A1_MSBLQL = '2'" + cNext
		endif
		cQry2 += " ORDER BY SA1.A1_COD, SA1.A1_LOJA " + cNext

		// MemoWrite("c:\temp\query_201fat.txt",cQry2)

		cQry2 := ChangeQuery(cQry2)
		//MemoWrite("c:\temp\cQRY2_LINHA1198.txt",cQry2)
		TcQuery cQry2 New Alias "QRYSA1"

	endif

	cQry := " SELECT 				  			" + cNext
	cQry += 	" SA1.A1_COD COD_CLIE,			" + cNext

	// Bruno - TRS - 20/10/2015
	cQry += 	" SA1.A1_LOJA LOJ_CLIE,			" + cNext

	cQry += 	" SA1.A1_NOME NOME_CLIE,		" + cNext
	cQry += 	" SA1.A1_XCADAST DATA_CLI,		" + cNext
	cQry += 	" SA1.A1_NREDUZ FANT_CLIE,  	" + cNext
	cQry += 	" SA1.A1_CGC CGC_CLIE,  		" + cNext
	cQry += 	" SA1.A1_END END_CLIE,  		" + cNext
	cQry += 	" SA1.A1_CEP CEP_CLIE,  		" + cNext
	cQry += 	" SA1.A1_MUN CIDAD_CLIE,   		" + cNext
	cQry += 	" SA1.A1_EST ESTAD_CLIE,   		" + cNext
	cQry += 	" SA1.A1_TEL TELEF_CLIE,   		" + cNext
	cQry += 	" SA1.A1_FAX FAX_CLIE,   		" + cNext
	cQry += 	" SA1.A1_EMAIL EMAIL_CLIE,  	" + cNext
	cQry += 	" SA1.A1_HPAGE HPAGE_CLIE,  	" + cNext
	cQry += 	" SB1.B1_COD COD_PROD, " + cNext
	cQry += 	" SB1.B1_DATREF DATA_PROD,	  	" + cNext
	cQry += 	" SB1.B1_CODBAR CODBAR_PROD,	" + cNext
	cQry += 	" SB1.B1_MSELLOU DESC_PROD,		" + cNext
	cQry += 	" SB1.B1_MFABR FABRIC_PROD,	    " + cNext
	cQry += 	" SB1.B1_UPRC PRECO_PROD,		" + cNext
	cQry += 	" SB1.B1_POSIPI NCM_PROD,		" + cNext
	cQry += 	" SD2.D2_QUANT QUANT_VEND,   	" + cNext
	cQry += 	" SD2.D2_PICM  ICM_VEND,     	" + cNext
	cQry += 	" SD2.D2_VALICM VICM_VEND,    	" + cNext
	cQry += 	" SD2.D2_ICMSRET ICM_RET,    	" + cNext
	cQry += 	" SD2.D2_PRCVEN PRECOVENDA,     " + cNext
	cQry += 	" SC6.C6_NUM PEDIDO,   			" + cNext
	cQry += 	" '' AS CRM,       				" + cNext
	cQry += 	" SC5.C5_TIPO TIPO,   			" + cNext
	cQry += 	" SF2.F2_FILIAL FILIAL,			" + cNext
	cQry += 	" SF2.F2_DOC NOTA,				" + cNext
	cQry += 	" SF2.F2_SERIE SERIE,			" + cNext
	cQry += 	" SF2.F2_EMISSAO EMISSAO,  		" + cNext
	cQry += 	" 	 SD2.D2_SEGUM SEGUM,  		" + cNext
	cQry += 	" 	 SB1.B1_QE B1_QE,			" + cNext
	cQry += 	" 	 SB1.B1_EDICONV B1_EDICONV, " + cNext
	cQry += 	" 	 SB1.B1_EDIUM B1_EDIUM,      " + cNext
	cQry += 	" 	 'VD' TIPOVC      " + cNext
	cQry += 	" FROM " + RetSqlName("SC5") + " SC5 " + cNext
	cQry += 	" INNER JOIN " + RetSqlName("SC6") + " SC6  " + cNext
	cQry += 	" 	ON 	SC6.C6_FILIAL = '" + XFILIAL("SC6") + "' " + cNext
	cQry += 	" 	AND SC6.C6_NUM = SC5.C5_NUM        " + cNext
	cQry += 	" 	AND SC6.C6_CLI = SC5.C5_CLIENTE    " + cNext
	cQry += 	" 	AND SC6.C6_LOJA = SC5.C5_LOJACLI   " + cNext
	cQry += 	"   AND SC6.D_E_L_E_T_ = ' ' 	       " + cNext
	cQry += 	" INNER JOIN " + RetSqlName("SA1") + " SA1 	" + cNext
	cQry += 	" 	ON  SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' " + cNext
	cQry += 	" 	AND SA1.A1_COD =  SC5.C5_CLIENTE " + cNext
	cQry += 	" 	AND SA1.A1_LOJA = SC5.C5_LOJACLI " + cNext
	cQry += 	" 	AND SA1.D_E_L_E_T_ = ' ' "  + cNext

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

	cQry += 	" INNER JOIN " +	RetSqlName("SB1") + " SB1 " + cNext
	cQry += 	" 	ON  SB1.B1_FILIAL = '" + XFILIAL("SB1") + "' " + cNext
	cQry += 	" 	AND SB1.B1_COD = SC6.C6_PRODUTO " + cNext
	cQry += 	" 	AND SB1.D_E_L_E_T_ = ' ' " + cNext
	if !Empty(AllTrim(ALS_FORN1->COD))
		ALS_FORN1->(DbGoTop())
		if lChkInvFor
			cQry += " AND SB1.B1_CODFAB NOT IN ( "
		else
			cQry += " AND SB1.B1_CODFAB IN ( "
		endif
		While ALS_FORN1->(!EOF())
			cQry += " '" + ALS_FORN1->COD + "' , "
			ALS_FORN1->(DbSkip())
		EndDo
		cQry += " '" + ALS_FORN1->COD + "' ) " + cNext
	endif

	cQry += 	" INNER JOIN " + RetSqlName("SF2") + " SF2 " + cNext
	cQry += 	" ON SF2.F2_FILIAL = '" + XFILIAL("SF2") + "' " + cNext
	cQry += 	" AND SF2.F2_CLIENTE = SC5.C5_CLIENTE   " + cNext
	cQry += 	" AND SF2.F2_LOJA = SC5.C5_LOJACLI  " + cNext
	cQry += 	" AND SF2.D_E_L_E_T_ = ' ' " + cNext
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

	cQry += 	" INNER JOIN " + 	RetSqlName("SD2") + " SD2 " + cNext
	cQry += 	" 	ON  SD2.D2_FILIAL = '" + XFILIAL("SD2") + "' " + cNext
	cQry += 	" 	AND SD2.D2_DOC = SF2.F2_DOC  " + cNext
	cQry += 	" 	AND SD2.D2_SERIE = SF2.F2_SERIE " + cNext
	cQry += 	" 	AND SD2.D2_CLIENTE = SF2.F2_CLIENTE  " + cNext
	cQry += 	" 	AND SD2.D2_LOJA = SF2.F2_LOJA " + cNext
	cQry += 	" 	AND SD2.D2_PEDIDO = SC5.C5_NUM" + cNext
	cQry += 	" 	AND SD2.D2_COD = SC6.C6_PRODUTO" + cNext
	cQry += 	" 	AND SD2.D2_ITEMPV = SC6.C6_ITEM" + cNext
	cQry += 	" 	AND SD2.D_E_L_E_T_ = SF2.D_E_L_E_T_ " + cNext
	cQry +=  	" 	AND SD2.D2_CF IN (" + cIMSCFO + ")" + cNext

	cQry += " WHERE " + cNext
	cQry += 	" SC5.C5_FILIAL = '" + XFILIAL("SC5") + "' " + cNext
	cQry += 	" AND SB1.B1_XIMS = '1'" + cNext
	cQry += 	" AND SC5.D_E_L_E_T_ = ' '" + cNext
	cQry += 	" AND SA1.A1_PESSOA = 'J'" + cNext
	cQry += 	" AND SF2.F2_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'" + cNext

	cQry += 	" UNION ALL                                             " + cNext

	cQry += 	"  SELECT                                           " + cNext

	cQry += 	"  A1_COD AS COD_CLIE,			                    " + cNext

	// Bruno - TRS - 20/10/2015
	cQry += 	"  A1_LOJA AS LOJ_CLIE,								" + cNext

	cQry += 	"  A1_NOME AS NOME_CLIE,		                    " + cNext
	cQry += 	"  SA1.A1_XCADAST AS DATA_CLI,		                " + cNext
	cQry += 	"  A1_NREDUZ AS FANT_CLIE,  	                    " + cNext
	cQry += 	"  A1_CGC AS CGC_CLIE,  		                    " + cNext
	cQry += 	"  A1_END AS END_CLIE,  		                    " + cNext
	cQry += 	"  A1_CEP AS CEP_CLIE,  		                    " + cNext
	cQry += 	"  A1_MUN AS CIDAD_CLIE,   		                    " + cNext
	cQry += 	"  A1_EST AS ESTAD_CLIE,   		                    " + cNext
	cQry += 	"  A1_TEL AS TELEF_CLIE,   		                    " + cNext
	cQry += 	"  A1_FAX AS FAX_CLIE,   		                    " + cNext
	cQry += 	"  A1_EMAIL AS EMAIL_CLIE,  	                    " + cNext
	cQry += 	"  SA1.A1_HPAGE AS HPAGE_CLIE,  	                " + cNext
	cQry += 	"  B1_COD COD_PROD,      " + cNext
	cQry += 	"  B1_DATREF DATA_PROD,	  	                        " + cNext
	cQry += 	"  B1_CODBAR CODBAR_PROD,	                        " + cNext
	cQry += 	"  B1_MSELLOU DESC_PROD,		                    " + cNext
	cQry += 	"  B1_MFABR FABRIC_PROD,	                        " + cNext
	cQry += 	"  B1_UPRC PRECO_PROD,		                        " + cNext
	cQry += 	"  B1_POSIPI NCM_PROD,		                        " + cNext
	cQry += 	"  D1_QUANT QUANT_VEND,   	                        " + cNext
	cQry += 	"  D1_PICM  ICM_VEND,     	" + cNext
	cQry += 	"  D1_VALICM VICM_VEND,    	" + cNext
	cQry += 	"  D1_ICMSRET ICM_RET,    	" + cNext
	cQry += 	"  D1_VUNIT PRECOVENDA,     " + cNext
	cQry += 	"  '' AS PEDIDO,   			                        " + cNext
	cQry += 	"  '' AS CRM,       	                            " + cNext
	cQry += 	"  D1_TIPO TIPO,   			                        " + cNext
	cQry += 	"  F1_FILIAL FILIAL,				" + cNext
	cQry += 	"  F1_DOC NOTA,				                        " + cNext
	cQry += 	"  F1_SERIE SERIE,			                        " + cNext
	cQry += 	"  F1_EMISSAO EMISSAO,  		                  " + cNext
	cQry += 	" 	 SD1.D1_UM SEGUM, 						  	  " + cNext
	cQry += 	" 	 SB1.B1_QE B1_QE,							  " + cNext
	cQry += 	" 	 SB1.B1_EDICONV B1_EDICONV,  		              " + cNext
	cQry += 	" 	 SB1.B1_EDIUM B1_EDIUM,  		              " + cNext
	cQry += 	" 	 'CP' TIPOVC      " + cNext
	cQry += 	"                                                   " + cNext
	cQry += 	"  FROM SD1010 SD1                                  " + cNext
	cQry += 	" 	INNER JOIN SB1010 SB1                           " + cNext
	cQry += 	"  		ON SB1.B1_FILIAL = '" + XFILIAL("SB1") + "'" + cNext
	cQry += 	"  		AND SD1.D1_COD = SB1.B1_COD                 " + cNext
	cQry += 	"  		AND SB1.D_E_L_E_T_  = ''			        " + cNext
	cQry += 	" 	INNER JOIN SF1010 SF1                           " + cNext
	cQry += 	"		ON  SF1.F1_FILIAL = '" + XFILIAL("SD1") + "'" + cNext
	cQry += 	" 		AND SF1.F1_DOC = SD1.D1_DOC                 " + cNext
	cQry += 	" 		AND SF1.F1_SERIE = SD1.D1_SERIE             " + cNext
	cQry += 	" 		AND SF1.F1_FORNECE = SD1.D1_FORNECE         " + cNext
	cQry += 	" 		AND SF1.F1_LOJA = SD1.D1_LOJA               " + cNext
	cQry += 	" 		AND SF1.D_E_L_E_T_ = SD1.D_E_L_E_T_         " + cNext
	cQry += 	" 	LEFT JOIN SA1010 SA1                            " + cNext
	cQry += 	" 		ON  SA1.A1_FILIAL =  '" + XFILIAL("SA1") + "'" + cNext
	cQry += 	" 		AND SA1.A1_COD = SD1.D1_FORNECE             " + cNext
	cQry += 	" 		AND SA1.A1_LOJA = SD1.D1_LOJA               " + cNext
	cQry += 	" 		AND SA1.D_E_L_E_T_ = SD1.D_E_L_E_T_         " + cNext
	cQry += 	"  WHERE 											" + cNext
	cQry += 	"	SD1.D_E_L_E_T_ = ' '                       		" + cNext
	cQry += 	"   AND SD1.D1_TIPO = 'D'                           " + cNext
	cQry += 	"   AND SD1.D1_FILIAL = '" + XFILIAL("SD1") + "' 	" + cNext
	cQry += 	"   AND SB1.B1_XIMS = '1'                           " + cNext  //vai para IMS?
	cQry += 	"   AND SA1.A1_PESSOA = 'J'" + cNext
	cQry += 	"   AND D1_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'" + cNext
	//cQry += 	"   AND D1_CF IN (" + cIMSCFO + ")					" + cNext

	//alert("c:\sped\dhosp_ims.txt")
	MemoWrite("c:\TEMP\IQVIA.txt",cQry)
	cQry := ChangeQuery(cQry)
	MemoWrite("c:\temp\cQRY_QRYSC5_UNION_1393.txt",cQry)
	TcQuery cQry New Alias "QRYSC5"

	Do Case

	Case lChkMovimentos .AND. lChkClientes

		///////////////////////////////// Gera txt de produtos e vendas //////////////////////////////////////

		ntxtProd := MsfCreate( cDirDocs + "\" + UPPER(cArqProd) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )
		ntxtVend := MsfCreate( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )
		ntxtClie := MsfCreate( cDirDocs + "\" + UPPER(cArqClie) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )

		fWrite(ntxtProd , "7"										) // Tipo de Registro / 01 Caracter / Fixo “7” (Default = Padrใo)
		fWrite(ntxtProd , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtProd , AllTrim(cCodIMS)							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtProd , PADR(SM0->M0_NOMECOM,30)					) // Razใo social / 30 Caracter / Razใo social da sua empresa
		fWrite(ntxtProd , SM0->M0_CGC								) // CNPJ / 14 Caracter / CNPJ da sua empresa
		fWrite(ntxtProd , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtProd , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtProd , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtProd , "1" 										) // Fixo / 01 Caracter / Fixo “1” (N๚mero um) (Default = Padrใo)
		fWrite(ntxtProd , SPACE(118)								) // Filler / 118 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtProd , "imsbrpro7"								) // Controle interno IMS / 09 Caracter / Fixo “imsbrpro7” (Default = Padrใo)
		fWrite(ntxtProd , cNext										) // Pula linha

		fWrite(ntxtVend , "4"										) // Tipo de Registro / 01 caracter / Fixo “4” (Default = Padrใo)
		fWrite(ntxtVend , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtVend , AllTrim(cCodIMS) 							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtVend , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtVend , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtVend , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtVend , "D" 										) // FLAG periodicidade / 01 caracter / D – Diแrio (Default = Padrใo)
		fWrite(ntxtVend , SPACE(3) 									) // Filler / 03 caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtVend , "imsbrven4" 								) // Controle interno IMS 09 caracter Fixo “imsbrven4” (Default = Padrใo)
		fWrite(ntxtVend , cNext 									) // Pula Linha

		/////////////////////////////////   Gera txt de clientes   //////////////////////////////////////

		fWrite(ntxtClie , "1"										) // Tipo de registro / 01 Caracter / Fixo “1” (Default = Padrใo)
		fWrite(ntxtClie , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtClie , AllTrim(cCodIMS)							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtClie , PADR(SM0->M0_NOMECOM,30)					) // Razใo social / 30 Caracter / Razใo social da sua empresa
		fWrite(ntxtClie , SM0->M0_CGC								) // CNPJ / 14 Caracter / CNPJ da sua empresa
		fWrite(ntxtClie , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtClie , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtClie , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtClie , "1"										) // Fixo / 01 Caracter / Fixo “1” (N๚mero um) (Default = Padrใo)
		fWrite(ntxtClie , SPACE(100)								) // Filler / 100 Caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtClie , SPACE(171)								) // Filler / 171 Caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtClie , "imsbrcli1"								) // Controle interno IMS / 09 Caracter / Fixo “imsbrcli1” (Default = Padrใo)
		fWrite(ntxtClie , cNext										) // Pula Linha

		if cCmbFltClientes == "Todos que Compraram"

			While QRYSC5->(!EOF())

				_cQuant:= (QRYSC5->QUANT_VEND  / QRYSC5->B1_QE)
				_cQuant:= iif(_cQuant <= 0 , 1 , _cQuant)


				fWrite(ntxtProd, "8"+" "+"0"+PadL(ALLTRIM(QRYSC5->COD_PROD),13,"0")+"0"+PADR(ALLTRIM(QRYSC5->CODBAR_PROD),13)+"1"+PADR(QRYSC5->DESC_PROD,70)+SPACE(8)+PADR(QRYSC5->FABRIC_PROD,40)+STRZERO(QRYSC5->PRECO_PROD,9)+SPACE(20)+PADR(QRYSC5->NCM_PROD,15)+STRTRAN( DTOC(STOD(QRYSC5->DATA_PROD)) ,"/" ,  , 1 ,  )+"P")
				// fWrite(ntxtProd, "8"+" "+"0"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_PROD)),13))+"0"+PADR(ALLTRIM(QRYSC5->CODBAR_PROD),13)+"1"+PADR(QRYSC5->DESC_PROD,70)+SPACE(8)+PADR(QRYSC5->FABRIC_PROD,40)+STRZERO(QRYSC5->PRECO_PROD,9)+SPACE(20)+PADR(QRYSC5->NCM_PROD,15)+STRTRAN( DTOC(STOD(QRYSC5->DATA_PROD)) ,"/" ,  , 1 ,  )+"P")
				fWrite(ntxtProd , cNext														) // Pula Linha

				// Bruno - TRS - Adicionado campo LOJ_CLIE para evitar duplicidade de clientes
				//fWrite(ntxtVend ,"5"+CVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+"1"+"0"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_PROD)),13))+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cQuant,8))+"V")
				fWrite(ntxtVend ,"5"+cVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)+ALLTRIM(QRYSC5->LOJ_CLIE)),14))+"1"+"0"+PadL(ALLTRIM(QRYSC5->COD_PROD),13,"0")+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cQuant,8))+"V")
				fWrite(ntxtVend , cNext														) // Pula Linha


				If aScan(aCliLoja, QRYSC5->COD_CLIE + QRYSC5->LOJ_CLIE ) == 0
					//fWrite(ntxtClie , "2"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+iif(!EMPTY(QRYSC5->CRM), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CRM)),14)), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CGC_CLIE)),14)))+iif(!EMPTY(QRYSC5->CRM), "3", iif(Len(ALLTRIM(QRYSC5->CGC_CLIE)) == 14,"1","2"))+PADR(QRYSC5->FANT_CLIE,40)+PADR(QRYSC5->NOME_CLIE,40)+"1"+PADR(QRYSC5->END_CLIE,70)+Space(20)+QRYSC5->CEP_CLIE+PADR(QRYSC5->CIDAD_CLIE,30)+QRYSC5->ESTAD_CLIE+PADR(QRYSC5->TELEF_CLIE,20)+PADR(QRYSC5->FAX_CLIE,20)+STRTRAN( DTOC(STOD(QRYSC5->DATA_CLI)) ,"/" ,  , 1 ,  )+PADR(alltrim(QRYSC5->EMAIL_CLIE),35)+SUBSTR(QRYSC5->HPAGE_CLIE,1,25)+Space(5)+"C")
					fWrite(ntxtClie , "2"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)+ ALLTRIM(QRYSC5->LOJ_CLIE)),14))+iif(!EMPTY(QRYSC5->CRM), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CRM)),14)), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CGC_CLIE)),14)))+iif(!EMPTY(QRYSC5->CRM), "3", iif(Len(ALLTRIM(QRYSC5->CGC_CLIE)) == 14,"1","2"))+PADR(QRYSC5->FANT_CLIE,40)+PADR(QRYSC5->NOME_CLIE,40)+"1"+PADR(QRYSC5->END_CLIE,70)+Space(20)+QRYSC5->CEP_CLIE+PADR(QRYSC5->CIDAD_CLIE,30)+QRYSC5->ESTAD_CLIE+PADR(QRYSC5->TELEF_CLIE,20)+PADR(QRYSC5->FAX_CLIE,20)+STRTRAN( DTOC(STOD(QRYSC5->DATA_CLI)) ,"/" ,  , 1 ,  )+PADR(alltrim(QRYSC5->EMAIL_CLIE),35)+SUBSTR(QRYSC5->HPAGE_CLIE,1,25)+Space(5)+"C")
					fWrite(ntxtClie , cNext														) // Pula Linha
					AADD(aCliLoja, QRYSC5->COD_CLIE + QRYSC5->LOJ_CLIE)
				EndIf
				if QRYSC5->TIPO == "N"
					// if alltrim(QRYSC5->COD_PROD) == '12103' .or. alltrim(QRYSC5->COD_PROD) == '12121'
					//    MsgInfo('NO CLI - Produto :' + alltrim(QRYSC5->COD_PROD)+ CRLF  + 'Qtd-> ' + alltrim(CValToChar(_cQuant)) + CRLF + "Qtd b1_QE: "+ CValToChar((QRYSC5->B1_QE)), 'Itens : 12103 e 12121')
					// endif
					HPPARQ('CLI',_cQuant)
				endif
				nCont++
				iif (QRYSC5->TIPO == "N" , nQuantN := nQuantN + _cQuant , nQuantD := nQuantD + _cQuant)
				QRYSC5->(DbSkip())
			EndDo

		else

			While QRYSC5->(!EOF())

				_cQuant:= (QRYSC5->QUANT_VEND  / QRYSC5->B1_QE)
				_cQuant:= iif(_cQuant <= 0 , _cQuant, 1)

				fWrite(ntxtProd , "8"												   		) // Tipo de Registro / 01 Caracter / Fixo “8” (Default = Padrใo)
				fWrite(ntxtProd , " "														) // Embalagem / 01 Caracter / “X” para embalagem fragmentada
				fWrite(ntxtProd , "0"														) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
				fWrite(ntxtProd , PadL(ALLTRIM(QRYSC5->COD_PROD),13,"0")) // C๓digo do produto / 13 Caracter / completar com zeros เ esquerda
				// fWrite(ntxtProd , CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_PROD)),13))	) // C๓digo do produto / 13 Caracter / completar com zeros เ esquerda
				fWrite(ntxtProd , "0"														) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
				fWrite(ntxtProd , PADL(ALLTRIM(QRYSC5->CODBAR_PROD),13)						) // C๓digo de barras / 13 Caracter / C๓digo de barras (obrigat๓rio)
				fWrite(ntxtProd , "1"														) // Flag / 01 Caracter / 1 – C๓digo EAN (padrใo embalagem), 2 – c๓digo de barras (outros)
				fWrite(ntxtProd , PADR(QRYSC5->DESC_PROD,70)								) // Nome do produto / 70 Caracter / Descri็ใo completa do produto
				fWrite(ntxtProd , SPACE(8)													) // Filler / 8 Caracter / Espa็os (Default = Padrใo)
				fWrite(ntxtProd , PADR(QRYSC5->FABRIC_PROD,40)								) // Fabricante 40 Caracter Nome do laborat๓rio fabricante
				fWrite(ntxtProd , STRZERO(QRYSC5->PRECO_PROD,9)								) // Pre็o fแbrica / 09 Caracter / Excluir vํrgula. Ex: R$1,20 = 00000120 (preencher com zeros เ esquerda)
				fWrite(ntxtProd , SPACE(20)													) // Tipo de produto / 20 Caracter / Caso tenha classifica็ใo interna colocar ex; “Perfumaria,Farmac๊utica”
				fWrite(ntxtProd , PADR(QRYSC5->NCM_PROD,15)									) // Classifica็ใo fiscal / 15 Caracter / C๓digo de classifica็ใo fiscal / Desconto
				fWrite(ntxtProd , STRTRAN( DTOC(STOD(QRYSC5->DATA_PROD)) ,"/" ,  , 1 ,  )	) // Data do cadastro / 08 Caracter / Data do cadastro deste produto “ddmmaaaa”
				fWrite(ntxtProd , "P"														) // Controle Interno IMS / 01 Caracter / Fixo “P” (Default = Padrใo)
				fWrite(ntxtProd , cNext														) // Pula Linha

				fWrite(ntxtVend ,"5"+CVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+"1"+"0"+PadL(ALLTRIM(QRYSC5->COD_PROD),13,0)+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cQuant,8))+"V")
				// fWrite(ntxtVend ,"5"+CVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+"1"+"0"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_PROD)),13))+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cQuant,8))+"V")
				fWrite(ntxtVend , cNext	)

				nCont++

				iif (QRYSC5->TIPO == "N" , nQuantN := nQuantN + _cQuant , nQuantD := nQuantD + _cQuant)
				QRYSC5->(DbSkip())

			EndDo

			While QRYSA1->(!EOF())

				fWrite(ntxtClie , "2"																						) // Tipo de Registro / 01 Caracter / Fixo “2” (Default = Padrใo)
				// Bruno - TRS - Adicionado campo LOJ_CLIE para evitar duplicidade de clientes
				fWrite(ntxtClie , CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSA1->COD_CLIE)+ ALLTRIM(QRYSA1->LOJ_CLIE)),14))  		) // C๓digo cliente / 14 caracter / C๓digo do cliente (completar com zeros เ esquerda).
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CRM)),14)), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CGC_CLIE)),14)) )) // CNPJ/CPF/CRM/RG / 14 Caracter / Identifica็ใo oficial (completar com zeros เ esquerda)
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), "3", iif(Len(ALLTRIM(QRYSC5->CGC_CLIE)) == 14,"1","2"))	        ) // Flag / 01 Caracter / 1– CNPJ , 2– CPF, 3-CRM
				fWrite(ntxtClie , PADR(QRYSA1->FANT_CLIE,40)																) // Nome fantasia / 40 Caracter / Nome fantasia do estabelecimento
				fWrite(ntxtClie , PADR(QRYSA1->NOME_CLIE,40)																) // Razใo social / 40 Caracter / Razใo social do estabelecimento
				fWrite(ntxtClie , "1"																						) // Flag endere็o / 01 Caracter / Fixo “1” (Default = Padrใo)
				fWrite(ntxtClie , PADR(QRYSA1->END_CLIE,70)																	) // Endere็o 70 Caracter Endere็o completo (ex: Avenida Juแrez, 255)
				fWrite(ntxtClie , Space(20)																					) // Complemento / 20 Caracter / Dados complementares do endere็o
				fWrite(ntxtClie , QRYSA1->CEP_CLIE 																			) // CEP / 08 Caracter / CEP
				fWrite(ntxtClie , PADR(QRYSA1->CIDAD_CLIE,30)																) // Cidade / 30 Caracter / CIDADE
				fWrite(ntxtClie , QRYSA1->ESTAD_CLIE																		) // Estado / 02 Caracter / UF
				fWrite(ntxtClie , PADR(QRYSA1->TELEF_CLIE,20)																) // Telefone / 20 Caracter / Telefone
				fWrite(ntxtClie , PADR(QRYSA1->FAX_CLIE,20)																	) // Fax / 20 Caracter / Fax
				fWrite(ntxtClie , STRTRAN( DTOC(STOD(QRYSA1->DATA_CLI)) ,"/" ,  , 1 ,  )									) // Data cadastro / 08 Caracter / Data do cadastro do cliente “ddmmaaaa” ou altera็ใo
				fWrite(ntxtClie , PADR(alltrim(QRYSA1->EMAIL_CLIE),35)																) // e-mail / 35 Caracter / Endere็o e-mail
				fWrite(ntxtClie , SUBSTR(QRYSA1->HPAGE_CLIE,1,25)															) // URL / 25 Caracter / Endere็o da web
				fWrite(ntxtClie , Space(5)																					) // Filler / 05 Caracter / Espa็os (Default = Padrใo)
				fWrite(ntxtClie , "C"																						) // Controle interno IMS / 01 Caracter / Fixo “C” (Default = Padrใo)
				fWrite(ntxtClie , cNext																						) // Pula Linha

				nContCli++
				QRYSA1->(DbSkip())

			EndDo

		endif

		fWrite(ntxtProd , "9"									) // Tipo de Registro / 01 Caracter / Fixo “9” (Default = Padrใo)
		fWrite(ntxtProd , "0"									) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtProd , AllTrim(cCodIMS)						) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtProd , CVALTOCHAR(STRZERO(nCont+2,8))		) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtProd , SPACE(179)							) // Filler / 179 caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtProd , "imsbrpro9"							) // Controle interno IMS / 09 caracter / Fixo “imsbrpro9” (Default = Padrใo)

		fWrite(ntxtVend , "6"									) // Tipo de Registro / 01 caracter / Fixo “6” (Default = Padrใo)
		fWrite(ntxtVend , "0"									) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtVend , AllTrim(cCodIMS)						) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nCont+2,8))		) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nQuantN,10))		) // Total unidades / 10 caracter / Soma do campo quantidades
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nQuantD,10))		) // Total de Unidades devolu็๕es / 10 caracter / Soma do campo quantidades com Flag de venda “D”.
		fWrite(ntxtVend , "imsbrven6"							) // Controle interno IMS / 09 caracter / Fixo “imsbrven6” (Default = Padrใo)

		fWrite(ntxtClie , "3"									) // Tipo de Registro / 01 Caracter / Fixo “3” (Default = Padrใo)
		fWrite(ntxtClie , "0"									) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtClie , AllTrim(cCodIMS)						) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtClie , CVALTOCHAR(STRZERO(nCont+2,8))		) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtClie , SPACE(200)							) // Filler / 200 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtClie , SPACE(132)							) // Filler / 132 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtClie , "imsbrcli3"							) // Controle interno IMS / 09 Caracter / Fixo “imsbrcli3” (Default = Padrใo)

		fClose(ntxtProd) // fecho o arquivo de produtos
		CpyS2T( cDirDocs + "\" + UPPER(cArqProd) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

		fClose(ntxtVend) // fecho o arquivo de vendas
		CpyS2T( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

		fClose(ntxtClie) // fecho o arquivo de clientes
		CpyS2T( cDirDocs + "\" + UPPER(cArqClie) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

	Case lChkMovimentos

		///////////////////////////////// Gera txt de produtos e vendas //////////////////////////////////////

		ntxtProd := MsfCreate( cDirDocs + "\" + UPPER(cArqProd) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )
		ntxtVend := MsfCreate( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )

		fWrite(ntxtProd , "7"										) // Tipo de Registro / 01 Caracter / Fixo “7” (Default = Padrใo)
		fWrite(ntxtProd , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtProd , AllTrim(cCodIMS)							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtProd , PADR(SM0->M0_NOMECOM,30)					) // Razใo social / 30 Caracter / Razใo social da sua empresa
		fWrite(ntxtProd , SM0->M0_CGC								) // CNPJ / 14 Caracter / CNPJ da sua empresa
		fWrite(ntxtProd , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtProd , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtProd , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtProd , "1"										) // Fixo / 01 Caracter / Fixo “1” (N๚mero um) (Default = Padrใo)
		fWrite(ntxtProd , SPACE(118)								) // Filler / 118 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtProd , "imsbrpro7"								) // Controle interno IMS / 09 Caracter / Fixo “imsbrpro7” (Default = Padrใo)
		fWrite(ntxtProd , cNext										) // Pula Linha

		fWrite(ntxtVend , "4"										) // Tipo de Registro / 01 caracter / Fixo “4” (Default = Padrใo)
		fWrite(ntxtVend , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtVend , AllTrim(cCodIMS)							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtVend , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtVend , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtVend , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtVend , "D"										) // FLAG periodicidade / 01 caracter / D – Diแrio (Default = Padrใo)
		fWrite(ntxtVend , SPACE(3)									) // Filler / 03 caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtVend , "imsbrven4"								) // Controle interno IMS 09 caracter Fixo “imsbrven4” (Default = Padrใo)
		fWrite(ntxtVend , cNext										) // Pula Linha

		While QRYSC5->(!EOF())
			IF QRYSC5->SEGUM == QRYSC5->B1_EDIUM
				_cQuant:= ((QRYSC5->QUANT_VEND * QRYSC5->B1_QE) / QRYSC5->B1_QE)
			else
				_cQuant:= (QRYSC5->QUANT_VEND  / QRYSC5->B1_QE)
			ENDIF
			_cQuant:= iif(_cQuant <= 0 ,  1, _cQuant)


			fWrite(ntxtProd , "8"														) // Tipo de Registro / 01 Caracter / Fixo “8” (Default = Padrใo)
			fWrite(ntxtProd , " "														) // Embalagem / 01 Caracter / “X” para embalagem fragmentada
			fWrite(ntxtProd , "0"														) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
			fWrite(ntxtProd , PADL(AllTRIM(QRYSC5->COD_PROD),13, "0")	) 						// C๓digo do produto / 13 Caracter / completar com zeros เ esquerda
			//fWrite(ntxtProd , PADL(RTRIM(QRYSC5->COD_PROD),13, "0")	) 						// C๓digo do produto / 13 Caracter / completar com zeros เ esquerda
			fWrite(ntxtProd , "0"														) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
			fWrite(ntxtProd , PADR(ALLTRIM(QRYSC5->CODBAR_PROD),13)			 			) // C๓digo de barras / 13 Caracter / C๓digo de barras (obrigat๓rio)
			fWrite(ntxtProd , "1"														) // Flag / 01 Caracter / 1 – C๓digo EAN (padrใo embalagem), 2 – c๓digo de barras (outros)
			fWrite(ntxtProd , PADR(QRYSC5->DESC_PROD,70)								) // Nome do produto / 70 Caracter / Descri็ใo completa do produto
			fWrite(ntxtProd , SPACE(8)													) // Filler / 8 Caracter / Espa็os (Default = Padrใo)
			fWrite(ntxtProd , PADR(QRYSC5->FABRIC_PROD,40)								) // Fabricante 40 Caracter Nome do laborat๓rio fabricante
			fWrite(ntxtProd , STRZERO(QRYSC5->PRECO_PROD,9)								) // Pre็o fแbrica / 09 Caracter / Excluir vํrgula. Ex: R$1,20 = 00000120 (preencher com zeros เ esquerda)
			fWrite(ntxtProd , SPACE(20)													) // Tipo de produto / 20 Caracter / Caso tenha classifica็ใo interna colocar ex; “Perfumaria,Farmac๊utica”
			fWrite(ntxtProd , PADR(QRYSC5->NCM_PROD,15)									) // Classifica็ใo fiscal / 15 Caracter / C๓digo de classifica็ใo fiscal / Desconto
			fWrite(ntxtProd , STRTRAN( DTOC(STOD(QRYSC5->DATA_PROD)) ,"/" ,  , 1 ,  )	) // Data do cadastro / 08 Caracter / Data do cadastro deste produto “ddmmaaaa”
			fWrite(ntxtProd , "P"														) // Controle Interno IMS / 01 Caracter / Fixo “P” (Default = Padrใo)
			fWrite(ntxtProd , cNext														) // Pula Linha

			fWrite(ntxtVend ,"5"+CVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+"1"+"0"+PadL(ALLTRIM(QRYSC5->COD_PROD),13)+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cquant,8))+"V")
			// fWrite(ntxtVend ,"5"+CVALTOCHAR(SUBSTR(QRYSC5->EMISSAO,7,2)) +CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE)),14))+"1"+"0"+CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_PROD)),13))+"1"+IIF(QRYSC5->TIPO $ 'N,D',QRYSC5->TIPO," ")+CVALTOCHAR(STRZERO(_cquant,8))+"V")
			fWrite(ntxtVend , cNext	)

			nCont++
			//nQuantN := nQuantN + QRYSC5->QUANT_VEND
			iif (QRYSC5->TIPO == "N" , nQuantN := nQuantN + _cquant , nQuantD := nQuantD + _cquant)
			if QRYSC5->TIPO == "N"
				if alltrim(QRYSC5->COD_PROD) == '12103' .or. alltrim(QRYSC5->COD_PROD) == '12121'
//					MsgInfo('NO MOV  - Produto :' + alltrim(QRYSC5->COD_PROD)+ CRLF  + 'Qtd-> ' + alltrim(CValToChar(_cQuant)) + CRLF + "Qtd b1_QE: "+ CValToChar((QRYSC5->B1_QE)), 'Itens : 12103 e 12121')
				endif
				HPPARQ('MOV',_cQuant)
			endif
			QRYSC5->(DbSkip())

		EndDo

		fWrite(ntxtProd , "9"								) // Tipo de Registro / 01 Caracter / Fixo “9” (Default = Padrใo)
		fWrite(ntxtProd , "0"								) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtProd , AllTrim(cCodIMS)					) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtProd , CVALTOCHAR(STRZERO(nCont+2,8))	) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtProd , SPACE(179)						) // Filler / 179 caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtProd , "imsbrpro9"						) // Controle interno IMS / 09 caracter / Fixo “imsbrpro9” (Default = Padrใo)

		fWrite(ntxtVend , "6"								) // Tipo de Registro / 01 caracter / Fixo “6” (Default = Padrใo)
		fWrite(ntxtVend , "0"								) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtVend , AllTrim(cCodIMS)					) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nCont+2,8))	) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nQuantN,10))	) // Total unidades / 10 caracter / Soma do campo quantidades
		fWrite(ntxtVend , CVALTOCHAR(STRZERO(nQuantD,10))	) // Total de Unidades devolu็๕es / 10 caracter / Soma do campo quantidades com Flag de venda “D”.
		fWrite(ntxtVend , "imsbrven6"						) // Controle interno IMS / 09 caracter / Fixo “imsbrven6” (Default = Padrใo)

		fClose(ntxtProd) // fecho o arquivo de produtos
		CpyS2T( cDirDocs + "\" + UPPER(cArqProd) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

		fClose(ntxtVend) // fecho o arquivo de vendas
		CpyS2T( cDirDocs + "\" + UPPER(cArqVend) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

	Case lChkClientes

		/////////////////////////////////   Gera txt de clientes   //////////////////////////////////////

		ntxtClie := MsfCreate( cDirDocs + "\" + UPPER(cArqClie) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)),0 )

		fWrite(ntxtClie , "1"										) // Tipo de registro / 01 Caracter / Fixo “1” (Default = Padrใo)
		fWrite(ntxtClie , "0"										) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtClie , AllTrim(cCodIMS)							) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtClie , PADR(SM0->M0_NOMECOM,30)					) // Razใo social / 30 Caracter / Razใo social da sua empresa
		fWrite(ntxtClie , SM0->M0_CGC								) // CNPJ / 14 Caracter / CNPJ da sua empresa
		fWrite(ntxtClie , STRTRAN( DTOC(dDataDe) ,"/" ,  , 1 ,  )	) // Data inicial / 08 Caracter / Data inicial desta informa็ใo “ddmmaaaa”
		fWrite(ntxtClie , STRTRAN( DTOC(dDataAte) ,"/" ,  , 1 ,  )	) // Data final / 08 Caracter / Data final desta informa็ใo “ddmmaaaa”
		fWrite(ntxtClie , STRTRAN( DTOC(DATE()) ,"/" ,  , 1 ,  )	) // Data do arquivo / 08 Caracter / Data da gera็ใo do arquivo “ddmmaaaa
		fWrite(ntxtClie , "1"										) // Fixo / 01 Caracter / Fixo “1” (N๚mero um) (Default = Padrใo)
		fWrite(ntxtClie , SPACE(100)								) // Filler / 100 Caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtClie , SPACE(171)								) // Filler / 171 Caracter / Espa็os (Default = Padrใo)
		fWrite(ntxtClie , "imsbrcli1"								) // Controle interno IMS / 09 Caracter / Fixo “imsbrcli1” (Default = Padrใo)
		fWrite(ntxtClie , cNext										) // Pula Linha

		if cCmbFltClientes == "Todos que Compraram"

			While QRYSC5->(!EOF())

				fWrite(ntxtClie , "2"																						) // Tipo de Registro / 01 Caracter / Fixo “2” (Default = Padrใo)
				// Bruno - TRS - Adicionado campo LOJ_CLIE para evitar duplicidade de clientes
				fWrite(ntxtClie , CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->COD_CLIE) + ALLTRIM(QRYSC5->LOJ_CLIE)),14))									) // C๓digo cliente / 14 caracter / C๓digo do cliente (completar com zeros เ esquerda).
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CRM)),14)), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CGC_CLIE)),14)) )) // CNPJ/CPF/CRM/RG / 14 Caracter / Identifica็ใo oficial (completar com zeros เ esquerda)
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), "3", iif(Len(ALLTRIM(QRYSC5->CGC_CLIE)) == 14,"1","2"))	        ) // Flag / 01 Caracter / 1– CNPJ , 2– CPF, 3-CRM
				fWrite(ntxtClie , PADR(QRYSC5->FANT_CLIE,40)																) // Nome fantasia / 40 Caracter / Nome fantasia do estabelecimento
				fWrite(ntxtClie , PADR(QRYSC5->NOME_CLIE,40)																) // Razใo social / 40 Caracter / Razใo social do estabelecimento
				fWrite(ntxtClie , "1"																						) // Flag endere็o / 01 Caracter / Fixo “1” (Default = Padrใo)
				fWrite(ntxtClie , PADR(QRYSC5->END_CLIE,70)																	) // Endere็o 70 Caracter Endere็o completo (ex: Avenida Juแrez, 255)
				fWrite(ntxtClie , Space(20)																					) // Complemento / 20 Caracter / Dados complementares do endere็o
				fWrite(ntxtClie , QRYSC5->CEP_CLIE																			) // CEP / 08 Caracter / CEP
				fWrite(ntxtClie , PADR(QRYSC5->CIDAD_CLIE,30)																) // Cidade / 30 Caracter / CIDADE
				fWrite(ntxtClie , QRYSC5->ESTAD_CLIE																		) // Estado / 02 Caracter / UF
				fWrite(ntxtClie , PADR(QRYSC5->TELEF_CLIE,20)																) // Telefone / 20 Caracter / Telefone
				fWrite(ntxtClie , PADR(QRYSC5->FAX_CLIE,20)																	) // Fax / 20 Caracter / Fax
				fWrite(ntxtClie , STRTRAN( DTOC(STOD(QRYSC5->DATA_CLI)) ,"/" ,  , 1 ,  )									) // Data cadastro / 08 Caracter / Data do cadastro do cliente “ddmmaaaa” ou altera็ใo
				fWrite(ntxtClie , PADR(alltrim(QRYSC5->EMAIL_CLIE),35)																) // e-mail / 35 Caracter / Endere็o e-mail
				fWrite(ntxtClie , SUBSTR(QRYSC5->HPAGE_CLIE,1,25)															) // URL / 25 Caracter / Endere็o da web
				fWrite(ntxtClie , Space(5)																					) // Filler / 05 Caracter / Espa็os (Default = Padrใo)
				fWrite(ntxtClie , "C"																						) // Controle interno IMS / 01 Caracter / Fixo “C” (Default = Padrใo)
				fWrite(ntxtClie , cNext 																					) // Pula Linha

				nContCli++
				QRYSC5->(DbSkip())

			EndDo

		else

			While QRYSA1->(!EOF())

				fWrite(ntxtClie , "2"																						) // Tipo de Registro / 01 Caracter / Fixo “2” (Default = Padrใo)
				// Bruno - TRS - Adicionado campo LOJ_CLIE para evitar duplicidade de clientes
				fWrite(ntxtClie , CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSA1->COD_CLIE)+ ALLTRIM(QRYSA1->LOJ_CLIE)),14))			) // C๓digo cliente / 14 caracter / C๓digo do cliente (completar com zeros เ esquerda).
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CRM)),14)), CVALTOCHAR(STRZERO(VAL(ALLTRIM(QRYSC5->CGC_CLIE)),14)) )) // CNPJ/CPF/CRM/RG / 14 Caracter / Identifica็ใo oficial (completar com zeros เ esquerda)
				fWrite(ntxtClie , iif(!EMPTY(QRYSC5->CRM), "3", iif(Len(ALLTRIM(QRYSC5->CGC_CLIE)) == 14,"1","2"))	        ) // Flag / 01 Caracter / 1– CNPJ , 2– CPF, 3-CRM
				fWrite(ntxtClie , PADR(QRYSA1->FANT_CLIE,40)																) // Nome fantasia / 40 Caracter / Nome fantasia do estabelecimento
				fWrite(ntxtClie , PADR(QRYSA1->NOME_CLIE,40)																) // Razใo social / 40 Caracter / Razใo social do estabelecimento
				fWrite(ntxtClie , "1"																						) // Flag endere็o / 01 Caracter / Fixo “1” (Default = Padrใo)
				fWrite(ntxtClie , PADR(QRYSA1->END_CLIE,70)																	) // Endere็o 70 Caracter Endere็o completo (ex: Avenida Juแrez, 255)
				fWrite(ntxtClie , Space(20)																					) // Complemento / 20 Caracter / Dados complementares do endere็o
				fWrite(ntxtClie , QRYSA1->CEP_CLIE																			) // CEP / 08 Caracter / CEP
				fWrite(ntxtClie , PADR(QRYSA1->CIDAD_CLIE,30)																) // Cidade / 30 Caracter / CIDADE
				fWrite(ntxtClie , QRYSA1->ESTAD_CLIE																		) // Estado / 02 Caracter / UF
				fWrite(ntxtClie , PADR(QRYSA1->TELEF_CLIE,20)																) // Telefone / 20 Caracter / Telefone
				fWrite(ntxtClie , PADR(QRYSA1->FAX_CLIE,20)																	) // Fax / 20 Caracter / Fax
				fWrite(ntxtClie , STRTRAN( DTOC(STOD(QRYSA1->DATA_CLI)) ,"/" ,  , 1 ,  )									) // Data cadastro / 08 Caracter / Data do cadastro do cliente “ddmmaaaa” ou altera็ใo
				fWrite(ntxtClie , PADR(alltrim(QRYSA1->EMAIL_CLIE),35)																) // e-mail / 35 Caracter / Endere็o e-mail
				fWrite(ntxtClie , SUBSTR(QRYSA1->HPAGE_CLIE,1,25)															) // URL / 25 Caracter / Endere็o da web
				fWrite(ntxtClie , Space(5)																					) // Filler / 05 Caracter / Espa็os (Default = Padrใo)
				fWrite(ntxtClie , "C"																						) // Controle interno IMS / 01 Caracter / Fixo “C” (Default = Padrใo)
				fWrite(ntxtClie , cNext																						) // Pula Linha

				nContCli++
				QRYSA1->(DbSkip())

			EndDo

		endif

		fWrite(ntxtClie , "3"									) // Tipo de Registro / 01 Caracter / Fixo “3” (Default = Padrใo)
		fWrite(ntxtClie , "0"									) // Fixo / 01 Caracter / Fixo “0” (zero) (Default = Padrใo)
		fWrite(ntxtClie , AllTrim(cCodIMS)						) // Seu c๓digo IMS / 04 Caracter / Seu c๓digo IMS (C๓digo fornecido pela IMS)
		fWrite(ntxtClie , CVALTOCHAR(STRZERO(nContCli+2,8))		) // Total de registros / 08 Caracter / Total de registros incluindo Header e Trailler
		fWrite(ntxtClie , SPACE(200)							) // Filler / 200 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtClie , SPACE(132)							) // Filler / 132 Caracter / Espa็os(Default = Padrใo)
		fWrite(ntxtClie , "imsbrcli3"							) // Controle interno IMS / 09 Caracter / Fixo “imsbrcli3” (Default = Padrใo)

		fClose(ntxtClie) // fecho o arquivo de clientes
		CpyS2T( cDirDocs + "\" + UPPER(cArqClie) + ".D" + CVALTOCHAR(STRZERO(DAY(dDataAte),2)) , AllTrim(cLocal), .T. )

	OTHERWISE

		Alert("Selecione os arquivos a serem gerados!")

	EndCase

	QRYSC5->(dbCloseArea()) // fecha a แrea criada

	If Select("QRYSA1") > 0
		QRYSA1->(DbCloseArea())
	Endif
	if len(aArq)>0
		For nx:=1 To Len(aArq)
			cPasta:=cLocal
			cNomeArqU:=upper(RTRIM(cPasta) +if(Right(RTRIM(cPasta),1)='\','','\')+aArq[nx][1])
			// MemoWrite(cNomeArq, aArq[nx][2])
			// Assis em 20072022 16:36, alterado a grava็ใo pa poder gravar o nome do arquivo em Maiusculo, exigencia do cliente da Medlive.
			_oFile:=FWFileWriter():New(cNomeArqU, .T.)
			_oFile:SetCaseSensitive(.T.)
			If _oFile:Exists()
				_oFile:Erase()
			EndIf
			_oFile:Create()
			_oFile:Write(aArq[nx][2])
			_oFile:Close()
		/*	
		nStatus1 := frenameex(cNomeArq , cNomeArqU )
  		IF nStatus1 == -1
    		MsgStop('Falha na opera็ใo 1 : FError '+str(ferror(),4))
  		Endif
		*/
		Next
	endif



	PutMv("MV_LOCAIMS",AllTrim(cLocal))
	PutMv("MV_CODIMS",AllTrim(cCodIMS))

	if MSGYESNO("Os arquivos foram gerados com sucesso!                  	                   Deseja abrir o diret๓rio?")
		winexec("Explorer " + AllTrim(cLocal) ) // Abre a pasta onde foram salvos os arquivos
	endif

	RestArea(aArea)

Return()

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
	cQuery += " JOIN SA1010 SA1 ON SA1.A1_FILIAL = '01' AND SA1.A1_COD = SD2.D2_C]LIENTE AND SA1.A1_LOJA = SD2.D2_LOJA AND SA1.D_E_L_E_T_ <> '*' " +cPulalinha
	cQuery += "  LEFT JOIN SD1010 SD1 "                                                       +cPulalinha
	cQuery += " 	 ON SD1.D1_NFORI = SD2.D2_DOC "                                           +cPulalinha
	cQuery += " 	 AND SD1.D1_SERIORI = SD2.D2_SERIE "                                      +cPulalinha
	cQuery += " 	 AND SD1.D1_ITEMORI = SD2.D2_ITEM  "                                      +cPulalinha
	cQuery += " 	 AND SD1.D_E_L_E_T_ = SD2.D_E_L_E_T_ "                                    +cPulalinha
	cQuery += " 	 AND SD1.D1_FILIAL = SD2.D2_FILIAL "                                      +cPulalinha
	cQuery += " 	 AND SD1.D1_LOJA = SD2.D2_LOJA "                                          +cPulalinha
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' ' AND SA1.A1_PESSOA = 'J'"                           +cPulalinha
	cQuery += "  AND SD1.D1_TIPO = 'D' "                                                      +cPulalinha
	cQuery += "  AND D1_EMISSAO BETWEEN '" + DTOS(dDataDe) + "' AND '" + DTOS(dDataAte) + "'" +cPulalinha
	cQuery += "  AND D1_COD = '"+cCodProd+"'"                                                 +cPulalinha
	cQuery += "  AND D1_CF IN (" + cCfop + ")"                                                +cPulalinha

	//alert("c:\sped\dhosp_dev.txt")
	//MemoWrite("c:\sped\dhosp_dev.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	TcQuery cQuery New Alias "QRYDEVOL"

	cReturn := QRYDEVOL->QUANTIDADE

Return (cReturn)





Static function HPPARQ(cTip,_cQuant)
	LOCAL nPos :=0
	Local cMes:=' '
	Local cAno:=' '
	Local cDia:=' '
	local xxQuant
	local lContLF:=.F.
	cCnpj:=QRYSC5->CGC_CLIE
	if lmsgger
		MsgAlert('Tipo , chamado do '+ ctip ,'Alerta axis')
		lmsgger:=.f.
	endif
	if len(alltrim(cCnpj)) ==  14   // .or. "07752236"$cCnpj
		if cCodIMS == '4292'
			if QRYSC5->FILIAL  == '0105'
				lContLF:=.T.
			endif
		elseif 	cCodIMS == '4293'
			if QRYSC5->FILIAL  == '0101'
				lContLF:=.T.
			endif
		endif
		nPreco:=QRYSC5->PRECOVENDA
		if lContLF
			cTpConv:=posicione("SB1",1,xFilial('SB1')+QRYSC5->COD_PROD,"B1_TIPCONV")
			nPreco:=QRYSC5->PRECOVENDA
			IF QRYSC5->SEGUM == QRYSC5->B1_EDIUM
				// xxQuant:= ((QRYSC5->QUANT_VEND * QRYSC5->B1_QE) / QRYSC5->B1_QE)
				if cTpConv == "D"
					xxQuant	:= (QRYSC5->QUANT_VEND / QRYSC5->B1_QE)
					nPreco	:= (QRYSC5->PRECOVENDA * QRYSC5->B1_QE)
				elseif cTpConv == "M"
					xxQuant	:= (QRYSC5->QUANT_VEND * QRYSC5->B1_QE)
					nPreco	:= (QRYSC5->PRECOVENDA / QRYSC5->B1_QE)
				endif
			else
				xxQuant:= (QRYSC5->QUANT_VEND  / QRYSC5->B1_QE)
				if cTpConv == "D"
					xxQuant:= (QRYSC5->QUANT_VEND / QRYSC5->B1_QE)
					nPreco	:= (QRYSC5->PRECOVENDA * QRYSC5->B1_QE)
				elseif cTpConv == "M"
					xxQuant:= (QRYSC5->QUANT_VEND * QRYSC5->B1_QE)
					nPreco	:= (QRYSC5->PRECOVENDA / QRYSC5->B1_QE)
				endif
			ENDIF
			cTexto:=''
			cTexto+=cCodIMS
			//IIF(QRY->F2_FILIAL='0101','4292','4293') //Local cCodCd := ''  //C๓digo CD 04 caracter C๓digo do CD (informado pela IQVIA)
			cTexto+=right(QRYSC5->EMISSAO,2)+SubStr(QRYSC5->EMISSAO, 5,2) + left(QRYSC5->EMISSAO,4)//Local cDataTrans:= '' //Data da Transacao 08 caracter Data da Compra “ddmmaaaa”
			cTexto+=cCnpj  //Local cCnpjComprador :=' ' //CNPJ Comprador 14 caracter CNPJ do Comprador
			cSub:=Rtrim(posicione("SA1",1,xFilial('SA1')+QRYSC5->COD_CLIE+QRYSC5->LOJ_CLIE,"A1_SATIV2"))
			cSubcanal:=alltrim(Posicione("SX5",1,xFilial("SX5")+'T3'+ cSub,"X5_DESCRI"))
			If cSubcanal='FARMACIA'
				cTexto+=' 1' //Local cSubcanal:=' '
			ElseIf cSubcanal='FARMACIAS BN'
				cTexto+='41' //Local cSubcanal:=' '
			ElseIf cSubcanal='ORGAOS PUBLICOS'
				cTexto+='12' //Local cSubcanal:=' '
			ElseIf cSubcanal='HOSPITAL, GOVERNO E NAO LUCRAT'
				cTexto+='22' //Local cSubcanal:=' '
			ElseIf cSubcanal='HOSPITAL'
				cTexto+='32' //Local cSubcanal:=' '
			ElseIf cSubcanal='CLINICAS'
				cTexto+='42' //Local cSubcanal:=' '
			ElseIf cSubcanal='ASSISTENCIA MEDICA'
				cTexto+='53' //Local cSubcanal:=' '
			ElseIf cSubcanal='COMERCIO ATACADISTA'
				cTexto+='73' //Local cSubcanal:=' '
			else
				cTexto+='63' //Local cSubcanal:=' '
			EndIf
			cNomeProduto:=FwNoAccent(posicione("SB1",1,xFilial('SB1')+QRYSC5->COD_PROD,"B1_DESC"))
			cNomeProduto:= STRTRAN( cNomeProduto,'บ','')
			cNomeProduto:= STRTRAN( cNomeProduto,'ช','')
			cNomeProduto:=PADL(cNomeProduto,70)
			cTexto+=QRYSC5->ESTAD_CLIE //Local cUfComprador :=' ' // UF comprador 02 caracter UF do comprador(Ex.: “SP”)
			cTexto+=repl('0',13-len(alltrim(QRYSC5->COD_PROD)))+alltrim(QRYSC5->COD_PROD) //Local codProduto :=' ' //C๓digo produto 13 caracter C๓digo do produto no seu cadastro (completar com zeros a esquerda)
			cTexto+=cNomeProduto //Local cNomeProduto:=' ' //Nome do produto/ apresenta็ใo 70 caracter Descri็ใo completa do produto (ex: LIPITOR TABL F.COATE 10mg x 30)
			cTexto+=strzero(_cQuant,8) //Local cQuantidade:='' // 08 caracter Quantidade da ocorr๊ncia (completar com zeros a esquerda)
//			cTexto+=fomatarValor(xxQuant,8) //Local cQuantidade:='' // 08 caracter Quantidade da ocorr๊ncia (completar com zeros a esquerda)

			cTexto+=strzero((nPreco*100),10) //Local cPrecoVenda:=''
			if QRYSC5->VICM_VEND<=0.00 .and.  QRYSC5->ICM_VEND > 0
				cTexto+= strzero((0),4) //Local cAliqICMS:=' '// Alํquota de ICMS 04 caracter Excluir vํrgula Ex.: 18,00% = 1800 (preencher com zeros a esquerda)
				cTexto+= strzero((0),10) //Local cVlIcms :=' ' // Valor do ICMS 10 caracter Excluir vํrgula Ex.: R$18,00 = 0000001800 (preencher com zeros a
			else
				cTexto+= strzero((QRYSC5->ICM_VEND*100),4) //Local cAliqICMS:=' '// Alํquota de ICMS 04 caracter Excluir vํrgula Ex.: 18,00% = 1800 (preencher com zeros a esquerda)
				cTexto+= strzero((QRYSC5->VICM_VEND*100),10) //Local cVlIcms :=' ' // Valor do ICMS 10 caracter Excluir vํrgula Ex.: R$18,00 = 0000001800 (preencher com zeros a
			endif
			cTexto+= strzero((QRYSC5->ICM_RET*100),10) ///local cVlIcmsSub :=' ' //Valor ICMS de substitui็ใo 10 caracter Excluir vํrgula Ex.: R$18,00 = 0000001800 (preencher com zeros a esquerda
			cTexto+= 'N' + CRLF
			cMes:='M'+SubStr(QRYSC5->EMISSAO, 5, 2)
			cAno:='Y' +SubStr(QRYSC5->EMISSAO, 1, 4)
			cDia:='.D'+SubStr(QRYSC5->EMISSAO, 7, 2)
			cCodIqvia:=cCodIMS
			// If(QRY->F2_FILIAL='0101','4292','4293')
			if (nPos:=aScan( aArq, {|x| x[1] == 'PM'+cCodIqvia+cMes+cAno +cDia } )) == 0
				aadd(aArq,{'PM'+cCodIqvia+cMes+cAno +cDia,cTexto})
			Else
				aArq[nPos][2]+=cTexto
			endif
		endif
	ENDIF
Return

Static Function fomatarValor(nValor,nTamanho)
	Local cValor
	If VALTYPE(nValor)='N'
		cValor:=CValToChar(nValor)
	else
		cValor:=nValor
	EndIf
	cValor:=LTRIM(RTRIM(cValor))
	cValor:=STRTRAN(cValor,".","")
	cValor:=PADL(cValor,nTamanho,"0")
Return cValor
